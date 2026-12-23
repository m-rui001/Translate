#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[13.1　引言]

本章沿用前几章的记号。小写字母 $x, y, dots.c$ 表示实标量变量，无论是数学变量还是随机变量；大写字母 $X, Y, dots.c$ 表示实矩阵变量（数学变量或随机变量），无论方阵还是矩形矩阵。字母上方加波浪号（如 $tilde(x), tilde(y), tilde(X), tilde(Y)$）表示复域中的变量。常矩阵例如记作 $A, B, C$。常矩阵上不加波浪号，除非要强调矩阵在复域中。方阵 $A$ 的行列式记作 $|A|$ 或 $"det"(A)$；复情形中 $A$ 的行列式的绝对值或模记作 $|"det"(A)|$。未加说明时，方阵的阶取为 $p times p$。当 $A$ 为复域中的满秩矩阵时，$A A^*$ 为 Hermitian 正定，其中星号表示矩阵的复共轭转置。此外，$d X$ 表示矩阵 $X$ 全部不同元素微分的楔积。于是，令 $p times q$ 矩阵 $X = (x_(i j))$（$x_(i j)$ 为不同实标量变量），$d X = ∧_(i=1)^p ∧_(j=1)^q d x_(i j)$。对复矩阵 $tilde(X) = X_1 + i X_2$（$i = sqrt(-1)$，$X_1$ 与 $X_2$ 为实矩阵），$d tilde(X) = d X_1 ∧ d X_2$。

本章只考虑涉及实总体的方差分析（ANOVA）与多元方差分析（MANOVA）问题。尽管下面针对实变量情形的各步骤可容易地推广到复域，复域中方差分析方法体系的平行发展似乎尚未被考虑。为阐明程序中的各个步骤，先回顾单变量情形。关于标量变量情形方差分析技术的详细阐述，读者可参阅 Mathai 与 Haubold (2017)。我们将考虑单向分类（或完全随机设计）以及双向分类（无交互作用与有交互作用，或随机区组设计）的情形。有了这些基础，多元情形下结果的推导应更易理解。

十九世纪初，Gauss 与 Laplace 在分析天文数据时使用了可视为 ANOVA 前身的方法。但这一技术在 Ronald Fisher 1925 年初版的经典著作《Statistical Methods for Research Workers》中才趋于成熟。ANOVA 的原理在于把数据中存在的总变异分解为可归因于不同来源的变异。实际上被分解的是总变异而非总方差，后者是前者的一部分。因此该程序更恰当地应称为“变异分析”。如前所述，先考虑单向分类模型，然后推广到多元情形。

首先关注一种称为完全随机试验的试验设计。其术语最初源于农业试验。例如，基本试验单位称为“小区”，在农业背景下即一块土地；在人体上做试验时，小区对应一个人；在机器上做试验时，一台机器对应一个小区。在完全随机试验中，选取 $n_1 + n_2 + dots.c + n_k$ 个关于所有变异因素同质的小区，然后随机对它们施加 $k$ 种处理：第一种处理施加于 $n_1$ 个小区，第二种施加于 $n_2$ 个小区，直到第 $k$ 种处理施加于 $n_k$ 个小区。例如，若要研究 $k$ 种不同肥料对某种作物产量的影响，处理就是这 $k$ 种肥料；若试验研究 $k$ 个玉米品种的产量，则一种处理对应一个品种；若比较 $k$ 种教学方法，处理指一种教学方法，小区对应一名学生；若比较 $k$ 种药物治疗某种疾病的效果，处理就是一种药物，等等。若处理记为 $t_1, dots, t_k$，则对 $j = 1, dots, k$，处理 $t_j$ 被随机施加于 $n_j$ 个同质小区，或随机选取 $n_j$ 个同质小区并对它们施加处理 $t_j$。随机分配是为了避免可能的偏差或混杂因素的影响。然后对试验单位进行观测，度量这些处理的效果。例如在比较不同教学方法时，观测 $x_(i j)$ 可以是被施加第 $i$ 种教学方法的第 $j$ 名学生所得最终成绩；在比较 $k$ 个玉米品种时，观测 $x_(i j)$ 可以是接受第 $i$ 个品种的第 $j$ 个小区在收获时的玉米产量。因此这里 $i$ 表示处理编号，$j$ 表示接受第 $i$ 种处理的小区序号，$x_(i j)$ 为最终观测。对应的线性可加固定效应模型如下：
#eqn("13.1.1", $ x_(i j) = mu + alpha_i + e_(i j), quad j = 1, dots, n_i, quad i = 1, dots, k, $)
其中 $mu$ 为总效应，$alpha_i$ 为处理 $t_i$ 引起的对总效应的偏离，$e_(i j)$ 为随机分量，包含源于未知或未控制因素的全部贡献之和。设计试验时，小区的选取使其关于所有可能的变异因素同质。总效应 $mu$ 可解释为不存在 $alpha_i$ 时（或未施加处理 $t_i$、或处理 $t_i$ 无效果时）$x_(i j)$ 的总平均或期望值。所作的最简单假定是：对所有 $i, j$，$EE[e_(i j)] = 0$；对所有 $i, j$ 以及某正量 $sigma^2$，$"Var"(e_(i j)) = sigma^2 > 0$，其中 $EE[dot]$ 表示期望值算子。还假定 $mu, alpha_1, dots, alpha_k$ 均为未知常数。当 $alpha_1, dots, alpha_k$ 假定为随机变量时，模型 (13.1.1) 称为“随机效应模型”。以下只考虑固定效应模型。第一步是由数据估计未知量。由于未对 $e_(i j)$（从而对 $x_(i j)$）假定分布，采用最小二乘法估计参数。此情形必须极小化误差平方和
#ceq($ sum_(i j) e_(i j)^2 = sum_(i j) [x_(i j) - mu - alpha_i]^2. $)
应用微积分原理，令 $sum_(i j) e_(i j)^2$ 关于 $mu$ 的偏导数为零，再令其关于 $alpha_1, dots, alpha_k$ 的偏导数为零并解这些方程。此领域一种方便记号是用点表示求和。例如若对下标 $j$ 求和，则 $j$ 换为点，故 $sum_j x_(i j) equiv x_(i .)$；类似地，$sum_(i j) x_(i j) equiv x_(dot.c dot.c)$。于是
#ceq($ (partial)/(partial mu) (sum_(i j) e_(i j)^2) = 0 => -2 sum_(i j) [x_(i j) - mu - alpha_i] = 0 => sum_i [sum_j [x_(i j) - mu - alpha_i]] = 0, $)
即
#ceq($ sum_i [x_(i .) - n_i mu - n_i alpha_i] = 0 => x_(dot.c dot.c) - n_(dot.c) mu - sum_(i=1)^k n_i alpha_i = 0, $)
由于把 $alpha_i$ 取为处理 $t_i$ 对总效应的偏离，可不失一般性令 $sum_i n_i alpha_i = 0$。则 $x_(dot.c dot.c)/n_(dot.c)$ 是 $mu$ 的估计；用帽子表示估计/估计量，记 $hat(mu) = x_(dot.c dot.c)/n_(dot.c)$。注意例如 $alpha_1$ 出现在项 $(x_(11) - mu - alpha_1)^2 + dots.c + (x_(1 n_1) - mu - alpha_1)^2 = sum_j (x_(1 j) - mu - alpha_1)^2$ 中，而不出现在误差平方和的其他项中。因此对特定 $i$，
#ceq($ (partial)/(partial alpha_i) (sum_(i j) e_(i j)^2) = 0 => sum_j [x_(i j) - mu - alpha_i] = 0 => x_(i .) - n_i hat(mu) - n_i hat(alpha)_i = 0, $)
即 $hat(alpha)_i = x_(i .)/n_i - hat(mu)$。因此
#eqn("13.1.2", $ hat(mu) = 1/n_(dot.c) x_(dot.c dot.c) quad "and" quad hat(alpha)_i = 1/n_i x_(i .) - hat(mu). $)
把 $mu$ 与 $alpha_i$（$i = 1, dots, k$）的最小二乘估计代入误差平方和，得到最小二乘极小值。记该最小值为 $s^2$，
#eqn("13.1.3", $ s^2 &= sum_(i j) (x_(i j) - hat(mu) - hat(alpha)_i)^2 \
    &= sum_(i j) (x_(i j) - x_(dot.c dot.c)/n_(dot.c) - (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c)))^2 \
    &= sum_(i j) (x_(i j) - x_(i .)/n_i)^2 \
    &= sum_(i j) (x_(i j) - x_(dot.c dot.c)/n_(dot.c))^2 - sum_(i j) (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2. $)
展开平方时中间项变为 $-2 sum_(i j) (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2$，从而得到 (13.1.3) 中的表达式。此外有如下恒等式：
#ceq($ sum_(i j) (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2 = sum_(i=1)^k n_i (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2 = sum_i x_(i .)^2/n_i - x_(dot.c dot.c)^2/n_(dot.c). $)
现在考虑假设 $H_o: alpha_1 = alpha_2 = dots.c = alpha_k$，它等价于假设 $alpha_1 = alpha_2 = dots.c = alpha_k = 0$，因为按假定 $sum_i n_i alpha_i = 0$。如前进行，零假设 $H_o$ 下的最小二乘极小值（记作 $s_0^2$）为
#ceq($ s_0^2 = sum_(i j) (x_(i j) - x_(dot.c dot.c)/n_(dot.c))^2, $)
因此由假设或由 $alpha_j$ 的存在引起的平方和为 $s_0^2 - s^2 = sum_(i j) (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2$。于是总变异分解为
#ceq($ s_0^2 = [s_0^2 - s^2] + [s^2], quad sum_(i j) (x_(i j) - x_(dot.c dot.c)/n_(dot.c))^2 = sum_i n_i (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2 + sum_(i j) (x_(i j) - x_(i .)/n_i)^2, $)
即
#ceq($ "总变异" (s_0^2) = "由" alpha_j "引起的变异" (s_0^2 - s^2) + "残差变异" (s^2), $)
这正是变异分析原理。若对所有 $i, j$，$e_(i j) ~ N_1 (0, sigma^2)$，其中 $sigma^2 > 0$ 为常数，则由第 2 章与第 3 章讨论的二次型的卡方性与独立性可知：$s_0^2/sigma^2 ~ chi_(n_(dot.c) - 1)^2$，为自由度为 $n_(dot.c) - 1$ 的实卡方变量；在假设 $H_o$ 下 $[s_0^2 - s^2]/sigma^2 ~ chi_(k - 1)^2$；$s^2/sigma^2 ~ chi_(n_(dot.c) - k)^2$。其中由 $alpha_j$ 引起的平方和 $s_0^2 - s^2$ 与残差平方和 $s^2$ 在假设下独立分布。通常把这些结果列成表格，称为变异分析表或 ANOVA 表，格式如下：

#block(width: 100%, inset: (x: 0.5em, y: 0.4em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.1　单向分类的 ANOVA 表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.6pt)
#grid(columns: (auto, 1fr, 1fr, 1fr, 1fr), align: (left, center, center, center, center), row-gutter: 0.35em, column-gutter: 0.6em,
  [变异来源], [df], [SS], [MS], [$F$ 比],
  [处理], [$k - 1$], [$sum_i n_i (x_(i .)/n_i - x_(dot.c dot.c)/n_(dot.c))^2$], [$(s_0^2 - s^2)/(k - 1)$], [],
  [残差], [$n_(dot.c) - k$], [$sum_(i j) (x_(i j) - x_(i .)/n_i)^2$], [$s^2/(n_(dot.c) - k)$], [],
  [总计], [$n_(dot.c) - 1$], [$sum_(i j) (x_(i j) - x_(dot.c dot.c)/n_(dot.c))^2$], [], [],
)
]
其中 df 表示自由度，SS 表示平方和，MS 表示均方或平方的平均。通常最后一列包含 $F$ 比，即处理均方与残差均方之比，可据此判定是否拒绝零假设：若拒绝，则称检验统计量“显著”；若不拒绝，则称“不显著”。实标量变量情形的更多细节可参阅 Mathai 与 Haubold (2017)。基于对单向分类数据（或由完全随机设计获得的单变量数据）标量情形所作的简要回顾，现将概念推广到多元情形。

#heading(level: 2, outlined: true, bookmarked: true)[13.2　单向分类数据分析的多元情形]

把结果推广到多元情形与标量情形平行。考虑如下类型的模型：
#eqn("13.2.1", $ X_(i j) = M + A_i + E_(i j), quad j = 1, dots, n_i, quad i = 1, dots, k, $)
其中 $X_(i j), M, A_i, E_(i j)$ 均为 $p times 1$ 实向量：$X_(i j)$ 表示第 $i$ 组中的第 $j$ 个观测向量，或从接受第 $i$ 个处理向量的 $n_i$ 个小区得到的观测向量；$M$ 为总效应向量；$A_i$ 为第 $i$ 个处理向量引起的对 $M$ 的偏离向量，故 $sum_i n_i A_i = O$（因为取的是对总效应 $M$ 的偏离）；$E_(i j)$ 为随机分量向量，假定正态分布如下：对所有 $i, j$，$E_(i j) ~ N_p (O, Sigma)$，$Sigma > O$，其中 $Sigma$ 为正定协方差矩阵，即
#ceq($ "Cov"(E_(i j)) = EE[(E_(i j) - O)(E_(i j) - O)'] = EE[E_(i j) E'_(i j)] = Sigma > O quad "for all" i, j, $)
其中 $EE[dot]$ 表示期望值算子。正态性假定对检验假设与发展某些分布方面是必需的；不过多元变异分析也可不诉诸任何分布假定而建立。在实标量变量情形，我们极小化误差平方和，因为变异只涉及单个标量变量。在向量情形，若取 $E_(i j)$ 各元素平方之和 $E'_(i j) E_(i j)$ 并对所有 $i, j$ 求和，则只考虑了 $E_(i j)$ 各元素各自的变异；但向量情形中向量各元素之间存在联合变异，也须计入。因此应考虑全部平方项与交叉乘积项，即整个平方与交叉乘积矩阵。它由 $E_(i j) E'_(i j)$ 给出，故应考虑此矩阵并进行某种极小化。考虑
#eqn("13.2.2", $ sum_(i j) E_(i j) E'_(i j) = sum_(i j) [X_(i j) - M - A_i][X_(i j) - M - A_i]'. $)
为得到 $M$ 与 $A_i$（$i = 1, dots, k$）的估计，以极小化 $sum_(i j) E_(i j) E'_(i j)$ 的迹为准则。此迹中有形如 $[X_(i j) - M - A_i]'[X_(i j) - M - A_i]$ 的项。于是
#ceq($ (partial)/(partial M) "tr"(sum_(i j) E_(i j) E'_(i j)) &= sum_(i j) (partial)/(partial M) [X_(i j) - M - A_i]'[X_(i j) - M - A_i] \
    &= O \
    &=> sum_(i j) X_(i j) - n_(dot.c) M - sum_i n_i A_i \
    &= O \
    &=> hat(M) \
    &= 1/n_(dot.c) X_(dot.c dot.c), $)
注意到已假定 $sum_i n_i A_i = O$。现在对特定 $i$ 关于 $A_i$ 求 $sum_(i j) E_(i j) E'_(i j)$ 的迹的导数，有
#ceq($ (partial)/(partial A_i) "tr"(sum_(i j) E_(i j) E'_(i j)) &= (partial)/(partial A_i) sum_(i j) [X_(i j) - M - A_i]'[X_(i j) - M - A_i] \
    &= O \
    &=> sum_j [X_(i j) - M - A_i] \
    &= O \
    &=> hat(A)_i \
    &= 1/n_i X_(i .) - hat(M) \
    &= 1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c). $)
注意 $hat(M)$ 与 $hat(A)_i$（$i = 1, dots, k$）都只有一个临界向量。因此临界点或对应迹的极小值或极大值。但对任意 $M, A_i$，最大值出现在正无穷，故临界点 $(hat(M), hat(A)_i, i = 1, dots, k)$ 对应极小值。在这些估计处求值后，平方与交叉乘积矩阵（记作 $S$）如下：
#eqn("13.2.3", $ S &= sum_(i j) [X_(i j) - hat(M) - hat(A)_i][X_(i j) - hat(M) - hat(A)_i]' \
    &= sum_(i j) (X_(i j) - 1/n_i X_(i .))(X_(i j) - 1/n_i X_(i .))' \
    &= sum_(i j) (X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))(X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))' - sum_i n_i (1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))(1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))'. $)
注意如标量情形，中间项与最后一项将合并为上式中的第二项。现在施加假设 $H_o: A_1 = A_2 = dots.c = A_k = O$。注意 $A_j$ 相等自动意味着每个均为零，因为按模型 (13.2.1) 中的初始假定其加权和为零。在此假设下，模型为 $X_(i j) = M + E_(i j)$，按单变量情形进行，得到如下平方与交叉乘积矩阵（记作 $S_0$）：
#eqn("13.2.4", $ S_0 = sum_(i j) (X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))(X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))', $)
因此由 $A_i$ 引起的平方与交叉乘积矩阵为差
#eqn("13.2.5", $ S_0 - S = sum_(i j) n_i (1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))(1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))'. $)
于是多元数据的总变异有如下分解：
#ceq($ S_0 = [S_0 - S] + S, quad "总变异" = ["由" A_i "引起的变异"] + ["残差变异"], $)
#ceq($ sum_(i j) (X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))(X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))' &= sum_(i j) n_i (1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))(1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))' \
    &quad + sum_(i j) (X_(i j) - 1/n_i X_(i .))(X_(i j) - 1/n_i X_(i .))'. $)
在随机分量 $E_(i j) ~ N_p (O, Sigma)$（$Sigma > O$）的正态性假定下，由第 5 章的结果（$W_p (nu, Sigma)$ 表示自由度为 $nu$、参数矩阵为 $Sigma$ 的 Wishart 分布）有如下性质：
#ceq($ "总变异" = S_0 = sum_(i j) (X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))(X_(i j) - 1/n_(dot.c) X_(dot.c dot.c))', quad S_0 ~ W_p (n_(dot.c) - 1, Sigma); $)
#ceq($ "由" A_i "引起的变异" &= S_0 - S \
    &= sum_(i j) n_i (1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))(1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))', quad S_0 - S ~ W_p (k - 1, Sigma) quad "under" A_1 \
    &= dots.c \
    &= A_k \
    &= O; $)
#ceq($ "残差变异" = S = sum_(i j) (X_(i j) - 1/n_i X_(i .))(X_(i j) - 1/n_i X_(i .))', quad S ~ W_p (n_(dot.c) - k, Sigma). $)
可以把这些结果汇总成表格，称为多元变异分析表或 MANOVA 表，其中 df 表示相应 Wishart 分布的自由度，SSP 表示平方与交叉乘积矩阵。

#block(width: 100%, inset: (x: 0.5em, y: 0.4em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.2　多元变异分析（MANOVA）表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.4pt)
#grid(columns: (auto, 1fr, 2.4fr), align: (left, center, left), row-gutter: 0.35em, column-gutter: 0.6em,
  [变异来源], [df], [SSP],
  [处理], [$k - 1$], [$sum_(i j) [1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c)][1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c)]'$],
  [残差], [$n_(dot.c) - k$], [$sum_(i j) [X_(i j) - 1/n_i X_(i .)][X_(i j) - 1/n_i X_(i .)]'$],
  [总计], [$n_(dot.c) - 1$], [$sum_(i j) [X_(i j) - 1/n_(dot.c) X_(dot.c dot.c)][X_(i j) - 1/n_(dot.c) X_(dot.c dot.c)]'$],
)
]

#heading(level: 3, outlined: true, bookmarked: true)[13.2.1　若干性质]

来自第 $i$ 个样本或第 $i$ 组（或接受第 $i$ 种处理的小区）的样本值为 $X_(i 1), X_(i 2), dots, X_(i n_i)$。此情形平均为 $sum_(j=1)^(n_i) X_(i j)/n_i = X_(i .)/n_i$，第 $i$ 个样本平方与乘积矩阵为
#ceq($ S_i = sum_(j=1)^(n_i) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)'. $)
由第 5 章，当 $E_(i j) ~ N_p (O, Sigma)$、$Sigma > O$ 时 $S_i ~ W_p (n_i - 1, Sigma)$。于是残差平方与乘积矩阵（记作矩阵 $V$）可写作
#eqn("13.2.6", $ V &= sum_(i j) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)' \
    &= sum_(i=1)^k sum_(j=1)^(n_i) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)' \
    &= sum_(i=1)^k S_i \
    &= S_1 + S_2 + dots.c + S_k, $)
其中 $S_i ~ W_p (n_i - 1, Sigma)$，$i = 1, dots, k$，且 $S_i$ 独立分布，因为 $k$ 组的样本值在组内与组间相互独立分布。因此 $S ~ W_p (nu, Sigma)$，$nu = (n_1 - 1) + (n_2 - 1) + dots.c + (n_k - 1) = n_(dot.c) - k$。注意 $overline(X)_i = X_(i .)/n_i$ 有 $"Cov"(overline(X)_i) = 1/n_i Sigma$，故 $sqrt(n_i)(overline(X)_i - overline(X))$ 为 iid $N_p (O, Sigma)$，其中 $overline(X) = X_(dot.c dot.c)/n_(dot.c)$。则由处理或由 $A_i$ 引起的平方与乘积矩阵（记作 $U$）如下：
#ceq($ U = sum_(i=1)^k n_i (1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))(1/n_i X_(i .) - 1/n_(dot.c) X_(dot.c dot.c))' = sum_(i=1)^k n_i (overline(X)_i - overline(X))(overline(X)_i - overline(X))'. $)
由于 $sqrt(n_i)(overline(X)_i - overline(X))$ 为 iid $N_p (O, Sigma)$，$U ~ W_p (k - 1, Sigma)$。而且 $U$ 与 $V$ 独立分布。原因如下：向量 $X_(i j) - X_(i .)/n_i$ 与 $X_(i .)/n_i$ 独立分布，因为正态样本中样本均值与样本方差（协方差矩阵）独立；故 $U$ 与 $V$ 独立分布。因此有如下结果：

#thm("13.2.1")[在模型 (13.2.1) 及正态性假定 $E_(i j) ~ N_p (O, Sigma)$、$Sigma > O$ 下，$U ~ W_p (k - 1, Sigma)$，$V ~ W_p (n_(dot.c) - k, Sigma)$，且 $U$ 与 $V$ 独立分布。进一步，$U + V ~ W_p (n_(dot.c) - 1, Sigma)$。]

当然，即使没有正态性假定，$U$ 与 $V$ 的期望分别与 $Sigma$ 成比例，故可形成方差分析的多元类似。事实上 $"tr"(U)/("tr"(V))$ 或其类似量的行为像单变量 $F$ 统计量。可以证明关于均值向量相等、即 $A_1 = dots.c = A_k = O$ 的假设的渐近检验。下面考察似然比准则。

#heading(level: 2, outlined: true, bookmarked: true)[13.3　似然比准则]

设 $E_(i j) ~ N_p (O, Sigma)$，$Sigma > O$，并设有来自与 $k$ 种处理相关的 $k$ 个组、容量为 $n_1, dots, n_k$ 的简单随机样本。则似然函数 $L$ 如下：
#eqn("13.3.1", $ L = product_(i j) (e^(-1/2 (X_(i j) - M - A_i)' Sigma^(-1) (X_(i j) - M - A_i)))/((2 pi)^(p/2) |Sigma|^(1/2)) = (e^(-1/2 sum_(i j) (X_(i j) - M - A_i)' Sigma^(-1) (X_(i j) - M - A_i)))/((2 pi)^(p n_(dot.c)/2) |Sigma|^(n_(dot.c)/2)). $)
$M$ 的极大似然估计/估计量（MLE）为 $hat(M) = X_(dot.c dot.c)/n_(dot.c) = overline(X)$，$A_i$ 的为 $hat(A)_i = X_(i .)/n_i - hat(M)$。为了得到 $Sigma$ 的 MLE，先注意指数是实标量，故等于其迹；把 $M$ 与 $A_i$ 的 MLE 代入后，指数可表示为
#ceq($ -1/2 sum_(i j) [X_(i j) - hat(M) - hat(A)_i]' Sigma^(-1) [X_(i j) - hat(M) - hat(A)_i] &= -1/2 sum_(i j) "tr"((X_(i j) - X_(i .)/n_i)' Sigma^(-1) (X_(i j) - X_(i .)/n_i)) \
    &= -1/2 sum_(i j) "tr"(Sigma^(-1) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)'). $)
按第 3 章估计程序，得 $Sigma$ 的 MLE 为
#eqn("13.3.2", $ hat(Sigma) = 1/n_(dot.c) sum_(i j) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)'. $)
代入 $hat(M)$、$hat(A)_i$ 与 $hat(Sigma)$ 后，似然比准则 $lambda$ 中的指数变为 $-1/2 n_(dot.c) "tr"(I_p) = -1/2 n_(dot.c) p$。故一般模型下似然函数 $L$ 的最大值为
#eqn("13.3.3", $ max L = (e^(-(n_(dot.c) p)/2) n_(dot.c)^((n_(dot.c) p)/2))/((2 pi)^((n_(dot.c) p)/2) |sum_(i j) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)'|^(n_(dot.c)/2)). $)
在假设 $H_o: A_1 = A_2 = dots.c = A_p = O$ 下，模型为 $X_(i j) = M + E_(i j)$，$H_o$ 下 $M$ 的 MLE 仍为 $X_(dot.c dot.c)/n_(dot.c)$，$H_o$ 下 $hat(Sigma)$ 为 $1/n_(dot.c) sum_(i j) (X_(i j) - X_(dot.c dot.c)/n_(dot.c))(X_(i j) - X_(dot.c dot.c)/n_(dot.c))'$，故 $H_o$ 下似然最大值（记作 $max L_o$）为
#eqn("13.3.4", $ max L_o = (e^(-(n_(dot.c) p)/2) n_(dot.c)^((n_(dot.c) p)/2))/((2 pi)^((n_(dot.c) p)/2) |sum_(i j) (X_(i j) - X_(dot.c dot.c)/n_(dot.c))(X_(i j) - X_(dot.c dot.c)/n_(dot.c))'|^(n_(dot.c)/2)). $)
因此 $lambda$ 准则如下：
#eqn("13.3.5", $ lambda = (max L_o)/(max L) = (|sum_(i j) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)'|^(n_(dot.c)/2))/(|sum_(i j) (X_(i j) - X_(dot.c dot.c)/n_(dot.c))(X_(i j) - X_(dot.c dot.c)/n_(dot.c))'|^(n_(dot.c)/2)) = (|V|^(n_(dot.c)/2))/(|U + V|^(n_(dot.c)/2)), $)
其中
#ceq($ U = sum_(i j) (X_(i .)/n_i - X_(dot.c dot.c)/n_(dot.c))(X_(i .)/n_i - X_(dot.c dot.c)/n_(dot.c))', quad V = sum_(i j) (X_(i j) - X_(i .)/n_i)(X_(i j) - X_(i .)/n_i)', $)
在 $H_o$ 下 $U ~ W_p (k - 1, Sigma)$，为处理 $A_i$ 引起的平方与交叉乘积矩阵；$V ~ W_p (n_(dot.c) - k, Sigma)$ 为残差平方与交叉乘积矩阵。前面已表明 $U$ 与 $V$ 独立分布。则 $W_1 = (U + V)^(-1/2) V (U + V)^(-1/2)$（行列式为 $|V|/|U + V|$）为实矩阵变量 1 型 beta，参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$（如第 5 章所定义）；而 $W_2 = V^(-1/2) U V^(-1/2)$ 为实矩阵变量 2 型 beta，参数为 $((k - 1)/2, (n_(dot.c) - k)/2)$。此外，$Y_1 = I - W_1 = (U + V)^(-1/2) U (U + V)^(-1/2)$（行列式为 $|U|/|U + V|$）为实矩阵变量 1 型 beta 随机变量，参数为 $((k - 1)/2, (n_(dot.c) - k)/2)$。鉴于独立实矩阵变量 gamma 随机变量的性质，第 5 章已看到 $W_1$ 与 $Y_2 = U + V$ 独立分布。类似，$Y_1 = I - W_1$ 与 $Y_2$ 独立分布。进一步，$W^(-1/2) = V^(1/2) U^(-1) V^(1/2)$ 为实矩阵变量 2 型 beta 随机变量，参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$。注意
#ceq($ |W_1| = |V|/|U + V| = 1/|V^(-1/2) U V^(-1/2) + I| = 1/|W_2 + I|, quad W_1 = (I + W_2)^(-1). $)
$lambda$ 的一一函数为
#eqn("13.3.6", $ w = lambda^(2/n_(dot.c)) = |V|/|U + V| = |W_1|. $)

#heading(level: 3, outlined: true, bookmarked: true)[13.3.1　似然比准则的任意阶矩]

对任意 $h$，$w$ 以及 $lambda$ 的 $h$ 阶矩可由参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$ 的实矩阵变量 1 型 beta 密度的归一化常数得到。即
#eqn("13.3.7", $ EE[w^h] = (Gamma_p ((n_(dot.c) - k)/2 + h))/(Gamma_p ((n_(dot.c) - k)/2)) (Gamma_p ((n_(dot.c) - 1)/2))/(Gamma_p ((n_(dot.c) - 1)/2 + h)), quad (n_(dot.c) - k) + (k - 1) = n_(dot.c) - 1, $)
#ceq($ = {product_(j=1)^p (Gamma ((n_(dot.c) - 1)/2 - (j - 1)/2))/(Gamma ((n_(dot.c) - k)/2 - (j - 1)/2))} {product_(j=1)^p (Gamma ((n_(dot.c) - k)/2 - (j - 1)/2 + h))/(Gamma ((n_(dot.c) - 1)/2 - (j - 1)/2 + h))}. $)
由于 $EE[lambda^h] = EE[w^(n_(dot.c)/2)]^h = EE[w^((n_(dot.c)/2) h)]$，$lambda$ 的 $h$ 阶矩可由在 (13.3.7) 中把 $h$ 换为 $(n_(dot.c)/2) h$ 得到。即
#eqn("13.3.8", $ EE[lambda^h] = C_(p, k) {product_(j=1)^p (Gamma ((n_(dot.c) - k)/2 - (j - 1)/2 + (n_(dot.c)/2) h))/(Gamma ((n_(dot.c) - 1)/2 - (j - 1)/2 + (n_(dot.c)/2) h))}, $)
其中
#ceq($ C_(p, k) = {product_(j=1)^p (Gamma ((n_(dot.c) - 1)/2 - (j - 1)/2))/(Gamma ((n_(dot.c) - k)/2 - (j - 1)/2))}. $)

#heading(level: 3, outlined: true, bookmarked: true)[13.3.2　似然比准则的结构表示]

由 (13.3.7) 易见，$w$ 的 $h$ 阶矩具有独立分布的实标量 1 型 beta 随机变量之积的 $h$ 阶矩的形式。即
#eqn("13.3.9", $ EE[w^h] = EE[w_1 w_2 dots.c w_p]^h, quad w = w_1 w_2 dots.c w_p, $)
其中 $w_1, dots, w_p$ 独立分布，$w_j$ 为实标量 1 型 beta 随机变量，参数为 $((n_(dot.c) - k)/2 - (j - 1)/2, (k - 1)/2)$，$j = 1, dots, p$，要求 $n_(dot.c) - k > p - 1$ 且 $n_(dot.c) > k + p - 1$。因此 $w$ 的精确密度可由独立实标量 1 型 beta 随机变量之积的密度得到。对 $p$ 与 $k$ 的特殊值，可得初等函数形式的精确密度。不过一般情形下，与 (13.3.7) 所指定 $EE[w^h]$ 对应的精确密度可用 $G$ 函数表示；对 (13.3.8) 所给 $EE[lambda^h]$，精确密度可用 $H$ 函数表示。这些表示如下（记 $w$ 与 $lambda$ 的密度分别为 $f_w (w)$ 与 $f_lambda (lambda)$）：
#eqn("13.3.10", $ f_w (w) &= C_(p, k) G_(p, p)^(p, 0) (w | (n_(dot.c) - 1)/2 - (j - 1)/2 - 1, j = 1, dots, p; (n_(dot.c) - k)/2 - (j - 1)/2 - 1, j = 1, dots, p), \
    &quad 0 < w <= 1, $)
#eqn("13.3.11", $ &f_lambda (lambda) \
    &= C_(p, k) H_(p, p)^(p, 0) (lambda | ((n_(dot.c) - 1)/2 - (j - 1)/2 - n_(dot.c)/2, n_(dot.c)/2), j = 1, dots, p; ((n_(dot.c) - k)/2 - (j - 1)/2 - n_(dot.c)/2, n_(dot.c)/2), j = 1, dots, p), \
    &quad 0 < lambda <= 1, $)
其中 $n_(dot.c) > p + k - 1$，$p >= 1$，其他处 $f_w (w) = 0$、$f_lambda (lambda) = 0$。$G$ 与 $H$ 函数的计算可借助 Mathematica、MAPLE 等符号计算软件包完成。$G$ 与 $H$ 函数的理论考虑、应用及若干特例见 Mathai (1993) 与 Mathai、Saxena 和 Haubold (2010)。其中列出的特例也可用于计算 (13.3.10) 与 (13.3.11) 特定情形的密度。下一节列出某些特殊情形的显式密度结构。

#heading(level: 3, outlined: true, bookmarked: true)[13.3.3　若干特殊情形]

通过考察 (13.3.7) 与 (13.3.8) 中的矩表达式，可得到若干特殊情形。$w = lambda^(2/n_(dot.c))$（$lambda$ 为似然比准则）的 $h$ 阶矩由 (13.3.7) 给出：
#ceq($ EE[w^h] = C_(p, k) (Gamma ((n_(dot.c) - k)/2 + h) Gamma ((n_(dot.c) - k)/2 - 1/2 + h) dots.c Gamma ((n_(dot.c) - k)/2 - (p - 1)/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h) dots.c Gamma ((n_(dot.c) - 1)/2 - (p - 1)/2 + h)). quad "(i)" $)

*情形 (1)：$p = 1$。* 此情形由 (i) 得
#ceq($ EE[w^h] = C_(1, k) (Gamma ((n_(dot.c) - k)/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h)), $)
这是参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$ 的实标量 1 型 beta 随机变量的 $h$ 阶矩；此情形 $w$ 就是参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$ 的实标量 1 型 beta 随机变量。对 $lambda$ 准则的较小值拒绝零假设 $H_o: A_1 = A_2 = dots.c = A_k = O$，故对 $w$ 的较小值拒绝 $H_o$，即当 $w$ 的观测值 $<= w_alpha$ 时拒绝，其中 $w_alpha$ 满足对预先给定的临界区域大小 $alpha$，$integral_0^(w_alpha) f_w (w) d w = alpha$，$f_w (w)$ 表示 $p = 1$、$n_(dot.c) > k$ 时 $w$ 的密度。

*情形 (2)：$p = 2$。* 由 (i) 有
#ceq($ EE[w^h] = C_(2, k) (Gamma ((n_(dot.c) - k)/2 + h) Gamma ((n_(dot.c) - k)/2 - 1/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h)), $)
故
#ceq($ EE[w^(1/2)]^h = C_(2, k) (Gamma ((n_(dot.c) - k)/2 + h/2) Gamma ((n_(dot.c) - k)/2 - 1/2 + h/2))/(Gamma ((n_(dot.c) - 1)/2 + h/2) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h/2)). quad "(ii)" $)
(ii) 中的 gamma 函数可利用 gamma 函数的倍角公式合并，即
#eqn("13.3.12", $ Gamma (z) Gamma (z + 1/2) = pi^(1/2) 2^(1 - 2 z) Gamma (2 z). $)
在含 $h$ 的部分以及 $h = 0$ 的常数部分分别取 $z = (n_(dot.c) - k)/2 - 1/2 + h/2$ 与 $z = (n_(dot.c) - 1)/2 - 1/2 + h/2$，再应用公式 (13.3.12)，得
#ceq($ EE[w^(1/2)]^h = (Gamma (n_(dot.c) - 2))/(Gamma (n_(dot.c) - k - 1)) (Gamma (n_(dot.c) - k - 1 + h))/(Gamma (n_(dot.c) - 2 + h)), $)
对任意 $h$，这是参数为 $(n_(dot.c) - k - 1, k - 1)$ 的实标量 1 型 beta 随机变量的 $h$ 阶矩（要求 $n_(dot.c) - k - 1 > 0$，$k > 1$）。因此 $y = w^(1/2)$ 是参数为 $(n_(dot.c) - k - 1, k - 1)$ 的实标量 1 型 beta 随机变量。于是对 $w$ 的较小值（即 $y$ 的较小值）拒绝 $H_o$，或当 $y$ 的观测值 $<= y_alpha$ 时拒绝，其中 $y_alpha$ 满足 $integral_0^(y_alpha) f_y (y) d y = alpha$，$alpha$ 为预先给定的第一类错误概率（即 $H_o$ 为真时拒绝 $H_o$ 的错误），$f_y (y)$ 为 $p = 2$、$n_(dot.c) > k + 1$ 时 $y$ 的密度。

*情形 (3)：$k = 2$，$p >= 1$，$n_(dot.c) > p + 1$。* 此情形 $w$ 的 $h$ 阶矩如 (13.3.7) 所指定：
#ceq($ EE[w^h] = C_(p, 2) (Gamma ((n_(dot.c) - 2)/2 + h) Gamma ((n_(dot.c) - 2)/2 - 1/2 + h) dots.c Gamma ((n_(dot.c) - 2)/2 - (p - 1)/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h) dots.c Gamma ((n_(dot.c) - 1)/2 - (p - 1)/2 + h)) = C_(p, 2) (Gamma ((n_(dot.c) - 1)/2 - p/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h)), $)
因为除最后一个外，分子 gamma 函数与除第一个外的分母 gamma 函数相消。此表达式恰是参数为 $((n_(dot.c) - 1 - p)/2, p/2)$ 的实标量 1 型 beta 随机变量的 $h$ 阶矩；故对 $k = 2$、$n_(dot.c) - 1 - p > 0$、$p >= 1$，$w$ 为实标量 1 型 beta 随机变量。于是对 $w$ 的较小值，或当 $w$ 的观测值 $<= w_alpha$ 时拒绝 $H_o$，$w_alpha$ 满足对预先给定的显著性水平 $alpha$，$integral_0^(w_alpha) f_w (w) d w = alpha$，$f_w (w)$ 为此情形 $w$ 的密度。所有特殊情形中 $w$ 的密度均使用同一记号 $f_w (w)$。

*情形 (4)：$k = 3$，$p >= 1$。* 按情形 (3) 进行，可见 $w$ 的 $h$ 阶矩中除分子最后两个与分母前两个外，所有 gamma 都相消。于是
#ceq($ EE[w^h] = C_(p, 3) (Gamma ((n_(dot.c) - 3)/2 + 1/2 - (p - 1)/2 + h) Gamma ((n_(dot.c) - 3)/2 - (p - 1)/2))/(Gamma ((n_(dot.c) - 1)/2 + h) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h)) = C_(p, 3) (Gamma ((n_(dot.c) - 1)/2 - p/2 + h) Gamma ((n_(dot.c) - 1)/2 - p/2 - 1/2 + h))/(Gamma ((n_(dot.c) - 1)/2 + h) Gamma ((n_(dot.c) - 1)/2 - 1/2 + h)). $)
借助倍角公式 (13.3.12) 合并 $y = w^(1/2)$ 的 gamma 后，得
#ceq($ EE[y^h] = (Gamma (n_(dot.c) - 2))/(Gamma (n_(dot.c) - 2 - p)) (Gamma (n_(dot.c) - p - 2 + h))/(Gamma (n_(dot.c) - 2 + h)). $)
因此 $y = w^(1/2)$ 是参数为 $(n_(dot.c) - p - 2, p)$ 的实标量 1 型 beta 随机变量。对 $y$ 的较小值或当 $y$ 的观测值 $<= y_alpha$ 时拒绝零假设，$y_alpha$ 满足对预先给定的显著性水平 $alpha$，$integral_0^(y_alpha) f_y (y) d y = alpha$。所有特殊情形中 $y$ 的密度均使用同一记号 $f_y (y)$。

还可对 $t_1 = (1 - w)/w$ 与 $t_2 = (1 - y)/y$（$y = sqrt(w)$）得到一些特殊情形。经此变换，实标量情形下 $t_1$ 与 $t_2$ 可用 2 型 beta 变量表示，从而方便地把此分布与实标量 $F$ 随机变量联系起来，以便使用 $F$ 表检验零假设并作出决策。已注意到
#ceq($ w = |V|/|U + V| = |(U + V)^(-1/2) V (U + V)^(-1/2)| = |W_1| = 1/|V^(-1/2) U V^(-1/2) + I| = 1/|W_2 + I|, $)
其中 $W_1$ 为实矩阵变量 1 型 beta 随机变量，参数为 $((n_(dot.c) - k)/2, (k - 1)/2)$，$W_2$ 为实矩阵变量 2 型 beta 随机变量，参数为 $((k - 1)/2, (n_(dot.c) - k)/2)$。则当 $p = 1$ 时，$W_1$ 与 $W_2$ 为实标量变量，分别记作 $w_1$ 与 $w_2$。于是 $p = 1$ 时一般 $h$ 阶矩 (13.3.7) 中有一个含 $h$ 的 gamma 比，于是
#ceq($ t_1 = (1 - w)/w = 1/w - 1 = (w_2 + 1) - 1 = w_2, $)
其中 $w_2$ 为实标量 2 型 beta 随机变量，参数为 $((k - 1)/2, (n_(dot.c) - k)/2)$。一般地，对参数为 $(nu_1/2, nu_2/2)$ 的实矩阵变量 2 型 beta 矩阵 $W_2$，有 $(nu_2)/(nu_1) W_2 = F_(nu_1, nu_2)$，其中 $F_(nu_1, nu_2)$ 为自由度为 $nu_1$ 与 $nu_2$ 的实矩阵变量 $F$ 随机变量。当 $p = 1$ 或实标量情形，$(nu_2)/(nu_1) w_2 = F_(nu_1, nu_2)$，此情形 $F$ 是自由度为 $nu_1$ 与 $nu_2$ 的实标量 $F$ 随机变量。标量与矩阵变量情形都用 $F$ 以避免过多符号。对 $p = 2$，应用 gamma 函数倍角公式 (13.3.12) 合并分子分母中的 gamma 函数；则对 $t_2 = (1 - y)/y$，情形与 $t_1$ 相同，唯一区别是实标量 2 型 beta $w_2$ 的参数为 $(k - 1, n_(dot.c) - k - 1)$。注意原来的 $(k - 1)/2$ 变为 $k - 1$，原来的 $(n_(dot.c) - k)/2$ 变为 $n_(dot.c) - k - 1$。因此可陈述如下两个特殊情形。

*情形 (5)：$p = 1$，$t_1 = (1 - w)/w$。* 如前所述，$t_1$ 为实 2 型 beta 随机变量，参数为 $((k - 1)/2, (n_(dot.c) - k)/2)$，故
#ceq($ (n_(dot.c) - k)/(k - 1) t_1 ≃ F_(k - 1, n_(dot.c) - k), $)
为自由度为 $k - 1$ 与 $n_(dot.c) - k$ 的实标量 $F$ 随机变量。于是对 $w$ 与 $y$ 的较小值（对应 $F$ 的较大值）拒绝 $H_o$。因此只要 $F_(k - 1, n_(dot.c) - k)$ 的观测值 $>= F_(k - 1, n_(dot.c) - k, alpha)$ 就拒绝零假设 $H_o$，其中 $F_(k - 1, n_(dot.c) - k, alpha)$ 为 $F$ 分布的上侧 $100 alpha%$ 分位点，即 $integral_a^infinity g(F) d F = alpha$，$a = F_(k - 1, n_(dot.c) - k, alpha)$，$g(F)$ 为此情形 $F$ 的密度。

*情形 (6)：$p = 2$，$t_2 = (1 - y)/y$，$y = sqrt(w)$。* 如前所述，$t_2$ 为实标量 2 型 beta 随机变量，参数为 $(k - 1, n_(dot.c) - k - 1)$，或
#ceq($ (n_(dot.c) - k - 1)/(k - 1) t_2 ≃ F_(2(k - 1), 2(n_(dot.c) - k - 1)), $)
为自由度为 $2(k - 1)$ 与 $2(n_(dot.c) - k - 1)$ 的实标量 $F$ 随机变量。对 $t_2$ 的较大值，或当 $[(n_(dot.c) - k - 1)/(k - 1)] t_2 >= b$ 时拒绝零假设，其中 $b$ 满足 $integral_b^infinity g(F) d F = alpha$，$g(F)$ 为此情形自由度为 $2(k - 1)$ 与 $2(n_(dot.c) - k - 1)$ 的实标量随机变量 $F$ 的密度，$b = F_(2(k - 1), 2(n_(dot.c) - k - 1), alpha)$。

*情形 (7)：$k = 2$，$p >= 1$，$t_1 = (1 - w)/w$。* 对 $k = 2$，已看到含 $h$ 的 gamma 函数相消，分子分母各只剩一个 gamma，故 $w$ 分布为实标量 1 型 beta 随机变量，参数为 $((n_(dot.c) - 1 - p)/2, p/2)$。于是 $t_1 = (1 - w)/w$ 为实标量 2 型 beta，参数为 $(p/2, (n_(dot.c) - p - 1)/2)$，且
#ceq($ ((n_(dot.c) - 1 - p))/p t_1 ≃ F_(p, n_(dot.c) - 1 - p), $)
为自由度为 $p$ 与 $n_(dot.c) - 1 - p$ 的实标量 $F$ 随机变量。对 $t_1$ 的较大值，或当 $[(n_(dot.c) - 1 - p)/p] t_1 >= b$ 时拒绝 $H_o$，其中 $b$ 满足 $integral_b^infinity g(F) d F = alpha$，$g(F)$ 为此特殊情形自由度为 $p$ 与 $n_(dot.c) - 1 - p$ 的 $F$ 随机变量的密度。

*情形 (8)：$k = 3$，$p >= 1$，$t_2 = (1 - y)/y$，$y = sqrt(w)$。* 结合情形 (4) 与 (6)，$t_2$ 为实标量 2 型 beta 随机变量，参数为 $(p, n_(dot.c) - p - 1)$，故
#ceq($ (n_(dot.c) - 1 - p)/p t_2 ≃ F_(2 p, 2(n_(dot.c) - p - 1)), $)
为自由度为 $(2 p, 2(n_(dot.c) - p - 1))$ 的实标量 $F$ 随机变量。对此 $F$ 随机变量的较大值拒绝假设。对显著性水平 $alpha$（或临界区域大小为 $alpha$）的检验，当此 $F$ 的观测值 $>= F_(2 p, 2(n_(dot.c) - 1 - p), alpha)$ 时拒绝假设 $H_o: A_1 = A_2 = dots.c = A_k = O$，其中 $F_(2 p, 2(n_(dot.c) - 1 - p), alpha)$ 为 $F$ 分布的上侧 $100 alpha%$ 分位点。
