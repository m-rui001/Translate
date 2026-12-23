#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[14.1　引言]

本章沿用前几章记号。小写字母 $x, y, dots.c$ 表示实标量变量（数学或随机变量）；大写字母 $X, Y, dots.c$ 表示实矩阵变量（方阵或矩形矩阵）；字母上方波浪号（如 $tilde(x), tilde(y), tilde(X), tilde(Y)$）表示复域变量。常矩阵记作 $A, B, C$ 等，除强调复域外不加波浪号。方阵 $A$ 的行列式记作 $|A|$ 或 $"det"(A)$，复情形其绝对值或模记作 $|"det"(A)|$。未说明时方阵阶取 $p times p$。复域满秩矩阵 $A$ 的 $A A^*$ 为 Hermitian 正定，星号表示复共轭转置。$d X$ 表示矩阵 $X$ 全部不同元素微分的楔积：若 $p times q$ 矩阵 $X = (x_(i j))$，则 $d X = ∧_(i=1)^p ∧_(j=1)^q d x_(i j)$；复矩阵 $tilde(X) = X_1 + i X_2$（$i = sqrt(-1)$）的 $d tilde(X) = d X_1 ∧ d X_2$。

#heading(level: 3, outlined: true, bookmarked: true)[14.1.1　轮廓]

本章讨论两个主题：轮廓分析与生长曲线。先考虑轮廓分析，只考虑三种类型的轮廓。例如考察某社区六户家庭在某杂货店的支出。假设他们每周六采购一次。考虑长期平均在四类物品上的支出：物品 (1) 蔬菜；物品 (2) 烘焙食品；物品 (3) 肉制品；物品 (4) 清洁用品。令 $mu_(i j)$ 表示第 $j$ 户家庭在长期平均下于第 $i$ 类物品上的期望支出，$j = 1, 2, 3, 4, 5, 6$，$i = 1, 2, 3, 4$。这些购买的金额在图 14.1.1 中表示为点；为看清模式，用直线连接这些点（直线并非图本身的一部分）。由模式或轮廓可注意到：家庭 $F_1, F_2, F_3, F_4$ 具有平行轮廓；$F_1$ 与 $F_4$ 的轮廓重合；$F_5$ 具有常数轮廓或相对于基线轮廓水平；$F_6$ 的轮廓不属于相对于其他轮廓的任何类别。

#fig14_1_1()

此情形中，称 $F_1, F_2, F_3, F_4$ 的轮廓为“平行轮廓”，其中 $F_1$ 与 $F_4$ 的轮廓为“重合轮廓”。$F_5$ 具有常数轮廓或“水平轮廓”。下面从平行轮廓开始更详细地研究这些模式。

#heading(level: 2, outlined: true, bookmarked: true)[14.2　平行轮廓]

设 $mu_(i j)$ 为第 $j$ 户家庭在第 $i$ 类物品上购买的期望金额。一般地，若物品用实标量变量 $x_(1 j), dots, x_(p j)$ 表示，则 $mu_(i j) = EE[x_(i j)]$，$i = 1, dots, p$，$j = 1, dots, k$。因此有 $k$ 个 $p$ 元总体。物品或变量可为定量或定性。$p$ 类物品可以是 $p$ 种不同兴奋剂，响应可为运动员表现的期望提高；$p$ 类物品也可以是 $p$ 种不同动物饲料，响应可为期望增重，等等。$mu_(i j)$（期望响应）可为定量，或定性但可转换为定量读数。若物品是女士服装上的各种颜色组合，第一位观察者 $F_1$ 对某颜色组合的响应可能是“非常悦目”，第二位观察者 $F_2$ 的响应可能是“一般”，等等；这些评估可例如量化为 0 到 10 标度上的读数。

先从 $k = 2$（两个 $p$ 元总体）开始，令响应为
#ceq($ M_1 = mat(mu_(11); mu_(21); dots.v; mu_(p 1)) quad "and" quad M_2 = mat(mu_(12); mu_(22); dots.v; mu_(p 2)). $)
则平行轮廓的含义是什么？可施加条件 $mu_(12) - mu_(11) = mu_(22) - mu_(21)$、$mu_(22) - mu_(21) = mu_(32) - mu_(31)$ 等，这等价于说
#eqn("14.2.1", $ mu_(j - 1, 2) - mu_(j - 1, 1) = mu_(j 2) - mu_(j 1) => mu_(j 1) - mu_(j - 1, 1) = mu_(j 2) - mu_(j - 1, 2), quad j = 2, dots, p. $)
条件 (14.2.1) 可用矩阵记号表示。令 $C$ 为如下 $(p - 1) times p$ 矩阵：
#eqn("14.2.2", $ C = mat(-1, 1, 0, dots.c, 0, 0; 0, -1, 1, dots.c, 0, 0; dots.v, dots.v, dots.v, , dots.v, dots.v; 0, dots.c, 0, -1, 1, 0; 0, 0, dots.c, 0, -1, 1) => C M_1 = mat(-mu_(11) + mu_(21); -mu_(21) + mu_(31); dots.v; -mu_(p - 1, 1) + mu_(p 1)), quad C M_2 = mat(-mu_(12) + mu_(22); -mu_(22) + mu_(32); dots.v; -mu_(p - 1, 2) + mu_(p 2)). $)
则 $C M_1 = C M_2$。因此“平行轮廓”意味着 $C M_1 = C M_2$，可检验假设 $C M_1 = C M_2$ 对 $C M_1 != C M_2$ 以判断轮廓是否平行。为避免混淆，用 $X$ 与 $Y$ 表示两个向量，并令 $M_1 = EE[X]$、$M_2 = EE[Y]$，即
#eqn("14.2.3", $ X = mat(x_1; x_2; dots.v; x_p), quad Y = mat(y_1; y_2; dots.v; y_p), quad EE[X] = M_1 = mat(mu_(11); mu_(21); dots.v; mu_(p 1)), quad EE[Y] = M_2 = mat(mu_(12); mu_(22); dots.v; mu_(p 2)). $)
为检验假设，需对 $X$ 与 $Y$ 假定某些分布。令 $X$ 与 $Y$ 为独立分布的实 Gaussian $p$ 元变量，$X ~ N_p (M_1, Sigma)$，$Y ~ N_p (M_2, Sigma)$，$Sigma > O$。注意 $(p - 1) times p$ 矩阵 $C$ 满秩 $p - 1$。应用第 3 章已得结果，
#eqn("14.2.4", $ C X ~ N_(p - 1) (C M_1, C Sigma C') quad "and" quad C Y ~ N_(p - 1) (C M_2, C Sigma C'). $)
假设有来自 $X$ 的容量为 $n_1$ 的简单随机样本与来自 $Y$ 的容量为 $n_2$ 的简单随机样本，样本值分别为 $X_1, dots, X_(n_1)$ 与 $Y_1, dots, Y_(n_2)$。令样本平均为 $overline(X)$ 与 $overline(Y)$，样本矩阵为粗体 $X$ 与 $Y$，样本均值矩阵为 $overline(X)$ 与 $overline(Y)$，偏差矩阵为 $X_d$、$Y_d$，样本乘积和矩阵为 $S_1 = X_d X'_d$、$S_2 = Y_d Y'_d$。这些量如下：
#ceq($ X = [X_1, dots, X_(n_1)] = mat(x_(11), x_(12), dots.c, x_(1 n_1); x_(21), x_(22), dots.c, x_(2 n_1); dots.v, dots.v, dots.v, dots.v; x_(p 1), x_(p 2), dots.c, x_(p n_1)), quad overline(X) = mat(sum_(j=1)^(n_1) x_(1 j)/n_1; sum_(j=1)^(n_1) x_(2 j)/n_1; dots.v; sum_(j=1)^(n_1) x_(p j)/n_1) = mat(overline(x)_1; overline(x)_2; dots.v; overline(x)_p), $)
#ceq($ overline(X) = [overline(X), overline(X), dots, overline(X)], quad X_d = X - overline(X), quad S_1 = X_d X'_d, $)
$Y$ 情形有类似表达式，其平方与交叉乘积矩阵记作 $S_2 = Y_d Y'_d$。注意 $overline(X) ~ N_p (M_1, 1/n_1 Sigma)$，$Sigma > O => C overline(X) ~ N_(p - 1) (C M_1, 1/n_1 C Sigma C')$。类似 $C overline(Y) ~ N_(p - 1) (C M_2, 1/n_2 C Sigma C')$。$C X$ 与 $C Y$ 的平方与交叉乘积矩阵分别为 $C S_1 C'$ 与 $C S_2 C'$。由于 $X$ 与 $Y$ 独立分布，
#eqn("14.2.5", $ overline(X) - overline(Y) ~ N_p (M_1 - M_2, (1/n_1 + 1/n_2) Sigma) => C overline(X) - C overline(Y) ~ N_(p - 1) (C (M_1 - M_2), (1/n_1 + 1/n_2) C Sigma C'). $)
$Sigma$ 的无偏估计为 $hat(Sigma) = 1/(n_1 + n_2 - 2) (S_1 + S_2)$，Hotelling $T^2$ 统计量为
#eqn("14.2.6", $ T^2 = (1/n_1 + 1/n_2)^(-1) (overline(X) - overline(Y))' C' [(C hat(Sigma) C')^(-1)] C (overline(X) - overline(Y)). $)
通常检验基于 Hotelling $T^2$ 统计量。不过参阅 6.3.1 与 6.3.3 节，我们使用基于实 2 型 beta 随机变量的统计量。因此，注意到 $n_1 + n_2 - p = (n_1 + n_2 - 2) + 1 - (p - 1)$，在假设 $H_(o 1): C M_1 = C M_2$ 下，
#eqn("14.2.7", $ w = (n_1 + n_2 - p)/(p - 1) (1/n_1 + 1/n_2)^(-1) (overline(X) - overline(Y))' C' (C (S_1 + S_2) C')^(-1) C (overline(X) - overline(Y)) ~ F_(p - 1, n_1 + n_2 - p). $)
因此，为检验假设 $H_(o 1): C M_1 = C M_2$ 对 $C M_1 != C M_2$，若 (14.2.7) 的 $w$ 观测值大于或等于 $F_(p - 1, n_1 + n_2 - p, alpha)$（$F_(p - 1, n_1 + n_2 - p)$ 分布的上侧 $100 alpha%$ 分位点）则拒绝 $H_(o 1)$。

#exmp("14.2.1")[以下是来自共享同一协方差矩阵 $Sigma > O$ 的三元 Gaussian 总体的独立观测样本，容量分别为 $n_1 = 4$ 与 $n_2 = 5$。在 5% 显著性水平下检验假设 $H_o: C M_1 = C M_2$：
#ceq($ "样本 1：" quad X_1 = mat(1; 0; -1), X_2 = mat(1; 1; 1), X_3 = mat(1; -1; 2), X_4 = mat(1; 0; 2); $)
#ceq($ "样本 2：" quad Y_1 = mat(0; -1; -1), Y_2 = mat(1; 1; 2), Y_3 = mat(-1; 2; 1), Y_4 = mat(1; 2; -2), Y_5 = mat(-1; 1; 0). $)]

#sol[先计算 $2 times 3$ 矩阵 $C$ 以及 $overline(X), overline(Y), S_1, S_2$：
#ceq($ C = mat(-1, 1, 0; 0, -1, 1), quad overline(X) = 1/4 sum_(j=1)^4 X_j = mat(1; 0; 1), quad overline(Y) = 1/5 sum_(j=1)^5 Y_j = mat(0; 1; 0), $)
#ceq($ S_1 = mat(0, 0, 0; 0, 2, -1; 0, -1, 6), quad S_2 = mat(4, 0, -1; 0, 6, 1; -1, 1, 10), quad S_1 + S_2 = mat(4, 0, -1; 0, 8, 0; -1, 0, 16), $)
#ceq($ C (S_1 + S_2) C' = mat(12, -7; -7, 24), quad [C (S_1 + S_2) C']^(-1) = 1/239 mat(24, 7; 7, 12), $)
#ceq($ overline(X) - overline(Y) = mat(1; -1; 1), quad (1/n_1 + 1/n_2)^(-1) = 20/9. $)
因此
#ceq($ w = (n_1 + n_2 - p)/(p - 1) (1/n_1 + 1/n_2)^(-1) (overline(X) - overline(Y))' C' [C (S_1 + S_2) C']^(-1) C (overline(X) - overline(Y)) = 6/2 (9/239) (88) = 2.45. $)
由 $alpha = 0.05$ 的表值 $F_(p - 1, n_1 + n_2 - p, alpha) = F_(2, 6, 0.05) = 5.14 > 2.45$，故在 5% 显著性水平下不拒绝假设 $H_(o 1): C M_1 = C M_2$。]

#heading(level: 2, outlined: true, bookmarked: true)[14.3　重合轮廓]

沿用 14.2 节记号，若 $mu_(i 1) = mu_(i 2)$（$i = 1, dots, p$），则两个轮廓重合，这等价于假定 $H_(o 2): M_1 = M_2$。若 $p times 1$ 实向量 $X$ 与 $Y$ 满足 $X ~ N_p (M_1, Sigma)$、$Y ~ N_p (M_2, Sigma)$，$Sigma > O$，且总体独立分布，这是两个具有共同未知协方差矩阵的独立 Gaussian 总体中均值向量相等的检验，第 6 章已讨论，通常用 Hotelling $T^2$ 检验。我们将使用基于实标量 2 型 beta 变量的统计量，6.3.1 与 6.3.3 节已考虑。给定来自这些正态总体的容量为 $n_1$ 与 $n_2$ 的样本，令 $overline(X), overline(Y)$ 为样本均值，$S_1, S_2$ 为样本平方与交叉乘积矩阵，假设 $H_(o 2)$ 下的检验统计量（记作 $w_1$）如下：
#eqn("14.3.1", $ w_1 = (n_1 + n_2 - 1 - p)/p (1/n_1 + 1/n_2)^(-1) (overline(X) - overline(Y))' (S_1 + S_2)^(-1) (overline(X) - overline(Y)) ~ F_(p, n_1 + n_2 - 1 - p). $)
因此，若 $w_1$ 的观测值大于或等于 $F_(p, n_1 + n_2 - 1 - p, alpha)$（自由度为 $p$ 与 $n_1 + n_2 - 1 - p$ 的 $F$ 分布的上侧 $100 alpha%$ 分位点），则拒绝总体均值向量相等的假设或假设 $H_(o 2): M_1 = M_2$。

#exmp("14.3.1")[用例 14.2.1 提供的数据及相同假定，检验两个轮廓重合的假设，即检验 $H_(o 2): M_1 = M_2$。]

#sol[由例 14.2.1 的解答，$n_1 = 4$，$n_2 = 5$，
#ceq($ overline(X) = mat(1; 0; 1), quad overline(Y) = mat(0; 1; 0), quad S_1 = mat(0, 0, 0; 0, 2, -1; 0, -1, 6), quad S_2 = mat(4, 0, -1; 0, 6, 1; -1, 1, 10), $)
故
#ceq($ S_1 + S_2 = mat(4, 0, -1; 0, 8, 0; -1, 0, 16), quad (S_1 + S_2)^(-1) = 1/510 mat(128, 0, 8; 0, 64, 0; 8, 0, 32), quad p = 3, quad n_1 + n_2 - 1 - p = 5, $)
其中 $|S_1 + S_2| = 510$。于是检验统计量的观测值（仍记作 $w_1$）为
#ceq($ w_1 &= (n_1 + n_2 - 1 - p)/p (1/n_1 + 1/n_2)^(-1) (overline(X) - overline(Y))' (S_1 + S_2)^(-1) (overline(X) - overline(Y)) \
    &= 5/3 times 20/9 times 1/504 [1, -1, 1] mat(128, 0, 8; 0, 64, 0; 8, 0, 32) mat(1; -1; 1) \
    &= 23900/13608 \
    &= 1.76. $)
由表值 $F_(p, n_1 + n_2 - 1 - p, alpha) = F_(3, 5, 0.05) = 5.41 > 1.76$，故在 5% 显著性水平下不拒绝 $M_1 = M_2$ 对自然备择 $M_1 != M_2$。]

#heading(level: 3, outlined: true, bookmarked: true)[14.3.1　重合轮廓的条件假设]

若已知两个轮廓平行，则第二个轮廓要么位于第一个上方，要么位于下方；两个轮廓相等当且仅当 $M_1$ 中元素之和等于 $M_2$ 中元素之和。使用此论证须谨慎，必须知道两个轮廓确实平行。若两轮廓平行的假设不被拒绝，并不必然意味着它们平行，只意味着偏离平行不显著。因此，基于元素之和的重合检验并非完全合理；这里讨论的检验不是重合检验，而只是检验“$M_1$ 中元素之和等于 $M_2$ 中元素之和”的假设。注意无论轮廓是否重合，该等式都可能成立。$M_1$ 中元素之和为 $J' M_1$，$M_2$ 中元素之和为 $J' M_2$，其中 $J' = (1, 1, dots, 1)$。在独立且 $X ~ N_p (M_1, Sigma)$、$Y ~ N_p (M_2, Sigma)$、$Sigma > O$ 下，有 $J' overline(X) ~ N_1 (J' M_1, 1/n_1 J' Sigma J)$、$J' overline(Y) ~ N_1 (J' M_2, 1/n_2 J' Sigma J)$，因而
#eqn("14.3.2", $ &t^2 \
    &= (n_1 + n_2 - 2) ((n_1 n_2)/(n_1 + n_2)) [J' (overline(X) - overline(Y)) - J' (M_1 - M_2)] \
    &quad times [J' (S_1 + S_2) J]^(-1) [J' (overline(X) - overline(Y)) - J' (M_1 - M_2)], $)
在假设 $H_(o 3): J' M_1 - J' M_2 = 0$ 下，$t$ 服从自由度为 $n_1 + n_2 - 2$ 的学生 $t$ 分布，$t^2 ~ F_(1, n_1 + n_2 - 2)$。因此可用自由度 $n_1 + n_2 - 2$ 的学生 $t$ 统计量或自由度 $1$ 与 $n_1 + n_2 - 2$ 的 $F$ 统计量对 $M_1$ 与 $M_2$ 元素和相等的假设作决策。

#exmp("14.3.2")[用例 14.2.1 的数据检验假设 $J' M_1 = J' M_2$，即 $M_1$ 与 $M_2$ 中元素之和相等。]

#sol[此情形 $n_1 + n_2 - 2 = 7$，$(n_1 n_2)/(n_1 + n_2) = 9/20$，
#ceq($ J' (overline(X) - overline(Y)) = [1, 1, 1] mat(1; -1; 1) = 1, quad J' (S_1 + S_2) J = [1, 1, 1] mat(4, 0, -1; 0, 8, 0; -1, 0, 16) mat(1; 1; 1) = 26. $)
故 (14.3.2) 中 $t^2$ 的观测值为 $t^2 = 7 (9/20) (1/26) = 0.121$，而 $F_(1, 7, 0.05) = 5.59 > 0.121$。因此 $M_1$ 与 $M_2$ 元素和相等的假设在 5% 显著性水平下不被拒绝。]

#heading(level: 2, outlined: true, bookmarked: true)[14.4　水平轮廓]

当图形相对于基线水平或 $M_1$ 中所有元素相等时，出现水平轮廓。因此该假设只涉及一个总体。若有两个总体，可考虑均值向量 $M_1$ 与 $M_2$ 相等，或检验 $M_1$ 与 $M_2$ 各自元素之和是否相等。当零假设不被拒绝时，$M_1$ 中的和可能不同于 $M_2$ 中的和；但若假定轮廓重合，则两和相等。于是可构造条件假设：在轮廓重合条件下两总体中的轮廓为水平。这样可把两个总体联系起来检验轮廓是否水平。令 $p times 1$ 向量 $X_j ~ N_p (M, Sigma)$，$Sigma > O$，$X_1, dots, X_n$ 与 $X_j$ iid。此情形有一个实 $p$ 元 Gaussian 总体与容量为 $n$ 的简单随机样本，$EE[X_j] = M$，$"Cov"(X_j) = Sigma$，$j = 1, dots, n$。令
#ceq($ M = mat(mu_1; mu_2; dots.v; mu_p), quad X_j = mat(x_(1 j); x_(2 j); dots.v; x_(p j)), quad overline(X) = mat(overline(x)_1; overline(x)_2; dots.v; overline(x)_p) = mat(sum_(j=1)^n x_(1 j)/n; sum_(j=1)^n x_(2 j)/n; dots.v; sum_(j=1)^n x_(p j)/n). $)
“水平轮廓”假设为 $H_(o 3): mu_1 = mu_2 = dots.c = mu_p = mu$（某 $mu$）。公共值 $mu$ 的估计为 $hat(mu) = 1/(n p) sum_(i=1)^p sum_(j=1)^n x_(i j)$，这是极大似然估计/估计量。则假设下 $hat(M)' = [hat(mu), hat(mu), dots, hat(mu)]$。检验此假设已在第 6 章考虑，检验基于统计量
#eqn("14.4.1", $ u = n (overline(X) - hat(M))' S^(-1) (overline(X) - hat(M)) ~ "2 型 beta" $)
假设 $H_(o 3)$ 下其参数为 $((p - 1)/2, (n - p + 1)/2)$，可更具体参阅与 (6.3.14) 相关的推导。因此在 $H_(o 3)$ 下
#eqn("14.4.2", $ (n - p + 1)/(p - 1) u ~ F_(p - 1, n - p + 1), $)
其中 $F_(p - 1, n - p + 1)$ 为自由度为 $p - 1$ 与 $n - p + 1$ 的实标量 $F$ 随机变量。若 (14.4.2) 所指定的 $F_(p - 1, n - p + 1)$ 观测值大于或等于 $F_(p - 1, n - p + 1, alpha)$（上侧 $100 alpha%$ 分位点）则拒绝 $H_(o 3)$。此检验已在第 6 章说明。

#heading(level: 3, outlined: true, bookmarked: true)[14.4.1　水平轮廓：两个独立 Gaussian 总体]

可利用 (14.4.1) 分别检验两个总体的水平轮廓。设总体及来自这些总体的简单随机样本如下：$X_j ~ N_p (M_1, Sigma)$，$Sigma > O$，$j = 1, dots, n_1$；$Y_j ~ N_p (M_2, Sigma)$，$Sigma > O$，$j = 1, dots, n_2$，两个独立 Gaussian 总体的 $Sigma$ 相同，且
#ceq($ EE[X_j] = M_1 = mat(mu_(11); mu_(21); dots.v; mu_(p 1)), quad j = 1, dots, n_1; quad EE[Y_j] = M_2 = mat(mu_(12); mu_(22); dots.v; mu_(p 2)), quad j = 1, dots, n_2. $)
当总体 $X$ 有水平轮廓时 $mu_(11) = mu_(21) = dots.c = mu_(p 1) = mu^((1))$；当总体 $Y$ 有水平轮廓时 $mu_(12) = mu_(22) = dots.c = mu_(p 2) = mu^((2))$，$mu^((1))$ 不必等于 $mu^((2))$。但若假定两总体轮廓重合，则 $mu^((1)) = mu^((2))$。此情形两总体相同，故可合并样本 $X_1, dots, X_(n_1)$ 与 $Y_1, dots, Y_(n_2)$，把合并样本视为来自 $N_p (M, Sigma)$（$Sigma > O$）的容量 $n_1 + n_2$ 的简单随机样本。于是可用 (14.4.1) 与 (14.4.2)（把 $n$ 换为 $n_1 + n_2$）作决策。也可不令 $mu^((1)) = mu^((2)) = mu$ 而由合并样本计算 $hat(mu)$ 或 $hat(M)$，利用 14.2 节定义的矩阵 $C$，考虑变换向量 $C Z_j$，$Z_j ~ N_p (M, Sigma)$，$Sigma > O$，$j = 1, dots, n_1 + n_2$，并把 $C overline(Z)$（$overline(Z) = 1/(n_1 + n_2) [X_1 + dots.c + X_(n_1) + Y_1 + dots.c + Y_(n_2)]$）用于 (14.4.1)。利用矩阵 $C$ 的一个优点是 $C hat(M) = O$，故由 (13.4.1)，此 $hat(M)$ 将消失，即 (14.4.1) 中的 $overline(X) - hat(M)$ 变为 $C overline(Z)$。于是假设 $H_(o 3): C' M = O$ 下的检验统计量（仍记作 $u$）为
#eqn("14.4.3", $ u = (n_1 + n_2)(C overline(Z) - O)' (C S_Z C')^(-1) (C overline(Z) - O) = (n_1 + n_2) overline(Z)' C' [(C S_Z C')^(-1)] C overline(Z) ~ "2 型 beta" $)
在假设 $H_(o 3)$ 下参数为 $((p - 1)/2, (n_1 + n_2 - p + 1)/2)$，其中 $S_Z$ 为合并样本的样本平方与交叉乘积矩阵。则在 $H_(o 3)$ 下
#eqn("14.4.4", $ (n_1 + n_2 - p + 1)/(p - 1) u ~ F_(p - 1, n_1 + n_2 - p + 1). $)
若 (14.4.4) 中 $F$ 统计量的观测值大于或等于 $F_(p - 1, n_1 + n_2 - p + 1, alpha)$（上侧 $100 alpha%$ 分位点），则在两总体轮廓重合条件下拒绝两个总体轮廓水平的假设。

#exmp("14.4.1")[用例 14.2.1 数据，在两总体轮廓重合条件下检验水平轮廓假设。]

#sol[此情形合并观测样本：$n_1 + n_2 = 4 + 5 = 9$，
#ceq($ sum_(j=1)^4 X_j + sum_(j=1)^5 Y_j = mat(4; 5; 4) => overline(Z) = 1/9 mat(4; 5; 4). $)
记合并样本为粗体 $Z$，合并样本均值矩阵为 $overline(Z)$，偏差矩阵为 $Z_d = Z - overline(Z)$，样本乘积和矩阵为 $S_Z = Z_d Z'_d$。计算得
#ceq($ S_Z = mat(56/9, -20/9, 11/9; -20/9, 92/9, -20/9; 11/9, -20/9, 164/9), quad C = mat(-1, 1, 0; 0, -1, 1), $)
#ceq($ C S_Z C' = 1/9 mat(188, -143; -143, 296), quad (C S_Z C')^(-1) = 9/35199 mat(296, 143; 143, 188), $)
#ceq($ C' (C S_Z C')^(-1) C = 9/35199 mat(296, -153, -143; -153, -108, 45; -143, 45, 188). $)
于是
#ceq($ u = (n_1 + n_2) overline(Z)' C' (C S_Z C')^(-1) C overline(Z) = 9 times 1/81 [4, 5, 4] (9/35199) mat(296, -153, -143; -153, -108, 45; -143, 45, 188) mat(4; 5; 4) = 0.005625, $)
#ceq($ (n_1 + n_2 - p + 1)/(p - 1) u = 7/2 u = 0.0197. $)
在零假设 $H_(o 3)$ 下 $F_(p - 1, n_1 + n_2 - p + 1) = F_(2, 7)$，查表 $alpha = 0.05$ 时 $F_(2, 7, 0.05) = 4.74 > 0.0197$，故在 5% 显著性水平下不拒绝两总体轮廓重合条件下水平轮廓的假设 $H_(o 3)$。]

#heading(level: 2, outlined: true, bookmarked: true)[14.5　推广到 $k$ 个总体]

设 $p times 1$ 实向量 $X_1, dots, X_k$ 独立分布，$X_j ~ N_p (M_j, Sigma)$，$Sigma > O$，$j = 1, dots, k$，所有总体共享 $Sigma$。考虑 14.2 节定义的 $(p - 1) times p$ 矩阵 $C$，其秩为 $p - 1$。令 $Z_j = C X_j$，$j = 1, dots, k$，则 $Z_j ~ N_(p - 1) (C M_j, C Sigma C')$，$(C Sigma C') > O$，$j = 1, dots, k$。则检验这 $k$ 个总体的“平行轮廓”等价于检验假设
#eqn("14.5.1", $ H_(o 1): C M_1 = C M_2 = dots.c = C M_k. $)
检验全部 $k$ 个总体的“重合轮廓”等价于检验假设
#eqn("14.5.2", $ H_(o 2): M_1 = M_2 = dots.c = M_k. $)
在轮廓重合条件下检验全部 $k$ 个总体的“水平轮廓”，等同于检验假设
#eqn("14.5.3", $ H_(o 3): C M_1 = C M_2 = dots.c = C M_k = O. $)
注意 $H_(o 1)$、$H_(o 2)$、$H_(o 3)$ 都是涉及多元总体均值向量相等的检验：$H_(o 1)$ 与 $H_(o 3)$ 中是 $(p - 1)$ 元 Gaussian 总体，$H_(o 2)$ 中是 $p$ 元 Gaussian 总体；所有情形总体协方差矩阵相同但未知。第 6 章已考虑此类检验，故不再讨论。所有这些检验都需注意一点：所有总体的测量单位必须相同，否则比较均值向量无意义。若涉及定性变量，应使用同一标度转换为定量变量，如全部改为 $[0, 10]$ 标度上的分值。
