#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.13　检验 $k$ 个独立 $p$ 元实 Gaussian 总体相同及多元方差分析]

考虑 $k$ 个独立的 $p$ 元实 Gaussian 总体 $X_(i j) ~ N_p (mu^((i)), Sigma_i)$，$Sigma_i > O$，$i = 1, dots, k$，$j = 1, dots, n_i$，其中 $p times 1$ 向量 $X_(i j)$ 是第 $i$ 个总体中第 $j$ 个样本值，这些样本（iid 变量）的容量为 $n_1, dots, n_k$。全部样本值的联合密度（记为 $L$）可表达如下：
#ceq($ L = product_(i = 1)^k L_i, quad L_i = product_(j = 1)^(n_i) (e^(-1/2 (X_(i j) - mu^((i)))' Sigma_i^(-1) (X_(i j) - mu^((i))))/((2 pi)^(p/2) |Sigma_i|^(1/2))) = e^(-1/2 "tr"(Sigma_i^(-1) S_i) - n_i/2 (overline(X)_i - mu^((i)))' Sigma_i^(-1) (overline(X)_i - mu^((i))))/((2 pi)^(n_i p/2) |Sigma_i|^(n_i/2)), $)
其中 $overline(X)_i = 1/n_i (X_(i 1) + dots.c + X_(i n_i))$，$i = 1, dots, k$，且 $EE[X_(i j)] = mu^((i))$，$j = 1, dots, n_i$。则令 $N = n_1 + dots.c + n_k$，
#ceq($ max L = product_(i = 1)^k max L_i = product_(i = 1)^k (n_i^(n_i p/2) e^(-n_i p/2))/((2 pi)^(n_i p/2) |S_i|^(n_i/2)) = ({product_(i = 1)^k n_i^(n_i p/2)} e^(-N p/2))/((2 pi)^(N p/2) {product_(i = 1)^k |S_i|^(n_i/2)}). $)
考虑假设 $H_o : mu^((1)) = dots.c = mu^((k)) = mu$，$Sigma_1 = dots.c = Sigma_k = Sigma$，其中 $mu$ 与 $Sigma$ 未知。这对应于这 $k$ 个总体相同的假设。在 $H_o$ 下，$mu$ 的极大似然估计（MLE）（记为 $hat(mu)$）由 $hat(mu) = 1/N [n_1 overline(X)_1 + dots.c + n_k overline(X)_k]$ 给出，其中 $N$ 与 $overline(X)_i$ 如上定义。至于公共 $Sigma$，其 MLE 为
#ceq($ hat(Sigma) = 1/N sum_(i = 1)^k sum_(j = 1)^(n_i) (X_(i j) - hat(mu))(X_(i j) - hat(mu))' = 1/N [S_1 + dots.c + S_k + sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'] $)
其中 $S_i$ 是第 $i$ 个样本的样本乘积和矩阵，注意
#ceq($ sum_(j = 1)^(n_i) (X_(i j) - hat(mu))(X_(i j) - hat(mu))' = sum_(j = 1)^(n_i) (X_(i j) - overline(X)_i + overline(X)_i - hat(mu))(X_(i j) - overline(X)_i + overline(X)_i - hat(mu))' $)
#ceq($ = sum_(j = 1)^(n_i) (X_(i j) - overline(X)_i)(X_(i j) - overline(X)_i)' + sum_(j = 1)^(n_i) (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))' = S_i + n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'. $)
因此 $H_o$ 下似然函数的最大值如下：
#ceq($ max_(H_o) L = (e^(-N p/2) N^(N p/2))/((2 pi)^(N p/2) |S + sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'|^(N/2)), $)
其中 $S = S_1 + dots.c + S_k$。因此 $lambda$ 准则由
#eqn("6.13.1", $ lambda = frac(max_(H_o) L, max_Omega L) = (product_(i = 1)^k |S_i|^(n_i/2) N^(N p/2))/(product_(i = 1)^k n_i^(n_i p/2) |S + sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'|^(N/2)) $)
给出。

#heading(level: 3, outlined: true, bookmarked: true)[6.13.1　条件假设与边缘假设]

为方便起见，可将 $lambda$ 分解为乘积 $lambda_1 lambda_2$，其中 $lambda_1$ 是在给定 $Sigma_1 = dots.c = Sigma_k = Sigma$ 的条件下条件假设 $H_(o 1) : mu^((1)) = dots.c = mu^((k)) = mu$ 的 $lambda$ 准则，$lambda_2$ 是边缘假设 $H_(o 2) : Sigma_1 = dots.c = Sigma_k = Sigma$（$mu$ 与 $Sigma$ 未知）的 $lambda$ 准则。条件假设 $H_(o 1)$ 实际上就是建立多元方差分析（MANOVA）程序时通常所作的原假设。由于边缘假设 $H_(o 2)$ 已在 6.12 节讨论，下面只考虑 $H_(o 1)$。当假设各 $Sigma_i$ 相等时，公共 $Sigma$ 由 MLE $1/N (S_1 + dots.c + S_k)$ 估计，其中 $S_i$ 是第 $i$ 个总体中的样本乘积和矩阵。公共 $mu$ 由 $1/N (n_1 overline(X)_1 + dots.c + n_k overline(X)_k)$ 估计。相应地，该条件假设的 $lambda$ 准则如下：
#eqn("6.13.2", $ lambda_1 = frac(|S|^(N/2), |S + sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'|^(N/2)), $)
其中 $S = S_1 + dots.c + S_k$，$hat(mu) = 1/N (n_1 overline(X)_1 + dots.c + n_k overline(X)_k)$，$N = n_1 + dots.c + n_k$。注意 $S_i$ 独立分布为自由度为 $n_i - 1$ 的 Wishart 矩阵，即 $S_i ~ W_p (n_i - 1, Sigma)$（$i = 1, dots, k$），因此 $S ~ W_p (N - k, Sigma)$。令
#ceq($ Q = sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))'. $)
由于 $Q$ 只含样本平均，而样本平均与样本乘积和矩阵独立分布，故 $Q$ 与 $S$ 独立分布。此外，由于可将 $overline(X)_i - hat(mu)$ 写为 $(overline(X)_i - mu) - (hat(mu) - mu)$，其中 $mu$ 为公共真实均值向量，不失一般性可认为 $overline(X)_i$ 独立分布为 $N_p (O, 1/n_i Sigma)$，$i = 1, dots, k$，并令 $Y_i = sqrt(n_i) overline(X)_i$，则在假设 $H_(o 1)$ 下 $Y_i ~ N_p (O, Sigma)$（iid）。现在注意到
#ceq($ overline(X)_i - hat(mu) &= overline(X)_i - 1/N (n_1 overline(X)_1 + dots.c + n_k overline(X)_k) \
    &= - (n_1)/N overline(X)_1 - dots.c - (n_(i - 1))/N overline(X)_(i - 1) + (1 - n_i/N) overline(X)_i - (n_(i + 1))/N overline(X)_(i + 1) - dots.c - (n_k)/N overline(X)_k, quad "(i)" $)
#ceq($ Q = sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))' = sum_(i = 1)^k n_i overline(X)_i overline(X)_i' - N hat(mu) hat(mu)' quad "(ii)" $)
#ceq($ = sum_(i = 1)^k Y_i Y_i' - 1/N (sqrt(n_1) Y_1 + dots.c + sqrt(n_k) Y_k)(sqrt(n_1) Y_1 + dots.c + sqrt(n_k) Y_k)', $)
其中 $sqrt(n_1) Y_1 + dots.c + sqrt(n_k) Y_k = (Y_1, dots, Y_k) D J$，$J$ 为 $k times 1$ 全 1 向量，$J' = (1, dots, 1)$，$D = "diag"(sqrt(n_1), dots, sqrt(n_k))$。因此可将 $Q$ 表达如下：
#ceq($ Q = (Y_1, dots, Y_k) [I - (D J J' D)/N] (Y_1, dots, Y_k)'. quad "(iii)" $)
令 $B = 1/N D J J' D$，$A = I - B$。则注意到 $J' D^2 J = N$，$B$ 与 $A$ 都是幂等矩阵，其中 $B$ 的秩为 1，因为 $B$ 的迹或等价地 $1/N J' D^2 J$ 的迹等于 1，因此 $A$ 的迹（也等于其秩）为 $k - 1$。则存在正交矩阵 $P$，$P P' = I_k$，$P' P = I_k$，使得 $A = P' "diag"(I_(k - 1), 0) P$，其中 $O$ 为 $(k - 1) times 1$ 零向量，$O'$ 为其转置。令 $(U_1, dots, U_k) = (Y_1, dots, Y_k) P'$，则在 $H_(o 1)$ 下 $U_i$ 仍独立分布为 $N_p (O, Sigma)$，从而
#ceq($ Q &= (U_1, dots, U_k) mat(I_(k - 1), O; O, 0) (U_1, dots, U_k)' \
    &= (U_1, dots, U_(k - 1), O)(U_1, dots, U_(k - 1), O)' \
    &= sum_(i = 1)^(k - 1) U_i U_i' ~ W_p (k - 1, Sigma). quad "(iv)" $)
因此 $S + sum_(i = 1)^k n_i (overline(X)_i - hat(mu))(overline(X)_i - hat(mu))' ~ W_p (N - 1, Sigma)$，但由 (6.13.2) 中的比可见它显然与 $S$ 不独立分布。

#heading(level: 3, outlined: true, bookmarked: true)[6.13.2　$lambda_1$ 的任意矩]

由 (6.13.2)，我们有
#ceq($ lambda_1 = |S|^(N/2)/|S + Q|^(N/2) => lambda_1^h = |S|^(N h/2) |S + Q|^(-N h/2), quad "(v)" $)
其中 $|S + Q|^(-N h/2)$ 将用等价积分替换：
#ceq($ |S + Q|^(-N h/2) = 1/(Gamma_p (N h/2)) integral_(T > O) |T|^(N h/2 - (p + 1)/2) e^(-"tr"((S + Q) T)) d T quad "(vi)" $)
其中 $p times p$ 矩阵 $T > O$。因此对任意 $h$，$lambda_1$ 的 $h$ 阶矩为如下期望值：
#ceq($ EE[lambda_1^h | H_(o 1)] = EE[|S|^(N h/2) |S + Q|^(-N h/2)]. quad "(vii)" $)
现在通过对 $S$ 的 Wishart 密度以及 $U_1, dots, U_(k - 1)$ 的联合多元正态密度积分来计算 (vii)：
#ceq($ EE[lambda_1^h | H_(o 1)] = 1/(Gamma_p (N h/2)) integral_(T > O) |T|^(N h/2 - (p + 1)/2) integral_(S > O) (|S|^(N h/2 + (N - k)/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S) - "tr"(S T)))/(2^((N - k) p/2) Gamma_p ((N - k)/2) |Sigma|^((N - k)/2)) d S $)
#ceq($ times integral_(U_1, dots, U_(k - 1)) (e^(-1/2 sum_(i = 1)^(k - 1) U_i' Sigma^(-1) U_i - sum_(i = 1)^(k - 1) "tr"(T U_i U_i')))/((2 pi)^((k - 1) p/2) |Sigma|^((k - 1)/2)) d U_1 and dots.c and d U_(k - 1) and d T. $)
关于 $S$ 的积分计算如下：
#ceq($ 1/(2^((N - k) p/2) Gamma_p ((N - k)/2) |Sigma|^((N - k)/2)) integral_(S > O) |S|^(N h/2 + (N - k)/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1)(S + 2 T S))) d S $)
#ceq($ = 2^(N p h/2) |Sigma|^(N h/2) (Gamma_p ((N - k)/2 + N h/2))/(Gamma_p ((N - k)/2)) |I + 2 Sigma T|^(-(N h/2 + (N - k)/2)) quad "(viii)" $)
对 $I + 2 Sigma T > O$，$(N - k)/2 + N h/2 > (p - 1)/2$。关于 $U_1, dots, U_(k - 1)$ 的积分如下，记为 $delta$：
#ceq($ delta = integral_(U_1, dots, U_(k - 1)) (e^(-1/2 sum_(i = 1)^(k - 1) U_i' Sigma^(-1) U_i - "tr"(sum_(i = 1)^(k - 1) T U_i U_i')))/((2 pi)^((k - 1) p/2) |Sigma|^((k - 1)/2)) d U_1 and dots.c and d U_(k - 1), $)
其中
#ceq($ "tr"(sum_(i = 1)^(k - 1) T U_i U_i') = "tr"(sum_(i = 1)^(k - 1) U_i' T U_i) = sum_(i = 1)^(k - 1) U_i' T U_i $)
由于 $U_i' T U_i$ 为标量；因此指数变为 $-1/2 sum_(i = 1)^(k - 1) U_i' [Sigma^(-1) + 2 T] U_i$，积分简化为
#ceq($ delta = |I + 2 Sigma T|^(-(k - 1)/2), quad I + 2 Sigma T > O. quad "(ix)" $)
现在关于 $T$ 的积分如下：
#ceq($ 1/(Gamma_p (N h/2)) integral_(T > O) |T|^(N h/2 - (p + 1)/2) |I + 2 Sigma T|^(-(N h/2 + (N - k)/2 + (k - 1)/2)) d T $)
#ceq($ = (Gamma_p ((N - k)/2 + (k - 1)/2))/(Gamma_p (N h/2 + (N - k)/2 + (k - 1)/2)) 2^(-N p h/2) |Sigma|^(-N h/2), quad "Re"(N h/2 + (N - k)/2) > (p - 1)/2. quad "(x)" $)
因此，
#eqn("6.13.3", $ EE[lambda_1^h | H_(o 1)] = frac(Gamma_p ((N - k)/2 + N h/2), Gamma_p ((N - k)/2)) frac(Gamma_p ((N - k)/2 + (k - 1)/2), Gamma_p (N h/2 + (N - k)/2 + (k - 1)/2)) $)
对 $(N - k)/2 + N h/2 > (p - 1)/2$ 成立。

#heading(level: 3, outlined: true, bookmarked: true)[6.13.3　$-2 ln lambda_1$ 的渐近分布]

当 $N -> infinity$ 时 $-2 ln lambda_1$ 的渐近分布可由 (6.13.3) 导出。首先，展开 (6.13.3) 中的实矩阵变量 gamma 函数，得到 $lambda_1$ 的 $h$ 阶零矩的如下表示：
#ceq($ EE[lambda_1^h | H_(o 1)] = {product_(j = 1)^p (Gamma((N - k)/2 + (k - 1)/2 - (j - 1)/2))/(Gamma((N - k)/2 - (j - 1)/2))} {product_(j = 1)^p (Gamma(N/2 (1 + h) - k/2 - (j - 1)/2))/(Gamma(N/2 (1 + h) - k/2 + (k - 1)/2 - (j - 1)/2))}. quad "(xi)" $)
现在取常数部分 $N/2 -> infinity$，含 $h$ 部分 $N/2 (1 + h) -> infinity$，用 Stirling 渐近公式表示所有 gamma 函数。则
#ceq($ (Gamma(N/2 (1 + h) - k/2 - (j - 1)/2))/(Gamma(N/2 (1 + h) - k/2 + (k - 1)/2 - (j - 1)/2)) -> ((2 pi)^(1/2) [N/2 (1 + h)]^(N/2 (1 + h) - k/2 - j/2) e^(-N/2 (1 + h)))/((2 pi)^(1/2) [N/2 (1 + h)]^(N/2 (1 + h) - k/2 + (k - 1)/2 - j/2) e^(-N/2 (1 + h))) = ([N/2 (1 + h)]^(-(k - 1)/2)), quad "(xii)" $)
#ceq($ (Gamma(N/2 - k/2 + (k - 1)/2 - (j - 1)/2))/(Gamma(N/2 - k/2 - (j - 1)/2)) -> (N/2)^((k - 1)/2). quad "(xiii)" $)
因此，
#eqn("6.13.4", $ EE[lambda_1^h | H_(o 1)] -> (1 + h)^(-(k - 1) p/2) quad (N -> infinity). $)
于是得如下结果。

#thm("6.13.1")[对 (6.13.2) 中给出的检验统计量 $lambda_1$，当 $N -> infinity$ 时 $-2 ln lambda_1 -> chi_((k - 1) p)^2$，即 $-2 ln lambda_1$ 趋于自由度为 $(k - 1) p$ 的实标量卡方变量，其中 $N = n_1 + dots.c + n_k$，$n_j$ 为第 $j$ 个 $p$ 元实 Gaussian 总体的样本容量。]

在边缘假设 $H_(o 2) : Sigma_1 = dots.c = Sigma_k = Sigma$（$Sigma$ 未知）下，$lambda$ 准则记为 $lambda_2$，其 $h$ 阶矩可由 6.12 节的 (6.12.6) 得到：
#eqn("6.13.5", $ EE[lambda_2^h | H_(o 2)] = c^h frac(Gamma_p ((N - k)/2), Gamma_p ((N - k)/2 + N h/2)) product_(j = 1)^k frac(Gamma_p ((n_j - 1)/2 + n_j h/2), Gamma_p ((n_j - 1)/2)) $)
对 $(n_j - 1)/2 + n_j h/2 > (p - 1)/2$，$j = 1, dots, k$ 成立。因此检验 $k$ 个独立 $p$ 元实 Gaussian 总体相等这一假设 $H_o$ 的 $lambda$ 准则的 $h$ 阶零矩如下：
#eqn("6.13.6", $ EE[lambda^h | H_o] = EE[lambda_1^h | H_(o 1)] EE[lambda_2^h | H_(o 2)] = frac(Gamma_p ((N - k)/2 + (k - 1)/2), Gamma_p (N h/2 + (N - k)/2 + (k - 1)/2)) c^h product_(j = 1)^k frac(Gamma_p ((n_j - 1)/2 + n_j h/2), Gamma_p ((n_j - 1)/2)) $)
对 $(n_j - 1)/2 + n_j h/2 > (p - 1)/2$，$j = 1, dots, k$，$N = n_1 + dots.c + n_k$ 成立，其中 $c$ 是与 $lambda_2$ 的 $h$ 阶矩相联系的常数。结合定理 6.13.1 与定理 6.12.1，(6.13.6) 中 $-2 ln lambda$ 的渐近分布为自由度 $(k - 1) p + (k - 1) p(p + 1)/2$ 的实标量卡方。于是得如下结果。

#thm("6.13.2")[对检验 $k$ 个独立 $p$ 元实 Gaussian 总体相等假设的 $lambda$ 准则，当 $n_j -> infinity$（$j = 1, dots, k$）时，$-2 ln lambda -> chi_nu^2$，$nu = (k - 1) p + (k - 1) p(p + 1)/2$。]

#note("6.13.1")[注意到对 (6.13.2) 中的条件假设 $H_(o 1)$，$-2 ln lambda_1$ 的渐近卡方分布自由度为 $(k - 1) p$，它也是假设 $H_(o 1)$ 所约束的参数个数。对假设 $H_(o 2)$，$-2 ln lambda_2$ 的渐近卡方分布相应自由度为 $(k - 1) p(p + 1)/2$，它同样是假设 $H_(o 2)$ 所约束的参数个数。对于 $k$ 个独立 $p$ 元 Gaussian 总体相等的假设 $H_o$，$-2 ln lambda$ 的渐近卡方分布的自由度是这两个量之和，即 $(k - 1) p + (k - 1) p(p + 1)/2 = p(k - 1)(p + 3)/2$，这也与假设 $H_o$ 下所约束的参数个数一致。]

#heading(level: 3, outlined: true, bookmarked: true)[习题]

#numlist((
  [在实一元 Gaussian 总体 $N_1 (mu, sigma^2)$ 中，假设有容量 $n$ 的简单随机样本 $x_1, dots, x_n$（iid 如 $N_1 (mu, sigma^2)$），推导下列检验的 $lambda$ 准则：(1) $mu = mu_o$（给定），$sigma^2$ 已知；(2) $mu = mu_o$，$sigma^2$ 未知；(3) $sigma^2 = sigma_o^2$（给定）。也可参考 Mathai 与 Haubold (2017)。],
  [对相应的复 Gaussian 情形重做习题 6.1。],
  [在复情形中构造 6.2–6.4 节所讨论检验的 $lambda$ 准则。],
  [在实 $p$ 元 Gaussian 情形中，考虑假设：(1) $Sigma$ 为对角矩阵，即各分量独立分布；(2) 在 $Sigma$ 为对角矩阵的条件下对角元相等（这是一个条件检验）。分别构造每种情形下的 $lambda$ 准则。],
  [对复 Gaussian 情形重做习题 6.4。],
  [设总体为实 $p$ 元 Gaussian $N_p (mu, Sigma)$，$Sigma = (sigma_(i j)) > O$，$mu = (mu_1, dots, mu_p)$。考虑下列检验并计算 $lambda$ 准则：(1) $sigma_11 = dots.c = sigma_(p p) = sigma^2$，对所有 $i != j$ 有 $sigma_(i j) = nu$，即所有方差相等且所有协方差相等；(2) 在 (1) 的基础上再要求 $mu_1 = mu_2 = dots.c = mu$，即所有均值相等。分别构造每种情形下的 $lambda$ 准则。第一种称为 $L_(v c)$ 准则，第二种称为 $L_(m v c)$ 准则。对复情形重做同样的练习。一些分布方面的考察见 Mathai (1970b)，数值表可见 Mathai 与 Katiyar (1979b)。],
  [设总体为实 $p$ 元 Gaussian $N_p (mu, Sigma)$，$Sigma > O$。考虑假设 (1)：
  #ceq($ Sigma = mat(a, b, b, dots.c, b; b, a, b, dots.c, b; dots.v, dots.v, dots.v, dots.down, dots.v; b, b, b, dots.c, a), quad a != 0, b != 0, a != b. $)
  以及 (2)：
  #ceq($ Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), quad Sigma_11 = mat(a_1, b_1, dots.c, b_1; b_1, a_1, dots.c, b_1; dots.v, dots.v, dots.down, dots.v; b_1, b_1, dots.c, a_1), quad Sigma_22 = mat(a_2, b_2, dots.c, b_2; b_2, a_2, dots.c, b_2; dots.v, dots.v, dots.down, dots.v; b_2, b_2, dots.c, a_2) $)
  其中 $a_1 != 0$，$a_2 != 0$，$b_1 != 0$，$b_2 != 0$，$a_1 != b_1$，$a_2 != b_2$，$Sigma_12 = Sigma_21'$，且 $Sigma_12$ 与 $Sigma_21$ 中每个元素都等于 $c != 0$。分别构造每种情形下的 $lambda$ 准则。（这些是关于有模式矩阵的假设。）],
  [对复情形重做习题 6.7。],
  [考虑 $k$ 个具有不同参数的独立实 $p$ 元 Gaussian 总体，分布为 $N_p (M_j, Sigma_j)$，$Sigma_j > O$，$M_j' = (mu_(1 j), dots, mu_(p j))$，$j = 1, dots, k$。构造检验假设 $Sigma_1 = dots.c = Sigma_k$（即协方差矩阵相等）的 $lambda$ 准则。假设可从这 $k$ 个总体获得容量为 $n_1, dots, n_k$ 的简单随机样本。],
  [对复情形重做习题 6.9。],
  [对习题 6.7 的第二部分（也称为 Wilks 的 $L_(m v c)$ 准则），证明若 $u = lambda^(2/n)$，其中 $lambda$ 为似然比准则、$n$ 为样本容量，则
  #ceq($ u = |S|/([s + (p - 1) s_1] [s - s_1 + n/(p - 1) sum_(j = 1)^p (overline(x)_j - overline(x))^2]^(p - 1)) quad "(i)" $)
  其中 $S = (s_(i j))$ 为样本乘积和矩阵，$s = 1/p sum_(i = 1)^p s_(i i)$，$s_1 = 1/(p(p - 1)) sum_(i != j) s_(i j)$，$overline(x) = 1/p sum_(i = 1)^p overline(x)_i$，$overline(x)_i = 1/n sum_(k = 1)^n x_(i k)$。对 (i) 中的统计量 $u$，证明 $h$ 阶零矩（或原假设为真时的 $h$ 阶矩）由下式给出：
  #ceq($ EE[u^h | H_o] = product_(j = 0)^(p - 2) frac(Gamma((n - 1)/2 + h - j/2), Gamma((n - 1)/2 - j/2)) frac(Gamma((n + 1)/2 + j/(p - 1)), Gamma((n + 1)/2 + h + j/(p - 1))). quad "(ii)" $)
  写出 (ii) 中矩存在的条件。（关于 Wilks $L_(m v c)$ 准则的零与非零分布，见 Mathai (1978)。）],
  [设 $(p + q) times 1$ 向量 $X$ 具有 $(p + q)$ 元非奇异实 Gaussian 分布 $X ~ N_(p + q) (mu, Sigma)$，$Sigma > O$。令
  #ceq($ Sigma = mat(Sigma_1, Sigma_2; Sigma_2', Sigma_3), $)
  其中 $Sigma_1$ 为 $p times p$，其所有对角元等于 $sigma_(a a)$，所有其他元素等于 $sigma_(a a)'$；$Sigma_2$ 的所有元素等于 $sigma_(a b)$；$Sigma_3$ 的所有对角元等于 $sigma_(b b)$，所有其他元素等于 $sigma_(b b)'$，其中 $sigma_(a a), sigma_(a a)', sigma_(b b), sigma_(b b)'$ 未知。则称 $Sigma$ 为双极的（bipolar）。设 $lambda$ 为检验 $Sigma$ 为双极矩阵的假设的似然比准则。证明 $h$ 阶零矩为
  #ceq($ EE[lambda^h | H_o] = 1/[(p - 1)^(p - 1)(q - 1)^(q - 1)] frac(Gamma[(q - 1)(n - 1)/2] Gamma[(p - 1)(n - 1)/2], Gamma[(p - 1)(h + (n - 1)/2)] Gamma[(q - 1)(h + (n - 1)/2)]) product_(j = 0)^(p + q - 3) frac(Gamma[h + (n - 3)/2 - j/2], Gamma[(n - 3)/2 - j/2]) $)
  其中 $n$ 为样本容量。写出此 $h$ 阶零矩存在的条件。],
  [设 $X$ 为 $m times n$ 实矩阵，具有矩阵变量 Gaussian 密度
  #ceq($ f(X) = 1/|2 pi Sigma|^(n/2) e^(-1/2 "tr"[Sigma^(-1) (X - M)(X - M)']), quad Sigma > O. $)
  令 $S = X X'$，则 $S$ 为非中心 Wishart 矩阵。导出 $S$ 的密度并证明此密度（记为 $f_s (S)$）为
  #ceq($ f_s (S) = 1/(Gamma_m (n/2) |2 Sigma|^(n/2)) |S|^(n/2 - (m + 1)/2) e^(-"tr"(1/2 "tr"(Sigma^(-1) S))) times {}_0 F_1 (; n/2; 1/2 Sigma^(-1) S), $)
  其中非中心参数为 $1/2 M M' Sigma^(-1)$，${}_0 F_1$ 是矩阵变量的 Bessel 函数。],
  [证明习题 6.13 中指定的非中心 Wishart 矩阵 $S$ 的行列式的 $h$ 阶矩由
  #ceq($ EE[|S|^h] = (Gamma_m (h + n/2))/(Gamma_m (n/2)) |2 Sigma|^h e^(-"tr"(Omega)) {}_1 F_1 (h + n/2; n/2; Omega) $)
  给出，其中 ${}_1 F_1$ 是矩阵变量的超几何函数，$Omega$ 是习题 6.13 中定义的非中心参数。],
  [在 (6.3.10) 式中令 $v = lambda^(2/n)$，证明在原假设 $H_o$ 下 $v$ 分布为参数是 $((n - 1)/2, 1/2)$ 的实标量 1 型 beta 变量，且 $(n A' overline(X) overline(X)' A)/(A' S A)$ 分布为参数是 $(1/2, (n - 1)/2)$ 的实标量 2 型 beta 变量。],
  [证明对任意 $h$，(6.3.10) 式中指定的检验统计量 $lambda$ 的 $h$ 阶零矩为
  #ceq($ EE[lambda^h | H_o] = frac(Gamma((n - 1)/2 + n h/2), Gamma((n - 1)/2)) frac(Gamma(n/2), Gamma(n/2 + n h/2)), quad "Re"(h) > -(n - 1)/n. $)],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[T. W. Anderson (2003): *An Introduction to Multivariate Statistical Analysis*, Third Edition, Wiley, New York.]
  #refitem(2)[A. W. Davis (1971): Percentile approximations for a class of likelihood ratio criteria, *Biometrika*, 58, 349–356.]
  #refitem(3)[A. W. Davis and J. B. Field (1971): Tables of some multivariate test criteria, Technical Report No. 32, Division of Mathematical Statistics, CSIRO, Canberra, Australia.]
  #refitem(4)[B. P. Korin (1968): On the distribution of a statistic used for testing a covariance matrix, *Biometrika*, 55, 171–178.]
  #refitem(5)[A. M. Mathai (1970a): An expansion of Meijer's G-function in the logarithmic case with applications, *Mathematische Nachrichten*, 48, 129–139.]
  #refitem(6)[A. M. Mathai (1970b): The exact distribution of Bartlett's criterion, *Publ. L'ISUP*, Paris, 19, 1–15.]
  #refitem(7)[A. M. Mathai (1971): On the distribution of the likelihood ratio criterion for testing linear hypotheses on regression coefficients, *Annals of the Institute of Statistical Mathematics*, 23, 181–197.]
  #refitem(8)[A. M. Mathai (1972a): The exact distribution of three tests associated with Wilks' concept of generalized variance, *Sankhya Series A*, 34, 161–170.]
  #refitem(9)[A. M. Mathai (1972b): The exact non-central distribution of the generalized variance, *Annals of the Institute of Statistical Mathematics*, 24, 53–65.]
  #refitem(10)[A. M. Mathai (1973): A review of the various methods of obtaining the exact distributions of multivariate test criteria, *Sankhya Series A*, 35, 39–60.]
  #refitem(11)[A. M. Mathai (1977): A short note on the non-null distribution for the problem of sphericity, *Sankhya Series B*, 39, 102.]
  #refitem(12)[A. M. Mathai (1978): On the non-null distribution of Wilks' $L_(m v c)$, *Sankhya Series B*, 40, 43–48.]
  #refitem(13)[A. M. Mathai (1979a): The exact distribution and the exact percentage points for testing equality of variances in independent normal population, *Journal of Statistical Computations and Simulation*, 9, 169–182.]
  #refitem(14)[A. M. Mathai (1979): On the non-null distributions of test statistics connected with exponential populations, *Communications in Statistics (Theory & Methods)*, 8(1), 47–55.]
  #refitem(15)[A. M. Mathai (1982): On a conjecture in geometric probability regarding asymptotic normality of a random simplex, *Annals of Probability*, 10, 247–251.]
  #refitem(16)[A. M. Mathai (1984): On multi-sample sphericity (in Russian), *Investigations in Statistics (Russian)*, Tom 136, 153–161.]
  #refitem(17)[A. M. Mathai (1985): Exact and asymptotic procedures in the distribution of multivariate test statistic, In *Statistical Theory and Data Analysis*, K. Matusita Editor, North-Holland, pp. 381–418.]
  #refitem(18)[A. M. Mathai (1986): Hypothesis of multisample sphericity, *Journal of Mathematical Sciences*, 33(1), 792–796.]
  #refitem(19)[A. M. Mathai (1993): *A Handbook of Generalized Special Functions for Statistical and Physical Sciences*, Oxford University Press, Oxford.]
  #refitem(20)[A. M. Mathai and H. J. Haubold (2017): *Probability and Statistics: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(21)[A. M. Mathai and R. S. Katiyar (1979a): Exact percentage points for testing independence, *Biometrika*, 66, 353–356.]
  #refitem(22)[A. M. Mathai and R. S. Katiyar (1979b): The distribution and the exact percentage points for Wilks' $L_(m v c)$ criterion, *Annals of the Institute of Statistical Mathematics*, 31, 215–224.]
  #refitem(23)[A. M. Mathai and R. S. Katiyar (1980): Exact percentage points for three tests associated with exponential populations, *Sankhya Series B*, 42, 333–341.]
  #refitem(24)[A. M. Mathai and P. N. Rathie (1970): The exact distribution of Votaw's criterion, *Annals of the Institute of Statistical Mathematics*, 22, 89–116.]
  #refitem(25)[A. M. Mathai and P. N. Rathie (1971): Exact distribution of Wilks' criterion, *The Annals of Mathematical Statistics*, 42, 1010–1019.]
  #refitem(26)[A. M. Mathai and R. K. Saxena (1973): *Generalized Hypergeometric Functions with Applications in Statistics and Physical Sciences*, Springer-Verlag, Lecture Notes No. 348, Heidelberg and New York.]
  #refitem(27)[A. M. Mathai and R. K. Saxena (1978): *The H-function with Applications in Statistics and Other Disciplines*, Wiley Halsted, New York and Wiley Eastern, New Delhi.]
  #refitem(28)[A. M. Mathai, R. K. Saxena and H. J. Haubold (2010): *The H-function: Theory and Applications*, Springer, New York.]
  #refitem(29)[B. N. Nagarsenker and K. C. S. Pillai (1973): The distribution of the sphericity test criterion, *Journal of Multivariate Analysis*, 3, 226–235.]
  #refitem(30)[N. Sugiura and H. Nagao (1968): Unbiasedness of some test criteria for the equality of one or two covariance matrices, *Annals of Mathematical Statistics*, 39, 1686–1692.]
]
