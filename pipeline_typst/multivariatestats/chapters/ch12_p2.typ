#import "../template.typ": *
#import "../figures.typ": *

#note("12.3.2")[若先验概率 $q_1$ 与 $q_2$ 未知，可假定两个总体 $pi_1$ 与 $pi_2$ 被选中的可能性相同，或等价地 $q_1 = q_2 = 1/2$，此时 $k = ln (C(1 | 2))/(C(2 | 1))$。于是，正确决策是把当前的向量 $X$ 在区域 $A_1$ 中分给 $pi_1$、在区域 $A_2$ 中分给 $pi_2$，其中 $A_1: u >= k$，$A_2: u < k$，$k = ln (q_2 C(1 | 2))/(q_1 C(2 | 1))$，假定 $q_1, q_2, C(2 | 1), C(1 | 2)$ 均已知，且
#ceq($ u = (mu^((1)) - mu^((2)))' Sigma^(-1) X - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) $)
其第一项 $(mu^((1)) - mu^((2)))' Sigma^(-1) X$ 称为线性判别函数，用于判别或分离两个 $p$ 元总体（不必服从正态分布），它们具有均值向量 $mu^((1))$ 与 $mu^((2))$，并共享协方差矩阵 $Sigma > O$。]

#exmp("12.3.6")[假设不涉及先验概率或代价。某培训项目的申请者接受测试，以评估其语言能力倾向与科学能力倾向。设测试分数分别为 $x_1$ 与 $x_2$，令 $X$ 为二元向量 $X = mat(x_1; x_2)$。完成培训项目后再次测试其能力倾向。设 $X^((1)prime) = [x_1^((1)), x_2^((1))]$ 为成功学员组的分数向量，$X^((2)prime) = [x_1^((2)), x_2^((2))]$ 为未成功学员组的分数向量。由多年来实施此类测试的经验，已知 $X^((1)) ~ N_2 (mu^((1)), Sigma)$，$Sigma > O$，$X^((2)) ~ N_2 (mu^((2)), Sigma)$，$Sigma > O$，其中
#ceq($ mu^((1)) = mat(4; 1), quad mu^((2)) = mat(2; 1), quad Sigma = mat(2, 1; 1, 1) => Sigma^(-1) = mat(1, -1; -1, 2). $)
则有：(1) 培训开始前随机抽取的一位申请者测试分数为 $X_0 = mat(4; 1)$；(2) 培训开始前随机抽取的三位申请者分数为 $mat(4; 2)$、$mat(3; 1)$、$mat(5; 1)$。在 (1) 中把 $X_0$ 分给 $pi_1$ 或 $pi_2$；在 (2) 中把三个向量的整个样本分给 $pi_1$ 或 $pi_2$。]

#sol[计算回答问题所需的若干量：
#ceq($ 1/2 (mu^((1)) + mu^((2))) = 1/2 (mat(4; 1) + mat(2; 1)) = 1/2 mat(6; 2) = mat(3; 1); $)
#ceq($ mu^((1)) - mu^((2)) = mat(2; 0), quad (mu^((1)) - mu^((2)))' Sigma^(-1) X = [2, -2] X = 2 x_1 - 2 x_2; $)
#ceq($ Delta^2 = (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) = [2, 0] mat(1, -1; -1, 2) mat(2; 0) = 4; $)
#ceq($ (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) = [2, 0] mat(1, -1; -1, 2) mat(6; 2) = 8. $)
因此，
#ceq($ u = (mu^((1)) - mu^((2)))' Sigma^(-1) X - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) = 2 x_1 - 2 x_2 - 4; $)
#ceq($ u | pi_1 ~ N_1 (1/2 Delta^2, Delta^2), quad u | pi_2 ~ N_1 (-1/2 Delta^2, Delta^2); quad A_1: u >= 0, quad A_2: u < 0. $)
在 (1) 中，观测 $X_0 = mat(4; 1)$，所得 $u = 2 x_1 - 2 x_2 - 4 = 8 - 2 - 4 = 2 > 0$，故把 $X_0$ 分给 $pi_1: N_1 (1/2 Delta^2, Delta^2)$，准则为 $A_1: u >= 0$、$A_2: u < 0$。于是
#ceq($ P(1 | 1, A) &= "作出正确分类决策的概率" \
    &= P r {u >= 0 | pi_1} \
    &= integral_0^infinity (e^(-1/(2 Delta^2)(u - 1/2 Delta^2)^2))/(Delta sqrt(2 pi)) d u \
    &= integral_(-Delta/2)^infinity (e^(-1/2 v^2))/sqrt(2 pi) d v \
    &= integral_(-1)^infinity (e^(-1/2 v^2))/sqrt(2 pi) d v \
    &= 0.5 + integral_0^1 (e^(-1/2 v^2))/sqrt(2 pi) d v approx 0.841; $)
#ceq($ P(1 | 2, A) = "误分类概率" = integral_0^infinity (e^(-1/(2 Delta^2)(u + 1/2 Delta^2)^2))/(Delta sqrt(2 pi)) d u = integral_1^infinity (e^(-1/2 v^2))/sqrt(2 pi) d v approx 0.159. $)
解 (2) 时需对整体样本分类。按 (1) 中准则 $u$ 的推导，此问题中 $X_0$ 由 $overline(X)$（样本向量平均或样本均值向量）替代，于是 $u$ 变为 $u_1 = 2 overline(x)_1 - 2 overline(x)_2 - 4$，其中 $overline(X)' = [overline(x)_1, overline(x)_2]$。所需样本平均为
#ceq($ 1/3 (mat(4; 2) + mat(3; 1) + mat(5; 1)) = mat(4; 4/3) => "观测样本均值" = 1/3 mat(4; 4/3). $)
因此 $overline(x)_1 = 4$，$overline(x)_2 = 4/3$，观测 $u_1 = 2 overline(x)_1 - 2 overline(x)_2 - 4 = 8 - 8/3 - 4 > 0$。故把整个样本分给 $pi_1$，准则为 $A_1: u_1 >= 0$、$A_2: u_1 < 0$。由于 $overline(X)$ 正态分布，$EE[overline(X)] = mu^((i))$，$"Cov"(overline(X)) = 1/n Sigma$，$i = 1, 2$，其中 $n$ 为样本量，故 $u_1$ 在 $pi_1$ 与 $pi_2$ 下的密度如下：
#ceq($ u_1 | pi_1 ~ N_1 (1/2 Delta^2, 1/3 Delta^2), quad n = 3; quad u_1 | pi_2 ~ N_1 (-1/2 Delta^2, 1/3 Delta^2). $)
此外，
#ceq($ P(1 | 1, A) &= "作出正确分类决策的概率" \
    &= P r {u_1 >= 0 | pi_1} \
    &= integral_0^infinity (sqrt(3))/(Delta sqrt(2 pi)) e^(-3/(2 Delta^2)(u_1 - 1/2 Delta^2)^2) d u_1 \
    &= integral_(-sqrt(3) Delta/2)^infinity (e^(-1/2 v^2))/sqrt(2 pi) d v \
    &= integral_(-sqrt(3))^infinity (e^(-1/2 v^2))/sqrt(2 pi) d v \
    &= 0.5 + integral_0^(sqrt(3)) (e^(-1/2 v^2))/sqrt(2 pi) d v approx 0.958 $)
且
#ceq($ P(1 | 2, A) = "误分类概率" = P r {u_1 >= 0 | pi_2} = integral_0^infinity (sqrt(3))/(Delta sqrt(2 pi)) e^(-3/(2 Delta^2)(u_1 + 1/2 Delta^2)^2) d u_1 = integral_(sqrt(3))^infinity (e^(-1/2 v^2))/sqrt(2 pi) approx 0.042. $)]

#heading(level: 2, outlined: true, bookmarked: true)[12.4　线性判别函数]

设 $X$ 为 $p times 1$ 向量，$B$ 为 $p times 1$ 任意常向量，$B' = (b_1, dots, b_p)$。考虑任意线性函数 $w = B' X$。则 $w$ 的均值与方差为：$EE(w) = B' EE(X)$，$"Var"(w) = "Var"(B' X) = B' "Cov"(X) B = B' Sigma B$，其中 $Sigma > O$ 为 $X$ 的协方差矩阵。假设 $X$ 可能来自均值向量为 $mu^((1))$ 的 $p$ 元实总体 $pi_1$，或来自均值向量为 $mu^((2))$ 的 $p$ 元实总体 $pi_2$，且两个总体 $pi_1$ 与 $pi_2$ 具有相同协方差矩阵 $Sigma > O$。则 $pi_1$ 与 $pi_2$ 之间的判别或分离度量 $|B' mu^((1)) - B' mu^((2))|$ 以标准差 $sqrt("Var"(w))$ 来度量，用以确定 $B$ 的最佳选择。取平方距离，令
#eqn("12.4.1", $ delta = ([B' mu^((1)) - B' mu^((2))]^2)/(B' Sigma B) = ([B' (mu^((1)) - mu^((2)))]^2)/(B' Sigma B) = (B' (mu^((1)) - mu^((2)))(mu^((1)) - mu^((2)))' B)/(B' Sigma B), $)
因为标量的平方等于该标量乘其转置，$B' (mu^((1)) - mu^((2)))$ 为标量。因此，我们将最大化 (12.4.1) 所指定的 $delta$。这将通过选取特定 $B$ 使 $delta$ 达到最大值实现，该最大值对应于 $pi_1$ 与 $pi_2$ 之间的最大距离。不失一般性，可假定 $B' Sigma B = 1$，于是只需在约束 $B' Sigma B = 1$ 下最大化 (12.4.1) 的分子。令 $lambda$ 为 Lagrange 乘子，
#ceq($ eta = B' (mu^((1)) - mu^((2)))(mu^((1)) - mu^((2)))' B - lambda (B' Sigma B - 1). $)
对向量 $B$ 求 $eta$ 的偏导数并令结果为零向量（关于标量变量对向量变量的导数，读者可参阅第 1 章）：
#ceq($ (partial eta)/(partial B) = O => 2 (mu^((1)) - mu^((2)))(mu^((1)) - mu^((2)))' B - 2 lambda Sigma B = O => Sigma^(-1) (mu^((1)) - mu^((2)))(mu^((1)) - mu^((2)))' B = lambda B. quad "(i)" $)
注意 $(mu^((1)) - mu^((2)))' B equiv alpha$ 为标量，$B$ 是由 (i) 得到的特定向量，故可把 (i) 写作
#ceq($ B = alpha/lambda Sigma^(-1) (mu^((1)) - mu^((2))) equiv c Sigma^(-1) (mu^((1)) - mu^((2))), quad "(ii)" $)
其中 $c$ 为实标量。注意若把 $B$ 乘以任意标量，(12.4.1) 所给 $delta$ 保持不变。因此可在 (ii) 中取 $c = 1$ 而不失一般性。线性判别函数于是变为
#eqn("12.4.2", $ B' X = (mu^((1)) - mu^((2)))' Sigma^(-1) X, $)
且当 $B' X$ 如 (12.4.2) 所给时，(12.4.1) 所定义的 $delta$ 可表示为
#eqn("12.4.3", $ delta &= ((mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))))/((mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2)))) \
    &= (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) - mu^((2))) \
    &= Delta^2 equiv "Mahalanobis 距离" \
    &= "Var"(w) \
    &= "判别函数的方差". $)
此 $delta$ 也是向量 $mu^((1))$ 与 $mu^((2))$ 之间的广义平方距离，或向量 $Sigma^(-1/2) mu^((1))$ 与 $Sigma^(-1/2) mu^((2))$ 之间数学意义（Euclidean 距离）下的平方距离。因此，具有不同均值向量与相同协方差矩阵的两个 $p$ 元总体之间的 Mahalanobis 距离是两个总体之间判别或分离的度量，线性判别函数由 (12.4.2) 给出。于是对观测值 $X$，若 $mu^((1))$、$mu^((2))$ 与 $Sigma$ 已知且 $u = (mu^((1)) - mu^((2)))' Sigma^(-1) X > 0$，则选择均值 $mu^((1))$ 的总体 $pi_1$；若 $u < 0$，则选择均值 $mu^((2))$ 的总体 $pi_2$；当 $u = 0$ 时，$pi_1$ 与 $pi_2$ 受偏好相同。

#exmp("12.4.1")[某小镇只有一家杂货店。小镇沿唯一的主路分为东侧与西侧。我们把村民称为东边人与西边人。这些镇民每周只采购一次杂货。杂货店老板发现东边人与西边人的购买习惯有所不同。考虑如下项目：$x_1$ = 谷物类（千克），$x_2$ = 蔬菜类（千克），$x_3$ = 乳制品类（千克），并令 $[x_1, x_2, x_3] = X'$，其中 $X$ 为每周购买量向量。则东边人与西边人的期望购买量分别为 $EE(X) = mu^((1))$ 与 $EE(X) = mu^((2))$，并具有共同协方差矩阵 $Sigma > O$。根据以往记录，杂货店老板确定
#ceq($ X = mat(x_1; x_2; x_3), quad mu^((1)) = mat(2; 3; 1), quad mu^((2)) = mat(1; 3; 2), quad Sigma = mat(3, 0, 0; 0, 2, -1; 0, -1, 1). $)
考虑如下情形：(1) 一位顾客走进来买了 $x_1 = 1$ kg 谷物类、$x_2 = 2$ kg 蔬菜类、$x_3 = 1$ kg 乳制品类。她更可能是东边人还是西边人？(2) 另一位顾客分别购买了数量为 $(10, 1, 1)$ 的三类物品。她更可能是东边人而非西边人吗？]

#sol[协方差矩阵的逆、$mu^((1)) - mu^((2))$ 以及其他相关量如下：
#ceq($ Sigma^(-1) = mat(1/3, 0, 0; 0, 1, 1; 0, 1, 2), quad mu^((1)) - mu^((2)) = mat(2; 3; 1) - mat(1; 3; 2) = mat(1; 0; -1), $)
#ceq($ (mu^((1)) - mu^((2)))' Sigma^(-1) = [1, 0, -1] mat(1/3, 0, 0; 0, 1, 1; 0, 1, 2) = [1/3, -1, -2]. $)
在 (1) 中，$X' = (1, 2, 1)$，且
#ceq($ (mu^((1)) - mu^((2)))' Sigma^(-1) X = [1/3, -1, -2] mat(1; 2; 1) < 0, $)
故按她的购买模式将其分类为西边人。在 (2) 中，
#ceq($ (mu^((1)) - mu^((2)))' Sigma^(-1) X = [1/3, -1, -2] mat(10; 1; 1) > 0, $)
因此按她的购买情况将其分类为东边人。]

#heading(level: 2, outlined: true, bookmarked: true)[12.5　总体参数未知时的分类]

现在考虑涉及两个总体 $pi_1$ 与 $pi_2$ 的分类问题，其相应密度的参数未知。由于一般密度 $P_1 (X)$ 与 $P_2 (X)$ 中参数结构未知，我们将给出具体例子：考虑例 12.3.3 的两个 $p$ 元正态总体，令 $pi_1: N_p (mu^((1)), Sigma)$、$pi_2: N_p (mu^((2)), Sigma)$，共享正定协方差矩阵 $Sigma$。假设有一个观测向量 $X$ 待分给 $pi_1$ 或 $pi_2$。当参数 $mu^((1))$、$mu^((2))$ 与 $Sigma$ 未知时，必须从某些训练样本估计它们。但对于诸如骨骼遗骸分类这样的问题，并没有来自各自祖先群体的样本。不过可从现存种族群体获得训练样本，从而得到所涉参数的估计。假设我们有来自 $N_p (mu^((1)), Sigma)$ 与 $N_p (mu^((2)), Sigma)$ 的容量为 $n_1$ 与 $n_2$ 的简单随机样本，样本值记作 $X_1^((1)), dots, X_(n_1)^((1))$ 与 $X_1^((2)), dots, X_(n_2)^((2))$，样本平均记作 $overline(X)^((1))$ 与 $overline(X)^((2))$，即
#ceq($ X_j^((1)) = mat(x_(1 j)^((1)); dots.v; x_(p j)^((1))), quad j = 1, dots, n_1; quad X_j^((2)) = mat(x_(1 j)^((2)); dots.v; x_(p j)^((2))), quad j = 1, dots, n_2; $)
#eqn("12.5.1", $ overline(X)^((1)) = mat(overline(x)_1^((1)); dots.v; overline(x)_p^((1))), quad overline(x)_k^((1)) = 1/n_1 sum_(j=1)^(n_1) x_(k j)^((1)); quad overline(X)^((2)) = mat(overline(x)_1^((2)); dots.v; overline(x)_p^((2))), quad overline(x)_k^((2)) = 1/n_2 sum_(j=1)^(n_2) x_(k j)^((2)). $)
样本矩阵用粗体字母表示，其中 $p times n_1$ 矩阵 $X^((1))$ 与 $p times n_2$ 矩阵 $X^((2))$ 为样本矩阵，$overline(X)^((1))$ 与 $overline(X)^((2))$ 为样本均值矩阵。于是有
#eqn("12.5.2", $ X^((1)) = [X_1^((1)), dots, X_(n_1)^((1))] = mat(x_(11)^((1)), dots.c, x_(1 n_1)^((1)); dots.v, , dots.v; x_(p 1)^((1)), dots.c, x_(p n_1)^((1))), quad overline(X)^((1)) = [overline(X)^((1)), dots, overline(X)^((1))] = mat(overline(x)_1^((1)), dots.c, overline(x)_1^((1)); dots.v, , dots.v; overline(x)_p^((1)), dots.c, overline(x)_p^((1))), $)
#ceq($ X^((2)) = [X_1^((2)), dots, X_(n_2)^((2))] = mat(x_(11)^((2)), dots.c, x_(1 n_2)^((2)); dots.v, , dots.v; x_(p 1)^((2)), dots.c, x_(p n_2)^((2))), quad overline(X)^((2)) = [overline(X)^((2)), dots, overline(X)^((2))] = mat(overline(x)_1^((2)), dots.c, overline(x)_1^((2)); dots.v, , dots.v; overline(x)_p^((2)), dots.c, overline(x)_p^((2))). $)
则样本乘积和矩阵为
#eqn("12.5.3", $ S_i &= (X^((i)) - overline(X)^((i)))(X^((i)) - overline(X)^((i)))', quad i \
    &= 1, 2; quad S_m \
    &= (s_(i j)^((m))), quad s_(i j)^((m)) \
    &= sum_(k=1)^(n_m) (x_(i k)^((m)) - overline(x)_i^((m)))(x_(j k)^((m)) - overline(x)_j^((m))), quad m \
    &= 1, 2, quad S \
    &= S_1 + S_2. $)
$mu^((1))$、$mu^((2))$ 与 $Sigma$ 的无偏估计分别为 $overline(X)^((1))$、$overline(X)^((2))$ 与 $S/n^((2)) = (S_1 + S_2)/n^((2))$，$n^((2)) = n_1 + n_2 - 2$。分类准则、区域、统计量等可由例 12.3.3 得到。即
#ceq($ A_1: u >= k, quad A_2: u < k, quad k = ln (C(1 | 2) q_2)/(C(2 | 1) q_1), $)
其中
#ceq($ u = X' Sigma^(-1) (mu^((1)) - mu^((2))) - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))). $)
注意 $q_1$ 与 $q_2$ 为选取总体 $pi_1$ 与 $pi_2$ 的先验概率，$C(1 | 2)$ 与 $C(2 | 1)$ 为与误分类相关的代价或损失。将假定 $q_1, q_2, C(1 | 2)$ 与 $C(2 | 1)$ 均已知，而参数 $mu^((1))$、$mu^((2))$ 与 $Sigma$ 用其无偏估计代替。把 $u$ 的估计记作 $v$，假设有一个 $p$ 向量 $X$ 待分给 $pi_1$ 或 $pi_2$，得到如下准则：
#eqn("12.5.4", $ A_1: v >= k, quad A_2: v < k, quad k = ln (q_2 C(1 | 2))/(q_1 C(2 | 1)), $)
#ceq($ v &= n^((2)) X' S^(-1) (overline(X)^((1)) - overline(X)^((2))) - n^((2)) 1/2 (overline(X)^((1)) - overline(X)^((2)))' S^(-1) (overline(X)^((1)) + overline(X)^((2))) \
    &= n^((2)) [X - 1/2 (overline(X)^((1)) + overline(X)^((2)))]' S^(-1) (overline(X)^((1)) - overline(X)^((2))). $)
结果显示，当 $X$ 是来自 $pi_1$ 或 $pi_2$ 的单个 $p$ 向量时，求 (12.5.4) 所给 $v$ 的精确分布已相当困难。

#heading(level: 3, outlined: true, bookmarked: true)[12.5.1　若干渐近结果]

在考虑 12.4 节所定义 $u$ 与 $v$ 的渐近性质之前，先回顾前面章节得到的若干结果。设 $p times 1$ 向量 $Y_j$（$j = 1, dots, n$）为来自某总体的 iid 向量，$EE[Y_j] = mu$，$"Cov"(Y_j) = Sigma > O$，$j = 1, dots, n$。令样本矩阵、样本均值矩阵（其中样本均值 $overline(Y) = 1/n sum_(j=1)^n Y_j$）以及样本乘积和矩阵如下：
#ceq($ Y = [Y_1, dots, Y_n], quad overline(Y) = [overline(Y), dots, overline(Y)], quad S = (s_(i j)), quad s_(i j) = sum_(k=1)^n (y_(i k) - overline(y)_i)(y_(j k) - overline(y)_j), $)
#ceq($ S = [Y - overline(Y)][Y - overline(Y)]' = Y [I_n - (J J')/n] Y, quad Y_j' = [y_(1 j), y_(2 j), dots, y_(p j)], quad "(i)" $)
其中 $J$ 为 $n times 1$ 的全 1 向量。由于存在形如 $Y - overline(Y)$ 的矩阵，以下计算中可不失一般性令 $mu = O$，因为 $Y_j - overline(Y) = (Y_j - mu) - (overline(Y) - mu)$。注意 $B = B' = I_n - 1/n J J' = B^2$，故 $B$ 幂等且秩为 $n - 1$。由于 $B = B'$，存在正交矩阵 $Q$ 使 $Q' B Q = "diag"(1, dots, 1, 0) = D$，$Q Q' = I$，$Q' Q = I$，对角元素为 1 与 0，因为 $B = B^2$ 且秩为 $n - 1$。于是
#ceq($ S = Y Q "diag"(1, dots, 1, 0) Q' Y' = Y Q D D' Q' Y', quad D = "diag"(1, dots, 1, 0). quad "(ii)" $)
考虑 $Sigma^(-1/2) S Sigma^(-1/2)$。令 $U_j = Sigma^(-1/2) Y_j$，$j = 1, dots, n$，其中 $Y_j$ 为 $Y$ 的第 $j$ 列，并假定 $mu = O$。注意 $EE[U_j] = O$，$"Cov"(U_j) = I_p$，$j = 1, dots, n$，且 $U_j$ 不相关。令 $U = [U_1, dots, U_n]$，由 (ii) 得
#ceq($ Sigma^(-1/2) S Sigma^(-1/2) = U Q D D Q' U'. quad "(iii)" $)
用 $U^((j))$ 表示 $U$ 的第 $j$ 行，则 $U^((j))$ 的元素为 iid 不相关实标量随机变量，均值为零、方差为 1。考虑变换 $V^((j)) = U^((j)) Q$；则 $EE[V^((j))] = O$，$"Cov"[V^((j))] = I_n$，$j = 1, dots, p$，$V^((j))$ 互不相关。令 $V$ 为行是 $V^((j))$（$j = 1, dots, p$）的 $p times n$ 矩阵，$V$ 的列记作 $V_j$（$j = 1, dots, n$），即 $V = [V_1, dots, V_n]$。则 (iii) 给出
#ceq($ Sigma^(-1/2) S Sigma^(-1/2) &= V D D' V' \
    &= {[V_1, dots, V_n] D}{[V_1, dots, V_n] D}' \
    &= [V_1, dots, V_(n - 1), O][V_1, dots, V_(n - 1), O]' \
    &= V_1 V'_1 + dots.c + V_(n - 1) V'_(n - 1) \
    &=> $)
#ceq($ EE[Sigma^(-1/2) S Sigma^(-1/2)] &= EE[V_1 V'_1] + dots.c + EE[V_(n - 1) V'_(n - 1)] \
    &= I_p + dots.c + I_p \
    &= (n - 1) I_p \
    &=> EE[S] \
    &= (n - 1) Sigma quad "或" quad EE[S/(n - 1)] \
    &= Sigma. quad "(iv)" $)
此外，
#ceq($ "Cov"(overline(Y)) &= 1/n^2 "Cov"[Y_1 + dots.c + Y_n] \
    &= 1/n^2 ["Cov"(Y_1) + dots.c + "Cov"(Y_n)] \
    &= 1/n^2 [Sigma + dots.c + Sigma] \
    &= n/n^2 Sigma \
    &= Sigma/n - > O quad "(n -> infinity)" quad "(v)" $)
其中 $Sigma$ 对任意范数有限，即 $norm(Sigma) < infinity$。借助推广的 Chebyshev 不等式，这表明 $mu$ 的无偏估计 $overline(Y)$ 依概率收敛到 $mu$，即
#ceq($ P r (overline(Y) -> mu) -> 1 quad "(n -> infinity)" quad "或" quad lim_(n -> infinity) P r (overline(Y) -> mu) = 1. quad "(vi)" $)
$Sigma$ 的无偏估计为 $hat(Sigma) = S/(n - 1)$，$EE[hat(Sigma)] = Sigma$。当 $n -> infinity$ 时 $hat(Sigma)$ 是否也依概率收敛到 $Sigma$？为建立这一点，需要 $S$ 中元素的协方差结构。对一般总体，验证此结果有些困难；但对正态总体则相当直接。下面考察这一方面。

#heading(level: 3, outlined: true, bookmarked: true)[12.5.2　另一种方法]

设 $p times 1$ 向量 $X_j$（$j = 1, dots, n$）为来自具有实 $N_p (mu, Sigma)$ 分布（$Sigma > O$）的总体的容量为 $n$ 的简单随机样本。令 $S$ 表示样本乘积和矩阵，则 $S$ 服从自由度为 $m = n - 1$、参数矩阵为 $Sigma > O$ 的 Wishart 分布，其密度为
#ceq($ f (S) = 1/(2^(m p/2) |Sigma|^(m/2) Gamma_p (m/2)) |S|^(m/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S)), quad S > O, quad m >= p; quad "(i)" $)
读者也可参阅第 5 章讨论的实矩阵变量 gamma 密度。通常记作 $S ~ W_p (m, Sigma)$，$Sigma > O$。令 $S^(*) = Sigma^(-1/2) S Sigma^(-1/2)$，则 $S^(*) ~ W_p (m, I)$。考虑变换 $S^(*) = T T'$，其中 $T = (t_(i j))$ 为下三角矩阵且对角元素为正，即 $i < j$ 时 $t_(i j) = 0$，$t_(j j) > 0$，$j = 1, dots, p$。第 1 章与第 3 章已解释，$t_(i j)$ 相互独立分布，$i > j$ 的 $t_(i j)$ 服从标准正态分布，$t_(j j)^2$ 服从自由度为 $m - (j - 1)$ 的卡方分布。$T T'$ 的第 $j$ 个对角元素形如 $t_(j 1)^2 + dots.c + t_(j, j - 1)^2 + t_(j j)^2$，其中 $t_(j k)^2 ~ chi_1^2$，$k = 1, dots, j - 1$，即实标准正态变量的平方。因此第 $j$ 个对角元素分布为 $chi_1^2 + dots.c + chi_1^2 + chi_(m - (j - 1))^2 ~ chi_m^2$，因为各卡方变量独立分布，所得自由度为各卡方自由度之和。现在注意，对 $chi_nu^2$，
#ceq($ EE[chi_nu^2] = nu, quad "Var"(chi_nu^2) = 2 nu, quad "(ii)" $)
$T T'$ 的各对角元素（即 $S^(*)$ 的对角元素）的期望值均为 $m = n - 1$。$T T'$ 的非对角元素来自形如 $t_(i k) t_(k k)$（$k < i$）的项之和，其期望为 $EE[t_(i k) t_(i i)] = EE[t_(i k)] EE[t_(i i)]$；但 $i > k$ 时 $EE[t_(i k)] = 0$，故所有非对角元素的期望均为零。因此
#ceq($ EE[S^(*)] = "diag"(m, dots, m) => EE[S^(*)/m] = I => EE[S/m] = Sigma, quad m = n - 1, quad "(iii)" $)
且估计 $hat(Sigma) = S/m$ 对 $Sigma$ 无偏，$m$ 等于 $n - 1$。现在考察 $S^(*)$ 的协方差结构。令 $W$ 表示由 $S^(*) = T T'$ 的全部不同元素组成的单个向量，并考虑其协方差结构。在此 $p(p + 1)/2 times 1$ 向量中，把所有原 $t_(i j)$ 与 $t_(j j)$ 用标准正态变量与卡方变量表示。令 $z_1, dots, z_(p(p - 1)/2)$ 为标准正态变量，$y_1, dots, y_p$ 为卡方变量。则 $"Cov"(W) = [W - EE(W)][W - EE(W)]'$ 的每个元素都是形如
#ceq($ ["Var"(y_k)]["Var"(z_j)] = "Var"(y_k) = ["两倍" y_k "的自由度"] quad "(iv)" $)
的项之和，它恰为 $m$ 的线性函数。我们的估计为 $hat(Sigma) = S/m = Sigma^(1/2) S^(*)/m Sigma^(1/2)$，而 $S^(*)/m$ 的协方差结构为 $1/m^2 "Cov"(W)$，当 $m -> infinity$ 时趋于 $O$，因为 $"Cov"(W)$ 的每个元素形如 $a m + b$，$a, b$ 为实标量，故 $(a m + b)/m^2 -> 0$（$m -> infinity$），或等价地 $n -> infinity$（因为 $m = n - 1$）。因此由推广的 Chebyshev 不等式，
#ceq($ P r (S/m -> Sigma) -> 1 quad "(m -> infinity)" quad "或" quad "(n -> infinity)" quad "since" quad m = n - 1. quad "(v)" $)
下面将最后两个结果表述为定理。

#thm("12.5.1")[设 $p times 1$ 向量 $X_j$（$j = 1, dots, n$）iid，$EE[X_j] = mu$，$"Cov"(X_j) = Sigma$，$j = 1, dots, n$。假定 $Sigma$ 在 $norm(Sigma) < infinity$ 意义下有限。令 $overline(X) = 1/n sum_(j=1)^n X_j$ 表示样本均值，则
#eqn("12.5.5", $ P r (overline(X) -> mu) -> 1 quad "when" n -> infinity. $)
进一步，令 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，则
#eqn("12.5.6", $ P r (hat(Sigma) = S/m -> Sigma) -> 1 quad "when" m -> infinity quad "or as" n -> infinity quad "(since" m = n - 1 ")." $)]

现在考察 (12.5.4) 中的准则。此情形当 $n^((2))$ 较大，即 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时，或在 $n^((2)) -> infinity$ 意义下，可得准则 $v$ 的渐近分布。当 $n^((2)) -> infinity$ 时，有 $overline(X)^((1)) -> mu^((1))$、$overline(X)^((2)) -> mu^((2))$ 以及 $S/n^((2)) -> Sigma$，故 (12.5.4) 中的准则 $v$ 变为
#eqn("12.5.7", $ u &= (mu^((1)) - mu^((2)))' Sigma^(-1) X - 1/2 (mu^((1)) - mu^((2)))' Sigma^(-1) (mu^((1)) + mu^((2))) \
    &= [X - 1/2 (mu^((2)) - mu^((1)))]' Sigma^(-1) (mu^((1)) - mu^((2))), $)
这恰是 (12.3.7) 所指定的 $u$，其在 $pi_1$ 中具有密度 $N_1 (1/2 Delta^2, Delta^2)$，在 $pi_2$ 中具有 $N_1 (-1/2 Delta^2, Delta^2)$。因此有如下结果：

#thm("12.5.2")[当 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时，(12.5.4) 所给准则 $v$ 变为 (12.5.7) 所指定的 $u$，其在 $pi_1$ 中具有单变量正态密度 $N_1 (1/2 Delta^2, Delta^2)$，在 $pi_2$ 中具有 $N_1 (-1/2 Delta^2, Delta^2)$，其中 $Delta^2$ 为 (12.3.8) 所给 Mahalanobis 距离。当 $X in A_1$ 时把当前观测向量 $X$ 分给 $pi_1$，当 $X in A_2$ 时分给 $pi_2$，其中 $A_1: u >= k$、$A_2: u < k$，$k = ln (C(1 | 2) q_2)/(C(2 | 1) q_1)$，$q_1$ 与 $q_2$ 分别为选取总体 $pi_1$ 与 $pi_2$ 的先验概率，$C(2 | 1)$ 与 $C(1 | 2)$ 表示与误分类相关的代价或损失。]

实际情形中，当 $n_1$ 与 $n_2$ 较大时，可用样本值 $n^((2)) (overline(X)^((1)) - overline(X)^((2)))' S^(-1) (overline(X)^((1)) - overline(X)^((2)))$ 替换定理 12.5.2 中的 $Delta^2$，其中 $S = S_1 + S_2$，$n^((2)) = n_1 + n_2 - 2$，并利用 (12.5.7) 所指定的准则 $u$ 把给定向量 $X$ 分给 $pi_1$ 与 $pi_2$。这里假定 $q_1, q_2, C(2 | 1), C(1 | 2)$ 已知。

#heading(level: 3, outlined: true, bookmarked: true)[12.5.3　来自 $pi_1$ 或 $pi_2$ 的新样本]

如例 12.3.1 与 12.3.2，假设有来自 $pi_1: N_p (mu^((1)), Sigma)$ 或 $pi_2: N_p (mu^((2)), Sigma)$（$Sigma > O$）的容量为 $n_3$ 的简单随机样本。令新样本为 $X_1^((3)), dots, X_(n_3)^((3))$，则 $p times n_3$ 样本矩阵、样本均值 $overline(X)^((3)) = 1/n_3 sum_(j=1)^(n_3) X_j^((3))$、$p times n_3$ 样本均值矩阵以及样本乘积和矩阵如下：
#eqn("12.5.8", $ X^((3)) = [X_1^((3)), dots, X_(n_3)^((3))], quad overline(X)^((3)) = [overline(X)^((3)), overline(X)^((3)), dots, overline(X)^((3))], $)
#ceq($ S_3 = [X^((3)) - overline(X)^((3))][X^((3)) - overline(X)^((3))]' = (s_(i j)^((3))), quad s_(i j)^((3)) = sum_(k=1)^(n_3) (x_(i k)^((3)) - overline(x)_i^((3)))(x_(j k)^((3)) - overline(x)_j^((3))). $)
由此第三样本得到的无偏估计为 $hat(Sigma) = S_3/(n_3 - 1)$，因为 $EE[hat(Sigma)] = Sigma$。由三个样本得到的 $Sigma$ 的合并估计为
#eqn("12.5.9", $ (S_1 + S_2 + S_3)/(n_1 + n_2 + n_3 - 3) equiv S/n^((3)), quad S = S_1 + S_2 + S_3, quad n^((3)) = n_1 + n_2 + n_3 - 3. $)
则对应于 (12.3.4) 的准则变为：
#eqn("12.5.10", $ A_1: w >= k quad "and" quad A_2: w < k, quad k = ln (C(1 | 2) q_2)/(C(2 | 1) q_1), $)
其中
#eqn("12.5.11", $ w = n^((3)) [overline(X)^((3)) - 1/2 (overline(X)^((1)) + overline(X)^((2)))]' S^(-1) (overline(X)^((1)) - overline(X)^((2))) $)
$S = S_1 + S_2 + S_3$，$n^((3)) = n_1 + n_2 + n_3 - 3$，$overline(X)^((3))$ 为来自 $pi_1: N_p (mu^((1)), Sigma)$ 或 $pi_2: N_p (mu^((2)), Sigma)$（$Sigma > O$）的第三样本的样本平均。因此分类规则如下：
#eqn("12.5.12", $ A_1: w >= k quad "and" quad A_2: w < k, quad k = ln (C(1 | 2) q_2)/(C(2 | 1) q_1), $)
$w$ 如 (12.5.11) 所定义。即若 $w >= k$ 则把新样本分给 $pi_1$，若 $w < k$ 则分给 $pi_2$。

如 12.5.2 节所解释，当 $n_j -> infinity$（$j = 1, 2$）时 $overline(X)^((i)) -> mu^((i))$（$i = 1, 2$），并且虽然 $n_3$ 通常有限，但当 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时有 $n^((3)) -> infinity$ 且 $S/n^((3)) -> Sigma$。因此，(12.5.11) 所给准则 $w$ 在 $n_1$ 与 $n_2$ 较大时收敛到 $w_1$，其中
#eqn("12.5.13", $ w_1 = [overline(X)^((3)) - 1/2 (mu^((1)) + mu^((2)))]' Sigma^(-1) (mu^((1)) - mu^((2))). $)
与 (12.3.7) 所指定的 $u$ 相比，唯一差别是 $u$ 中的 $X$ 在 $w_1$ 中换成了 $overline(X)^((3))$。因此 $u$ 中的方差将乘以 $1/n_3$，渐近分布如下：
#eqn("12.5.14", $ w_1 | pi_1 ~ N_1 (1/2 Delta^2, 1/n_3 Delta^2) quad "and" quad w_1 | pi_2 ~ N_1 (-1/2 Delta^2, 1/n_3 Delta^2), $)
当 $n_1 -> infinity$ 且 $n_2 -> infinity$ 时成立。

#thm("12.5.3")[考虑两个总体 $pi_1: N_p (mu^((1)), Sigma)$ 与 $pi_2: N_p (mu^((2)), Sigma)$，$Sigma > O$，以及分别来自这两个总体的容量为 $n_1$ 与 $n_2$ 的简单随机样本。假设有来自 $pi_1$ 或 $pi_2$ 的容量为 $n_3$ 的简单随机样本。为把第三样本分给 $pi_1$ 或 $pi_2$，所用准则为 (12.5.11) 所给 $w$。则当 $n_i -> infinity$（$i = 1, 2$）时，$w$ 的渐近分布为 (12.5.13) 所指定的 $w_1$ 的分布，分类区域由 (12.5.12) 给出。]

实际情形中，当样本量 $n_1$ 与 $n_2$ 较大时，可用其样本类似量替换 $Delta^2$，然后利用 (12.5.14) 作出决策。结果显示，求 $w$ 的精确密度相当困难。

#exmp("12.5.1")[某牛奶收集与分发中心收集并向社区出售当地农户供应的牛奶，剩余（若有）运往附近城市。该地区有两种奶牛：一些农户只养 Jersey 牛，另一些只养 Holstein 牛。取等量牛奶样本并评估以下特征：$x_1$ 为脂肪含量，$x_2$ 为葡萄糖含量，$x_3$ 为蛋白质含量。已知对 Jersey 牛，$X' = (x_1, x_2, x_3)$ 正态分布为 $X ~ N_3 (mu^((1)), Sigma)$，$Sigma > O$；对 Holstein 牛，$X ~ N_3 (mu^((2)), Sigma)$，$Sigma > O$，$mu^((1)) != mu^((2))$，并假定协方差矩阵 $Sigma$ 相同。这些未知参数基于 100 个 Jersey 牛样本与 102 个 Holstein 牛样本（所有样本体积相同）进行估计。以下是用标准记号汇总的数据，其中 $S_1$ 与 $S_2$ 为样本乘积和矩阵：
#ceq($ overline(X)^((1)) = mat(2; 1; 2), quad overline(X)^((2)) = mat(1; 2; 2), quad S_1 = mat(50, -50, 50; -50, 100, 0; 50, 0, 150), quad S_2 = mat(150, -150, 150; -150, 300, 0; 150, 0, 450). $)
三位农户刚刚送来他们的牛奶供应：(1) 从第一位农户的供应中采集样本 $X_1$ 并评估；(2) 从第二位农户的供应中采集样本 $X_2$ 并评估；(3) 从第三位农户的供应中采集 5 个随机样本，样本平均为 $overline(X)$。数据为
#ceq($ X_1 = mat(2; 1; 1), quad X_2 = mat(1; 1; 2), quad overline(X) = mat(2; 2; 1), quad n = 5. $)
把 $X_1$、$X_2$ 以及容量为 5 的样本分类为来自 Jersey 牛或 Holstein 牛。]

#sol[需作如下预备计算：
#ceq($ S/(n_1 + n_2 - 2) = (S_1 + S_2)/(n_1 + n_2 - 2) = (S_1 + S_2)/200 = mat(1, -1, 1; -1, 2, 0; 1, 0, 3), quad (S/200)^(-1) = mat(6, 3, -2; 3, 2, -1; -2, -1, 1), $)
#ceq($ overline(X)^((1)) - overline(X)^((2)) = mat(1; -1; 0), quad overline(X)^((1)) + overline(X)^((2)) = mat(3; 3; 4). $)
于是
#ceq($ (overline(X)^((1)) - overline(X)^((2)))' (S/200)^(-1) = [1, -1, 0] mat(6, 3, -2; 3, 2, -1; -2, -1, 1) = [3, 1, -1], $)
#ceq($ 1/2 (overline(X)^((1)) - overline(X)^((2)))' (S/200)^(-1) (overline(X)^((1)) + overline(X)^((2))) = 1/2 [3, 1, -1] mat(3; 3; 4) = 4, $)
#ceq($ (overline(X)^((1)) - overline(X)^((2)))' (S/200)^(-1) X = [3, 1, -1] X = 3 x_1 + x_2 - x_3 => w = 3 x_1 + x_2 - x_3 - 4, $)
其中 $w$ 由 (12.5.11) 给出。回答 (1) 时，把 $X_1$ 代入 $w$ 中的 $X$。即 $X_1$ 处的 $w$ 为 $3(2) + 1 - 1 - 4 = 2 > 0$。故把 $X_1$ 分给 Jersey 牛。回答 (2) 时，把 $w$ 中的 $X$ 换为 $X_2$，即 $3(1) + 1 - 2 - 4 = -2 < 0$。故把 $X_2$ 分给 Holstein 牛。回答 (3) 时，把 $w$ 中的 $X$ 换为 $overline(X)$。即 $3(2) + 2 - 1 - 4 = 3 > 0$。因此把此样本分类为来自 Jersey 牛。]
