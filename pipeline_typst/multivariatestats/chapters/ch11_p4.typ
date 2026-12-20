#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[11.6　假设检验]

与本主题相关的通常检验是评估可识别性，即检验假设 $H_0$：总体协方差矩阵 $Sigma > O$ 可表示为 $Sigma = Lambda Phi Lambda' + Psi$，其中 $Phi = I$，$Lambda' Psi^(-1) Lambda$ 为对角元为正的对角矩阵，$Psi > O$ 为对角矩阵，$Lambda = (lambda_(i j))$ 为 $p times r$（$r <= p$）满秩 $r$ 矩阵，其元素为因子载荷。也就是说，
#eqn("11.6.1", $ H_0: Sigma = Lambda Lambda' + Psi. $)
在此情形下，假设 $H_0$ 的一个关键方面是确定“模型是否拟合”，其中必须指定个数 $r$，因为其他量——样本量 $n$ 与观测向量的阶数 $p$——是预先给定的。因此，“模型拟合”意指：对给定的 $r$，$Sigma$ 可表为 $Sigma = Psi + Lambda Lambda'$ 的形式，并且满足识别条件。所假设的模型具有表示：$X = M + Lambda F + cal(E)$，其中 $X' = (x_1, dots, x_p)$ 表示在 $p$ 个测验或 $p$ 组测验上的观测分数 $p times 1$ 向量，$M$ 为一般效应 $p times 1$ 向量，$F$ 为未知因子的 $r times 1$ 向量，$Lambda = (lambda_(i j))$ 为未知因子载荷 $p times r$ 矩阵，$cal(E)$ 为 $p times 1$ 误差向量。当 $cal(E)$ 与 $F$ 不相关时，$X$ 的协方差矩阵为
#ceq($ Sigma = Lambda Phi Lambda' + Psi, $)
其中 $Phi = "Cov"(F) > O$，$Psi = "Cov"(cal(E)) > O$，$Phi$ 为 $r times r$，$Psi$ 为 $p times p$ 对角矩阵。来自 $X$ 的简单随机样本指独立同分布（iid）$p times 1$ 向量 $X_j = (x_(1 j), x_(2 j), dots, x_(p j))'$，$j = 1, dots, n$ 的样本，$n$ 表示样本量。样本乘积和矩阵或“校正”样本平方和与交叉乘积矩阵为 $S = (s_(i j))$，$s_(i j) = sum_(k=1)^n (x_(i k) - overline(x)_i)(x_(j k) - overline(x)_j)$，其中例如 $X = [X_1, dots, X_n]$ 第 $i$ 行所含 $x_i$ 的平均 $overline(x)_i$ 为 $overline(x)_i = sum_(k=1)^n x_(i k) / n$。若 $cal(E)$ 与 $F$ 独立正态分布，则似然比准则或 $lambda$ 准则为
#eqn("11.6.2", $ lambda = (max_(H_0) L)/(max L) = (|hat(Sigma)|^(n/2))/(|hat(Lambda) hat(Lambda)' + hat(Psi)|^(n/2)) => w = lambda^(2/n) = (|hat(Sigma)|)/(|hat(Lambda) hat(Lambda)' + hat(Psi)|), $)
其中 $hat(Sigma) = 1/n S$，$H_0$ 下的协方差矩阵 $Sigma = Lambda Lambda' + Psi$，$Phi = "Cov"(F)$ 假设为单位矩阵，$r times r$ 矩阵 $Lambda' Psi^(-1) Lambda = "diag"(delta_1' delta_1, dots, delta_r' delta_r)$ 具有正对角元 $delta_j' delta_j$，$j = 1, dots, r$。参见第 11.4.2 节，有
#eqn("11.6.3", $ |Lambda Lambda' + Psi| = |Psi| |Lambda' Psi^(-1) Lambda + I| $)
且 $1 + delta_j' delta_j = 1 + Lambda_j' Psi^(-1) Lambda_j = 1 + Lambda_j' Theta^2 Lambda_j$，其中 $delta_j = Psi^(-1/2) Lambda_j = Theta Lambda_j$，$Lambda_j$ 为 $Lambda$ 的第 $j$ 列（$j = 1, dots, r$）。(11.5.8) 中已证明 $delta_j$ 是样本相关矩阵 $R$ 的特征向量，且
#ceq($ product_(j=1)^r (1 + delta_j' delta_j) = |Lambda' Psi^(-1) Lambda + I|. $)
然而，根据 (11.5.8) 之后的讨论，$R$ 的一个特征值具有形式
#ceq($ nu_j = (1 + delta_j' delta_j)/(1 + c), quad j = 1, dots, r. $)
设 $nu_1, dots, nu_p$ 为 $R$ 的特征值，其中最大的 $r$ 个为 $nu_1, dots, nu_r$。又由 (11.5.8) 可得 $hat(Theta)^2 = n(1 + c) "diag"(1/s_(11), dots, 1/s_(p p))$，其中 $Theta = Psi^(-1/2)$。因此，
#eqn("11.6.4", $ (|hat(Sigma)|)/(|hat(Psi)|) = |(hat(Theta) S hat(Theta))/n| = |(1 + c) R| = product_(j=1)^r (1 + c) nu_j (1 + 0)^(p - r) nu_(r+1) dots.c nu_p = product_(j=1)^r (1 + hat(delta)_j' hat(delta)_j) nu_(r+1) dots.c nu_p, $)
#ceq($ => (|1/n S|)/(|hat(Psi)| |hat(Lambda)' hat(Psi)^(-1) hat(Lambda) + I|) = ({product_(j=1)^r (1 + hat(delta)_j' hat(delta)_j)} nu_(r+1) dots.c nu_p)/({product_(j=1)^r (1 + hat(delta)_j' hat(delta)_j)}) = nu_(r+1) dots.c nu_p = w = lambda^(2/n). $)
因此，当乘积 $nu_(r+1) dots.c nu_p$（即样本相关矩阵 $R$ 最小的 $p - r$ 个特征值之积）较小时，我们拒绝原假设。为求临界点，需要特征值乘积 $nu_(r+1) dots.c nu_p$ 的原分布，而对一般 $p$ 该分布难以确定。如何解释拒绝“模型拟合”的原假设？由于在整个结构中起决定作用的是 $r$，我们实际上是在拒绝“给定 $r$ 就是对该观测有贡献的主要因子个数”的假设。因此，我们可寻找更大或更小的 $r$，保持结构不变并再次检验同一假设，直至假设不被拒绝。于是可假定最后阶段指定的 $r$ 是对观测有贡献的主要因子个数，或可断言：在特定 $r$ 下，有证据表明模型拟合。

现确定保证似然比准则 $lambda <= 1$ 的条件。在假设 $Lambda' Psi^(-1) Lambda$ 为对角矩阵时，决定方程 $Sigma = Lambda Lambda' + Psi$ 的左端有 $p(p + 1) / 2$ 个参数，而右端有 $p r + p - r(r - 1) / 2$ 个条件，其中 $r(r - 1) / 2$ 来自对角性条件。其差为
#eqn("11.6.5", $ (p(p + 1))/2 - p r + p - (r(r - 1))/2 = 1/2 [(p - r)^2 - (p + r)] equiv rho. $)
此 $rho$ 依赖于参数 $p, r$，而 $lambda$ 依赖于 $p, r, c$。因此，$lambda$ 未必 $<= 1$。为使 $lambda <= 1$，可将 $hat(delta)_j$ 乘以常数使 $c$ 接近 0，注意这总是可能的，因为 $hat(delta)_j$ 是 $R$ 的特征向量。选取常数 $m$ 并取新 $hat(delta)_j$ 为 $1/sqrt(m) delta_j$，可使 $c$ 接近 0 且 $lambda <= 1$，于是对 $lambda$ 较小值拒绝原假设就有意义。可能会出现“模型拟合”假设 $H_0$ 没有任何剩余参数可限制的情况。此时 (11.6.5) 中的量 $rho$ 可能 $<= 0$，在这种情况下假设没有意义，无法检验。

样本相关矩阵 $R$ 的密度在 Mathai (1997, p. 58) 的例 1.25 中给出。将该密度记作 $f(R)$，对母体 $N_p (mu, Sigma)$ 总体中的总体协方差矩阵 $Sigma$（$Sigma$ 为正定对角矩阵，如第 11.6 节所假设），其形式为
#eqn("11.6.6", $ f(R) = ([Gamma(m/2)]^p)/(Gamma_p (m/2)) |R|^(m/2 - (p + 1)/2), quad R > O, quad m = n - 1, quad n > p, $)
其他处为零，其中 $n$ 为样本量。

#heading(level: 3, outlined: true, bookmarked: true)[11.6.1　似然比统计量的渐近分布]

当样本量 $n$ 较大时，$-2 ln lambda$ 近似服从具有 $k$ 个自由度的卡方随机变量，其中 $lambda$ 为似然比准则，$k$ 为假设 $H_0$ 所限制的参数个数。只要样本量 $n$ 大且 $k >= 1$，该近似即成立。以 (11.6.5) 中定义的 $rho$，有
#eqn("11.6.7", $ k = rho = 1/2 [(p - r)^2 - (p + r)]. $)
然而，在示例中 $p - r = 1$ 且 $p + r = 5$，于是 $k = -2$。因此，即使样本量 $n$ 很大，该渐近结果也不适用。

#heading(level: 3, outlined: true, bookmarked: true)[11.6.2　如何确定主要因子的个数 $r$？]

在模型 $X_j = M + Lambda F + E_j$（$j = 1, dots, n$）下，总体协方差矩阵 $Sigma$ 的结构为
#eqn("11.6.8", $ Sigma = Lambda Phi Lambda' + Psi => Sigma = Lambda Lambda' + Psi quad "对" Phi = I, $)
其中假设 $E_j$ 与 $F$ 不相关，$Sigma = "Cov"(X_j) > O$ 为 $p times p$，$Phi = "Cov"(F) = I$（$r times r$ 单位矩阵），$Psi = "Cov"(E_j)$ 为 $p times p$ 对角矩阵，$Lambda = (lambda_(i j))$ 为满秩 $p times r$（$r <= p$）矩阵，其元素为因子载荷。在正交因子模型下 $Phi = I$。此外，为确保模型可识别，假设 $Lambda' Psi^(-1) Lambda$ 为对角矩阵。在开始任何数据分析之前，必须根据手头数据集为 $r$ 指定一个值以建立模型。因此，必须首先处理主要因子个数的初始设定问题。给定
#eqn("11.6.9", $ R = Lambda Lambda' + Psi $)
其中 $Lambda = (lambda_(i j))$ 为 $p times r$ 矩阵，$Psi$ 为 $p times p$ 对角矩阵，是否对全部 $lambda_(i j)$ 与 $psi_(j j)$ 存在可用 $R$ 的元素（若用 $S$ 则为 $S$ 的元素）表示的解？一般地
#eqn("11.6.10", $ R = lambda_1 U_1 U_1' + dots.c + lambda_p U_p U_p' $)
其中 $lambda_j$ 是 $R$ 的特征值，$U_j$ 是相应规范化特征向量。注意 $U_j U_j'$ 是 $p times p$，而 $U_j' U_j = 1$，$j = 1, dots, p$。若 $r = p$，则 (11.6.9) 总有解。取 $Psi = O$ 时，总可令 $R = B B'$ 对某 $p times p$ 矩阵 $B$ 成立，例如可通过三角分解实现。因此，相关的方面是 $r < p$ 以及 $Psi$ 的对角元（即 $psi_(j j)$）为正。那么能否用 $R$ 中的元素解出 (11.6.9) 中涉及的全部 $lambda_(i j)$ 与 $psi_(j j)$？答案是解存在，但仅当满足某些条件时存在。我们的目标是选择尽可能小的 $r$ 值，然后用 $R$ 的元素得到 (11.6.9) 的解。

分析可通过样本乘积和矩阵 $S$ 或样本相关矩阵 $R$ 进行。以下是选择 $r$ 以建立模型的一些准则。

(i)：计算 $R$（或 $S$）的全部特征值。若用样本相关矩阵 $R$，令 $r$ 为特征值 $>= 1$ 的个数。若用 $S$，则确定全部特征值，计算这些特征值的平均，并统计大于等于该平均的特征值个数，取该数为 $r$。

(2)：对 $R$（或 $S$）进行主成分分析。若用 $S$，确保计量单位不造成差异。计算这些主成分的方差，即 $R$（或 $S$）的特征值。令 $lambda_j$（$j = 1, dots, p$）表示这些特征值。计算比值
#ceq($ (lambda_1 + dots.c + lambda_m)/(lambda_1 + dots.c + lambda_p), quad m = 1, 2, dots, $)
并在数据总变异达到所需比例时停止，取该 $m$ 为 $r$。实施主成分方法时，因子载荷 $lambda_(i j)$ 与 $psi_(j j)$ 可如下估计：由 (11.6.10) 写
#ceq($ R = A + B, quad "with" quad A = sum_(j=1)^r lambda_j U_j U_j' quad "and" quad B = sum_(j=r+1)^p lambda_j U_j U_j', $)
其中 $A$ 可表为 $V V'$，$V = [sqrt(lambda_1) U_1, dots, sqrt(lambda_r) U_r]$。则取 $V$ 作为 $Lambda$ 的近似估计，或作为 $hat(Lambda)$。注意 $lambda_j > 0$，$j = 1, dots, p$。$lambda_j U_j U_j'$（$j = r + 1, dots, p$）第 $i$ 个对角元关于 $j$ 的和将给出 $psi_(i i)$ 的估计，$i = 1, dots, p$。这些估计也可如下得到：考虑 $sigma_(i i)$ 的估计，记作 $hat(sigma)_(i i)$，它等于 $A + B$ 中全部第 $i$ 个对角元之和；若用 $R$，它为 1；若分析中使用 $S$，则为 $hat(sigma)_(i i)$；于是 $hat(psi)_(i i) = hat(sigma)_(i i) - sum_(j=1)^r hat(lambda)_(i j)^2$，此时 $hat(psi)_(i i)$ 就是 $B$ 中第 $i$ 个对角元之和。

(iii)：考察样本相关矩阵 $R$ 中的各个相关系数，找出绝对值最大者。若最大者出现在 $(1,3)$ 与 $(2,3)$ 位置，则认为因子 $f_3$ 有影响。从 $r = 1$（因子 $f_3$）开始进行分析，然后评估 $hat(sigma)_(33)$ 所解释的总变异比例。若比例不理想，可继续取 $r = 2$。若 $(2,3)$ 位置的值绝对值大于 $(1,3)$ 位置的值，则 $f_2$ 可能是下一个显著因子。计算 $hat(sigma)_(33) + hat(sigma)_(22)$ 并确定其占总变异的比例。若所得模型被拒绝，则取 $r = 3$，如此继续，直到解释的总变异比例可接受。

(iv)：极大似然方法。采用此方法时，从预选的 $r$ 开始，检验包含 $r$ 个因子时模型拟合的假设。若假设被拒绝，则令有影响的因子个数为 $r - 1$ 或 $r + 1$，继续检验与判断，直到假设不被拒绝。最后的 $r$ 即取为对观测有贡献的主要因子个数。$r$ 的初始值可用 (i)、(ii) 或 (iii) 中所述方法之一确定。

#heading(level: 2, outlined: true, bookmarked: true)[习题]

#numlist((
  [对以下数据（矩阵的 6 列表示 6 个观测向量），验证 $r = 2$ 是否对数据给出良好拟合。所提出的模型是因子分析模型 $X = M + Lambda F + cal(E)$，$F' = (f_1, f_2)$，$Lambda$ 为 $3 times 2$ 且秩为 2，$"Cov"(cal(E)) = Psi$ 为对角矩阵，$"Cov"(F) = Phi = I$，$"Cov"(X) = Sigma > O$。数据集为
    #ceq($ mat(0, 1, -1, 0, 1, -1; 1, 1, 0, 2, 2, 0; -1, -1, 0, -1, -1, -2). $)],
  [对模型 $X = M + Lambda F + cal(E)$，条件如习题 11.1 所指定，依据以下数据验证 $r = 2$ 还是 $r = 3$ 的模型给出良好拟合，其中矩阵的列表示 5 个观测向量：
    #ceq($ mat(1, 0, -1, 1, 0; -1, 1, 1, 0, -1; 1, 0, 1, 2, 1; 1, 1, 2, 1, 0). $)],
  [对习题 11.1 进行主成分分析，评估 $r = 2$ 解释数据总变异的百分比。],
  [对习题 11.2 进行主成分分析，确定 $r = 2$ 与 $r = 3$ 分别解释数据总变异的百分比。],
  [尽管样本量不大，仍进行基于渐近卡方的检验，评估其中的两个检验是否与习题 11.1 和 11.2 的结论一致。],
  [第 11.3.1 节末给出了四个模型识别条件。分别针对 (i)：情形 (2)；(ii)：情形 (3)（自行选取 $B_1$）；(iii)：情形 (4)，推导 $lambda$ 准则。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[E. S. Allman, C. Matias and J. A. Rhodes (2009): Identifiability of parameters in latent structure models with many observed variables, *The Annals of Statistics*, 37, 3099–3132.]
  #refitem(2)[T. W. Anderson (2003): *An Introduction to Multivariate Statistical Analysis*, 3rd ed., Wiley-Interscience, New Jersey.]
  #refitem(3)[T. W. Anderson and H. Rubin (1956): Statistical inference in factor analysis, *Proc. 3rd Berkeley Symposium on Mathematical Statistics and Probability*, Vol. 5, 111–150.]
  #refitem(4)[Y. Chen, X. Li, and S. Zhang (2020): Structured latent factor analysis for large-scale data: identifiability, estimability, and their implications, *Journal of the American Statistical Association*, 115, 1756–1770.]
  #refitem(5)[M. Ihara and Y. Kano (1995): Identifiability of full, marginal, and conditional factor analysis models, *Statistics & Probability Letters*, 23, 343–350.]
  #refitem(6)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(7)[A. M. Mathai (2021): Factor analysis revisited, C.R. Rao, 100th Birth Anniversary Volume, *Statistical Theory and Practice*, https:/doi.org/10.1007/s42519-020-00160-1.]
  #refitem(8)[L. L. Wegge (1996): Local identifiability of the factor analysis and measurement error model parameter, *Journal of Econometrics*, 70, 351–382.]
]
