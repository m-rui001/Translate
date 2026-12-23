#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[8.1　引言]

沿用前几章记号。小写字母 $x, y, dots$ 表示实标量变量（数学变量或随机变量）。大写字母 $X, Y, dots$ 表示实矩阵变量（无论方阵还是矩形矩阵）的数学变量或随机变量。在 $tilde(x), tilde(y), tilde(X), tilde(Y)$ 等字母上加波浪号表示复域变量。常矩阵如 $A, B, C$ 不加波浪号，除非要强调该矩阵位于复域。其他记号保持不变。

本章目标是考察与矩阵变量随机变量相关联的特征值与特征向量的分布。设 $W$ 是这样的 $p times p$ 矩阵变量随机变量，其行列式是其特征值之积，迹是特征值之和。因此，$W$ 的行列式与迹的分布可由其特征值的简单函数的分布得到。实际上，若干统计量都与特征值或特征向量有关。为深入探讨此类问题，需要第 5 章引入的矩阵变量 gamma 与 beta 分布的某些附加性质。作为特征值与特征向量分布研究的预备，下几小节将对实情形与复情形分别考察这些性质。

#heading(level: 3, outlined: true, bookmarked: true)[8.1.1　矩阵变量 gamma 密度与 beta 密度：实情形]

设 $W_1$ 与 $W_2$ 为统计独立的 $p times p$ 实矩阵变量 gamma 随机变量，参数分别为 $(alpha_1, B)$ 与 $(alpha_2, B)$，其中 $Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），共同尺度参数矩阵 $B$ 为实正定常矩阵。则 $W_1$ 与 $W_2$ 的联合密度（记作 $f (W_1, W_2)$）如下：
#eqn("8.1.1", $ f (W_1, W_2) = (|B|^(alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |W_1|^(alpha_1 - (p + 1)/2) |W_2|^(alpha_2 - (p + 1)/2) e^(-"tr"(B (W_1 + W_2))) $)
对 $B > O$，$W_j > O$，$Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），且在别处为零。
考虑变换
#eqn("8.1.2", $ U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2) quad "and" quad U_2 = W_2^(-1/2) W_1 W_2^(-1/2), $)
它们是实标量情形（即 $p = 1$）变量变换 $u_1 = w_1/(w_1 + w_2)$ 与 $u_2 = w_1/w_2$ 的矩阵变量对应物。注意 (8.1.2) 中的平方根为对称正定矩阵。于是有如下结果：

#thm("8.1.1")[当实矩阵 $U_1$ 与 $U_2$ 按 (8.1.2) 定义时，$U_1$ 服从参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 1 型 beta 分布，$U_2$ 服从参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 2 型 beta 分布。此外，$U_1$ 与 $U_3 = W_1 + W_2$ 相互独立，$U_3$ 具有参数为 $(alpha_1 + alpha_2, B)$ 的实矩阵变量 gamma 分布。]

#proof[给定 (8.1.1) 所指定的 $W_1, W_2$ 联合密度，考虑变换 $(W_1, W_2) -> (U_3 = W_1 + W_2, U = W_1)$。注意到其雅可比等于 1，于是 $U_3$ 与 $U$ 的联合密度（记作 $f_1 (U_3, U)$）为
#ceq($ f_1 (U_3, U) d U_3 ∧ d U = c |U|^(alpha_1 - (p + 1)/2) |U_3 - U|^(alpha_2 - (p + 1)/2) e^(-"tr"(U_3)) d U_3 ∧ d U quad "(i)" $)
其中
#ceq($ c = |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1) Gamma_p (alpha_2)). quad "(ii)" $)
注意到
#ceq($ |U_3 - U| = |U_3| |I - U_3^(-1/2) U U_3^(-1/2)|, $)
现在对固定的 $U_3$ 令 $U_1 = U_3^(-1/2) U U_3^(-1/2)$，故 $d U_1 = |U_3|^(-(p + 1)/2) d U$。于是 $U_3$ 与 $U_1$ 的联合密度（记作 $f_2 (U_3, U_1)$）为（注意 $U_1$ 即 (8.1.2) 中取 $W_1 = U$、$U_3 = W_1 + W_2$ 时的定义）
#ceq($ f_2 (U_3, U_1) = c |U_3|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"(U_3)) |U_1|^(alpha_1 - (p + 1)/2) |I - U_1|^(alpha_2 - (p + 1)/2) quad "(iii)" $)
对 $Re (alpha_1) > (p - 1)/2$，$Re (alpha_2) > (p - 1)/2$，$U_3 > O$，$O < U_1 < I$，且在别处为零。把 (iii) 乘以并除以 $Gamma_p (alpha_1 + alpha_2)$，可见 $U_1$ 与 $U_3 = W_1 + W_2$ 相互独立，因为联合密度分解为两个密度 $g (U_1)$ 与 $g_1 (U_3)$ 之积，即 $f_2 (U_1, U_3) = g (U_1) g_1 (U_3)$，其中
#eqn("8.1.3", $ g (U_1) = (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |U_1|^(alpha_1 - (p + 1)/2) |I - U_1|^(alpha_2 - (p + 1)/2), quad O < U_1 < I, $)
对 $Re (alpha_1) > (p - 1)/2$，$Re (alpha_2) > (p - 1)/2$，且在别处为零，是参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 1 型 beta 密度；而
#eqn("8.1.4", $ g_1 (U_3) = |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) |U_3|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"(B U_3)), quad U_3 > O, $)
对 $B > O$，$Re (alpha_1 + alpha_2) > (p - 1)/2$，且在别处为零，是参数为 $(alpha_1 + alpha_2, B)$ 的实矩阵变量 gamma 密度。因此，给定两个独立分布的 $p times p$ 实正定矩阵 $W_1$ 与 $W_2$，其中 $W_1 ~ "gamma" (alpha_1, B)$，$B > O$，$Re (alpha_1) > (p - 1)/2$，$W_2 ~ "gamma" (alpha_2, B)$，$B > O$，$Re (alpha_2) > (p - 1)/2$，就有 $U_3 = W_1 + W_2 ~ "gamma" (alpha_1 + alpha_2, B)$，$B > O$。

为确定 $U_2$ 的分布，首先注意到 (8.1.1) 中的指数为 $"tr"(B (W_1 + W_2)) = "tr"[B^(1/2) W_1 B^(1/2) + B^(1/2) W_2 B^(1/2)]$。令 $V_j = B^(1/2) W_j B^(1/2)$，$d V_j = |B|^((p + 1)/2) d W_j$（$j = 1, 2$），这消去了 $B$，所得 $V_1, V_2$ 联合密度（记作 $f_3 (V_1, V_2)$）为
#eqn("8.1.5", $ f_3 (V_1, V_2) = 1/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |V_1|^(alpha_1 - (p + 1)/2) |V_2|^(alpha_2 - (p + 1)/2) e^(-"tr"(V_1 + V_2)), quad V_j > O, $)
对 $Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），且在别处为零。现在注意到 $"tr"[V_1 + V_2] = "tr"[V_2^(1/2) (I + V_2^(-1/2) V_1 V_2^(-1/2)) V_2^(1/2)]$，令 $V = V_2^(-1/2) V_1 V_2^(-1/2) = U_2$（(8.1.2) 中），故对固定的 $V_2$ 有 $d V = |V_2|^(-(p + 1)/2) d V_1$，于是 $V$ 与 $V_2 = V_3$ 的联合密度（记作 $f_4 (V, V_3)$）为
#eqn("8.1.6", $ f_4 (V, V_3) = 1/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |V|^(alpha_1 - (p + 1)/2) |V_3|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"((I + V)^(1/2) V_3 (I + V)^(1/2))) $)
其中 $"tr"[V_3^(1/2) (I + V) V_3^(1/2)]$ 替换为 $"tr"[(I + V)^(1/2) V_3 (I + V)^(1/2)]$。然后只需利用实矩阵变量 gamma 积分对 (8.1.6) 中的 $V_3$ 积分，即得 $V = U_2$ 的密度：
#eqn("8.1.7", $ g_2 (V) = (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |V|^(alpha_1 - (p + 1)/2) |I + V|^(-(alpha_1 + alpha_2)), quad V > O, $)
对 $Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），且在别处为零；它是参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 2 型 beta 密度。至此证毕。]

#heading(level: 2, outlined: true, bookmarked: true)[8.1a　矩阵变量 Gamma 密度与 Beta 密度：复情形]

复域中可得到平行结果。若 $tilde(W)_1$ 与 $tilde(W)_2$ 为统计独立的 $p times p$ Hermitian 正定矩阵，具有参数为 $(alpha_1, tilde(B))$ 与 $(alpha_2, tilde(B))$ 的复矩阵变量 gamma 密度，$tilde(B) = tilde(B)^* > O$，星号表示共轭转置，则其联合密度（记作 $tilde(f) (tilde(W)_1, tilde(W)_2)$）为
#eqn("8.1a.1", $ tilde(f) (tilde(W)_1, tilde(W)_2) = |det(tilde(B))|^(alpha_1 + alpha_2)/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) |det(tilde(W)_1)|^(alpha_1 - p) |det(tilde(W)_2)|^(alpha_2 - p) e^(-"tr"(tilde(B) (tilde(W)_1 + tilde(W)_2))) $)
对 $tilde(B) > O$，$tilde(W)_1 > O$，$tilde(W)_2 > O$，$Re (alpha_j) > p - 1$（$j = 1, 2$），且在别处为零，其中 $|det(tilde(W)_j)|$ 表示 $tilde(W)_j$ 的行列式的绝对值或模。由于推导与上一小节实情形类似，下面直接陈述结果而不加证明。注意在复域中，变换涉及的平方根为 Hermitian 正定矩阵。

#thm("8.1a.1")[设 $p times p$ Hermitian 正定矩阵 $tilde(W)_1$ 与 $tilde(W)_2$ 独立服从参数分别为 $(alpha_1, tilde(B))$ 与 $(alpha_2, tilde(B))$（$tilde(B) = tilde(B)^* > O$）的复矩阵变量 gamma 分布。令 $tilde(U)_3 = tilde(W)_1 + tilde(W)_2$，$tilde(U)_1 = (tilde(W)_1 + tilde(W)_2)^(-1/2) tilde(W)_1 (tilde(W)_1 + tilde(W)_2)^(-1/2) = tilde(U)_3^(-1/2) tilde(W)_1 tilde(U)_3^(-1/2)$，$tilde(U)_2 = tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2)$。则：(1) $tilde(U)_3$ 服从参数为 $(alpha_1 + alpha_2, tilde(B))$ 的复矩阵变量 gamma 分布，$tilde(B) = tilde(B)^* > O$，$Re (alpha_1 + alpha_2) > p - 1$；(2) $tilde(U)_1$ 与 $tilde(U)_3$ 相互独立；(3) $tilde(U)_1$ 服从参数为 $(alpha_1, alpha_2)$ 的复矩阵变量 1 型 beta 分布；(4) $tilde(U)_2$ 服从参数为 $(alpha_1, alpha_2)$ 的复矩阵变量 2 型 beta 分布。]

#heading(level: 3, outlined: true, bookmarked: true)[8.1.2　实 Wishart 矩阵]

由于 Wishart 矩阵是参数为 $alpha_j = m_j/2$（$m_j >= p$）、$B = 1/2 Sigma^(-1)$（$Sigma > O$）的矩阵变量 gamma 变量，我们在实情形与复情形有如下推论：

#cor("8.1.1")[设 $p times p$ 实正定矩阵 $W_1$ 与 $W_2$ 独立服从 Wishart 分布 $W_j ~ W_p (m_j, Sigma)$，自由度 $m_j >= p$（$j = 1, 2$），共同参数矩阵 $Sigma > O$，其各自密度为
#ceq($ phi_j (W_j) = 1/(2^(p m_j/2) Gamma_p (m_j/2) |Sigma|^(m_j/2)) |W_j|^(m_j/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) W_j)), quad j = 1, 2, quad (8.1.8) $)
且在别处为零。则：(1) $U_3 = W_1 + W_2$ 服从自由度为 $m_1 + m_2$、参数矩阵为 $Sigma > O$ 的 Wishart 分布，即 $U_3 ~ W_p (m_1 + m_2, Sigma)$，$Sigma > O$；(2) $U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2) = U_3^(-1/2) W_1 U_3^(-1/2)$ 是参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 1 型 beta 随机变量，即 $U_1 ~ "type-1 beta" (m_1/2, m_2/2)$；(3) $U_1$ 与 $U_3$ 相互独立；(4) $U_2 = W_2^(-1/2) W_1 W_2^(-1/2)$ 是参数为 $(alpha_1, alpha_2)$ 的实矩阵变量 2 型 beta 随机变量，即 $U_2 ~ "type-2 beta" (m_1/2, m_2/2)$。]

复情形的相应结果平行，自由度 $m_1, m_2$ 相同，参数矩阵为 $tilde(Sigma) = tilde(Sigma)^* > O$（Hermitian 正定）。与 1 型、2 型 beta 变量相关的性质在复域中也成立。例如，下列结果在复情形下同样有效：若 $U$ 是参数为 $(alpha_1, alpha_2)$ 的 1 型 beta 变量，则 $I - U$ 是参数为 $(alpha_2, alpha_1)$ 的 1 型 beta 变量，而 $(I - U)^(-1/2) U (I - U)^(-1/2)$ 是参数为 $(alpha_1, alpha_2)$ 的 2 型 beta 变量。

#heading(level: 2, outlined: true, bookmarked: true)[8.2　若干特征值与特征向量：实情形]

注意到当 $X$（$p times p$ 实正定矩阵）具有参数为 $(alpha, B)$ 的实矩阵变量 gamma 密度（$B > O$，$Re (alpha) > (p - 1)/2$）时，$Z = B^(1/2) X B^(1/2)$ 具有参数为 $(alpha, I)$ 的实矩阵变量 gamma 密度，其中 $I$ 为单位矩阵。对 Wishart 矩阵的相应结果如下：设 $W$ 为具有 $m$ 个自由度和参数矩阵 $Sigma > O$ 的实 Wishart 矩阵，即 $W ~ W_p (m, Sigma)$，$Sigma > O$，$m >= p$，则 $Z = Sigma^(-1/2) W Sigma^(-1/2) ~ W_p (m, I)$，$m >= p$，即 $Z$ 是自由度为 $m$、参数矩阵为 $I$ 的 Wishart 矩阵。若考虑行列式方程 $|hat(W)_1 - lambda hat(W)_2| = 0$ 的根，其中 $hat(W)_1 ~ W_p (m_1, Sigma)$，$hat(W)_2 ~ W_p (m_2, Sigma)$，$Sigma > O$，$m_j >= p$，$j = 1, 2$，且 $hat(W)_1, hat(W)_2$ 相互独立，则 $W_1 = Sigma^(-1/2) hat(W)_1 Sigma^(-1/2)$ 与 $W_2 = Sigma^(-1/2) hat(W)_2 Sigma^(-1/2)$ 也相互独立。于是
#eqn("8.2.1", $ |Sigma^(-1/2) hat(W)_1 Sigma^(-1/2) - lambda Sigma^(-1/2) hat(W)_2 Sigma^(-1/2)| = 0 => |Sigma|^(-1/2) |hat(W)_1 - lambda hat(W)_2| |Sigma|^(-1/2) = 0 => |hat(W)_1 - lambda hat(W)_2| = 0. $)
因此 $|W_1 - lambda W_2| = 0$ 与 $|hat(W)_1 - lambda hat(W)_2| = 0$ 的根相同。故不失一般性，当涉及共享共同矩阵参数的独立分布 Wishart 矩阵时，只需考虑 $W_j ~ W_p (m_j, I)$（$m_j >= p$，$j = 1, 2$）的根。注意到
#eqn("8.2.2", $ |W_1 - lambda W_2| = 0 => |W_2^(-1/2) W_1 W_2^(-1/2) - lambda I| = 0, $)
这意味着当 $W_j ~^"ind" W_p (m_j, I)$（$j = 1, 2$）时，$lambda$ 是 $W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值。若 $Y_j$ 是对应于特征值 $lambda_j$ 的特征向量，它必须满足方程
#eqn("8.2.3", $ (W_2^(-1/2) W_1 W_2^(-1/2)) Y_j = lambda_j Y_j. $)
设特征值 $lambda_j$ 互不相同，从而 $lambda_1 > lambda_2 > dots.c > lambda_p$。实际上可以证明，对所有 $i != j$，有 $"Pr" {lambda_i = lambda_j} = 0$ 几乎必然成立。当 $W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值互不相同时，由于其对称，特征向量正交。因此此情形下存在 $p$ 个线性无关的相互正交特征向量。设 $Y_1, dots, Y_p$ 为一组归一化相互正交的特征向量，$Y = (Y_1, dots, Y_p)$ 为由这些归一化特征向量构成的 $p times p$ 矩阵。我们的目标是确定 $Y$ 与 $lambda_1, dots, lambda_p$ 的联合密度，进而得到 $Y$ 与 $lambda_1, dots, lambda_p$ 的边缘密度。为此需要下一定理给出的雅可比。其推导及与其他雅可比的联系，读者可参阅 Mathai (1997)。

#thm("8.2.1")[设 $Z$ 为由不同实标量变量作为元素（除对称性外）构成的 $p times p$ 实对称矩阵，其不同的非零特征值为 $lambda_1 > lambda_2 > dots.c > lambda_p$（由于对称性，它们为实数）。设 $D = "diag"(lambda_1, dots, lambda_p)$，$d D = d lambda_1 ∧ dots.c ∧ d lambda_p$，$P$ 为唯一正交矩阵，使 $P P' = I$，$P' P = I$ 且 $Z = P D P'$。则把 $P$ 的微分元素在整个正交群 $O_p$ 上积分后，有
#eqn("8.2.4", $ d Z = pi^(p^2/2)/(Gamma_p (p/2)) { product_(i=1)^(p - 1) product_(j = i + 1)^p (lambda_i - lambda_j) } d D = pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (lambda_i - lambda_j) } d D. $)]

#cor("8.2.1")[设 $g (Z)$ 是 $p times p$ 实对称矩阵 $Z$ 的对称函数（对称指只要 $A B$ 与 $B A$ 有定义就有 $g (A B) = g (B A)$，即使 $A B != B A$）。设 $Z$ 的特征值互不相同，满足 $lambda_1 > lambda_2 > dots.c > lambda_p$，$D = "diag"(lambda_1, dots, lambda_p)$，$d D = d lambda_1 ∧ dots.c ∧ d lambda_p$。则
#ceq($ integral_Z g (Z) d Z = integral_D g (D) pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (lambda_i - lambda_j) } d D. $)]

#exmp("8.2.1")[考虑 $p times p$ 实矩阵 $X$，具有形状参数 $alpha = (p + 1)/2$、尺度参数矩阵 $I$ 的矩阵变量 gamma 密度，其密度为
#ceq($ f (X) = 1/(Gamma_p ((p + 1)/2)) e^(-"tr"(X)), quad X > O. $)
具有此密度的变量也称为服从实 $p times p$ 矩阵变量指数分布。令 $p = 2$，记 $X$ 的特征值为 $infinity > lambda_1 > lambda_2 > 0$。由推论 8.2.1，$lambda_1$ 与 $lambda_2$ 的联合密度（记作 $f_1 (D)$，$D = "diag"(lambda_1, lambda_2)$）为
#ceq($ f_1 (D) d D = 1/(Gamma_2 ((2 + 1)/2)) pi^2/(Gamma_2 (2/2)) (lambda_1 - lambda_2) e^(-"tr"(D)) d D. $)
验证 $f_1 (D)$ 是密度。]

#sol[由于 $f_1 (D)$ 非负，只需证明总积分等于 1。除去常数部分，待计算的积分为
#ceq($ integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) (lambda_1 - lambda_2) e^(-(lambda_1 + lambda_2)) d lambda_1 ∧ d lambda_2 $)
#ceq($ = integral_0^infinity lambda_1 e^(-lambda_1) (integral_0^(lambda_1) e^(-lambda_2) d lambda_2) d lambda_1 - integral_0^infinity e^(-lambda_1) (integral_0^(lambda_1) lambda_2 e^(-lambda_2) d lambda_2) d lambda_1 $)
#ceq($ = integral_0^infinity lambda_1 e^(-lambda_1) [1 - e^(-lambda_1)] d lambda_1 + integral_0^infinity lambda_1 e^(-2 lambda_1) d lambda_1 - integral_0^infinity e^(-lambda_1) d lambda_1 + integral_0^infinity e^(-2 lambda_1) d lambda_1 $)
#ceq($ = integral_0^infinity lambda_1 e^(-lambda_1) d lambda_1 - integral_0^infinity e^(-lambda_1) d lambda_1 + integral_0^infinity e^(-2 lambda_1) d lambda_1 = 1 - 1 + 1/2 = 1/2. quad "(i)" $)
现在计算常数部分：
#ceq($ 1/(Gamma_2 ((2 + 1)/2)) pi^2/(Gamma_2 (2/2)) = 1/(Gamma_2 (3/2)) pi^2/(Gamma_2 (1)) = 1/(sqrt(pi) (1/2 sqrt(pi))) pi^2/(sqrt(pi) sqrt(pi)) = 2. quad "(ii)" $)
(i) 与 (ii) 之积为 1，故 $f_1 (D)$ 确是密度。]

#exmp("8.2.2")[考虑 $p times p$ 矩阵具有参数 $alpha = (p + 1)/2$、$beta = (p + 1)/2$ 的实矩阵变量 1 型 beta 密度，其密度（记作 $f (X)$）为
#ceq($ f (X) = (Gamma_p (p + 1))/(Gamma_p ((p + 1)/2) Gamma_p ((p + 1)/2)), quad O < X < I, $)
且在别处为零。密度 $f (X)$ 也称为实 $p times p$ 矩阵变量均匀密度。令 $p = 2$，$X$ 的特征值为 $1 > lambda_1 > lambda_2 > 0$。则 $D = "diag"(lambda_1, lambda_2)$ 的密度（记作 $f_1 (D)$）为
#ceq($ f_1 (D) d D = (Gamma_2 (2 + 1))/([Gamma_2 ((2 + 1)/2)]^2) pi^2/(Gamma_2 (2/2)) (lambda_1 - lambda_2) d D, quad 1 > lambda_1 > lambda_2 > 0, $)
且在别处为零。验证 $f_1 (D)$ 是密度。]

#sol[常数部分化简为
#ceq($ (Gamma_2 (3))/([Gamma_2 (3/2)]^2) pi^2/(Gamma_2 (1)) = (sqrt(pi) Gamma (3) Gamma (5/2))/([sqrt(pi) Gamma (3/2) Gamma (2/2)]^2) pi^2/(sqrt(pi) Gamma (1) Gamma (1/2)) = (sqrt(pi) (2)(3/2)(1/2) sqrt(pi))/([sqrt(pi) (1/2) sqrt(pi)]^2) pi^2/(sqrt(pi) sqrt(pi)) = 6. quad "(i)" $)
现在考虑被积函数的函数部分：
#ceq($ integral_(lambda_1 = 0)^1 integral_(lambda_2 = 0)^(lambda_1) (lambda_1 - lambda_2) d lambda_1 ∧ d lambda_2 = integral_0^1 lambda_1^2 d lambda_1 - integral_0^1 (lambda_1^2)/2 d lambda_1 = 1/2 integral_0^1 lambda_1^2 d lambda_1 = 1/6. quad "(ii)" $)
(i) 与 (ii) 之积等于 1，故验证了 $f_1 (D)$ 是密度。]

#exmp("8.2.3")[考虑 $p times p$ 矩阵具有形状参数 $alpha$、尺度参数矩阵 $I$ 的矩阵变量 gamma 密度。令 $D = "diag"(lambda_1, dots, lambda_p)$，其中 $infinity > lambda_1 > lambda_2 > dots.c > lambda_p > 0$ 是该矩阵的特征值。则各 $lambda_j$ 的联合密度或 $D$ 的密度为
#ceq($ f_1 (D) d D = pi^(p^2/2)/(Gamma_p (p/2) Gamma_p (alpha)) [lambda_1 dots.c lambda_p]^(alpha - (p + 1)/2) e^(-(lambda_1 + dots.c + lambda_p)) product_(i < j) (lambda_i - lambda_j) d D. $)
即使指定了 $alpha$，密度 $f_1 (D)$ 的积分表示通常也只能用不完全 gamma 函数或合流超几何级数表示，只有在某些 $alpha$ 与 $p$ 值下才能得到简单函数形式。验证 $alpha = 7/2$、$p = 2$ 时 $f_1 (D)$ 是密度。]

#sol[对这些 $p$ 与 $alpha$ 值，有
#ceq($ [lambda_1 lambda_2]^(7/2 - 3/2) (lambda_1 - lambda_2) e^(-(lambda_1 + lambda_2)) = [lambda_1^3 lambda_2^2 - lambda_1^2 lambda_2^3] e^(-(lambda_1 + lambda_2)), $)
其在 $infinity > lambda_1 > lambda_2 > 0$ 上的积分是下列 (i) 与 (ii) 之和：
#ceq($ integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) lambda_1^3 lambda_2^2 e^(-(lambda_1 + lambda_2)) d lambda_2 ∧ d lambda_1 = integral_0^infinity lambda_1^3 e^(-lambda_1) (integral_0^(lambda_1) lambda_2^2 e^(-lambda_2) d lambda_2) d lambda_1 $)
#ceq($ = integral_0^infinity [(-lambda_1^5 - 2 lambda_1^4 - 2 lambda_1^3) e^(-2 lambda_1) + 2 lambda_1^3 e^(-lambda_1)] d lambda_1, quad "(i)" $)
#ceq($ - integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) lambda_1^2 lambda_2^3 e^(-(lambda_1 + lambda_2)) d lambda_2 ∧ d lambda_1 = integral_0^infinity [(lambda_1^5 + 3 lambda_1^4 + 6 lambda_1^3 + 6 lambda_1^2) e^(-2 lambda_1) - 6 lambda_1^2 e^(-lambda_1)] d lambda_1, quad "(ii)" $)
即
#ceq($ integral_0^infinity [(lambda_1^4 + 4 lambda_1^3 + 6 lambda_1^2) e^(-2 lambda_1) + (2 lambda_1^3 - 6 lambda_1^2) e^(-lambda_1)] d lambda_1 $)
#ceq($ = 2^(-5) Gamma (5) + 4(2^(-4)) Gamma (4) + 6(2^(-3)) Gamma (3) + 2 Gamma (4) - 6 Gamma (3) = (4!)/2^5 + (4(3!))/2^4 + (6(2!))/2^3 + 2(3!) - 6(2!) = 15/4. quad "(iii)" $)
注：按上式逐项计算，其值应为 $(24 + 96 + 96 + 288 + 192 + 288 + 12 - 12)/32$ 等其他组合；按原书所给组合，$2^(-5) Gamma (5) + 4 dot 2^(-4) Gamma (4) + 6 dot 2^(-3) Gamma (3) + 2 Gamma (4) - 6 Gamma (3) = 3/4 + 3/2 + 3/2 + 12 - 12 = 15/4$。现在考虑常数部分：
#ceq($ 1/(Gamma_p (alpha)) pi^(p^2/2)/(Gamma_p (p/2)) = 1/(Gamma_2 (7/2)) pi^2/(Gamma_2 (2/2)) = 1/(sqrt(pi) (5/2)(3/2)(1/2) sqrt(pi)(2!)) pi^2/(sqrt(pi) sqrt(pi)) = 4/15. quad "(iv)" $)
(iii) 与 (iv) 之积为 1，这就验证了 $p = 2$、$alpha = 7/2$ 时 $f_1 (D)$ 是密度。]

#heading(level: 2, outlined: true, bookmarked: true)[8.2a　复情形中特征值的分布]

下面陈述定理 8.2.1 的复域对应物。

#thm("8.2a.1")[设 $tilde(Z)$ 为 $p times p$ Hermitian 矩阵，具有互不相同的实非零特征值 $lambda_1 > lambda_2 > dots.c > lambda_p$。设 $tilde(Q)$ 为唯一 $p times p$ 酉矩阵，$tilde(Q) tilde(Q)^* = I$，$tilde(Q)^* tilde(Q) = I$，使 $tilde(Z) = tilde(Q) D tilde(Q)^*$，其中星号表示共轭转置。则把 $tilde(Q)$ 的微分元素在整个正交群 $tilde(O)_p$ 上积分后，有
#eqn("8.2a.1", $ d tilde(Z) = pi^(p(p - 1))/(tilde(Gamma)_p (p)) { product_(i < j) |lambda_i - lambda_j|^2 } d D. $)]

#note("8.2a.1")[当酉矩阵 $tilde(Q)$ 的对角元为实数时，其微分元素在整个正交群 $tilde(O)_p$ 上的积分为
#ceq($ integral_(tilde(O)_p) tilde(h) (tilde(Q)) = pi^(p(p - 1))/(tilde(Gamma)_p (p)), quad (8.2a.2) $)
其中 $tilde(h) (tilde(Q)) = ∧ [(d tilde(Q)) tilde(Q)^*]$；读者可参阅 Mathai (1997) 的定理 4.4 与推论 4.3.1 了解细节。若构成 $tilde(Q)$ 的全部元素为复数，则 (8.2a.2) 的分子为 $pi^(p^2)$ 而非 $pi^(p(p - 1))$。当对定理 8.2a.1 中的 Hermitian 矩阵 $tilde(Z)$ 作酉变换时，酉矩阵 $tilde(Q)$ 的对角元为实数，故此情形 (8.2a.2) 的分子仍为 $pi^(p(p - 1))$。]

#note("8.2a.2")[与推论 8.2.1 平行的推论在复域中也成立。]

#exmp("8.2a.1")[考虑复 $p times p$ 矩阵 $tilde(X)$，具有参数 $alpha = p$、$beta = p$ 的矩阵变量 1 型 beta 密度，其密度（记作 $tilde(f) (tilde(X))$）为
#ceq($ tilde(f) (tilde(X)) = (tilde(Gamma)_p (2 p))/(tilde(Gamma)_p (p) tilde(Gamma)_p (p)), quad O < tilde(X) < I, $)
它也称为 $p times p$ 复矩阵变量均匀密度。令 $D = "diag"(lambda_1, dots, lambda_p)$，其中 $1 > lambda_1 > lambda_2 > dots.c > lambda_p > 0$ 是 $tilde(X)$ 的特征值。则 $D$ 的密度（记作 $f_1 (D)$）为
#ceq($ f_1 (D) d D = (tilde(Gamma)_p (2 p))/([tilde(Gamma)_p (p)]^2) pi^(p(p - 1))/(tilde(Gamma)_p (p)) product_(i < j) (lambda_i - lambda_j)^2 d D. quad "(i)" $)
验证 $p = 2$ 时 (i) 是密度。]

#sol[Hermitian 矩阵的特征值为实数。考虑关于 $(lambda_1 - lambda_2)^2$ 的积分：
#ceq($ integral_(lambda_1 = 0)^1 (integral_(lambda_2 = 0)^(lambda_1) (lambda_1^2 + lambda_2^2 - 2 lambda_1 lambda_2) d lambda_2) d lambda_1 = integral_(lambda_1 = 0)^1 (lambda_1^3 + lambda_1^3/3 - 2 lambda_1^3/2) d lambda_1 = integral_0^1 (lambda_1^3)/3 d lambda_1 = 1/12. quad "(ii)" $)
现在计算常数部分：
#ceq($ (tilde(Gamma)_p (2 p))/([tilde(Gamma)_p (p)]^2) pi^(p(p - 1))/(tilde(Gamma)_p (p)) = (tilde(Gamma)_2 (4))/([tilde(Gamma)_2 (2)]^2) pi^2/(tilde(Gamma)_2 (2)) = (pi Gamma (4) Gamma (3))/(pi^2 [Gamma (2) Gamma (1)]^2) pi^2/(pi Gamma (2) Gamma (1)) = 12. quad "(iii)" $)
(ii) 与 (iii) 之积等于 1，解毕。]

#exmp("8.2a.2")[考虑 $p times p$ 复矩阵 $tilde(X)$ 具有参数 $(alpha = p, beta = I)$ 的矩阵变量 gamma 密度。令 $D = "diag"(lambda_1, dots, lambda_p)$，其中 $infinity > lambda_1 > dots.c > lambda_p > 0$ 是 $tilde(X)$ 的特征值。记 $D$ 的密度为 $f_1 (D)$，则
#ceq($ f_1 (D) = 1/(tilde(Gamma)_p (p)) pi^(p(p - 1))/(tilde(Gamma)_p (p)) e^(-(lambda_1 + dots.c + lambda_p)) product_(i < j) (lambda_i - lambda_j)^2. $)
当 $alpha = p$ 时，此密度为 $p times p$ 复矩阵变量指数密度。验证 $p = 2$ 时 $f_1 (D)$ 是密度。]

#sol[常数部分化简为
#ceq($ 1/(tilde(Gamma)_p (p)) pi^(p(p - 1))/(tilde(Gamma)_p (p)) = 1/(tilde(Gamma)_2 (2)) pi^2/(tilde(Gamma)_2 (2)) = 1/(pi Gamma (2) Gamma (1)) pi^2/(pi Gamma (2) Gamma (1)) = 1, quad "(i)" $)
而关于各 $lambda_j$ 的积分计算如下：
#ceq($ integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) (lambda_1^2 + lambda_2^2 - 2 lambda_1 lambda_2) e^(-(lambda_1 + lambda_2)) d lambda_1 ∧ d lambda_2 $)
#ceq($ = integral_0^infinity lambda_1^2 e^(-lambda_1) (integral_0^(lambda_1) e^(-lambda_2) d lambda_2) d lambda_1 + integral_0^infinity e^(-lambda_1) (integral_0^(lambda_1) lambda_2^2 e^(-lambda_2) d lambda_2) d lambda_1 $)
#ceq($ - 2 integral_0^infinity lambda_1 e^(-lambda_1) (integral_0^(lambda_1) lambda_2 e^(-lambda_2) d lambda_2) d lambda_1 $)
#ceq($ = integral_0^infinity (-lambda_1^2 - lambda_1^2 - 2 lambda_1 - 2 + 2 lambda_1^2 + 2 lambda_1) e^(-2 lambda_1) d lambda_1 + integral_0^infinity (lambda_1^2 + 2 - 2 lambda_1) e^(-lambda_1) d lambda_1 $)
#ceq($ = integral_0^infinity (lambda_1^2 - 2 lambda_1 + 2) e^(-lambda_1) d lambda_1 - 2 integral_0^infinity e^(-2 lambda_1) d lambda_1 = Gamma (3) - 2 Gamma (2) + 2 - 2/2 = 1. quad "(ii)" $)
取 (i) 与 (ii) 之积，得 1，结果得证。]

#heading(level: 3, outlined: true, bookmarked: true)[8.2.1　矩阵变量 gamma 矩阵与 Wishart 矩阵的特征值：实情形]

设 $W_1$ 与 $W_2$ 为两个 $p times p$ 实正定矩阵变量随机变量，独立服从参数分别为 $(alpha_1, B)$ 与 $(alpha_2, B)$ 的矩阵变量 gamma 分布。当 $alpha_j = m_j/2$（$m_j >= p$，$j = 1, 2$），$m_1, m_2 = p, p + 1, dots$，且 $B = 1/2 I$ 时，$W_1$ 与 $W_2$ 分别独立服从自由度 $m_1$ 与 $m_2$ 的 Wishart 分布；参见此前关于消除矩阵变量 Wishart 分布中尺度参数矩阵 $Sigma > O$ 的讨论。考虑行列式方程
#eqn("8.2.5", $ |W_1 - lambda W_2| = 0 => |W_2^(-1/2) W_1 W_2^(-1/2) - lambda I| = 0. $)
因此 $lambda$ 是 $U_2 = W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值。定理 8.1.1 已证明 $U_2 = W_2^(-1/2) W_1 W_2^(-1/2)$ 服从参数为 $alpha_1$ 与 $alpha_2$ 的实矩阵变量 2 型 beta 随机变量，其密度为
#eqn("8.2.6", $ f_u (U_2) = (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |U_2|^(alpha_1 - (p + 1)/2) |I + U_2|^(-(alpha_1 + alpha_2)), $)
对 $U_2 > O$，$Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），且在别处为零。注意此分布不含尺度参数矩阵 $B$。用特征值表示 $U_2$ 并利用 (8.2.4)，可得如下结果：

#thm("8.2.2")[设 $lambda_1 > lambda_2 > dots.c > lambda_p > 0$ 为行列式方程 (8.2.5) 的不同根，或等价地，各 $lambda_j$ 为 $U_2 = W_2^(-1/2) W_1 W_2^(-1/2)$（如 (8.2.5) 所定义）的特征值。则在整个正交群 $O_p$ 上积分后，$lambda_1, dots, lambda_p$ 的联合密度（记作 $g_1 (D)$，$D = "diag"(lambda_1, dots, lambda_p)$）为
#eqn("8.2.7", $ g_1 (D) &= (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) { product_(j=1)^p lambda_j^(alpha_1 - (p + 1)/2) } { product_(j=1)^p (1 + lambda_j)^(-(alpha_1 + alpha_2)) } times pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (lambda_i - lambda_j) } d D, \
    &quad d D \
    &= d lambda_1 ∧ dots.c ∧ d lambda_p. $)]

#proof[对 (8.2.6) 给出的 $U_2$ 密度应用变换 $U_2 = P D P'$，$P P' = I$，$P' P = I$，其中 $P$ 为唯一正交矩阵，由定理 8.2.1，把正交矩阵 $P$ 对应的微分元素积分后有
#ceq($ d U_2 = pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (lambda_i - lambda_j) } d D. $)
把 $|U_2| = lambda_1 dots.c lambda_p$ 与 $|I + U_2| = (1 + lambda_1) dots.c (1 + lambda_p)$ 代入 (8.2.6)，即得结论。]

#note("8.2.1")[当定理 8.2.2 中 $alpha_1 = m_1/2$，$alpha_2 = m_2/2$，$m_j >= p$，$m_1, m_2 = p, p + 1, dots$ 时，得到自由度为 $m_1$ 与 $m_2$、参数矩阵为 $1/2 I_p$ 的实 Wishart 矩阵的相应结果。]

#exmp("8.2.4")[设 $p times p$ 实矩阵 $X$ 具有参数 $alpha = (p + 1)/2$、$beta = (p + 1)/2$ 的实矩阵变量 2 型 beta 密度。则其特征值 $lambda_1 > lambda_2 > dots.c > lambda_p > 0$ 的联合密度，或 $D = "diag"(lambda_1, dots, lambda_p)$ 的密度（记作 $g_1 (D)$）为
#ceq($ g_1 (D) = (Gamma_p (p + 1))/([Gamma_p ((p + 1)/2)]^2) pi^(p^2/2)/(Gamma_p (p/2)) { product_(j=1)^p (1 + lambda_j)^(-(p + 1)) } { product_(i < j) (lambda_i - lambda_j) }. $)
验证 $p = 2$ 时 $g_1 (D)$ 是密度。]

#sol[考虑 $p = 2$ 时的总积分。常数部分为
#ceq($ (Gamma_p (p + 1))/([Gamma_p ((p + 1)/2)]^2) pi^(p^2/2)/(Gamma_p (p/2)) = (Gamma_2 (3))/([Gamma_2 (3/2)]^2) pi^2/(Gamma_2 (2/2)) = (sqrt(pi) Gamma (3) Gamma (5/2))/(pi [Gamma (3/2) Gamma (1)]^2) pi^2/(sqrt(pi) Gamma (1) Gamma (1/2)) = (sqrt(pi)(2)(3/2)(1/2) sqrt(pi))/(pi (1/4) pi) pi^2/(sqrt(pi) sqrt(pi)) = 6, quad "(i)" $)
而积分部分计算如下：
#ceq($ integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) (lambda_1 - lambda_2)/((1 + lambda_1)^3 (1 + lambda_2)^3) d lambda_1 ∧ d lambda_2 $)
#ceq($ = integral_0^infinity lambda_1/(1 + lambda_1)^3 (integral_0^(lambda_1) 1/(1 + lambda_2)^3 d lambda_2) d lambda_1 - integral_0^infinity 1/(1 + lambda_1)^3 (integral_0^(lambda_1) lambda_2/(1 + lambda_2)^3 d lambda_2) d lambda_1. quad "(ii)" $)
(ii) 中关于 $lambda_2$ 的第一个积分为
#ceq($ integral_(lambda_2 = 0)^(lambda_1) 1/(1 + lambda_2)^3 d lambda_2 = 1/2 [1 - 1/(1 + lambda_1)^2]; $)
再对 $lambda_1$ 积分得
#ceq($ 1/2 integral_0^infinity lambda_1/(1 + lambda_1)^3 [1 - 1/(1 + lambda_1)^2] d lambda_1 = 1/2 { (Gamma (2) Gamma (1))/(Gamma (3)) - (Gamma (2) Gamma (3))/(Gamma (5)) } = 1/2 { 1/2 - 1 } = 5/24. quad "(iii)" $)
现在分部积分后，(ii) 中关于 $lambda_2$ 的第二个积分为
#ceq($ integral_(lambda_2 = 0)^(lambda_1) lambda_2/(1 + lambda_2)^3 d lambda_2 = 1/2 [-lambda_1/(1 + lambda_1)^2 + 1 - 1/(1 + lambda_1)]; $)
再对 $lambda_1$ 积分得
#ceq($ -1/2 integral_0^infinity 1/(1 + lambda_1)^3 [-lambda_1/(1 + lambda_1)^2 + 1 - 1/(1 + lambda_1)] d lambda_1 = 1/2 { (Gamma (2) Gamma (3))/(Gamma (5)) - 1/2 + 1/3 } = -1/24. quad "(iv)" $)
合并 (iii) 与 (iv)，其和为
#ceq($ 5/24 - 1/24 = 1/6. quad "(v)" $)
最后，(i) 与 (v) 之积为 1，这就验证了 $p = 2$ 时 $f (D)$ 确为密度。]
