#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.2a　$Sigma$ 已知时检验 $H_o : mu = mu_o$（给定）：复 Gaussian 情形]

复域中 $lambda$ 准则的推导与实情形平行。在参数空间中，
#eqn("6.2a.1", $ sup_Omega tilde(L) = e^(-"tr"(Sigma^(-1) tilde(S)))/(pi^(n p) |det(Sigma)|^n), $)
而在 $H_o : mu = mu_o$（给定向量）下，
#eqn("6.2a.2", $ sup_omega tilde(L) = e^(-"tr"(Sigma^(-1) tilde(S)) - n (overline(tilde(X)) - mu_o)^* Sigma^(-1) (overline(tilde(X)) - mu_o))/(pi^(n p) |det(Sigma)|^n). $)
因此，
#eqn("6.2a.3", $ tilde(lambda) = frac(sup_omega tilde(L), sup_Omega tilde(L)) = e^(-n (overline(tilde(X)) - mu_o)^* Sigma^(-1) (overline(tilde(X)) - mu_o)). $)
这里同样，$tilde(lambda)$ 的小值对应于 $tilde(y) equiv n (overline(tilde(X)) - mu_o)^* Sigma^(-1) (overline(tilde(X)) - mu_o)$ 的大值；如前所述，$tilde(y)$ 服从参数为 $(alpha = p, beta = 1)$ 的实 gamma 分布，或复域中自由度为 $p$ 的卡方分布，因此 $2 tilde(y)$ 服从自由度为 $2 p$ 的实卡方分布。于是可用实卡方表检验原假设 $H_o$，准则为
#eqn("6.2a.4", $ "拒绝" H_o "，若" 2 n (overline(tilde(X)) - mu_o)^* Sigma^(-1) (overline(tilde(X)) - mu_o) >= chi_(2 p, alpha)^2, quad P r{chi_(2 p)^2 >= chi_(2 p, alpha)^2} = alpha. $)
在配对值与独立总体情形中，检验准则及决策均与实情形所得平行。因此不再进一步讨论这些检验准则及相应决策。

#exmp("6.2a.1")[设 $p = 2$，$2 times 1$ 复向量 $tilde(X) ~ tilde(N)_2 (tilde(mu), tilde(Sigma))$，$tilde(Sigma) = tilde(Sigma)^* > O$，并假设 $tilde(Sigma)$ 已知。考虑原假设 $H_o : tilde(mu) = tilde(mu)_o$，其中 $tilde(mu)_o$ 给定。设已知的 $tilde(Sigma)$ 与指定的 $tilde(mu)_o$ 如下，其中 $i = sqrt(-1)$：
#ceq($ tilde(mu)_o = vec(1 + i, 1 - 2i), quad tilde(Sigma) = mat(2, 1 + i; 1 - i, 3) => tilde(Sigma)^(-1) = 1/4 mat(3, -(1 + i); -(1 - i), 2), quad tilde(Sigma) = tilde(Sigma)^* > O. $)
对 $p = 2$，一般的 $tilde(mu)$ 与一般的 $tilde(X)$ 表示为
#ceq($ tilde(mu) = vec(mu_1 + i nu_1, mu_2 + i nu_2), quad tilde(X) = vec(x_1 + i y_1, x_2 + i y_2), $)
于是对给定的 $tilde(Sigma)$，
#ceq($ det(tilde(Sigma)) = (2)(3) - (1 + i)(1 - i) = 6 - (1^2 + 1^2) = 4 = det(tilde(Sigma)^*) = |det(tilde(Sigma))|. $)
对 $p = 2$，一般密度的指数（不计 $minus 1$）形如 $(tilde(X) - tilde(mu))^* tilde(Sigma)^(-1) (tilde(X) - tilde(mu))$。进一步，
#ceq($ [(tilde(X) - tilde(mu))^* tilde(Sigma)^(-1) (tilde(X) - tilde(mu))]^* = (tilde(X) - tilde(mu))^* tilde(Sigma)^(-1) (tilde(X) - tilde(mu)) $)
因为 $tilde(Sigma)$ 与 $tilde(Sigma)^(-1)$ 都是 Hermitian 的。因此该指数（为 $1 times 1$）是实的且负定的。对 $p = 2$ 与给定协方差矩阵 $tilde(Sigma)$，其显式形式（不计 $minus 1$）为
#ceq($ &Q \
    &= 1/4 {3[(x_1 - mu_1)^2 + (y_1 - nu_1)^2] + 2[(x_2 - mu_2)^2 + (y_2 - nu_2)^2] \
    &quad + 2[(x_1 - mu_1)(x_2 - mu_2) + (y_1 - nu_1)(y_2 - nu_2)]}, $)
而对 $p = 2$ 与该 $tilde(Sigma)$，一般密度具有如下形式：
#ceq($ f(tilde(X)) = 1/(4 pi^2) e^(-Q), $)
其中 $Q$ 如上。设以下为来自 $tilde(N)_2 (tilde(mu)_o, tilde(Sigma))$ 总体、容量 $n = 4$ 的观测样本，其对应协方差矩阵 $tilde(Sigma)$ 如前所指定：
#ceq($ tilde(X)_1 = vec(1, 1 + i), quad tilde(X)_2 = vec(2 - 3i, i), quad tilde(X)_3 = vec(2 + i, 3), quad tilde(X)_4 = vec(i, 2 - i). $)
则
#ceq($ overline(tilde(X)) = 1/4 (vec(1, 1 + i) + vec(2 - 3i, i) + vec(2 + i, 3) + vec(i, 2 - i)) = 1/4 vec(5 - i, 6 + i), $)
#ceq($ overline(tilde(X)) - tilde(mu)_o = 1/4 vec(5 - i, 6 + i) - vec(1 + i, 1 - 2i) = 1/4 vec(1 - 5i, 2 + 9i), $)
#ceq($ 2 n (overline(tilde(X)) - tilde(mu)_o)^* tilde(Sigma)^(-1) (overline(tilde(X)) - tilde(mu)_o) = (2)(4) 1/4^2 mat(1 + 5i, 2 - 9i) 1/4 mat(3, -(1 + i); -(1 - i), 2) vec(1 - 5i, 2 + 9i) $)
#ceq($ &= 1/8 {3(1 + 5i)(1 - 5i) + 2(2 - 9i)(2 + 9i) - (1 + i)(1 + 5i)(2 + 9i) - (1 - i)(2 - 9i)(1 - 5i)} \
    &= 1/8 {3 times 26 + 2 times 85 + 2 times 62} \
    &= 46.5. $)
在显著性水平 $alpha = 0.05$ 下检验所述原假设。由于 $chi_(2 p, alpha)^2 = chi_(4, 0.05)^2 = 9.49$ 且 $46.5 > 9.49$，我们拒绝 $H_o$。此情形下的 $p$ 值为 $P r{chi_(2 p)^2 >= 46.5} = P r{chi_4^2 >= 46.5} approx 0$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.3　$Sigma$ 已知时涉及均值向量子向量的检验]

设 $p times 1$ 向量 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，且 $X_j$ 相互独立分布。设 $X_j$，$j = 1, dots, n$ 的联合密度记为 $L$。则如前所建立，
#ceq($ L = product_(j=1)^n e^(-1/2 (X_j - mu)' Sigma^(-1) (X_j - mu))/((2 pi)^(p/2) |Sigma|^(1/2)) = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1) (overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)), quad "(i)" $)
其中 $overline(X) = 1/n (X_1 + dots.c + X_n)$，并令 $p times n$ 矩阵 $X = (X_1, dots, X_n)$，$overline(X) = (overline(X), dots, overline(X))$，$S = (X - overline(X))(X - overline(X))'$。将 $overline(X)$、$Sigma^(-1)$ 与 $mu$ 分块如下：
#ceq($ overline(X) = vec(overline(X)^((1)), overline(X)^((2))), quad Sigma^(-1) = mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22)), quad mu = vec(mu^((1)), mu^((2))), $)
其中 $overline(X)^((1))$ 与 $mu^((1))$ 为 $r times 1$，$r < p$，而 $Sigma^(11)$ 为 $r times r$。考虑假设 $mu^((1)) = mu_o^((1))$（给定），$Sigma$ 已知。于是该假设只涉及均值向量的一个子向量，总体协方差矩阵假设已知。在整个参数空间中 $mu$ 由 $overline(X)$ 估计，其中 $overline(X)$ 是 $mu$ 的极大似然估计（MLE）。整个参数空间中似然函数的最大值于是为
#ceq($ max_Omega L = e^(-1/2 "tr"(Sigma^(-1) S))/((2 pi)^(n p/2) |Sigma|^(n/2)). quad "(ii)" $)
现在确定 $mu^((2))$ 的 MLE，它是原假设下唯一未知的量。为此考虑如下展开：
#ceq($ (overline(X) - mu)' Sigma^(-1) (overline(X) - mu) = [(overline(X)^((1)) - mu_o^((1)))', (overline(X)^((2)) - mu^((2)))'] mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22)) vec(overline(X)^((1)) - mu^((1)), overline(X)^((2)) - mu^((2))) $)
#ceq($ = (overline(X)^((1)) - mu_o^((1)))' Sigma^(11) (overline(X)^((1)) - mu_o^((1))) + (overline(X)^((2)) - mu^((2)))' Sigma^(22) (overline(X)^((2)) - mu^((2))) \
    quad + 2 (overline(X)^((2)) - mu^((2)))' Sigma^(21) (overline(X)^((1)) - mu_o^((1))). quad "(iii)" $)
注意到 (iii) 中仅有两项涉及 $mu^((2))$，我们有
#ceq($ partial/(partial mu^((2))) ln L = O => O - 2 Sigma^(22) (overline(X)^((2)) - mu^((2))) - 2 Sigma^(21) (overline(X)^((1)) - mu_o^((1))) = O $)
#ceq($ => hat(mu)^((2)) = overline(X)^((2)) + (Sigma^(22))^(-1) Sigma^(21) (overline(X)^((1)) - mu_o^((1))). $)
然后将此 MLE $hat(mu)^((2))$ 代入 (iii) 的各项，得到：
#ceq($ (overline(X)^((2)) - hat(mu)^((2)))' Sigma^(22) (overline(X)^((2)) - hat(mu)^((2))) = (overline(X)^((1)) - mu_o^((1)))' Sigma^(12) (Sigma^(22))^(-1) Sigma^(21) (overline(X)^((1)) - mu_o^((1))), $)
#ceq($ 2 (overline(X)^((2)) - hat(mu)^((2)))' Sigma^(21) (overline(X)^((1)) - mu_o^((1))) = -2 (overline(X)^((1)) - mu_o^((1)))' Sigma^(12) (Sigma^(22))^(-1) Sigma^(21) (overline(X)^((1)) - mu_o^((1))) => $)
#ceq($ (overline(X) - mu)' Sigma^(-1) (overline(X) - mu) &= (overline(X)^((1)) - mu_o^((1)))' [Sigma^(11) - Sigma^(12) (Sigma^(22))^(-1) Sigma^(21)] (overline(X)^((1)) - mu_o^((1))) \
    &= (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1))), $)
因为如 1.3 节所建立，$Sigma_11 = Sigma^(11) - Sigma^(12) (Sigma^(22))^(-1) Sigma^(21)$。因此原假设下 $L$ 的最大值由
#ceq($ max_(H_o) L = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1))))/((2 pi)^(n p/2) |Sigma|^(n/2)) $)
给出，于是 $lambda$ 准则为
#eqn("6.2.9", $ lambda = frac(max_(H_o) L, max_Omega L) = e^(-n/2 (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1)))). $)
因此，我们对 $lambda$ 的小值或 $n (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1))) ~ chi_r^2$ 的大值拒绝 $H_o$，因为 $overline(X)^((1))$ 的期望值与协方差矩阵分别为 $mu_o^((1))$ 与 $Sigma_11 / n$。相应地，准则可表述如下：
#eqn("6.2.10", $ "拒绝" H_o : mu^((1)) = mu_o^((1)) "（给定），若" u equiv n (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1))) >= chi_(r, alpha)^2, $)
其中 $P r{chi_r^2 >= chi_(r, alpha)^2} = alpha$。在复 Gaussian 情形中，相应的 $2 tilde(u)$ 将分布为自由度为 $2 r$ 的实卡方随机变量；因此准则为：当 $2 tilde(u)$ 的观测值 $>= chi_(2 r, alpha)^2$ 时拒绝相应的原假设。

#exmp("6.2.4")[设 $4 times 1$ 向量 $X$ 服从实正态分布 $N_4 (mu, Sigma)$，$Sigma > O$。考虑 $mu$ 的一部分被指定的假设。例如，设原假设 $H_o$ 与 $Sigma$ 如下：
#ceq($ H_o : mu = mu_o = mat(1; -1; mu_3; mu_4), quad Sigma = mat(2, 1, 0, 0; 1, 2, 0, 1; 0, 0, 3, 1; 0, 1, 1, 2) = Sigma' > O, quad X = mat(x_1; x_2; x_3; x_4) equiv vec(X^((1)), X^((2))). $)
由于我们指定了 $mu$ 中的前两个参数，该假设可通过计算 $X^((1)) = vec(x_1, x_2)$ 的分布来检验。注意 $X^((1)) ~ N_2 (mu^((1)), Sigma_11)$，$Sigma_11 > O$，其中
#ceq($ mu^((1)) = vec(mu_1, mu_2), quad mu_o^((1)) = vec(1, -1), quad H_o : mu^((1)) = mu_o^((1)), quad Sigma_11 = mat(2, 1; 1, 2) => Sigma_11^(-1) = 1/3 mat(2, -1; -1, 2). $)
设来自原 $N_4 (mu, Sigma)$ 总体的观测向量为
#ceq($ X_1 = mat(1; 0; 2; 4), quad X_2 = mat(-1; 1; 1; 2), quad X_3 = mat(0; 2; 3; 4), quad X_4 = mat(2; 1; -1; 3), quad X_5 = mat(2; -1; 0; 4). $)
则对应于子向量 $X^((1))$ 的观测，记为 $X_j^((1))$，为
#ceq($ X_1^((1)) = vec(1, 0), quad X_2^((1)) = vec(-1, 1), quad X_3^((1)) = vec(0, 2), quad X_4^((1)) = vec(2, 1), quad X_5^((1)) = vec(2, -1). $)
此情形下样本容量 $n = 5$，样本均值（记为 $overline(X)^((1))$）为
#ceq($ overline(X)^((1)) = 1/5 (vec(1, 0) + vec(-1, 1) + vec(0, 2) + vec(2, 1) + vec(2, -1)) = 1/5 vec(4, 3) => overline(X)^((1)) - mu_o^((1)) = 1/5 vec(4, 3) - vec(1, -1) = 1/5 vec(-1, 8). $)
因此
#ceq($ n (overline(X)^((1)) - mu_o^((1)))' Sigma_11^(-1) (overline(X)^((1)) - mu_o^((1))) = 5/5^2 mat(-1, 8) 1/3 mat(2, -1; -1, 2) vec(-1, 8) = 1/15 (146) = 9.73. $)
若 $9.73 > chi_(2, alpha)^2$，则拒绝 $H_o^((1)) : mu^((1)) = mu_o^((1))$。在显著性水平 $alpha = 0.01$ 下检验该假设。由于 $chi_(2, 0.01)^2 = 9.21$，我们拒绝原假设。此情形下的 $p$ 值可由卡方表确定，为 $P r{chi_2^2 >= 9.73} approx 0.007$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.4　$Sigma$ 已知时检验 $mu_1 = dots.c = mu_p$：实 Gaussian 情形]

设 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，且 $X_j$ 相互独立分布。令 $mu' = (mu_1, dots, mu_p)$，考虑假设
#ceq($ H_o : mu_1 = mu_2 = dots.c = mu_p = nu, $)
其中公共的 $mu_j$ 即 $nu$ 未知。这意味着对所有 $i$ 与 $j$ 有 $mu_i - mu_j = 0$。考虑由 1 组成的 $p times 1$ 向量 $J$，$J' = (1, dots, 1)$，然后任取一个与 $J$ 正交的非零向量。令 $A$ 为这样的向量，使得 $A' J = 0$。实际上存在 $p - 1$ 个线性无关的此类向量。例如，若 $p$ 为偶数，则取 $1, -1, dots, 1, -1$ 作为 $A$ 的元素；当 $p$ 为奇数时，可从 $1, -1, dots, 1, -1$ 开始，将最后三个元素取为 $1, -2, 1$，或把最后一个元素取为 0，即
#ceq($ J = mat(1; 1; dots.v; 1; 1), quad A = mat(1; -1; dots.v; -1; 1; -1) quad (p "为偶数"), quad A = mat(1; -1; dots.v; 1; -2; 1) quad "或" quad mat(1; -1; dots.v; -1; 0) quad (p "为奇数"). $)
当向量 $A$ 的最后一个元素为零时，我们只是忽略 $X_j$ 的最后一个元素。设 $p times 1$ 向量 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，且 $X_j$ 相互独立分布。令标量 $y_j = A' X_j$，$1 times n$ 向量 $Y = (y_1, dots, y_n) = (A' X_1, dots, A' X_n) = A' (X_1, dots, X_n) = A' X$，其中 $p times n$ 矩阵 $X = (X_1, dots, X_n)$。令 $overline(y) = 1/n (y_1 + dots.c + y_n) = A' 1/n (X_1 + dots.c + X_n) = A' overline(X)$。则 $sum_(j=1)^n (y_j - overline(y))(y_j - overline(y))' = A' sum_(j=1)^n (X_j - overline(X))(X_j - overline(X))' A$，其中 $sum_(j=1)^n (X_j - overline(X))(X_j - overline(X))' = (X - overline(X))(X - overline(X))' = S$ 是 $X_j$ 的样本乘积和矩阵，$overline(X) = (overline(X), dots, overline(X))$ 是所有列都等于 $overline(X)$ 的 $p times n$ 矩阵。因此有 $sum_(j=1)^n (y_j - overline(y))^2 = A' S A$。考虑假设 $mu_1 = dots.c = mu_p = nu$。则在 $H_o$ 下 $A' mu = nu A' J = nu 0 = 0$。由于 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，有 $y_j ~ N_1 (A' mu, A' Sigma A)$，$A' Sigma A > 0$。在 $H_o$ 下 $y_j ~ N_1 (0, A' Sigma A)$，$j = 1, dots, n$，且 $y_j$ 相互独立分布。考虑 $y_1, dots, y_n$ 的联合密度，记为 $L$：
#ceq($ L = product_(j=1)^n e^(-(y_j - A' mu)^2/(2 A' Sigma A))/((2 pi)^(1/2) [A' Sigma A]^(1/2)). quad "(i)" $)
由于 $Sigma$ 已知，$L$ 中唯一的未知量是 $mu$。对 $mu$ 求 $ln L$ 的导数并令结果等于零向量，得
#ceq($ sum_(j=1)^n (y_j - A' hat(mu)) = 0 => sum_(j=1)^n y_j - n A' hat(mu) = 0 => overline(y) - A' hat(mu) = 0 => A' (overline(X) - hat(mu)) = 0. $)
然而由于 $A$ 是固定已知向量且该方程对任意 $overline(X)$ 成立，$hat(mu) = overline(X)$。因此 $L$ 在整个参数空间（关于 $mu$）中的最大值为
#ceq($ max_Omega L = e^(-1/(2 A' Sigma A) sum_(j=1)^n [A'(X_j - overline(X))]^2)/((2 pi)^(n p/2) [A' Sigma A]^(n/2)) = e^(-1/(2 A' Sigma A) A' S A)/((2 pi)^(n p/2) [A' Sigma A]^(n/2)). quad "(ii)" $)
现在注意到在 $H_o$ 下 $A' mu = 0$，有
#ceq($ max_(H_o) L = e^(-1/(2 A' Sigma A) sum_(j=1)^n A' X_j X_j' A)/((2 pi)^(n p/2) [A' Sigma A]^(n/2)). quad "(iii)" $)
由 (i) 至 (iii)，并注意 $A' (sum_(j=1)^n X_j X_j') A = sum_(j=1)^n A' (X_j - overline(X))(X_j - overline(X))' A + n A' (overline(X) overline(X)' A) = A' S A + n A' overline(X) overline(X)' A$，$lambda$ 准则如下：
#eqn("6.2.11", $ lambda = e^(-n/2 A' overline(X) overline(X)' A / A' Sigma A). $)
但因为在 $H_o$ 下 $(sqrt(n))/(sqrt(A' Sigma A)) A' overline(X) ~ N_1 (0, 1)$，我们可以用标准正态变量或卡方变量检验该原假设，因为在 $H_o$ 下 $(n)/(A' Sigma A) A' overline(X) overline(X)' A ~ chi_1^2$。相应地，准则为拒绝 $H_o$：
#eqn("6.2.12", $ "当" abs(frac(sqrt(n), sqrt(A' Sigma A)) A' overline(X)) >= z_(alpha/2), quad P r{z >= z_beta} = beta, z ~ N_1 (0, 1), $)
#ceq($ "或当" u equiv n/(A' Sigma A) (A' overline(X) overline(X)' A) >= chi_(1, alpha)^2, quad P r{chi_1^2 >= chi_(1, alpha)^2} = alpha, u ~ chi_1^2. $)

#exmp("6.2.5")[考虑 $4$ 元实 Gaussian 向量 $X ~ N_4 (mu, Sigma)$，$Sigma > O$，$Sigma$ 如例 6.2.4 所指定，原假设为均值向量 $mu$ 的各分量全部相等，即
#ceq($ Sigma = mat(2, 1, 0, 0; 1, 2, 0, 1; 0, 0, 3, 1; 0, 1, 1, 2), quad H_o : mu_1 = mu_2 = mu_3 = mu_4 equiv nu "（记）", quad mu = mat(mu_1; mu_2; mu_3; mu_4). $)
设 $L$ 为 $4 times 1$ 常向量，$L' = (1, -1, 1, -1)$。则在 $H_o$ 下 $L' mu = 0$，$u = L' X$ 为一元正态；更具体地，$u ~ N_1 (0, L' Sigma L)$，其中
#ceq($ L' Sigma L = mat(1, -1, 1, -1) mat(2, 1, 0, 0; 1, 2, 0, 1; 0, 0, 3, 1; 0, 1, 1, 2) mat(1; -1; 1; -1) = 7 => u ~ N_1 (0, 7). $)
设观测向量与例 6.2.4 所用相同，令 $u_j = L' X_j$，$j = 1, dots, 5$。则来自 $u ~ N_1 (0, 7)$ 的五个独立观测为
#ceq($ u_1 = L' X_1 = mat(1, -1, 1, -1) mat(1; 0; 2; 4) = -1, quad u_2 = L' mat(-1; 1; 1; 2) = -3, quad u_3 = L' mat(0; 2; 3; 4) = -3, $)
#ceq($ u_4 = L' mat(2; 1; -1; 3) = -3, quad u_5 = L' mat(2; -1; 0; 4) = -1, $)
其平均 $overline(u) = 1/5 (u_1 + dots.c + u_5) = 1/5 (-1 - 3 - 3 - 3 - 1) = -11/5$。于是标准化样本均值 $z = (sqrt(n))/sigma_u (overline(u) - 0) ~ N_1 (0, 1)$。在显著性水平 $alpha = 0.05$ 下检验原假设。查 $N_1 (0, 1)$ 表，所需临界值（记为 $z_(alpha/2) = z_(0.025)$）为 $1.96$。因此，若
#ceq($ |z| = abs(frac(sqrt(n), sigma_u) (overline(u) - 0)) >= 1.96, $)
的观测值成立，则在显著性水平 $alpha$ 下拒绝 $H_o$，接受至少有两个 $mu$ 的分量不等的备择假设。由于 $|z|$ 的观测值为 $|frac(sqrt(5), sqrt(7)) (-7/5 - 0)| = sqrt(1.4) = 1.18$，小于 $1.96$，我们在 5% 显著性水平下不拒绝 $H_o$。令 $z ~ N_1 (0, 1)$，此情形下的 $p$ 值为 $P r{|z| >= 1.18} = 0.238$，该分位数可从标准正态表查得。]

在复情形中，与实情形平行地进行，$lambda$ 准则为
#eqn("6.2a.5", $ tilde(lambda) = e^(-n/(A^* Sigma A) A^* overline(tilde(X)) overline(tilde(X))^* A), $)
其中星号表示共轭转置。令 $tilde(u) = (2 n)/(A^* Sigma A) (A^* overline(tilde(X)) overline(tilde(X))^* A)$，可以证明在 $H_o$ 下 $tilde(u)$ 分布为自由度为 2 的实卡方随机变量。相应地，准则如下：
#eqn("6.2a.6", $ "拒绝" H_o "，若" tilde(u) "的观测值" >= chi_(2, alpha)^2, quad P r{chi_2^2 >= chi_(2, alpha)^2} = alpha. $)

#exmp("6.2a.2")[当 $p > 2$ 时，复情形中的计算变得相当复杂。因此令 $p = 2$，考虑例 6.2a.1 所指定的二元复 $tilde(N)_2 (tilde(mu), tilde(Sigma))$ 分布，假设 $tilde(Sigma)$ 如其中所给定，同样使用那组观测。此情形下原假设为 $H_o : tilde(mu)_1 = tilde(mu)_2$，参数与样本平均为
#ceq($ tilde(mu) = vec(tilde(mu)_1, tilde(mu)_2), quad tilde(Sigma) = mat(2, 1 + i; 1 - i, 3), quad overline(tilde(X)) = 1/4 vec(5 - i, 6 + i). $)
令 $L' = (1, -1)$，在 $H_o$ 下 $L' tilde(mu) = 0$，且
#ceq($ tilde(u) = L' overline(tilde(X)) = 1/4 mat(1, -1) vec(5 - i, 6 + i) = -1/4 (1 + 2i); quad (L' overline(tilde(X)))^* (L' overline(tilde(X))) = 1/16 (1 - 2i)(1 + 2i) = 5/16; $)
#ceq($ L' tilde(Sigma) L = mat(1, -1) mat(2, 1 + i; 1 - i, 3) vec(1, -1) = 3; quad v = (2 n)/(L' tilde(Sigma) L) [(L' overline(tilde(X)))^* (L' overline(tilde(X)))] = 8/3 times 5/16 = 5/6. $)
准则为：若 $v$ 的观测值 $>= chi_(2, alpha)^2$ 则拒绝 $H_o$。设检验的显著性水平为 $alpha = 0.05$，临界值为 $chi_(2, 0.05)^2 = 5.99$，可从卡方表查得。$v$ 的观测值为 $5/6 < 5.99$，故不拒绝 $H_o$。此情形下的 $p$ 值为 $P r{chi_2^2 >= 5/6} approx 0.318$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.5　检验 $H_o : mu_1 = dots.c = mu_p$ 的似然比准则（$Sigma$ 已知）]

再次考虑 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，$X_j$ 相互独立分布，$Sigma$ 假设已知。设 $X_1, dots, X_n$ 的联合密度记为 $L$，则如前所确定，
#ceq($ L = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1) (overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)), quad "(i)" $)
其中 $n$ 为样本容量，$S$ 为样本乘积和矩阵。在整个参数空间
#ceq($ {(mu, Sigma) | Sigma > O " 已知", mu = (mu_1, dots, mu_p)}, $)
中，$mu$ 的 MLE 为样本平均 $overline(X)$。则
#ceq($ max_Omega L = e^(-1/2 "tr"(Sigma^(-1) S))/((2 pi)^(n p/2) |Sigma|^(n/2)). quad "(ii)" $)
考虑关于 $mu = (mu_1, dots, mu_p)$ 的如下假设：
#ceq($ H_o : mu_1 = dots.c = mu_p = nu, quad nu "未知". $)
则在 $H_o$ 下 $mu$ 的 MLE 为 $hat(mu) = J hat(nu) = J 1/p J' overline(X)$，$J' = (1, dots, 1)$。此 $hat(nu)$ 实际上是 $X_j$（$j = 1, dots, n$）所有分量的全部观测之和除以 $n p$，这等同于把 $overline(X)$ 的全部坐标之和除以 $p$，即 $hat(mu) = 1/p J J' overline(X)$。为计算 $H_o$ 下 $L$ 的最大值，只需将 $hat(mu)$ 代入 (i) 中的 $mu$。相应地，$lambda$ 准则为
#eqn("6.2.13", $ lambda = frac(max_(H_o) L, max_Omega L) = e^(-n/2 (overline(X) - hat(mu))' Sigma^(-1) (overline(X) - hat(mu))). $)
因此，对 $lambda$ 的小值或 $w equiv n (overline(X) - hat(mu))' Sigma^(-1) (overline(X) - hat(mu))$ 的大值拒绝 $H_o$。下面确定 $v$ 的分布。首先注意
#ceq($ overline(X) - hat(mu) = overline(X) - 1/p J J' overline(X) = (I_p - 1/p J J') overline(X), $)
并令
#ceq($ w = n (overline(X) - hat(mu))' Sigma^(-1) (overline(X) - hat(mu)) = n overline(X)' (I - 1/p J J') Sigma^(-1) (I - 1/p J J') overline(X) quad "(iii)" $)
#ceq($ = (overline(X) - mu)' (I - 1/p J J') Sigma^(-1) (I - 1/p J J') (overline(X) - mu) $)
因为 $J' (I - 1/p J J') = O$，$mu = nu J$ 是 $N_p (mu, Sigma)$ 分布的真实均值。注意 $sqrt(n) (overline(X) - mu) ~ N_p (O, Sigma)$，$Sigma > O$，且 $1/p J J'$ 是幂等的。由于 $I - 1/p J J'$ 也是幂等的且其秩为 $p - 1$，存在正交矩阵 $P$，$P' P = I$，$P P' = I$，使得
#ceq($ I - 1/p J J' = P' mat(I_(p-1), O; O, 0) P. $)
令 $U = P sqrt(n) (overline(X) - hat(mu))$，$U' = (u_1, dots, u_(p-1), u_p)$，$U ~ N_p (O, P Sigma P')$。现在注意到
#ceq($ U' mat(I_(p-1), O; O, 0) = (u_1, dots, u_(p-1), 0), $)
我们有
#ceq($ n (overline(X) - hat(mu))' Sigma^(-1) (overline(X) - hat(mu)) = [U_1', 0] P Sigma^(-1) P' vec(U_1, 0) = U_1' B^(-1) U_1, quad U_1' = (u_1, dots, u_(p-1)), $)
其中 $B$ 是与 $U_1$ 相联系的协方差矩阵，因此 $U_1 ~ N_(p-1) (O, B)$，$B > O$。于是 $U_1' B^(-1) U_1 ~ chi_(p-1)^2$，是自由度为 $p - 1$ 的实标量卡方随机变量。因此，计算
#ceq($ w = overline(X)' (I - 1/p J J') Sigma^(-1) (I - 1/p J J') overline(X) $)
后，当 $w$ 的观测值满足
#eqn("6.2.14", $ w >= chi_(p-1, alpha)^2, quad P r{chi_(p-1)^2 >= chi_(p-1, alpha)^2} = alpha, $)
时，便拒绝 $H_o : mu_1 = dots.c = mu_p = nu$（$nu$ 未知）。注意此卡方变量的自由度，即 $p - 1$，与 $H_o$ 所约束的参数个数一致。

#exmp("6.2.6")[考虑三元实 Gaussian 总体 $X ~ N_3 (mu, Sigma)$，$Sigma > O$，如例 6.2.1 所指定，使用相同的 $Sigma$ 与相同的观测样本向量检验 $H_o : mu' = (nu, nu, nu)$，即
#ceq($ mu = mat(mu_1; mu_2; mu_3), quad overline(X) = 1/5 mat(9; 4; 3), quad Sigma = mat(2, 0, 0; 0, 1, 1; 0, 1, 2) => Sigma^(-1) = mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1). $)
对 $p = 3$，需计算如下检验统计量：
#ceq($ w = overline(X)' (I - 1/p J J') Sigma^(-1) (I - 1/p J J') overline(X), quad J' = (1, 1, 1). $)
为确定 $w$ 的值，需要计算如下各量：
#ceq($ 1/3 J J' Sigma^(-1) = 1/3 mat(1/2, 1, 0; 1/2, 1, 0; 1/2, 1, 0), quad Sigma^(-1) 1/3 J J' = 1/3 mat(1/2, 1/2, 1/2; 1, 1, 1; 0, 0, 0), $)
#ceq($ 1/3 J J' Sigma^(-1) 1/3 J J' = 1/9 mat(3/2, 3/2, 3/2; 3/2, 3/2, 3/2; 3/2, 3/2, 3/2) = 1/6 mat(1, 1, 1; 1, 1, 1; 1, 1, 1), $)
#ceq($ mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1) - 1/3 mat(1/2, 1, 0; 1/2, 1, 0; 1/2, 1, 0) - 1/3 mat(1/2, 1/2, 1/2; 1, 1, 1; 0, 0, 0) + 1/6 mat(1, 1, 1; 1, 1, 1; 1, 1, 1) &= mat(1/3, -1/3, 0; -1/3, 3/2, -7/6; 0, -7/6, 7/6) \
    &= (I - 1/3 J J') Sigma^(-1) (I - 1/3 J J'). $)
因此，
#ceq($ w = overline(X)' (I - 1/3 J J') Sigma^(-1) (I - 1/3 J J') overline(X), quad J' = (1, 1, 1) $)
#ceq($ = 1/5^2 mat(9, 4, 3) mat(1/3, -1/3, 0; -1/3, 3/2, -7/6; 0, -7/6, 7/6) mat(9; 4; 3) = 1/5^2 [9^2 1/3 + 4^2 3/2 + 3^2 7/6 - 2/3 (9)(4) - 14/6 (4)(3)] = 0.38. $)
当 $w >= chi_(p-1, alpha)^2$ 时拒绝 $H_o$。设显著性水平为 $alpha = 0.05$，表列临界值为 $chi_(p-1, alpha)^2 = chi_(2, 0.05)^2 = 5.99$，由于 $0.38 < 5.99$，不拒绝原假设。此情形下的 $p$ 值为 $P r{chi_2^2 >= 0.38} approx 0.32$。]
