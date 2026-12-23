#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.1　引言]

假定读者熟悉对实标量正态密度或相互独立的实标量正态密度的参数进行统计假设检验的概念。尚不熟悉或需要复习的读者可参考教材：Mathai 与 Haubold (2017) 的基础“概率与统计”[De Gruyter, Germany, 2017，免费下载]。起初，我们只对单个或多个实多元 Gaussian（正态）分布的参数检验使用似然比准则。我们的全部检验都基于来自 $p$ 元非奇异 Gaussian 分布的容量 $n$ 简单随机样本，也就是说，当涉及单个实 Gaussian 总体时，构成样本的 $p times 1$ 向量 $X_1, dots, X_n$ 是 iid（独立同分布）的，$X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$。每一节也会提及复 Gaussian 情形相应的检验准则。

本章沿用如下记号。小写字母如 $x, y$ 表示实标量数学变量或随机变量；数学变量与随机变量不加区分。大写字母如 $X, Y$ 表示实向量/矩阵变量，无论其为数学变量还是随机变量。字母上加波浪号，如 $tilde(x), tilde(y), tilde(X)$ 与 $tilde(Y)$，表示变量处于复域。除非需要强调所涉矩阵是复域矩阵，常矩阵不加波浪号。其余记号与前面各章相同。

首先考虑关于 $p$ 元实 Gaussian 总体参数的若干假设检验问题。只使用似然比准则，也称 $lambda$ 准则。设 $L$ 表示容量 $n$ 简单随机样本 $X_1, dots, X_n$ 的联合密度，其中 $X_j$ iid $N_p (mu, Sigma)$，$Sigma > O$。则如前所建立，
#eqn("6.1.1", $ L = product_(j=1)^n e^(-1/2 (X_j - mu)' Sigma^(-1) (X_j - mu))/((2 pi)^(p/2) |Sigma|^(1/2)) = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1) (overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)), $)
其中 $S = sum_(j=1)^n (X_j - overline(X)) (X_j - overline(X))'$ 为样本乘积和矩阵，$overline(X) = 1/n (X_1 + dots.c + X_n)$ 为样本平均，$n$ 为样本容量。我们还已经确定 $mu$ 与 $Sigma$ 的极大似然估计（MLE）为 $hat(mu) = overline(X)$ 与 $hat(Sigma) = 1/n S$，后者即样本协方差矩阵。考虑参数空间
#ceq($ {(mu, Sigma) | Sigma > O, mu = (mu_1, dots, mu_p), -infinity < mu_j < infinity, j = 1, dots, p}. $)
$L$ 在整个参数空间中的最大值由将参数的 MLE 代入 $L$ 得到；由于 $(overline(X) - hat(mu)) = (overline(X) - overline(X)) = O$ 且 $"tr"(hat(Sigma)^(-1) S) = "tr"(n I_p) = n p$，
#eqn("6.1.2", $ max L = e^(-n p/2)/((2 pi)^(n p/2) |1/n S|^(n/2)) = (e^(-n p/2) n^(n p/2))/((2 pi)^(n p/2) |S|^(n/2)). $)
在关于 $mu$ 或 $Sigma$ 的任一给定假设下，参数空间缩减为子空间 $omega subset Omega$（$Omega$ 表示整个参数空间）。例如，若 $H_o : mu = mu_o$，其中 $mu_o$ 是给定向量，则该原假设下的参数空间缩减为 $omega = {(mu, Sigma) | mu = mu_o, Sigma > O} subset Omega$。“原假设”是一个技术术语，用来指正在被检验的假设。用以检验原假设的备择假设通常记为 $H_1$。若 $mu = mu_o$ 指定了 $H_o$，则自然的备择假设为 $H_1 : mu != mu_o$。考虑 $H_o$ 下似然函数的最大值时，可能发生两种情形之一：整体最大值可能出现在 $omega$ 中，也可能在 $omega$ 之外但在 $Omega$ 之内达到。如果原假设 $H_o$ 实际为真，则 $omega$ 与 $Omega$ 重合，$omega$ 中与 $Omega$ 中的最大值一致。若有多个局部最大值，则取整体最大值或上确界。$lambda$ 准则定义如下：
#eqn("6.1.3", $ lambda = frac(sup_omega L, sup_Omega L), quad 0 < lambda <= 1. $)
若原假设为真，则 $lambda = 1$。因此，在检验情形下，$lambda$ 的观测值接近 0 表明原假设 $H_o$ 不正确，应当拒绝。于是，似然比检验的检验准则是“当 $0 < lambda <= lambda_o$ 时拒绝 $H_o$”，即对 $lambda$ 的小值拒绝，使得在 $H_o$ 下该区间上的覆盖概率等于显著性水平 $alpha$ 或在 $H_o$ 为真时拒绝 $H_o$ 的概率，即对预先给定的 $alpha$，$P r{0 < lambda <= lambda_o | H_o} = alpha$；$alpha$ 也称为临界域的大小或第一类错误的大小。然而，在 $H_o$ 并不为真或在备择假设 $H_1$ 为真时拒绝 $H_o$ 是正确决策，其概率称为检验的功效，记作 $1 - beta$，其中 $beta$ 是犯第二类错误的概率，即在 $H_o$ 不为真时未拒绝 $H_o$ 的错误概率。因此有
#eqn("6.1.4", $ P r{0 < lambda <= lambda_o | H_o} = alpha, quad P r{0 < lambda <= lambda_o | H_1} = 1 - beta. $)
当预先给定 $alpha = 0.05$ 时，我们允许在 $H_o$ 实际为真时拒绝 $H_o$ 的错误概率有 5% 的容限，并称在 5% 显著性水平下进行检验。通常取 $alpha = 0.05$ 或 $0.01$。也可以在检验时让 $alpha$ 变化并计算所谓的 $p$ 值。这就是似然比检验的基本原理，所得检验准则称为 $lambda$ 准则。

在复情形中，在 $lambda$ 与 $L$ 上方加波浪号，(6.1.3) 与 (6.1.4) 本质上保持不变：
#eqn("6.1a.1", $ tilde(lambda) = frac(sup_omega tilde(L), sup_Omega tilde(L)), quad 0 < |tilde(lambda)| <= 1, $)
以及
#eqn("6.1a.2", $ P r{0 < |tilde(lambda)| <= lambda_o | H_o} = alpha, quad P r{0 < |tilde(lambda)| <= lambda_o | H_1} = 1 - beta, $)
其中 $alpha$ 为检验的大小或显著性水平，$1 - beta$ 为检验的功效。

#heading(level: 2, outlined: true, bookmarked: true)[6.2　$Sigma$ 已知时检验 $H_o : mu = mu_0$（给定）：实 $N_p (mu, Sigma)$ 情形]

当 $Sigma$ 已知时，唯一需要估计的参数是 $mu$，其 MLE 为 $overline(X)$。因此整体最大值如下：
#eqn("6.2.1", $ sup_Omega L = e^(-1/2 "tr"(Sigma^(-1) S))/((2 pi)^(n p/2) |Sigma|^(n/2)). $)
在这种情况下，$mu$ 在原假设 $H_o$ 下也已指定，因而没有需要估计的参数。因此，
#eqn("6.2.2", $ sup_omega L = e^(-1/2 sum_(j=1)^n (X_j - mu_o)' Sigma^(-1) (X_j - mu_o))/((2 pi)^(n p/2) |Sigma|^(n/2)) = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o))/((2 pi)^(n p/2) |Sigma|^(n/2)). $)
于是
#eqn("6.2.3", $ lambda = frac(sup_omega L, sup_Omega L) = e^(-n/2 (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o)), $)
且 $lambda$ 的小值对应于 $n/2 (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o)$ 的大值。当 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$ 时，已经建立 $overline(X) ~ N_p (mu, 1/n Sigma)$，$Sigma > O$。此外，$n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o)$ 正是 $H_o$ 下 $p$ 元实正态密度的指数，已经证明它服从自由度为 $p$ 的实卡方分布，即
#ceq($ n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o) ~ chi_p^2. $)
因此检验准则为
#eqn("6.2.4", $ "拒绝" H_o "，若" n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o) >= chi_(p, alpha)^2, quad P r{chi_p^2 >= chi_(p, alpha)^2} = alpha. $)
在备择假设下，检验统计量的分布是自由度为 $p$、非中心参数为 $lambda = n/2 (mu - mu_o)' Sigma^(-1) (mu - mu_o)$ 的非中心卡方分布。

#exmp("6.2.1")[例如，假设我们有来自三元正态分布总体、容量为 5 的样本，并取显著性水平 $alpha = 0.05$。设原假设指定的假设均值向量 $mu_o$、已知协方差矩阵 $Sigma$ 以及五个观测向量 $X_1, dots, X_5$ 如下：
#ceq($ mu_o = vec(1, 0, -1), quad Sigma = mat(2, 0, 0; 0, 1, 1; 0, 1, 2) => Sigma^(-1) = mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1), $)
#ceq($ X_1 = vec(1, 0, 1), quad X_2 = vec(2, -1, 4), quad X_3 = vec(0, -1, -2), quad X_4 = vec(2, 4, 1), quad X_5 = vec(4, 2, -1), $)
$Sigma$ 的逆是通过初等变换计算的。样本平均 $overline(X) = 1/5 (X_1 + dots.c + X_5)$ 为
#ceq($ overline(X) = 1/5 (vec(1, 0, 1) + vec(2, -1, 4) + vec(0, -1, -2) + vec(2, 4, 1) + vec(4, 2, -1)) = vec(9/5, 4/5, 3/5), $)
并且
#ceq($ overline(X) - mu_o = vec(9/5, 4/5, 3/5) - vec(1, 0, -1) = 1/5 vec(4, 4, 8). $)
为检验 $H_o$，需要计算如下检验统计量：
#ceq($ n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o) = 5/25 mat(4, 4, 8) mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1) vec(4, 4, 8) = 40/5 = 8. $)
按我们的准则，若 $8 >= chi_(p, alpha)^2$ 则应拒绝 $H_o$。由于 $chi_(p, alpha)^2 = chi_(3, 0.05)^2 = 7.81$，此临界值可从卡方表查得，因此在指定显著性水平下应拒绝 $H_o : mu = mu_o$。此外，本情形下 $p$ 值为 $P r{chi_3^2 >= 8} approx 0.035$，可通过卡方表给出的百分位数插值或使用 R 等统计软件求得。]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.1　配对变量与线性函数]

设 $Y_1, dots, Y_k$ 为 $p times 1$ 向量，各自具有未知的 $p$ 元分布。然而假设某个线性函数 $X = a_1 Y_1 + dots.c + a_k Y_k$ 已知服从 $p$ 元实 Gaussian 分布，均值向量 $EE[X] = mu$，协方差矩阵 $"Cov"(X) = Sigma$，$Sigma > O$，即 $X = a_1 Y_1 + dots.c + a_k Y_k ~ N_p (mu, Sigma)$，$Sigma > O$，其中 $a_1, dots, a_k$ 为固定已知的标量常数。这种类型的一个例子是 $X = Y_1 - Y_2$，其中 $Y_1$ 由对 $p$ 个属性在使这些属性经历某过程（例如给病人服药）之前的测量组成，$Y_2$ 由该过程完成后对同样属性的测量组成。我们希望研究差值 $Y_1 - Y_2$ 以考察该过程对这些特征的影响。如果合理假设差值 $X = Y_1 - Y_2$ 为 $N_p (mu, Sigma)$，$Sigma > O$，则可以检验关于 $EE[X] = mu$ 的假设。当 $Sigma$ 已知时，一般问题归结为 6.2 节所讨论的问题。假设我们对 $Y_1, dots, Y_k$ 有 iid 变量，则可计算相应的 $X$ 值，从而产生关于 $X$ 的 iid 变量，即来自 $X = a_1 Y_1 + dots.c + a_k Y_k$ 的容量 $n$ 简单随机样本。因此，当 $Sigma$ 已知时，令 $u = n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o) ~ chi_p^2$，其中 $overline(X)$ 表示样本平均，则在显著性水平 $alpha$ 下检验如下进行：
#eqn("6.2.5", $ "拒绝" H_o : mu = mu_o "（给定），当" u >= chi_(p, alpha)^2, quad P r{chi_p^2 >= chi_(p, alpha)^2} = alpha, $)
检验统计量 $u$ 的非零分布为非中心卡方分布。

#exmp("6.2.2")[对三个变量 $x_1 =$ 收缩压、$x_2 =$ 舒张压与 $x_3 =$ 体重在给药以降低全部这三个（$p = 3$）变量后进行监测。假设随机选取 $n = 5$ 名个体，给药一周。给药前后对三个变量各获得如下五对观测值：
#ceq($ mat(150\,140, 180\,150, 160\,160, 140\,138, 130\,128; 90\,90, 95\,90, 85\,80, 85\,90, 85\,85; 70\,68, 75\,70, 70\,65, 70\,71, 75\,74). $)
令 $X$ 表示差值，即 $X$ 等于给药前读数减去药效发挥后的读数。于是 $X$ 的观测向量为
#ceq($ X_1 = vec(150 - 140, 90 - 90, 70 - 68) = vec(10, 0, 2), quad X_2 = vec(30, 5, 5), quad X_3 = vec(0, 5, 5), quad X_4 = vec(2, -5, -1), quad X_5 = vec(2, 0, 1). $)
此时 $X_1, dots, X_5$ 是 iid 变量的观测。我们将假设这些 iid 变量来自分布为 $N_3 (mu, Sigma)$，$Sigma > O$ 的总体，其中 $Sigma$ 已知。设样本平均 $overline(X) = 1/5 (X_1 + dots.c + X_5)$、原假设 $H_o : mu = mu_o$ 指定的假设均值向量以及已知协方差矩阵 $Sigma$ 如下：
#ceq($ overline(X) = 1/5 vec(44, 5, 12), quad mu_o = vec(8, 0, 2), quad Sigma = mat(2, 0, 0; 0, 1, 1; 0, 1, 2) => Sigma^(-1) = mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1). $)
我们来计算检验假设 $H_o : mu = mu_o$ 所需的 $overline(X) - mu_o$ 与 $n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o)$：
#ceq($ overline(X) - mu_o = 1/5 vec(44, 5, 12) - vec(8, 0, 2) = 1/5 vec(4, 5, 2), $)
#ceq($ n (overline(X) - mu_o)' Sigma^(-1) (overline(X) - mu_o) = 5/25 mat(4, 5, 2) mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1) vec(4, 5, 2) = 8.4. $)
在显著性水平 $alpha = 0.05$ 下检验 $H_o$。卡方表中可查得临界值 $chi_(p, alpha)^2 = chi_(3, 0.05)^2 = 7.81$。按我们的准则，若 $8.4 >= chi_(p, alpha)^2$ 则拒绝 $H_o$；由于 $8.4 > 7.81$，我们拒绝 $H_o$。此情形下的 $p$ 值为 $P r{chi_p^2 >= 8.4} = P r{chi_3^2 >= 8.4} approx 0.04$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.2　独立 Gaussian 总体]

设 $Y_j ~ N_p (mu^((j)), Sigma_j)$，$Sigma_j > O$，$j = 1, dots, k$，且这 $k$ 个总体相互独立。假设对每个 $j = 1, dots, k$ 都有来自 $Y_j$ 的容量 $n_j$ 简单随机样本；则这些样本可由 $p$ 元向量 $Y_(j q)$，$q = 1, dots, n_j$ 表示，对固定的 $j$，它们 iid 如 $Y_(j 1)$。考虑给定的线性函数 $X = a_1 Y_1 + dots.c + a_k Y_k$，其中 $X$ 为 $p times 1$，且 $Y_j$ 按给定次序选取。令 $U = a_1 overline(Y)_1 + dots.c + a_k overline(Y)_k$，其中 $overline(Y)_j = 1/n_j sum_(q=1)^(n_j) Y_(j q)$，$j = 1, dots, k$。则 $EE[U] = a_1 mu^((1)) + dots.c + a_k mu^((k)) = mu$（记），其中 $a_1, dots, a_k$ 为给定实标量常数。$U$ 的协方差矩阵为 $"Cov"(U) = (a_1^2)/n_1 Sigma_1 + dots.c + (a_k^2)/n_k Sigma_k = (a^2)/n Sigma$（记），其中 $n$ 是一个符号。考虑当 $Sigma$ 已知，或当 $a_j, Sigma_j$，$j = 1, dots, k$ 已知时检验关于 $mu$ 的假设的问题。设 $H_o : mu = mu_o$（给定），其含义是当 $Sigma$ 已知时 $mu^((j))$ 对 $j = 1, dots, k$ 为已知向量。则在 $H_o$ 下所有参数均已知，标准化后的 $U$ 可观测，检验统计量为
#eqn("6.2.6", $ sum_(j=1)^k (a_j n_j (overline(Y)_1 - mu^((j)))' Sigma_j^(-1) (overline(Y)_j - mu^((j))) ~ sum_(j=1)^k a_j chi_(p j)^(2(j)), $)
其中 $chi_(p j)^(2(j))$，$j = 1, dots, k$，表示相互独立的卡方随机变量，每个自由度为 $p$。然而由于这是独立卡方变量的线性函数，即使零分布也很复杂。因此只考察两个独立总体的情形。

考虑两个共享公共协方差矩阵 $Sigma$（已知）的独立正态总体中检验假设 $mu_1 - mu_2 = delta$（给定向量）的问题。则 $U = overline(Y)_1 - overline(Y)_2$，在 $H_o$ 下 $EE[U] = mu_1 - mu_2 = delta$（给定），$"Cov"(U) = (1/n_1 + 1/n_2) Sigma = (n_1 + n_2)/(n_1 n_2) Sigma$，检验统计量记为 $v$，为
#eqn("6.2.7", $ v = (n_1 n_2)/(n_1 + n_2) (U - delta)' Sigma^(-1) (U - delta) = (n_1 n_2)/(n_1 + n_2) (overline(Y)_1 - overline(Y)_2 - delta)' Sigma^(-1) (overline(Y)_1 - overline(Y)_2 - delta) ~ chi_p^2. $)
所得检验准则为
#eqn("6.2.8", $ "若" v "的观测值" >= chi_(p, alpha)^2 "则拒绝" H_o, quad P r{chi_p^2 >= chi_(p, alpha)^2} = alpha. $)

#exmp("6.2.3")[设 $Y_1 ~ N_3 (mu^((1)), Sigma)$ 与 $Y_2 ~ N_3 (mu^((2)), Sigma)$ 表示两个独立分布的正态总体，具有已知的公共协方差矩阵 $Sigma$。原假设为 $H_o : mu^((1)) - mu^((2)) = delta$，其中 $delta$ 给定。将 $Y_1$ 与 $Y_2$ 的观测向量分别记为 $Y_(1 j)$，$j = 1, dots, n_1$ 与 $Y_(2 j)$，$j = 1, dots, n_2$，并设样本容量 $n_1 = 4$ 与 $n_2 = 5$。这些观测向量为
#ceq($ Y_(11) = vec(2, 1, 5), quad Y_(12) = vec(5, 5, 3), quad Y_(13) = vec(7, 8, 7), quad Y_(14) = vec(8, 10, 12), $)
#ceq($ Y_(21) = vec(2, 1, 3), quad Y_(22) = vec(4, 3, 2), quad Y_(23) = vec(7, 10, 8), quad Y_(24) = vec(6, 5, 6), quad Y_(25) = vec(1, 1, 2), $)
公共协方差矩阵 $Sigma$ 为
#ceq($ Sigma = mat(2, 0, 0; 0, 1, 1; 0, 1, 2) => Sigma^(-1) = mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1). $)
设 $H_o : mu^((1)) - mu^((2)) = delta$ 下的假设向量为 $delta = (1, 1, 2)'$。为检验该原假设，需要计算如下量：
#ceq($ overline(Y)_1 = 1/n_1 (Y_(11) + dots.c + Y_(1 n_1)) = 1/4 (Y_(11) + Y_(12) + Y_(13) + Y_(14)), $)
#ceq($ overline(Y)_2 = 1/n_2 (Y_(21) + dots.c + Y_(2 n_2)) = 1/5 (Y_(21) + dots.c + Y_(25)), $)
#ceq($ U = overline(Y)_1 - overline(Y)_2, quad v = (n_1 n_2)/(n_1 + n_2) (U - delta)' Sigma^(-1) (U - delta). $)
计算结果为
#ceq($ overline(Y)_1 = 1/4 (vec(2, 1, 5) + vec(5, 5, 3) + vec(7, 8, 7) + vec(8, 10, 12)) = vec(22, 24, 27)/4, $)
#ceq($ overline(Y)_2 = 1/5 (vec(2, 1, 3) + vec(4, 3, 2) + vec(7, 10, 8) + vec(6, 5, 6) + vec(1, 1, 2)) = 1/5 vec(20, 20, 21), $)
#ceq($ U = overline(Y)_1 - overline(Y)_2 = 1/4 vec(22, 24, 27) - 1/5 vec(20, 20, 21) = vec(1.50, 2.00, 2.55). $)
于是
#ceq($ U - delta = vec(1.50, 2.00, 2.55) - vec(1, 1, 2) = vec(0.50, 1.00, 0.55), $)
#ceq($ v &= (n_1 n_2)/(n_1 + n_2) (U - delta)' Sigma^(-1) (U - delta) \
    &= ((4)(5))/9 mat(0.50, 1.00, 0.55) mat(1/2, 0, 0; 0, 2, -1; 0, -1, 1) vec(0.50, 1.00, 0.55) \
    &= 1.3275 times (0.25 + 1.00 + 0.55)^2 \
    &= 2.95. $)
在显著性水平 $alpha = 0.05$ 下检验 $H_o$。卡方表中可查得的临界值为 $chi_(p, alpha)^2 = chi_(3, 0.05)^2 = 7.81$。按我们的准则，若 $2.95 >= chi_(p, alpha)^2$ 则拒绝 $H_o$；然而由于 $2.95 < 7.81$，不能拒绝 $H_o$。此情形下的 $p$ 值为 $P r{chi_p^2 >= 2.95} = P r{chi_3^2 >= 2.95} approx 0.096$，可通过插值确定。]
