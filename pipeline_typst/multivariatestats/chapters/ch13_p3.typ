#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[13.4　双向分类数据的 MANOVA]

如单向分类所做，先回顾实标量变量情形。考虑两组处理，而非 13.3 节分析的单一组。在农业试验中，假设第一组处理为 $r$ 种肥料 $F_1, dots, F_r$，第二组处理为 $s$ 个不同玉米品种 $V_1, dots, V_s$。随机区组试验属于此类。此情形选取关于所有可能影响玉米产量的因素（如降水、土壤肥力、日照、排水等）同质的 $r$ 块土地，随机对这些 $r$ 块地施加肥料 $F_1, dots, F_r$，第一块地接受其中任一种，依此类推。每块地分成 $s$ 个等价小区，所有小区大小、形状等相同；然后每块地随机施加 $s$ 个玉米品种，每个小区一个品种。这样的试验称为随机区组试验。此试验再重复 $t$ 次，以便检验肥料与玉米品种之间可能的交互作用。若随机区组试验只做一次，则无法检验交互作用，因为每个小区只有一个观测。第 $i$ 种肥料与第 $j$ 个品种之间的交互作用是 $(F_i, V_j)$ 组合的联合效应，即 $F_i$ 对产量的效应随玉米品种而变化。例如，若 $F_1$ 与 $V_1$ 或 $V_2$ 组合时效应不同，就存在交互作用。换言之，有个体效应与联合效应，联合效应称为两组处理之间的交互作用。再如，一组处理可由 $r$ 种不同教学方法组成，第二组处理可为学生对题材先前接触的 $s$ 个水平。

#heading(level: 3, outlined: true, bookmarked: true)[13.4.1　双向分类中的模型]

可加的固定效应双向分类或带交互作用的双向区组模型如下：
#eqn("13.4.1", $ x_(i j k) = mu + alpha_i + beta_j + gamma_(i j) + e_(i j k), quad i = 1, dots, r, quad j = 1, dots, s, quad k = 1, dots, t, $)
其中 $mu$ 为总效应，$alpha_i$ 为第一组第 $i$ 种处理引起的对总效应的偏离，$beta_j$ 为第二组第 $j$ 种处理引起的偏离，$gamma_(i j)$ 为交互项或两组处理联合效应。在随机区组试验中，属于第一组的处理称为“区组”或“行”，属于第二组的处理称为“处理”或“列”；故两组分别对应行（如 $R_1, dots, R_r$）与列（如 $C_1, dots, C_s$），$gamma_(i j)$ 为组合 $(R_i, C_j)$ 引起的对总效应的偏离。随机分量 $e_(i j k)$ 为来自所有未知因素的贡献总和，$x_(i j k)$ 为处理组合 $(R_i, C_j)$ 在第 $k$ 次重复或第 $k$ 次相同试验重复下的观测。在农业背景下观测可为玉米产量，在教学试验中可为第 $(i, j, k)$ 名学生的成绩。固定效应模型中所有参数 $mu, alpha_1, dots, alpha_r, beta_1, dots, beta_s$ 均假定为未知常数；随机效应模型中 $alpha_1, dots, alpha_r$ 或 $beta_1, dots, beta_s$ 或两组都假定为随机变量。假定对所有 $i, j, k$，$EE[e_(i j k)] = 0$，$"Var"(e_(i j k)) = sigma^2 > 0$。以下只考虑固定效应模型。此模型下数据称为双向分类数据或双向区组数据，因为可按“行”与“列”两组处理分类。由于未对 $e_(i j k)$ 从而对 $x_(i j k)$ 的分布作假定，采用最小二乘法估计参数。

#heading(level: 3, outlined: true, bookmarked: true)[13.4.2　双向分类中参数的估计]

误差平方和为
#ceq($ sum_(i j k) e_(i j k)^2 = sum_(i j k) (x_(i j k) - mu - alpha_i - beta_j - gamma_(i j))^2. $)
首要目标在于分离出交互作用的平方和并检验无交互作用假设 $H_o: gamma_(i j) = 0$（对所有 $i, j, k$）。若 $gamma_(i j) != 0$，则第 $i$ 行 $R_i$ 效应的一部分与交互作用混在一起，类似地，第 $j$ 列 $C_j$ 效应的一部分也与 $gamma_(i j)$ 混杂，因此除非 $gamma_(i j)$ 为零或可忽略，或假设 $gamma_(i j) = 0$ 不被拒绝，否则无法对 $alpha_i$ 与 $beta_j$ 做检验。另外注意在 $[mu + alpha_i + beta_j + gamma_(i j)]$ 中，下标或不同时出现、或只出现一个、或两个同时出现，故可写作 $mu + alpha_i + beta_j + gamma_(i j) = m_(i j)$。于是
#ceq($ sum_(i j k) e_(i j k)^2 &= sum_(i j k) (x_(i j k) - m_(i j))^2 \
    &=> (partial)/(partial m_(i j)) [e_(i j k)^2] \
    &= 0 \
    &=> sum_k (x_(i j k) - m_(i j)) \
    &= 0 \
    &=> x_(i j .) - t hat(m)_(i j) \
    &= 0, quad "or" quad hat(m)_(i j) \
    &= x_(i j .)/t. $)
采用此领域的标准记号，即对下标求和用点表示。则一般模型下的最小二乘极小值或残差平方和（记作 $s^2$）为
#eqn("13.4.2", $ s^2 = sum_(i j k) (x_(i j k) - x_(i j .)/t)^2. $)
现在考虑假设 $H_o: gamma_(i j) = 0$（对所有 $i, j$）。在 $H_o$ 下模型变为
#ceq($ x_(i j k) = mu + alpha_i + beta_j + e_(i j k) quad "或" quad sum_(i j k) e_(i j k)^2 = sum_(i j k) (x_(i j k) - mu - alpha_i - beta_j)^2. $)
对 $mu$、特定 $i$ 的 $alpha_i$ 以及特定 $j$ 的 $beta_j$ 求偏导，令结果为零并求解 $mu, alpha_i, beta_j$ 的估计。由于把 $alpha_i, beta_j, gamma_(i j)$ 取为对总效应 $mu$ 的偏离，可不失一般性令 $alpha_(dot.c) = alpha_1 + dots.c + alpha_r = 0$，$beta_(dot.c) = beta_1 + dots.c + beta_s = 0$，对每个 $i$ 有 $gamma_(i dot.c) = 0$，对每个 $j$ 有 $gamma_(dot.c j) = 0$。则
#ceq($ (partial)/(partial mu) [e_(i j k)^2] = 0 => sum_(i j k) x_(i j k) - r s t mu - s t alpha_(dot.c) - r t beta_(dot.c) = 0 => hat(mu) = x_(dot.c dot.c dot.c)/(r s t); $)
#ceq($ (partial)/(partial alpha_i) [e_(i j k)^2] = 0 => sum_(j k) [x_(i j k) - mu - alpha_i - beta_j] = 0 => x_(i dot.c dot.c) - s t mu - s t alpha_i - t beta_(dot.c) = 0 => hat(alpha)_i = x_(i dot.c dot.c)/(s t) - hat(mu); $)
#ceq($ (partial)/(partial beta_j) [e_(i j k)^2] = 0 => sum_(i k) [x_(i j k) - mu - alpha_i - beta_j] = 0 => x_(dot.c j dot.c) - r t mu - t alpha_(dot.c) - r t beta_j = 0 => hat(beta)_j = x_(dot.c j dot.c)/(r t) - hat(mu). $)
故假设 $H_o$ 下的最小二乘极小值（记作 $s_0^2$）为
#ceq($ s_0^2 &= sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t) - (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t)) - (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t)))^2 \
    &= sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t))^2 - s t sum_i (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2 - r t sum_j (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t))^2, $)
化简来自下标求和的性质。因此由假设 $H_o: gamma_(i j) = 0$（对所有 $i, j$）引起的平方和或交互作用平方和（记作 $s_gamma^2$）如下：
#ceq($ s_gamma^2 = s_0^2 - s^2 = sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t))^2 - s t sum_i (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2 - r t sum_j (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t))^2 - sum_(i j k) (x_(i j k) - x_(i j .)/t)^2, $)
且因为
#ceq($ sum_(i j k) (x_(i j k) - x_(i j .)/t)^2 = sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t))^2 - t sum_(i j) (x_(i j .)/t - x_(dot.c dot.c dot.c)/(r s t))^2, $)
由假设或可归因于 $gamma_(i j)$（即交互作用）的平方和为
#eqn("13.4.3", $ s_gamma^2 = t sum_(i j) (x_(i j .)/t - x_(dot.c dot.c dot.c)/(r s t))^2 - s t sum_i (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2 - r t sum_j (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t))^2. $)
若假设 $gamma_(i j) = 0$ 不被拒绝，则 $gamma_(i j)$ 的效应被视为不显著；然后在假设 $gamma_(i j) = 0$、$alpha_i = 0$（$i = 1, dots, r$）下，由 $alpha_i$ 引起的平方和或行平方和（记作 $s_r^2$）为
#eqn("13.4.4", $ s_r^2 = sum_(i j k) (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2 = s t sum_(i=1)^r (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2. $)
类似，可归因于 $beta_j$ 或列的平方和（记作 $s_c^2$）为
#eqn("13.4.5", $ s_c^2 = r t sum_(j=1)^s (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t))^2. $)
注意行平方和与列平方和之和加上交互作用平方和得到小计平方和（记作 $s_(r c)^2$）：
#ceq($ s_(r c)^2 = t sum_(i j) (x_(i j .)/t - x_(dot.c dot.c dot.c)/(r s t))^2, $)
即小计平方和分解为行、列与交互作用平方和。这等价于对小计 $sum_k x_(i j k)$ 做 ANOVA，或对每格单个观测的双向分类做 ANOVA。如前指出，此情形不能检验交互作用，而且此小计平方和加上残差平方和就是总平方和。若对误差项假定正态分布，即对所有 $i, j, k$，$e_(i j k) ~ N_1 (0, sigma^2)$，$sigma^2 > 0$，则在假设 $H_o: gamma_(i j) = 0$ 下可证明
#eqn("13.4.6", $ s_gamma^2/sigma^2 ~ chi_nu^2, quad nu = (r s - 1) - (r - 1) - (s - 1) = (r - 1)(s - 1), $)
而残差变异 $s^2$ 无论 $H_o$ 是否成立都有如下分布：
#eqn("13.4.7", $ s^2/sigma^2 ~ chi_(nu_1)^2, quad nu_1 = r s t - 1 - (r s - 1) = r s (t - 1), $)
其中 $s_gamma^2$ 与 $s^2$ 独立分布。则在假设 $gamma_(i j) = 0$（对所有 $i, j$）下或此假设不被拒绝时，可证明
#eqn("13.4.8", $ s_r^2/sigma^2 ~ chi_(r - 1)^2, quad s_c^2/sigma^2 ~ chi_(s - 1)^2, $)
且只要 $H_o: gamma_(i j) = 0$ 不被拒绝，$s_r^2$ 与 $s^2$ 以及 $s_c^2$ 与 $s^2$ 均独立分布。因此在假设下，
#eqn("13.4.9", $ (s_gamma^2)/((r - 1)(s - 1)) / (s^2/(r s (t - 1))) ~ F_(nu, nu_1), quad nu = (r - 1)(s - 1), quad nu_1 = r s (t - 1). $)
总平方和为 $sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t))^2$。因此此双向分类方案中 ANOVA 的第一步分解为
#ceq($ "总变异" = "小计变异" + "残差变异", $)
第二步为
#ceq($ "小计变异" = "行变异" + "列变异" + "交互作用变异", $)
所得 ANOVA 表如下：

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.4　双向分类的 ANOVA 表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.2pt)
#grid(columns: (auto, 0.6fr, 2fr, 1.4fr), align: (left, center, left, left), row-gutter: 0.35em, column-gutter: 0.5em,
  [变异来源], [df], [SS], [MS],
  [行], [$r - 1$], [$s_r^2 = s t sum_i (x_(i dot.c dot.c)/(s t) - x_(dot.c dot.c dot.c)/(r s t))^2$], [$s_r^2/(r - 1) = D_1$],
  [列], [$s - 1$], [$s_c^2 = r t sum_j (x_(dot.c j dot.c)/(r t) - x_(dot.c dot.c dot.c)/(r s t))^2$], [$s_c^2/(s - 1) = D_2$],
  [交互作用], [$(r - 1)(s - 1)$], [$s_gamma^2$], [$s_gamma^2/((r - 1)(s - 1)) = D_3$],
  [小计], [$r s - 1$], [$t sum_(i j) (x_(i j .)/t - x_(dot.c dot.c dot.c)/(r s t))^2$], [],
  [残差], [$r s (t - 1)$], [$s^2$], [$s^2/(r s (t - 1)) = D$],
  [总计], [$r s t - 1$], [$sum_(i j k) (x_(i j k) - x_(dot.c dot.c dot.c)/(r s t))^2$], [],
)
]
其中残差平方和见 (13.4.2)，交互作用见 (13.4.3)，行见 (13.4.4)，列见 (13.4.5)。注意只有当假设 $gamma_(i j) = 0$ 不被拒绝时才检验 $alpha_i$ 与 $beta_j$（行效应与列效应）的假设；否则检验 $alpha_i$ 与 $beta_j$ 无意义，因为它们与 $gamma_(i j)$ 混杂。

#heading(level: 2, outlined: true, bookmarked: true)[13.5　双向区组的多元推广]

研究对象不是单个实标量变量，而是 $p times 1$ 实标量变量向量。多元双向分类的固定效应模型如下：
#eqn("13.5.1", $ X_(i j k) = M + A_i + B_j + Gamma_(i j) + E_(i j k), $)
对 $i = 1, dots, r$，$j = 1, dots, s$，$k = 1, dots, t$，其中 $M, A_i, B_j, Gamma_(i j), E_(i j k)$ 均为 $p times 1$ 向量。$M$ 为总效应，$A_i$ 为第 $i$ 行引起的对总效应的偏离，$B_j$ 为第 $j$ 列引起的偏离，$Gamma_(i j)$ 为行与列交互作用引起的偏离，$E_(i j k)$ 为随机或误差分量向量。为方便把两组处理称为行与列，第一组为行，第二组为列。双向区组中检验两组处理。如 13.4 节标量情形，可不失一般性假定 $sum_i A_i = A_1 + dots.c + A_r = A_(dot.c) = O$，$B_(dot.c) = O$，$sum_(i=1)^r Gamma_(i j) = Gamma_(dot.c j) = O$，$sum_(j=1)^s Gamma_(i j) = Gamma_(i dot.c) = O$。此时程序与 13.4 节实标量变量情形平行。现在不是平方和，而是平方与交叉乘积矩阵。如前可写 $M_(i j) = M + A_i + B_j + Gamma_(i j)$，则极小化平方与交叉乘积误差矩阵 $sum_(i j k) E_(i j k) E'_(i j k)$ 的迹。用向量导数算子，
#ceq($ (partial)/(partial M_(i j)) "tr"(sum_(i j k) E_(i j k) E'_(i j k)) = O => sum_k (X_(i j k) - M_(i j)) = O => hat(M)_(i j) = 1/t X_(i j .), $)
故残差平方与交叉乘积矩阵（记作 $S_("res")$）为
#eqn("13.5.2", $ S_("res") = sum_(i j k) (X_(i j k) - X_(i j .)/t)(X_(i j k) - X_(i j .)/t)'. $)
其他推导与实标量情形类似。由交互作用引起的平方与交叉乘积矩阵（记作 $S_("int")$）为
#eqn("13.5.3", $ S_("int") &= t sum_(i j) (X_(i j .)/t - X_(dot.c dot.c dot.c)/(r s t))(X_(i j .)/t - X_(dot.c dot.c dot.c)/(r s t))' - s t sum_i (X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))(X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))' \
    &quad - r t sum_j (X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))(X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))'. $)
由行与列引起的平方与交叉乘积矩阵分别为
#eqn("13.5.4", $ S_("row") = s t sum_(i=1)^r (X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))(X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))', $)
#eqn("13.5.5", $ S_("col") = r t sum_(j=1)^s (X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))(X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))'. $)
小计的平方与交叉乘积矩阵记作 $S_("sub") = S_("row") + S_("col") + S_("int")$。总平方与交叉乘积矩阵（记作 $S_("tot")$）如下：
#eqn("13.5.6", $ S_("tot") = sum_(i j k) (X_(i j k) - X_(dot.c dot.c dot.c)/(r s t))(X_(i j k) - X_(dot.c dot.c dot.c)/(r s t))'. $)
现在可构造 MANOVA 表。记 df 为相应 Wishart 矩阵的自由度，SSP 为平方与交叉乘积矩阵，MS 为均方（等于 SSP/df）。

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.5　双向区组的 MANOVA 表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.4pt)
#grid(columns: (auto, 0.7fr, 1.1fr, 1.1fr), align: (left, center, center, center), row-gutter: 0.35em,
  [变异来源], [df], [SSP], [MS],
  [行], [$r - 1$], [$S_("row")$], [$S_("row")/(r - 1)$],
  [列], [$s - 1$], [$S_("col")$], [$S_("col")/(s - 1)$],
  [交互作用], [$(r - 1)(s - 1)$], [$S_("int")$], [$S_("int")/[(r - 1)(s - 1)]$],
  [小计], [$r s - 1$], [$S_("sub")$], [],
  [残差], [$r s (t - 1)$], [$S_("res")$], [$S_("res")/[r s (t - 1)]$],
  [总计], [$r s t - 1$], [$S_("tot")$], [],
)
]

#heading(level: 3, outlined: true, bookmarked: true)[13.5.1　多元双向区组的似然比检验]

在误差或随机分量 $E_(i j k) ~ N_p (O, Sigma)$、$Sigma > O$（对所有 $i, j, k$）的假定下，多元正态密度除去 $-1/2$ 后的指数部分如下：
#ceq($ E'_(i j k) E_(i j k) &= (X_(i j k) - M - A_i - B_j - Gamma_(i j))' Sigma^(-1) (X_(i j k) - M - A_i - B_j - Gamma_(i j)) \
    &= "tr"[Sigma^(-1) (X_(i j k) - M - A_i - B_j - Gamma_(i j))(X_(i j k) - M - A_i - B_j - Gamma_(i j))'] \
    &=> $)
#ceq($ sum_(i j k) E'_(i j k) E_(i j k) = "tr"(Sigma^(-1) sum_(i j k) (X_(i j k) - M - A_i - B_j - Gamma_(i j))(X_(i j k) - M - A_i - B_j - Gamma_(i j))'). $)
因此所有 $X_(i j k)$ 的联合密度（记作 $L$）为
#ceq($ L = 1/((2 pi)^((p r s t)/2) |Sigma|^((r s t)/2)) times e^(-1/2 "tr"[Sigma^(-1) sum_(i j k) (X_(i j k) - M - A_i - B_j - Gamma_(i j))(X_(i j k) - M - A_i - B_j - Gamma_(i j))']). $)
$M, A_i, B_j, Gamma_(i j)$ 的极大似然估计与最小二乘估计相同，故 $Sigma$ 的极大似然估计（MLE）为最小二乘极小值，即残差平方与交叉乘积矩阵 $S$ 或 $S_("res")$：
#eqn("13.5.7", $ S_("res") &= sum_(i j k) (X_(i j k) - hat(M) - hat(A)_i - hat(B)_j - hat(Gamma)_(i j))(X_(i j k) - hat(M) - hat(A)_i - hat(B)_j - hat(Gamma)_(i j))' \
    &= sum_(i j k) (X_(i j k) - X_(i j .)/t)(X_(i j k) - X_(i j .)/t)'. $)
这是一般模型下的样本平方与交叉乘积矩阵，其行列式的 $(r s t)/2$ 次幂是似然比准则 $lambda$ 分子中的量。考虑假设 $H_o: Gamma_(i j) = O$（对所有 $i, j$）。在 $H_o$ 下 $Sigma$ 的估计为 $S_0$：
#ceq($ &S_0 \
    &= sum_(i j k) (X_(i j k) - X_(dot.c dot.c dot.c)/(r s t) - (X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t)) - (X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t)))(X_(i j k) - X_(dot.c dot.c dot.c)/(r s t) - (X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t)) - (X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t)))', $)
且 $|S_0|^((r s t)/2)$ 是 $lambda$ 分母中的量。然而 $S_0 - S_("res") = S_("int")$ 是由交互项 $Gamma_(i j)$ 或假设引起的平方与交叉乘积矩阵，故 $S_0 = S_("res") + S_("int")$。因此 $lambda$ 为
#eqn("13.5.8", $ lambda = (|S_("res")|^((r s t)/2))/(|S_("res") + S_("int")|^((r s t)/2)). $)
令 $w = lambda^(2/(r s t))$，
#eqn("13.5.9", $ w = (|S_("res")|)/(|S_("res") + S_("int")|). $)
由第 5 章结果，$S_("res") ~ W_p (r s (t - 1), Sigma)$，在假设下 $S_("int") ~ W_p ((r - 1)(s - 1), Sigma)$，且 $S_("res")$ 与 $S_("int")$ 独立分布。因此在 $H_o$ 下
#ceq($ &W \
    &= (S_("res") + S_("int"))^(-1/2) S_("res") (S_("res") + S_("int"))^(-1/2) ~ "实" p "元 1 型 beta 随机变量，参数为" ((r s (t - 1))/2, ((r - 1)(s - 1))/2). $)
此外
#ceq($ W_1 = S_("res")^(-1/2) S_("int") S_("res")^(-1/2) ~ "实" p "元 2 型 beta 随机变量，参数为" (((r - 1)(s - 1))/2, (r s (t - 1))/2). $)
在 $H_o$ 下，由实矩阵变量 1 型 beta 变量的矩可得 $w$ 与 $lambda$ 的任意 $h$ 阶矩：
#eqn("13.5.10", $ EE[w^h] = {product_(j=1)^p (Gamma (nu_1 + nu_2 - (j - 1)/2))/(Gamma (nu_1 - (j - 1)/2))} {product_(j=1)^p (Gamma (nu_1 + h - (j - 1)/2))/(Gamma (nu_1 + nu_2 + h - (j - 1)/2))}, $)
#eqn("13.5.11", $ EE[lambda^h] = {product_(j=1)^p (Gamma (nu_1 + nu_2 - (j - 1)/2))/(Gamma (nu_1 - (j - 1)/2))} {product_(j=1)^p (Gamma (nu_1 + (r s t)/2 h - (j - 1)/2))/(Gamma (nu_1 + nu_2 + (r s t)/2 h - (j - 1)/2))}, $)
其中 $nu_1 = (r s (t - 1))/2$，$nu_2 = ((r - 1)(s - 1))/2$。注意对 $w$ 与 $lambda$ 的较小值拒绝零假设 $H_o: Gamma_(i j) = O$（$i = 1, dots, r$，$j = 1, dots, s$）。如 13.3 节所解释，(13.5.10) 中 $w$ 的一般精确密度可用 $G$ 函数表示，(13.5.11) 中 $lambda$ 的一般精确密度可用 $H$ 函数表示。$G$ 函数与 $H$ 函数的理论及应用可分别参阅 Mathai (1993) 与 Mathai 等 (2010)。

#heading(level: 3, outlined: true, bookmarked: true)[13.5.2　MANOVA 双向区组中 $lambda$ 的渐近分布]

考虑 (13.5.11) 所指定的任意 $h$ 阶矩。对常数部分按 $r s t$ 很大、对含 $h$ 部分按 $r s t (1 + h)$ 很大，应用 Stirling 公式或 (13.3.13) 的 gamma 函数渐近展开首项展开所有 gamma 函数，可验证 $lambda$ 的 $h$ 阶矩渐近行为如下：
#eqn("13.5.12", $ lambda^h -> (1 + h)^(-(p (r - 1)(s - 1))/2) => -2 ln lambda -> chi_(p (r - 1)(s - 1))^2 quad "as" r s t -> infinity. $)
因此当 $r s t$ 较大时，可用此实标量卡方近似检验假设 $H_o: Gamma_(i j) = O$（对所有 $i, j$）。对 $r, s, t, p$ 的特殊值，可导出 (13.5.10) 中 $w$ 的大量精确分布。注意
#eqn("13.5.13", $ EE[w^h] = C product_(j=1)^p (Gamma ((r s (t - 1))/2 - (j - 1)/2 + h))/(Gamma ((r s (t - 1))/2 + ((r - 1)(s - 1))/2 - (j - 1)/2 + h)), $)
其中 $C$ 为归一化常数，使 $h = 0$ 时 $EE[w^h] = 1$。因此当 $(r - 1)(s - 1)$ 为正整数，或 $r$ 或 $s$ 为奇数时，gamma 函数相消，分母中留下若干因子，可用部分分式技术写成和式。$p$ 较小时精确密度可表示为只含少数项的和；$p$ 较大时分母中有重复因子，使问题复杂化。

#heading(level: 3, outlined: true, bookmarked: true)[13.5.3　若干特殊情形下 $w$ 的精确密度]

考虑 (13.5.13) 所给 $w$ 的 $h$ 阶矩的若干特殊情形。

*情形 (1)：$p = 1$。* 此情形 $h$ 阶矩变为
#ceq($ EE[w^h] = C_1 (Gamma ((r s (t - 1))/2 + h))/(Gamma ((r s (t - 1))/2 + ((r - 1)(s - 1))/2 + h)), $)
其中 $C_1$ 为相应归一化常数。这是参数为 $((r s (t - 1))/2, ((r - 1)(s - 1))/2)$ 的实标量 1 型 beta 随机变量的 $h$ 阶矩。故 $y = (1 - w)/w$ 为实标量 2 型 beta，参数为 $(((r - 1)(s - 1))/2, (r s (t - 1))/2)$，且
#ceq($ (r s (t - 1))/((r - 1)(s - 1)) y ~ F_((r - 1)(s - 1), r s (t - 1)). $)
据此可用此 $F$ 统计量进行检验。若观测的 $F >= F_((r - 1)(s - 1), r s (t - 1), alpha)$ 则拒绝零假设 $H_o: Gamma_(i j) = O$，其中 $F_((r - 1)(s - 1), r s (t - 1), alpha)$ 为此 $F$ 密度的上侧 $100 alpha%$ 分位点。例如 $r = 2$，$s = 3$，$t = 3$，$alpha = 0.05$ 时，由 $F$ 表得 $F_(2, 12, 0.05) = 19.4$，故在指定显著性水平下若观测的 $F_(2, 12) >= 19.4$ 则拒绝 $H_o$。

*情形 (2)：$p = 2$。* 此情形有两个相差 $1/2$ 的 gamma 函数之比。应用倍角公式合并分子与分母中的 gamma 函数，并按 13.3 节单向区组进行，得统计量 $t_1 = (1 - sqrt(w))/(sqrt(w))$ 满足
#ceq($ (r s (t - 1))/((r - 1)(s - 1)) t_1 ~ F_(2(r - 1)(s - 1), 2(r s (t - 1) - 1)), $)
故可按情形 (1) 作决策。

*情形 (3)：$(r - 1)(s - 1) = 1 => r = 2, s = 2$。* 此情形 (13.5.13) 中除分子最后一个与分母第一个外，所有 gamma 函数都相消。此 gamma 比为参数为 $((r s (t - 1) + 1 - p)/2, p/2)$ 的实标量 1 型 beta 随机变量之比；故 $y = (1 - w)/w$ 为实标量 2 型 beta，因此
#ceq($ (r s (t - 1) + 1 - p)/p y ~ F_(p, r s (t - 1) + 1 - p), $)
可按情形 (1) 利用此 $F$ 分布作决策。

*情形 (4)：$(r - 1)(s - 1) = 2$。* 此情形
#ceq($ EE[w^h] = C_1 product_(j=1)^p 1/((r s (t - 1))/2 - (j - 1)/2 + h) $)
（$C_1$ 为相应归一化常数）。此 $p$ 个因子之积可用部分分式表示为和式。即
#ceq($ EE[w^h] = C_1 sum_(j=0)^(p - 1) (b_j)/(a + h - j/2) quad "(i)" $)
其中
#ceq($ b_j = lim_(a + h -> j/2) [(a + h)(a + h - 1/2) dots.c (a + h - (j - 1)/2)(a + h - (j + 1)/2) dots.c (a + h - (p - 1)/2)], quad "(ii)" $)
#ceq($ a = (r s (t - 1))/2. $)
于是由 (i) 与 (ii) 得到 $w$ 的密度（记作 $f_w (w)$）为
#ceq($ f_w (w) = C_1 sum_(j=0)^(p - 1) b_j w^(a - j/2 - 1), quad 0 <= w <= 1, $)
其他处为零。还可算出一些额外特殊情形，但表达式会变得复杂。当 $r s t$ 较大时，可用 (13.5.12) 的渐近卡方结果检验假设 $H_o: Gamma_(i j) = O$。

#exmp("13.5.1")[在心脏病患者中进行试验，使他们的收缩压、舒张压与心率（脉搏）稳定在标准值 120、80、60 附近。随机选取 24 名关于所有变异因素（年龄、体重组、种族、性别、饮食习惯等）可视为同质的患者，随机分为两个等大组：一组 12 人给予药物组合 Med-1，另一组 12 人给予 Med-2。然后把 Med-1 组随机分成 3 个各 4 人的亚组，分别分配运动方案 Ex-1、Ex-2、Ex-3；Med-2 组也随机分成 3 个各 4 人的亚组，分别接受 Ex-1、Ex-2、Ex-3。一周后作如下观测：$x_1$ = 当前收缩压读数减 120，$x_2$ = 当前舒张压读数减 80，$x_3$ = 当前心率减 60。双向数据布局为：Med-1 与 Med-2 两行，Ex-1、Ex-2、Ex-3 三列，每格有四个 $3 times 1$ 向量。令 $X_(i j k)$ 为第 $i$ 行（第 $i$ 种药物）第 $j$ 列（第 $j$ 种运动方案）的第 $k$ 个向量。为方便以矩阵形式给出数据：
#ceq($ A_(11) = [X_(111), X_(112), X_(113), X_(114)], quad A_(12) = [X_(121), X_(122), X_(123), X_(124)], quad A_(13) = [X_(131), X_(132), X_(133), X_(134)], $)
#ceq($ A_(21) = [X_(211), X_(212), X_(213), X_(214)], quad A_(22) = [X_(221), X_(222), X_(223), X_(224)], quad A_(23) = [X_(231), X_(232), X_(233), X_(234)]; $)
#ceq($ A_(11) = mat(-2, 3, 2, 5; 1, -1, 1, -1; 2, -1, -1, 0), quad A_(12) = mat(1, 4, -1, 4; -2, -2, -3, 3; 3, -2, -1, 0), quad A_(13) = mat(4, -3, 3, 4; 2, -3, 2, 3; 1, -1, 1, -1), $)
#ceq($ A_(21) = mat(2, 0, -2, 0; 1, 4, 1, 2; 2, 1, -1, -2), quad A_(22) = mat(3, -1, -1, 3; 4, 4, 0, 0; 0, 1, -1, 4), quad A_(23) = mat(-2, -1, 0, -1; 1, 4, 0, 3; -2, 0, -2, 0). $)
(1) 对第一个分量 $x_1$（当前读数减 120）进行双向 ANOVA；(2) 对全部数据进行 MANOVA。]

#sol[需要下列量：
#ceq($ X_(11 .) = mat(8; 0; 0), quad X_(12 .) = mat(8; -4; 0), quad X_(13 .) = mat(8; 4; 0) => X_(1 dot.c dot.c) = mat(24; 0; 0); $)
#ceq($ X_(21 .) = mat(0; 8; 0), quad X_(22 .) = mat(4; 8; 4), quad X_(23 .) = mat(-4; 8; -4) => X_(2 dot.c dot.c) = mat(0; 24; 0); $)
#ceq($ X_(dot.c 1 dot.c) = mat(8; 8; 0), quad X_(dot.c 2 dot.c) = mat(12; 4; 4), quad X_(dot.c 3 dot.c) = mat(4; 12; -4) => X_(dot.c dot.c dot.c) = mat(24; 24; 0); $)
#ceq($ overline(X) = X_(dot.c dot.c dot.c)/(r s t) = 1/24 mat(24; 24; 0) = mat(1; 1; 0), quad r = 2, s = 3, t = 4. $)
利用这些向量的第一个元素进行双向 ANOVA 回答问题 (1)。因为这些都是实标量变量的观测，用小写字母表示标量。于是
#ceq($ s_("tot")^2 = sum_(i j k) (x_(i j k) - overline(x))^2 = (-2 - 1)^2 + (3 - 1)^2 + dots.c + (-1 - 1)^2 = 136, $)
#ceq($ s_("row")^2 = 12 sum_(i=1)^2 (x_(i dot.c dot.c)/12 - 1)^2 = 12 [(2 - 1)^2 + (0 - 1)^2] = 24, $)
#ceq($ s_("col")^2 = 8 sum_(j=1)^3 (x_(dot.c j dot.c)/8 - 1)^2 = 8 [(1 - 1)^2 + (3/2 - 1)^2 + (1/2 - 1)^2] = 4, $)
#ceq($ s_("int")^2 = 4 sum_(i j) (x_(i j .)/4 - x_(i dot.c dot.c)/12 - x_(dot.c j dot.c)/8 + 1)^2 = 4 [(8/4 - 24/12 - 8/8 + 1)^2 + dots.c + (-4/4 - 0 - 4/8 + 1)^2] = 4, $)
#ceq($ s_("sub")^2 = 4 sum_(i j) (x_(i j .)/4 - 1)^2 = 4 [(8/4 - 1)^2 + dots.c + (-4/4 - 1)^2] = 32, $)
#ceq($ s_("res")^2 = sum_(i j k) (x_(i j k) - x_(i j .)/4)^2 = (-2 - 2)^2 + dots.c + (-1 + 1)^2 = 104, $)
#ceq($ s_("tot")^2 = sum_(i j k) (x_(i j k) - 1)^2 = (-2 - 1)^2 + (3 - 1)^2 + dots.c + (-1 - 1)^2 = 136. $)
各量分别计算以验证。也可由小计平方和减行与列平方和得到交互作用平方和；类似，可由总平方和减小计平方和得到残差平方和。建立 ANOVA 表（df 自由度，SS 平方和，MS 均方）：

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.6　带交互作用的双向区组 ANOVA 表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.6pt)
#grid(columns: (auto, 0.6fr, 0.8fr, 1fr, 1.3fr), align: center, row-gutter: 0.35em,
  [变异来源], [df], [SS], [MS], [$F$ 比],
  [行], [1], [24], [24], [$24/5.78$],
  [列], [2], [4], [2], [$2/5.78$],
  [交互作用], [2], [4], [2], [$2/5.78$],
  [小计], [5], [32], [], [],
  [残差], [18], [104], [5.78], [],
  [总计], [23], [136], [], [],
)
]
检验无交互作用假设时，5% 显著性水平下的 $F$ 值为 $F_(2, 18, 0.05) approx 19$。$F_(2, 18)$ 的观测值 $2/5.78 approx 0.35 < 19$，故无交互作用假设不被拒绝。于是可检验行与列效应的显著性。考虑假设 $alpha_1 = alpha_2 = 0$。在此假设与无交互作用假设下，行平方和的 $F$ 比为 $24/5.78 approx 4.15 < 4.41 = F_(1, 18, 0.05)$（$alpha = 0.05$ 时的 $F_(1, 18)$ 表值）。故该假设不被拒绝。再考虑假设 $beta_1 = beta_2 = beta_3 = 0$。在此假设与无交互作用假设下，列平方和的 $F$ 比为 $2/5.78 = 0.35 < 3.55 = F_(2, 18, 0.05)$，也不被拒绝。因此数据表明运动方案与药物之间无显著交互作用，运动方案或两种药物组合对使收缩压接近标准值 120 均无显著效应。

现在对全部数据进行 MANOVA 计算。按标准记号用大写字母表示向量与矩阵。行与列的平方与交叉乘积矩阵分别记作 $S_("row")$ 与 $S_("col")$：
#ceq($ S_("row") &= s t sum_(i=1)^2 (X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))(X_(i dot.c dot.c)/(s t) - X_(dot.c dot.c dot.c)/(r s t))' \
    &= 12 {mat(1; -1; 0) [1, -1, 0] + mat(-1; 1; 0) [-1, 1, 0]} \
    &= 12 mat(2, -2, 0; -2, 2, 0; 0, 0, 0) \
    &= mat(24, -24, 0; -24, 24, 0; 0, 0, 0), $)
#ceq($ S_("col") &= r t sum_(j=1)^3 (X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))(X_(dot.c j dot.c)/(r t) - X_(dot.c dot.c dot.c)/(r s t))' \
    &= 8 {O + 1/4 mat(1; -1; 1) [1, -1, 1] + 1/4 mat(-1; 1; -1) [-1, 1, -1]} \
    &= mat(4, -4, 4; -4, 4, -4; 4, -4, 4), $)
#ceq($ S_("int") &= t sum_(i j) (X_(i j .)/t - X_(i dot.c dot.c)/(s t) - X_(dot.c j dot.c)/(r t) + X_(dot.c dot.c dot.c)/(r s t))(X_(i j .)/t - X_(i dot.c dot.c)/(s t) - X_(dot.c j dot.c)/(r t) + X_(dot.c dot.c dot.c)/(r s t))' \
    &= 4 {O + 1/4 mat(1; 1; 1) [1, 1, 1] + 1/4 mat(1; 1; 1)[1, 1, 1] + O + 1/4 mat(1; 1; 1)[1, 1, 1] + 1/4 mat(1; 1; 1)[1, 1, 1]} \
    &= mat(4, 4, 4; 4, 4, 4; 4, 4, 4), $)
#ceq($ S_("sub") = t sum_(i j) (X_(i j .)/t - overline(X))(X_(i j .)/t - overline(X))' = mat(1, -1, 0; -1, 1, 0; 0, 0, 0) + dots.c + mat(4, -2, 2; -2, 1, -1; 2, -1, 1) = mat(32, -24, 8; -24, 32, 0; 8, 0, 8). $)
验证：$S_("row") + S_("col") + S_("int") = mat(24, -24, 0; -24, 24, 0; 0, 0, 0) + mat(4, -4, 4; -4, 4, -4; 4, -4, 4) + mat(4, 4, 4; 4, 4, 4; 4, 4, 4) = mat(32, -24, 8; -24, 32, 0; 8, 0, 8) = S_("sub")$，结果得到验证。总平方与交叉乘积矩阵及残差矩阵为
#ceq($ S_("tot") = mat(136, 11, 16; 11, 112, 6; 16, 6, 60), quad S_("res") = mat(104, 35, 8; 35, 80, 6; 8, 6, 52). $)
于是
#ceq($ S_("res") + S_("int") = mat(104, 35, 8; 35, 80, 6; 8, 6, 52) + mat(4, 4, 4; 4, 4, 4; 4, 4, 4) = mat(108, 39, 12; 39, 84, 10; 12, 10, 56). $)
以上结果列入如下 MANOVA 表：

#block(width: 100%, inset: (x: 0.4em, y: 0.35em), stroke: (top: 0.7pt + luma(120), bottom: 0.7pt + luma(120)), breakable: false)[
#align(center, text(size: 9pt, weight: "bold")[表 13.7　带交互作用的双向区组 MANOVA 表])
#set par(first-line-indent: 0pt, leading: 0.7em)
#set text(size: 8.6pt)
#grid(columns: (auto, 0.7fr, 1.1fr, 1.1fr), align: (left, center, center, center), row-gutter: 0.35em,
  [变异来源], [df], [SSP], [MS],
  [行], [1], [$S_("row")$], [$S_("row")$],
  [列], [2], [$S_("col")$], [$1/2 S_("col")$],
  [交互作用], [2], [$S_("int")$], [$1/2 S_("int")$],
  [小计], [5], [$S_("sub")$], [],
  [残差], [18], [$S_("res")$], [$1/18 S_("res")$],
  [总计], [23], [$S_("tot")$], [],
)
]
于是 $lambda$ 准则为
#ceq($ lambda = (|S_("res")|^((r s t)/2))/(|S_("res") + S_("int")|^((r s t)/2)) => w = |S_("res")|/|S_("res") + S_("int")|. $)
行列式如下：
#ceq($ |S_("res")| = 104 (80 times 52 - 6^2) - 35 (35 times 52 - 6 times 8) + 8 (35 times 6 - 80 times 8) = 363436, $)
#ceq($ |S_("res") + S_("int")| = 108 (84 times 56 - 10^2) - 39 (39 times 56 - 10 times 12) + 12 (39 times 10 - 84 times 12) = 409320. $)
因此 $w = 363436/409320 = 0.888$，$ln w = -0.118783$，$-2 ln lambda = 24 (0.118783) = 2.8508$。对 $p = 1, 2$ 以及 $t = 2, 3$ 的特殊情形有显式简单的精确密度表示；本情形 $p = 3$、$t = 4$，不适用。$r s t$ 较大时可用卡方近似，但这里 $r s t = 24$ 不大。此情形 $-2 ln lambda -> chi_(p (r - 1)(s - 1))^2 approx chi_6^2$（$r s t -> infinity$）。由于观测值 $-2 ln lambda = 2.8508$ 远小于渐近分布所得临界值 $chi_(6, 0.05)^2 = 12.59$，仍可稳妥地判定不拒绝假设 $H_o: Gamma_(i j) = O$（对所有 $i, j$），并继续检验行与列主效应，即药物组合 Med-1 与 Med-2 的主效应以及运动方案 Ex-1、Ex-2、Ex-3 的主效应。检验行效应时假设为 $A_1 = A_2 = O$；检验列效应时，在 $Gamma_(i j) = O$ 下假设为 $B_1 = B_2 = B_3 = O$。相应似然比准则分别为
#ceq($ lambda_1 = (|S_("res")|/|S_("res") + S_("row")|)^((r s t)/2) quad "and" quad lambda_2 = (|S_("res")|/|S_("res") + S_("col")|)^((r s t)/2), $)
可利用 $w_j = lambda_j^(2/(r s t))$，$j = 1, 2$。由前面的计算，
#ceq($ S_("res") + S_("row") = mat(104, 35, 8; 35, 80, 6; 8, 6, 52) + mat(24, -24, 0; -24, 24, 0; 0, 0, 0) = mat(128, 11, 8; 11, 104, 6; 8, 6, 52), $)
#ceq($ S_("res") + S_("col") = mat(104, 35, 8; 35, 80, 6; 8, 6, 52) + mat(4, -4, 4; -4, 4, -4; 4, -4, 4) = mat(108, 31, 12; 31, 84, 2; 12, 2, 56). $)
所需行列式为 $|S_("res")| = 363436$，$|S_("res") + S_("row")| = 675724$，$|S_("res") + S_("col")| = 443176$，故
#ceq($ w_1 = 363436/675724 = 0.5378468, quad w_2 = 363436/443176 = 0.8200714, $)
#eqn("(i)", $ -2 ln lambda_1 = -24 ln 0.5378468 = 24 (0.62018) = 14.88, quad chi_(p (r - 1), alpha)^2 = chi_(3, 0.05)^2 = 7.81 < 14.88; $)
#eqn("(ii)", $ -2 ln lambda_2 = -24 ln 0.8200714 = 24 (0.19836) = 4.76, quad chi_(p (s - 1), alpha)^2 = chi_(6, 0.05)^2 = 12.59 > 4.76. $)
当 $r s t -> infinity$ 时，$-2 ln lambda_1 -> chi_(p (r - 1))^2$，$-2 ln lambda_2 -> chi_(p (s - 1))^2$（分别见习题 13.5.9 与 13.5.10），这由 12.5.2 节的渐近展开得出。虽然 $r s t = 24$ 不是很大，但因 $w_1, w_2$ 的精确密度不属于前面讨论的特殊情形，可用这些卡方近似作决策。使用似然比准则时，对 $lambda_1, lambda_2$ 的较小值（对应近似卡方值的较大值）分别拒绝假设 $A_1 = A_2 = O$ 与 $B_1 = B_2 = B_3 = O$。由 (i) 可见观测值 $-2 ln lambda_1$ 大于表列临界值，故在 5% 水平下拒绝假设 $A_1 = A_2 = O$。但假设 $B_1 = B_2 = B_3 = O$ 不被拒绝，因为观测值小于临界值。可得出结论：现有数据未显示运动方案与药物组合之间存在交互作用的证据；运动方案对使受试者初始读数接近标准值 $(120, 80, 60)$ 无显著贡献；而药物组合 Med-1 与 Med-2 有可能显著地使受试者初始读数接近标准值。]

#note("13.5.1")[从 MANOVA 表可注意到，第二阶段分析将涉及双向区组中每格一个观测，即 $(i, j)$ 格在第二阶段分析中只包含一个观测向量 $X_(i j .)$。因此 $S_("sub") = S_("int") + S_("row") + S_("col")$（实标量情形相应的平方和）；在此每格单个观测的分析中，$S_("int")$ 充当残差平方与交叉乘积矩阵（实标量情形为残差平方和）。因此，每格只有一个观测时无法检验“交互作用”。]
