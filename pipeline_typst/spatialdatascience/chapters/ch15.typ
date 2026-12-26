// 15-Measures（自动装配；译文源：work/typst/spatialdatascience/translated/15-Measures.md）
#import "../template.typ": *

= 第 15 章　空间自相关度量

#blockquote[（编辑注：是否应把 `options("width")` 设为较小值，以避免调用 `arg()` 等时右边距溢出？也许每章都应如此？本次会话中 R 为 80，RStudio 为 82。）]

在分析区域数据时，人们早已认识到，如果存在空间自相关，它就会改变我们相对于独立观测默认假设的推断方式。在存在空间自相关的情况下，我们可以从观测 $j in N_i$ 的值预测观测 $i$ 的值，其中 $N_i$ 是其邻近邻居的集合。早期结果（Moran 1948; Geary 1954）逐渐进入研究实践，例如社会科学领域（Duncan, Cuzzort, and Duncan 1961）。这些结果随后被整理和扩展，形成一套基本分析工具（Cliff and Ord 1973, 1981）。

Cliff and Ord（1973）推广并扩展了空间权重矩阵表示的表达式，作为建立联合计数、Moran's $I$ 和 Geary's $C$ 统计量分布理论框架的一部分。这些后来被称为全局度量的发展，为整个研究区域返回单个自相关值，后来又由为每个区域单元返回值的局部度量补充（Getis and Ord 1992; Anselin 1995）。

#strong[spdep] 包提供的度量部分是为了提供实现，但也是为了能够对这些度量及其实现进行比较研究。因此，这些实现用 R 而不是编译代码编写；它们通常比新发布的 #strong[rgeoda] 包中的实现更慢，但更灵活（Li and Anselin 2021; Anselin, Li, and Koschinsky 2021）。

== 15.1　度量与过程误设

Tobler 的地理学第一定律“任何事物都与其他事物相关，但邻近的事物比遥远的事物更相关”从来都不是绝对成立的。这现在和过去都是一种过度简化，掩盖了可能的潜在实体化、支撑和其他误设问题。观测单元是否适合潜在空间过程的尺度？对于所选实体化，关注变量的空间模式能否由另一个变量解释？

Tobler（1970）与 Olsson（1970）发表在同一期《Economic Geography》特刊上，但 Olsson 确实抓住了重要一点：空间自相关并非空间现象所固有，而常常由不恰当的实体化、遗漏变量和/或不恰当的函数形式所产生。Olsson 的关键引文在第 228 页：

#blockquote[这种自相关的存在使人容易同意 Tobler（1970，236［原文指一篇会议论文的页码］）的看法：‘任何事物都与其他事物相关，但邻近的事物比遥远的事物更相关。’另一方面，自相关似乎掩盖了系统性设定错误这一事实表明，把这一陈述提升为“地理学第一定律”至多是不成熟的。最坏情况下，这一陈述可能代表事后谬误的空间变体，意味着偶然性被误认为因果关系。]

“第一定律”的地位与 John Snow 从地图推断霍乱由水传播的信念非常相似。它可能是推销 GIS 的好方法，但并不准确：Snow 在访问 Soho 之前就有强有力的工作假设，而地图是在 Broad Street 水泵被关闭之后准备的，作为其假设成立的记录（Brody et al. 2000）。

遗憾的是，空间自相关度量会捕捉到我们建模数据方式中的其他误设（Schabenberger and Gotway 2005; McMillen 2003）。作为参考，Moran's $I$ 为（Cliff and Ord 1981, 17）：

$ I = frac(n sum_((2)) w_(i j) z_i z_j, S_0 sum_(i=1)^n z_i^2) $

其中 $x_i, i = 1, ..., n$ 是关注数值变量的 $n$ 个观测，$z_i = x_i - overline(x)$，$overline(x) = sum_(i=1)^n x_i \/ n$，$sum_((2)) = sum_(i=1)^n sum_(j=1)^n$（限定 $i != j$），$w_(i j)$ 是空间权重，$S_0 = sum_((2)) w_(i j)$。首先我们使用 Moran 检验检验一个随机变量，这里在正态性假设下（参数 `randomisation=FALSE`，默认 `TRUE`）。推断针对统计量 $Z(I) = frac(I - E(I), sqrt("Var"(I)))$，在所选假设下把 z 值与关于 $E(I)$ 和 $"Var"(I)$ 的正态分布比较；这个 `x` 在这些空间权重下不显示空间自相关：

#codeblock("library(spdep) |> suppressPackageStartupMessages()\nlibrary(parallel)\nglance_htest <- function(ht) c(ht$estimate, \n    \"Std deviate\" = unname(ht$statistic), \n    \"p.value\" = unname(ht$p.value))\nset.seed(1)\n(pol_pres15 |> \n    nrow() |> \n    rnorm() -> x) |> \n    moran.test(lw_q_B, randomisation = FALSE,\n               alternative = \"two.sided\") |> \n    glance_htest()\n# Moran I statistic       Expectation          Variance \n#         -0.004772         -0.000401          0.000140 \n#       Std deviate           p.value \n#         -0.369320          0.711889", size: 7.3pt)

然而，当我们向数据中插入一个平缓趋势，但忘记把它纳入均值模型时，检验检测到相当强的正空间自相关，从而造成缺失变量问题，却发现了空间自相关：

#codeblock("beta <- 0.0015\ncoords |> \n    st_coordinates() |> \n    subset(select = 1, drop = TRUE) |> \n    (function(x) x/1000)() -> t\n(x + beta * t -> x_t) |> \n    moran.test(lw_q_B, randomisation = FALSE,\n               alternative = \"two.sided\") |> \n    glance_htest()\n# Moran I statistic       Expectation          Variance \n#          0.043403         -0.000401          0.000140 \n#       Std deviate           p.value \n#          3.701491          0.000214", size: 7.3pt)

如果我们检验包含该趋势的线性模型的残差，明显的空间自相关就消失了：

#codeblock("lm(x_t ~ t) |> \n    lm.morantest(lw_q_B, alternative = \"two.sided\") |> \n    glance_htest()\n# Observed Moran I      Expectation         Variance      Std deviate \n#        -0.004777        -0.000789         0.000140        -0.337306 \n#          p.value \n#         0.735886", size: 7.3pt)

对空间自相关度量实现的比较表明，R 中多个包提供了广泛的度量，主要是在 #strong[spdep] 包中（Bivand 2022b），与其他实现的差异可归因于设计决策（Bivand and Wong 2018）。#strong[spdep] 包还包含回归残差全局和局部 Moran's I 的精确近似与鞍点近似的唯一实现（Tiefelsdorf 2002; Bivand, Müller, and Reder 2009）。

== 15.2　全局度量

全局度量考虑所有观测上空间自相关的平均水平；当然，它们可能（像大多数空间统计量一样）受到边缘效应的影响，即重要空间过程成分落在研究区域之外。

=== 15.2.1　分类数据的联合计数检验

我们将从检查联合计数统计量开始：`joincount.test` 接收值的 `"factor"` 向量 `fx` 和一个 `listw` 对象，返回 #strong[stats] 包中定义的 `htest`（假设检验）对象列表，`fx` 参数的每个水平对应一个 `htest` 对象。观测计数是相同因子水平的邻居对数，称为同色联合。

#codeblock("args(joincount.test)", size: 7.3pt)

该函数接收用于假设检验的 `alternative` 参数、表示度量方差构造基础的 `sampling` 参数（默认 `"nonfree"` 对应解析置换）；保留 `spChk` 参数以向后兼容。作为参考，市镇类型或华沙行政区的因子水平计数为：

#codeblock("(pol_pres15 |> \n        st_drop_geometry() |> \n        subset(select = types, drop = TRUE) -> Types) |> \n    table()\n# \n#          Rural          Urban    Urban/rural Warsaw Borough \n#           1563            303            611             18", size: 7.3pt)

由于有四个水平，我们重新排列 `htest` 对象列表以给出估计结果矩阵。观测到的同色联合计数与其基于输入因子水平计数的期望一起列出，因此预期例如华沙行政区之间的联合很少，因为它们数量很少。方差计算使用所选 `listw` 对象的底层常数和输入因子的水平计数。z 值按通常方式获得：用观测与期望联合计数之差除以方差的平方根。

联合计数检验随后被改编用于多色联合计数（Upton and Fingleton 1985）。#strong[spdep] 中作为 `joincount.multi` 的实现返回基于非自由抽样的表，并且不报告 p 值。

#codeblock("Types |> joincount.multi(listw = lw_q_B)\n#                               Joincount Expected Variance z-value\n# Rural:Rural                    3087.000 2793.920 1126.534    8.73\n# Urban:Urban                     110.000  104.719   93.299    0.55\n# Urban/rural:Urban/rural         656.000  426.526  331.759   12.60\n# Warsaw Borough:Warsaw Borough    41.000    0.350    0.347   68.96\n# Urban:Rural                     668.000 1083.941  708.209  -15.63\n# Urban/rural:Rural              2359.000 2185.769 1267.131    4.87\n# Urban/rural:Urban               171.000  423.729  352.190  -13.47\n# Warsaw Borough:Rural             12.000   64.393   46.460   -7.69\n# Warsaw Borough:Urban              9.000   12.483   11.758   -1.02\n# Warsaw Borough:Urban/rural        8.000   25.172   22.354   -3.63\n# Jtot                           3227.000 3795.486 1496.398  -14.70", size: 7.3pt)

到目前为止，我们使用二元权重，因此联合计数乘以该联合上的权重后之和仍为整数。如果改为行标准化权重（权重几乎总是 1 的分数），计数、期望和方差会改变，但 z 值没有多少重大变化。

然而，使用基于反距离的 `listw` 对象确实会显著改变 z 值，因为更近的质心被相对强烈地加权：

#codeblock("Types |> joincount.multi(listw = lw_d183_idw_B)\n#                               Joincount Expected Variance z-value\n# Rural:Rural                    3.46e+02 3.61e+02 4.93e+01   -2.10\n# Urban:Urban                    2.90e+01 1.35e+01 2.23e+00   10.39\n# Urban/rural:Urban/rural        4.65e+01 5.51e+01 9.61e+00   -2.79\n# Warsaw Borough:Warsaw Borough  1.68e+01 4.53e-02 6.61e-03  206.38\n# Urban:Rural                    2.02e+02 1.40e+02 2.36e+01   12.73\n# Urban/rural:Rural              2.25e+02 2.83e+02 3.59e+01   -9.59\n# Urban/rural:Urban              3.65e+01 5.48e+01 8.86e+00   -6.14\n# Warsaw Borough:Rural           5.65e+00 8.33e+00 1.73e+00   -2.04\n# Warsaw Borough:Urban           9.18e+00 1.61e+00 2.54e-01   15.01\n# Warsaw Borough:Urban/rural     3.27e+00 3.25e+00 5.52e-01    0.02\n# Jtot                           4.82e+02 4.91e+02 4.16e+01   -1.38", size: 7.3pt)

=== 15.2.2　Moran's $I$

#strong[spdep] 中 `moran.test` 函数对 Moran's $I$ 的实现具有与 `joincount.test` 类似的参数，但用 `randomisation` 代替 `sampling` 来指示计算度量方差所用的底层解析方法。也可以使用秩而不是数值（Cliff and Ord 1981, 46）。`drop.EI2` 参数可用于重现省略方差项最后分量的结果，如某些遗留软件实现中那样。

#codeblock("args(moran.test)", size: 7.3pt)

`randomisation` 参数默认是 `TRUE`，但这里我们只说明正态性下的检验与仅用截距作为均值模型的最小二乘残差检验相同。分析的变量是 2015 年波兰总统选举中市镇和华沙行政区登记选民的第一轮投票率。randomisation 的拼写是 Cliff and Ord（1973）的拼写。

#codeblock("pol_pres15 |> \n        st_drop_geometry() |> \n        subset(select = I_turnout, drop = TRUE) -> I_turnout", size: 7.3pt)

#codeblock("I_turnout |> moran.test(listw = lw_q_B, randomisation = FALSE) |> \n    glance_htest()\n# Moran I statistic       Expectation          Variance \n#          0.691434         -0.000401          0.000140 \n#       Std deviate           p.value \n#         58.461349          0.000000", size: 7.3pt)

`lm.morantest` 函数还接收 `resfun` 参数，用于设置提取检验所用残差的函数，显然让我们能够对响应变量的其他显著特征建模（Cliff and Ord 1981, 203）。为与标准检验比较，这里我们只使用截距；如所见，结果相同。

#codeblock("lm(I_turnout ~ 1, pol_pres15) |> \n    lm.morantest(listw = lw_q_B) |> \n    glance_htest()\n# Observed Moran I      Expectation         Variance      Std deviate \n#         0.691434        -0.000401         0.000140        58.461349 \n#          p.value \n#         0.000000", size: 7.3pt)

正态性和随机化下检验的唯一区别是：如果关注变量的峰度表明分布更平坦或更尖峰，则增加一个额外项，所用度量是经典峰度度量。在解析随机化的默认随机化假设下，结果基本不变。

#codeblock("(I_turnout |> \n    moran.test(listw = lw_q_B) -> mtr) |> \n    glance_htest()\n# Moran I statistic       Expectation          Variance \n#          0.691434         -0.000401          0.000140 \n#       Std deviate           p.value \n#         58.459835          0.000000", size: 7.3pt)

从 20 世纪 70 年代初开始，人们对蒙特卡洛检验（也称为 Hope 型检验和置换自助法）表现出兴趣。默认情况下 `moran.mc` 返回 `"htest"` 对象，但当 `return_boot=TRUE` 时可以在内部使用 `boot::boot` 并返回 `"boot"` 对象。此外需要以 `nsim` 给出模拟次数，即观测值被随机打乱的次数。

#codeblock("set.seed(1)\nI_turnout |> \n    moran.mc(listw = lw_q_B, nsim = 999, \n             return_boot = TRUE) -> mmc", size: 7.3pt)

自助置换保留每次随机置换的结果，报告统计量（这里是 Moran's $I$）的观测值、该值与随机化下模拟均值之差（等价于 $E(I)$），以及随机化下模拟的标准差。

如果比较随机化下 $I$ 的蒙特卡洛方差和解析方差，通常看到很少的差异，可以说使蒙特卡洛检验变得不必要。

#codeblock("c(\"Permutation bootstrap\" = var(mmc$t), \n  \"Analytical randomisation\" = unname(mtr$estimate[3]))\n#    Permutation bootstrap Analytical randomisation \n#                 0.000144                 0.000140", size: 7.3pt)

Geary 的全局 $C$ 在 `geary.test` 中实现，参数结构大体遵循 `moran.test`。Getis-Ord $G$ 检验包含额外参数以容纳实现之间的差异，因为 Bivand and Wong（2018）发现了与原始定义的多个分歧，常常省略了使用距离带邻居时产生的无邻居观测。它由 Getis and Ord（1992）第 194 页给出。对于 $G^*$，通过把 $i$ 包含为其自身的邻居放宽了 $i != j$ 求和约束（从而也消除了无邻居问题，因为所有观测至少有一个邻居）。

最后，经验贝叶斯 Moran's $I$ 在评估比率数据的空间自相关时考虑了分母（Assunção and Reis 1999）。到目前为止，我们考虑的是有效票数与按空间实体有权投票人数之比，但使用 `EBImoran.mc` 我们可以尝试处理有权投票人数较少的实体中极端比率的不确定性。然而，在此情况下对结果影响很小。

如我们所见，使用基于邻居图的空间权重对象的全局空间自相关度量是相当钝的工具，其解释关键取决于对相关变量的合理论证均值模型。如果均值模型只是截距，全局度量将对各种误设作出反应，而不仅是空间自相关。用于数据聚合的实体选择通常是误设的关键来源。

== 15.3　局部度量

基于对全局度量弱点的洞察，局部空间关联指标在 20 世纪 90 年代前半期开始出现（Anselin 1995; Getis and Ord 1992, 1996）。

此外，还引入了 Moran 图，把关注变量的值对其空间滞后值作图，通常使用行标准化权重使坐标轴更直接可比（Anselin 1996）。`moran.plot` 函数还返回一个影响度量对象，用于标记对代表全局 Moran's $I$ 的直线斜率产生超过比例影响的观测。在图 15.1 中，我们可以看到有许多空间实体产生这种影响。这些观测值与滞后观测值的配对在总体上构成全局度量，但也可以详细探索。Moran 图的象限还显示左下象限的低—低配对、右上象限的高—高配对，以及左上和右下象限中较少的低—高和高—低配对。在 `moran.plot` 中，象限在变量及其空间滞后的均值处分割；替代分割是在中心化变量和中心化变量的空间滞后的零处。

#codeblock("I_turnout |> \n    moran.plot(listw = lw_q_W, labels = pol_pres15$TERYT, \n               cex = 1, pch = \".\", xlab = \"I round turnout\", \n               ylab = \"lagged turnout\") -> infl_W", size: 7.3pt)

#figr("15.1", [第一轮投票率的 Moran 图，行标准化权重], "figures/fig_15_1.png", width: 83%)

如果从返回对象中提取 hat 值影响度量，图 15.2 表明某些边缘实体（也许由于行标准化）产生超过比例的影响，较大城市区域内或附近的实体也是如此。

#codeblock("pol_pres15$hat_value <- infl_W$hat\nif (tmap4) {\n  tm_shape(pol_pres15) +\n  tm_fill(\"hat_value\", fill.scale = tm_scale(values = \"brewer.yl_or_br\"),\n    fill.legend = tm_legend(item.r = 0, frame = FALSE,\n    position = tm_pos_in(\"left\", \"bottom\"))\n  )\n} else {\n  tm_shape(pol_pres15) + tm_fill(\"hat_value\")\n}", size: 7.3pt)

#figr("15.2", [Moran 图 hat 值，行标准化邻居], "figures/fig_15_2.png", width: 74%)

=== 15.3.1　局部 Moran's $I_i$

Bivand and Wong（2018）讨论了影响局部指标使用的问题，例如局部 Moran's $I_i$ 和局部 Getis-Ord $G_i$。一些问题影响局部指标的计算，另一些问题影响从其值作出的推断。因为可能由相同数量的观测计算出 $n$ 个统计量，所以存在需要处理的多重比较问题。Caldas de Castro and Singer（2006）根据典型数据集和模拟练习得出结论：对概率值进行错误发现率（FDR）调整，肯定会比不调整更好地描绘有趣的聚集。在此基础上，Anselin（2019）探索了把 FDR 调整与重新定义的“显著性”截断值结合使用（Benjamin et al. 2018），例如使用 $0.01$、$0.005$ 和 $0.001$ 代替 $0.1$、$0.05$ 和 $0.01$；也倾向于使用术语#emph[有趣的]而不是#emph[显著的]。Bivand（2022a）进一步讨论了这一点。与全局情形一样，误设仍是混淆的来源；此外，在存在全局空间自相关时解释局部空间自相关具有挑战性（Ord and Getis 2001; Tiefelsdorf 2002; Bivand, Müller, and Reder 2009）。

#codeblock("args(localmoran)", size: 7.3pt)

在一个重要澄清中，Sauer et al.（2021）表明，Bivand and Wong（2018）中基于解析公式和条件置换对局部 Moran's $I_i$ 标准偏差的比较基于一种误解。Sokal, Oden, and Thomson（1998）提供了基于总体置换或条件置换的局部 Moran's $I_i$ 标准偏差的替代解析公式，但 Bivand and Wong（2018）中基于早期实践使用的解析公式只使用总体置换，因此与模拟条件置换不匹配。得益于及时的拉取请求，`localmoran` 现在具有 `conditional` 参数（默认 `TRUE`），使用 Sokal, Oden, and Thomson（1998）附录中的替代公式。`localmoran` 的 `mlvar` 和 `adjust.x` 参数在 Bivand and Wong（2018）中讨论，允许与其他实现匹配。采用 `"two.sided"` 概率值（默认），我们得到：

#codeblock("I_turnout |> \n    localmoran(listw = lw_q_W) -> locm", size: 7.3pt)

当局部指标 $I_i$ 求和并除以空间权重之和时等于全局 Moran's $I$，显示可能存在正和负的局部空间自相关：

#codeblock("all.equal(sum(locm[,1])/Szero(lw_q_W), \n          unname(moran.test(I_turnout, lw_q_W)$estimate[1]))\n# [1] TRUE", size: 7.3pt)

使用 `stats::p.adjust` 对多重比较进行调整，我们看到如果不施加调整，2495 个局部度量中有超过 15% 的 p 值 \< 0.005，但使用 Bonferroni 调整控制族错误率时只有 1.5%，另两种选择也显示出来：`"fdr"` 是 Benjamini and Hochberg（1995）的错误发现率（近 6%），`"BY"`（Benjamini and Yekutieli 2001）是另一种错误发现率调整（约 2.5%）：

#codeblock("pva <- function(pv) cbind(\"none\" = pv, \n    \"FDR\" = p.adjust(pv, \"fdr\"), \"BY\" = p.adjust(pv, \"BY\"),\n    \"Bonferroni\" = p.adjust(pv, \"bonferroni\"))\nlocm |> \n    subset(select = \"Pr(z != E(Ii))\", drop = TRUE) |> \n    pva() -> pvsp\nf <- function(x) sum(x < 0.005)\napply(pvsp, 2, f)\n#       none        FDR         BY Bonferroni \n#        385        149         64         38", size: 7.3pt)

在全局度量情形中，自助置换可以用作解析方法进行可能推断的替代；理论上解析方差的推导和置换方案都打乱所有观测值。在局部情形中，应使用条件置换，固定观测 $i$ 的值，并从剩余 $n-1$ 个值中随机采样以求得邻居处的随机化值。条件置换由函数 `localmoran_perm` 提供，如果提供多个计算节点，它可以使用多个节点并行采样，并允许为计算节点间的随机数生成器设置种子。模拟次数 `nsim` 也控制基于观测 $I_i$ 在模拟值中秩的概率值估计精度：

#codeblock("library(parallel)\ninvisible(spdep::set.coresOption(max(detectCores()-1L, 1L)))\nI_turnout |> \n    localmoran_perm(listw = lw_q_W, nsim = 9999, \n                    iseed = 1) -> locm_p", size: 7.3pt)

结果是，当使用置换样本的标准偏差和正态分布计算 p 值时，超过 15% 的观测在无多重比较调整时双侧 p 值 \< 0.005，而在 Bonferroni 调整下约为 1.5%。

#codeblock("locm_p |> \n    subset(select = \"Pr(z != E(Ii))\", drop = TRUE) |> \n    pva() -> pvsp\napply(pvsp, 2, f)\n#       none        FDR         BY Bonferroni \n#        380        148         64         39", size: 7.3pt)

由于分析的变量可能不服从正态分布，p 值也可以通过找出观测 $I_i$ 在基于秩的模拟值中的秩，并根据 `alternative` 选择从均匀分布中查找概率值来计算：

#codeblock("locm_p |> \n    subset(select = \"Pr(z != E(Ii)) Sim\", drop = TRUE) |> \n    pva() -> pvsp\napply(pvsp, 2, f)\n#       none        FDR         BY Bonferroni \n#        391        127          0          0", size: 7.3pt)

现在 `"BY"` 和 Bonferroni 对#emph[有趣的]位置的计数在 9999 个样本下为零，但如有需要可通过把样本数增加到 999999 来恢复；FDR 调整和 #emph[有趣的] 截断值 0.005 给出约 5% 的位置。

#codeblock("pol_pres15$locm_pv <- p.adjust(locm[, \"Pr(z != E(Ii))\"], \"fdr\")\npol_pres15$locm_std_pv <- p.adjust(locm_p[, \"Pr(z != E(Ii))\"], \n                                   \"fdr\")\npol_pres15$locm_p_pv <- p.adjust(locm_p[, \"Pr(z != E(Ii)) Sim\"],\n                                 \"fdr\")", size: 7.3pt)

#codeblock("if (tmap4) {\npv_brks <- c(0, 0.0005, 0.001, 0.005, 0.01, 0.05, 0.1, 0.2, 0.5, 0.75, 1)\ntm_shape(pol_pres15) + \n    tm_polygons(fill=c(\"locm_pv\", \"locm_std_pv\", \"locm_p_pv\"),\n        fill.legend = tm_legend(\"Pseudo p-values\\nLocal Moran's I\",\n            frame=FALSE, item.r = 0),\n        fill.scale = tm_scale(breaks = pv_brks, values=\"-brewer.yl_or_br\"),\n        fill.free=FALSE, lwd=0.01) +\n    tm_facets_wrap(columns=2, rows=2) +\n    tm_layout(panel.labels = c(\"Analytical conditional\",\n        \"Permutation std. dev.\", \"Permutation rank\"))\n} else {\ntm_shape(pol_pres15) +\n        tm_fill(c(\"locm_pv\", \"locm_std_pv\", \"locm_p_pv\"), \n                breaks=pv_brks, \n                title = \"Pseudo p-values\\nLocal Moran's I\",\n                palette=\"-YlOrBr\") +\n    tm_facets(free.scales = FALSE, ncol = 2) +\n    tm_layout(panel.labels = c(\"Analytical conditional\",\n                               \"Permutation std. dev.\",\n                               \"Permutation rank\"))\n}", size: 7.3pt)

#figr("15.3", [局部 Moran's I 的 FDR 概率值：左上：解析条件 p 值；右上：置换标准偏差条件 p 值；左下：置换秩条件 p 值，第一轮投票率，行标准化邻居], "figures/fig_15_3.png", width: 74%)

继续使用 FDR 调整和 $0.005$ 的#emph[有趣的]位置截断值，从图 15.3 可以看出，解析条件方法、使用置换抽样值矩的方法，以及使用观测值在置换样本中的秩的方法，所得调整概率值都产生相似的地图，因为输入变量的分布相当接近正态。

在呈现局部 Moran's $I$ 时，常使用“热点”地图。由于 $I_i$ 对输入变量的低值和高值的强正自相关都取高值，因此很难显示输入变量低值或高值的相似邻居的“簇”发生在哪里。使用 Moran 图的象限：创建分类象限变量，把输入变量及其空间滞后在其均值处分割并交互。然后，如果对于所选概率值和调整，$I_i$ 不被视为#emph[有趣的]，则象限类别设为 NA。这里，对于 FDR 调整的条件解析概率值（图 15.3 左上），53 个观测属于 `"Low-Low"` 簇核心，96 个属于 `"High-High"` 簇核心；基于标准偏差的置换 p 值（图 15.3 右上）类似，但基于秩的置换 p 值减少了 `"High-High"` 计数并增加了 `"Low-Low"` 计数（图 15.3 左下）：

#codeblock("quadr <- attr(locm, \"quadr\")$mean\na <- table(addNA(quadr))\nlocm |> hotspot(Prname=\"Pr(z != E(Ii))\", cutoff = 0.005, \n                droplevels=FALSE) -> pol_pres15$hs_an_q\nlocm_p |> hotspot(Prname=\"Pr(z != E(Ii))\", cutoff = 0.005, \n                  droplevels=FALSE) -> pol_pres15$hs_ac_q \nlocm_p |> hotspot(Prname=\"Pr(z != E(Ii)) Sim\", cutoff = 0.005,\n                  droplevels = FALSE) -> pol_pres15$hs_cp_q\nb <- table(addNA(pol_pres15$hs_an_q))\nc <- table(addNA(pol_pres15$hs_ac_q))\nd <- table(addNA(pol_pres15$hs_cp_q))\nt(rbind(\"Moran plot quadrants\" = a, \"Analytical cond.\" = b, \n  \"Permutation std. cond.\" = c, \"Permutation rank cond.\" = d))\n#           Moran plot quadrants Analytical cond.\n# Low-Low                   1040               53\n# High-Low                   264                0\n# Low-High                   213                0\n# High-High                  978               96\n# <NA>                         0             2346\n#           Permutation std. cond. Permutation rank cond.\n# Low-Low                       53                     56\n# High-Low                       0                      0\n# Low-High                       0                      0\n# High-High                     95                     71\n# <NA>                        2347                   2368", size: 7.3pt)

#codeblock("pol_pres15$hs_an_q <- droplevels(pol_pres15$hs_an_q)\npol_pres15$hs_ac_q <- droplevels(pol_pres15$hs_ac_q)\npol_pres15$hs_cp_q <- droplevels(pol_pres15$hs_cp_q)", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- rev(RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)])\n    tm_shape(pol_pres15) +\n    tm_polygons(fill = c(\"hs_an_q\", \"hs_ac_q\", \"hs_cp_q\"),\n    fill.legend = tm_legend(\"Turnout hotspot status \\nLocal Moran's I\",\n            frame = FALSE, item.r = 0),\n    fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n            label.na = \"Not \\\"interesting\\\"\"),\n        lwd = 0.01, fill.free = FALSE) +\n    tm_facets_wrap(columns = 2, rows = 2) +\n    tm_layout(panel.labels = c(\"Analytical conditional\",\n        \"Permutation std. cond.\", \"Permutation rank cond.\"))\n} else {\ntm_shape(pol_pres15) +\n    tm_fill(c(\"hs_an_q\", \"hs_ac_q\", \"hs_cp_q\"),\n        colorNA = \"grey95\", textNA=\"Not \\\"interesting\\\"\",\n        title = \"Turnout hotspot status \\nLocal Moran's I\",\n        palette = RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)]) +\n    tm_facets(free.scales = FALSE, ncol = 2) +\n    tm_layout(panel.labels = c(\"Analytical conditional\",\n                               \"Permutation std. cond.\",\n                               \"Permutation rank cond.\"))\n}", size: 7.3pt)

#figr("15.4", [局部 Moran's I 的 FDR 热点簇核心地图 $alpha = 0.005$：左上：解析条件 p 值；右上：置换标准偏差条件 p 值；左下：置换秩条件 p 值，第一轮投票率，行标准化邻居], "figures/fig_15_4.png", width: 83%)

图 15.4 表明，对于解析条件标准偏差、基于置换的标准偏差和基于秩的概率值三种方法，在 $alpha = 0.005$ 概率值截断值选择下，FDR 调整的#emph[有趣的]簇之间差异很小；`"High-High"` 簇核心是大都市区域。

Tiefelsdorf（2002）认为，计算局部 Moran's $I_i$ 标准偏差的标准方法应当辅以数值估计，并表明鞍点近似是实现这一目标的计算高效方式。`localmoran.sad` 函数以拟合的线性模型作为第一个参数，因此我们首先拟合一个空（仅截距）模型，但使用案例权重，因为有权投票的人数在不同观测之间差异很大：

#codeblock("lm(I_turnout ~ 1) -> lm_null", size: 7.3pt)

鞍点近似与条件置换一样计算密集，因为它不是对许多样本计算简单度量，而是需要对每个局部近似进行大量数值计算：

#codeblock("lm_null |> localmoran.sad(nb = nb_q, style = \"W\",\n                                  alternative = \"two.sided\") |>\n        summary() -> locm_sad_null", size: 7.3pt)

鞍点近似的主要优点是它接受拟合的线性模型而不仅仅是数值变量，因此分析的是残差。使用仅截距模型时，结果类似于局部 Moran's $I_i$，但我们可以对观测加权，这里按有权投票者计数加权，这应当降低小观测单元的权重：

#codeblock("lm(I_turnout ~ 1, weights = pol_pres15$I_entitled_to_vote) ->\n        lm_null_weights\nlm_null_weights |>\n            localmoran.sad(nb = nb_q, style = \"W\",\n                           alternative = \"two.sided\") |>\n        summary() -> locm_sad_null_weights", size: 7.3pt)

接下来我们添加区分农村、城市和其他类型观测单元的分类变量：

#codeblock("lm(I_turnout ~ Types, weights=pol_pres15$I_entitled_to_vote) ->\n        lm_types\nlm_types |> localmoran.sad(nb = nb_q, style = \"W\",\n                                  alternative = \"two.sided\") |>\n        summary() -> locm_sad_types", size: 7.3pt)

#codeblock("locm_sad_null |> hotspot(Prname=\"Pr. (Sad)\",\n                     cutoff=0.005) -> pol_pres15$locm_sad0\nlocm_sad_null_weights |> hotspot(Prname=\"Pr. (Sad)\",\n                     cutoff = 0.005) -> pol_pres15$locm_sad1\nlocm_sad_types |> hotspot(Prname=\"Pr. (Sad)\",\n                     cutoff = 0.005) -> pol_pres15$locm_sad2", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)]\n    tm_shape(pol_pres15) +\n    tm_polygons(fill = c(\"hs_cp_q\", \"locm_sad0\", \"locm_sad1\",  \"locm_sad2\"),\n    fill.legend = tm_legend(\"Turnout hotspot status \\nLocal Moran's I\",\n            frame = FALSE, item.r = 0),\n    fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n            label.na = \"Not \\\"interesting\\\"\"),\n        lwd = 0.01, fill.free = FALSE) +\n    tm_facets_wrap(columns = 2, rows = 2) +\n    tm_layout(panel.labels = c(\"Permutation rank\", \n         \"saddlepoint null\", \"saddlepoint weighted null\", \n     \"saddlepoint weighted types\"))\n} else {\ntm_shape(pol_pres15) +\n  tm_fill(c(\"hs_cp_q\", \"locm_sad0\", \"locm_sad1\",  \"locm_sad2\"),\n    colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n    title = \"Turnout hotspot status \\nLocal Moran's I\",\n    palette =RColorBrewer::brewer.pal(4, \"Set3\")[c(1, 4, 2)]) +\n  tm_facets(free.scales = FALSE, ncol = 2) + \n  tm_layout(panel.labels = c(\"Permutation rank\", \n     \"saddlepoint null\", \"saddlepoint weighted null\", \n     \"saddlepoint weighted types\"))\n}", size: 7.3pt)

#figr("15.5", [局部 Moran's I 的 FDR 热点簇核心地图，双侧，#emph[有趣的]截断值 $alpha = 0.005$：左上：置换秩条件 p 值；右上：空（仅截距）模型鞍点 p 值；左下：加权空（仅截距）模型鞍点 p 值；右下：加权类型模型鞍点 p 值，第一轮投票率，行标准化邻居], "figures/fig_15_5.png", width: 83%)

#codeblock("rbind(null = append(table(addNA(pol_pres15$locm_sad0)),\n                    c(\"Low-High\" = 0), 1),\n      weighted = append(table(addNA(pol_pres15$locm_sad1)),\n                        c(\"Low-High\" = 0), 1),\n      type_weighted = append(table(addNA(pol_pres15$locm_sad2)),\n                        c(\"Low-High\" = 0), 1))\n#               Low-Low Low-High High-High <NA>\n# null               19        0        55 2421\n# weighted            9        0        52 2434\n# type_weighted      13        0        81 2401", size: 7.3pt)

图 15.5 包含了置换秩簇核心以作比较（左上）。因为鞍点近似允许使用更丰富的均值模型，并且可能因为近似方法本质上是局部的（把 $i$ 处的回归残差值与其邻居的残差联系起来），其余三个面板有所不同。仅截距（空）模型与标准局部 Moran's $I_i$ 相当相似，但按合格选民计数加权去除了大多数 `"Low-Low"` 簇核心。添加类型分类变量增强了城市 `"High-High"` 簇核心，但去除了作为#emph[有趣的]簇核心的华沙行政区。中心行政区被其他行政区包围，所有行政区投票率都高，这不是由自相关驱动，而是因为它们是都市行政区。也可以在使用已纳入全局空间过程的鞍点近似，从而消除标准方法中全局与局部空间自相关的混淆。

同样的事情也可以用精确方法完成，但可能需要更多调整，因为数值积分可能失败，返回 `NaN` 而不是标准偏差的精确估计（Bivand, Müller, and Reder 2009）：

#codeblock("lm_types |> localmoran.exact(nb = nb_q, style = \"W\", \n    alternative = \"two.sided\", useTP=TRUE, truncErr=1e-8) |> \n    as.data.frame() -> locm_ex_types", size: 7.3pt)

#codeblock("locm_ex_types |> hotspot(Prname = \"Pr. (exact)\",\n                         cutoff = 0.005) -> pol_pres15$locm_ex", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)]\n    tm_shape(pol_pres15) +\n    tm_polygons(fill = c(\"locm_sad2\", \"locm_ex\"),\n    fill.legend = tm_legend(\"Turnout hotspot status \\nLocal Moran's I\",\n            frame = FALSE, item.r = 0),\n    fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n            label.na = \"Not \\\"interesting\\\"\"),\n        lwd = 0.01, fill.free = FALSE) +\n    tm_facets_wrap(rows = 1) +\n    tm_layout(panel.labels = c(\"saddlepoint weighted types\",\n    \"Exact weighted types\"))\n\n} else {\ntm_shape(pol_pres15) +\n    tm_fill(c(\"locm_sad2\", \"locm_ex\"), colorNA = \"grey95\",\n        textNA = \"Not \\\"interesting\\\"\", \n        title = \"Turnout hotspot status \\nLocal Moran's I\",\n        palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(1, 4, 2)]) +\n    tm_facets(free.scales = FALSE, ncol = 2) +\n    tm_layout(panel.labels = c(\"saddlepoint weighted types\",\n                               \"Exact weighted types\"))\n}", size: 7.3pt)

#figr("15.6", [局部 Moran's I 的 FDR 热点簇核心地图，双侧，#emph[有趣的]截断值 $alpha = 0.005$：左：加权类型模型鞍点 p 值；右：加权类型模型精确 p 值，第一轮投票率，行标准化邻居], "figures/fig_15_6.png", width: 96%)

如图 15.6 所示，对于相同的回归残差、多重比较调整方法和截断水平，精确方法和鞍点近似方法产生几乎相同的簇分类，精确方法多返回四个#emph[有趣的]观测：

#codeblock("table(Saddlepoint = addNA(pol_pres15$locm_sad2),\n      exact = addNA(pol_pres15$locm_ex))\n#            exact\n# Saddlepoint Low-Low High-High <NA>\n#   Low-Low        13         0    0\n#   High-High       0        81    0\n#   <NA>            2         2 2397", size: 7.3pt)

=== 15.3.2　局部 Getis-Ord $G_i$

局部 Getis-Ord $G_i$ 度量（Getis and Ord 1992, 1996）报告为标准偏差，也可以采用 $G^*_i$ 形式，其中使用 `include.self` 把自身邻居插入邻居对象。如果 `return_internals=TRUE`，也可以返回局部 $G$ 的观测值和期望值及其解析方差。

#codeblock("I_turnout |> \n        localG(lw_q_W, return_internals = TRUE) -> locG", size: 7.3pt)

该度量也可以进行置换推断：

#codeblock("I_turnout |> \n        localG_perm(lw_q_W, nsim = 9999, iseed = 1) -> locG_p", size: 7.3pt)

解析和基于置换的标准偏差的双侧概率值（前两列和行）与基于置换秩的概率值之间的相关性非常强：

#codeblock("cor(cbind(localG=attr(locG, \"internals\")[, \"Pr(z != E(Gi))\"], \n    attr(locG_p, \"internals\")[, c(\"Pr(z != E(Gi))\", \n                                  \"Pr(z != E(Gi)) Sim\")]))\n#                    localG Pr(z != E(Gi)) Pr(z != E(Gi)) Sim\n# localG                  1              1                  1\n# Pr(z != E(Gi))          1              1                  1\n# Pr(z != E(Gi)) Sim      1              1                  1", size: 7.3pt)

=== 15.3.3　局部 Geary's $C_i$

Anselin（2019）扩展了 Anselin（1995），最近因 Josiah Parry 的贡献（拉取请求 https://github.com/r-spatial/spdep/pull/66）被加入 #strong[spdep]。用于 $I_i$ 和 $G_i$ 的条件置换框架也用于 $C_i$：

#codeblock("I_turnout |> \n        localC_perm(lw_q_W, nsim=9999, iseed=1) -> locC_p", size: 7.3pt)

基于置换标准偏差和基于秩的概率值的相关性不像 $G_i$ 那样高，部分反映了 $C_i$ 中自相关观点的差异，它由值之间差异的函数而不是值之积来代表：

#codeblock("cor(attr(locC_p, \"pseudo-p\")[, c(\"Pr(z != E(Ci))\",\n                                 \"Pr(z != E(Ci)) Sim\")])\n#                    Pr(z != E(Ci)) Pr(z != E(Ci)) Sim\n# Pr(z != E(Ci))              1.000              0.966\n# Pr(z != E(Ci)) Sim          0.966              1.000", size: 7.3pt)

#codeblock("locC_p |> hotspot(Prname = \"Pr(z != E(Ci)) Sim\",\n                  cutoff = 0.005) -> pol_pres15$hs_C\nlocG_p |> hotspot(Prname = \"Pr(z != E(Gi)) Sim\",\n                  cutoff = 0.005) -> pol_pres15$hs_G", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)]\n    m1 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_cp_q\",\n        fill.legend = tm_legend(\"Turnout hotspot status\\nLocal Moran I\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n    m2 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_G\",\n        fill.legend = tm_legend(\"Turnout hotspot status\\nLocal Getis/Ord G\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n    m3 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_C\",\n        fill.legend = tm_legend(\"Turnout hotspot status\\nLocal Geary C\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale(values = rev(pal), value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n} else {\nm1 <- tm_shape(pol_pres15) +\n    tm_fill(\"hs_cp_q\", \n            palette = RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)],\n            colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n            title = \"Turnout hotspot status\\nLocal Moran I\") + \n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\nm2 <- tm_shape(pol_pres15) +\n    tm_fill(\"hs_G\",\n            palette = RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)],\n            colorNA = \"grey95\", textNA=\"Not \\\"interesting\\\"\",\n            title = \"Turnout hotspot status\\nLocal Getis/Ord G\") +\n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\nm3 <- tm_shape(pol_pres15) +\n    tm_fill(\"hs_C\",\n            palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1, 3)],\n            colorNA = \"grey95\", textNA=\"Not \\\"interesting\\\"\",\n            title = \"Turnout hotspot status\\nLocal Geary C\") +\n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\n}\ntmap_arrange(m1, m2, m3, nrow=1)", size: 7.3pt)

#figr("15.7", [FDR 热点簇核心地图，双侧，#emph[有趣的]截断值 $alpha = 0.005$：左：局部 Moran's $I_i$；中：局部 Getis-Ord $G_i$；右：局部 Geary's $C_i$；第一轮投票率，行标准化邻居], "figures/fig_15_7.png", width: 83%)

图 15.7 表明，对于相同变量（第一轮投票率）和相同空间权重，使用基于秩置换 FDR 调整概率值和 $alpha = 0.005$ 截断值，由 $I_i$、$G_i$ 和 $C_i$ 识别为#emph[有趣的]簇核心非常相似。在大多数情况下，`"High-High"` 簇核心是城市区域，`"Low-Low"` 核心是北部人口稀少的农村区域，以及靠近南部边境的德国少数民族区域。三个度量在命名簇核心时使用略有不同的策略：$I_i$ 使用 Moran 散点图的象限，$G_i$ 在输入变量均值处分为 `"Low"` 和 `"High"`（与 $I_i$ 元组中的第一个分量相同），单变量 $C_i$ 则在输入变量均值和其滞后的零处分割。与之前一样，不出现的簇类别被丢弃。

作为比较，并在转向多变量 $C_i$ 之前，我们取第二轮（最终轮）投票率的单变量 $C_i$。人们会预期，第一轮前两名候选人之间的决选可能动员了一些没有明确第一轮偏好的选民，但会使一些对第一轮后被淘汰候选人有强烈忠诚的选民失去热情：

#codeblock("pol_pres15 |> \n        st_drop_geometry() |> \n        subset(select = II_turnout) |> \n        localC_perm(lw_q_W, nsim=9999, iseed=1) -> locC_p_II", size: 7.3pt)

#codeblock("locC_p_II |> hotspot(Prname = \"Pr(z != E(Ci)) Sim\",\n                     cutoff = 0.005) -> pol_pres15$hs_C_II", size: 7.3pt)

多变量 $C_i$（Anselin 2019）取为单变量 $C_i$ 之和除以变量数，但置换是固定的，使变量之间的相关性不变：

#codeblock("pol_pres15 |> \n        st_drop_geometry() |> \n        subset(select = c(I_turnout, II_turnout)) |>\n        localC_perm(lw_q_W, nsim=9999, iseed=1) -> locMvC_p", size: 7.3pt)

让我们检查多变量 $C_i$ 是否等于单变量 $C_i$ 的均值：

#codeblock("all.equal(locMvC_p, (locC_p+locC_p_II)/2,\n          check.attributes = FALSE)\n# [1] TRUE", size: 7.3pt)

#codeblock("locMvC_p |> hotspot(Prname = \"Pr(z != E(Ci)) Sim\",\n                    cutoff = 0.005) -> pol_pres15$hs_MvC", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[-c(2,3)]\n    m3 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_C\",\n        fill.legend = tm_legend(\"First round turnout\\nLocal Geary C\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale(values = rev(pal), value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1, 3, 2)]\n    m4 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_C_II\",\n        fill.legend = tm_legend(\"Second round turnout\\nLocal Geary C\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale(values = pal, value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)]\n    m5 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_MvC\",\n        fill.legend = tm_legend(\"Both rounds turnout\\nLocal Multivariate Geary C\",\n                position = tm_pos_out(\"center\",\"bottom\"),\n                frame = FALSE, item.r = 0),\n        fill.scale = tm_scale_categorical(values = pal, value.na = \"grey95\",\n                label.na = \"Not \\\"interesting\\\"\"),\n            lwd = 0.01) +\n        tm_layout(meta.margins = c(.2, 0, 0, 0))\n} else {\nm3 <- tm_shape(pol_pres15) +\n  tm_fill(\"hs_C\", \n    palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1, 3, 2)],\n    colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n    title = \"First round turnout\\nLocal Geary C\") +\n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\nm4 <- tm_shape(pol_pres15) +\n  tm_fill(\"hs_C_II\", \n    palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1, 3, 2)], \n    colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n    title=\"Second round turnout\\nLocal Geary C\") +\n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\nm5 <- tm_shape(pol_pres15) +\n  tm_fill(\"hs_MvC\", \n    palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)],\n    colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n    title = \"Both rounds turnout\\nLocal Multivariate Geary C\") +\n    tm_layout(legend.outside=TRUE, legend.outside.position=\"bottom\")\n}\ntmap_arrange(m3, m4, m5, nrow=1)", size: 7.3pt)

#figr("15.8", [FDR 热点簇核心地图，双侧，#emph[有趣的]截断值 $alpha = 0.005$：左：局部 $C_i$，第一轮投票率；中：局部 $C_i$，第二轮投票率；右：局部多变量 $C_i$，两轮投票率；行标准化邻居], "figures/fig_15_8.png", width: 83%)

图 15.8 表明，多变量度量拾取了在两个单变量度量中被发现#emph[有趣的]观测的聚合元素。我们可以通过交互第一轮和第二轮单变量度量，并与多变量度量列表来分解这一点。

#codeblock("table(droplevels(interaction(addNA(pol_pres15$hs_C),\n                             addNA(pol_pres15$hs_C_II), sep=\":\")), \n      addNA(pol_pres15$hs_MvC))\n#                      \n#                       Positive <NA>\n#   High-High:High-High       81    0\n#   NA:High-High              41   27\n#   Low-Low:Low-Low           25    0\n#   NA:Low-Low                43   11\n#   NA:Other Positive          1    0\n#   NA:Negative                0    1\n#   High-High:NA              15    0\n#   Low-Low:NA                11    3\n#   NA:NA                     36 2200", size: 7.3pt)

对于这些置换结果，多变量情形中有 47 个观测被发现是#emph[有趣的]，而两个单变量 $C_i$ 都未被发现#emph[有趣的]（FDR，截断值 0.005）。几乎所有在第一轮和第二轮中都被发现#emph[有趣的]观测在多变量情形中也是有趣的，但当观测仅在两轮之一中被发现有趣时，结果更为混合。

=== 15.3.4　#strong[rgeoda] 包

Geoda 已被封装为 R 包 #strong[rgeoda]（Li and Anselin 2022），为区域数据中空间自相关的探索提供与 #strong[spdep] 相应部分非常相似的功能。活动对象保持为指向编译代码工作区的指针；对所有操作使用编译代码（如 Geoda 本身）使 #strong[rgeoda] 运行很快，但当需要修改或增强时灵活性较差。

#codeblock("library(rgeoda)\nGeoda_w <- queen_weights(pol_pres15)\nsummary(Geoda_w)\n#                      name               value\n# 1 number of observations:                2495\n# 2          is symmetric:                 TRUE\n# 3               sparsity: 0.00228786229774178\n# 4        # min neighbors:                   1\n# 5        # max neighbors:                  13\n# 6       # mean neighbors:    5.70821643286573\n# 7     # median neighbors:                   6\n# 8           has isolates:               FALSE", size: 7.3pt)

作为比较，我们取上面 2015 年波兰总统选举两轮投票率的多变量 $C_i$ 度量：

#codeblock("lisa <- local_multigeary(Geoda_w, \n    pol_pres15[c(\"I_turnout\", \"II_turnout\")], \n    cpu_threads = max(detectCores() - 1, 1),\n    permutations = 99999, seed = 1)", size: 7.3pt)

邻接邻居与 `poly2nb` 找到的相同：

#codeblock("all.equal(card(nb_q), lisa_num_nbrs(lisa), \n          check.attributes = FALSE)\n# [1] TRUE", size: 7.3pt)

多变量 $C_i$ 值也与上面找到的相同：

#codeblock("all.equal(lisa_values(lisa), c(locMvC_p),\n          check.attributes = FALSE)\n# [1] TRUE", size: 7.3pt)

一个差异是，#strong[rgeoda] 使用的折叠双侧基于秩的置换概率值范围是 $[0, 0.5]$，#strong[spdep] 中也报告了这一点：

#codeblock("apply(attr(locMvC_p, \"pseudo-p\")[,c(\"Pr(z != E(Ci)) Sim\", \n                                \"Pr(folded) Sim\")], 2, range)\n#      Pr(z != E(Ci)) Sim Pr(folded) Sim\n# [1,]             0.0002         0.0001\n# [2,]             0.9990         0.4995", size: 7.3pt)

这意味着对应于 $[0, 1]$ 上 $0.005$ 的截断值在 $[0, 0.5]$ 上是 $0.0025$：

#codeblock("locMvC_p |> hotspot(Prname = \"Pr(folded) Sim\",\n                    cutoff = 0.0025) -> pol_pres15$hs_MvCa", size: 7.3pt)

因此，尽管 `local_multigeary` 在设置簇核心类别时使用了默认截断值 $0.05$，我们可以在编译代码工作区中细化截断值并对 `lisa` 对象的输出分量应用 FDR 调整：

#codeblock("mvc <- factor(lisa_clusters(lisa), levels=0:2,\n              labels = lisa_labels(lisa)[1:3])\nis.na(mvc) <- p.adjust(lisa_pvalues(lisa), \"fdr\") >= 0.0025\npol_pres15$geoda_mvc <- droplevels(mvc)", size: 7.3pt)

在 #strong[rgeoda] 置换中多发现了约 80 个#emph[有趣的]观测，关于实现细节的进一步分析仍在进行中：

#codeblock("addmargins(table(spdep = addNA(pol_pres15$hs_MvCa),\n                 rgeoda = addNA(pol_pres15$geoda_mvc)))\n#           rgeoda\n# spdep      Positive <NA>  Sum\n#   Positive      249    4  253\n#   <NA>           75 2167 2242\n#   Sum           324 2171 2495", size: 7.3pt)

#codeblock("if (tmap4) {\n    pal <- RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)]\n    m5 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"hs_MvC\",\n    fill.legend = tm_legend(\"Both rounds turnout spdep\\nLocal Multivariate Geary C\",\n            position = tm_pos_in(\"left\",\"bottom\"),\n            frame = FALSE, item.r = 0),\n    fill.scale = tm_scale_categorical(values = pal, value.na = \"grey95\",\n            label.na = \"Not \\\"interesting\\\"\"),\n        lwd = 0.01)\n    m6 <- tm_shape(pol_pres15) +\n        tm_polygons(fill = \"geoda_mvc\",\n    fill.legend = tm_legend(\"Both rounds turnout rgeoda\\nLocal Multivariate Geary C\",\n            position = tm_pos_in(\"left\",\"bottom\"),\n            frame = FALSE, item.r = 0),\n    fill.scale = tm_scale_categorical(values = pal, value.na = \"grey95\",\n            label.na = \"Not \\\"interesting\\\"\"),\n        lwd = 0.01)\n} else {\nm5 <- tm_shape(pol_pres15) +\n    tm_fill(\"hs_MvCa\", \n        palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)],\n        colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n  title = \"Both rounds turnout spdep\\nLocal Multivariate Geary C\")\nm6 <- tm_shape(pol_pres15) +\n    tm_fill(\"geoda_mvc\", \n        palette = RColorBrewer::brewer.pal(4, \"Set3\")[c(4, 1)],\n        colorNA = \"grey95\", textNA = \"Not \\\"interesting\\\"\",\n  title=\"Both rounds turnout rgeoda\\nLocal Multivariate Geary C\")\n}\ntmap_arrange(m5, m6, nrow=1)", size: 7.3pt)

#figr("15.9", [FDR 局部多变量 $C_i$ 热点簇核心地图，双侧，#emph[有趣的]截断值 $alpha = 0.0025$（在 $[0, 0.5]$ 上）：左：#strong[spdep]，两轮投票率；右：#strong[rgeoda]，两轮投票率；行标准化邻居], "figures/fig_15_9.png", width: 83%)

图 15.9 表明，虽然在 #strong[spdep] 实现中被发现#emph[有趣的] 242 个观测几乎全部对 #strong[rgeoda] 也是#emph[有趣的]，但后者又发现了 86 个#emph[有趣的]。当然，置换结果必然会变化，但两个实现是否需要修订仍有待确定。

== 15.4　练习

#glist([为什么国际象棋棋盘上的联合计数度量在 `rook` 和 `queen` 邻居之间如此不同？], [请使用棋盘多边形和行标准化 `queen` 邻接邻居重复第 15.1 节所示的模拟。为什么理解空间自相关通常表示我们数据中（不可避免的）误设很重要？], [为什么推荐对局部空间自相关度量进行错误发现率调整？], [比较练习 2（上面）的模拟数据在解析条件方法和鞍点近似下的局部 Moran's $I_i$ 标准偏差值。考虑鞍点近似方法的优缺点。])
