#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.7　$Sigma$ 为对角矩阵时对角元的相等性：实情形]

对于 $p$ 元实非奇异 $N_p (mu, Sigma)$ 总体，只要 $Sigma$ 为对角矩阵，各分量就独立分布为一元正态随机变量。考虑容量 $n$ 的简单随机样本，即一组 $p times 1$ 向量 $X_1, dots, X_n$，它们 iid 如 $X_j ~ N_p (mu, Sigma)$，其中假设 $Sigma = "diag"(sigma_1^2, dots, sigma_p^2)$。令 $X_j = (x_(1 j), dots, x_(p j))'$，上述样本中 $x_(r j)$（$j = 1, dots, n$）的联合密度记为 $L_r$，由
#ceq($ L_r = product_(j = 1)^n e^(-(x_(r j) - mu_r)^2/(2 sigma_r^2))/((2 pi)^(1/2) (sigma_r)^(1/2)) = e^(-1/(2 sigma_r^2) sum_(j = 1)^n (x_(r j) - mu_r)^2)/((2 pi)^(n/2) (sigma_r^2)^(n/2)) $)
给出。然后将 $mu_r$ 与 $sigma_r^2$ 的极大似然估计代入 $L_r$，其最大值为
#ceq($ max L_r = (n^(n/2) e^(-n/2))/((2 pi)^(n/2) (s_(r r))^(n/2)), quad s_(r r) = sum_(j = 1)^n (x_(r j) - overline(x)_r)^2. $)
在原假设 $H_o$ 下，$sigma_2^2 = dots.c = sigma_p^2 equiv sigma^2$，$sigma^2$ 的 MLE 是一个合并估计，等于 $1/(n p)(s_11 + dots.c + s_(p p))$。因此，此情形下 $lambda$ 准则如下：
#eqn("6.7.1", $ lambda = frac(sup_omega L, sup_Omega L) = frac([s_11 s_22 dots.c s_(p p)]^(n/2), [((s_11 + dots.c + s_(p p))/p)]^(n p/2)). $)
若令
#eqn("6.7.2", $ u_3 = lambda^(2/n) = (p^p (product_(j = 1)^p s_(j j)))/((sum_(j = 1)^p s_(j j))^p), $)
则对任意 $h$，$u_3$ 的 $h$ 阶矩如下：
#eqn("6.7.3", $ EE[u_3^h | H_o] = EE[ (p^(p h) (product_(j = 1)^p s_(j j)^h))/((s_11 + dots.c + s_(p p))^(p h)) ] = (product_(j = 1)^p EE[s_(j j)^h]) p^(p h) EE[(s_11 + dots.c + s_(p p))^(-p h)]. $)
注意在 $H_o$ 下 $s_(j j)/sigma_(j j)^2 ~ chi_(n - 1)^2 = chi_m^2$（iid），$m = n - 1$，$j = 1, dots, p$，$s_(j j)$ 的密度具有形式
#ceq($ f_(s_(j j)) (s_(j j)) = (s_(j j)^(m/2 - 1) e^(-s_(j j)/(2 sigma^2)))/((2 sigma^2)^(m/2) Gamma(m/2)), quad 0 <= s_(j j) < infinity, quad m = n - 1 = 1, 2, dots.c. quad "(i)" $)
注意 $(s_11 + dots.c + s_(p p))^(-p h)$ 可替换为等价积分
#ceq($ (s_11 + dots.c + s_(p p))^(-p h) = 1/Gamma(p h) integral_0^infinity x^(p h - 1) e^(-x (s_11 + dots.c + s_(p p))) d x, quad "Re"(h) > 0. quad "(ii)" $)
由于 $s_(j j)$ 相互独立，$s_11, dots, s_(p p)$ 的联合密度是 (i) 中密度的乘积；对 $s_11, dots, s_(p p)$ 积分后，得到
#ceq($ 1/((2 sigma^2)^(m p/2)) {product_(j = 1)^p (Gamma(m/2 + h))/(Gamma(m/2))} {product_(j = 1)^p (1 + 2 sigma^2 x)^(-(m/2 + h))} = ([Gamma(m/2 + h)]^p)/([Gamma(m/2)]^p) (1 + 2 sigma^2 x)^(-p(m/2 + h)). $)
现在关于 $x$ 的积分可计算如下：
#ceq($ (2 sigma^2)^(p h)/Gamma(p h) integral_0^infinity x^(p h - 1) (1 + 2 sigma^2 x)^(-p(m/2 + h)) d x = (Gamma((m p)/2))/(Gamma((m p)/2 + p h)), quad "Re"(h) > 0. $)
因此，
#eqn("6.7.4", $ EE[u_3^h | H_o] = p^(p h) ([Gamma(m/2 + h)]^p)/([Gamma(m/2)]^p) (Gamma((m p)/2))/(Gamma((m p)/2 + p h)), quad "Re"(h) > 0. $)
$u_3$ 的密度可用 $H$ 函数写出。由于 $p$ 为正整数，可用 Gauss 乘法公式展开一个 gamma 比：
#ceq($ (Gamma((m p)/2))/(Gamma((m p)/2 + p h)) = ((2 pi)^((1 - p)/2) p^((p m)/2 - 1/2) Gamma(m/2) Gamma(m/2 + 1/p) dots.c Gamma(m/2 + (p - 1)/p))/((2 pi)^((1 - p)/2) p^((p m)/2 - 1/2 + p h) Gamma(m/2 + h) dots.c Gamma(m/2 + (p - 1)/p + h)) $)
对 $p = 1, 2, dots.c$，$m >= p$。相应地，
#eqn("6.7.5", $ EE[u_3^h | H_o] = ([Gamma(m/2 + h)]^p)/([Gamma(m/2)]^p) product_(j = 0)^(p - 1) (Gamma(m/2 + j/p))/(Gamma(m/2 + j/p + h)) $)
#ceq($ = ([Gamma(m/2 + h)]^(p - 1))/([Gamma(m/2)]^(p - 1)) product_(j = 1)^(p - 1) (Gamma(m/2 + j/p))/(Gamma(m/2 + j/p + h)) = c_(3, p - 1) ([Gamma(m/2 + h)]^(p - 1))/(product_(j = 1)^(p - 1) Gamma(m/2 + j/p + h)), $)
#eqn("6.7.6", $ c_(3, p - 1) = (product_(j = 1)^(p - 1) Gamma(m/2 + j/p))/([Gamma(m/2)]^(p - 1)), quad "Re"(m/2 + h) > 0. $)
因此，对 $h = s - 1$，(6.7.5) 是 $u_3$ 密度的 Mellin 变换。于是，将密度记为 $f_(u_3) (u_3)$，我们有
#eqn("6.7.7", $ f_(u_3) (u_3 | H_o) = c_(3, p - 1) G_(p - 1, p - 1)^(p - 1, 0) (u_3 | mat(m/2 - 1 + j/p, j = 1, dots, p - 1; m/2 - 1, dots, m/2 - 1)), quad 0 <= u_3 <= 1, $)
且在其余处为零。

在复情形中，$h$ 阶矩如下：
#eqn("6.7a.1", $ EE[tilde(u)_3^h | H_o] = tilde(c)_(3, p - 1) ([Gamma_tilde(m + h)]^(p - 1))/(product_(j = 1)^(p - 1) Gamma_tilde(m + j/p + h)), $)
#eqn("6.7a.2", $ tilde(c)_(3, p - 1) = (product_(j = 1)^(p - 1) Gamma_tilde(m + j/p))/([Gamma_tilde(m)]^(p - 1)), $)
相应的密度由
#eqn("6.7a.3", $ tilde(f)_(tilde(u)_3) (tilde(u)_3 | H_o) = tilde(c)_(3, p - 1) G_(p - 1, p - 1)^(p - 1, 0) (tilde(u)_3 | mat(m - 1 + j/p, j = 1, dots, p - 1; m - 1, dots, m - 1)), quad 0 <= |tilde(u)_3| <= 1, $)
给出，且在其余处为零，其中 $G$ 表示实 $G$ 函数。

#heading(level: 4, outlined: true, bookmarked: true)[实与复情形：$p = 2$]
由 (6.7.5) 可见，当 $p = 2$ 时，实情形中 $u_3$ 是参数为 $(alpha = m/2, beta = 1/p)$ 的实 1 型 beta 变量。当 $p >= 3$ 时会出现二阶或更高阶极点，所得密度函数可用广义超几何函数表示，此处不显式给出。关于 $G$ 函数的一般级数展开，读者可参考 Mathai (1970a, 1993)。

在复情形中，当 $p = 2$ 时，$tilde(u)_3$ 具有参数为 $(alpha = m, beta = 1/p)$ 的实 1 型 beta 密度。此情形下当 $p >= 3$ 时也会出现高阶极点，因此此处不给出相应密度的显式形式。一般情形中检验统计量的精确零与非零分布由 Mathai 与 Saxena (1973) 导出，Mathai (1979a,b) 提供了高精度的百分位点。

当 $n -> infinity$ 时也可得到渐近结果。考虑 $lambda$ 的 $h$ 阶矩，它可由实情形的 (6.7.5) 或复情形的 (6.7a.1) 得到。然后参考推论 6.5.2，无论实情形还是复情形，$delta_j = j/p$。因此，在实与复两种情形中都有 $2[sum_(j = 1)^(p - 1) delta_j] = 2 sum_(j = 1)^(p - 1) j/p = (p - 1)$。此外注意到，在复情形中，由于 $tilde(Sigma)$ 是 Hermitian 正定的，对角元为实数。相应地，无论实情形还是复情形，$H_o$ 施加的约束个数均为 $p - 1$。因此得如下结果。

#thm("6.7.1")[考虑在协方差矩阵已为对角矩阵的条件下检验对角元相等的 $lambda$ 准则。则当 $n -> infinity$ 时，在实情形与复情形中均有 $-2 ln lambda -> chi_(p - 1)^2$。]

#heading(level: 2, outlined: true, bookmarked: true)[6.8　协方差矩阵为分块对角矩阵的假设：实情形]

我们讨论 6.6 节所考察问题的一个推广，再次考虑实 Gaussian 向量的情形。设 $X_1, dots, X_n$ iid 如 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，且
#ceq($ X_j = mat(x_(1 j); dots.v; x_(p j)) = mat(X^((1 j)); dots.v; X^((k j))), quad X^((1 j)) = mat(x_(1 j); dots.v; x_(p_1 j)), quad X^((2 j)) = mat(x_(p_1 + 1, j); dots.v; x_(p_1 + p_2, j)), dots.c, $)
#ceq($ Sigma = mat(Sigma_11, O, dots.c, O; O, Sigma_22, dots.down, O; dots.v, dots.down, dots.down, dots.v; O, O, dots.c, Sigma_(k k)), quad Sigma_(j j) "为" p_j times p_j, j = 1, dots, k. $)
此情形下，$p times 1$ 实 Gaussian 向量被细分为阶为 $p_1, dots, p_k$ 的子向量，使得 $p_1 + dots.c + p_k = p$；在原假设 $H_o$ 下，假设 $Sigma$ 为分块对角矩阵，这意味着各子向量相互独立分布，分别为 $p_j$ 元实 Gaussian 向量，均值向量为 $mu^((j))$、协方差矩阵为 $Sigma_(j j)$，$j = 1, dots, k$。则原假设下样本值的联合密度可写为 $L = product_(r = 1)^k L_r$，其中 $L_r$ 是对应于子向量 $X^((r j))$（$j = 1, dots, n$，$r = 1, dots, k$）的样本值的联合密度。令一般 $p times n$ 样本矩阵为 $X = (X_1, dots, X_n)$，注意到 $X$ 的前 $p_1$ 行所代表的样本对应于来自第一个子向量 $X^((1 j)) ~ N_(p_1) (mu^((1)), Sigma_11)$，$Sigma_11 > O$，$j = 1, dots, n$，iid 的样本。$mu^((r))$ 与 $Sigma_(r r)$ 的 MLE 分别是相应的样本均值与样本协方差矩阵。因此，$L_r$ 的最大值可表示为
#ceq($ max L_r = (e^(-n p_r/2) n^(n p_r/2))/((2 pi)^(n p_r/2) |S_(r r)|^(n/2)) => product_(r = 1)^k max L_r = (e^(-n p/2) n^(n p/2))/((2 pi)^(n p/2) product_(r = 1)^k |S_(r r)|^(n/2)). $)
于是
#eqn("6.8.1", $ lambda = frac(sup_omega L, sup_Omega L) = frac(|S|^(n/2), product_(r = 1)^k |S_(r r)|^(n/2)), $)
且
#eqn("6.8.2", $ u_4 equiv lambda^(2/n) = |S|/(product_(r = 1)^k |S_(r r)|). $)
注意到协方差矩阵 $Sigma = (sigma_(i j))$ 可用总体相关矩阵表示。若令 $D = "diag"(sigma_1, dots, sigma_p)$，其中 $sigma_t^2 = sigma_(t t)$ 表示与 $X_j = (x_(1 j), dots, x_(p j))'$（$X$ 的协方差矩阵为 $Sigma$）中分量 $x_(t j)$ 相联系的方差，并令 $R = (rho_(r s))$ 为总体相关矩阵，其中 $rho_(r s)$ 是分量 $x_(r j)$ 与 $x_(s j)$ 之间的总体相关，则 $Sigma = D R D$。考虑将 $Sigma$ 分块为 $k times k$ 块以及 $D$ 与 $R$ 的相应分块：
#ceq($ Sigma = mat(Sigma_11, Sigma_12, dots.c, Sigma_(1 k); Sigma_21, Sigma_22, dots.c, Sigma_(2 k); dots.v, dots.v, dots.down, dots.v; Sigma_(k 1), Sigma_(k 2), dots.c, Sigma_(k k)), quad D = mat(D_1, O, dots.c, O; O, D_2, dots.c, O; dots.v, dots.v, dots.down, dots.v; O, O, dots.c, D_k), quad R = mat(R_11, R_12, dots.c, R_(1 k); R_21, R_22, dots.c, R_(2 k); dots.v, dots.v, dots.down, dots.v; R_(k 1), R_(k 2), dots.c, R_(k k)), $)
其中例如 $Sigma_(j j)$ 为 $p_j times p_j$，$p_1 + dots.c + p_k = p$，$D$ 与 $R$ 有相应的分块。考虑样本乘积和矩阵 $S = (S_(i j))$、$D^((s))$ 与 $R^((s))$ 的相应分块，其中 $R^((s))$ 是样本相关矩阵，$D^((s)) = "diag"(sqrt(s_11), dots, sqrt(s_(p p)))$，$S_(j j)$、$D_j^((s))$、$R_(j j)^((s))$ 为 $p_j times p_j$，$p_1 + dots.c + p_k = p$。则
#eqn("6.8.3", $ (|Sigma|)/(product_(j = 1)^k |Sigma_(j j)|) = |R|/(product_(j = 1)^k |R_(j j)|) $)
且
#eqn("6.8.4", $ u_4 equiv lambda^(2/n) = |S|/(product_(j = 1)^k |S_(j j)|) = |R^((s))|/(product_(j = 1)^k |R_(j j)^((s))|). $)
现在指出另一个有趣的性质。考虑原 $p times 1$ 向量 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$ 的线性函数 $C X_j$，其中 $C$ 为对角矩阵 $"diag"(c_1, dots, c_p)$。此情形下，乘积 $C X_j$ 使 $X_j$ 的第 $r$ 个分量加权或乘以 $c_r$。设 $C$ 为与 $D$ 类似分块的分块对角矩阵，其第 $j$ 个对角块为 $p_j times p_j$ 对角子矩阵 $C_j$。则
#eqn("6.8.5", $ u_c = (|C S C'|)/(product_(j = 1)^k |C_j S_(j j) C_j'|) = |S|/(product_(j = 1)^k |S_(j j)|) = u_4. $)
换言之，$u_4$ 在 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$ 的线性变换下不变。也就是说，若 $Y_j = C X_j + d$，其中 $d$ 为常数列向量，则 $Y_j$ 的 $p times n$ 样本矩阵即 $Y = (Y_1, dots, Y_n) = (C X_1 + d, dots, C X_n + d)$，满足 $Y - overline(Y) = C (X - overline(X)) => S_y = (Y - overline(Y))(Y - overline(Y))' = C (X - overline(X))(X - overline(X))' C' = C S C'$。将 $S_y$ 与 $S$ 一样分块为 $k times k$ 块，$S_y = (S_(i j)^y)$，我们有
#eqn("6.8.6", $ u_y equiv (|S_y|)/(product_(j = 1)^k |S_(j j)^y|) = (|C S C'|)/(product_(j = 1)^k |C_j S_(j j) C_j'|) = |S|/(product_(j = 1)^k |S_(j j)|) = u_4. $)
$u_4$ 的任意矩可按 6.6 节的方法导出。$h$ 阶零矩，即在原假设 $H_o$ 下的 $h$ 阶矩，于是为
#ceq($ EE[u_4^h | H_o] = 1/(2^(m p/2) Gamma_p (m/2) |Sigma_o|^(m/2)) integral_(S > O) |S|^(m/2 + h - (p + 1)/2) e^(-1/2 "tr"(Sigma_o^(-1) S)) (product_(r = 1)^k |S_(r r)|)^(-h) d S, quad "(i)" $)
其中 $m = n - 1$，$n$ 为样本容量，且
#ceq($ Sigma_o = mat(Sigma_11, O, dots.c, O; O, Sigma_22, dots.c, O; dots.v, dots.v, dots.down, O; O, O, dots.c, Sigma_(k k)), quad "tr"(Sigma_o^(-1) S) = "tr"(Sigma_11^(-1) S_11) + dots.c + "tr"(Sigma_(k k)^(-1) S_(k k)), quad "(ii)" $)
其中 $S_(r r)$ 是 $S$ 的第 $r$ 个对角块，对应于 $Sigma$ 的 $Sigma_(r r)$，阶为 $p_r times p_r$，$r = 1, dots, k$，$p_1 + dots.c + p_k = p$。注意到
#ceq($ |S_(r r)|^(-h) = 1/(Gamma_(p_r) (h)) integral_(Y_r > O) |Y_r|^(h - (p_r + 1)/2) e^(-"tr"(Y_r S_(r r))) d Y_r, quad r = 1, dots, k, quad "(iii)" $)
其中 $Y_r > O$ 为 $p_r times p_r$ 实正定矩阵；将每个 $|S_(r r)|^(-h)$ 替换为 (iii) 中给出的积分表示后，(i) 中 $e$ 的指数变为
#ceq($ -1/2 ["tr"(Sigma_o^(-1) S) + 2 "tr"(Y S)], quad Y = mat(Y_1, O, dots.c, O; O, Y_2, dots.c, O; dots.v, dots.v, dots.down, dots.v; O, O, dots.c, Y_k), quad "tr"(Y S) = "tr"(Y_1 S_11) + dots.c + "tr"(Y_k S_(k k)). $)
于是方程 (i) 的右端成为
#ceq($ EE[u_4^h | H_o] &= (Gamma_p (m/2 + h))/(Gamma_p (m/2) |Sigma_o|^(m p h/2)) {product_(r = 1)^k 1/(Gamma_(p_r) (h)) integral_(Y_r > O) |Y_r|^(h - (p_r + 1)/2)} times |Sigma_o^(-1) + 2 Y|^(-(m/2 + h)) d Y_1 and dots.c and d Y_k, \
    &quad "Re"(h) > -m/2 + (p - 1)/2. quad "(iv)" $)
需要指出，$u_4$ 的非零矩可在 (iv) 中以一般 $Sigma$ 代替 $Sigma_o$ 得到。注意若以 $Y$ 替换 $2 Y$，则含 $2$ 的因子 $2^(p h)$ 会消失。进一步，在 $H_o$ 下，
#ceq($ |Sigma_o^(-1) + 2 Y|^(-(m/2 + h)) = {product_(r = 1)^k |Sigma_(r r)|^(m/2 + h)} {product_(r = 1)^k |I + 2 Sigma_(r r) Y_r|^(-(m/2 + h))}. quad "(v)" $)
于是每个 $Y_r$ 积分可按如下方式计算：
#ceq($ 1/(Gamma_(p_r) (h)) integral_(Y_r > O) |Y_r|^(h - (p_r + 1)/2) |I + 2 Sigma_(r r) Y_r|^(-(m/2 + h)) d Y_r $)
#ceq($ = 2^(-p_r h) |Sigma_(r r)|^(-h) 1/(Gamma_(p_r) (h)) integral_(Z_r > O) |Z_r|^(h - (p_r + 1)/2) |I + Z_r|^(-(m/2 + h)) d Z_r, quad Z_r = 2 Sigma_(r r)^(1/2) Y_r Sigma_(r r)^(1/2) $)
#ceq($ = 2^(-p_r h) |Sigma_(r r)|^(-h) (Gamma_(p_r) (m/2))/(Gamma_(p_r) (m/2 + h)). quad "(vi)" $)
综合方程 (i) 至 (vi)，我们有
#eqn("6.8.7", $ EE[u_4^h | H_o] = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) product_(r = 1)^k (Gamma_(p_r) (m/2))/(Gamma_(p_r) (m/2 + h)), quad "Re"(m/2 + h) > (p - 1)/2, $)
#eqn("6.8.8", $ = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) (c_(4, p)^*) product_(r = 1)^k (Gamma_(p_r) (m/2))/(Gamma_(p_r) (m/2 + h)) = c_(4, p) (c_(4, p)^*) product_(r = 1)^k (Gamma_(p_r) (m/2))/(Gamma_(p_r) (m/2 + h)), $)
#eqn("6.8.9", $ c_(4, p) = (product_(r = 1)^k Gamma_(p_r) (m/2))/(Gamma_p (m/2)) = (2^(sum_(r = 1)^k p_r (p_r - 1)/4) pi^(sum_(r = 1)^k p_r (p_r - 1)/4) product_(r = 1)^k product_(i = 1)^(p_r) Gamma(m/2 - (i - 1)/2))/(2^(p(p - 1)/4) pi^(p(p - 1)/4) product_(j = 1)^p Gamma(m/2 - (j - 1)/2)), $)
#ceq($ c_(4, p)^* = (pi^(p(p - 1)/4))/(product_(r = 1)^k pi^(p_r (p_r - 1)/4)), $)
使得当 $h = 0$ 时 $EE[u_4^h | H_o] = 1$。注意到在 (6.8.8) 与 (6.8.9) 中可消去一组 gamma 乘积。当被消去的是前 $p_1$ 个 gamma 函数的乘积时，$u_4$ 的 $h$ 阶矩由
#eqn("6.8.10", $ EE[u_4^h | H_o] = c_(4, p - p_1) (product_(j = p_1 + 1)^p Gamma(m/2 - (j - 1)/2 + h))/(product_(r = 2)^k product_(i = 1)^(p_r) Gamma(m/2 - (i - 1)/2 + h)), $)
给出，其中 $c_(4, p - p_1)$ 使得当 $h = 0$ 时 $EE[u_4^h | H_o] = 1$。由于 (6.8.10) 中所给表达式的结构是 $p - p_1$ 个独立分布的实标量 1 型 beta 随机变量乘积的 $h$ 阶矩的形式，可以推断 $u_4 | H_o$ 的分布也是 $p - p_1$ 个独立分布的实标量 1 型 beta 随机变量乘积的分布，其参数可由 (6.8.10) 中出现的 gamma 函数的自变量确定。

(6.8.10) 中的某些 gamma 函数在 $p_1, dots, p_k$ 取某些值时会发生相消，从而简化矩的表示，并使得在这些情形下可用初等函数表示 $u_4$ 的密度。一般情形下的精确零密度由第一作者导出。关于精确密度的有趣表示，读者可参考 Mathai 与 Rathie (1971) 以及 Mathai 与 Saxena (1973)，零分布的一些精确百分位点包含在 Mathai 与 Katiyar (1979a) 中。结果表明，以下特殊情形可用初等函数给出显式形式，另见 Anderson (2003)：$p_1 = p_2 = p_3 = 1$；$p_1 = p_2 = p_3 = 2$；$p_1 = p_2 = 1$，$p_3 = p - 2$；$p_1 = 1$，$p_2 = p_3 = 2$；$p_1 = 1$，$p_2 = 2$，$p_3 = 3$；$p_1 = 2$，$p_2 = 2$，$p_3 = 4$；$p_1 = p_2 = 2$，$p_3 = 3$；$p_1 = 2$，$p_2 = 3$，$p$ 为偶数。

#heading(level: 3, outlined: true, bookmarked: true)[6.8.1　特殊情形：$k = 2$（第一部分）]

考虑 $S$ 的某个 $2 times 2$ 分块，它对应特殊情形 $k = 2$。当 $p_1 = 1$ 且 $p_2 = p - 1$，从而 $p_1 + p_2 = p$ 时，检验统计量为
#eqn("6.8.11", $ u_4 = |S|/(|S_11| |S_22|) = |S_11 - S_12 S_22^(-1) S_21|/|S_11| = (s_11 - S_12 S_22^(-1) S_21)/s_11 = 1 - r_(1.(2 dots.c p))^2, $)
其中 $r_(1.(2 dots.c p))$ 是 $x_1$ 与 $(x_2, dots, x_p)$ 之间的复相关系数。如定理 5.6.3 所述，$1 - r_(1.(2 dots.c p))^2$ 分布为参数是 $((n - 1)/2 - (p - 1)/2, (p - 1)/2)$ 的实标量 1 型 beta 变量。(6.8.11) 中的简化利用了 1.3 节讨论的分块矩阵行列式性质。由于此情形下 $s_11$ 为 $1 times 1$，分子行列式是实标量。因此，这给出 $w = u_4/(1 - u_4)$ 的 2 型 beta 分布，从而 $((p - 1))/(n - p) w$ 具有 $F$ 分布，于是检验可基于自由度为 $(n - 1) - (p - 1) = n - p$ 与 $p - 1$ 的 $F$ 统计量。

#heading(level: 3, outlined: true, bookmarked: true)[6.8.2　一般情形：$k = 2$（第二部分）]

若在 $S$ 的 $2 times 2$ 分块中，$S_11$ 为 $p_1 times p_1$ 阶，$S_22$ 为 $p_2 times p_2$ 阶，$p_2 = p - p_1$。则 $u_4$ 可表达为
#eqn("6.8.12", $ u_4 = |S|/(|S_11| |S_22|) = |S_11 - S_12 S_22^(-1) S_21|/|S_11| = |I - S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2)| = |I - U|, $)
#ceq($ U = S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2), $)
其中 $U$ 称为复相关矩阵。下面将证明，当 $S_11$ 为一般阶而非标量时，$U$ 具有实矩阵变量 1 型 beta 分布。

#thm("6.8.1")[考虑 $k = 2$ 时的 $u_4$。设 $S_11$ 为 $p_1 times p_1$，$S_22$ 为 $p_2 times p_2$，使得 $p_1 + p_2 = p$。不失一般性，假设 $p_1 <= p_2$。则在 $H_o : Sigma_12 = O$ 下，复相关矩阵 $U$ 具有参数为 $(p_2/2, m/2 - p_2/2)$ 的实矩阵变量 1 型 beta 分布，其中 $m = n - 1$，$n$ 为样本容量；从而 $(I - U) ~ "1 型 beta"(m/2 - p_2/2, p_2/2)$，当 $k = 2$ 时 $I - U$ 的行列式在原假设下为 $u_4$。]

#proof[
由于在 $H_o$ 下 $Sigma$ 可很容易地从 $u_4$ 这样的结构中消去，我们将取具有 $m = n - 1$ 个自由度（$n$ 表示样本容量）、参数矩阵为单位矩阵 $I$ 的 Wishart 矩阵 $S$。首先假设 $Sigma$ 为分块对角矩阵，并作变换 $S_1 = Sigma^(-1/2) S Sigma^(-1/2)$。结果 $u_4$ 将不含 $Sigma_11$ 与 $Sigma_22$，因此可取 $S ~ W_p (m, I)$。现考虑子矩阵 $S_11, S_22, S_12$，使得 $d S = d S_11 and d S_22 and d S_12$。设 $f(S)$ 表示 $W_p (m, I)$ 密度。则
#ceq($ f(S) d S = (|S|^(m/2 - (p + 1)/2) e^(-1/2 "tr"(S)))/(2^(m p/2) Gamma_p (m/2)) d S, quad S = mat(S_11, S_12; S_21, S_22), quad S_21 = S_12'. $)
然而，利用 1.3 节所述的结果，我们有
#ceq($ |S| = |S_22| |S_11 - S_12 S_22^(-1) S_21| = |S_22| |S_11| |I - S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2)|. $)
于是 $S_11, S_22, S_12$ 的联合密度（记为 $f_1 (S_11, S_22, S_12)$）为
#ceq($ f_1 (S_11, S_22, S_12) = |S_11|^(m/2 - (p + 1)/2) |S_22|^(m/2 - (p + 1)/2) |I - U|^(m/2 - (p + 1)/2) (e^(-1/2 "tr"(S_11) - 1/2 "tr"(S_22)))/(2^(m p/2) Gamma_p (m/2)), quad U = S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2). $)
令 $Y = S_11^(-1/2) S_12 S_22^(-1/2)$，由第 1 章先前建立的矩阵变换雅可比结果，有 $d Y = |S_11|^(-p_2/2) |S_22|^(-p_1/2) d S_12$。因此 $S_11, S_22, Y$ 的联合密度（记为 $f_2 (S_11, S_22, Y)$）由
#ceq($ f_2 (S_11, S_22, Y) = |S_11|^(m/2 + p_2/2 - (p + 1)/2) |S_22|^(m/2 + p_1/2 - (p + 1)/2) |I - Y Y'|^(m/2 - (p + 1)/2) (e^(-1/2 "tr"(S_11) - 1/2 "tr"(S_22)))/(2^(m p/2) Gamma_p (m/2)) $)
给出。注意 $S_11, S_22, Y$ 独立分布，因为 $f_2 (dot)$ 可分解为 $S_11, S_22, Y$ 的函数之积。现在令 $U = Y Y'$，由定理 4.2.3，
#ceq($ d Y = (pi^(p_1 p_2/2))/(Gamma_(p_1) (p_2/2) |U|^((p_1 + 1)/2 - p_2/2)) d U, $)
于是 $U$ 的密度（记为 $f_3 (U)$）可表达为
#eqn("6.8.13", $ f_3 (U) = c |U|^(p_2/2 - (p_1 + 1)/2) |I - U|^(m/2 - p_2/2 - (p_1 + 1)/2), quad O < U < I, $)
它是参数为 $(p_2/2, m/2 - p_2/2)$ 的实矩阵变量 1 型 beta 密度，其中 $c$ 为规范常数。因此，$I - U$ 具有参数为 $(m/2 - p_2/2, p_2/2)$ 的实矩阵变量 1 型 beta 分布。最后注意到 $u_4$ 是 $I - U$ 的行列式。
]

#cor("6.8.1")[考虑 (6.8.12) 中给出的 $u_4$ 以及行列式 $|I - U|$，其中 $U$ 与 $I - U$ 如定理 6.8.1 所定义。则对 $k = 2$ 与任意 $h$，$EE[u_4^h | H_o] = EE[|I - U|^h]$。]

#proof[
在 (6.8.8) 中令 $k = 2$，得到 $u_4 | H_o$ 的 $h$ 阶矩为
#ceq($ EE[u_4^h | H_o] = c_(4, p) (product_(j = 1)^p Gamma(m/2 - (j - 1)/2 + h))/({product_(j = 1)^(p_2) Gamma(m/2 - (j - 1)/2 + h)} {product_(j = 1)^(p_1) Gamma(m/2 - (j - 1)/2 + h)}). quad "(i)" $)
消去 $p_2$ 个 gamma 函数后，(i) 分子中剩余的 gamma 乘积为
#ceq($ Gamma(alpha - p_2/2) Gamma(alpha - (p_2 + 1)/2) dots.c Gamma(alpha - (p - 1)/2) = Gamma_(p_1) (alpha - p_2/2), quad alpha = m/2 + h, $)
不计 $pi^(p_1 (p_1 - 1)/4)$。分母中剩余 gamma 乘积由来自 $Gamma_(p_1) (m/2 + h)$ 的 gamma 函数组成，不计 $pi^(p_1 (p_1 - 1)/4)$。规范常数会自动处理含 $pi$ 的因子。现在，所得含 $h$ 的部分为 $(Gamma_(p_1) (m/2 - p_2/2 + h))/(Gamma_(p_1) (m/2 + h))$，它是参数为 $(m/2 - p_2/2, p_2/2)$ 的 $p_1 times p_1$ 实矩阵变量 1 型 beta 分布的 $h$ 阶矩中的 gamma 比。
由于这恰好是 $I - U$ 按定理 6.8.1 所指定分布时的 $EE[|I - U|^h]$，推论得证。
]

由推论 6.5.1 以及检验分块对角性（等价地，检验 $p$ 元 Gaussian 总体中子向量的独立性）的 $lambda$ 准则，可建立渐近结果。所得卡方变量的自由度为 $2 sum_j delta_j$，其中 $delta_j$ 如推论 6.5.1 中对实标量 1 型 beta 分布第二个参数所定义。参考 (6.8.10)，我们有
#ceq($ delta_j = sum_(j = p_1 + 1)^p ((j - 1)/2 - (i - 1)/2) - sum_(r = 2)^k sum_(i = 1)^(p_r) (i - 1)/2 = sum_(j = p_1 + 1)^p (j - 1)/2 - sum_(r = 2)^k (p_r (p_r - 1))/4 $)
#ceq($ = (p(p - 1))/4 - sum_(r = 1)^k (p_r (p_r - 1))/4 = sum_(r = 1)^k (p_r (p - p_r))/4. $)
相应地，实情形中所得卡方的自由度为 $2[sum_(r = 1)^k p_r (p - p_r)/4] = sum_(r = 1)^k p_r (p - p_r)/2$。还可以观察到，原假设 $H_o$ 施加的约束个数可这样得到：先令 $Sigma = Sigma'$ 的全部非对角元等于零，再减去 $k$ 个对角块的非对角元个数，得到 $p(p - 1)/2 - sum_(r = 1)^k p_r (p_r - 1)/2 = sum_(r = 1)^k p_r (p - p_r)/2$。在复情形中，自由度将是实情形所得的两倍，卡方变量仍为实标量卡方随机变量。现表述为如下定理。

#thm("6.8.2")[考虑实情形中 (6.8.1) 给出的 $lambda$ 准则，并设复情形中相应的 $lambda$ 为 $tilde(lambda)$。则当 $n -> infinity$ 时 $-2 ln lambda -> chi_delta^2$，其中 $n$ 为样本容量，$delta = sum_(r = 1)^k p_r (p - p_r)/2$，它也是 $H_o$ 施加的约束个数。类似地，在复情形中，当 $n -> infinity$ 时 $-2 ln tilde(lambda) -> chi_(tilde(delta))^2$，其中卡方变量仍为实标量卡方随机变量，$tilde(delta) = sum_(r = 1)^k p_r (p - p_r)$，$n$ 表示样本容量。]

#heading(level: 2, outlined: true, bookmarked: true)[6.9　均值与协方差矩阵均已知的假设]

考虑实 $p$ 元 Gaussian 总体 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，以及来自该总体的简单随机样本 $X_1, dots, X_n$，其中 $X_i$ iid 如 $X_j$。将样本均值与样本乘积和矩阵分别记为 $overline(X)$ 与 $S$。考虑假设 $H_o : mu = mu_o$，$Sigma = Sigma_o$，其中 $mu_o$ 与 $Sigma_o$ 给定。考察检验 $H_o$ 的似然比检验并求出所得的 $lambda$ 准则。设参数空间为 $Omega = {(mu, Sigma) | Sigma > O, -infinity < mu_j < infinity, j = 1, dots, p, mu = (mu_1, dots, mu_p)}$。设 $X_1, dots, X_n$ 的联合密度记为 $L$。则如前所得到，$L$ 的最大值为
#eqn("6.9.1", $ max_Omega L = (e^(-n p/2) n^(n p/2))/((2 pi)^(n p/2) |S|^(n/2)), $)
而 $H_o$ 下的最大值为
#eqn("6.9.2", $ max_(H_o) L = (e^(-1/2 "tr"(sum_(j = 1)^n (X_j - mu_o) Sigma_o^(-1) (X_j - mu_o))))/((2 pi)^(n p/2) |Sigma_o|^(n/2)). $)
因此
#eqn("6.9.3", $ lambda = frac(max_(H_o) L, max_Omega L) = (e^(n p/2))/(n^(n p/2)) (|S|^(n/2))/|Sigma_o|^(n/2) e^(-1/2 "tr"(sum_(j = 1)^n (X_j - mu_o) Sigma_o^(-1) (X_j - mu_o))). $)
我们对 $lambda$ 的小值拒绝 $H_o$。由于大值时指数部分支配多项式部分，我们对指数（不计 $-1$）的大值拒绝，即对 $sum_(j = 1)^n (X_j - mu_o)' Sigma_o^(-1) (X_j - mu_o)$ 的大值拒绝；由于对每个 $j$ 有 $(X_j - mu_o)' Sigma_o^(-1) (X_j - mu_o) ~ chi_p^2$（iid），该和服从 $chi_(n p)^2$。因此准则为
#eqn("6.9.4", $ "拒绝" H_o "，若" sum_(j = 1)^n (X_j - mu_o)' Sigma_o^(-1) (X_j - mu_o) "的观测值" >= chi_(n p, alpha)^2, quad P r{chi_(n p)^2 >= chi_(n p, alpha)^2} = alpha. $)
下面确定 $lambda$ 对任意 $h$ 的 $h$ 阶矩。注意
#eqn("6.9.5", $ lambda^h = (e^(n p h/2))/(n^(n p h/2)) (|S|^(n h/2))/|Sigma_o|^(n h/2) e^(-h/2 "tr"(Sigma_o^(-1) S) - h n/2 (overline(X) - mu_o)' Sigma_o^(-1) (overline(X) - mu_o)). $)
由于 $lambda$ 包含 $S$ 与 $overline(X)$，且这些量独立分布，我们可以将含 $S$ 的部分对自由度 $m = n - 1$ 的 Wishart 密度积分，并将含 $overline(X)$ 的部分对 $overline(X)$ 的密度积分。于是，对 $m = n - 1$，
#ceq($ EE[(|S|^(n h/2)/|Sigma_o|^(n h/2)) e^(-h/2 "tr"(Sigma_o^(-1) S)) | H_o] = (integral_(S > O) |S|^(m/2 + n h/2 - (p + 1)/2) e^(-(1 + h)/2 "tr"(Sigma_o^(-1) S)) d S)/(2^(m p/2) Gamma_p (m/2) |Sigma_o|^(n h/2) (1 + h)^(-(m p)/2)) $)
#ceq($ = 2^(n h/2) (Gamma_p (n/2 (1 + h) - 1/2))/(Gamma_p ((n - 1)/2)) (1 + h)^(-[n/2 (1 + h) - 1/2] p). quad "(i)" $)
在 $H_o$ 下，关于 $overline(X)$ 的积分为
#ceq($ 1/((2 pi)^(p/2) |Sigma_o|^(1/2)) integral e^(-(1 + h)/2 n (overline(X) - mu_o)' Sigma_o^(-1) (overline(X) - mu_o)) d overline(X) = (1 + h)^(-p/2). quad "(ii)" $)
由 (i) 与 (ii)，我们有
#eqn("6.9.6", $ EE[lambda^h | H_o] = (e^(n p h/2) 2^(n p h/2) Gamma_p (n/2 (1 + h) - 1/2))/(n^(n p h/2) Gamma_p ((n - 1)/2)) (1 + h)^(-[n/2 (1 + h)] p). $)
该表达式的反演因分支点而相当复杂。我们来考察 $n -> infinity$ 的渐近情形。利用 (6.5.14) 中所给 gamma 函数的 Stirling 渐近近似公式形式，即对 $|z| -> infinity$ 且 $eta$ 有界时 $Gamma(z + eta) approx sqrt(2 pi) z^(z + eta - 1/2) e^(-z)$，展开 gamma 函数，我们有
#ceq($ (Gamma_p (n/2 (1 + h) - 1/2))/(Gamma_p ((n - 1)/2)) = product_(j = 1)^p (Gamma(n/2 (1 + h) - 1/2 - (j - 1)/2))/(Gamma((n - 1)/2 - (j - 1)/2)) $)
#ceq($ = product_(j = 1)^p (sqrt(2 pi) [n/2 (1 + h)]^(n/2 (1 + h) - 1/2 - (j - 1)/2 - 1/2) e^(-n/2 (1 + h)))/(sqrt(2 pi) [n/2]^((n - 1)/2 - (j - 1)/2 - 1/2) e^(-n/2)) $)
#ceq($ = (n/2)^(n p h/2) e^(-n p h/2) (1 + h)^(n p/2 (1 + h) - p/2 - p(p + 1)/4). quad "(iii)" $)
因此，当 $n -> infinity$ 时，由 (6.9.6) 与 (iii) 得
#eqn("6.9.7", $ EE[lambda^h | H_o] -> (1 + h)^(-1/2 (p + p(p + 1)/2)), $)
这意味着渐近地，实 Gaussian 情形中 $-2 ln lambda$ 服从自由度为 $p + p(p + 1)/2$ 的实标量卡方分布。因此得如下结果。

#thm("6.9.1")[给定 $N_p (mu, Sigma)$，$Sigma > O$ 总体，考虑假设 $H_o : mu = mu_o$，$Sigma = Sigma_o$，其中 $mu_o$ 与 $Sigma_o$ 给定。设 $lambda$ 表示检验该假设的 $lambda$ 准则。则在实情形中，当 $n -> infinity$ 时 $-2 ln lambda -> chi_delta^2$，其中 $delta = p + p(p + 1)/2$；在相应的复情形中，当 $n -> infinity$ 时 $-2 ln lambda -> chi_(delta_1)^2$，其中 $delta_1 = 2 p + p(p + 1)$，卡方变量仍为实标量卡方随机变量。]

#note("6.9.1")[在实情形中注意到，假设 $H_o : mu = mu_o$，$Sigma = Sigma_o$ 对 $mu$ 参数施加 $p$ 个约束，对 $Sigma$ 参数施加 $p(p + 1)/2$ 个约束，总共 $p + p(p + 1)/2$ 个约束，这恰好对应实情形渐近卡方分布的自由度。在复情形中，约束个数是实情形的两倍。]

#exmp("6.9.1")[考虑实三元 Gaussian 分布 $N_3 (mu, Sigma)$，$Sigma > O$，以及假设 $H_o : mu = mu_o$，$Sigma = Sigma_o$，其中 $mu_o$、$Sigma_o$ 与容量为 5 的观测样本如下：
#ceq($ mu_o = mat(1; -1; 1), quad Sigma_o = mat(3, 0, 0; 0, 4, -2; 0, -2, 3) => |Sigma_o| = 24, quad "Cof"(Sigma_o) = mat(8, 0, 0; 0, 9, 6; 0, 6, 12), $)
#ceq($ Sigma_o^(-1) = ("Cof"(Sigma_o))/|Sigma_o| = 1/24 mat(8, 0, 0; 0, 9, 6; 0, 6, 12); $)
#ceq($ X_1 = mat(1; 1; 1), quad X_2 = mat(1; 0; -1), quad X_3 = mat(-1; 1; 2), quad X_4 = mat(-2; 1; 2), quad X_5 = mat(2; -1; 0). $)
现在
#ceq($ (X_1 - mu_o)' Sigma_o^(-1) (X_1 - mu_o) = 36/24, quad (X_2 - mu_o)' Sigma_o^(-1) (X_2 - mu_o) = 33/24, $)
#ceq($ (X_3 - mu_o)' Sigma_o^(-1) (X_3 - mu_o) = 104/24, quad (X_4 - mu_o)' Sigma_o^(-1) (X_4 - mu_o) = 144/24, $)
#ceq($ (X_5 - mu_o)' Sigma_o^(-1) (X_5 - mu_o) = 20/24, $)
并且
#ceq($ sum_(j = 1)^5 (X_j - mu_o)' Sigma_o^(-1) (X_j - mu_o) = 1/24 [36 + 33 + 104 + 144 + 20] = 337/24 = 14.04. $)
注意本例中 $n = 5$，$p = 3$，$n p = 15$。设检验的显著性水平 $alpha = 0.05$，由于 $14.04 < chi_(15, 0.05)^2 = 25$，不拒绝 $H_o$。]
