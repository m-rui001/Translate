#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.2]

#numlist((
  [利用定理 4.2.3 证明 (7.2.9)。],
  [对 $p = 2$ 推导 (7.2.15) 中行列式的精确密度。],
  [验证 (7.2.18) 与 (7.2.19) 中的结果。],
  [推导 (7.2a.12) 中的归一化常数 $tilde(c)_1$ 与 (7.2a.13) 中的 $tilde(c)_2$。],
  [通过对 $tilde(X)$ 积分推导 (7.2a.14) 中的 $tilde(c)_3$。],
  [利用 Stirling 近似计算习题 7.2.4 中的 $tilde(c)_1$ 与 $tilde(c)_2$，然后证明结果与习题 7.2.5 中的一致。],
  [在复情形推导（陈述并证明）与引理 7.2.1 和 7.2.2 对应的引理。],
))

#heading(level: 2, outlined: true, bookmarked: true)[7.3　实矩形矩阵变量 1 型与 2 型 Beta 密度]

从实情形开始。设 $A > O$ 为 $p times p$，$B > O$ 为 $q times q$，其中 $A, B$ 为实常矩阵。设 $X = (x_(i j))$ 为 $p times q$、$q >= p$ 矩阵，其元素 $x_(i j)$ 为不同实标量变量，$X$ 满秩 $p$。则 $A^(1/2) X B X' A^(1/2) > O$ 为实正定，其中 $A^(1/2)$ 是正定矩阵 $A$ 的正定平方根。设 $|(dot.c)|$ 在 $(dot.c)$ 为实或复时表示 $(dot.c)$ 的行列式，在 $(dot.c)$ 位于复域时 $|det(dot.c)|$ 表示其行列式的绝对值。考虑如下密度：
#eqn("7.3.1", $ g_1 (X) = C_1 |A^(1/2) X B X' A^(1/2)|^gamma |I - A^(1/2) X B X' A^(1/2)|^(beta - (p + 1)/2) $)
其中 $A > O$，$B > O$，$I - A^(1/2) X B X' A^(1/2) > O$，$Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，且在别处 $g_1 = 0$，$C_1$ 为归一化常数。相应地，$U = A^(1/2) X B X' A^(1/2) > O$ 且 $I - U > O$，即 $U$ 与 $I - U$ 都正定。现在作变换 $Y = A^(1/2) X B^(1/2)$ 与 $S = Y Y'$。像 7.2 节矩形矩阵变量 gamma 密度那样处理，并借助实正定矩阵变量 1 型 beta 积分计算关于 $S$ 的最后部分，得到归一化常数
#eqn("7.3.2", $ C_1 = |A|^(q/2) |B|^(p/2) (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2 + beta))/(Gamma_p (beta) Gamma_p (gamma + q/2)) $)
对 $A > O$，$B > O$，$Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$。通常与统计密度相关的参数为实数，$gamma$ 与 $beta$ 也是如此；不过这里对一般复参数陈述条件。当 $X$ 的密度如 $g_1$ 所给时，$Y = A^(1/2) X B^(1/2)$ 的密度为
#eqn("7.3.3", $ g_2 (Y) = (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2 + beta))/(Gamma_p (beta) Gamma_p (gamma + q/2)) |Y Y'|^gamma |I - Y Y'|^(beta - (p + 1)/2) $)
对 $Re (gamma + q/2) > (p - 1)/2$，$Y Y' > O$，$I - Y Y' > O$，且在别处 $g_2 = 0$。当 $X$ 具有 (7.3.1) 所指定的密度时，$S = Y Y'$ 的密度为
#eqn("7.3.4", $ g_3 (S) = (Gamma_p (gamma + q/2 + beta))/(Gamma_p (beta) Gamma_p (gamma + q/2)) |S|^(gamma + q/2 - (p + 1)/2) |I - S|^(beta - (p + 1)/2) $)
对 $Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，$S > O$，$I - S > O$，且在别处 $g_3 = 0$；这就是通常的实矩阵变量 1 型 beta 密度。注意到密度 $g_1 (X)$ 也可由 7.2 节引入的实矩阵变量 gamma 情形路径形式得到。

#exmp("7.3.1")[设 $U_1 = A^(1/2) X B X' A^(1/2)$，$U_2 = X B X'$，$U_3 = B^(1/2) X' A X B^(1/2)$，$U_4 = X' A X$。若 $X$ 具有 (7.3.1) 给出的矩形矩阵变量 1 型 beta 密度，在可能时求 $U_1, U_2, U_3, U_4$ 的密度。]

#sol[矩阵 $U_1$ 已出现在 $X$ 的密度 (7.3.1) 中。现在需把 $X$ 的密度转换为 $U_1$ 的密度。考虑变换 $Y = A^(1/2) X B^(1/2)$，$S = Y Y' = U_1$，$S$ 的密度由 (7.3.4) 给出。因此 $U_1$ 具有参数为 $gamma + q/2$ 与 $beta$ 的实矩阵变量 1 型 beta 密度。现在应用上述相同变换但取 $A = I$，(7.3.4) 中的密度（即 $U_2$ 的密度）变为
#ceq($ g_3 (U_2) d U_2 = (Gamma_p (gamma + q/2 + beta))/(Gamma_p (gamma + q/2) Gamma (beta)) |A|^(gamma + q/2) |U_2|^(gamma + q/2 - (p + 1)/2) |I - A U_2|^(beta - (p + 1)/2) d U_2 quad "(i)" $)
对 $Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，$A > O$，$U_2 > O$，$I - A^(1/2) U_2 A^(1/2) > O$，且在别处为零；因此 $U_2$ 具有参数为 $(gamma + q/2, beta)$、尺度矩阵为 $A > O$ 的尺度化实矩阵变量 1 型 beta 分布。当 $q > p$ 时，$X' A X$ 与 $B^(1/2) X' A X B^(1/2)$ 均为半正定矩阵，其行列式为零。因此当 $q > p$ 时密度不存在。当 $q = p$ 时，$U_3$ 具有参数为 $(gamma + p/2, beta)$ 的 $q times q$ 实矩阵变量 1 型 beta 分布；$U_4$ 是 1 型 beta 矩阵变量的尺度化版本，其密度形如 (i)，其中 $B$ 为尺度矩阵且 $p, q$ 互换。至此解毕。]

#heading(level: 3, outlined: true, bookmarked: true)[7.3.1　任意矩]

$U = A^(1/2) X B X' A^(1/2)$ 的行列式的任意 $h$ 阶矩可由 (7.3.2) 中的归一化常数得到，因为取 $h$ 阶矩时唯一的变化是把 $gamma$ 变为 $gamma + h$。因此
#eqn("7.3.5", $ EE[|U|^h] = EE[|Y Y'|^h] = EE[|S|^h] = (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) (Gamma_p (gamma + q/2 + beta))/(Gamma_p (gamma + q/2 + beta + h)) $)
#eqn("7.3.6", $ = product_(j=1)^p (Gamma (gamma + q/2 - (j - 1)/2 + h))/(Gamma (gamma + q/2 - (j - 1)/2)) (Gamma (gamma + q/2 + beta - (j - 1)/2))/(Gamma (gamma + q/2 + beta - (j - 1)/2 + h)) $)
#eqn("7.3.7", $ = EE[u_1^h] EE[u_2^h] dots.c EE[u_p^h] $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma + q/2 - (j - 1)/2, beta)$（$j = 1, dots, p$）的相互独立实标量 1 型 beta 随机变量，条件是 $Re (beta) > (p - 1)/2$ 且 $Re (gamma + q/2) > (p - 1)/2$。

#heading(level: 3, outlined: true, bookmarked: true)[7.3.2　特例：$p = 1$]

对 $p = 1$，令正定 $1 times 1$ 矩阵 $A$ 为标量 $b > 0$，$X$ 为 $1 times q$ 且等于 $(x_1, dots, x_q)$。则
#ceq($ A X B X' = b (x_1, dots, x_q) B mat(x_1; dots.v; x_q) $)
是实二次型，其矩阵为 $B > O$。令 $Y = X B^(1/2)$，$d Y = |B|^(1/2) d X$，则 $Y$ 的密度（记作 $g_4 (Y)$）为
#eqn("7.3.8", $ g_4 (Y) &= b^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (gamma + q/2 + beta))/(Gamma (gamma + q/2) Gamma (beta)) |Y Y'|^gamma times |I - b Y Y'|^(beta - 1), quad Y Y' > O, quad I \
    &quad - b Y Y' > O, quad Re (gamma + q/2) > 0, quad Re (beta) > 0 $)
#ceq($ = b^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (gamma + q/2 + beta))/(Gamma (gamma + q/2) Gamma (beta)) [y_1^2 + dots.c + y_q^2]^gamma [1 - b (y_1^2 + dots.c + y_q^2)]^(beta - 1), quad Y = (y_1, dots, y_q), $)
对 $b > 0$，$Re (gamma + 1) > 0$，$Re (beta) > 0$，$1 - b (y_1^2 + dots.c + y_q^2) > 0$，且在别处 $g_4 = 0$。(7.3.8) 中密度的形式颇受关注，因为它出现在多个研究领域中。在可靠性研究中，元件寿命的一个流行模型对应 (7.3.8) 中标量情形与多元情形均取 $gamma = 0$ 的形式。在涉及某些几何概率问题时，若考虑独立同分布的等向随机点，随机点分布的一个流行模型是 1 型 beta 形式，即 $gamma = 0$ 时的 (7.3.8)。假设 $gamma = 0$ 所得到的早期结果，以及几何概率问题中 $gamma != 0$ 的新情形，在 Mathai (1999) 第 4 章中讨论。我们将 (7.3.8) 取作 $p = 1$ 时实矩形矩阵变量 1 型 beta 密度的标准形式（$X$ 为 $p times q$、$q >= p$ 的秩 $p$ 实矩阵）。为验证 (7.3.8) 中的归一化常数，可应用定理 4.2.3。令 $S = Y Y'$，$d Y = pi^(q/2)/(Gamma (q/2)) |S|^(q/2 - 1) d S$；将其代入 (7.3.8) 中的 $d Y$，借助实矩阵变量 1 型 beta 积分（此情形为实标量 1 型 beta 积分）对 $S$ 积分，总积分等于 1；因此 (7.3.8) 中的常数部分确为归一化常数。此情形下 $S = Y Y'$ 的密度为
#eqn("7.3.9", $ g_5 (S) = b^(gamma + q/2) (Gamma (gamma + q/2 + beta))/(Gamma (gamma + q/2) Gamma (beta)) |S|^(gamma + q/2 - 1) |I - b S|^(beta - 1) $)
对 $S > O$，$b > 0$，$Re (gamma + q/2) > 0$，$Re (beta) > 0$，且在别处 $g_5 = 0$。注意到这个 $S$ 实际上是实标量变量。

由 (7.3.8) 可得实标量情形（即 $p = 1$ 且 $q = 1$）密度的 1 型 beta 形式：
#eqn("7.3.10", $ g_6 (y_1) = b^(gamma + 1/2) (Gamma (gamma + 1/2 + beta))/(Gamma (gamma + 1/2) Gamma (beta)) [y_1^2]^gamma [1 - b y_1^2]^(beta - 1), $)
对 $b > 0$，$beta > 0$，$gamma + 1/2 > 0$，$-1/sqrt(b) < y_1 < 1/sqrt(b)$，且在别处 $g_6 = 0$。当支撑为 $0 < y_1 < 1/sqrt(b)$ 时，上述对称密度乘以二。

#heading(level: 2, outlined: true, bookmarked: true)[7.3a　矩形矩阵变量 1 型 Beta 密度：复情形]

考虑如下函数：
#eqn("7.3a.1", $ tilde(g)_1 (tilde(X)) = tilde(C)_1 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma |det(I - A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^(beta - p) $)
对 $A > O$，$B > O$，$Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，$I - A^(1/2) tilde(X) B tilde(X)^* A^(1/2) > O$，且在别处 $tilde(g)_1 = 0$。归一化常数可按实矩形矩阵变量情形计算。令 $tilde(Y) = A^(1/2) tilde(X) B^(1/2)$，从而 $tilde(S) = tilde(Y) tilde(Y)^*$，再利用复矩阵变量 1 型 beta 积分对 $tilde(S)$ 积分，得到归一化常数
#eqn("7.3a.2", $ tilde(C)_1 = |det(A)|^q |det(B)|^p (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) $)
对 $Re (gamma + q) > p - 1$，$Re (beta) > p - 1$，$A > O$，$B > O$。

#heading(level: 3, outlined: true, bookmarked: true)[7.3a.1　1 型 beta 密度的不同版本：复情形]

由 (7.3a.1) 所指定的密度及某些相关变换可得下述密度。$tilde(Y) = A^(1/2) tilde(X) B^(1/2)$ 的密度为
#eqn("7.3a.3", $ tilde(g)_2 (tilde(Y)) = (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) |det(tilde(Y) tilde(Y)^*)|^gamma |det(I - tilde(Y) tilde(Y)^*)|^(beta - p) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，$I - tilde(Y) tilde(Y)^* > O$，且在别处 $tilde(g)_2 = 0$。$tilde(S) = tilde(Y) tilde(Y)^*$ 的密度如下：
#eqn("7.3a.4", $ tilde(g)_3 (tilde(S)) = (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) |det(tilde(S))|^(gamma + q - p) |det(I - tilde(S))|^(beta - p) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，$tilde(S) > O$，$I - tilde(S) > O$，且在别处 $tilde(g)_3 = 0$。

#heading(level: 3, outlined: true, bookmarked: true)[7.3a.2　多元 1 型 beta 密度：复情形]

当 $p = 1$ 时，$tilde(X)$ 为 $1 times q$ 向量 $(tilde(x)_1, dots, tilde(x)_q)$，$1 times 1$ 矩阵 $A$ 记作 $b > 0$。所得密度结构与 (7.3a.1) 相同，只是把 $p$ 替换为 1、$A$ 替换为 $b > 0$：
#eqn("7.3a.5", $ tilde(g)_4 (tilde(X)) = tilde(C)_2 |det(tilde(X) B tilde(X)^*)|^gamma |det(I - b tilde(X) B tilde(X)^*)|^(beta - 1) $)
对 $B > O$，$b > 0$，$Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，$I - b tilde(X) B tilde(X)^* > O$，且在别处 $tilde(g)_4 = 0$，其中归一化常数 $tilde(C)_2$ 为
#eqn("7.3a.6", $ tilde(C)_2 = b^(gamma + q) |det(B)| (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) $)
对 $b > 0$，$B > O$，$Re (beta) > 0$，$Re (gamma + q) > 0$。令 $tilde(Y) = tilde(X) B^(1/2)$，故 $d tilde(Y) = |det(B)| d tilde(X)$，则 $tilde(Y)$ 的密度化为
#eqn("7.3a.7", $ tilde(g)_5 (tilde(Y)) = b^(gamma + q) (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) |det(tilde(Y) tilde(Y)^*)|^gamma |det(I - b tilde(Y) tilde(Y)^*)|^(beta - 1) $)
#eqn("7.3a.8", $ = b^(gamma + q) (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) [|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2]^gamma [1 - b (|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2)]^(beta - 1) $)
对 $Re (beta) > 0$，$Re (gamma + q) > 0$，$1 - b (|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2) > 0$，且在别处 $tilde(g)_5 = 0$。(7.3a.8) 中的形式适用于各领域中出现的若干问题，正如 (7.3.8) 在实域中的情形。然而，复域中的几何概率问题似乎尚未被表述。令 $tilde(S) = tilde(Y) tilde(Y)^*$，此情形下 $tilde(S)$ 是实标量，记作 $s$，其密度为
#eqn("7.3a.9", $ tilde(g)_6 (s) = b^(gamma + q) (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) s^(gamma + q - 1) (1 - b s)^(beta - 1), quad b > 0 $)
对 $Re (beta) > 0$，$Re (gamma + q) > 0$，$s > 0$，$1 - b s > 0$，且在别处 $tilde(g)_6 = 0$。因此 $s$ 是参数为 $(gamma + q, beta)$、尺度因子为 $b > 0$ 的实标量 1 型 beta 随机变量。注意在实情形，分布也是标量 1 型 beta 随机变量，但第一参数不同，为 $gamma + q/2$，而第二参数与尺度因子仍为 $beta$ 与 $b$。

#exmp("7.3a.1")[对 $b = 5$，$p = 1$，$q = 2$，$beta = 3$，$gamma = 4$，$tilde(X) = [tilde(x)_1, tilde(x)_2] = [x_1 + i y_1, x_2 + i y_2]$（$x_j, y_j$ 为实变量，$j = 1, 2$，$i = sqrt(-1)$），$B = mat(3, 1 + i; 1 - i, 1)$，写出 (7.3a.5) 的显式密度。]

#sol[注意到 $B = B^*$，故 $B$ 为 Hermitian 矩阵。其顺序主子式为 $|(3)| = 3 > 0$ 且
#ceq($ abs(mat(3, 1 + i; 1 - i, 1)) = (3)(1) - (1 + i)(1 - i) = 3 - 2 = 1 > 0, $)
故 $B$ 也正定。令 $Q = tilde(X) B tilde(X)^*$，则
#ceq($ Q &= 3 (x_1 + i y_1)(x_1 - i y_1) + (1)(x_2 + i y_2)(x_2 - i y_2) + (1 + i)(x_1 + i y_1)(x_2 - i y_2) \
    &quad + (1 - i)(x_2 + i y_2)(x_1 - i y_1) $)
#ceq($ = 3 (x_1^2 + y_1^2) + (x_2^2 + y_2^2) + (1 + i)[x_1 x_2 + y_1 y_2 - i (x_1 y_2 - x_2 y_1)] + (1 - i)[x_1 x_2 + y_1 y_2 - i (x_2 y_1 - x_1 y_2)] $)
#ceq($ = 3 (x_1^2 + y_1^2) + (x_2^2 + y_2^2) + 2 (x_1 x_2 + y_1 y_2) + 2 (x_1 y_2 - x_2 y_1). quad "(i)" $)
归一化常数为
#ceq($ b^(gamma + q) |det(B)| (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) = 5^6 (1) (Gamma (2))/pi^2 (Gamma (9))/(Gamma (6) Gamma (3)) = 5^6/pi^2 dot (1! dot 8!)/(5! dot 2!) = (168 dot 5^6)/pi^2. quad "(ii)" $)
于是 (7.3a.5) 的显式形式为
#ceq($ tilde(g)_4 (tilde(X)) = (168 dot 5^6)/pi^2 Q^3 [1 - 5 Q]^2, quad 1 - 3 Q > 0, quad Q > 0, $)
且在别处为零，其中 $Q$ 如 (i) 所给。它是尺度因子为 5 的多元广义 1 型复变量 beta 密度。注意到尽管 $tilde(X)$ 为复矩阵，$tilde(g)_4 (tilde(X))$ 仍为实值。]

#heading(level: 3, outlined: true, bookmarked: true)[7.3a.3　复情形中的任意矩]

再次考虑具有 (7.3a.1) 所指定密度的复 $p times q$、$q >= p$ 满秩 $p$ 矩阵变量随机变量 $tilde(X)$。令 $tilde(U) = A^(1/2) tilde(X) B tilde(X)^* A^(1/2)$。现在对任意 $h$ 确定 $tilde(U)$ 的行列式绝对值的 $h$ 阶矩，即 $EE[|det(tilde(U))|^h]$。如前，注意到取期望时唯一的变化是把参数 $gamma$ 替换为 $gamma + h$，因此矩可由 (7.3a.2) 中的归一化常数得到。于是
#eqn("7.3a.10", $ EE[|det(tilde(U))|^h] = (tilde(Gamma)_p (gamma + q + h))/(tilde(Gamma)_p (gamma + q)) (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q + beta + h)) $)
#eqn("7.3a.11", $ = product_(j=1)^p (Gamma (gamma + q + h - (j - 1)))/(Gamma (gamma + q - (j - 1))) (Gamma (gamma + q + beta - (j - 1)))/(Gamma (gamma + q + beta - (j - 1) + h)) $)
#eqn("7.3a.12", $ = EE[u_1]^h EE[u_2]^h dots.c EE[u_p]^h $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma + q - (j - 1), beta)$（$j = 1, dots, p$）的相互独立实标量 1 型 beta 随机变量。结果与实情形相同，只是参数略有不同：实域中参数为 $(gamma + q/2 - (j - 1)/2, beta)$，$j = 1, dots, p$。因此复情形中 $tilde(U)$ 的行列式绝对值具有如下结构表示：
#eqn("7.3a.13", $ |det(tilde(U))| = |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))| = |det(tilde(Y) tilde(Y)^*)| = |det(tilde(S))| = u_1 dots.c u_p $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma + q - (j - 1), beta)$（$j = 1, dots, p$）的相互独立实标量 1 型 beta 随机变量。

现在考虑复情形中的标量 1 型 beta 密度。在 (7.3a.8) 中令 $p = 1$、$q = 1$，有
#eqn("7.3a.14", $ tilde(g)_7 (tilde(y)_1) = b^(gamma + 1) 1/pi (tilde(Gamma) (gamma + 1 + beta))/(tilde(Gamma) (gamma + 1) tilde(Gamma) (beta)) [|tilde(y)_1|^2]^gamma [1 - b |tilde(y)_1|^2]^(beta - 1), quad tilde(y)_1 = y_11 + i y_12 $)
#ceq($ = b^(gamma + 1) 1/pi (Gamma (gamma + 1 + beta))/(Gamma (gamma + 1) Gamma (beta)) [y_11^2 + y_12^2]^gamma [1 - b (y_11^2 + y_12^2)]^(beta - 1) $)
对 $b > 0$，$Re (beta) > 0$，$Re (gamma) > -1$，$-infinity < y_(1 j) < infinity$，$j = 1, 2$，$1 - b (y_11^2 + y_12^2) > 0$，且在别处 $tilde(g)_7 = 0$。与先前一样，可作极坐标变换 $y_11 = r cos theta$，$y_12 = r sin theta$ 验证 (7.3a.14) 中的归一化常数。

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.3]

#numlist((
  [推导 (7.3.2) 中的归一化常数 $C_1$，并验证 (7.3.3) 与 (7.3.4) 中的归一化常数。],
  [由 $EE[|A^(1/2) X B X' A^(1/2)|^h]$ 或其他方法推导 $|X B X'|$ 的 $h$ 阶矩。那么对应于 (7.3.7) 的结构表示是什么？],
  [由 (7.3.7) 或其他方法，对情形 (1)：$p = 2$；(2)：$p = 3$，推导 $|U|$ 的精确密度。],
  [写出 (7.3.6) 中参数 $gamma$ 与 $beta$ 的条件，使得对某个 $p >= 4$ 容易计算 $|U|$ 的精确密度。],
  [利用一般极坐标变换计算 (7.3.8) 中的归一化常数。],
  [计算 (7.3a.2) 中的归一化常数。],
  [对 (1)：$p = 2$；(2)：$p = 3$，推导 (7.3a.13) 中 $|det(tilde(U))|$ 的精确密度。],
))

#heading(level: 2, outlined: true, bookmarked: true)[7.4　实矩形矩阵变量 2 型 Beta 密度]

考虑满秩 $p$ 的 $p times q$、$q >= p$ 矩阵 $X$ 及如下相关密度：
#eqn("7.4.1", $ g_8 (X) = C_3 |A X B X'|^gamma |I + A X B X'|^(-(gamma + q/2 + beta)) $)
其中 $A > O$，$B > O$，$Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，且在别处 $g_8 = 0$。归一化常数可写为
#eqn("7.4.2", $ C_3 = |A|^(q/2) |B|^(p/2) (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2 + beta))/(Gamma_p (gamma + q/2) Gamma_p (beta)) $)
对 $A > O$，$B > O$，$Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$。令 $Y = A^(1/2) X B^(1/2)$，其密度记作 $g_9 (Y)$，为
#eqn("7.4.3", $ g_9 (Y) = (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2 + beta))/(Gamma_p (gamma + q/2) Gamma_p (beta)) |Y Y'|^gamma |I + Y Y'|^(-(gamma + q/2 + beta)) $)
对 $Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，且在别处 $g_9 = 0$。于是 $S = Y Y'$ 的密度化为
#eqn("7.4.4", $ g_10 (S) = (Gamma_p (gamma + q/2 + beta))/(Gamma_p (gamma + q/2) Gamma_p (beta)) |S|^(gamma + q/2 - (p + 1)/2) |I + S|^(-(gamma + q/2 + beta)), $)
对 $Re (beta) > (p - 1)/2$，$Re (gamma + q/2) > (p - 1)/2$，且在别处 $g_10 = 0$。

#heading(level: 3, outlined: true, bookmarked: true)[7.4.1　多元情形中的实 2 型 beta 密度]

考虑 (7.4.1) 中 $p = 1$ 且 $A = b > 0$ 的情形。所得密度结构相同，只是把 $A$ 替换为 $b$，$X$ 为 $1 times q$ 向量 $(x_1, dots, x_q)$。令 $Y = X B^(1/2)$，得到 $Y = (y_1, dots, y_q)$ 的如下密度（记作 $g_11 (Y)$）：
#eqn("7.4.5", $ g_11 = b^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (gamma + q/2 + beta))/(Gamma (gamma + q/2) Gamma (beta)) [y_1^2 + dots.c + y_q^2]^gamma times [1 + b (y_1^2 + dots.c + y_q^2)]^(-(gamma + q/2 + beta)) $)
对 $b > 0$，$Re (gamma + q/2) > 0$，$Re (beta) > 0$，且在别处 $g_11 = 0$。(7.4.5) 中出现的密度称为实矩形矩阵变量 2 型 beta 密度的标准形式。此情形取 $A = b > 0$，$Y = X B^(1/2)$。在 (7.4.1) 中假设 $p = 1$、$q = 1$、$A = b > 0$、$B = 1$ 时，实标量情形的实 2 型 beta 密度的标准形式是什么？此情形由 (7.4.5) 可见
#eqn("7.4.6", $ g_12 (y_1) = b^(gamma + 1/2) (Gamma (gamma + 1/2 + beta))/(Gamma (gamma + 1/2) Gamma (beta)) [y_1^2]^gamma [1 + b y_1^2]^(-(gamma + 1/2 + beta)), quad -infinity < y_1 < infinity, $)
对 $Re (beta) > 0$，$Re (gamma + 1/2) > 0$，$b > 0$，且在别处 $g_12 = 0$。

#heading(level: 3, outlined: true, bookmarked: true)[7.4.2　实矩形矩阵变量 2 型 beta 密度中的矩]

令 $U = A^(1/2) X B X' A^(1/2)$，$U$ 的行列式的 $h$ 阶矩 $EE[|U|^h]$（$h$ 任意）是什么？计算 $EE[|U|^h]$ 时，参数 $gamma$ 替换为 $gamma + h$，其余参数不变。于是由归一化常数可得 $h$ 阶矩：
#eqn("7.4.7", $ EE[|U|^h] = (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) (Gamma_p (beta - h))/(Gamma_p (beta)) $)
#eqn("7.4.8", $ = product_(j=1)^p (Gamma (gamma + q/2 - (j - 1)/2 + h))/(Gamma (gamma + q/2 - (j - 1)/2)) (Gamma (beta - (j - 1)/2 - h))/(Gamma (beta - (j - 1)/2)) $)
#eqn("7.4.9", $ = EE[u_1^h] EE[u_2^h] dots.c EE[u_p^h] $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma + q/2 - (j - 1)/2, beta - (j - 1)/2)$（$j = 1, dots, p$）的相互独立实标量 2 型 beta 随机变量。也就是说，(7.4.9) 或 (7.4.10) 给出 $U$ 的行列式的结构表示
#eqn("7.4.10", $ |U| = |A^(1/2) X B X' A^(1/2)| = |Y Y'| = |S| = u_1 dots.c u_p $)
其中各 $u_j$ 是如上所指定的相互独立实标量 2 型 beta 随机变量。

#exmp("7.4.1")[对 $p = 2$ 及一般参数 $gamma, q, beta$，计算 $u = |A^(1/2) X B X' A^(1/2)|$ 的密度，其中 $X$ 具有实矩形矩阵变量 2 型 beta 密度，参数矩阵 $A > O$ 为 $p times p$、$B > O$ 为 $q times q$，$X$ 为 $p times q$、$q >= p$ 的秩 $p$ 矩阵。]

#sol[$u$ 的一般 $h$ 阶矩可由 (7.4.8) 确定。令 $p = 2$，有
#ceq($ EE[u^h] = (Gamma (gamma + q/2 - 1/2 + h) Gamma (gamma + q/2 + h))/(Gamma (gamma + q/2 - 1/2) Gamma (gamma + q/2)) (Gamma (beta - 1/2 - h) Gamma (beta - h))/(Gamma (beta - 1/2) Gamma (beta)) quad "(i)" $)
对 $-gamma - q/2 + 1/2 < Re (h) < beta - 1/2$，$beta > 1/2$，$gamma + q/2 > 1/2$。由于四对 gamma 函数相差 $1/2$，可应用 gamma 函数的倍乘公式合并它们，即
#ceq($ Gamma (z) Gamma (z + 1/2) = pi^(1/2) 2^(1 - 2 z) Gamma (2 z). quad "(ii)" $)
在 (i) 的第一组 gamma 比中取 $z = gamma + q/2 - 1/2 + h$ 与 $z = gamma + q/2 - 1/2$，在第二组 gamma 比中取 $z = beta - 1/2 - h$ 与 $z = beta - 1/2$。于是有
#ceq($ (Gamma (gamma + q/2 - 1/2 + h) Gamma (gamma + q/2 + h))/(Gamma (gamma + q/2 - 1/2) Gamma (gamma + q/2)) = (pi^(1/2) 2^(1 - 2 gamma - q + 1 - 2 h) Gamma (2 gamma + q - 1 + 2 h))/(pi^(1/2) 2^(1 - 2 gamma - q + 1) Gamma (2 gamma + q - 1)) = 2^(-2 h) (Gamma (2 gamma + q - 1 + 2 h))/(Gamma (2 gamma + q - 1)) quad "(iii)" $)
#ceq($ (Gamma (beta - 1/2 - h) Gamma (beta - h))/(Gamma (beta - 1/2) Gamma (beta)) = (pi^(1/2) 2^(1 - 2 beta + 1 + 2 h) Gamma (2 beta - 1 - 2 h))/(pi^(1/2) 2^(1 - 2 beta + 1) Gamma (2 beta - 1)) = 2^(2 h) (Gamma (2 beta - 1 - 2 h))/(Gamma (2 beta - 1)), quad "(iv)" $)
(iii) 与 (iv) 之积给出 $u$ 的 $h$ 阶矩的如下简化表示：
#ceq($ EE[u^h] = (Gamma (2 gamma + q - 1 + 2 h))/(Gamma (2 gamma + q - 1)) (Gamma (2 beta - 1 - 2 h))/(Gamma (2 beta - 1)). $)
现在，由于 $EE[u^h] = EE[u^(1/2)]^(2 h) equiv EE[y^t]$，其中 $y = u^(1/2)$，$t = 2 h$，有
#ceq($ EE[y^t] = (Gamma (2 gamma + q - 1 + t))/(Gamma (2 gamma + q - 1)) (Gamma (2 beta - 1 - t))/(Gamma (2 beta - 1)). quad "(v)" $)
由于 (v) 中 $t$ 任意，该矩表达式唯一确定 $y$ 的密度。相应地，$y$ 具有参数为 $(2 gamma + q - 1, 2 beta - 1)$ 的实标量 2 型 beta 分布，故其密度（记作 $f (y)$）为
#ceq($ f (y) d y = (Gamma (2 gamma + q + 2 beta - 2))/(Gamma (2 gamma + q - 1) Gamma (2 beta - 1)) y^(2 gamma + q - 2) (1 + y)^(-(2 gamma + q + 2 beta - 2)) d y $)
#ceq($ = (Gamma (2 gamma + q + 2 beta - 2))/(Gamma (2 gamma + q - 1) Gamma (2 beta - 1)) 1/2 u^(-1/2) u^(gamma + q/2 - 1) (1 + u^(1/2))^(-(2 gamma + q + 2 beta - 2)) d u. $)
于是 $u$ 的密度（记作 $g (u)$）为
#ceq($ g (u) = 1/2 (Gamma (2 gamma + q + 2 beta - 2))/(Gamma (2 gamma + q - 1) Gamma (2 beta - 1)) u^((gamma + q - 1)/2 - 1) (1 + u^(1/2))^(-(2 gamma + q + 2 beta - 2)) $)
对 $0 <= u < infinity$，且在别处为零，原参数条件不变。容易验证 $g (u)$ 是密度。]

#heading(level: 3, outlined: true, bookmarked: true)[7.4.3　实情形中的路径推广]

把 (7.2.16) 所指定的 $f_10 (X)$ 在本节重新记作 $g_13 (X)$：
#eqn("7.4.11", $ g_13 (X) = C_4 |A X B X'|^gamma |I - a (1 - alpha) A^(1/2) X B X' A^(1/2)|^(eta/(1 - alpha)) $)
对 $A > O$，$B > O$，$eta > 0$，$a > 0$，$alpha < 1$，$1 - a (1 - alpha) A^(1/2) X B X' A^(1/2) > O$，且在别处 $g_13 = 0$，其中 $C_4$ 为归一化常数。注意到当 $alpha < 1$ 时 $a (1 - alpha) > 0$，故 (7.4.11) 中的模型是 (7.3.1) 所考虑实矩形矩阵变量 1 型 beta 密度的推广。当 $alpha < 1$ 时，归一化常数 $C_4$ 具有 (7.2.18) 所给的形式。当 $alpha > 1$ 时，可写 $1 - alpha = -(alpha - 1)$，故 (7.4.11) 中 $-a (1 - alpha) = a (alpha - 1) > 0$（$alpha > 1$），指数 $eta/(1 - alpha)$ 变为 $-eta/(alpha - 1)$；于是 (7.4.11) 中的模型成为 (7.4.1) 所给矩形矩阵变量 2 型 beta 密度的如下推广：
#eqn("7.4.12", $ g_14 (X) = C_5 |A X B X'|^gamma |I + a (alpha - 1) A^(1/2) X B X' A^(1/2)|^(-eta/(alpha - 1)) $)
对 $A > O$，$B > O$，$eta > 0$，$a > 0$，$alpha > 1$，且在别处 $g_14 = 0$。归一化常数 $C_5$ 不同于 1 型情形的归一化常数；实际上，2 型情形的归一化常数可由 (7.2.19) 得到。(7.4.12) 中的模型是 (7.4.1) 所考虑实矩形矩阵变量 2 型 beta 模型的推广。当 $alpha -> 1$ 时，(7.4.11) 中的模型收敛到 (7.2.5) 中实矩形矩阵变量 gamma 模型的广义形式，即
#eqn("7.4.13", $ g_15 (X) = C_6 |A X B X'|^gamma e^(-a eta "tr"(A X B X')) $)
其中
#eqn("7.4.14", $ C_6 = (a eta)^(p (gamma + q/2)) |A|^(q/2) |B|^(p/2) (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2)) $)
对 $a > 0$，$eta > 0$，$A > O$，$B > O$，$Re (gamma + q/2) > (p - 1)/2$，且在别处 $g_15 = 0$。(7.4.11) 所给模型的更多性质已在 4.2 节给出。实矩形矩阵变量路径模型由 Mathai (2005) 引入。

#heading(level: 2, outlined: true, bookmarked: true)[7.4a　复矩形矩阵变量 2 型 Beta 密度]

考虑复域中满秩的 $p times q$、$q >= p$ 矩阵 $tilde(X)$ 及如下相关密度：
#eqn("7.4a.1", $ tilde(g)_8 (tilde(X)) = tilde(C)_3 |det(A tilde(X) B tilde(X)^*)|^gamma |det(I + A tilde(X) B tilde(X)^*)|^(-(beta + gamma + q)) $)
对 $A > O$，$B > O$，$Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，且在别处 $tilde(g)_8 = 0$，其中 $tilde(C)_3$ 为归一化常数。令
#ceq($ tilde(Y) = A^(1/2) tilde(X) B^(1/2) => d tilde(Y) = |det(A)|^q |det(B)|^p d tilde(X), $)
并作变换
#ceq($ tilde(S) = tilde(Y) tilde(Y)^* => d tilde(Y) = pi^(q p)/(tilde(Gamma)_p (q)) |det(tilde(S))|^(q - p) d tilde(S). $)
则利用复矩阵变量 2 型 beta 积分计算关于 $tilde(S)$ 的积分，即
#eqn("7.4a.2", $ integral_(tilde(S)) |det(tilde(S))|^(gamma + q - p) |det(I + tilde(S))|^(-(beta + gamma + q)) d tilde(S) = (tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta))/(tilde(Gamma)_p (gamma + q + beta)) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$。归一化常数 $tilde(C)_3$ 以及 $tilde(Y)$ 与 $tilde(S)$ 的密度可由上述步骤确定。归一化常数为
#eqn("7.4a.3", $ tilde(C)_3 = |det(A)|^q |det(B)|^p (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$。$tilde(Y)$ 的密度（记作 $tilde(g)_9 (tilde(Y))$）为
#eqn("7.4a.4", $ tilde(g)_9 (tilde(Y)) = (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) |det(tilde(Y) tilde(Y)^*)|^gamma |det(I + tilde(Y) tilde(Y)^*)|^(-(gamma + q + beta)) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，且在别处 $tilde(g)_9 = 0$。$tilde(S)$ 的密度（记作 $tilde(g)_10 (tilde(S))$）为
#eqn("7.4a.5", $ tilde(g)_10 (tilde(S)) = (tilde(Gamma)_p (gamma + q + beta))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (beta)) |det(tilde(S))|^(gamma + q - p) |det(I + tilde(S))|^(-(beta + gamma + q)) $)
对 $Re (beta) > p - 1$，$Re (gamma + q) > p - 1$，且在别处 $tilde(g)_10 = 0$。

#heading(level: 3, outlined: true, bookmarked: true)[7.4a.1　多元复 2 型 beta 密度]

如 7.3a 节，考虑 (7.4a.1) 中 $p = 1$ 的特例。令 $1 times 1$ 矩阵 $A$ 记作 $b > 0$，$1 times q$ 向量 $tilde(X) = (tilde(x)_1, dots, tilde(x)_q)$。则
#ceq($ A tilde(X) B tilde(X)^* = b tilde(X) B tilde(X)^* = b (tilde(x)_1, dots, tilde(x)_q) B mat(tilde(x)_1^*; dots.v; tilde(x)_q^*) equiv b tilde(U) quad "(a)" $)
其中标量情形的星号只表示复共轭。注意到当 $p = 1$ 时，$tilde(U) = tilde(X) B tilde(X)^*$ 是正定 Hermitian 型，其密度（记作 $tilde(g)_11 (tilde(U))$）为
#eqn("7.4a.6", $ tilde(g)_11 (tilde(U)) = b^(gamma + q) |det(B)| (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) |det(tilde(U))|^gamma |det(I + b tilde(U))|^(-(gamma + q + beta)) $)
对 $Re (beta) > 0$，$Re (gamma + q) > 0$，$b > 0$，且在别处 $tilde(g)_11 = 0$。现在令 $tilde(X) B^(1/2) = tilde(Y) = (tilde(y)_1, dots, tilde(y)_q)$，$tilde(Y)$ 的密度（记作 $tilde(g)_12 (tilde(Y))$）为
#eqn("7.4a.7", $ tilde(g)_12 (tilde(Y)) = b^(gamma + q) (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) [|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2]^gamma [1 + b (|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2)]^(-(gamma + q + beta)) $)
对 $Re (beta) > 0$，$Re (gamma + q) > 0$，$b > 0$，且在别处 $tilde(g)_12 = 0$。(7.4a.7) 中的常数可借助定理 4.2a.3 或 $(2 n)$ 元实极坐标变换验证为归一化常数，留作读者练习。

#exmp("7.4a.1")[对 $p = 2$，$gamma = 2$，$q = 3$，$b = 3$，$beta = 2$，给出 (7.4a.7) 中复多元密度的显式表示。]

#sol[归一化常数（记作 $tilde(c)$）为
#ceq($ tilde(c) = b^(gamma + q) (tilde(Gamma) (q))/pi^q (tilde(Gamma) (gamma + q + beta))/(tilde(Gamma) (gamma + q) tilde(Gamma) (beta)) = 3^5 (Gamma (3))/pi^3 (Gamma (7))/(Gamma (5) Gamma (2)) = 3^5 (2!)/pi^3 (6!)/(4! dot 1!) = (60 dot 3^5)/pi^3. quad "(i)" $)
令 $tilde(y)_1 = y_11 + i y_12$，$tilde(y)_2 = y_21 + i y_22$，$tilde(y)_3 = y_31 + i y_32$（$y_(1 j), y_(2 j), y_(3 j)$，$j = 1, 2$ 为实数，$i = sqrt(-1)$），
#ceq($ Q = |tilde(y)_1|^2 + |tilde(y)_2|^2 + |tilde(y)_3|^2 = (y_11^2 + y_12^2) + (y_21^2 + y_22^2) + (y_31^2 + y_32^2). quad "(ii)" $)
于是所求密度（按 (7.4a.7) 记作 $tilde(g)_12 (tilde(Y))$）为
#ceq($ tilde(g)_12 (tilde(Y)) = tilde(c) Q^2 (1 + 3 Q)^(-7), quad -infinity < y_(i j) < infinity, quad i = 1, 2, 3, quad j = 1, 2, $)
其中 $tilde(c)$ 如 (i) 所给，$Q$ 如 (ii) 所给。至此解毕。]

(7.4a.6) 中的密度称为一般形式的复多元 2 型 beta 密度，(7.4a.7) 称为标准形式的复多元 2 型 beta 密度。注意到这些只是 2 型 beta 密度多元情形的一种形式。把单变量函数推广到多元时，并不存在唯一的多元类似物。对应于指定边缘函数或统计问题中的边缘密度，存在大量多元函数。例如在后一情形，对于某些指定边缘分布有无穷多个可能的 copula。Copula 实际上概括了随机变量之间存在的各种相依关系。我们已经看到，单变量 1 型与 2 型 beta 密度向多元情形的一组推广是 1 型与 2 型 Dirichlet 密度及其扩展。(7.4a.6) 与 (7.4a.7) 中出现的密度则是复情形下多元 2 型 beta 密度的另一版本。

当 (7.4a.7) 中 $q = 1$ 时，所得分布是什么？此密度的标准形式变为下式（记作 $tilde(g)_13 (tilde(y)_1)$）：
#eqn("7.4a.8", $ tilde(g)_13 (tilde(y)_1) = b^(gamma + 1) 1/pi (Gamma (gamma + beta + 1))/(Gamma (gamma + 1) Gamma (beta)) [|tilde(y)_1|^2]^gamma [1 + b |tilde(y)_1|^2]^(-(gamma + 1 + beta)) $)
对 $Re (beta) > 0$，$Re (gamma + 1) > 0$，$b > 0$，且在别处 $tilde(g)_13 = 0$。现在验证它确为密度函数。令 $tilde(y)_1 = y_11 + i y_12$，$y_11$ 与 $y_12$ 为实标量，$i = sqrt(-1)$。当 $tilde(y)_1$ 位于复平面时，$-infinity < y_(1 j) < infinity$，$j = 1, 2$。作极坐标变换：令 $y_11 = r cos theta$，$y_12 = r sin theta$，$d y_11 ∧ d y_12 = r d r ∧ d theta$，$0 <= r < infinity$，$0 < theta <= 2 pi$。(7.4a.8) 函数部分的积分给出
#ceq($ integral_(tilde(y)_1) |tilde(y)_1|^(2 gamma) [1 + |tilde(y)_1|^2]^(-(gamma + 1 + beta)) d tilde(y)_1 = integral_(-infinity)^infinity integral_(-infinity)^infinity [y_11^2 + y_12^2]^gamma [1 + b (y_11^2 + y_12^2)]^(-(gamma + 1 + beta)) d y_11 ∧ d y_12 $)
#ceq($ = integral_(theta=0)^(2 pi) integral_(r=0)^infinity [r^2]^gamma [1 + b r^2]^(-(gamma + 1 + beta)) r d theta ∧ d r = (2 pi) 1/2 integral_(t=0)^infinity t^gamma (1 + b t)^(-(gamma + 1 + beta)) d t $)
它等于
#ceq($ pi b^(-(gamma + 1)) (Gamma (gamma + 1) Gamma (beta))/(Gamma (gamma + 1 + beta)). $)
这就证明了 (7.4a.8) 所指定的函数是密度。

#heading(level: 3, outlined: true, bookmarked: true)[7.4a.2　复 2 型 beta 密度中的任意矩]

考虑 (7.4a.1) 中 $|det(tilde(U))| = |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|$ 的 $h$ 阶矩。由于积分时唯一的变化是把 $gamma$ 替换为 $gamma + h$，$h$ 阶矩可由 (7.4a.2) 中的归一化常数得到：
#eqn("7.4a.9", $ EE[|det(tilde(U))|^h] = (Gamma_p (gamma + q + h))/(Gamma_p (gamma + q)) (Gamma_p (beta - h))/(Gamma_p (beta)) $)
#eqn("7.4a.10", $ = product_(j=1)^p (Gamma (gamma + q - (j - 1) + h))/(Gamma (gamma + q - (j - 1))) (Gamma (beta - (j - 1) - h))/(Gamma (beta - (j - 1))) $)
#eqn("7.4a.11", $ = EE[u_1^h] dots.c EE[u_p^h] $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma + q - (j - 1), beta - (j - 1))$（$j = 1, dots, p$）的相互独立实标量 2 型 beta 随机变量。因此 $|det(tilde(U))|$ 具有结构表示
#eqn("7.4a.12", $ |det(tilde(U))| = |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))| = |det(tilde(Y) tilde(Y)^*)| = |det(tilde(S))| = u_1 dots.c u_p $)
其中 $u_1, dots, u_p$ 如前所定义。复标量 2 型 beta 随机变量的密度由 (7.4a.8) 给出。

#heading(level: 3, outlined: true, bookmarked: true)[7.4a.3　复矩形矩阵变量 1 型 beta 密度的路径版本]

考虑 (7.2a.12) 所指定的模型，即
#eqn("7.4a.13", $ tilde(g)_14 (tilde(X)) = tilde(C)_4 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma |det(I - a (1 - alpha) A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^(eta/(1 - alpha)) $)
对 $a > 0$，$alpha < 1$，$A > O$，$B > O$，$eta > 0$，$I - a (1 - alpha) A^(1/2) tilde(X) B tilde(X)^* A^(1/2) > O$，且在别处 $tilde(g)_14 = 0$，其中 $tilde(C)_4$ 为 (7.2a.15) 给出的归一化常数。当 $alpha < 1$ 时，(7.4a.13) 中的模型是 (7.3a.1) 所考虑复矩形矩阵变量 1 型 beta 模型的推广。当 $alpha > 1$ 时，写 $1 - alpha = -(alpha - 1)$（$alpha > 1$），并把 $tilde(g)_14$ 重新表示为
#eqn("7.4a.14", $ tilde(g)_15 (tilde(X)) = tilde(C)_5 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma |det(I + a (alpha - 1) A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^(-eta/(alpha - 1)) $)
对 $a > 0$，$alpha > 1$，$eta > 0$，$A > O$，$B > O$，且在别处 $tilde(g)_15 = 0$，其中归一化常数 $tilde(C)_5$ 与 (7.2a.16) 中的相同。注意到 (7.4a.14) 中的模型是 (7.4.1) 中复矩形矩阵变量 2 型 beta 模型的推广。当 $alpha -> 1$ 时，(7.4a.13) 与 (7.4a.14) 中的模型都收敛到如下模型：
#eqn("7.4a.15", $ tilde(g)_16 (tilde(X)) = tilde(C)_6 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma e^(-a eta "tr"(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))) $)
对 $a > 0$，$eta > 0$，$A > O$，$B > O$，且在别处 $tilde(g)_16 = 0$，其中归一化常数 $tilde(C)_6$ 与 (7.2a.17) 中的相同。(7.4a.15) 所指定的模型是 (7.2a.1) 所考虑复矩形矩阵变量 gamma 模型的推广。因此（7.4a.13）中的模型包含全部三个模型（7.4a.13）、（7.4a.14）与（7.4a.15），它们分别是 (7.3a.1)、(7.4a.1) 与 (7.2a.1) 所给模型的推广。复域中的路径模型（即 (7.4a.13)）由 Mathai 与 Provost (2006) 引入。路径模型的更多性质已在 7.2a 节讨论。

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.4]

#numlist((
  [按指示或以其他方法推导 (7.4a.3) 中的归一化常数 $tilde(C)_3$。],
  [通过对 $tilde(Y)$ 积分，证明 (7.4a.4) 是密度。],
  [利用 (1)：定理 4.2a.3；(2)：$(2 n)$ 元实极坐标变换，计算 (7.4a.7) 中的归一化常数。],
  [给定 (7.4.5) 中的标准实矩阵变量 2 型 beta 模型，计算 $y_1, dots, y_r$（$r < p$）的边缘联合密度。],
  [对 $p = 1$ 与 $q = 2$，计算 (7.4a.4) 中的密度显式形式。],
  [给定 (7.4a.7) 中的标准复矩阵变量 2 型 beta 模型，计算 $tilde(y)_1, dots, tilde(y)_r$（$r < p$）的联合边缘密度。],
  [对情形 (1)：$p = 1$；(2)：$p = 2$，推导 (7.4a.12) 中 $|det(tilde(U))|$ 的密度。],
  [对 (1)：$p = 2$；(2)：$p = 3$，推导 (7.4.10) 中 $|U|$ 的密度。],
))
