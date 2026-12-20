#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[4.3　矩母函数与特征函数：实情形]

设 $T = (t_(i j))$ 为 $p times q$ 参数矩阵，$X = (x_(i j))$ 为 $p times q$ 矩阵随机变量，$x_(i j)$ 为不同实标量变量。则
#ceq($ "tr"(T X') = sum_(i=1)^p sum_(j=1)^q t_(i j) x_(i j) = "tr"(X' T) = "tr"(X T'), quad "(i)" $)
且每个 $t_(i j)$、$x_(i j)$ 在 "(i)" 中各出现一次。定义实矩阵变量情形的矩母函数（mgf）为
#ceq($ M_f (T) = EE[e^("tr"(T X'))] = integral_X e^("tr"(T X')) f_(p, q)(X) d X = M_X (T), quad "(ii)" $)
（只要积分收敛）。对 $p times q$ 实矩阵变量 Gaussian 密度，
#ceq($ M_X (T) = (|A|^(q/2) |B|^(p/2))/(2 pi)^(p q/2) integral_X e^("tr"(T X') - 1/2 "tr"(A^(1/2) X B X' A^(1/2))) d X. $)
作变换 $Y = A^(1/2) X B^(1/2) => d Y = |A|^(q/2) |B|^(p/2) d X$（定理 1.6.4），则 $X = A^(-1/2) Y B^(-1/2)$，$"tr"(T X') = "tr"(T B^(-1/2) Y' A^(-1/2)) = "tr"(T_((1)) Y')$，其中 $T_((1)) = A^(-1/2) T B^(-1/2)$。于是
#ceq($ M_X (T) = 1/(2 pi)^(p q/2) integral_Y e^("tr"(T_((1)) Y') - 1/2 "tr"(Y Y')) d Y. $)
注意 $T_((1)) Y'$ 与 $Y Y'$ 为 $p times p$。有
#ceq($ -2 "tr"(T_((1)) Y') + "tr"(Y Y') = -"tr"(T_((1)) T_((1))') + "tr"[(Y - T_((1))')(Y - T_((1))')']. $)
因此
#eqn("4.3.1", $ M_X (T) = e^(1/2 "tr"(T_((1)) T_((1))')) = e^(1/2 "tr"(A^(-1/2) T B^(-1) T' A^(-1/2))) = e^(1/2 "tr"(A^(-1) T B^(-1) T')), $)
因积分等于 1。含位置矩阵 $M$ 时，
#eqn("4.3.2", $ f_(p, q)(X) = (|A|^(q/2) |B|^(p/2))/(2 pi)^(p q/2) e^(-1/2 "tr"(A^(1/2)(X - M) B (X - M)' A^(1/2))), $)
且
#eqn("4.3.3", $ M_X (T) = e^("tr"(T M')) e^(1/2 "tr"(A^(-1) T B^(-1) T')). $)
$p = 1$ 时 $A = 1$，得通常 $q$ 元多元正态 mgf $M_X (T) = e^(T M' + 1/2 T B^(-1) T')$，特征函数为 $phi(T) = e^(i T M' - 1/2 T B^(-1) T')$。

#exmp("4.3.1")[设 $X$ 具有 $2 times 3$ 实矩阵变量 Gaussian 密度，参数为 $M = mat(1, 0, -1; -1, 1, 0)$，$A = mat(1, 1; 1, 2)$，$B = mat(3, -1, 1; -1, 2, 1; 1, 1, 3)$。验证 $A, B$ 正定，计算 $X$ 的 mgf 并显式写出指数。]

#sol[
  先算 $"tr"(T M') = t_11 - t_13 - t_21 + t_22$（按 $M$ 的具体元素）。$A$ 的顺序主子式 $1 > 0$、$|A| = 1 > 0$；$B$ 的顺序主子式 $3 > 0$、$abs(mat(3, -1; -1, 2)) = 5 > 0$、$|B| = 8 > 0$，故 $A, B > O$。$A^(-1) = mat(2, -1; -1, 1)$，$B^(-1) = 1/8 mat(5, 4, -3; 4, 8, -4; -3, -4, 5)$。指数为 $Q(T) = "tr"(T M') + 1/2 "tr"(A^(-1) T B^(-1) T')$，mgf 为 $M_X (T) = e^(Q(T))$，其中 $T = (t_(i j))$ 为 $2 times 3$ 参数矩阵。
]

#heading(level: 2, outlined: true, bookmarked: true)[4.3a　矩母函数与特征函数：复情形]

设 $tilde(X) = (tilde(x)_(i j))$ 为 $p times q$ 复矩阵，$tilde(T) = T_1 + i T_2$ 为 $p times q$ 参数矩阵。则
#ceq($ "tr"(tilde(T) tilde(X)^*) = "tr"(T_1 X_1) + "tr"(T_2 X_2) + i "tr"(T_2 X_1 - T_1 X_2). $)
$"tr"(T_1 X_1) + "tr"(T_2 X_2) = ("tr"(tilde(T) tilde(X)^*))$（实部），故复情形 mgf 定义为
#eqn("4.3a.1", $ tilde(M)_(tilde(X))(tilde(T)) = integral_(tilde(X)) e^((tilde(T) tilde(X)^*)) tilde(f)(tilde(X)) d tilde(X), $)
（只要期望存在）。把 $tilde(T)$ 换成 $i tilde(T)$ 得特征函数 $phi_(tilde(X))(tilde(T)) = integral_(tilde(X)) e^((i tilde(T) tilde(X)^*)) tilde(f)(tilde(X)) d tilde(X)$。与实情形平行并利用引理 3.2a.1，得复矩阵变量 Gaussian 密度的 mgf：
#eqn("4.3a.3", $ tilde(M)_(tilde(X))(tilde(T)) = e^((tilde(T) tilde(M)^*)) + 1/4 ("tr"(A^(-1/2) tilde(T) B^(-1) tilde(T)^* A^(-1/2))), $)
特征函数为
#eqn("4.3a.4", $ phi_(tilde(X))(tilde(T)) = e^((i tilde(T) tilde(M)^*)) - 1/4 ("tr"(A^(-1/2) tilde(T) B^(-1) tilde(T)^* A^(-1/2))). $)
当 $p = 1$、$A = 1$ 时得通常 $q$ 元复多元正态 mgf $tilde(M)_(tilde(X))(tilde(T)) = e^((tilde(T) tilde(M)^*)) + 1/4 (tilde(T) B^(-1) tilde(T)^*)$，特征函数为 $e^((i tilde(T) tilde(M)^*)) - 1/4 (tilde(T) B^(-1) tilde(T)^*)$。

#exmp("4.3a.1")[设 $2 times 2$ 复矩阵 $tilde(X) ~ tilde(N)_(2,2)(tilde(M), A, B)$，$A = mat(2, i; -i, 3)$，$B = mat(2, -i; i, 1)$，$tilde(M) = mat(1+i, i; 2-i, 1)$。判定 $A, B$ 为 Hermitian 正定并写出 mgf 指数。]

#sol[显然 $A = A^*$、$B = B^*$，顺序主子式均为正，故 $A, B > O$。指数为 $delta = ("tr"(tilde(T) tilde(M)^*)) + 1/4 "tr"(A^(-1) tilde(T) B^(-1) tilde(T)^*)$，mgf 为 $e^delta$；其中 $A^(-1) = 1/5 mat(3, -i; i, 2)$，$B^(-1) = mat(1, i; -i, 2)$。] 

#heading(level: 3, outlined: true, bookmarked: true)[4.3.1　指数项的分布：实情形]

设 $p times q$ 实矩阵变量 Gaussian 密度指数中的 $u = "tr"(A X B X')$。以 $t$ 为标量参数，其 mgf 为
#ceq($ M_u (t) = EE[e^(t u)] = C integral_X e^(t "tr"(A X B X') - 1/2 "tr"(A X B X')) d X = C integral_X e^(-1/2 (1 - 2 t) "tr"(A X B X')) d X, quad C = |A|^(q/2)|B|^(p/2)/(2 pi)^(p q/2). $)
$1 - 2 t > 0$ 时收敛。把 $sqrt(1 - 2 t)$ 分配到 $X$ 各元素并令 $X_t = sqrt(1 - 2 t) X$，则 $d X_t = (1 - 2 t)^(p q/2) d X$，积分与 $C$ 给出 1，故
#eqn("4.3.6", $ M_u (t) = (1 - 2 t)^(-p q/2), quad 1 - 2 t > 0. $)
相应密度为自由度 $p q$ 的实卡方（或参数 $alpha = p q/2$、$beta = 2$ 的实 gamma）：
#eqn("4.3.7", $ f_(u_1)(u_1) = [2^(p q/2) Gamma(p q/2)]^(-1) u_1^(p q/2 - 1) e^(-u_1/2), quad 0 <= u_1 < infinity. $)

#heading(level: 4, outlined: true, bookmarked: true)[4.3a.1　指数项的分布：复情形]

令 $tilde(u) = "tr"(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))$。因 $tilde(u) = tilde(u)^*$ 为实标量，以实参数 $t$ 的 mgf 为
#ceq($ tilde(M)_(tilde(u))(t) = C_1 integral_(tilde(X)) e^(-(1 - t) "tr"(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))) d tilde(X), quad C_1 = |det(A)|^q |det(B)|^p/pi^(p q), quad 1 - t > 0. $)
令 $tilde(Y) = A^(1/2) tilde(X) B^(1/2)$，得 $tilde(M)_(tilde(u))(t) = 1/pi^(p q) integral_(tilde(Y)) e^(-(1 - t) "tr"(tilde(Y) tilde(Y)^*)) d tilde(Y)$。因 $"tr"(tilde(Y) tilde(Y)^*) = sum_(r, s) |tilde(y)_(r s)|^2 = sum_(r, s) (y_(r s 1)^2 + y_(r s 2)^2)$，积分给出 $(1 - t)^(-p q)$，$1 - t > 0$。故
#eqn("4.3a.7", $ tilde(M)_(tilde(u))(t) = (1 - t)^(-p q), quad 1 - t > 0, $)
$tilde(u) = v$ 服从参数 $alpha = p q$、$beta = 1$ 的实 gamma（或复域自由度 $p q$ 的卡方）：
#eqn("4.3a.8", $ f_v "(v)" = 1/(Gamma(p q)) v^(p q - 1) e^(-v), quad 0 <= v < infinity. $)

#heading(level: 3, outlined: true, bookmarked: true)[4.3.2　实情形中的线性函数]

设 $p times q$ 实矩阵 $X$ 具有密度 (4.3.8)（$A > O, B > O$，位置矩阵 $M$）。设 $L_1$ 为 $p times 1$ 常向量，考虑线性函数 $Z_1 = L_1' X$（$1 times q$）。令 $T$ 为 $1 times q$ 参数向量，则
#ceq($ M_(Z_1)(T) = EE[e^("tr"(T Z_1'))] = EE[e^("tr"(T X' L_1))] = EE[e^("tr"((L_1 T) X'))]. $)
在 (4.3.4) 中把 $T$ 换成 $L_1 T$ 得
#ceq($ M_(Z_1)(T) = e^("tr"((L_1' T)' M)) + 1/2 "tr"(A^(-1) L_1 T B^(-1) (L_1 T)') = e^("tr"(T M' L_1) + 1/2 (L_1' A^(-1) L_1) T B^(-1) T')}. $)
由于 $L_1' A^(-1) L_1$ 为标量，这正是一个 $q$ 元实 Gaussian 向量的 mgf。因此：

#thm("4.3.1")[设实 $p times q$ 矩阵 $X$ 具有 (4.3.8) 的密度，$L_1$ 为 $p times 1$ 常向量，$Z_1 = L_1' X$。则 $Z_1$（$1 times q$）服从 $q$ 元实 Gaussian 分布，均值向量为 $L_1' M$，协方差矩阵为 $[L_1' A^(-1) L_1] B^(-1)$。]

#thm("4.3.2")[设 $L_2$ 为 $q times 1$ 常向量，$Z_2 = X L_2$。则 $Z_2$（$p times 1$）服从 $p$ 元实 Gaussian 分布，均值向量为 $M L_2$，协方差矩阵为 $[L_2' B^(-1) L_2] A^(-1)$。]

由逆向推理可得刻画：

#thm("4.3.3")[设 $L_1$ 为常 $p times 1$ 向量，$X$ 为 $p times q$ 实矩阵，$A > O$、$B > O$ 为常实正定矩阵。若对任意 $L_1$，$L_1' X$ 都服从定理 4.3.1 指定的 $q$ 元实 Gaussian 分布，则 $X$ 具有 (4.3.8) 的 $p times q$ 实矩阵变量 Gaussian 密度。]

#thm("4.3.4")[设 $L_2$ 为常 $q times 1$ 向量。若对任意 $L_2$，$X L_2$ 都服从定理 4.3.2 指定的 $p$ 元实 Gaussian 分布，则 $X$ 具有 (4.3.8) 的实矩阵变量 Gaussian 分布。]

#exmp("4.3.2")[设 $2 times 2$ 实矩阵变量 Gaussian 密度参数为 $A = mat(2, 1; 1, 1)$，$B = mat(2, 1; 1, 2)$，$M = mat(1, -1; 0, 1)$，$L_1 = [1, 1]$，$L_2 = [1, -1]$。令 $U_1 = L_1' X$，$U_2 = X L_2$，$U_3 = L_1' X L_2$，用定理 4.3.1、4.3.2 及直接方法求其密度。]

#sol[
  $A^(-1) = mat(1, -1; -1, 2)$，$B^(-1) = 1/3 mat(2, -1; -1, 2)$，$L_1' M = [1, 0]$，$M L_2' = mat(2; -1)$，$L_1' A^(-1) L_1 = 1$，$L_2' B^(-1) L_2 = 2$，$L_1' M L_2' = 2$。由定理 4.3.1、4.3.2 得 $U_1 ~ N_2 ((1, 0), B^(-1))$，$U_2 ~ N_2 (M L_2', 2 A^(-1))$，$U_3 ~ N_1 (1, 2)$。直接计算 mgf 也得到相同结果。
]

#thm("4.3.5")[设 $C'$ 为 $r times p$（$r <= p$）满秩 $r$ 实常矩阵，$G$ 为 $q times s$（$s <= q$）秩 $s$ 矩阵。令 $Z = C' X$，$W = X G$，其中 $X$ 具有 (4.3.8) 的密度。则 $Z$ 服从 $r times q$ 实矩阵变量 Gaussian 分布，$M$ 换成 $C' M$，$A^(-1)$ 换成 $C' A^(-1) C$，$B^(-1)$ 不变；$W$ 服从 $p times s$ 实矩阵变量 Gaussian 分布，$B^(-1)$ 换成 $G' B^(-1) G$，$M$ 换成 $M G$，$A^(-1)$ 不变。]

#cor("4.3.1")[设 $X$ 为 $p times q$ 实矩阵变量 Gaussian 矩阵（参数 $M, A, B$）。取 $U = C' X$，其中 $C$ 为满秩 $p times p$ 常矩阵且 $A = C C'$，则 $C' A^(-1) C = I_p$，$U$ 的各行 $U_1, dots, U_p$ 相互独立，均为协方差 $B^(-1)$ 的 $q$ 元实 Gaussian 向量。]

构造这样的 $C$：因 $A$ 实正定，可作 Cholesky 分解 $A = C C'$，$C$ 为对角元为正的下三角矩阵，$c_11 = sqrt(a_11) > 0$，依次求得各列。

#thm("4.3.6")[设 $C, G, X$ 如定理 4.3.5，$Z = C' X G$。当 $X$ 具有 (4.3.8) 的分布时，$Z$ 服从 $r times s$ 实矩阵变量 Gaussian 分布，$M$ 换成 $C' M G$，$A^(-1)$ 换成 $C' A^(-1) C$，$B^(-1)$ 换成 $G' B^(-1) G$。]

#cor("4.3.2")[设 $X$ 具有参数 $M, A, B$ 的实矩阵变量 Gaussian 密度，$Y = X G$，其中 $G$ 为满秩 $q times q$ 常矩阵且 $B = G G'$。则 $Y$ 的各列 $Y_((1)), dots, Y_((q))$ 相互独立，均为协方差 $A^(-1)$ 的 $p$ 元实 Gaussian 向量，均值分别为 $M G$ 的第 $j$ 列。]

#cor("4.3.3")[设 $Z = C' X G$，$C, G$ 分别为满秩 $p times p$、$q times q$ 常矩阵，$X$ 为参数 $M = O, A, B$ 的实 $p times q$ Gaussian 矩阵，且 $A = C C'$、$B = G G'$。则 $Z$ 的全部元素 $z_(i j)$ 相互独立，均为实标量标准 Gaussian 变量。]

#heading(level: 4, outlined: true, bookmarked: true)[4.3a.2　复情形中的线性函数]

与定理 4.3.1—4.3.6 平行，有：

#thm("4.3a.1")[设 $tilde(C)_1$ 为 $p times 1$ 常向量，$tilde(X)$ 为 $p times q$ 矩阵且具有 (4.2a.9) 的密度。令 $tilde(U) = tilde(C)_1^* tilde(X)$，则 $tilde(U)$ 服从 $q$ 元复 Gaussian 分布，均值向量 $tilde(C)_1^* tilde(M)$，协方差矩阵 $[tilde(C)_1^* A^(-1) tilde(C)_1] B^(-1)$。]

#thm("4.3a.2")[设 $tilde(C)_2$ 为 $q times 1$ 常向量，$tilde(Y) = tilde(X) tilde(C)_2$。则 $tilde(Y)$ 为 $p$ 元复 Gaussian 随机向量，均值向量 $tilde(M) tilde(C)_2$，协方差矩阵 $[tilde(C)_2^* B^(-1) tilde(C)_2] A^(-1)$。]

#thm("4.3a.3")[设 $tilde(C)_1$ 为 $p times 1$ 常向量，$tilde(X)$ 为 $p times q$ 复矩阵，$A = A^* > O$、$B = B^* > O$。若对任意 $tilde(C)_1$，$tilde(C)_1^* tilde(X)$ 都服从定理 4.3a.1 指定的 $q$ 元复 Gaussian 分布，则 $tilde(X)$ 具有 (4.2a.9) 的复矩阵变量 Gaussian 密度。]

#thm("4.3a.4")[设 $tilde(C)_2$ 为 $q times 1$ 常向量。若对任意 $tilde(C)_2$，$tilde(X) tilde(C)_2$ 都服从定理 4.3a.2 指定的 $p$ 元复 Gaussian 分布，则 $tilde(X)$ 具有 (4.2a.9) 的复矩阵变量 Gaussian 分布。]

#thm("4.3a.5")[设 $tilde(C)^*$ 为 $r times p$（$r <= p$）满秩 $r$ 复常矩阵，$tilde(G)$ 为 $q times s$（$s <= q$）满秩 $s$ 复常矩阵，$tilde(U) = tilde(C)^* tilde(X)$，$tilde(W) = tilde(X) tilde(G)$。则 $tilde(U)$ 服从 $r times q$ 复矩阵变量分布（$tilde(M)$ 换成 $tilde(C)^* tilde(M)$，$A^(-1)$ 换成 $tilde(C)^* A^(-1) tilde(C)$，$B^(-1)$ 不变）；$tilde(W)$ 服从 $p times s$ 复矩阵变量分布（$B^(-1)$ 换成 $tilde(G)^* B^(-1) tilde(G)$，$tilde(M)$ 换成 $tilde(M) tilde(G)$，$A^(-1)$ 不变）。]

#thm("4.3a.6")[设 $tilde(Z) = tilde(C)^* tilde(X) tilde(G)$。则 $tilde(Z)$ 服从 $r times s$ 复矩阵变量 Gaussian 分布，$tilde(M)$ 换成 $tilde(C)^* tilde(M) tilde(G)$，$A^(-1)$ 换成 $tilde(C)^* A^(-1) tilde(C)$，$B^(-1)$ 换成 $tilde(G)^* B^(-1) tilde(G)$。]

#cor("4.3a.1")[设 $tilde(X)$ 具有参数 $tilde(M) = O, A > O, B > O$ 的复矩阵变量 Gaussian 分布。取 $tilde(U) = tilde(C)^* tilde(X)$，其中 $tilde(C)$ 为满秩 $p times p$ 复矩阵且 $tilde(C) tilde(C)^* = A$，则 $tilde(C)^* A^(-1) tilde(C) = I_p$，$tilde(U)$ 的各行 $tilde(U)_1, dots, tilde(U)_p$ 相互独立，均为协方差 $B^(-1)$ 的 $q$ 元复 Gaussian 向量。]

#cor("4.3a.2")[设 $tilde(Y) = tilde(X) tilde(G)$，其中 $tilde(G)$ 为满秩 $q times q$ 复矩阵且 $tilde(G) tilde(G)^* = B$，则 $tilde(Y)$ 的各列 $tilde(Y)_((1)), dots, tilde(Y)_((q))$ 相互独立，均为协方差 $A^(-1)$ 的 $p$ 元复 Gaussian 向量。]

#cor("4.3a.3")[设 $tilde(Z) = tilde(C)^* tilde(X) tilde(G)$，$tilde(C)$、$tilde(G)$ 分别为满秩 $p times p$、$q times q$ 复矩阵，$tilde(C) tilde(C)^* = A$，$tilde(G) tilde(G)^* = B$。则 $tilde(Z)$ 的元素 $tilde(z)_(i j)$ 相互独立，均为复标准 Gaussian 变量。]

#heading(level: 3, outlined: true, bookmarked: true)[4.3.3　参数矩阵的分块]

在 $p times q$ 实矩阵变量情形，把 $T$ 分块为 $T = mat(T_1; T_2)$，$T_1$ 为 $p_1 times q$，$T_2$ 为 $p_2 times q$，$p_1 + p_2 = p$。令 $T_2 = O$，则 $T B^(-1) T' = mat(T_1 B^(-1) T_1', O; O, O)$。把 $A^(-1) = mat(A^(11), A^(12); A^(21), A^(22))$ 相应分块，则 $"tr"(A^(-1) T B^(-1) T') = "tr"(A^(11) T_1 B^(-1) T_1')$。由分块逆矩阵结果，$A^(11) = A_11^(-1)$。于是 mgf 为
#eqn("4.3.9", $ EE[e^("tr"(T_1 X_1'))] = e^(1/2 "tr"(A_11^(-1) T_1 B^(-1) T_1')), $)
它是 $p_1 times q$ 子矩阵 $X_1$ 的 mgf，参数 $B$ 不变、$A$ 换成 $A_11 - A_12 A_22^(-1) A_21$（$A_(i j)$ 为 $A$ 的子矩阵）。由 mgf 唯一性，$X_1$ 具有相应 $p_1 times q$ 实矩阵变量 Gaussian 密度。

#heading(level: 3, outlined: true, bookmarked: true)[4.3.4　二次型与双线性型的分布]

考虑 (4.2.17) 中的实 $p times q$ Gaussian 矩阵 $U = X B^(1/2)$，均值 $EE[X] = M = O$。写 $U$ 的各列为 $U_1, dots, U_q$，它们相互独立，均服从 $N_p (O, A^(-1))$，密度为
#ceq( $ f_(U_j)(U_j) = |A|^(1/2)/(2 pi)^(p/2) e^(-1/2 U_j' A U_j), quad A > O. quad (4.3.11) $)
且
#eqn("4.3.10", $ U' A U = mat(U_1' A U_1, U_1' A U_2, dots.c, U_1' A U_q; U_2' A U_1, U_2' A U_2, dots.c, U_2' A U_q; dots.v, dots.v, dots.down, dots.v; U_q' A U_1, U_q' A U_2, dots.c, U_q' A U_q). $)
令 $z_j = U_j' A U_j$，$z_(i j) = U_i' A U_j$（$i != j$）。$z_j$ 的 mgf 为
#ceq($ M_(z_j)(t) = |A|^(1/2)/(2 pi)^(p/2) integral_(U_j) e^(-1/2 (1 - 2 t) U_j' A U_j) d U_j = (1 - 2 t)^(-p/2), quad 1 - 2 t > 0, $)
故 $z_j = U_j' A U_j ~ chi_p^2$（自由度 $p$ 的实卡方，或参数 $alpha = p/2, beta = 2$ 的实 gamma）。复情形中 $tilde(U)_j^* A tilde(U)_j$ 为实；变换 $A^(1/2) tilde(U)_j = tilde(V)_j$，积分给出 $(1 - t)^(-p)$，故 $tilde(V)_j = tilde(U)_j^* A tilde(U)_j$ 服从参数 $alpha = p, beta = 1$ 的实 gamma（复域自由度 $p$ 的卡方）。于是
#eqn("4.3a.9", $ 2 tilde(V)_j = 2 tilde(U)_j^* A tilde(U)_j ~ chi_(2 p)^2. $)
对 $i != j$，$z_(i j) = U_i' A U_j$ 的 mgf 为
#ceq($ M_(z_(i j))(t) = |A|^p/((2 pi)^p) integral_(U_i) integral_(U_j) e^(t U_i' A U_j - 1/2 U_j' A U_j - 1/2 U_i' A U_i) d U_i ∧ d U_j. $)
先对 $U_j$ 积分：$-1/2(U_j' A U_j) + (2 t)(U_i' A U_j) = -1/2 (U_j - C)' A (U_j - C) + 1/2 t^2 U_i' A U_i$，$C = t U_i$。于是
#eqn("4.3.13", $ M_(z_(i j))(t) = (1 - t^2)^(-p/2), quad 1 - t^2 > 0. $)
这是形如 $u = x - y$（$x, y$ 独立实卡方变量）的随机变量的 mgf。$p = 2$ 时 $x, y$ 为指数变量，$u$ 服从双指数（实 Laplace）分布；一般情形可类似求出密度。

#heading(level: 3, outlined: true, bookmarked: true)[习题 4.3]

#numlist((
  [在 mgf (4.3.3) 中，把 $p times q$ 参数矩阵 $T$ 按列分块为 $T = (T_1, T_2)$，$T_1$ 为 $p times q_1$，$T_2$ 为 $p times q_2$，$q_1 + q_2 = q$。令 $T_2 = O$，化简并证明：若 $X = (Y_1, Y_2)$ 同样分块，则 $Y_1$ 具有 $p times q_1$ 实矩阵变量 Gaussian 密度，$Y_2$ 也具有 $p times q_2$ 实矩阵变量 Gaussian 密度。],
  [承习题 4.3.1，写出 $Y_1$ 与 $Y_2$ 的密度。],
  [若 $T$ 为 (4.3.3) 中的参数矩阵，要确定 (1) $X$ 的第一行；(2) $X$ 的第一列的密度，应如何分块 $T$？显式写出这些密度。],
  [对复情形 (4.3a.3) 的 mgf 重做习题 4.3.1—4.3.3。],
  [对 $p = 2$、$q = 2$，假定一般 $A > O, B > O$，显式写出 (4.3.3) 与 (4.3a.3) 对应的 mgf。],
  [在复 $p times q$ 矩阵变量 Gaussian 情形，按 4.3.1 节相应分块 mgf，并写出复情形对应于 $tilde(T)_1$ 的复矩阵变量密度。],
  [在实 $p times q$ 矩阵变量 Gaussian 情形，把 mgf 参数矩阵分块为 $T = (T_((1)), T_((2)))$，$T_((1))$ 为 $p times q_1$，$T_((2))$ 为 $p times q_2$，$q_1 + q_2 = q$。令 $T_((2)) = O$，求 $T_((1))$ 对应的密度。],
  [对复 $p times q$ 矩阵变量 Gaussian 情形重做习题 4.3.7。],
  [考虑 $v = tilde(U)_j^* A tilde(U)_j$，给出得到 (4.3a.9) 的详细步骤。],
  [推导复 $p times q$ 矩阵变量 Gaussian 情形中 $tilde(U)_i^* A tilde(U)_j$（$i != j$）的 mgf，对应 (4.3.13)。],
))

#heading(level: 2, outlined: true, bookmarked: true)[4.4　实矩阵变量 Gaussian 情形的边缘密度]

把实 $p times q$ Gaussian 矩阵按行分块为 $X = mat(X_1; X_2)$，$X_1$ 为 $p_1 times q$，$X_2$ 为 $p_2 times q$，$p_1 + p_2 = p$。由 mgf 方法已得 $X_1$ 具有 $p_1 times q$ 矩阵变量 Gaussian 分布，$B$ 不变，$A$ 换成 $A_11 - A_12 A_22^(-1) A_21$。现直接积分验证。记 $A = mat(A_11, A_12; A_21, A_22)$，则
#ceq($ "tr"(A X B X') = "tr"(A_11 X_1 B X_1') + 2 "tr"(A_21 X_1 B X_2') + "tr"(A_22 X_2 B X_2'). $)
令 $C = A_22^(-1) A_21 X_1$，配方得
#ceq($ "tr"(A X B X') = "tr"(A_22 (X_2 + C) B (X_2 + C)') + "tr"((A_11 - A_12 A_22^(-1) A_21) X_1 B X_1'). $)
由分块矩阵结果 $|A| = |A_22| |A_11 - A_12 A_22^(-1) A_21|$，且 $(2 pi)^(p q/2) = (2 pi)^(p_1 q/2) (2 pi)^(p_2 q/2)$。对 $X_2$ 积分时 $|A_22|^(q/2)$ 与 $(2 pi)^(p_2 q/2)$ 抵消，得 $X_1$ 的边缘密度
#eqn("4.4.1", $ f_(p_1, q)(X_1) = (|B|^(p_1/2) |A_11 - A_12 A_22^(-1) A_21|^(q/2))/(2 pi)^(p_1 q/2) e^(-1/2 "tr"((A_11 - A_12 A_22^(-1) A_21) X_1 B X_1')). $)
$q = 1$ 时得 $p times 1$ 向量的密度 (4.4.2)，$p = 1$ 时得 $q$ 元多元正态密度 (4.2.3)。由对称性，$X_2$ 的边缘密度为
#eqn("4.4.3", $ f_(p_2, q)(X_2) = (|B|^(p_2/2) |A_22 - A_21 A_11^(-1) A_12|^(q/2))/(2 pi)^(p_2 q/2) e^(-1/2 "tr"((A_22 - A_21 A_11^(-1) A_12) X_2 B X_2')). $)

#thm("4.4.1")[设 $p times q$ 实矩阵 $X$ 具有参数矩阵 $A > O$（$p times p$）、$B > O$（$q times q$）的实矩阵变量 Gaussian 密度。按行分块 $X = mat(X_1; X_2)$，$X_1$ 为 $p_1 times q$，$X_2$ 为 $p_2 times q$，$p_1 + p_2 = p$，$A = mat(A_11, A_12; A_21, A_22)$。则 $X_1$ 具有参数矩阵 $A_11 - A_12 A_22^(-1) A_21 > O$ 与 $B > O$ 的 $p_1 times q$ 实矩阵变量 Gaussian 密度 (4.4.1)，$X_2$ 具有参数矩阵 $A_22 - A_21 A_11^(-1) A_12 > O$ 与 $B > O$ 的 $p_2 times q$ 实矩阵变量 Gaussian 密度 (4.4.3)。]

$X_1$ 的 $p_1$ 行不必是前 $p_1$ 行；它们可以是任意 $p_1$ 行，只需对 $A$ 作相应行、列置换。

按列分块 $X = (Y_1, Y_2)$，$Y_1$ 为 $p times q_1$，$Y_2$ 为 $p times q_2$，$q_1 + q_2 = q$。把 $B$ 分块为 $B = mat(B_11, B_12; B_21, B_22)$。类似配方得：

#thm("4.4.2")[设 $p times q$ 实矩阵 $X$ 具有参数 $M = O$、$A > O, B > O$ 的实矩阵变量 Gaussian 密度，按列分块 $X = (Y_1, Y_2)$。则 $Y_1$ 具有参数 $A > O$ 与 $B_11 - B_12 B_22^(-1) B_21 > O$ 的 $p times q_1$ 实矩阵变量 Gaussian 密度
#eqn("4.4.4", $ f_(p, q_1)(Y_1) = (|A|^(q_1/2) |B_11 - B_12 B_22^(-1) B_21|^(p/2))/(2 pi)^(p q_1/2) e^(-1/2 "tr"[A Y_1 (B_11 - B_12 B_22^(-1) B_21) Y_1']), $)
$Y_2$ 具有参数 $A > O$ 与 $B_22 - B_21 B_11^(-1) B_12 > O$ 的 $p times q_2$ 实矩阵变量 Gaussian 密度
#eqn("4.4.5", $ f_(p, q_2)(Y_2) = (|A|^(q_2/2) |B_22 - B_21 B_11^(-1) B_12|^(p/2))/(2 pi)^(p q_2/2) e^(-1/2 "tr"[A Y_2 (B_22 - B_21 B_11^(-1) B_12) Y_2']). $)]

$q = 1$、$q_1 = 1$ 时 $B = 1$，$Y_1$ 为 $p times 1$ 向量，密度为 $f_(p, 1)(Y_1) = |A|^(1/2)/(2 pi)^(p/2) e^(-1/2 Y_1' A Y_1)$；通常记 $A = V^(-1)$。

#heading(level: 4, outlined: true, bookmarked: true)[4.4a　复矩阵变量 Gaussian 情形的边缘密度]

与实情形平行：

#thm("4.4a.1")[设 $p times q$ 矩阵 $tilde(X)$ 具有复矩阵变量 Gaussian 密度，参数 $hat(tilde(M)) = O$，$A > O$（$p times p$），$B > O$（$q times q$）。按行分块 $tilde(X) = mat(tilde(X)_1; tilde(X)_2)$，$tilde(X)_1$ 为 $p_1 times q$，$tilde(X)_2$ 为 $p_2 times q$，$p_1 + p_2 = p$。则 $tilde(X)_1$、$tilde(X)_2$ 的边缘密度为
#eqn("4.4a.1", $ tilde(f)_(p_1, q)(tilde(X)_1) = (|det(B)|^(p_1/2) |det(A_11 - A_12 A_22^(-1) A_21)|^(q/2))/pi^(p_1 q) e^(-"tr"((A_11 - A_12 A_22^(-1) A_21) tilde(X)_1 B tilde(X)_1^*)), $)
#eqn("4.4a.3", $ tilde(f)_(p_2, q)(tilde(X)_2) = (|det(B)|^(p_2/2) |det(A_22 - A_21 A_11^(-1) A_12)|^(q/2))/pi^(p_2 q) e^(-"tr"((A_22 - A_21 A_11^(-1) A_12) tilde(X)_2 B tilde(X)_2^*)). $)]
$p = 1$ 时得 (4.4a.2)：$tilde(f)_(1, q)(tilde(X)_1) = |det(B)|/pi^q e^(-(tilde(X)_1 - mu) B (tilde(X)_1 - mu)^*)$。

#thm("4.4a.2")[设 $tilde(X), A, B$ 如定理 4.4a.1，按列分块 $tilde(X) = (tilde(Y)_1, tilde(Y)_2)$，$tilde(Y)_1$ 为 $p times q_1$，$tilde(Y)_2$ 为 $p times q_2$，$q_1 + q_2 = q$。则
#eqn("4.4a.4", $ tilde(f)_(p, q_1)(tilde(Y)_1) = (|det(A)|^(q_1/2) |det(B_11 - B_12 B_22^(-1) B_21)|^(p/2))/pi^(p q_1) e^(-"tr"(A tilde(Y)_1 (B_11 - B_12 B_22^(-1) B_21) tilde(Y)_1^*)), $)
#eqn("4.4a.5", $ tilde(f)_(p, q_2)(tilde(Y)_2) = (|det(A)|^(q_2/2) |det(B_22 - B_21 B_11^(-1) B_12)|^(p/2))/pi^(p q_2) e^(-"tr"(A tilde(Y)_2 (B_22 - B_21 B_11^(-1) B_12) tilde(Y)_2^*)). $)]
$q = 1$ 时 $A > O$、$tilde(Y)_1$ 为 $p times 1$ 向量，密度为 $tilde(f)_(p, 1)(tilde(Y)_1) = |det(A)|/pi^p e^(-(tilde(Y)_1 - mu)^* A (tilde(Y)_1 - mu))$。

#heading(level: 3, outlined: true, bookmarked: true)[习题 4.4]

#numlist((
  [显式写出 $p = 3, q = 3$ 的实 $p times q$ 矩阵变量 Gaussian 密度，再积分掉其余变量，求 (1) $p = 2, q = 2$；(2) $p = 2, q = 1$；(3) $p = 1, q = 2$；(4) $p = 1, q = 1$ 的密度。取 $M = O$，$A, B$ 为一般正定参数矩阵。],
  [对复情形重做习题 4.4.1。],
  [写出习题 4.4.1、4.4.2 所得密度，并用矩阵分块与积分方法求 $p = 2, q = 2$ 时实、复两域的边缘密度。],
  [设 $2 times 2$ 实矩阵 $A > O$，第一行为 $(1, 1)$；$3 times 3$ 实矩阵 $B > O$，第一行为 $(1, -1, 1)$。补全 $(A, B)$，构造一个 $2 times 3$ 实矩阵变量 Gaussian 密度（自选非零位置矩阵），写出显式密度，并通过积分（直接或矩阵方法）求 (1) $1 times 3$ 矩阵变量 Gaussian 密度；(2) $2 times 2$ 矩阵变量 Gaussian 密度。],
  [若 $A$ 第一行为 $(1, 1 + i)$、$B$ 第一行为 $(2, 1 + i, 1 - i)$ 且 $A = A^* > O$、$B = B^* > O$，对复情形重做习题 4.4.4。],
))

#heading(level: 2, outlined: true, bookmarked: true)[4.5　实矩阵变量 Gaussian 情形的条件密度]

设 $p times q$ 实矩阵变量 Gaussian 密度参数 $M = O, A > O, B > O$，按行分块 $X = mat(X_1; X_2)$，$X_1$ 为 $p_1 times q$，$X_2$ 为 $p_2 times q$，$p_1 + p_2 = p$。已得 $X_2$ 的边缘密度。因此给定 $X_2$ 时 $X_1$ 的条件密度为
#ceq($ f_(p_1, q)(X_1 | X_2) = (f_(p, q)(X))/(f_(p_2, q)(X_2)) = (|A_11|^(q/2) |B|^(p_1/2))/(2 pi)^(p_1 q/2) e^(-1/2 "tr"[A_11 (X_1 + C) B (X_1 + C)']), $)
其中 $C = A_11^(-1) A_12 X_2$（$M = O$ 时；一般 $M = mat(M_1; M_2)$ 时 $C = -M_1 + A_11^(-1) A_12 (X_2 - M_2)$）。条件期望 $EE(X_1 | X_2) = -C = -A_11^(-1) A_12 X_2$（$M = O$）或 $M_1 - A_11^(-1) A_12 (X_2 - M_2)$（一般 $M$）。

#thm("4.5.1")[若 $p times q$ 矩阵 $X$ 具有参数 $M = O, A > O, B > O$ 的实矩阵变量 Gaussian 密度，按行分块 $X = mat(X_1; X_2)$，则给定 $X_2$ 时 $X_1$ 的条件密度为
#eqn("4.5.1", $ f_(p_1, q)(X_1 | X_2) = (|A_11|^(q/2) |B|^(p_1/2))/(2 pi)^(p_1 q/2) e^(-1/2 "tr"[A_11 (X_1 + C) B (X_1 + C)']), $) 其中 $C = A_11^(-1) A_12 X_2$（$M = O$），一般 $C = -M_1 + A_11^(-1) A_12 (X_2 - M_2)$。]

#cor("4.5.1")[实 Gaussian 情形中，给定 $X_2$ 时 $X_1$ 的条件期望为
#eqn("4.5.2", $ EE(X_1 | X_2) = M_1 - A_11^(-1) A_12 (X_2 - M_2). $)]

采用一般记号 $X ~ N_(p, q)(M, A, B)$，$A > O$，$B > O$，表示 $p times q$ 矩阵 $X$ 具有实矩阵变量 Gaussian 分布。相应的通常 $q$ 元多元正态密度记作 $X_1 ~ N_(1, q)(mu, B), B > O => X_1 ~ N_q (mu', B^(-1)), B > O$（$mu$ 为位置向量，$X_1$ 为 $1 times q$ 行向量），$B^(-1) = "Cov"(X_1)$。列情形记作 $Y_1 ~ N_(p, 1)(mu^((1)), A), A > O => Y_1 ~ N_p (mu^((1)), A^(-1))$，$A^(-1) = "Cov"(Y_1)$。

按列分块 $X = (Y_1, Y_2)$，$Y_1$ 为 $p times q_1$，$Y_2$ 为 $p times q_2$，$q_1 + q_2 = q$。则：

#thm("4.5.2")[设 $X, M, A, B$ 如定理 4.5.1，$X = (Y_1, Y_2)$ 按列分块，$M = (M_((1)), M_((2)))$。则给定 $Y_2$ 时 $Y_1$ 的条件密度为
#eqn("4.5.6", $ f_(p, q_1)(Y_1 | Y_2) = (|A|^(q_1/2) |B_11|^(p/2))/(2 pi)^(p q_1/2) e^(-1/2 "tr"[A(Y_1 - M_((1)) + C_1) B_11 (Y_1 - M_((1)) + C_1)']), $) 其中 $C_1 = (Y_2 - M_((2))) B_21 B_11^(-1)$，条件期望为
#eqn("4.5.7", $ EE(Y_1 | Y_2) = M_((1)) - (Y_2 - M_((2))) B_21 B_11^(-1). $) 给定 $Y_1$ 时 $Y_2$ 的条件密度为
#eqn("4.5.8", $ f_(p, q_2)(Y_2 | Y_1) = (|A|^(q_2/2) |B_22|^(p/2))/(2 pi)^(p q_2/2) e^(-1/2 "tr"[A(Y_2 - M_((2)) + C_2) B_22 (Y_2 - M_((2)) + C_2)']), $)
其中
#eqn("4.5.9", $ M_((2)) - C_2 = EE[Y_2 | Y_1] = M_((2)) - (Y_1 - M_((1))) B_12 B_22^(-1). $)]

#exmp("4.5.1")[设 $2 times 3$ 实矩阵 $X = (x_(i j))$ 具有参数 $M = mat(1, -1, 1; 2, 0, -1)$，$A = mat(2, 1; 1, 3)$，$B = mat(2, -1, 1; -1, 3, 0; 1, 0, 1)$ 的矩阵变量 Gaussian 分布。按行分块 $X = mat(X_1; X_2) = [Y_1, Y_2]$，$Y_1 = mat(x_11, x_12; x_21, x_22)$，$Y_2 = mat(x_13; x_23)$。求条件密度 $X_1|X_2$、$X_2|X_1$、$Y_1|Y_2$、$Y_2|Y_1$ 及条件期望。]

#sol[
  分块得 $A_11 = (2)$，$A_12 = (1)$，$A_21 = (1)$，$A_22 = (3)$，$B_11 = mat(2, -1; -1, 3)$，$B_12 = mat(1; 0)$，$B_21 = [1, 0]$，$B_22 = (1)$。计算 $A_11 - A_12 A_22^(-1) A_21 = 5/3$，$A_22 - A_21 A_11^(-1) A_12 = 5/2$，$B_22 - B_21 B_11^(-1) B_12 = 2/5$，$B_11 - B_12 B_22^(-1) B_21 = mat(1, -1; -1, 3)$。条件期望为 $EE[X_1 | X_2] = M_1 - A_11^(-1) A_12 (X_2 - M_2)$ 等；代入各参数即可得相应条件密度（按 (4.5.1)、(4.5.6)、(4.5.8)）。计算完毕。
]

#heading(level: 2, outlined: true, bookmarked: true)[4.5a　复矩阵变量 Gaussian 情形的条件密度]

记 $tilde(X) ~ tilde(N)_(p, q)(tilde(M), A, B)$，$A = A^* > O$，$B = B^* > O$。与实情形平行：

#thm("4.5a.1")[设 $p times q$ 矩阵 $tilde(X)$ 具有复矩阵变量 Gaussian 密度 $tilde(f)_(p, q)(tilde(X))$，按行分块 $tilde(X) = mat(tilde(X)_1; tilde(X)_2)$，$tilde(X)_1$ 为 $p_1 times q$，$tilde(X)_2$ 为 $p_2 times q$，$p_1 + p_2 = p$。则给定 $tilde(X)_2$ 时 $tilde(X)_1$ 的条件密度为
#eqn("4.5a.1", $ tilde(f)_(p_1, q)(tilde(X)_1 | tilde(X)_2) = (|det(A_11)|^(q/2) |det(B)|^(p_1/2))/pi^(p_1 q) e^(-"tr"[A_11 (tilde(X)_1 - M_1 + tilde(C)) B (tilde(X)_1 - M_1 + tilde(C))^*]), $) 其中 $tilde(C) = A_11^(-1) A_12 (tilde(X)_2 - M_2)$，$EE[tilde(X)] = tilde(M) = mat(M_1; M_2)$，且
#eqn("4.5a.2", $ EE(tilde(X)_1 | tilde(X)_2) = M_1 - A_11^(-1) A_12 (tilde(X)_2 - M_2) quad ("若" tilde(M) != O); quad = -A_11^(-1) A_12 tilde(X)_2 quad ("若" tilde(M) = O). $) 类似地，
#eqn("4.5a.3", $ tilde(f)_(p_2, q)(tilde(X)_2 | tilde(X)_1) = (|det(A_22)|^(q/2) |det(B)|^(p_2/2))/pi^(p_2 q) e^(-"tr"[A_22 (tilde(X)_2 - M_2 + C_1) B (tilde(X)_2 - M_2 + C_1)^*]), $) 其中 $C_1 = A_22^(-1) A_21 (tilde(X)_1 - M_1)$，且
#eqn("4.5a.4", $ EE(tilde(X)_2 | tilde(X)_1) = M_2 - A_22^(-1) A_21 (tilde(X)_1 - M_1). $)]

#thm("4.5a.2")[设 $tilde(X)$ 如定理 4.5a.1，按列分块 $tilde(X) = (tilde(Y)_1, tilde(Y)_2)$，$tilde(Y)_1$ 为 $p times q_1$，$tilde(Y)_2$ 为 $p times q_2$，$q_1 + q_2 = q$。则
#eqn("4.5a.5", $ tilde(f)_(p, q_1)(tilde(Y)_1 | tilde(Y)_2) = (|det(A)|^(q_1/2) |det(B_11)|^(p/2))/pi^(p q_1) e^(-"tr"[A(tilde(Y)_1 - M_((1)) + tilde(C)_((1))) B_11 (tilde(Y)_1 - M_((1)) + tilde(C)_((1)))^*]), $)
其中 $tilde(C)_((1)) = (tilde(Y)_2 - M_((2))) B_21 B_11^(-1)$，且
#eqn("4.5a.6", $ EE(tilde(Y)_1 | tilde(Y)_2) = M_((1)) - (tilde(Y)_2 - M_((2))) B_21 B_11^(-1). $) 给定 $tilde(Y)_1$ 时 $tilde(Y)_2$ 的条件密度为
#eqn("4.5a.7", $ tilde(f)_(p, q_2)(tilde(Y)_2 | tilde(Y)_1) = (|det(A)|^(q_2/2) |det(B_22)|^(p/2))/pi^(p q_2) e^(-"tr"[A(tilde(Y)_2 - M_((2)) + C_((2))) B_22 (tilde(Y)_2 - M_((2)) + C_((2)))^*]), $) 其中 $C_((2)) = (tilde(Y)_1 - M_((1))) B_12 B_22^(-1)$，条件期望为
#eqn("4.5a.8", $ EE[tilde(Y)_2 | tilde(Y)_1] = M_((2)) - (tilde(Y)_1 - M_((1))) B_12 B_22^(-1). $)]

#exmp("4.5a.1")[设 $2 times 3$ 复矩阵变量 Gaussian 分布参数 $A = mat(2, i; -i, 1)$，$B = mat(3, -i, 0; i, 2, i; 0, -i, 1)$，$tilde(M) = mat(1+i, i, -i; i, 2+i, 1-i)$。按 $tilde(X) = mat(tilde(X)_1; tilde(X)_2) = [tilde(Y)_1, tilde(Y)_2]$ 分块，求各条件密度与条件期望。]

#sol[
  分块得 $B_22 = mat(2, i; -i, 1)$，$B_21 = mat(-1; 0)$？按原书相应分块 $B_22 = mat(2, i; -i, 1)$，$B_21 = mat(-1; 0)$，$A_11 = (2)$，$A_12 = "(i)"$，$A_21 = (-i)$，$A_22 = (1)$。计算 $A_11 - A_12 A_22^(-1) A_21 = 1$，$A_22 - A_21 A_11^(-1) A_12 = 1/2$，$B_11 - B_12 B_22^(-1) B_21 = 2$，$B_22 - B_21 B_11^(-1) B_12 = mat(5/3, i; -i, 1)$。代入 (4.5a.1)、(4.5a.3)、(4.5a.5)、(4.5a.7) 得四个条件密度，其中 $EE[tilde(X)_1 | tilde(X)_2] = M_1 - A_11^(-1) A_12 (tilde(X)_2 - M_2)$ 等。具体地，$EE[tilde(X)_1 | tilde(X)_2] = [1+i, i, -i] - i(tilde(X)_2 - [i, 2+i, 1-i])$，$EE[tilde(X)_2 | tilde(X)_1] = [i, 2+i, 1-i] + i(tilde(X)_1 - [1+i, i, -i])$；其余按式中参数计算。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.5.1　$q = 1$ 情形的再考察]

$q = 1$ 时为通常 $p$ 元 Gaussian 密度。先看实情形：设 $p times 1$ 向量 $Y_1 = mat(Y_((1)); Y_((2)))$，其中 $Y_((1))$ 为 $p_1 times 1$，$Y_((2))$ 为 $p_2 times 1$，$p_1 + p_2 = p$。由 (4.5.2)（$q = 1$），
#eqn("4.5.10", $ EE[Y_((1)) | Y_((2))] = M_((1))^(p_1) - A_11^(-1) A_12 (Y_((2)) - M_((2))^(p_2)), $)
其中 $A = Sigma^(-1)$，$Sigma$ 为 $Y_1$ 的协方差矩阵。把 $Sigma$ 分块为 $Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22)$，由分块矩阵结果 $-A_11^(-1) A_12 = Sigma_12 Sigma_22^(-1)$。于是
#eqn("4.5.12", $ EE[Y_((1)) | Y_((2))] = M_((1))^(p_1) + Sigma_12 Sigma_22^(-1)(Y_((2)) - M_((2))^(p_2)). $)
$p_1 = 1$ 时
#eqn("4.5.13", $ EE[y_1 | Y_((2))] = m_1 + Sigma_12 Sigma_22^(-1)(Y_((2)) - M_((2))^(p_2)), quad p_2 = p - 1. $)
令 $sigma_j = sigma_(j j) = "Var"(y_j)$，$sigma_(i j) = "Cov"(y_i, y_j)$，$rho_(i j)$ 为相关系数，则 $Sigma_12 = [sigma_1 sigma_2 rho_12, dots, sigma_1 sigma_p rho_(1 p)]$，$Sigma = D R D$，$D = "diag"(sigma_1, dots, sigma_p)$，$R = (rho_(i j))$ 为相关矩阵，$rho_(i j) = rho_(j i)$，$rho_(j j) = 1$。故 $Sigma^(-1) = D^(-1) R^(-1) D^(-1)$，
#eqn("4.5.14", $ Sigma^(-1) = D^(-1) R^(-1) D^(-1). $)
于是 (4.5.13) 可用方差与相关系数表示为
#eqn("4.5.15", $ EE[y_1 | Y_((2))] = m_1 + sigma_1 R_12 R_22^(-1) D_((2))^(-1)(Y_((2)) - M_((2))^(p_2)), $) 其中 $D_((2)) = "diag"(sigma_2, dots, sigma_p)$。特别 $p = 2$ 时
#eqn("4.5.16", $ EE[y_1 | y_2] = m_1 + (sigma_1/sigma_2) rho_12 (y_2 - m_2), $) 即 $y_1$ 对 $y_2$ 的回归或给定 $y_2$ 时 $y_1$ 的最佳预测。

#heading(level: 2, outlined: true, bookmarked: true)[4.6　实矩阵变量 Gaussian 密度的抽样]

设 $p times q$ 矩阵 $X_alpha = (x_(i j alpha))$ 具有参数 $M, A > O, B > O$ 的实矩阵变量 Gaussian 密度。若 $n$ 个与 $X_alpha$ 独立同分布的矩阵随机变量可得，称有容量 $n$ 的简单随机样本。$q = 1$ 时为 $p$ 向量 $Y_1$；$p times n$ 样本矩阵 $Y = [Y_1, dots, Y_n]$，各列 $Y_j$ 独立同分布。令 $J$ 为 $n times 1$ 全 1 向量，$overline(Y) = 1/n Y J$，粗体 $overline(Y) = [overline(Y), dots, overline(Y)]$，$S = (Y - overline(Y))(Y - overline(Y))' = (s_(i j))$，$s_(i j) = sum_(k=1)^n (y_(i k) - overline(y)_i)(y_(j k) - overline(y)_j)$。$S$ 称为样本乘积和矩阵或修正样本乘积和矩阵，修正指从各自均值 $overline(y)_1, dots, overline(y)_p$ 取偏差；$1/n s_(i j)$ 为 $y_i, y_j$ 的样本协方差（$i != j$），$1/n s_(i i)$ 为 $y_i$ 的样本方差。由 $J J'$ 为全 1 矩阵、$J' J = n$，有 $1/n Y J J' = overline(Y) => Y - overline(Y) = Y[I - 1/n J J']$，故
#eqn("4.6.2", $ S = Y[I - 1/n J J'] Y'. $)
令 $C_1 = I_n - 1/n J J'$，则 $C_1^2 = C_1$，秩为 $n - 1$；令 $C_2 = 1/n J J'$，则 $C_2^2 = C_2$，秩为 1，$C_1 C_2 = O$。因此 $Y - overline(Y) = Y C_1$ 与 $overline(Y) = Y C_2$ 独立分布，从而 $S$ 与 $overline(Y)$ 独立分布。

#thm("4.6.1, 4.6a.1")[设 $Y_1, dots, Y_n$ 是来自 $p$ 元实 Gaussian 总体 $N_p (mu, Sigma)$，$Sigma > O$ 的容量 $n$ 简单随机样本，$overline(Y)$ 为样本均值，$S$ 为样本乘积和矩阵，则 $overline(Y)$ 与 $S$ 统计独立。复域中，若 $tilde(Y)_j$ iid $tilde(N)_p (tilde(mu), tilde(Sigma))$，$tilde(Sigma) = tilde(Sigma)^* > O$，则 $overline(tilde(Y))$ 与 $tilde(S)$ 独立分布。]

#heading(level: 3, outlined: true, bookmarked: true)[4.6.1　样本乘积和矩阵的分布：实情形]

重新采用 4.6 节记号，设 $p times n$ 矩阵 $Y$ 的各列 $Y_1, dots, Y_n$ 为 iid $N_p (mu, Sigma)$，$Sigma > O$。样本均值 $overline(Y) = 1/n (Y_1 + dots.c + Y_n) = 1/n Y J$，$overline(Y) = [overline(Y), dots, overline(Y)] = Y C_2$，$C_2 = 1/n J J'$。$C_1 = I_n - C_2$ 幂等、秩 $n - 1$，$C_2$ 幂等、秩 1。因 $C_1 = C_1'$，存在 $n times n$ 标准正交矩阵 $P$ 使 $P' C_1 P = D = mat(I_(n-1), O; O, 0)$。令 $Y = Z P'$，$Z$ 为 $p times n$，则 $Y C_1 = Z P' C_1 P P' = Z D P'$，故
#eqn("4.6.3", $ S = (Y C_1)(Y C_1)' = Z D D' Z' = Z_(n-1) Z_(n-1)', $)
其中 $Z_(n-1)$ 为删除 $Z$ 最后一列所得的 $p times (n - 1)$ 矩阵，含 $p(n - 1)$ 个不同实变量。于是定理 4.2.1—4.2.3 及复域相应结果可应用于 $Z_(n-1)$。当 $Y_1 ~ N_p (mu, Sigma)$ 时 $Y - overline(Y)$ 的期望为 $O$，故 $Y - overline(Y) = (Y - M) - (overline(Y) - M)$，涉及 $Y - overline(Y)$ 时不失一般性可假定 $Y_1 ~ N_p (O, Sigma)$。

#thm("4.6.2")[设 $Y, overline(Y), overline(Y), J, C_1, C_2$ 如本节定义，则 $(Y - overline(Y)) J = O$（$Y$ 的列存在线性关系），但 (4.6.3) 中 $Z_(n-1)$ 的所有元素为不同实变量，故定理 4.2.1—4.2.3 适用于 $Z_(n-1)$。]

复 Gaussian 情形的相应结果同样成立。更一般地，若 $p times q$ 矩阵 $X_alpha = (x_(i j alpha))$ 具有矩阵变量 Gaussian 密度，$X_alpha$ 为第 $alpha$ 个样本（$alpha = 1, dots, n$），样本矩阵 $bold(X) = [X_1, dots, X_n]$ 为 $p times n q$，样本平均 $overline(X) = (overline(x)_(i j))$，$overline(x)_(i j) = 1/n sum_(alpha=1)^n x_(i j alpha)$，样本偏差矩阵 $bold(X)_d = [X_1 - overline(X), dots, X_n - overline(X)]$。样本乘积和矩阵 $S = bold(X)_d bold(X)_d'$ 可分解为各列对应的样本乘积和矩阵之和：
#eqn("4.6.5", $ S = S_1 + dots.c + S_q, $)
其中 $S_j$ 为样本矩阵第 $j$ 列对应的 $p times p$ 样本乘积和矩阵。

#thm("4.6.4")[设 $X_alpha = (x_(i j alpha))$ 为实 $p times q$ 矩阵，$X_alpha, overline(X), bold(X), bold(X)_d, S, S_1, dots, S_q$ 如上定义，则 $p times n q$ 样本矩阵 $bold(X)$ 的样本乘积和矩阵为 $S = S_1 + dots.c + S_q$。]

#exmp("4.6.1")[考虑 $2 times 2$ 实矩阵变量 $N_(2, 2)(O, A, B)$ 分布，$A = mat(2, 1; 1, 1)$，$B = mat(3, -1; -1, 2)$。设 $X_alpha$（$alpha = 1, dots, 5$）为简单随机样本，观测为
#ceq($ X_1 = mat(1, 1; 1, 2), X_2 = mat(-1, 1; -2, 1), X_3 = mat(0, 1; 1, 2), X_4 = mat(-1, 1; 1, 2), X_5 = mat(-4, 1; -1, -2). $)
计算样本矩阵、样本平均、样本偏差矩阵与样本乘积和矩阵。]

#sol[
  样本平均为 $overline(X) = 1/5 sum_(alpha=1)^5 X_alpha = mat(-1, 1; 0, 1)$。偏差 $X_(alpha d) = X_alpha - overline(X)$ 为 $mat(2, 0; 1, 1), mat(0, 0; -2, 0), mat(1, 0; 1, 1), mat(0, 0; 1, 1), mat(-3, 0; -1, -3)$。样本乘积和矩阵 $S = S_1 + S_2$，分别由各 $X_(alpha d)$ 的第一列与第二列计算：
  #ceq($ S_1 = mat(14, 6; 6, 8), quad S_2 = mat(0, 0; 0, 12), quad S = mat(14, 6; 6, 20). $)
  也可直接由 $S = bold(X)_d bold(X)_d'$ 验证。计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.6a　一般复矩阵变量情形]

设 $tilde(X)_alpha = (tilde(x)_(i j alpha))$ 为复域中 $p times q$ 矩阵，$tilde(x)_(i j alpha)$ 为不同复标量变量。来自由 $tilde(X)_1$ 指定总体的容量 $n$ 简单随机样本中，$tilde(X)_alpha$（$alpha = 1, dots, n$）iid 如 $tilde(X)_1$，样本矩阵 $bold(tilde(X)) = [tilde(X)_1, dots, tilde(X)_n]$ 为 $p times n q$，样本平均 $overline(tilde(X)) = (overline(tilde(x))_(i j))$，$overline(tilde(x))_(i j) = 1/n sum_(alpha=1)^n tilde(x)_(i j alpha)$，样本偏差矩阵 $tilde(X)_d = [tilde(X)_1 - overline(tilde(X)), dots, tilde(X)_n - overline(tilde(X))]$，样本乘积和矩阵 $tilde(S) = tilde(X)_d tilde(X)_d^*$。若 $tilde(S)_j$ 为对应第 $j$ 列的样本乘积和矩阵，则：

#thm("4.6a.3")[设 $tilde(X), overline(tilde(X)), tilde(X)_d, tilde(S), tilde(S)_j$ 如上定义，则
#eqn("4.6a.1", $ tilde(S) = tilde(S)_1 + dots.c + tilde(S)_q = tilde(X)_d tilde(X)_d^*. $)]

#exmp("4.6a.1")[考虑 $2 times 2$ 复矩阵变量 $tilde(N)_(2, 2)(O, A, B)$ 分布，$A = mat(2, 1+i; 1-i, 3)$，$B = mat(2, i; -1, 2)$。来自该总体的容量 4 简单随机样本的观测为
#ceq($ tilde(X)_1 = mat(2, i; -i, 1), tilde(X)_2 = mat(3, -i; i, 1), tilde(X)_3 = mat(1, 1-i; 1+i, 3), tilde(X)_4 = mat(2, 3+i; 3-i, 7). $)
求观测样本平均、样本矩阵、样本偏差矩阵与样本乘积和矩阵。]

#sol[
  样本平均为 $overline(tilde(X)) = 1/4 sum_(alpha=1)^4 tilde(X)_alpha = mat(2, 1; 1, 3)$。偏差矩阵为 $tilde(X)_1d = mat(0, -1+i; -1-i, -2)$，$tilde(X)_2d = mat(1, -1-i; -1+i, -2)$，$tilde(X)_3d = mat(-1, -i; i, 0)$，$tilde(X)_4d = mat(0, 2+i; 2-i, 4)$。由 $tilde(S) = tilde(S)_1 + tilde(S)_2$ 计算得
  #ceq($ tilde(S)_1 = mat(2, -1; -1, 10), quad tilde(S)_2 = mat(10, 12+4i; 12-4i, 24), quad tilde(S) = mat(12, 11+4i; 11-4i, 34). $)
  直接计算 $tilde(X)_d tilde(X)_d^*$ 也得此结果。计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[习题 4.6]

#numlist((
  [设 $2 times 2$ 矩阵 $A$ 第一行为 $(1, 1)$，$3 times 3$ 矩阵 $B$ 第一行为 $(1, -1, 1)$。自选实数补全 $A > O, B > O$。考虑 $2 times 3$ 矩阵 $X$ 具有位置矩阵 $M = O$、参数 $A, B$ 的实矩阵变量 Gaussian 密度。令 $X_1, X_2$ 为 $X$ 的第一、二行，求 $X_1, X_2$ 的边缘密度，给定 $X_2$ 时 $X_1$ 及给定 $X_1$ 时 $X_2$ 的条件密度，$X_2 = (1, 0, 1)$ 时 $X_1$ 的条件期望，以及 $X_1 = (1, 2, 3)$ 时 $X_2$ 的条件期望。],
  [考虑习题 4.6.1 中的 $X$。令前两列为 $Y_1$，最后一列为 $Y_2$。求 $Y_1, Y_2$ 的边缘密度，$Y_1|Y_2$、$Y_2|Y_1$ 的条件密度，以及 $Y_2 = (1, -1)$ 时 $Y_1$ 的条件期望与 $Y_1 = mat(1, 1; 1, 2)$ 时 $Y_2$ 的条件期望。],
  [设 $2 times 2$ 矩阵 $A > O$、$3 times 3$ 矩阵 $B > O$，第一行分别为 $(1, 1-i)$ 与 $(2, i, 1+i)$。自选复数补全 $A = A^* > O$、$B = B^* > O$。考虑 $2 times 3$ 矩阵 $tilde(X)$ 具有参数 $A, B$、零位置矩阵的复矩阵变量 Gaussian 密度。按习题 4.6.1 的行分块，回答该题全部问题。],
  [设 $A, B, tilde(X)$ 如习题 4.6.3，按习题 4.6.2 的列分块，回答该题全部问题。],
  [对习题 4.6.4 取非零位置矩阵 $tilde(M) = mat(2, 1-i, i; 1+i, 2+i, -3i)$ 重做。],
))

#heading(level: 2, outlined: true, bookmarked: true)[4.7　奇异矩阵变量 Gaussian 分布]

考虑实情形 mgf (4.3.3)：
#eqn("4.7.1", $ M_X (T) = e^("tr"(T M') + 1/2 "tr"(Sigma_1 T Sigma_2 T')), $)
其中 $Sigma_1 = A^(-1) > O$，$Sigma_2 = B^(-1) > O$。复情形 mgf 为
#eqn("4.7a.1", $ tilde(M)_(tilde(X))(tilde(T)) = e^((tilde(T) tilde(M)^*)) + 1/4 "tr"(Sigma_1 tilde(T) Sigma_2 tilde(T)^*). $)
若把 $Sigma_1, Sigma_2$ 限制为半正定（$Sigma_1 >= O$，$Sigma_2 >= O$），仍可借助 (4.7.1)、(4.7a.1) 研究许多分布性质，但除非 $Sigma_1, Sigma_2$ 均严格正定，对应密度不存在：只要 $A$ 或 $B$ 中至少一个奇异，$p times q$ 实或复矩阵变量密度就不存在。当 $Sigma_1, Sigma_2$ 中一个或两个仅半正定时，相应分布称为实矩阵变量奇异 Gaussian 与复矩阵变量奇异 Gaussian。例如在 $2 times 3$ 实矩阵变量 Gaussian 密度的 mgf 中取
#ceq($ Sigma_1 = mat(4, 2; 2, 1), quad Sigma_2 = mat(3, -1, 0; -1, 2, 1; 0, 1, 1), $)
则 $Sigma_1$ 半正定（顺序主子式 $4 > 0$，$|Sigma_1| = 0$），$Sigma_2$ 正定（$3 > 0$，$abs(mat(3, -1; -1, 2)) = 5 > 0$，$|Sigma_2| = 2 > 0$），故所得 Gaussian 分布没有密度，但仍可通过其 mgf 研究分布性质。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(2)[A. M. Mathai and Nicy Sebastian (2022): On distributions of covariance structures, *Communications in Statistics, Theory and Methods*, doi:10.1080/03610926.2022.2045022.]
]
