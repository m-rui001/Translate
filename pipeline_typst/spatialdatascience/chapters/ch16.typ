// 16-SpatialRegression（自动装配；译文源：work/typst/spatialdatascience/translated/16-SpatialRegression.md）
#import "../template.typ": *

= 第 16 章　空间回归

尽管人们可能很自然地专注于解释关注的面支撑响应变量的地图模式，但这种模式可能在很大程度上来自协变量（及其函数形式），以及所涉变量各自的空间足迹。二维空间自回归模型最初没有协变量，并与时间序列有明确联系（Whittle 1954）。其扩展包括线性模型残差中的空间自相关检验，以及把自回归分量应用于响应或残差的模型，后者与残差检验相匹配（Cliff and Ord 1972, 1973）。这些区域数据的“格点”模型通常使用以邻接矩阵形式表示的邻居图来表达观测之间的依赖关系。

当然，在广义最小二乘模型或（广义）线性或非线性混合效应模型（如 #strong[nlme] 及许多其他包提供的模型）中处理空间相关结构不必使用邻居图（Pinheiro and Bates 2000）。这些模型也是空间回归模型，使用观测之间距离的函数以及拟合的变异函数来模拟存在的空间自相关；基于地统计学，这类模型被认为能更清晰地刻画潜在过程（Wall 2004）。例如，#strong[glmmTMB] 包成功地把这一方法用于空间回归（Brooks et al. 2017）。这里我们只考虑使用空间权重矩阵的空间回归。

== 16.1　马尔可夫随机场与多层模型

在疾病制图领域有大量文献使用条件自回归（CAR）和固有 CAR（ICAR）模型于空间结构化随机效应。这些模型扩展到多层模型，其中空间结构化随机效应可以应用于模型的不同层级（Bivand et al. 2017）。为了尝试其中一些变体，我们需要分两步从普查区层和模型输出区聚合层中移除无邻居观测，因为缩减普查区层会在模型输出区层引起无邻居结果。许多模型估计函数接收 `family` 参数，拟合广义线性混合效应模型，其中每个观测的空间随机效应使用邻居关系的马尔可夫随机场表示来结构化。在多层情形中，随机效应可以在组水平上建模，这就是以下示例所呈现的情况。

我们遵循 Gómez-Rubio（2019）对 Pinheiro and Bates（2000）和 McCulloch and Searle（2001）的总结来描述空间回归模型的混合效应模型表示。在高斯线性混合模型设置中，向模型添加随机效应 $u$，响应为 $Y$，固定协变量为 $X$，其系数为 $beta$，误差项 $epsilon_i tilde N(0, sigma^2), i = 1, dots, n$：

$ Y = X beta + Z u + epsilon $

$Z$ 是随机效应的固定设计矩阵。如果有 $n$ 个随机效应，它是 $n times n$ 单位矩阵；如果观测被聚合为 $m$ 组，则有 $m < n$ 个随机效应，它是 $n times m$ 矩阵，显示每个观测属于哪一组。随机效应建模为多元正态分布 $u tilde N(0, sigma_u^2 Sigma)$，$sigma_u^2 Sigma$ 是随机效应的方阵方差—协方差矩阵。

在采用 CAR 模型（Besag 1974）的科学领域与采用同时自回归模型（SAR）（Ord 1975; Hepple 1976）的科学领域之间，逐渐形成了一种也许无益的分裂。尽管 CAR 和 SAR 模型密切相关，这些领域却难以共享应用类似模型的经验，尽管常常引用总结这些模型的关键工作（Ripley 1981, 1988; Cressie 1993）。Ripley 给出的 SAR 方差为（Ripley 1981, 89），这里表示为逆 $Sigma^(-1)$（也称为精度矩阵）：

$ Sigma^(-1) = [(I - rho W)'(I - rho W)] $

其中 $rho$ 是空间自相关参数，$W$ 是表示空间依赖的非奇异空间权重矩阵。CAR 方差为：

$ Sigma^(-1) = (I - rho W) $

其中 $W$ 是对称且严格正定的空间权重矩阵。在固有 CAR 模型情形中，为避免估计空间自相关参数，有：

$ Sigma^(-1) = M = "diag"(n_i) - W $

其中 $W$ 如前为对称且严格正定的空间权重矩阵，$n_i$ 是 $W$ 的行和。Besag-York-Mollié 模型包含固有 CAR 空间结构化随机效应和非结构化随机效应。Leroux 模型结合了非结构化和空间结构化随机效应的矩阵分量，其中空间结构化随机效应取为遵循固有 CAR 设定：

$ Sigma^(-1) = [(1 - rho) I_n + rho M] $

这些模型定义的参考文献可见 Gómez-Rubio（2020），影响 Besag-York-Mollié 和 Leroux 模型的估计问题由 Gerber and Furrer（2015）综述。

最近阐述区域数据建模理论基础的书籍在相关章节直接指出 SAR 与 CAR 模型之间的相似性（Gaetan and Guyon 2010; Van Lieshout 2019）；感兴趣的读者可参考这些来源获取背景信息。

=== 16.1.1　波士顿房价数据集

这里我们使用波士顿住房数据集，它已被重构并配上人口普查区边界（Bivand 2017）。原始数据集使用 506 个人口普查区和一个享乐模型试图估计对清洁空气的支付意愿。响应变量由 1970 年人口普查关于房屋价值问题的有序回答计数构建。响应变量在普查来源中左右删失，并已按高斯处理。关键协变量由校准的气象模型创建，显示较少数量的模型输出区的年度氮氧化物（NOX）水平。回答住房数量也因普查区和模型输出区而异。还有若干其他协变量，一些在普查区层测量，一些仅在城镇层测量，城镇大致对应空气污染模型输出区。

我们可以从 #strong[spData]（Bivand, Nowosad, and Lovelace 2022）读入 506 个普查区数据集，并创建邻接邻居对象，再由其创建行标准化空间权重对象。

#codeblock("library(sf)\nlibrary(spData)\nboston_506 <- st_read(system.file(\"shapes/boston_tracts.gpkg\",\n                      package = \"spData\")[1], quiet = TRUE)", size: 7.3pt)

#codeblock("nb_q <- spdep::poly2nb(boston_506)\nlw_q <- spdep::nb2listw(nb_q, style = \"W\")", size: 7.3pt)

如果检查房屋价值中位数，我们会发现删失值的房屋价值被赋为缺失，受影响的有 17 个普查区。

#codeblock("table(boston_506$censored)\n# \n#  left    no right \n#     2   489    15", size: 7.3pt)

#codeblock("summary(boston_506$median)\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max.    NA's \n#    5600   16800   21000   21749   24700   50000      17", size: 7.3pt)

接下来，我们可以取子集保留具有非删失房屋价值的其余 489 个普查区，并匹配邻居对象。此时邻居对象有一个观测没有邻居。

#codeblock("boston_506$CHAS <- as.factor(boston_506$CHAS)\nboston_489 <- boston_506[!is.na(boston_506$median),]\nnb_q_489 <- spdep::poly2nb(boston_489)\n# Warning in spdep::poly2nb(boston_489): some observations have no neighbours;\n# if this seems unexpected, try increasing the snap argument.\n# Warning in spdep::poly2nb(boston_489): neighbour object has 3 sub-graphs;\n# if this sub-graph count seems unexpected, try increasing the snap argument.\nlw_q_489 <- spdep::nb2listw(nb_q_489, style = \"W\",\n                            zero.policy = TRUE)", size: 7.3pt)

`NOX_ID` 变量指定上层聚合，使我们能够把普查区聚合到空气污染模型输出区。我们可以创建聚合邻居对象和行标准化空间权重对象，并对 `NOX` 变量取均值聚合，以及对河流上的观测的 `CHAS` 查尔斯河虚拟变量聚合。这里遵循第 5.3.1 节针对空间广延变量和强度变量概述的原则；`NOX` 和 `CHAS` 都不能求和，因为它们不是计数变量。

#codeblock("agg_96 <- list(as.character(boston_506$NOX_ID))\nboston_96 <- aggregate(boston_506[, \"NOX_ID\"], by = agg_96,\n                       unique)\nnb_q_96 <- spdep::poly2nb(boston_96)\nlw_q_96 <- spdep::nb2listw(nb_q_96)\nboston_96$NOX <- aggregate(boston_506$NOX, agg_96, mean)$x\nboston_96$CHAS <-\n    aggregate(as.integer(boston_506$CHAS)-1, agg_96, max)$x", size: 7.3pt)

响应变量使用 #strong[matrixStats] 中的 `weightedMedian` 函数和房屋价值类别的中点值进行聚合。按价值类别的住房计数经过打孔检查已发布的普查值，可以在普查区层使用 `weightedMedian` 复现。这里我们发现有两个输出区计算出的加权中位数超过人口普查问题上限 50,000 美元，随后将其移除，因为它们也受到不知道顶部价值类别应插入何值的影响。这是空间广延聚合的情形，对这种情形计数求和是适当的：

#codeblock("nms <- names(boston_506)\nccounts <- 23:31\nfor (nm in nms[c(22, ccounts, 36)]) {\n  boston_96[[nm]] <- aggregate(boston_506[[nm]], agg_96, sum)$x\n}\nbr2 <- \n  c(3.50, 6.25, 8.75, 12.5, 17.5, 22.5, 30, 42.5, 60) * 1000\ncounts <- as.data.frame(boston_96)[, nms[ccounts]]\nf <- function(x) matrixStats::weightedMedian(x = br2, w = x,\n                                     interpolate = TRUE)\nboston_96$median <- apply(counts, 1, f)\nis.na(boston_96$median) <- boston_96$median > 50000\nsummary(boston_96$median)\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max.    NA's \n#    9009   20417   23523   25263   30073   49496       2", size: 7.3pt)

在取子集之前，我们使用从普查打孔得到的普查区人口计数加权平均来聚合其余协变量（Bivand 2017）；这些是空间强度变量，不是计数数据。

#codeblock("POP <- boston_506$POP\nf <- function(x) matrixStats::weightedMean(x[,1], x[,2])\nfor (nm in nms[c(9:11, 14:19, 21, 33)]) {\n  s0 <- split(data.frame(boston_506[[nm]], POP), agg_96)\n  boston_96[[nm]] <- sapply(s0, f)\n}\nboston_94 <- boston_96[!is.na(boston_96$median),]\nnb_q_94 <- spdep::subset.nb(nb_q_96, !is.na(boston_96$median))\nlw_q_94 <- spdep::nb2listw(nb_q_94, style=\"W\")", size: 7.3pt)

现在我们在每个层级都有两个数据集：较低的人口普查区层和较高的空气污染模型输出区层，一个包含删失观测，另一个排除它们。

#codeblock("boston_94a <- aggregate(boston_489[,\"NOX_ID\"], \n                        list(boston_489$NOX_ID), unique)\nnb_q_94a <- spdep::poly2nb(boston_94a)\n# Warning in spdep::poly2nb(boston_94a): some observations have no neighbours;\n# if this seems unexpected, try increasing the snap argument.\n# Warning in spdep::poly2nb(boston_94a): neighbour object has 2 sub-graphs;\n# if this sub-graph count seems unexpected, try increasing the snap argument.\nNOX_ID_no_neighs <-\n        boston_94a$NOX_ID[which(spdep::card(nb_q_94a) == 0)]\nboston_487 <- boston_489[is.na(match(boston_489$NOX_ID,\n                                     NOX_ID_no_neighs)),]\nboston_93 <- aggregate(boston_487[, \"NOX_ID\"],\n                       list(ids = boston_487$NOX_ID), unique)\nrow.names(boston_93) <- as.character(boston_93$NOX_ID)\nnb_q_93 <- spdep::poly2nb(boston_93,\n        row.names = unique(as.character(boston_93$NOX_ID)))", size: 7.3pt)

原始模型把各普查区房屋价值中位数的对数与 NOX 值的平方关联，并包括其他通常与普查区房屋价值相关的协变量，如总房间数、总房龄、族裔、社会地位、到市中心和最近放射状道路的距离、犯罪率，以及反映土地利用（区划、工业）、税收和教育的城镇层变量（Bivand 2017）。这里将使用这一结构来演练拟合空间回归模型时提出的问题，包括存在多个层级的问题。

== 16.2　波士顿数据集的多层模型

ZN、INDUS、NOX、RAD、TAX 和 PTRATIO 变量在 TASSIM 区内实际上没有变异性，因此在多层模型中随机效应可能吸收它们的影响。

#codeblock("form <- formula(log(median) ~ CRIM + ZN + INDUS + CHAS + \n                I((NOX*10)^2) + I(RM^2) + AGE + log(DIS) +\n                log(RAD) + TAX + PTRATIO + I(BB/100) + \n                log(I(LSTAT/100)))", size: 7.3pt)

=== 16.2.1　使用 lme4 的 IID 随机效应

#strong[lme4] 包（Bates et al. 2022）允许我们通过在模型公式中更新随机效应项，在模型输出区层添加独立同分布（IID）非结构化随机效应：

#codeblock("library(Matrix)\nlibrary(lme4)\nMLM <- lmer(update(form, . ~ . + (1 | NOX_ID)), \n            data = boston_487, REML = FALSE)", size: 7.3pt)

把随机效应复制到 `"sf"` 对象中以供制图在下面完成。

#codeblock("boston_93$MLM_re <- ranef(MLM)[[1]][,1]", size: 7.3pt)

=== 16.2.2　使用 hglm 的 IID 和 CAR 随机效应

同一个模型可以使用 #strong[hglm] 包（Alam, Ronnegard, and Shen 2019）估计，它也允许对离散响应建模，这次使用额外的一个单侧公式来表达随机效应项：

#codeblock("library(hglm) |> suppressPackageStartupMessages()\nsuppressWarnings(HGLM_iid <- hglm(fixed = form,\n                                  random = ~1 | NOX_ID,\n                                  data = boston_487,\n                                  family = gaussian()))\nboston_93$HGLM_re <- unname(HGLM_iid$ranef)", size: 7.3pt)

同一个包已扩展到空间结构化的 SAR 和 CAR 随机效应，这需要稀疏空间权重矩阵（Alam, Rönnegård, and Shen 2015）；我们选择二元空间权重：

#codeblock("library(spatialreg)\nW <- as(spdep::nb2listw(nb_q_93, style = \"B\"), \"CsparseMatrix\")", size: 7.3pt)

我们使用 `rand.family` 参数在上层拟合 CAR 模型，其中索引变量 `NOX_ID` 的值与 $W$ 的行名匹配：

#codeblock("suppressWarnings(HGLM_car <- hglm(fixed = form,\n                                  random = ~ 1 | NOX_ID,\n                                  data = boston_487,\n                                  family = gaussian(),\n                                  rand.family = CAR(D=W)))\nboston_93$HGLM_ss <- HGLM_car$ranef[,1]", size: 7.3pt)

=== 16.2.3　使用 R2BayesX 的 IID 和 ICAR 随机效应

#strong[R2BayesX] 包（Umlauf et al. 2022）为结构化加性回归模型提供灵活支持，包括空间多层模型。模型包括在上层使用 `sx` 模型项中的 `"re"` 设定的 IID 非结构化随机效应（Umlauf et al. 2015）；我们选择 `"MCMC"` 方法：

#codeblock("library(R2BayesX) |> suppressPackageStartupMessages()", size: 7.3pt)

#codeblock("BX_iid <- bayesx(update(form, . ~ . + sx(NOX_ID, bs = \"re\")),\n                 family = \"gaussian\", data = boston_487,\n                 method = \"MCMC\", iterations = 12000,\n                 burnin = 2000, step = 2, seed = 123)", size: 7.3pt)

#codeblock("boston_93$BX_re <- BX_iid$effects[\"sx(NOX_ID):re\"][[1]]$Mean", size: 7.3pt)

以及 `"mrf"`（马尔可夫随机场）空间结构化固有 CAR 随机效应设定，基于从上层合适的 `"nb"` 对象转换得到的图。`"nb"` 对象的 `"region.id"` 属性需要包含与 `sx` 效应项中索引变量对应的值，以便内部构造设计矩阵 $Z$：

#codeblock("RBX_gra <- nb2gra(nb_q_93)\nall.equal(row.names(RBX_gra), attr(nb_q_93, \"region.id\"))\n# [1] TRUE", size: 7.3pt)

正如上面在固有 CAR 模型定义中所见，邻居计数被放在对角线上，但当前实现使用稠密而非稀疏矩阵：

#codeblock("all.equal(unname(diag(RBX_gra)), spdep::card(nb_q_93))\n# [1] TRUE", size: 7.3pt)

`sx` 模型项继续包含索引变量，现在通过固有 CAR 精度矩阵：

#codeblock("BX_mrf <- bayesx(update(form, . ~ . + sx(NOX_ID, bs = \"mrf\",\n                                         map = RBX_gra)), \n                 family = \"gaussian\", data = boston_487,\n                 method = \"MCMC\", iterations = 12000,\n                 burnin = 2000, step = 2, seed = 123)", size: 7.3pt)

#codeblock("boston_93$BX_ss <- BX_mrf$effects[\"sx(NOX_ID):mrf\"][[1]]$Mean", size: 7.3pt)

=== 16.2.4　使用 INLA 的 IID、ICAR 和 Leroux 随机效应

Bivand, Gómez-Rubio, and Rue（2015）以及 Gómez-Rubio（2020）介绍了 #strong[INLA] 包（Rue, Lindgren, and Teixeira Krainski 2022）和 `inla` 模型拟合函数在空间回归模型中的使用：

#codeblock("library(INLA) |> suppressPackageStartupMessages()", size: 7.3pt)

尽管细节不同，通过向固定模型公式添加非结构化随机效应项的方法与上面所见非常相似：

#codeblock("INLA_iid <- inla(update(form, . ~ . + f(NOX_ID, model = \"iid\")),\n                 family = \"gaussian\", data = boston_487)", size: 7.3pt)

#codeblock("boston_93$INLA_re <- INLA_iid$summary.random$NOX_ID$mean", size: 7.3pt)

与大多数实现一样，需要注意使索引变量与空间权重匹配；此例使用索引 $1, dots, 93$，而不是直接使用 `NOX_ID` 变量：

#codeblock("ID2 <- as.integer(as.factor(boston_487$NOX_ID))", size: 7.3pt)

使用相同的稀疏二元空间权重矩阵，固有 CAR 表示在内部构造：

#codeblock("INLA_ss <- inla(update(form, . ~ . + f(ID2, model = \"besag\",\n                                       graph = W)),\n                family = \"gaussian\", data = boston_487)", size: 7.3pt)

#codeblock("boston_93$INLA_ss <- INLA_ss$summary.random$ID2$mean", size: 7.3pt)

Gómez-Rubio（2020）给出的稀疏 Leroux 表示可以按以下方式构造：

#codeblock("M <- Diagonal(nrow(W), rowSums(W)) - W\nCmatrix <- Diagonal(nrow(M), 1) -  M", size: 7.3pt)

该模型可以使用 `"generic1"` 模型及指定精度矩阵来估计：

#codeblock("INLA_lr <- inla(update(form, . ~ . + f(ID2, model = \"generic1\",\n                                       Cmatrix = Cmatrix)),\n                family = \"gaussian\", data = boston_487)", size: 7.3pt)

#codeblock("boston_93$INLA_lr <- INLA_lr$summary.random$ID2$mean", size: 7.3pt)

=== 16.2.5　使用 mgcv::gam() 的 ICAR 随机效应

以非常相似的方式，#strong[mgcv] 包（Wood 2022）中的 `gam` 函数可以接收使用上层合适 `"nb"` 对象的 `"mrf"` 项。在这种情况下，`"nb"` 对象需要把 `"region.id"` 属性的内容复制为邻居列表分量的名称，并且索引变量需要是因子（Wood 2017）：

#codeblock("library(mgcv)\nnames(nb_q_93) <- attr(nb_q_93, \"region.id\")\nboston_487$NOX_ID <- as.factor(boston_487$NOX_ID)", size: 7.3pt)

空间结构化项的设定再次在细节上与上面的不同，但达到相同目的。在这种情况下，`bayesx` 的 `"REML"` 方法给出的结果与使用 `"REML"` 的 `gam` 相同：

#codeblock("GAM_MRF <- gam(update(form, . ~ . + s(NOX_ID, bs = \"mrf\",\n                                      xt = list(nb = nb_q_93))),\n               data = boston_487, method = \"REML\")", size: 7.3pt)

上层随机效应可以通过预测项提取；如我们所见，属于同一上层空气污染模型输出区的所有下层普查区的值相同：

#codeblock("ssre <- predict(GAM_MRF, type = \"terms\", \n                se = FALSE)[, \"s(NOX_ID)\"]\nall(sapply(tapply(ssre, list(boston_487$NOX_ID), c),\n           function(x) length(unique(round(x, 8))) == 1))\n# [1] TRUE", size: 7.3pt)

因此我们可以为每个上层单元返回第一个值：

#codeblock("boston_93$GAM_ss <- aggregate(ssre, list(boston_487$NOX_ID), \n                              head, n=1)$x", size: 7.3pt)

=== 16.2.6　上层随机效应：小结

在 `hglm`、`bayesx`、`inla` 和 `gam` 的情况下，我们也可以在没有进一步重大困难的情况下对离散响应建模；`bayesx`、`inla` 和 `gam` 还便于对所含协变量的函数形式拟合进行推广。

遗憾的是，这些多层模型中空气污染变量的系数估计没有帮助。它们都如预期为负，但纳入模型输出区层效应（IID 或空间结构化）使得难以把观测尺度的影响与在该尺度而非普查区层观测的协变量的影响区分开来。

图 16.1 显示，空气污染模型输出区层 IID 随机效应在报告的四组模型拟合函数之间非常相似。在所有地图中，中心市区区域具有更强的负随机效应值，但也在很近的邻近区域发现强正值；郊区取更接近零的值。

#codeblock("library(tmap, warn.conflicts=FALSE)\ntmap4 <- packageVersion(\"tmap\") >= \"3.99\"\nif (tmap4) {\n    tm_shape(boston_93) +\n    tm_polygons(fill = c(\"MLM_re\", \"HGLM_re\", \"INLA_re\", \"BX_re\"),\n        fill.legend = tm_legend(\"IID\", frame=FALSE, item.r = 0),\n        fill.free = FALSE, lwd = 0.01,\n        fill.scale = tm_scale(midpoint = 0, values = \"brewer.rd_yl_gn\")) +\n    tm_facets_wrap(columns = 2, rows = 2) + \n    tm_layout(panel.labels = c(\"lmer\", \"hglm\", \"inla\", \"bayesx\"))\n} else {\ntm_shape(boston_93) +\n  tm_fill(c(\"MLM_re\", \"HGLM_re\", \"INLA_re\", \"BX_re\"),\n          midpoint = 0, title = \"IID\") +\n  tm_facets(free.scales = FALSE) +\n  tm_borders(lwd = 0.3, alpha = 0.4) + \n  tm_layout(panel.labels = c(\"lmer\", \"hglm\", \"inla\", \"bayesx\"))\n}", size: 7.3pt)

#figr("16.1", [使用 #strong[lme4]、#strong[hglm]、#strong[INLA] 和 #strong[R2BayesX] 估计的空气污染模型输出区层 IID 随机效应；响应 `log(median)` 的范围为 2.1893], "figures/fig_16_1.png", width: 83%)

图 16.2 显示，空间结构化随机效应也彼此非常相似；在考虑随机效应项取值范围的条件下，`"SAR"` 空间平滑可能比 `"CAR"` 平滑略更平滑。

#codeblock("if (tmap4) {\n    tm_shape(boston_93) +\n    tm_polygons(fill = c(\"HGLM_ss\", \"INLA_lr\", \"INLA_ss\", \"BX_ss\", \n            \"GAM_ss\"),\n        fill.legend = tm_legend(\"SSRE\", frame=FALSE, item.r = 0),\n        fill.free = FALSE, lwd = 0.1,\n        fill.scale = tm_scale(midpoint = 0, values = \"brewer.rd_yl_gn\")) +\n    tm_facets_wrap(columns = 3, rows = 2) + \n    tm_layout(panel.labels = c(\"hglm CAR\", \"inla Leroux\",\n             \"inla ICAR\", \"bayesx ICAR\", \"gam ICAR\"))\n} else {\ntm_shape(boston_93) +\n  tm_fill(c(\"HGLM_ss\", \"INLA_lr\", \"INLA_ss\", \"BX_ss\", \n            \"GAM_ss\"), midpoint = 0, title = \"SSRE\") +\n  tm_facets(free.scales = FALSE) + \n  tm_borders(lwd = 0.3, alpha = 0.4) +\n  tm_layout(panel.labels = c(\"hglm CAR\", \"inla Leroux\",\n             \"inla ICAR\", \"bayesx ICAR\", \"gam ICAR\"))\n}", size: 7.3pt)

#figr("16.2", [使用 #strong[hglm]、#strong[HSAR]、#strong[INLA]、#strong[R2BayesX] 和 #strong[mgcv] 估计的空气污染模型输出区层空间结构化随机效应], "figures/fig_16_2.png", width: 83%)

尽管仍非常需要更全面地比较包括多层能力的空间回归模型拟合函数，但近年来已经取得了很大进展。Vranckx, Neyens, and Faes（2019）最近对疾病制图空间回归作了比较综述，通常设置在由期望计数作为偏移的泊松回归框架中。Bivand and Gómez-Rubio（2021）中比较了使用空间权重矩阵估计空间生存模型的方法与空间 probit 模型。

== 16.3　练习

#glist([使用归档的 #strong[HSAR] 包中的 Athens 住房数据构建多层数据集：https://cran.r-project.org/src/contrib/Archive/HSAR/HSAR\_0.5.1.tar.gz，并自 2.2.1 版起包含在 #strong[spData] 中。市镇部门属性值在哪一步被复制到每个市镇部门内的所有点观测？], [在两个层级创建邻居对象。在上层检验 `greensp` 的空间自相关，然后在下层检验。把市镇部门绿地面积（平方米）复制到点支撑属性水平的主要后果是什么？], [使用 vignette 中的公式对象，评估添加复制出的上层变量是否似乎合理。使用 `mgcv::gam` 仅用下层变量，以及同时用下层和上层变量拟合线性混合效应模型（IID，由标识市镇部门的 `num_dep` 分组）。你的结论有差异吗？], [通过把 IID 随机效应替换为 `"mrf"` 马尔可夫随机场以及上面创建的邻接邻居对象来完成分析。你认为例如根据 `greensp` 等市镇部门层变量得出任何结论是否合理？])
