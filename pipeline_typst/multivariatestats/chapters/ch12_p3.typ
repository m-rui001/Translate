#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[12.6　分类的极大似然方法]

如前，令 $pi_1$ 为 $p$ 元实正态总体 $N_p (mu^((1)), Sigma)$，$Sigma > O$，从该总体抽取容量为 $n_1$ 的简单随机样本 $X_1^((1)), dots, X_(n_1)^((1))$；$pi_2: N_p (mu^((2)), Sigma)$，$Sigma > O$，抽取容量为 $n_2$ 的简单随机样本 $X_1^((2)), dots, X_(n_2)^((2))$。当前 $p$ 向量 $X$ 待分给 $pi_1$ 或 $pi_2$。令样本均值与样本乘积和矩阵分别为 $overline(X)^((1)), overline(X)^((2)), S_1, S_2$。则把 $X$ 分类到 $pi_1$ 或 $pi_2$ 的问题可表述为检验如下类型的假设：零假设为 $X$ 与 $X_1^((1)), dots, X_(n_1)^((1))$ 来自 $N_p (mu^((1)), Sigma)$、$X_1^((2)), dots, X_(n_2)^((2))$ 来自 $pi_2$；备择假设为 $X$ 与 $X_1^((2)), dots, X_(n_2)^((2))$ 来自 $N_p (mu^((2)), Sigma)$、$X_1^((1)), dots, X_(n_1)^((1))$ 来自 $N_p (mu^((1)), Sigma)$。令零假设与备择假设下的似然函数分别为 $L_0$ 与 $L_1$，其中
#ceq($ L_0 = {product_(j=1)^(n_1) (e^(-1/2 (X_j - mu^((1)))' Sigma^(-1) (X_j - mu^((1)))))/((2 pi)^(p/2) |Sigma|^(1/2))} (e^(-1/2 (X - mu^((1)))' Sigma^(-1) (X - mu^((1)))))/((2 pi)^(p/2) |Sigma|^(1/2)) times {product_(j=1)^(n_2) (e^(-1/2 (X_j - mu^((2)))' Sigma^(-1) (X_j - mu^((2)))))/((2 pi)^(p/2) |Sigma|^(1/2))}, $)
#ceq($ L_0 = e^(-1/2 rho_1)/((2 pi)^((n_1 + n_2 + 1)p/2) |Sigma|^((n_1 + n_2 + 1)/2)), quad rho_1 = nu + (X - mu^((1)))' Sigma^(-1) (X - mu^((1))), quad "(i)" $)
#ceq($ L_1 = e^(-1/2 rho_2)/((2 pi)^((n_1 + n_2 + 1)p/2) |Sigma|^((n_1 + n_2 + 1)/2)), quad rho_2 = nu + (X - mu^((2)))' Sigma^(-1) (X - mu^((2))), quad "(ii)" $)
其中
#ceq($ nu &= "tr"(Sigma^(-1) S_1) + n_1/2 (overline(X)^((1)) - mu^((1)))' Sigma^(-1) (overline(X)^((1)) - mu^((1))) + "tr"(Sigma^(-1) S_2) \
    &quad + n_2/2 (overline(X)^((2)) - mu^((2)))' Sigma^(-1) (overline(X)^((2)) - mu^((2))), quad "(iii)" $)
$S_1$ 与 $S_2$ 分别为来自样本 $X_1^((1)), dots, X_(n_1)^((1))$ 与 $X_1^((2)), dots, X_(n_2)^((2))$ 的样本乘积和矩阵。关于向量/矩阵导数与正态总体参数的极大似然估计（MLE），参阅第 1 章与第 3 章。由 (i) 得到的 MLE 如下（用帽子表示估计/估计量）：$L_0$ 下的 MLE 为
#ceq($ hat(mu)^((1)) = (n_1 overline(X)^((1)) + X)/(n_1 + 1), quad hat(mu)^((2)) = overline(X)^((2)), quad hat(Sigma) = (S_1 + S_2 + S_3^((1)))/(n_1 + n_2 + 1) equiv hat(Sigma)_1, $)
#eqn("12.6.1", $ S_3^((1)) &= (X - hat(mu)^((1)))(X - hat(mu)^((1)))' \
    &= (X - (n_1 overline(X)^((1)) + X)/(n_1 + 1))(X - (n_1 overline(X)^((1)) + X)/(n_1 + 1))' \
    &= (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))(X - overline(X)^((1)))', $)
注意到标量
#ceq($ (X - hat(mu)^((1)))' Sigma^(-1) (X - hat(mu)^((1))) = "tr"((X - hat(mu)^((1)))' Sigma^(-1) (X - hat(mu)^((1)))) = "tr"(Sigma^(-1) S_3^((1))). $)
把 MLE 代入 $L_0$，得到 $L_0$ 的最大值：
#eqn("12.6.2", $ max L_0 = (e^(-(n_1 + n_2 + 1)p/2))/((2 pi)^((n_1 + n_2 + 1)p/2) |hat(Sigma)_1|^((n_1 + n_2 + 1)/2)), quad hat(Sigma)_1 = (S_1 + S_2 + (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))(X - overline(X)^((1)))')/(n_1 + n_2 + 1). $)
在 $L_1$ 下，MLE 为
#eqn("12.6.3", $ hat(mu)^((2)) = (n_2 overline(X)^((2)) + X)/(n_2 + 1), quad hat(mu)^((1)) = overline(X)^((1)), quad hat(Sigma) = (S_1 + S_2 + S_3^((2)))/(n_1 + n_2 + 1) equiv hat(Sigma)_2, $)
#ceq($ S_3^((2)) = (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))(X - overline(X)^((2)))'. $)
因此，
#ceq($ max L_1 &= (e^(-(n_1 + n_2 + 1)p/2))/((2 pi)^((n_1 + n_2 + 1)p/2) |hat(Sigma)_2|^((n_1 + n_2 + 1)/2)), quad hat(Sigma)_2 \
    &= 1/(n_1 + n_2 + 1) [S_1 + S_2 + (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))(X - overline(X)^((2)))']. $)
于是
#eqn("12.6.4", $ lambda_1 = (max L_0)/(max L_1) = (|hat(Sigma)_2|/|hat(Sigma)_1|)^((n_1 + n_2 + 1)/2) => lambda_1^(2/(n_1 + n_2 + 1)) = z_1 = |hat(Sigma)_2|/|hat(Sigma)_1|, $)
故
#ceq($ z_1 = (|S_1 + S_2 + (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))(X - overline(X)^((2)))'|)/(|S_1 + S_2 + (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))(X - overline(X)^((1)))'|). $)
若 $z_1 >= 1$，则 $max L_0 >= max L_1$，意味着 $X$ 来自 $pi_1$ 的似然大于或等于 $X$ 源于 $pi_2$ 的似然。因此，若 $z_1 >= 1$ 可把 $X$ 分给 $pi_1$，若 $z_1 < 1$ 则分给 $pi_2$。换言之，
#ceq($ A_1: z_1 >= 1 quad "and" quad A_2: z_1 < 1. quad "(iv)" $)
令 $S = S_1 + S_2$，则 $z_1 >= 1 =>$
#ceq($ |S + (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))(X - overline(X)^((2)))'| >= |S + (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))(X - overline(X)^((1)))'|. quad "(v)" $)
可把最后这个不等式重新表示为更方便的形式。用两种方式展开如下分块行列式（$S$ 为 $p times p$，$Y$ 为 $p times 1$）：
#ceq($ abs(mat(S, -Y; Y', 1)) = |S + Y Y'| = |S| |1 + Y' S^(-1) Y| = |S| [1 + Y' S^(-1) Y], quad "(vi)" $)
注意到 $1 + Y' S^(-1) Y$ 为标量。因此 $z_1 >= 1$ 意味着
#ceq($ 1 + (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))' S^(-1) (X - overline(X)^((2))) >= 1 + (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))' S^(-1) (X - overline(X)^((1))). $)
即
#eqn("12.6.5", $ z_2 = (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))' S^(-1) (X - overline(X)^((2))) - (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))' S^(-1) (X - overline(X)^((1))) >= 0 => $)
#ceq($ z_3 &= (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))' (S/(n_1 + n_2 - 2))^(-1) (X - overline(X)^((2))) \
    &quad - (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))' (S/(n_1 + n_2 - 2))^(-1) (X - overline(X)^((1))) >= 0. $)
因此分类区域如下：
#ceq($ A_1: z_3 >= 0 quad "and" quad A_2: z_3 < 0. quad "(vii)" $)
于是当 $z_3 >= 0$ 时把 $X$ 分给 $pi_1$，当 $z_3 < 0$ 时分给 $pi_2$。当 $n_1$ 与 $n_2$ 较大时，会得到一些有趣结果。当 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时，有 $n_i/(n_i + 1) -> 1$（$i = 1, 2$），$overline(X)^((i)) -> mu^((i))$（$i = 1, 2$），且 $S/(n_1 + n_2 - 2) -> Sigma$。于是 $z_3$ 收敛到 $z_4$，其中
#ceq($ z_4 = 1/2 (X - mu^((2)))' Sigma^(-1) (X - mu^((2))) - (X - mu^((1)))' Sigma^(-1) (X - mu^((1))) >= 0 quad "(viii)" $)
#ceq($ => [X - 1/2 (mu^((1)) + mu^((2)))]' Sigma^(-1) (mu^((1)) - mu^((2))) >= 0 => u >= 0 $)
其中 $u$ 与 (12.5.7) 所指定的 $u$ 相同。因此有如下结果：

#thm("12.6.1")[设 $X_1^((1)), dots, X_(n_1)^((1))$ 为来自 $pi_1: N_p (mu^((1)), Sigma)$（$Sigma > O$）的容量为 $n_1$ 的简单随机样本，$X_1^((2)), dots, X_(n_2)^((2))$ 为来自总体 $pi_2: N_p (mu^((2)), Sigma)$（$Sigma > O$）的容量为 $n_2$ 的简单随机样本。令 $X$ 为当前待分给 $pi_1$ 或 $pi_2$ 的向量。当 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时，分类的似然比准则如下：若 $u >= 0$ 则把 $X$ 分给 $pi_1$，若 $u < 0$ 则把 $X$ 分给 $pi_2$，或等价地 $A_1: u >= 0$、$A_2: u < 0$，其中 $u = [X - 1/2 (mu^((1)) + mu^((2)))]' Sigma^(-1) (mu^((1)) - mu^((2)))$；当 $X$ 分给 $pi_1$ 时 $u ~ N_1 (1/2 Delta^2, Delta^2)$，分给 $pi_2$ 时 $u ~ N_1 (-1/2 Delta^2, Delta^2)$，$Delta^2 = (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2)))$ 为 Mahalanobis 距离。]

(12.6.5) 所指定的分类似然比准则也可作如下解释：当 $n_1$ 与 $n_2$ 较大时，准则化为 $(X - mu^((2)))' Sigma^(-1) (X - mu^((2))) - (X - mu^((1)))' Sigma^(-1) (X - mu^((1))) >= 0$，其中 $(X - mu^((2)))' Sigma^(-1) (X - mu^((2)))$ 为 $X$ 与 $mu^((2))$ 之间的广义距离，$(X - mu^((1)))' Sigma^(-1) (X - mu^((1)))$ 为 $X$ 与 $mu^((1))$ 之间的广义距离，这意味着当 $u > 0$ 时 $X$ 与 $mu^((2))$ 之间的广义距离大于 $X$ 与 $mu^((1))$ 之间的广义距离。即 $X$ 更接近 $mu^((1))$ 而非 $mu^((2))$，于是把 $X$ 分给 $pi_1$，这正是 $u > 0$ 的情形。类似，若 $X$ 与 $mu^((2))$ 的距离比与 $mu^((1))$ 的距离更近，则把 $X$ 分给 $pi_2$，即 $u < 0$ 的情形。$u = 0$ 的情形也包含在第一个不等式中，仅为了便利。不过当 $P r {u = 0 | pi_i, i = 1, 2} = 0$ 时，把 $u > 0$ 换为 $u >= 0$ 是完全合理的。

#note("12.6.1")[读者可参阅例 12.3.3，了解与误分类概率相关计算的示例。当 $n_1$ 与 $n_2$ 较大时，可用 (viii) 中的 $z_4$ 作为同一方程中出现的 $u$ 以及 (12.5.7) 的 $u$ 或例 12.3.3 的 $u$ 的近似。为应用定理 12.6.1，需要知道参数 $mu^((1))$、$mu^((2))$ 与 $Sigma$。当它们未知时，在 $n_1$ 与 $n_2$ 较大时可分别用相应估计 $overline(X)^((1))$、$overline(X)^((2))$ 与 $hat(Sigma) = (S_1 + S_2)/(n_1 + n_2 - 2)$ 代替，然后可确定近似误分类概率。]

#exmp("12.6.1")[利用极大似然程序重做例 12.5.1 中考虑的问题。]

#sol[为回答问题，需要计算
#ceq($ z_4 &= (n_2/(n_2 + 1))^2 (X - overline(X)^((2)))' (S/(n_1 + n_2 - 2))^(-1) (X - overline(X)^((2))) \
    &quad - (n_1/(n_1 + 1))^2 (X - overline(X)^((1)))' (S/(n_1 + n_2 - 2))^(-1) (X - overline(X)^((1))). $)
此情形中 $n_1/(n_1 + 1) = 100/101 approx 1$，$n_2/(n_2 + 1) = 102/103 approx 1$，故准则 $z_4$ 与 (12.5.4) 的 $w$ 相同，例 12.5.1 所得决策在此例中保持不变。由于 $n_1$ 与 $n_2$ 较大，参数有如下相当准确的近似：
#ceq($ overline(X)^((1)) -> mu^((1)), quad overline(X)^((2)) -> mu^((2)), quad S/(n_1 + n_2 - 2) -> Sigma, $)
从而可用其估计计算误分类概率。近似分布为
#ceq($ w | pi_1 ~ N_1 (1/2 hat(Delta)^2, hat(Delta)^2) quad "and" quad w | pi_2 ~ N_1 (-1/2 hat(Delta)^2, hat(Delta)^2), $)
其中 $hat(Delta)^2 = (overline(X)^((1)) - overline(X)^((2)))' (S/(n_1 + n_2 - 2))^(-1) (overline(X)^((1)) - overline(X)^((2)))$。由例 12.5.1 所做计算，
#ceq($ (overline(X)^((1)) - overline(X)^((2)))' = [1, -1, 0], quad (overline(X)^((1)) - overline(X)^((2)))' (S/(n_1 + n_2 - 2))^(-1) = [3, 1, -1], quad hat(Delta)^2 = [3, 1, -1] mat(1; -1; 0) = 2, $)
故近似有 $w | pi_1 ~ N_1 (1, 2)$，$w | pi_2 ~ N_1 (-1, 2)$。且 $A_1: w >= 0$，$A_2: w < 0$。对例 12.5.1 中 (1) 的数据，$w > 0$，$X_1$ 分给 $pi_1$。注意到 $w -> u$（(12.5.7)），
#ceq($ P(1 | 1, A) &= "得到正确决策的概率" \
    &= P r {u > 0 | pi_1} \
    &= integral_0^infinity 1/(sqrt(2) sqrt(2 pi)) e^(-1/4(u - 1)^2) d u \
    &= integral_(-1/sqrt(2))^infinity 1/sqrt(2 pi) e^(-1/2 v^2) d v approx 0.76; $)
#ceq($ P(1 | 2, A) = "误分类概率" = P r {u > 0 | pi_2} = integral_0^infinity 1/(sqrt(2) sqrt(2 pi)) e^(-1/4(u + 1)^2) d u = integral_(1/sqrt(2))^infinity 1/sqrt(2 pi) e^(-1/2 v^2) d v approx 0.24. $)
在例 12.5.1 中，(2) 的观测向量因 $w < 0$ 被分给 $pi_2$。故作出正确决策的概率为 $P(2 | 2, A) = P r {u < 0 | pi_2} approx 0.76$，误分类概率为 $P(2 | 1, A) = P r {u < 0 | pi_1} approx 0.24$。对例 12.5.1 中 (3) 的数据，唯一差别是 $pi_1$ 与 $pi_2$ 中的分布略有不同，均值保持不变，而方差 $hat(Delta)^2$ 换为 $hat(Delta)^2/n$，其中 $n = 5$。计算与 (1) 类似，此情形样本均值分给 $pi_1$。]

#heading(level: 2, outlined: true, bookmarked: true)[12.7　涉及 $k$ 个总体的分类]

考虑 $p$ 元总体 $pi_1, dots, pi_k$，令 $X$ 为当前待分给这 $k$ 个总体之一的 $p$ 向量。令 $q_1, dots, q_k$ 为选取这些总体的先验概率，$q_j > 0$，$j = 1, dots, k$，$q_1 + dots.c + q_k = 1$。令属于 $pi_i$ 的 $p$ 向量被误分到 $pi_j$ 的误分类代价为 $C(j | i)$（$i != j$），故 $C(i | i) = 0$，$i = 1, dots, k$。决策规则 $A = (A_1, dots, A_k)$ 确定子空间 $A_j subset R^p$，$j = 1, dots, k$，对所有 $i != j$ 有 $A_i inter A_j = emptyset$（空集）。令与 $k$ 个总体相关的概率/密度函数分别为 $P_j (X)$，$j = 1, dots, k$。令 $P(j | i, A) = P r {X in A_j | pi_i: P_i (X), A}$ 表示来自或属于总体 $pi_i$（或源于概率/密度函数 $P_i (X)$）的观测被不恰当地分给 $pi_j$ 或误分类为来自 $P_j (X)$ 的概率，与此误分类相关的代价记作 $C(j | i)$。在规则 $A = (A_1, dots, A_k)$ 下，假定 $P_j (X)$（$j = 1, dots, k$）为密度，正确分类和误分类观测向量的概率如下：
#ceq($ P(i | i, A) = integral_(A_i) P_i (X) d X quad "and" quad P(j | i, A) = integral_(A_j) P_i (X) d X, quad i, j = 1, dots, k, quad "(i)" $)
其中 $P(i | i, A)$ 是达到正确分类的概率，即总体实际为 $pi_i$ 时把观测 $X$ 分给 $pi_i$ 的概率；$P(j | i, A)$ 是来自 $pi_i$ 的观测 $X$ 被误分类为源于 $pi_j$ 的概率。考虑当前 $p$ 向量 $X$：在 $X$ 是来自总体 $pi_1, dots, pi_k$ 之一的观测向量条件下，此 $X$ 来自 $P_i (X)$ 的概率是多少？这实际上是一个涉及
#ceq($ (q_i P_i (X))/(q_1 P_1 (X) + q_2 P_2 (X) + dots.c + q_k P_k (X)) $)
的条件陈述。假设对特定 $i$ 与 $j$，条件概率
#ceq($ (q_i P_i (X))/(q_1 P_1 (X) + dots.c + q_k P_k (X)) >= (q_j P_j (X))/(q_1 P_1 (X) + dots.c + q_k P_k (X)). quad "(ii)" $)
这等价于假定 $X$ 源于 $P_i (X)$ 的可能性大于或等于 $X$ 来自 $P_j (X)$ 的可能性。此情形我们愿把 $X$ 分给 $pi_i$ 而非 $pi_j$。若 (ii) 对所有 $j = 1, dots, k$、$j != i$ 成立，则把 $X$ 分给 $pi_i$。对 $j = 1, dots, k$、$j != i$，(ii) 意味着
#eqn("12.7.1", $ q_i P_i (X) >= q_j P_j (X) => (P_i (X))/(P_j (X)) >= q_j/q_i, quad j = 1, dots, k, quad j != i. $)
因此采用 (12.7.1) 作为决策规则 $A = (A_1, dots, A_k)$。此决策规则对应于：当 $X in A_1 subset R^p$ 或 $X$ 落入 $A_1$ 时，把 $X$ 分给 $pi_1$；当 $X in A_2$ 时，分给 $pi_2$；依此类推。在某些决策规则 $B = (B_1, dots, B_k)$（$B_j subset R^p$，$j = 1, dots, k$，$B_i inter B_j = emptyset$，$i != j$，对所有 $i, j$）下，属于 $pi_i$ 的 $X$ 被误分到 $pi_j$ 的期望代价是多少？它是 $q_i P_i (X) C(j | i) equiv E_i (B)$。在同一决策规则 $B$ 下，属于 $pi_j$ 的 $X$ 被误分到 $pi_i$ 的期望代价为 $E_j (B) = q_j P_j (X) C(i | j)$。若 $E_i (B) < E_j (B)$，则我们偏好 $P_i (X)$ 而非 $P_j (X)$，因为任何程序或决策中都希望使期望代价最小。若对所有 $j = 1, dots, k$、$j != i$ 有 $E_i (B) < E_j (B)$，则 $P_i (X)$ 或 $pi_i$ 优于 $X$ 可能被分到的所有其他总体。注意
#ceq($ E_i (B) < E_j (B) => q_i P_i (X) C(j | i) < q_j P_j (X) C(i | j) => (P_i (X))/(P_j (X)) < (q_j C(i | j))/(q_i C(j | i)), quad "(iii)" $)
对 $j = 1, dots, k$、$j != i$ 成立，故 (iii) 是如下误分类规则产生的情形：若
#eqn("12.7.2", $ (P_i (X))/(P_j (X)) >= (q_j C(i | j))/(q_i C(j | i)), quad j = 1, dots, k, quad j != i, $)
则把 $X$ 分给 $pi_i$，或等价地 $X in A_i$，这就是决策规则 $A = (A_1, dots, A_k)$。因此 (iii) 中的决策规则 $B$ 与 $A$ 相同。注意到当 $C(i | j) = C(j | i)$ 时，(12.7.2) 化为 (12.7.1)；当误分类代价相等时，(12.7.1) 中的决策规则 $A = (A_1, dots, A_k)$ 相对于把当前观测 $X$ 分给任何其他 $pi_j$（$j = 1, dots, k$，$j != i$）的概率，使把 $X$ 分给 $pi_i$ 的概率最大。同样，由 (12.7.2) 可知，相对于把当前观测 $X$ 分给任何其他总体 $pi_j$（$j = 1, dots, k$，$j != i$），决策规则 $A = (A_1, dots, A_k)$ 使把 $X$ 分给 $pi_i$ 相关的期望代价最小。

#heading(level: 3, outlined: true, bookmarked: true)[12.7.1　总体为实正态时的分类]

设总体为 $p$ 元实正态，即 $pi_j ~ N_p (mu^((j)), Sigma)$，$Sigma > O$，$j = 1, dots, k$，具有不同均值向量但相同协方差矩阵 $Sigma > O$。令 $pi_j$ 的密度记作 $P_j (X) ≃ N_p (mu^((j)), Sigma)$，$Sigma > O$。当前向量 $X$ 待分给 $pi_i$ 之一，$i = 1, dots, k$。在 12.3 节或例 12.3.3 中，决策规则涉及两个总体，令两个总体为特定 $i$ 与 $j$ 的 $pi_i: P_i (X)$ 与 $pi_j: P_j (X)$，已确定决策规则为：若 $ln (P_i (X))/(P_j (X)) >= ln rho$ 则把 $X$ 分给 $pi_i$，其中 $rho = (q_j C(i | j))/(q_i C(j | i))$；当 $C(i | j) = C(j | i)$ 且 $q_i = q_j$ 时 $rho = 1$，故 $ln rho = 0$。当 $ln rho = 0$ 时已看到，决策规则是：若 $u_(i j) (X) >= 0$ 则把 $p$ 向量 $X$ 分给 $pi_i$ 或 $P_i (X)$，若 $u_(i j) (X) < 0$ 则把 $X$ 分给 $P_j (X)$ 或 $pi_j$，其中
#ceq($ u_(i j) (X) &= (mu^((i)) - mu^((j)))' Sigma^(-1) X - 1/2 (mu^((i)) - mu^((j)))' Sigma^(-1) (mu^((i)) + mu^((j))) \
    &= [X - 1/2 (mu^((i)) + mu^((j)))]' Sigma^(-1) (mu^((i)) - mu^((j))). quad "(iv)" $)
现在，把 (iv) 所得结果应用于 (12.7.1) 与 (12.7.2)，得到如下决策规则：
#eqn("12.7.3", $ A_i: u_(i j) (X) >= 0 quad "或" quad A_i: u_(i j) (X) >= ln k, quad k = (q_j C(i | j))/(q_i C(j | i)), quad j = 1, dots, k, quad j != i, $)
当 $q_i = q_j$ 且 $C(i | j) = C(j | i)$ 时出现 $ln rho = 0$。

#note("12.7.1")[在 $u_(i j) (X)$ 中交换 $i$ 与 $j$ 会带来什么？注意按定义 $u_(i j) (X)$ 涉及项 $(mu^((i)) - mu^((j))) = -(mu^((j)) - mu^((i)))$ 与 $(mu^((i)) + mu^((j)))$，后者在交换 $mu^((i))$ 与 $mu^((j))$ 后不变。因此对所有 $i$ 与 $j$，
#eqn("12.7.4", $ u_(i j) (X) = -u_(j i) (X), quad i != j. $)
当基础总体为 $X ~ N_p (mu^((i)), Sigma)$ 时，$EE[u_(i j) (X) | pi_i] = 1/2 Delta_(i j)^2$，这意味着 $EE[u_(j i) | pi_i] = -1/2 Delta_(i j)^2 = -EE[u_(i j) (X) | pi_i]$，其中 $Delta_(i j)^2 = (mu^((i)) - mu^((j)))' Sigma^(-1) (mu^((i)) - mu^((j)))$。]

#note("12.7.2")[计算正确分类与误分类观测向量的概率时，需要对与总体 $pi_j$（$j = 1, dots, k$）相关的分布作某些假定，其中最方便的是正态性假定。]

#exmp("12.7.1")[某牛奶收集与分发中心收集并向社区出售当地农户供应的牛奶，剩余（若有）运往附近城市。该地区有三种奶牛品种，即 Jersey、Holstein 与 Guernsey，每位农户只养一种牛。取样并评估以下特征（克/升）：$x_1$ 为脂肪含量，$x_2$ 为葡萄糖含量，$x_3$ 为蛋白质含量。已确定 $X' = (x_1, x_2, x_3)$：对 Jersey 牛 $X ~ N_3 (mu^((1)), Sigma)$，对 Holstein 牛 $X ~ N_3 (mu^((2)), Sigma)$，对 Guernsey 牛 $X ~ N_3 (mu^((3)), Sigma)$，具有共同协方差矩阵 $Sigma > O$，其中
#ceq($ mu^((1)) = mat(2; 3; 1), quad mu^((2)) = mat(1; 3; 2), quad mu^((3)) = mat(2; 3; 3), quad Sigma = mat(3, 0, 0; 0, 2, -1; 0, -1, 1). $)
(1) 一位农户送来牛奶供应，从中采集一升，评估三个变量得 $X_0' = (2, 3, 4)$。(2) 从第二位农户的供应中另取一升样本，测得测量向量 $X_1' = (2, 2, 2)$。不涉及先验概率或代价。这两位农户各自可能拥有哪种奶牛？]

#sol[准则基于 $u_(i j) (X)$，其中
#ceq($ u_(i j) (X) = (mu^((i)) - mu^((j)))' Sigma^(-1) X - 1/2 (mu^((i)) - mu^((j)))' Sigma^(-1) (mu^((i)) + mu^((j))). $)
计算各相关量：
#ceq($ mu^((1)) - mu^((2)) = mat(1; 0; -1), quad mu^((1)) - mu^((3)) = mat(0; 0; -2), quad mu^((2)) - mu^((3)) = mat(-1; 0; -1), $)
#ceq($ mu^((1)) + mu^((2)) = mat(3; 6; 3), quad mu^((1)) + mu^((3)) = mat(4; 6; 4), quad mu^((2)) + mu^((3)) = mat(3; 6; 5); quad Sigma^(-1) = mat(1/3, 0, 0; 0, 1, 1; 0, 1, 2); $)
#ceq($ A_1: {u_(12) (X) >= 0, u_(13) (X) >= 0}, quad A_2: {u_(21) (X) >= 0, u_(23) (X) >= 0}, quad A_3: {u_(31) (X) >= 0, u_(32) (X) >= 0}; $)
#ceq($ (mu^((1)) - mu^((2)))' Sigma^(-1) X = (1, 0, -1) Sigma^(-1) X = (1/3, -1, -2) X = 1/3 x_1 - x_2 - 2 x_3, $)
#ceq($ (mu^((1)) - mu^((3)))' Sigma^(-1) X = (0, 0, -2) Sigma^(-1) X = (0, -2, -4) X = -2 x_2 - 4 x_3, $)
#ceq($ (mu^((2)) - mu^((3)))' Sigma^(-1) X = (-1, 0, -1) Sigma^(-1) X = (-1/3, -1, -2) X = -1/3 x_1 - x_2 - 2 x_3; $)
#ceq($ 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) = 1/2 [1/3, -1, -2] mat(3; 6; 3) = -11/2, $)
#ceq($ 1/2 (mu^((1)) - mu^((3)))' Sigma^(-1) (mu^((1)) + mu^((3))) = 1/2 [0, -2, -4] mat(4; 6; 4) = -14, $)
#ceq($ 1/2 (mu^((2)) - mu^((3)))' Sigma^(-1) (mu^((2)) + mu^((3))) = 1/2 [-1/3, -1, -2] mat(3; 6; 5) = -17/2. $)
因此，
#ceq($ u_(12) (X) = 1/3 x_1 - x_2 - 2 x_3 + 11/2; quad u_(13) (X) = -2 x_2 - 4 x_3 + 14; $)
#ceq($ u_(21) (X) = -1/3 x_1 + x_2 + 2 x_3 - 11/2; quad u_(23) (X) = -1/3 x_1 - x_2 - 2 x_3 + 17/2; $)
#ceq($ u_(31) (X) = 2 x_2 + 4 x_3 - 14; quad u_(32) (X) = 1/3 x_1 + x_2 + 2 x_3 - 17/2. $)
回答 (1) 时，把 $X_0$ 代入 $X$，先计算 $u_(12) (X_0)$ 与 $u_(13) (X_0)$ 判断是否 $>= 0$。由于 $u_(12) (X_0) = 1/3 (2) - 3 - 2(4) + 11/2 < 0$，条件不满足，故无需检查 $u_(13) (X_0) >= 0$。因此 $X_0 in.not A_1$。再考虑 $u_(21) (X_0) = -1/3 (2) + 3 + 2(4) - 11/2 > 0$ 与 $u_(23) (X_0) = -1/3 (2) - 3 - 2(4) + 17/2 < 0$，条件又不满足，推得 $X_0 in.not A_2$。最后验证 $A_3$：$u_(31) (X_0) = 2(3) + 2(4) - 14 = 0$，$u_(32) (X_0) = 1/3 (2) + 3 + 2(4) - 17/2 > 0$。故 $X_0 in A_3$，即得出结论：样本牛奶来自 Guernsey 牛。回答 (2) 时，把 $X_1$ 代入 $u_(i j) (X)$。注意到 $u_(12) (X_1) = 1/3 (2) - 2 - 2(2) + 11/2 > 0$，$u_(13) (X_1) = -2(2) - 4(2) + 14 > 0$，可推知 $X_1 in A_1$，即样本牛奶来自 Jersey 牛。再验证 $A_2$ 与 $A_3$，确认计算无误。由于 $u_(21) (X_1) < 0$，$X_1 in.not A_2$；又 $u_(31) (X_1) < 0$，$X_1 in.not A_3$。计算完成。]

#heading(level: 3, outlined: true, bookmarked: true)[12.7.2　若干分布方面的讨论]

计算正确分类与误分类观测的概率时，需要准则 $u_(i j) (X)$ 的分布。设总体正态分布，即 $pi_j ~ N_p (mu^((j)), Sigma)$，$Sigma > O$，所有 $k$ 个总体具有相同协方差矩阵 $Sigma$，$j = 1, dots, k$。则在决策规则 $A = (A_1, dots, A_k)$ 下，把 $X$ 分给 $pi_i$ 时达到正确分类的概率为
#eqn("12.7.5", $ P(i | i, A) = integral_(A_i) P_i (X) d X $)
其中 $d X = d x_1 ∧ dots.c ∧ d x_p$，积分实际上是多重积分。但 $A_i$ 由不等式 $u_(i 1) (X) >= 0$、$u_(i 2) (X) >= 0$、…、$u_(i k) (X) >= 0$ 定义（排除 $u_(i i) (X)$）。这是不涉及先验概率与代价时、或先验概率相等且代价函数相同时的情形。否则区域为 ${A_i: u_(i j) (X) >= ln k_(i j), k_(i j) = (q_j C(i | j))/(q_i C(j | i)), j = 1, dots, k, j != i}$。由于区域由 $k - 1$ 个不等式确定，积分 (12.7.5) 具有挑战性。

当参数 $mu^((j))$（$j = 1, dots, k$）与 $Sigma$ 已知时，可在 $pi_j$（$j = 1, dots, k$）的正态性假定下计算 $u_(i j) (X)$ 的联合分布。考察正态分布 $pi_i: P_i (X)$（$i = 1, dots, k$）下 $u_(i j) (X)$ 的分布。此情形 $EE[X] | pi_i = mu^((i))$，在 $pi_i$ 下
#ceq($ EE[u_(i j) (X)] | pi_i &= (mu^((i)) - mu^((j)))' Sigma^(-1) mu^((i)) - 1/2 (mu^((i)) - mu^((j)))' Sigma^(-1) (mu^((i)) + mu^((j))) \
    &= 1/2 (mu^((i)) - mu^((j)))' Sigma^(-1) (mu^((i)) - mu^((j))) \
    &= 1/2 Delta_(i j)^2; $)
#ceq($ "Var"(u_(i j) (X)) | pi_i = "Var"[(mu^((i)) - mu^((j)))' Sigma^(-1) X] = Delta_(i j)^2. $)
由于 $u_(i j) (X)$ 是向量正态变量 $X$ 的线性函数，它是正态的，$u_(i j) (X) | pi_i$ 的分布为
#eqn("12.7.6", $ u_(i j) (X) ~ N_1 (1/2 Delta_(i j)^2, Delta_(i j)^2), quad j = 1, dots, k, quad j != i. $)
此正态性对每个 $j = 1, dots, k$、$j != i$ 以及固定 $i$ 成立。于是可计算 $u_(i 1) (X), u_(i 2) (X), dots, u_(i k) (X)$（排除 $u_(i i) (X)$）的联合密度，并由该联合密度计算 $P(i | i, A)$。注意对 $j = 1, dots, k$、$j != i$，$u_(i j) (X)$ 是同一向量正态变量 $X$ 的线性函数，故具有联合正态分布。此情形均值向量为 $k - 1$ 维向量，记作 $mu^((i i))$，对固定 $i$ 其元素为 $1/2 Delta_(i j)^2$（$j = 1, dots, k$，$j != i$），或等价地 $mu'^((i i)) = [1/2 Delta_(i 1)^2, dots, 1/2 Delta_(i k)^2] = EE[U'_(i i)]$，其中 $U'_(i i) = [u_(i 1) (X), dots, u_(i k) (X)]$，排除 $u_(i i) (X)$，且 $Delta_(i i)^2 = 0$。$U_(i i)$ 中的下标 $i i$ 表示区域 $A_i$ 与原始总体 $P_i (X)$。$U_(i i)$ 的协方差矩阵记作 $Sigma_(i i)$，是 $(k - 1) times (k - 1)$ 矩阵，形如 $Sigma_(i i) = ["Cov"(u_(i r), u_(i t))] = (c_(r t))$，$c_(r t) = "Cov"(u_(i r) (X), u_(i t) (X))$。$Sigma_(i i)$ 中的下标 $i i$ 表示区域 $A_i$ 与原始总体 $P_i (X)$。注意对两个线性函数 $t_1 = C' X = c_1 x_1 + dots.c + c_p x_p$ 与 $t_2 = B' X = b_1 x_1 + dots.c + b_p x_p$，具有共同协方差矩阵 $"Cov"(X) = Sigma$，有 $"Var"(t_1) = C' Sigma C$、$"Var"(t_2) = B' Sigma B$、$"Cov"(t_1, t_2) = C' Sigma B = B' Sigma C$。因此 $c_(r t) = (mu^((i)) - mu^((r)))' Sigma^(-1) (mu^((i)) - mu^((t)))$，$i != r, t$；$Sigma_(i i) = (c_(r t))$。

令向量 $U_(i i)$ 满足 $U'_(i i) = (u_(i 1) (X), dots, u_(i k) (X))$，排除 $u_(i i) (X)$。于是对特定 $i$，
#ceq($ U_(i i) ~ N_(k - 1) (mu^((i i)), Sigma_(i i)), quad Sigma_(i i) > O, $)
其密度函数记作 $g_(i i) (U_(i i))$，为
#ceq($ g_(i i) (U_(i i)) = 1/((2 pi)^((k - 1)/2) |Sigma_(i i)|^(1/2)) e^(-1/2 (U_(i i) - mu^((i i)))' Sigma_(i i)^(-1) (U_(i i) - mu^((i i)))). $)
于是
#eqn("12.7.7", $ P(i | i, A) &= integral_(u_(i j) (X) >= 0, j = 1, dots, k, j != i) g_(i i) (U_(i i)) d U_(i i) \
    &= integral_(u_(i 1) (X) = 0)^infinity dots.c integral_(u_(i k) (X) = 0)^infinity g_(i i) (U_(i i)) d u_(i 1) (X) ∧ dots.c ∧ d u_(i k) (X), $)
微分 $d U_(i i)$ 中不含 $d u_(i i)$，积分中也不含 $u_(i i) (X) >= 0$。若涉及先验概率与代价函数，则把积分 (12.7.7) 中的 $u_(i j) (X) >= 0$ 换为 $u_(i j) (X) >= ln k_(i j)$，$k_(i j) = (q_j C(i | j))/(q_i C(j | i))$。于是问题化为确定联合密度 $g_(i i) (U_(i i))$，然后计算 (12.7.7) 中的多重积分。为计算 (12.7.7) 所指定的概率，可通过令 $V_(i i) = Sigma_(i i)^(-1/2) U_(i i)$ 标准化正态密度，其中 $V_(i i) ~ N_(k - 1) (O, I)$，借助此标准正态可通过 $V_(i i)$ 计算该概率。注意 (12.7.7) 对每个 $i$（$i = 1, dots, k$）成立，因此正确分类概率 $P(i | i, A)$（$i = 1, dots, k$）均可由 (12.7.7) 得到。

计算形如 $P(i | j, A)$ 的误分类概率时，可如下进行：此情形基础总体为 $pi_j: P_j (X) ~ N_p (-1/2 Delta_(i j)^2, Delta_(i j)^2)$，积分区域为 $A_i: {u_(i 1) (X) >= 0, dots, u_(i k) (X) >= 0}$（排除 $u_(i i) (X) >= 0$）。考虑与向量 $U_(i i)$ 对应的向量 $U_(i j)$。$U_(i j)$ 中 $i$ 表示区域 $A_i$，$j$ 表示原始总体 $P_j (X)$。$U_(i j)$ 的元素与 $U_(i i)$ 相同，即 $U'_(i j) = (u_(i 1) (X), dots, u_(i k) (X))$，排除 $u_(i i) (X)$。然后如前进行，在原始总体 $P_j (X)$ 中计算 $U_(i j)$ 的协方差矩阵 $Sigma_(i j)$。$u_(i m) (X)$（$m = 1, dots, k$，$m != i$）的方差保持不变，但协方差将不同，因为它们依赖于均值。于是 $U_(i j) ~ N_(k - 1) (mu^((i j)), Sigma_(i j))$，标准化后有 $V_(i j) ~ N_(k - 1) (O, I)$，从而所需概率 $P(i | j, A)$ 可由 $V_(i j)$ 的元素计算。注意当前验概率与代价相等时，
#eqn("12.7.8", $ P(i | j, A) &= integral_(u_(i 1) (X) >= 0, dots, u_(i k) (X) >= 0) g_(i j) (U_(i j)) d u_(i 1) (X) ∧ dots.c ∧ d u_(i k) (X) \
    &= integral_(u_(i 1) (X) = 0)^infinity dots.c integral_(u_(i k) (X) = 0)^infinity g_(i j) (U_(i j)) d U_(i j), $)
积分中与微分 $d u_(i i) (X)$ 中均排除 $u_(i i) (X)$。即 $d U_(i j) = d u_(i 1) (X) ∧ dots.c ∧ d u_(i k) (X)$，排除 $d u_(i i) (X)$。

#exmp("12.7.2")[给定例 12.7.1 的数据，把 $X$ 正确分给 $pi_1$ 的概率是多少？即计算概率 $P(1 | 1, A)$。]

#sol[注意 $u_(12) (X)$ 与 $u_(13) (X)$ 的联合密度为二元正态分布，因为 $u_(12) (X)$ 与 $u_(13) (X)$ 是同一向量 $X$ 的线性函数，而 $X$ 具有多元正态分布。为计算联合二元正态密度，需要 $EE[u_(1 j) (X)]$、$"Var"(u_(1 j) (X))$（$j = 2, 3$）以及 $"Cov"(u_(12) (X), u_(13) (X))$。由例 12.7.1 所给数据计算如下：
#ceq($ "Var"(u_(12) (X)) &= "Var"[(mu^((1)) - mu^((2)))' Sigma^(-1) X - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2)))] \
    &= "Var"[(mu^((1)) - mu^((2)))' Sigma^(-1) X] \
    &= (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) \
    &= [1/3, -1, -2] mat(1; 0; -1) \
    &= 7/3 \
    &=> EE[u_(12) (X)] \
    &= 7/6; $)
#ceq($ "Var"(u_(13) (X)) = (mu^((1)) - mu^((3)))' Sigma^(-1) (mu^((1)) - mu^((3))) = [0, -2, -4] mat(0; 0; -2) = 8 => EE[u_(13) (X)] = 4; $)
#ceq($ "Cov"(u_(12) (X), u_(13) (X)) = (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((3))) = [1/3, -1, -2] mat(0; 0; -2) = 4. $)
因此 $U_(11) = mat(u_(12) (X); u_(13) (X))$ 的协方差矩阵 $Sigma_(11)$ 如下：
#ceq($ Sigma_(11) = mat(7/3, 4; 4, 8) => |Sigma_(11)| = 8/3, quad Sigma_(11)^(-1) = 3/8 mat(8, -4; -4, 7/3) = 1/8 mat(24, -12; -12, 7), $)
其中
#ceq($ 1/8 mat(24, -12; -12, 7) &= 1/8 mat(2 sqrt(6), 0; -sqrt(6), 1) mat(2 sqrt(6), -sqrt(6); 0, 1) \
    &= B' B, quad B \
    &= 1/sqrt(8) mat(2 sqrt(6), -sqrt(6); 0, 1) \
    &=> |B| \
    &= |B'| \
    &= |Sigma_(11)|^(-1/2) \
    &= 2 sqrt(6)/8. $)
$U_(11)$ 的二元正态密度为
#eqn("12.7.9", $ U_(11) = mat(u_(12) (X); u_(13) (X)) ~ N_2 (mu^((1)), Sigma_(11)), quad mu^((1)) = mat(7/6; 4), $)
其中 $Sigma_(11)$ 与 $Sigma_(11)^(-1) = B' B$ 如前所指定。令 $Y = B (U_(11) - EE[U_(11)])$，则 $Y ~ N_2 (O, I)$。注意
#ceq($ Y = mat(y_1; y_2), quad U_(11) - EE[U_(11)] = mat(u_(12) (X) - EE[u_(12) (X)]; u_(13) (X) - EE[u_(13) (X)]) = mat(u_(12) (X) - 7/6; u_(13) (X) - 4), $)
#ceq($ y_1 = (2 sqrt(6))/sqrt(8) (u_(12) (X) - 7/6) - sqrt(6)/sqrt(8) (u_(13) (X) - 4), quad y_2 = sqrt(6)/sqrt(8) (u_(13) (X) - 4). $)
于是
#ceq($ B^(-1) = sqrt(8)/(2 sqrt(6)) mat(1/sqrt(6), 0; 2/sqrt(6), 1) = mat(1/sqrt(3), sqrt(2); 0, 2 sqrt(2)), $)
且有
#ceq($ mat(u_(12) (X) - 7/6; u_(13) (X) - 4) = mat(1/sqrt(3), sqrt(2); 0, 2 sqrt(2)) mat(y_1; y_2), $)
由此得 $u_(12) (X) = 7/6 + 1/sqrt(3) y_1 + sqrt(2) y_2$，$u_(13) (X) = 4 + 2 sqrt(2) y_2$。对应 $u_(12) (X) = 0$ 与 $u_(13) (X) = 0$ 的两条直线交于 $(y_1, y_2) = (sqrt(3) (5/6), -sqrt(2))$。因此 $u_(12) (X) >= 0$ 与 $u_(13) (X) >= 0$ 给出 $y_2 >= -4/(2 sqrt(2)) = -sqrt(2)$ 且 $7/6 + 1/sqrt(3) y_1 + sqrt(2) y_2 >= 0$。可把所得概率表示为 $rho_1 - rho_2$，其中
#eqn("12.7.10", $ rho_1 = integral_(y_2 = -sqrt(2))^infinity integral_(y_1 = -infinity)^infinity 1/(2 pi) e^(-1/2 (y_1^2 + y_2^2)) d y_1 ∧ d y_2 = 1 - Phi(-sqrt(2)), $)
可直接得到，其中 $Phi(dot)$ 表示标准正态变量的分布函数，且
#eqn("12.7.11", $ rho_2 = integral_(y_1 = -infinity)^(sqrt(3) (5/6)) integral_(y_2 = -sqrt(2))^(-1/sqrt(2) (7/6 + 1/sqrt(3) y_1)) 1/(2 pi) e^(-1/2 (y_1^2 + y_2^2)) d y_1 ∧ d y_2 $)
#ceq($ = integral_(-infinity)^(sqrt(3) (5/6)) 1/sqrt(2 pi) e^(-1/2 y_1^2) [Phi(-1/sqrt(2) (7/6 + 1/sqrt(3) y_1)) - Phi(-sqrt(2))] d y_1 $)
#ceq($ = integral_(-infinity)^(sqrt(3) (5/6)) 1/sqrt(2 pi) e^(-1/2 y_1^2) Phi(-1/sqrt(2) (7/6 + 1/sqrt(3) y_1)) d y_1 - Phi(sqrt(3) (5/6)) Phi(-sqrt(2)). $)
因此，所求概率为
#eqn("12.7.12", $ rho_1 - rho_2 = 1 - Phi(-sqrt(2)) + Phi(-sqrt(2)) Phi(sqrt(3) (5/6)) - integral_(-infinity)^(sqrt(3) (5/6)) 1/sqrt(2 pi) e^(-1/2 y_1^2) Phi(-1/sqrt(2) (7/6 + 1/sqrt(3) y_1)) d y_1. $)
注意除积分外，所有量均可由标准正态表直接得到。积分部分可查二元正态表。若使用二元正态表，则可由此近似 (12.7.9) 所求概率。或者，数值计算该积分得 0.2182，从 0.9941 中减去，得 $P(1 | 1, A)$ 的概率为 0.7759。]

#heading(level: 3, outlined: true, bookmarked: true)[12.7.3　总体参数未知时的分类]

当有来自总体 $pi_i$（$i = 1, dots, k$）的训练样本时，可估计参数并继续分类。令 $X_j^((i))$（$j = 1, dots, n_i$）为来自第 $i$ 个总体 $pi_i$ 的容量为 $n_i$ 的简单随机样本。则样本平均为 $overline(X)^((i)) = 1/n_i sum_(j=1)^(n_i) X_j^((i))$；按通常记号，样本矩阵、样本均值矩阵与样本乘积和矩阵如下：
#ceq($ X^((i)) = [X_1^((i)), dots, X_(n_i)^((i))], quad overline(X)^((i)) = [overline(X)^((i)), dots, overline(X)^((i))], quad S_i = [X^((i)) - overline(X)^((i))][X^((i)) - overline(X)^((i))]', quad i = 1, dots, k, $)
其中
#ceq($ X^((i)) = mat(x_(11)^((i)), dots.c, x_(1 n_i)^((i)); dots.v, , dots.v; x_(p 1)^((i)), dots.c, x_(p n_i)^((i))), quad S_i = (s_(r t)^((i))), quad s_(r t)^((i)) = sum_(m=1)^(n_i) (x_(r m)^((i)) - overline(x)_r^((i)))(x_(t m)^((i)) - overline(x)_t^((i))), quad i = 1, dots, k. $)
注意 $X^((i))$ 与 $overline(X)^((i))$ 为 $p times n_i$ 矩阵，$X_j^((i))$ 对每个 $j = 1, dots, n_i$ 为 $p times 1$ 向量，$i = 1, dots, k$。令总体均值向量与共同协方差矩阵分别为 $mu^((1)), dots, mu^((k))$ 与 $Sigma > O$。则这些参数的无偏估计如下（用帽子标识估计量/估计）：
#ceq($ hat(mu)_j^((i)) = overline(X)^((i)), quad i = 1, dots, k, quad "and" quad hat(Sigma) = S/(n_1 + dots.c + n_k - k), quad S = S_1 + dots.c + S_k. $)
把总体参数换为无偏估计，分类准则 $u_(i j) (X)$（$j = 1, dots, k$，$j != i$）变为：若 $hat(u)_(i j) (X) >= ln k_(i j)$（$k_(i j) = (q_j C(i | j))/(q_i C(j | i))$，$j = 1, dots, k$，$j != i$），或当 $q_1 = dots.c = q_k$ 且 $C(i | j)$ 对 $j = 1, dots, k$、$j != i$ 相等时 $hat(u)_(i j) >= 0$，则把观测向量 $X$ 分给 $pi_i$，其中
#eqn("12.7.13", $ hat(u)_(i j) (X) = (overline(X)^((i)) - overline(X)^((j)))' hat(Sigma)^(-1) X - 1/2 (overline(X)^((i)) - overline(X)^((j)))' hat(Sigma)^(-1) (overline(X)^((i)) + overline(X)^((j))) $)
对 $j = 1, dots, k$、$j != i$。遗憾的是，即使总体 $pi_i$ 具有 $p$ 元正态分布，$hat(u)_(i j) (X)$ 的精确分布也难得到。不过当 $n_j -> infinity$ 时 $overline(X)^((j)) -> mu^((j))$（$j = 1, dots, k$），且当 $n_j -> infinity$（$j = 1, dots, k$）时 $hat(Sigma) -> Sigma$。于是渐近地，当 $n_j -> infinity$（$j = 1, dots, k$）时 $hat(u)_(i j) (X) -> u_(i j) (X)$，从而前面各节所讨论的理论适用。分类概率此时也可如例 12.7.2 所示计算。

#heading(level: 2, outlined: true, bookmarked: true)[12.8　总体协方差相等时的极大似然方法]

考虑 $k$ 个实正态总体 $pi_i: P_i (X) ≃ N_p (mu^((i)), Sigma)$，$Sigma > O$，$i = 1, dots, k$，具有相同协方差矩阵但不同均值向量 $mu^((i))$，$i = 1, dots, k$。当前 $p$ 向量 $X$ 待分给这些总体 $pi_j$（$j = 1, dots, k$）之一。考虑来自 $pi_i$ 的容量为 $n_i$ 的简单随机样本 $X_1^((i)), X_2^((i)), dots, X_(n_i)^((i))$，$i = 1, dots, k$。按通常记号，样本均值、样本矩阵、样本均值矩阵与样本乘积和矩阵如下：
#eqn("12.8.1", $ overline(X)^((i)) = 1/n_i sum_(j=1)^(n_i) X_j^((i)), quad X^((i)) = [X_1^((i)), dots, X_(n_i)^((i))] = mat(x_(11)^((i)), dots.c, x_(1 n_i)^((i)); dots.v, , dots.v; x_(p 1)^((i)), dots.c, x_(p n_i)^((i))), $)
#ceq($ overline(X)^((i)) = [overline(X)^((i)), dots, overline(X)^((i))], quad S^((i)) = [X^((i)) - overline(X)^((i))][X^((i)) - overline(X)^((i))]', $)
#ceq($ S^((i)) = (s_(r t)^((i))), quad s_(r t)^((i)) = sum_(m=1)^(n_i) (x_(r m)^((i)) - overline(x)_r^((i)))(x_(t m)^((i)) - overline(x)_t^((i))), quad S = S^((1)) + S^((2)) + dots.c + S^((k)). $)
则总体参数的无偏估计（用帽子标识）为
#eqn("12.8.2", $ hat(mu)^((i)) = overline(X)^((i)), quad i = 1, dots, k, quad "and" quad hat(Sigma) = S/(n_1 + n_2 + dots.c + n_k - k). $)
零假设可取为：$X_1^((i)), dots, X_(n_i)^((i))$ 与 $X$ 源于 $pi_i$，且 $X_1^((j)), dots, X_(n_j)^((j))$ 来自 $pi_j$（$j = 1, dots, k$，$j != i$）；备择假设为：$X$ 与 $X_1^((j)), dots, X_(n_j)^((j))$ 来自 $pi_j$（$j = 1, dots, k$，$j != i$），而 $X_1^((i)), dots, X_(n_i)^((i))$ 源于 $pi_i$。按 12.6 节进行，当前验概率相等且代价函数相同时，把观测向量 $X$ 分给特定 $i$ 的 $pi_i$ 的准则为
#eqn("12.8.3", $ A_i: (n_j/(n_j + 1))^2 (X - overline(X)^((j)))' (S/n^((k)))^(-1) (X - overline(X)^((j))) \
    quad - (n_i/(n_i + 1))^2 (X - overline(X)^((i)))' (S/n^((k)))^(-1) (X - overline(X)^((i))) >= 0 $)
对 $j = 1, dots, k$、$j != i$，其中决策规则为 $A = (A_1, dots, A_k)$，$S = S^((1)) + dots.c + S^((k))$，$n^((k)) = n_1 + n_2 + dots.c + n_k - k$。注意 (12.8.3) 对每个 $i$（$i = 1, dots, k$）成立，故 $A_1, dots, A_k$ 可由 (12.8.3) 得到。于是若 (12.8.3) 中的不等式满足，则把当前向量 $X$ 分给 $A_i$，即分给总体 $pi_i$。此陈述对每个 $i$（$i = 1, dots, k$）成立。(12.8.3) 中准则的精确分布难以建立，但分类概率可由 12.7 节所讨论的渐近理论计算，只需注意：当 $n_i -> infinity$ 时 $overline(X)^((i)) -> mu^((i))$（$i = 1, dots, k$）；当 $n_1 -> infinity, dots, n_k -> infinity$ 时 $hat(Sigma) -> Sigma$。于是渐近地，当 $n_i -> infinity$（$i = 1, dots, k$）时，(12.8.3) 所指定的准则化为 12.7 节的准则 (12.7.3)。因此，当 $n_i -> infinity$ 或 $n_i$ 很大（$i = 1, dots, k$）时，可用 (12.7.3) 计算分类概率，例 12.7.1 与 12.7.2 已作说明。

#heading(level: 2, outlined: true, bookmarked: true)[12.9　极大似然方法与协方差矩阵不等式情形]

当正态总体协方差矩阵不同时，似然程序也可给出分类规则。例如，令 $pi_1: P_1 (X) ≃ N_p (mu^((1)), Sigma_1)$，$Sigma_1 > O$，$pi_2: P_2 (X) ≃ N_p (mu^((2)), Sigma_2)$，$Sigma_2 > O$，其中 $mu^((1)) != mu^((2))$，$Sigma_1 != Sigma_2$。设有来自 $pi_1$ 的容量为 $n_1$ 的简单随机样本 $X_1^((1)), dots, X_(n_1)^((1))$ 与来自 $pi_2$ 的容量为 $n_2$ 的简单随机样本 $X_1^((2)), dots, X_(n_2)^((2))$。令 $overline(X)^((1))$ 与 $overline(X)^((2))$ 为样本平均，$S_1$ 与 $S_2$ 为样本乘积和矩阵。分类问题中还有一个额外向量 $X$，它在零假设下来自 $pi_1$，在备择假设下来自 $pi_2$。则不涉及额外向量时，极大似然估计（用帽子标识）为
#ceq($ hat(mu)^((1)) = overline(X)^((1)), quad hat(mu)^((2)) = overline(X)^((2)), quad hat(Sigma)_1 = S_1/n_1, quad "and" quad hat(Sigma)_2 = S_2/n_2, quad "(i)" $)
但当存在额外向量 $X$（待分给 $pi_1$ 或 $pi_2$ 的当前向量）时，这些估计将改变。当 $X$ 来自 $pi_1$ 或 $pi_2$ 时，$mu^((1))$ 与 $mu^((2))$ 分别估计为
#ceq($ hat(mu)_(*)^((1)) = (n_1 overline(X)_1 + X)/(n_1 + 1) quad "and" quad hat(mu)_(*)^((2)) = (n_2 overline(X)_2 + X)/(n_2 + 1), quad "(ii)" $)
当 $X$ 来自 $pi_1$ 或 $pi_2$ 时，$Sigma_1$ 与 $Sigma_2$ 估计为
#ceq($ hat(Sigma)_(1 * ) = (S_1 + S_3^((1)))/(n_1 + 1) quad "and" quad hat(Sigma)_(2 * ) = (S_2 + S_3^((2)))/(n_2 + 1), quad "(iii)" $)
其中
#ceq($ S_3^((1)) = (X - hat(mu)_(*)^((1)))(X - hat(mu)_(*)^((1)))' = (n_1/(n_1 + 1))^2 (X - overline(X)_1)(X - overline(X)_1)', $)
#ceq($ S_3^((2)) = (X - hat(mu)_(*)^((2)))(X - hat(mu)_(*)^((2)))' = (n_2/(n_2 + 1))^2 (X - overline(X)_2)(X - overline(X)_2)', quad "(iv)" $)
参阅 12.6 节讨论极大似然程序时的推导。于是零假设可为 $X$ 与 $X_1^((1)), dots, X_(n_1)^((1))$ 来自 $pi_1$、$X_1^((2)), dots, X_(n_2)^((2))$ 来自 $pi_2$；备择假设为 $X$ 与 $X_1^((2)), dots, X_(n_2)^((2))$ 来自 $pi_2$、$X_1^((1)), dots, X_(n_1)^((1))$ 来自 $pi_1$。令 $L_0$ 与 $L_1$ 分别表示零假设与备择假设下的似然函数。注意零假设下 $Sigma_1$ 由 (iii) 的 $hat(Sigma)_(1 * )$ 估计，$Sigma_2$ 由 (i) 的 $hat(Sigma)_2$ 估计，故似然比准则 $lambda$ 为
#eqn("12.9.1", $ lambda = (max L_0)/(max L_1) = (|hat(Sigma)_(2 * )|^((n_2 + 1)/2) |hat(Sigma)_1|^(n_1/2))/(|hat(Sigma)_(1 * )|^((n_1 + 1)/2) |hat(Sigma)_2|^(n_2/2)). $)
(12.9.1) 中的行列式可表示如下（参阅 12.6 节讨论的化简）：
#eqn("12.9.2", $ lambda = ((n_1 + 1)^(p (n_1 + 1)/2) (n_2 + 1)^(p (n_2 + 1)/2) |S_2|^((n_2 + 1)/2) |S_1|^((n_1 + 1)/2) [1 + (n_2/(n_2 + 1))^2 (X - overline(X)_2)' S_2^(-1) (X - overline(X)_2)]^((n_2 + 1)/2))/(|hat(Sigma)_1|^(n_1/2) [1 + (n_1/(n_1 + 1))^2 (X - overline(X)_1)' S_1^(-1) (X - overline(X)_1)]^((n_1 + 1)/2) |hat(Sigma)_2|^(n_2/2)). $)
于是分类规则是：若 $lambda >= 1$ 则把观测向量 $X$ 分给 $pi_1$，若 $lambda < 1$ 则分给 $pi_2$。若 $n_1 = n_2 = n$，本可用 $lambda_1 = lambda^(2/n)$ 表示准则，这将简化 (12.9.2) 中的表达式。
