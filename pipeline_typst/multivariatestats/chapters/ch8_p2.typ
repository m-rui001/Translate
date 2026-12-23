#import "../template.typ": *
#import "../figures.typ": *

复域中可得到平行结果。设 $tilde(W)_1$ 与 $tilde(W)_2$ 为独立分布的 $p times p$ 复矩阵变量 gamma 随机变量，参数为 $(alpha_1, tilde(B))$ 与 $(alpha_2, tilde(B))$，$tilde(B) = tilde(B)^* > O$，$Re (alpha_j) > p - 1$，$j = 1, 2$。考虑行列式方程
#eqn("8.2a.3", $ |det(tilde(W)_1 - lambda tilde(W)_2)| = 0 => |det(tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2) - lambda I)| = 0. $)
由定理 8.1a.1，$tilde(U)_2 = tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2)$ 具有参数为 $(alpha_1, alpha_2)$ 的复矩阵变量 2 型 beta 分布，其密度为
#eqn("8.2a.4", $ tilde(f)_u (tilde(U)_2) = (tilde(Gamma)_p (alpha_1 + alpha_2))/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) |det(tilde(U)_2)|^(alpha_1 - p) |det(I + tilde(U)_2)|^(-(alpha_1 + alpha_2)) $)
对 $tilde(U)_2 = tilde(U)_2^* > O$，$Re (alpha_j) > p - 1$（$j = 1, 2$），且在别处为零。注意 $tilde(U)_2$ 的分布不含尺度参数矩阵 $tilde(B) > O$，且 $tilde(W)_1, tilde(W)_2$ 为 Hermitian 正定矩阵，故其特征值 $lambda_1 > dots.c > lambda_p > 0$（假定互不相同）为实正数。用特征值表示 $tilde(U)_2$ 并利用 (8.2a.1)，可得如下结果：

#thm("8.2a.2")[设 $tilde(U)_2 = tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2)$ 及其不同特征值 $lambda_1 > dots.c > lambda_p > 0$ 如行列式方程 (8.2a.3) 所定义。则对唯一酉矩阵 $tilde(Q)$（$tilde(Q) tilde(Q)^* = I$，$tilde(Q)^* tilde(Q) = I$，使 $tilde(U)_2 = tilde(Q) D tilde(Q)^*$，$D = "diag"(lambda_1, dots, lambda_p)$）的微分元素积分后，$lambda_1, dots, lambda_p$ 的联合密度（记作 $tilde(g)_1 (tilde(D))$）为
#eqn("8.2a.5", $ &tilde(g)_1 (D) d D \
    &= (tilde(Gamma)_p (alpha_1 + alpha_2))/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) { product_(j=1)^p lambda_j^(alpha_1 - p) } { product_(j=1)^p (1 + lambda_j)^(-(alpha_1 + alpha_2)) } times { product_(i < j) |lambda_i - lambda_j|^2 } pi^(p(p - 1))/(tilde(Gamma)_p (p)) d D, \
    &quad d D \
    &= d lambda_1 ∧ dots.c ∧ d lambda_p, $)
其中
#eqn("8.2a.6", $ tilde(Gamma)_p (alpha) = pi^(p(p - 1)/2) Gamma (alpha) Gamma (alpha - 1) dots.c Gamma (alpha - p + 1), quad Re (alpha) > p - 1. $)]

#exmp("8.2a.3")[设 $p times p$ 矩阵 $tilde(X)$ 具有参数 $(alpha = p, beta = p)$ 的复矩阵变量 2 型 beta 密度，其特征值为 $lambda_1 > dots.c > lambda_p > 0$，联合密度记作 $tilde(g)_1 (D)$，$D = "diag"(lambda_1, dots, lambda_p)$。则
#ceq($ tilde(g)_1 (D) = (tilde(Gamma)_p (2 p))/([tilde(Gamma)_p (p)]^2) pi^(p(p - 1))/(tilde(Gamma)_p (p)) { product_(j=1)^p 1/(1 + lambda_j)^(2 p) } { product_(i < j) (lambda_i - lambda_j)^2 }. $)
验证 $p = 2$ 时 $tilde(g)_1 (D)$ 是密度。]

#sol[由于总积分应为 1，对 $lambda_j$ 积分。常数部分为
#ceq($ (tilde(Gamma)_p (2 p))/([tilde(Gamma)_p (p)]^2) pi^(p(p - 1))/(tilde(Gamma)_p (p)) = (tilde(Gamma)_2 (4))/([tilde(Gamma)_2 (2)]^2) pi^2/(tilde(Gamma)_2 (2)) = (pi Gamma (4) Gamma (3))/(pi^2) pi^2/(pi) = 12. quad "(i)" $)
现在考虑关于 $lambda_1, lambda_2$ 的积分，注意 $(lambda_1 - lambda_2)^2 = lambda_1^2 + lambda_2^2 - 2 lambda_1 lambda_2$：
#ceq($ integral_(lambda_1 = 0)^infinity integral_(lambda_2 = 0)^(lambda_1) (lambda_1^2 + lambda_2^2 - 2 lambda_1 lambda_2)/((1 + lambda_1)^4 (1 + lambda_2)^4) d lambda_1 ∧ d lambda_2 = integral_0^infinity lambda_1^2/(1 + lambda_1)^4 (integral_0^(lambda_1) 1/(1 + lambda_2)^4 d lambda_2) d lambda_1 $)
#ceq($ + integral_0^infinity 1/(1 + lambda_1)^4 (integral_0^(lambda_1) lambda_2^2/(1 + lambda_2)^4 d lambda_2) d lambda_1 - 2 integral_0^infinity lambda_1/(1 + lambda_1)^4 (integral_0^(lambda_1) lambda_2/(1 + lambda_2)^4 d lambda_2) d lambda_1. quad "(ii)" $)
(ii) 中关于 $lambda_2$ 的积分分别为
#ceq($ integral_(lambda_2 = 0)^(lambda_1) 1/(1 + lambda_2)^4 d lambda_2 = 1/3 [1 - 1/(1 + lambda_1)^3], quad "(iii)" $)
#ceq($ integral_(lambda_2 = 0)^(lambda_1) lambda_2^2/(1 + lambda_2)^4 d lambda_2 = 1/3 [-lambda_1^2/(1 + lambda_1)^3 - lambda_1/(1 + lambda_1)^2 + 1 - 1/(1 + lambda_1)], quad "(iv)" $)
#ceq($ integral_(lambda_2 = 0)^(lambda_1) lambda_2/(1 + lambda_2)^4 d lambda_2 = 1/3 [-lambda_1/(1 + lambda_1)^3 + 1/2 - 1/2 1/(1 + lambda_1)^2]. quad "(v)" $)
再对 $lambda_1$ 积分得
#ceq($ integral_0^infinity lambda_1^2/(1 + lambda_1)^4 1/3 [1 - 1/(1 + lambda_1)^3] d lambda_1 = 1/3 { (Gamma (3) Gamma (1))/(Gamma (4)) - (Gamma (3) Gamma (4))/(Gamma (7)) }, quad "(vi)" $)
#ceq($ integral_0^infinity 1/(1 + lambda_1)^4 1/3 [-lambda_1^2/(1 + lambda_1)^3 - lambda_1/(1 + lambda_1)^2 + 1 - 1/(1 + lambda_1)] d lambda_1 &= -1/3 { (Gamma (3) Gamma (4))/(Gamma (7)) } + (Gamma (2) Gamma (4))/(Gamma (6)) \
    &quad - (Gamma (1) Gamma (3))/(Gamma (4)) + (Gamma (1) Gamma (4))/(Gamma (5)), quad "(vii)" $)
#ceq($ &-2 integral_0^infinity lambda_1/(1 + lambda_1)^4 1/3 [-lambda_1/(1 + lambda_1)^3 + 1/2 - 1/2 1/(1 + lambda_1)^2] d lambda_1 \
    &= 1/3 { (2 Gamma (3) Gamma (4))/(Gamma (7)) - (Gamma (2) Gamma (2))/(Gamma (4)) + (Gamma (2) Gamma (4))/(Gamma (6)) }. quad "(viii)" $)
把 (vi)、(vii)、(viii) 相加，得
#ceq($ 1/3 { (2 Gamma (3) Gamma (1))/(Gamma (4)) - (Gamma (1) Gamma (4))/(Gamma (5)) - (Gamma (2) Gamma (2))/(Gamma (4)) } = 1/3 { 3! - 1/4 - 1/3! } = 1/12. quad "(ix)" $)
(ix) 与 (i) 之积为 1，结果得证。注意由于 $2 p$ 为正整数，当 2 型 beta 密度的第一参数 $alpha$ 等于 $p$ 时，分部积分法对一般 $p$ 也适用；然而 $product_(i < j) (lambda_i - lambda_j)$ 对一般 $p$ 较难处理。]

#exmp("8.2a.4")[对 $p = 3$，$alpha_1 = 4$，$alpha_2 = 3$，给出 (8.2a.5) 的显式表示。]

#sol[对 $p = 3$，$alpha_1 - p = 4 - 3 = 1$，$alpha_1 + alpha_2 = 4 + 3 = 7$，$p(p - 1) = 6$。常数部分为
#ceq($ (tilde(Gamma)_p (alpha_1 + alpha_2))/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) pi^(p(p - 1))/(tilde(Gamma)_p (p)) &= (tilde(Gamma)_3 (7))/(tilde(Gamma)_3 (4) tilde(Gamma)_3 (3)) pi^6/(tilde(Gamma)_3 (3)) \
    &= (Gamma (7) Gamma (6) Gamma (5))/(pi^3 [Gamma (4) Gamma (3) Gamma (2)][Gamma (3) Gamma (2) Gamma (1)]) times pi^6/(pi^3 Gamma (3) Gamma (2) Gamma (1)) \
    &= 43200, quad "(i)" $)
函数部分为
#ceq($ { product_(j=1)^p lambda_j^(alpha_1 - p) } { product_(j=1)^p (1 + lambda_j)^(-(alpha_1 + alpha_2)) } = (lambda_1 lambda_2 lambda_3) [(1 + lambda_1)(1 + lambda_2)(1 + lambda_3)]^(-7) quad "(ii)" $)
与
#ceq($ product_(i < j) (lambda_i - lambda_j)^2 = (lambda_1 - lambda_2)^2 (lambda_1 - lambda_3)^2 (lambda_2 - lambda_3)^2 quad "(iii)" $)
之积。把 (i)、(ii)、(iii) 相乘即得答案。]

#heading(level: 3, outlined: true, bookmarked: true)[8.2.2　实情形中的另一种方法]

本节介绍 Anderson (2003) 给出的另一种方法。先讨论实情形。设 $W_1$ 与 $W_2$ 为独立分布的 $p times p$ 实矩阵变量 gamma 随机变量，参数为 $(alpha_1, B)$、$(alpha_2, B)$，$B > O$，$Re (alpha_j) > (p - 1)/2$，$j = 1, 2$。考虑行列式方程
#eqn("8.2.8", $ |W_1 - lambda W_2| &= 0 \
    &=> |W_1 - mu (W_1 + W_2)| \
    &= 0 \
    &=> |W_1 - mu/(1 - mu) W_2| \
    &= 0 \
    &=> |(W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2) - mu I| \
    &= 0, $)
其中 $lambda = mu/(1 - mu)$。因此 $mu$ 是 $U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2)$ 的特征值。由定理 8.1.1，$W_1$ 与 $W_2$ 的联合密度（记作 $f (W_1, W_2)$）可写作
#eqn("8.2.9", $ f (W_1, W_2) = g (U_1) g_1 (U_3) $)
其中 $U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2)$ 与 $U_3 = W_1 + W_2$ 相互独立。此外，
#eqn("8.2.10", $ g (U_1) = (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) |U_1|^(alpha_1 - (p + 1)/2) |I - U_1|^(alpha_2 - (p + 1)/2), quad O < U_1 < I, $)
对 $Re (alpha_j) > (p - 1)/2$（$j = 1, 2$），且在别处 $g (U_1) = 0$，是实矩阵变量 1 型 beta 密度；而
#eqn("8.2.11", $ g_1 (U_3) = |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) |U_3|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"(B U_3)) $)
对 $B > O$，$Re (alpha_1 + alpha_2) > (p - 1)/2$，且在别处 $g_1 (U_3) = 0$，是参数为 $(alpha_1 + alpha_2, B)$ 的实矩阵变量 gamma 密度，$B > O$。现在考虑变换 $U_1 = P D P'$，$P P' = I$，$P' P = I$，其中 $D = "diag"(mu_1, dots, mu_p)$，$mu_1 > dots.c > mu_p > 0$ 为实正定矩阵 $U_1$ 的不同特征值，正交矩阵 $P$ 唯一。给定 (8.2.10) 所指定的 $U_1$ 密度，在把对应于 $P$ 的微分元素积分后，$mu_1, dots, mu_p$ 的联合密度（记作 $g_4 (D)$）为
#eqn("8.2.12", $ g_4 (D) d D = (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) { product_(j=1)^p mu_j^(alpha_1 - (p + 1)/2) } { product_(j=1)^p (1 - mu_j)^(alpha_2 - (p + 1)/2) } times pi^(p^2/2)/(Gamma_p (p/2)) { product_(i < j) (mu_i - mu_j) } d D. $)
因此有如下结果：

#thm("8.2.3")[(8.2.8) 中行列式方程的特征值 $mu_1 > dots.c > mu_p > 0$ 的联合密度由 (8.2.12) 中出现的表达式给出，它等于 (8.2.7) 所指定的密度。]

#proof[定理 8.1.1 已证明 $U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2)$ 具有 (8.2.10) 给出的实矩阵变量 1 型 beta 密度。现在作变换 $U_1 = P D P'$，其中 $D = "diag"(mu_1, dots, mu_p)$，正交矩阵 $P$ 唯一。于是由定理 8.2.2 得第一部分。由 (8.2.8) 有 $lambda = mu/(1 - mu)$ 或 $mu = lambda/(1 + lambda)$，且 $d mu = 1/(1 + lambda)^2 d lambda$，$mu = 1 - 1/(1 + lambda)$。注意到 $product_(i < j) (mu_i - mu_j) = product_(i < j) (lambda_i - lambda_j)/((1 + lambda_i)(1 + lambda_j))$，且在此乘积的分母中，对 $i = 1, dots, p$，$1 + lambda_i$ 出现 $p - 1$ 次。$1/(1 + lambda_i)$ 的指数为 $(alpha_1 - (p + 1)/2) + (alpha_2 - (p + 1)/2) + 2 + (p - 1) = alpha_1 + alpha_2$。把这些值代入 (8.2.12)，即与 (8.2.7) 完全一致，证毕。]

#exmp("8.2.5")[对 $p = 3$，$alpha_1 = 4$，$alpha_2 = 3$，给出 (8.2.12) 的显式表示。]

#sol[注意 $(p + 1)/2 = (3 + 1)/2 = 2$，$alpha_1 - (p + 1)/2 = 4 - 2 = 2$，$alpha_2 - (p + 1)/2 = 3 - 2 = 1$。常数部分为
#ceq($ (Gamma_p (alpha_1 + alpha_2))/(Gamma_p (alpha_1) Gamma_p (alpha_2)) pi^(p^2/2)/(Gamma_p (p/2)) = (Gamma_3 (7))/(Gamma_3 (4) Gamma_3 (3)) pi^(9/2)/(Gamma_3 (3/2)) $)
#ceq($ = ((6!)(5!)(11/2)(9/2)(7/2)(5/2)(3/2)(1/2) sqrt(pi))/(pi^(3/2) (3!)(2!)(1!)(5/2)(3/2)(1/2) sqrt(pi) (3/2) 2! (1/2) sqrt(pi) 1!)) times pi^(9/2)/(pi^(3/2) (1/2) sqrt(pi) sqrt(pi)) = 831600, quad "(i)" $)
函数部分为
#ceq($ { product_(j=1)^p mu_j^(alpha_1 - (p + 1)/2) } { product_(j=1)^p (1 - mu_j)^(alpha_2 - (p + 1)/2) } = (mu_1 mu_2 mu_3)^2 [(1 - mu_1)(1 - mu_2)(1 - mu_3)]^1 quad "(ii)" $)
与
#ceq($ product_(i < j) (mu_i - mu_j) = (mu_1 - mu_2)(mu_1 - mu_3)(mu_2 - mu_3) quad "(iii)" $)
之积。(i)、(ii)、(iii) 相乘即得答案。]

#heading(level: 3, outlined: true, bookmarked: true)[8.2.3　实情形中特征向量的联合密度]

为建立特征向量的联合密度，我们按如下步骤进行，起始方程为 $|W_1 - lambda W_2| = 0$。设 $lambda_j$ 为此方程的根，$Y_j$ 为相应向量。则
#eqn("8.2.13", $ W_1 Y_j &= lambda_j W_2 Y_j \
    &=> (W_1 + lambda_j W_1) Y_j \
    &= lambda_j (W_1 + W_2) Y_j \
    &=> W_1 Y_j \
    &= lambda_j/(1 + lambda_j) (W_1 + W_2) Y_j \
    &= mu_j (W_1 + W_2) Y_j quad "(i)" \
    &=> (W_1 + W_2)^(-1) W_1 Y_j \
    &= mu_j Y_j. quad "(ii)" $)
这表明 $Y_j$ 是对应于 $(W_1 + W_2)^(-1) W_1$（或等价地，$(W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2) = U_1$，它是实矩阵变量 1 型 beta 随机变量）的特征值 $mu_j$ 的特征向量。由于各 $mu_j$ 互不相同且 $mu_1 > dots.c > mu_p > 0$，矩阵对称，特征向量 $Y_1, dots, Y_p$ 相互正交。考虑方程
#ceq($ W_1 Y_j = mu_j (W_1 + W_2) Y_j. quad "(iii)" $)
对 $i != j$，也有
#ceq($ W_1 Y_i = mu_i (W_1 + W_2) Y_i. quad "(iv)" $)
用 $Y_i'$ 左乘 (iii)，用 $Y_j'$ 左乘 (iv)，并注意到 $W_1' = W_1$，可得 $(Y_i' W_1 Y_j)' = Y_j' W_1 Y_i$。由于两者都是实 $1 times 1$ 矩阵且互为转置，它们相等。相减所得右端，得
#ceq($ 0 = mu_j Y_i' (W_1 + W_2) Y_j - mu_i Y_j' (W_1 + W_2) Y_i = (mu_j - mu_i) Y_i' (W_1 + W_2) Y_j. $)
由前述论证 $Y_i' (W_1 + W_2) Y_j = Y_j' (W_1 + W_2) Y_i$，且 $mu_i != mu_j$，故必有
#ceq($ Y_i' (W_1 + W_2) Y_j = 0 quad "for all" i != j. quad "(v)" $)
如下归一化 $Y_j$：
#ceq($ Y_j' (W_1 + W_2) Y_j = 1, quad j = 1, 2, dots, p. quad "(vi)" $)
结合 (v) 与 (vi)，有
#ceq($ Y' (W_1 + W_2) Y = I, quad Y = (Y_1, dots, Y_p), quad "(vii)" $)
其中 $Y$ 为归一化特征向量构成的 $p times p$ 矩阵。因此
#ceq($ W_1 + W_2 = (Y')^(-1) Y^(-1) = Z' Z, quad Z = Y^(-1) => d Y = |Z|^(-2 p) d Z quad "or" quad d Z = |Y|^(-2 p) d Y, $)
这可由定理 1.6.6 得出。我们要求 $Y_1, dots, Y_p$ 的联合密度或 $Y$ 的密度。$W_1 + W_2 = U_3$ 的密度（记作 $g_1 (U_3)$）由 (8.2.11) 给出为
#eqn("8.2.14", $ g_1 (U_3) d U_3 &= |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) |U_3|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"(B U_3)) d U_3 \
    &= |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) |Z' Z|^(alpha_1 + alpha_2 - (p + 1)/2) e^(-"tr"(B Z Z')) d (Z' Z). $)
令 $U_3 = Z' Z$，由 $q = p$ 情形的定理 4.2.3 确定 $d Z$ 与 $d U_3$ 之间的联系。则
#ceq($ d Z = pi^(p^2/2)/(Gamma_p (p/2)) |U_3|^(p/2 - (p + 1)/2) d U_3 => d U_3 = (Gamma_p (p/2))/pi^(p^2/2) |Z' Z|^(1/2) d Z. $)
因此 $Z$ 的密度（记作 $g_z (Z)$）为
#ceq($ g_z (Z) d Z = |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) (Gamma_p (p/2))/pi^(p^2/2) |Z' Z|^(alpha_1 + alpha_2 - p/2) e^(-"tr"(B Z' Z)) d Z, $)
从而 $Y = Z^(-1)$ 的密度（记作 $g_5 (Y)$）为
#eqn("8.2.15", $ g_5 (Y) d Y &= |B|^(alpha_1 + alpha_2)/(Gamma_p (alpha_1 + alpha_2)) |Y|^(-2 p) |Y Y'|^(-(alpha_1 + alpha_2) + p/2) e^(-"tr"(B (Y Y')^(-1))) d Y \
    &= (|B|^(alpha_1 + alpha_2))/(Gamma_p (alpha_1 + alpha_2)) |Y Y'|^(-(alpha_1 + alpha_2 + p/2)) e^(-"tr"(B (Y Y')^(-1))) d Y $)
在别处为零。
于是有如下结果：

#thm("8.2.4")[设 $W_1$ 与 $W_2$ 为独立分布的 $p times p$ 实矩阵变量 gamma 随机变量，参数为 $(alpha_1, B)$、$(alpha_2, B)$，$B > O$，$Re (alpha_j) > (p - 1)/2$，$j = 1, 2$。考虑方程
#ceq($ |W_1 - lambda W_2| = 0 => W_1 Y_j = lambda_j W_2 Y_j, quad j = 1, dots, p, $)
其中 $Y_j$ 是对应于行列式方程根 $lambda_j$ 的向量。设其不同根为 $lambda_1 > dots.c > lambda_p > 0$，它们也是矩阵 $W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值。则特征值 $lambda_1, dots, lambda_p$ 与线性无关正交特征向量 $Y_1, dots, Y_p$ 相互独立分布。特征值 $lambda_1, dots, lambda_p$ 的联合密度由定理 8.2.2 给出，特征向量的联合密度由 (8.2.15) 给出。]

#exmp("8.2.6")[对如下矩阵，说明行列式方程 $|W_1 - lambda W_2| = 0$ 的解也是 $W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值的步骤：
#ceq($ W_1 = mat(3, 1; 1, 3), quad W_2 = mat(2, 1; 1, 2). $)]

#sol[首先判定 $W_1$ 与 $W_2$ 是否正定。显然 $W_1 = W_1'$ 与 $W_2 = W_2'$ 对称，其顺序主子式为正：$|(2)| = 2 > 0$，$abs(mat(2, 1; 1, 2)) = 3 > 0 => W_2 > O$；$|(3)| > 0$，$abs(mat(3, 1; 1, 3)) = 8 > 0 => W_1 > O$。

考虑行列式方程 $|W_1 - lambda W_2| = 0$，即
#ceq($ abs(mat(3, 1; 1, 3) - lambda mat(2, 1; 1, 2)) = (3 - 2 lambda)^2 - (1 - lambda)^2 = 0, quad "(i)" $)
其根为 $lambda_1 = 2$，$lambda_2 = 4/3$。下面确定 $W_2^(-1/2)$。为此计算 $W_2$ 的特征值与特征向量。$W_2$ 的特征值是满足 $|W_2 - nu I| = 0 => (2 - nu)^2 - 1^2 = 0$ 的 $nu$ 值，故 $nu_1 = 3$，$nu_2 = 1$ 是 $W_2$ 的特征值。对应于 $nu_1 = 3$ 的特征向量由一个解 $x_1 = 1, x_2 = 1$ 给出，归一化后得 $Y_1$，其转置为 $Y_1' = 1/sqrt(2) [1, 1]$。类似地，对应于 $nu_2 = 1$ 的特征向量为 $x_1 = 1, x_2 = -1$，归一化后得 $Y_2$，其转置为 $Y_2' = 1/sqrt(2) [1, -1]$。令 $Lambda = "diag"(3, 1)$ 为 $W_2$ 特征值的对角矩阵。则
#ceq($ W_2 [Y_1, Y_2] = [Y_1, Y_2] Lambda => W_2 = 1/2 mat(1, 1; 1, -1) mat(3, 0; 0, 1) mat(1, 1; 1, -1). $)
注意到 $W_2$、$W_2^(-1)$、$W_2^(1/2)$ 与 $W_2^(-1/2)$ 共享相同特征向量 $Y_1, Y_2$。因此
#ceq($ W_2^(1/2) = 1/2 mat(1, 1; 1, -1) mat(sqrt(3), 0; 0, 1) mat(1, 1; 1, -1) => W_2^(-1/2) = 1/2 mat(1, 1; 1, -1) mat(1/sqrt(3), 0; 0, 1) mat(1, 1; 1, -1), $)
且
#ceq($ T = W_2^(-1/2) W_1 W_2^(-1/2) = 1/4 mat(1, 1; 1, -1) mat(1/sqrt(3), 0; 0, 1) mat(1, 1; 1, -1) mat(3, 1; 1, 3) times mat(1, 1; 1, -1) mat(1/sqrt(3), 0; 0, 1) mat(1, 1; 1, -1) = 1/12 mat(20, -4; -4, 20). $)
$T$ 的特征值是方程 $(20 - delta)^2 - 4^2 = 0 => delta_1 = 24$、$delta_2 = 16$ 的解的 $1/12$。因此 $T$ 的特征值为 $24/12 = 2$ 与 $16/12 = 4/3$，正是行列式方程 (i) 的解。这就验证了结果。]

#heading(level: 3, outlined: true, bookmarked: true)[8.2a.2　复情形中的另一种方法]

设 $tilde(W)_1$ 与 $tilde(W)_2$ 为独立分布的 $p times p$ 复矩阵变量 gamma 随机变量，参数为 $(alpha_1, tilde(B))$、$(alpha_2, tilde(B))$，$tilde(B) = tilde(B)^* > O$，$Re (alpha_j) > p - 1$，$j = 1, 2$。考虑行列式方程
#eqn("8.2a.7", $ det(tilde(W)_1 - lambda tilde(W)_2) = 0 => tilde(W)_1 tilde(Y)_j = lambda_j tilde(W)_2 tilde(Y)_j, quad j = 1, dots, p => det(tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2) - lambda I) = 0. $)
设 $tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2) > O$ 的特征值 $lambda_1, dots, lambda_p$ 互不相同，$lambda_1 > dots.c > lambda_p > 0$；注意 Hermitian 矩阵的特征值为实数。我们关心特征值 $lambda_1, dots, lambda_p$ 与特征向量 $tilde(Y)_1, dots, tilde(Y)_p$ 的联合分布。等价地，考虑方程
#eqn("8.2a.8", $ det(tilde(W)_1 - mu (tilde(W)_1 + tilde(W)_2)) = 0 => det(tilde(W)_1 - mu/(1 - mu) tilde(W)_2) = 0, quad lambda = mu/(1 - mu). $)
像实情形那样处理，可见 $tilde(W)_1$ 与 $tilde(W)_2$ 的联合密度 $tilde(f) (tilde(W)_1, tilde(W)_2)$ 可分解为 $tilde(U)_1 = (tilde(W)_1 + tilde(W)_2)^(-1/2) tilde(W)_1 (tilde(W)_1 + tilde(W)_2)^(-1/2)$ 的密度 $tilde(g) (tilde(U)_1)$（它是参数为 $(alpha_1, alpha_2)$ 的复矩阵变量 1 型 beta 随机变量）与 $tilde(U)_3 = tilde(W)_1 + tilde(W)_2$ 的密度 $tilde(g)_1 (tilde(U)_3)$（它是参数为 $(alpha_1 + alpha_2, tilde(B))$ 的复矩阵变量 gamma 密度，$tilde(B) > O$）之积。即
#eqn("8.2a.9", $ tilde(f) (tilde(W)_1, tilde(W)_2) d tilde(W)_1 ∧ d tilde(W)_2 = tilde(g) (tilde(U)_1) tilde(g)_1 (tilde(U)_3) d tilde(U)_1 ∧ d tilde(U)_3 $)
其中
#eqn("8.2a.10", $ tilde(g) (tilde(U)_1) = (tilde(Gamma)_p (alpha_1 + alpha_2))/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) |det(tilde(U)_1)|^(alpha_1 - p) |det(I - tilde(U)_1)|^(alpha_2 - p) $)
对 $O < tilde(U)_1 < I$，$Re (alpha_j) > p - 1$（$j = 1, 2$），且在别处 $tilde(g) = 0$；以及
#eqn("8.2a.11", $ tilde(g)_1 (tilde(U)_3) = |det(B)|^(alpha_1 + alpha_2)/(tilde(Gamma)_p (alpha_1 + alpha_2)) |det(tilde(U)_3)|^(alpha_1 + alpha_2 - p) e^(-"tr"(tilde(B) tilde(U)_3)) $)
对 $tilde(U)_3 = tilde(U)_3^* > O$，$Re (alpha_1 + alpha_2) > p - 1$，$tilde(B) = tilde(B)^* > O$，且在别处为零。注意作变换 $tilde(U)_1 = Q D Q^*$，$Q Q^* = I$，$Q^* Q = I$，$D = "diag"(mu_1, dots, mu_p)$，由 (8.2a.10) 所得 $mu_1, dots, mu_p$ 的联合密度为
#eqn("8.2a.12", $ tilde(g)_2 (D) d D = (tilde(Gamma)_p (alpha_1 + alpha_2))/(tilde(Gamma)_p (alpha_1) tilde(Gamma)_p (alpha_2)) { product_(j=1)^p mu_j^(alpha_1 - p) } { product_(j=1)^p (1 - mu_j)^(alpha_2 - p) } times pi^(p(p - 1))/(tilde(Gamma)_p (p)) { product_(i < j) (mu_i - mu_j)^2 } d D; $)
另见注 8.2a.1。然后注意到把 $lambda = mu/(1 - mu)$ 或 $mu = lambda/(1 + lambda)$ 代入 (8.2a.12) 可得 $lambda_1, dots, lambda_p$ 的联合密度。注意 $d mu_j = 1/(1 + lambda_j)^2 d lambda_j$，$1 - mu_j = 1/(1 + lambda_j)$，且
#ceq($ product_(i < j) (mu_i - mu_j)^2 = product_(i < j) (lambda_i - lambda_j)^2/((1 + lambda_i)^2 (1 + lambda_j)^2) $)
其分母对每个 $j = 1, dots, p$ 含有 $p - 1$ 次 $(1 + lambda_j)^2$。因此 $1/(1 + lambda_j)$ 的最终指数为 $(alpha_1 - p) + (alpha_2 - p) + 2 + 2(p - 1) = alpha_1 + alpha_2$。于是有如下结果：

#thm("8.2a.3")[在复情形，行列式方程 (8.2a.8) 的特征值 $mu_1 > dots.c > mu_p > 0$ 的联合密度由 (8.2a.12) 中出现的表达式给出，它等于 (8.2a.5) 所指定的密度。]

现在考虑特征向量 $tilde(Y)_1, dots, tilde(Y)_p$ 的联合密度，它可由 (8.2a.11) 得到，从而证明特征值集合 $lambda_1, dots, lambda_p$ 与特征向量 $tilde(Y)_1, dots, tilde(Y)_p$ 相互独立分布。为确定特征向量的联合密度，从方程
#ceq($ tilde(W)_1 tilde(Y)_j = mu_j (tilde(W)_1 + tilde(W)_2) tilde(Y)_j, quad j = 1, dots, p, quad "(i)" $)
出发，注意到 $lambda_j$ 与 $mu_j$ 共享同一特征向量 $tilde(Y)_j$。即
#ceq($ tilde(W)_1 tilde(Y)_i = mu_i (tilde(W)_1 + tilde(W)_2) tilde(Y)_i, quad i = 1, dots, p. quad "(ii)" $)
像实情形那样继续，证明对所有 $i != j$ 有 $tilde(Y)_i^* (tilde(W)_1 + tilde(W)_2) tilde(Y)_j = 0$。然后如下归一化 $tilde(Y)_j$：$tilde(Y)_j^* (tilde(W)_1 + tilde(W)_2) tilde(Y)_j = 1$，$j = 1, dots, p$。令 $tilde(Y) = (tilde(Y)_1, dots, tilde(Y)_p)$ 为归一化特征向量构成的 $p times p$ 矩阵，有 $tilde(Y)^* (tilde(W)_1 + tilde(W)_2) tilde(Y) = I => tilde(U)_1 = tilde(W)_1 + tilde(W)_2 = (tilde(Y)^*)^(-1) (tilde(Y))^(-1)$。令 $(tilde(Y))^(-1) = tilde(Z)$，故 $tilde(Z)^* tilde(Z) = (tilde(Y) tilde(Y)^*)^(-1)$；应用定理 4.2a.3，$d (tilde(Z)^* tilde(Z)) = (tilde(Gamma)_p (p))/pi^(p(p - 1)) d tilde(Z)$。因此，给定 (8.2a.11) 所指定的 $tilde(W)_1 + tilde(W)_2$ 的密度，$tilde(Z)$ 的密度（记作 $tilde(g)_3 (tilde(Z))$）为
#eqn("8.2a.13", $ tilde(g)_3 (tilde(Z)) d tilde(Z) = |det(tilde(B))|^(alpha_1 + alpha_2)/(tilde(Gamma)_p (alpha_1 + alpha_2)) (tilde(Gamma)_p (p))/pi^(p(p - 1)) |det(tilde(Z)^* tilde(Z))|^(alpha_1 + alpha_2 - p) e^(-"tr"(tilde(B) tilde(Z)^* tilde(Z))) d tilde(Z). $)
现在注意 $tilde(Z) = tilde(Y)^(-1) => d tilde(Z) = |det(tilde(Y)^* tilde(Y))|^(-p) d tilde(Y)$（应用定理 1.6a.6），代入 (8.2a.13)，得到 $tilde(Y)$ 的如下密度（记作 $tilde(g)_4 (tilde(Y))$）：
#eqn("8.2a.14", $ tilde(g)_4 (tilde(Y)) d tilde(Y) = |det(tilde(B))|^(alpha_1 + alpha_2)/(tilde(Gamma)_p (alpha_1 + alpha_2)) (tilde(Gamma)_p (p))/pi^(p(p - 1)) |det(tilde(Y) tilde(Y)^*)|^(-(alpha_1 + alpha_2)) e^(-"tr"(tilde(B) (tilde(Y)^*)^(-1) tilde(Y)^(-1))) d tilde(Y) $)
对 $tilde(B) = tilde(B)^* > O$，$Re (alpha_1 + alpha_2) > p - 1$，且在别处为零。

#exmp("8.2a.5")[对如下 Hermitian 正定矩阵，证明行列式方程 $det(tilde(W)_1 - lambda tilde(W)_2) = 0$ 的根与 $tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2)$ 的特征值相同：
#ceq($ tilde(W)_1 = mat(3, 1 - i; 1 + i, 3), quad tilde(W)_2 = mat(3, sqrt(2)(1 + i); sqrt(2)(1 - i), 3). $)]

#sol[计算 $tilde(W)_2$ 的特征值与特征向量。考虑方程 $det(tilde(W)_2 - mu I) = 0 => (3 - mu)^2 - 2^2 = 0 => mu_1 = 5$，$mu_2 = 1$ 是 $tilde(W)_2$ 的特征值。对应于 $mu_1 = 5$ 的特征向量须满足
#ceq($ mat(3 - 5, sqrt(2)(1 + i); sqrt(2)(1 - i), 3 - 5) mat(x_1; x_2) = mat(0; 0) => cases(-2 x_1 + sqrt(2)(1 + i) x_2 = 0, sqrt(2)(1 - i) x_1 - 2 x_2 = 0) . $)
这是奇异线性方程组，可解其中任一方程求 $x_1, x_2$。取 $x_2 = 1$，得 $x_1 = 1/sqrt(2)(1 + i)$。因此一个特征向量为
#ceq($ tilde(X)_1 = mat(1/sqrt(2)(1 + i); 1) => tilde(X)_1^* tilde(X)_1 = 2 => tilde(Y)_1 = 1/sqrt(2) mat(1/sqrt(2)(1 + i); 1), $)
其中 $tilde(Y)_1$ 是由 $tilde(X)_1$ 得到的归一化特征向量。类似地，对应于特征值 $mu_2 = 1$，归一化特征向量为
#ceq($ tilde(Y)_2 = 1/sqrt(2) mat(-1/sqrt(2)(1 + i); 1), $)
且
#ceq($ tilde(W)_2 [tilde(Y)_1, tilde(Y)_2] = [tilde(Y)_1, tilde(Y)_2] mat(5, 0; 0, 1), $)
故
#ceq($ tilde(W)_2 = 1/2 mat(1/sqrt(2)(1 + i), -1/sqrt(2)(1 + i); 1, 1) mat(5, 0; 0, 1) mat(1/sqrt(2)(1 - i), 1; -1/sqrt(2)(1 - i), 1), $)
注意到上述格式为 $tilde(W)_2 = tilde(Y) D tilde(Y)^*$，其中 $tilde(Y) = [tilde(Y)_1, tilde(Y)_2]$，$D = "diag"(5, 1)$ 是 $tilde(W)_2$ 特征值的对角矩阵。由于 $tilde(W)_2$、$tilde(W)_2^(1/2)$、$tilde(W)_2^(-1)$ 与 $tilde(W)_2^(-1/2)$ 共享相同特征向量，有
#ceq($ tilde(W)_2^(1/2) = 1/2 mat(1/sqrt(2)(1 + i), -1/sqrt(2)(1 + i); 1, 1) mat(sqrt(5), 0; 0, 1) mat(1/sqrt(2)(1 - i), 1; -1/sqrt(2)(1 - i), 1) => $)
#ceq($ tilde(W)_2^(-1/2) &= 1/2 mat(1/sqrt(2)(1 + i), -1/sqrt(2)(1 + i); 1, 1) mat(1/sqrt(5), 0; 0, 1) mat(1/sqrt(2)(1 - i), 1; -1/sqrt(2)(1 - i), 1) \
    &= 1/2 mat(1/sqrt(5) + 1, (1/sqrt(5) - 1) 1/sqrt(2)(1 + i); (1/sqrt(5) - 1) 1/sqrt(2)(1 - i), 1/sqrt(5) + 1). quad "(i)" $)
容易验证
#ceq($ tilde(W)_2^(-1/2) tilde(W)_2^(-1/2) = 1/4 mat(1/sqrt(5) + 1, (1/sqrt(5) - 1) 1/sqrt(2)(1 + i); (1/sqrt(5) - 1) 1/sqrt(2)(1 - i), 1/sqrt(5) + 1)^2 = 1/5 mat(3, -sqrt(2)(1 + i); -sqrt(2)(1 - i), 3) = tilde(W)_2^(-1). $)
令 $Q = tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2)$，则
#ceq($ &Q \
    &= 1/4 mat(1/sqrt(5) + 1, (1/sqrt(5) - 1) 1/sqrt(2)(1 + i); (1/sqrt(5) - 1) 1/sqrt(2)(1 - i), 1/sqrt(5) + 1) mat(3, 1 - i; 1 + i, 3) \
    &quad times mat(1/sqrt(5) + 1, (1/sqrt(5) - 1) 1/sqrt(2)(1 + i); (1/sqrt(5) - 1) 1/sqrt(2)(1 - i), 1/sqrt(5) + 1) \
    &= 1/4 mat(62/5, -12/5 sqrt(2)(1 + i) + 4/sqrt(5)(1 - i); -12/5 sqrt(2)(1 - i) + 4/sqrt(5)(1 + i), 62/5). quad "(ii)" $)
$4 Q$ 的特征值可由如下方程确定：
#ceq($ abs(mat(62/5 - nu, -12/5 sqrt(2)(1 + i) + 4/sqrt(5)(1 - i); -12/5 sqrt(2)(1 + i) + 4/sqrt(5)(1 - i), 62/5 - nu)) &= 0 \
    &=> (62/5 - nu)^2 - 4^2/(5^2)(46) \
    &= 0 \
    &=> nu \
    &= 4/5 (9 plus.minus sqrt(46)). quad "(iii)" $)
因此 $Q$ 的特征值（记作 $delta$）为
#ceq($ delta = 1/5 (9 plus.minus sqrt(46)). quad "(iv)" $)
现在考虑行列式方程 $det(tilde(W)_1 - lambda tilde(W)_2) = 0$，即
#ceq($ abs(mat(3(1 - lambda), (1 - i) - lambda sqrt(2)(1 + i); (1 + i) - lambda sqrt(2)(1 - i), 3(1 - lambda))) = 0, $)
它给出
#ceq($ 3^2 (1 - lambda)^2 - [(1 + i) - lambda sqrt(2)(1 - i)][(1 - i) - lambda sqrt(2)(1 + i)] &= 0 \
    &=> 3^2 (1 - lambda)^2 - [(1 - sqrt(2) lambda)^2 + (1 + sqrt(2) lambda)^2] \
    &= 0 \
    &=> lambda \
    &= 1/5 (9 plus.minus sqrt(46)). quad "(v)" $)
(iv) 与 (v) 所得特征值相同，结果得证。]
