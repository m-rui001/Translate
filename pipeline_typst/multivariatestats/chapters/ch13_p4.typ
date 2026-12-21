#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[习题 13]

#numlist((
  [在例 13.5.1 所得的 ANOVA 表中，证明在误差变量正态假定 $e_(i j k) ~ N_1 (0, sigma^2)$、$sigma^2 > 0$ 下：(1) 交互作用平方和与残差平方和；(2) 行平方和与残差平方和；(3) 列平方和与残差平方和，均独立分布。],
  [在例 13.5.1 所得的 MANOVA 表中，证明当 $E_(i j k) ~ N_p (O, Sigma)$、$Sigma > O$ 时：(1) $S_("int")$ 与 $S_("res")$；(2) $S_("row")$ 与 $S_("res")$；(3) $S_("col")$ 与 $S_("res")$ 均为独立分布的 Wishart 矩阵。],
  [在单向区组中，四种处理的数据如下。(1) 对第一个分量做完整 ANOVA（若交互作用假设不被拒绝，则包括个别比较）；(2) 对全部数据做完整 MANOVA。
#ceq($ "处理 1：" mat(1; 2), mat(-1; 1), mat(2; 3), mat(2; 2), quad "处理 2：" mat(2; 3), mat(2; 4), mat(1; 2), mat(-1; -1), mat(1; 3), $)
#ceq($ "处理 3：" mat(2; -1), mat(3; 2), mat(1; 4), mat(2; 1), quad "处理 4：" mat(3; 3), mat(2; 4), mat(-3; -1), mat(-2; 1), mat(-3; 3). $)],
  [对如下数据做完整单向 MANOVA：
#ceq($ "处理 1：" mat(1; 0; -1), mat(1; 1; 1), mat(2; 1; -1), mat(1; 2; 1), mat(0; 2; 1), quad "处理 2：" mat(3; 2; 3), mat(4; 2; 5), mat(6; 5; 4), mat(5; 6; 5), $)
#ceq($ "处理 3：" mat(0; 1; -1), mat(1; 1; 1), mat(-1; 1; 0), mat(1; 1; 2), mat(-2; 1; 2). $)],
  [以下为双向区组数据，其中 $A_(i j)$ 表示第 $i$ 行第 $j$ 列格的数据。(1) 对第一个分量做完整 ANOVA；(2) 对全部数据做完整 MANOVA；(3) 验证 $S_("row") + S_("col") + S_("int") = S_("sub")$ 与 $S_("sub") + S_("res") = S_("tot")$；(4) 求 $w$ 的精确密度。
#ceq($ A_(11) = mat(2, 1, 2, -1; 1, 2, 1, 0; -1, 3, 1, 4), quad A_(12) = mat(1, 3, 1, 1; 4, 4, 1, 1; 6, 3, -1, 0), quad A_(13) = mat(1, -1, 1, -1; -2, 1, 2, 1; 1, -2, 1, -2), $)
#ceq($ A_(21) = mat(3, 4, 2, 3; 2, -1, 2, 3; 3, 5, 2, 2), quad A_(22) = mat(1, -1, 1, -1; 0, 1, -1, 1; 1, 1, 1, 1), quad A_(23) = mat(2, 3, 3, 0; 3, 2, -1, 2; 3, -3, 2, 4). $)],
  [对如下数据做完整 MANOVA，其中 $A_(i j)$ 表示第 $i$ 行第 $j$ 列格的数据。
#ceq($ A_(11) = mat(1, -1, 1, 1, 1; 3, 2, 1, 4, 2), quad A_(12) = mat(4, 3, 4, 2, 2; 5, 6, 7, 2, 1), quad A_(13) = mat(5, 3, 5, 4, 5; 5, 4, 2, 4, 5), $)
#ceq($ A_(21) = mat(0, 1, 1, 0, -2; 2, 2, 0, -1, -1), quad A_(22) = mat(6, 7, 6, 4, 5; 4, 5, 2, 3, 4), quad A_(23) = mat(1, 0, 1, -1, -1; 1, -1, 2, 1, 2). $)],
  [在假设 $A_1 = dots.c = A_r = O$ 下，证明当假设 $Gamma_(i j) = O$（对所有 $i, j$）不被拒绝或假定 $Gamma_(i j) = O$ 时，$U_1 = (S_("res") + S_("row"))^(-1/2) S_("res") (S_("res") + S_("row"))^(-1/2)$ 为实矩阵变量 1 型 beta，参数为 $((r s (t - 1))/2, (r - 1)/2)$，其中 $r >= p$，$r s (t - 1) >= p$。$U_1$ 的行列式出现在此情形的似然比准则中。],
  [在假设 $B_1 = dots.c = B_s = O$ 下，当假设 $Gamma_(i j) = O$ 不被拒绝或假定 $Gamma_(i j) = O$ 时，证明 $U_2 = (S_("res") + S_("col"))^(-1/2) S_("res") (S_("res") + S_("col"))^(-1/2)$ 为实矩阵变量 1 型 beta 随机变量，参数为 $((r s (t - 1))/2, (s - 1)/2)$，其中 $s >= p$，$r s (t - 1) >= p$。$U_2$ 的行列式出现在检验主效应 $B_j = O$（$j = 1, dots, s$）的似然比准则中。],
  [证明当 $r s t -> infinity$ 时 $-2 ln lambda_1 -> chi_(p (r - 1))^2$，即 $-2 ln lambda_1$ 渐近趋于自由度为 $p (r - 1)$ 的实标量卡方，其中 $lambda_1 = |U_1|$，$U_1$ 如习题 13.7 所定义。（提示：考察此情形 $lambda_1$ 的一般 $h$ 阶矩，可利用 $U_1$ 的密度计算。）因此当 $r s t$ 较大时，可用此近似卡方分布检验假设 $A_1 = dots.c = A_r = O$。],
  [证明当 $r s t -> infinity$ 时 $-2 ln lambda_2 -> chi_(p (s - 1))^2$，即 $-2 ln lambda_2$ 渐近收敛到自由度为 $p (s - 1)$ 的实标量卡方，其中 $lambda_2 = |U_2|$，$U_2$ 如习题 13.8 所定义。（提示：考察 $lambda_2$ 的 $h$ 阶矩。）当 $r s t$ 较大时，可用此近似卡方分布检验假设 $B_1 = dots.c = B_s = O$。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1993): *A Handbook of Generalized Special Functions for Statistical and Physical Sciences*, Oxford University Press, Oxford.]
  #refitem(2)[A. M. Mathai and H. J. Haubold (2017): *Probability and Statistics: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(3)[A. M. Mathai, R. K. Saxena and H. J. Haubold (2010): *The H-function: Theory and Applications*, Springer, New York.]
]
