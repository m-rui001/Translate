// 17-Econometrics（自动装配；译文源：work/typst/spatialdatascience/translated/17-Econometrics.md）
#import "../template.typ": *

= 第 17 章　空间计量经济模型

使用空间权重矩阵的空间自回归模型早些时候已用最大似然估计作了较详细的描述（Cliff and Ord 1973, 1981）。一个模型家族以空间计量经济学术语被详细阐述，扩展了早期工作，并在许多情况下使用同时自回归框架和空间权重的行标准化（Anselin 1988）。同时自回归框架和条件自回归框架可以比较，两者都可以用案例权重补充，以反映不同观测的相对重要性（Waller and Gotway 2004）。

在转向介绍拟合空间回归模型所提出的问题之前，值得再提出几点。Kelejian and Piras（2017）最近在空间计量经济学背景下对空间回归作了综述；注意他们的用法是把滞后响应的空间系数称为 $lambda$，把滞后残差的系数称为 $rho$，与其他用法相反（Anselin 1988; LeSage and Pace 2009）；这里我们使用 $rho_("Lag")$ 表示空间滞后模型中的空间系数，使用 $rho_("Err")$ 表示空间误差模型中的空间系数。一个有趣的发现是，相对稠密的空间权重矩阵可能降低模型估计，表明更稀疏的权重更可取（Smith 2009）。另一个有用的发现是，只要协变量本身不表现出空间自相关，残差空间自相关的存在不一定会使回归系数方差估计产生偏差（Smith and Lee 2012）。然而一般而言，响应和协变量的空间过程足迹可能不对齐；如果协变量和残差自相关，且不尝试对空间过程建模，则回归系数方差估计很可能向下偏。

== 17.1　空间计量经济模型：定义

在尝试对空间过程建模时，最早的空间计量经济表示之一是对残差中的空间自相关建模（空间误差模型，SEM）：

$ bold(y) = bold(X) bold(beta) + bold(u), quad bold(u) = rho_("Err") bold(W) bold(u) + bold(epsilon), $

其中 $bold(y)$ 是在 $N$ 个位置各自取得的响应变量观测的 $(N times 1)$ 向量，$bold(X)$ 是 $(N times k)$ 协变量矩阵，$bold(beta)$ 是 $(k times 1)$ 参数向量，$bold(u)$ 是 $(N times 1)$ 空间自相关扰动向量，$bold(epsilon)$ 是独立同分布扰动的 $(N times 1)$ 向量，$rho_("Err")$ 是标量空间参数。

这个模型以及其他空间计量经济模型不适合混合模型框架。这里被建模的空间过程直接与响应、协变量及其系数相互作用。这一建模范式似乎源自把时间序列扩展到二维的较早传统：

$ bold(u) = (bold(I) - rho_("Err") bold(W))^(-1) bold(epsilon), quad bold(y) = bold(X) bold(beta) + (bold(I) - rho_("Err") bold(W))^(-1) bold(epsilon), quad (bold(I) - rho_("Err") bold(W)) bold(y) = (bold(I) - rho_("Err") bold(W)) bold(X) bold(beta) + bold(epsilon). $

如果协变量和响应中的过程匹配，我们应当发现最小二乘与 SEM 的系数之间差异很小，但它们常常分歧，表明应对这一条件采用 Hausman 检验（Pace and LeSage 2008）。这可能与早期关于空间过程匹配时空间等价于单位根和协整的讨论有关（Fingleton 1999）。

仅在响应中具有空间过程的模型称为空间滞后模型（SLM，通常称 SAR——空间自回归）（LeSage and Pace 2009）。Durbin 模型把空间滞后协变量添加到空间模型中包含的协变量中；空间 Durbin 模型由 Mur and Angulo（2006）综述。如果选择在残差中允许空间过程之外还在响应中允许空间过程，又形成两个模型：嵌套所有其他模型的一般嵌套模型（GNM），以及不含空间滞后协变量的模型（SAC，也称为 SARAR——空间自回归—自回归模型）。如果残差和响应都不用空间过程建模，则可以把空间滞后协变量添加到线性模型中，作为空间滞后 X 模型（SLX）（Elhorst 2010; Bivand 2012; LeSage 2014; Halleck Vega and Elhorst 2015）。我们可以把 GNM 写为：

$ bold(y) = rho_("Lag") bold(W) bold(y) + bold(X) bold(beta) + bold(W) bold(X) bold(gamma) + bold(u), quad bold(u) = rho_("Err") bold(W) bold(u) + bold(epsilon), $

其中 $bold(gamma)$ 是 $(k' times 1)$ 参数向量。$k'$ 定义截距和协变量的子集，当使用行标准化空间权重并省略空间滞后截距时通常 $k' = k - 1$。

通过设置 $bold(gamma) = 0$ 可以约束为双空间系数模型 SAC/SARAR，设置 $rho_("Err") = 0$ 为空间 Durbin（SDM），设置 $rho_("Lag") = 0$ 为误差 Durbin 模型（SDEM）。施加更多条件给出空间滞后模型（SLM），取 $bold(gamma) = 0$ 且 $rho_("Err") = 0$；SEM 取 $bold(gamma) = 0$ 且 $rho_("Lag") = 0$；SLX 取 $rho_("Lag") = 0$ 且 $rho_("Err") = 0$。

尽管对协变量可观测的新位置进行预测的问题在不久前已被提出，但回顾各种可能性花了很多年才取得进展（Bivand 2002; Goulard, Laurent, and Thomas-Agnan 2017; Laurent and Margaretic 2021）。用最大似然拟合的 SLM、SDM、SEM、SDEM、SAC 和 GNM 模型的预测方法由 Martin Gubri 作为 Google Summer of Coding 项目贡献。这项工作，以及关于缺失数据类似模型的工作（Suesse 2018），也与探索波士顿数据集中删失的房屋价值中位数相关。预测工作还揭示了这些模型简化形式的重要性：在 SLM、SDM、SAC 和 GNM 模型中，响应中的空间过程与回归系数相互作用。

这些相互作用的后果是：只有当滞后响应的空间系数为零时，协变量的单位变化才会仅以回归系数的值影响响应。当它非零时，全局溢出（影响，impacts）就起作用，应当报告这些影响而不是回归系数（LeSage and Pace 2009; Elhorst 2010; Bivand 2012; LeSage 2014; Halleck Vega and Elhorst 2015）。对于 SDEM 和 SLX 模型，可以报告局部影响，使用线性组合计算每个协变量总影响（协变量及其空间滞后的系数之和）的标准误。

这可以从 GNM 数据生成过程看出：

$ (bold(I) - rho_("Err") bold(W))(bold(I) - rho_("Lag") bold(W)) bold(y) = (bold(I) - rho_("Err") bold(W))(bold(X) bold(beta) + bold(W) bold(X) bold(gamma)) + bold(epsilon), $

重写为：

$ bold(y) = (bold(I) - rho_("Lag") bold(W))^(-1)(bold(X) bold(beta) + bold(W) bold(X) bold(gamma)) + (bold(I) - rho_("Lag") bold(W))^(-1)(bold(I) - rho_("Err") bold(W))^(-1) bold(epsilon). $

$rho_("Lag")$ 与 $bold(beta)$（以及 $bold(gamma)$，如果存在）系数之间存在相互作用。这可以从偏导数看出：$partial y_i \/ partial x_(j r) = ((bold(I) - rho_("Lag") bold(W))^(-1) (bold(I) beta_r + bold(W) gamma_r))_(i j)$。这个稠密矩阵 $S_r (bold(W)) = ((bold(I) - rho_("Lag") bold(W))^(-1) (bold(I) beta_r + bold(W) gamma_r))$ 的主对角线表示直接影响（效应），非对角元素表示间接影响。

Piras and Prucha（2014）重新审视并修正了 Raymond J. G. M. Florax, Folmer, and Rey（2003）（另见 Hendry 2006 和 Raymond J. G. M. Florax, Folmer, and Rey 2006 的评论），发现模型选择的预检验策略的常见用法可能应当被对最适合所建模关系的最一般模型进行估计所取代。鉴于这一发现，这里不使用预检验模型选择。

#strong[spatialreg] 包当前工作集中于细化空间滞后协变量的处理，使用一致的 `Durbin` 参数，它接受逻辑值或给出要以空间滞后形式添加的协变量子集的公式。有人推测某些协变量（例如某些虚拟变量）不应以空间滞后形式添加。这进而扩展到在计算影响时适当处理这些包含的空间滞后协变量。这项工作适用于使用 MCMC 或最大似然拟合的横截面模型，并将为空间面板模型提供便利。

值得提及几乎未被探索的函数形式假设问题，对此灵活结构是有用的，包括 #strong[McSpatial] 包（McMillen 2013）中给出的空间分位数回归。还有离散响应变量的问题，#strong[McSpatial] 中的一些函数、新包 #strong[spldv]（Sarrias and Piras 2022）以及 #strong[spatialprobit] 和 #strong[ProbitSpatial] 包（Wilhelm and Matos 2013; Martinetti and Geniaux 2017）涵盖了其中部分内容；前者的 MCMC 实现基于 LeSage and Pace（2009）。最后，Wagner and Zeileis（2019）展示了如何在递归分区设置中使用 SLM 模型，并在 #strong[lagsarlmtree] 包中使用 `spatialreg::lagsarlm()` 实现。

Bivand and Piras（2015）对 #strong[spatialreg]（Bivand and Piras 2022）中的横截面最大似然和广义矩方法（GMM）估计量，以及用于空间计量经济风格空间回归模型的 #strong[sphet] 的综述大体仍然有效。该综述把这些 R 包中的估计量与其他语言中可用的替代实现进行了比较。综述未涵盖贝叶斯空间计量经济风格空间回归。Millo and Piras（2012）描述的空间面板估计量方面有更多变化，但这里不涵盖。

因为 Bivand, Millo, and Piras（2021）涵盖了空间计量经济学 R 包的许多特性，更新了 Bivand and Piras（2015），并包括广义矩方法和空间面板建模的近期进展，本章将仅限于少量示例，借鉴 Bivand（2017）使用波士顿房屋价值数据集。

== 17.2　#strong[spatialreg] 中的最大似然估计

对于具有单个空间系数的模型（使用 `errorsarlm()` 的 SEM 和 SDEM，使用 `lagsarlm()` 的 SLM 和 SDM），使用 Ord（1975）最初描述的方法。下表显示了可用于使用最大似然估计上述模型的函数。

#block(breakable: false)[
  #tabcap("", [17.1　空间计量经济模型的最大似然估计函数])
  #maketable((18%, 56%, 26%), (table.header([模型], [模型名称], [最大似然估计函数]), [SEM], [空间误差], [`errorsarlm(..., Durbin=FALSE)`], [SEM], [空间误差], [`spautolm(..., family="SAR")`], [SDEM], [空间 Durbin 误差], [`errorsarlm(..., Durbin=TRUE)`], [SLM], [空间滞后], [`lagsarlm(..., Durbin=FALSE)`], [SDM], [空间 Durbin], [`lagsarlm(..., Durbin=TRUE)`], [SAC], [空间自回归组合], [`sacsarlm(..., Durbin=FALSE)`], [GNM], [一般嵌套], [`sacsarlm(..., Durbin=TRUE)`]))
]

估计函数 `errorsarlm()` 和 `lagsarlm()` 接收相似参数，其中前两个 `formula` 和 `data` 被大多数模型估计函数共用。第三个参数是 `listw` 空间权重对象，而如果空间权重可以合理取子集以避免含缺失值的观测，`na.action` 的行为与其他模型估计函数相同。`weights` 参数可用于提供权重，指示方差项中每个观测变异性的已知程度——这对 `lagsarlm()` 不可用。

`Durbin` 参数取代了较早的 `type` 和 `etype` 参数；如果未给出则取 `FALSE`。如果给出，它可以是 `FALSE`、`TRUE`（此时包含所有空间滞后协变量），或一个单侧公式，指定应包含哪些空间滞后协变量。`method` 参数给出计算对数似然函数中对数行列式项的方法，默认为 `"eigen"`，适合中等规模数据集。`interval` 参数给出用于寻找空间系数的 `stats::optimize()` 线搜索的定义域边界。`tol.solve()` 参数传递给 `base::solve()`，用于处理系数数值尺度不同、阻碍方差—协方差矩阵求逆的数据集；`base::solve()` 中的默认值过去要大得多。`control` 参数接收控制值列表，允许更仔细地调整估计函数的运行。

如果用于建模 SAC 和 GNM 设定中两个空间过程的空间权重不同，`sacsarlm()` 函数可以接受第二套空间权重和区间参数。默认使用相同的空间权重。默认使用 `stats::nlminb()` 进行数值优化，使用启发式选择起始值。与 `lagsarlm()` 一样，该函数不接受 `weights` 参数。

在使用较大数据集时，使用数值 Hessian 方法计算系数的方差—协方差矩阵，而不是解析渐近方法。

=== 17.2.1　波士顿房屋价值数据集示例

这些示例使用第 16 章读取和创建的对象，基于 Bivand（2017）。

#codeblock("library(spatialreg)\neigs_489 <- eigenw(lw_q_489)\nSDEM_489 <- errorsarlm(form, data = boston_489, \n      listw = lw_q_489, Durbin = TRUE, zero.policy = TRUE,\n      control = list(pre_eig = eigs_489))\nSEM_489 <- errorsarlm(form, data = boston_489, \n      listw = lw_q_489, zero.policy = TRUE,\n      control = list(pre_eig = eigs_489))", size: 7.3pt)

这里我们使用 `control` 列表参数把预计算的特征值传递给默认 `"eigen"` 方法。

#codeblock("cbind(data.frame(model=c(\"SEM\", \"SDEM\")), \n      rbind(broom::tidy(Hausman.test(SEM_489)), \n            broom::tidy(Hausman.test(SDEM_489))))[,1:4]\n#   model statistic  p.value parameter\n# 1   SEM      52.0 2.83e-06        14\n# 2  SDEM      48.7 6.48e-03        27", size: 7.3pt)

489 个普查区数据集的两个 Hausman 检验结果都表明回归系数确实不同于其非空间对应物，也许表明空间过程的足迹不匹配。

#codeblock("eigs_94 <- eigenw(lw_q_94)\nSDEM_94 <- errorsarlm(form, data=boston_94, listw=lw_q_94,\n                      Durbin = TRUE,\n                      control = list(pre_eig=eigs_94))\nSEM_94 <- errorsarlm(form, data = boston_94, listw = lw_q_94,\n                     control = list(pre_eig = eigs_94))", size: 7.3pt)

对于 94 个空气污染模型输出区，Hausman 检验发现系数之间差异很小：

#codeblock("cbind(data.frame(model=c(\"SEM\", \"SDEM\")), \n      rbind(broom::tidy(Hausman.test(SEM_94)), \n            broom::tidy(Hausman.test(SDEM_94))))[, 1:4]\n#   model statistic p.value parameter\n# 1   SEM     15.66   0.335        14\n# 2  SDEM      9.21   0.999        27", size: 7.3pt)

这与在空气污染模型输出区层 SEM 和 SDEM 模型相对最小二乘或 SLX 增加甚少有关，使用似然比检验：

#codeblock("cbind(data.frame(model=c(\"SEM\", \"SDEM\")),\n      rbind(broom::tidy(LR1.Sarlm(SEM_94)),\n            broom::tidy(LR1.Sarlm(SDEM_94))))[,c(1, 4:6)]\n#   model statistic p.value parameter\n# 1   SEM     2.593   0.107         1\n# 2  SDEM     0.216   0.642         1", size: 7.3pt)

我们可以使用 `spatialreg::LR.Sarlm()` 在嵌套模型之间应用似然比检验，但这里选择 `lmtest::lrtest()`，它给出相同结果，偏好包含空间滞后协变量的模型，无论对普查区还是模型输出区都是如此：

#codeblock("o <- lmtest::lrtest(SEM_489, SDEM_489)\nattr(o, \"heading\")[2] <- \"Model 1: SEM_489\\nModel 2: SDEM_489\"\no\n# Likelihood ratio test\n# \n# Model 1: SEM_489\n# Model 2: SDEM_489\n#   #Df LogLik Df Chisq Pr(>Chisq)    \n# 1  16    274                        \n# 2  29    311 13  74.4    1.2e-10 ***\n# ---\n# Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1", size: 7.3pt)

#codeblock("o <- lmtest::lrtest(SEM_94, SDEM_94)\nattr(o, \"heading\")[2] <- \"Model 1: SEM_94\\nModel 2: SDEM_94\"\no\n# Likelihood ratio test\n# \n# Model 1: SEM_94\n# Model 2: SDEM_94\n#   #Df LogLik Df Chisq Pr(>Chisq)    \n# 1  16   59.7                        \n# 2  29   81.3 13  43.2    4.2e-05 ***\n# ---\n# Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1", size: 7.3pt)

SLX 模型使用最小二乘拟合，也返回对数似然值，让我们检验是否需要在残差中设置空间过程。在普查区数据集中，显然需要：

#codeblock("SLX_489 <- lmSLX(form, data = boston_489, listw = lw_q_489,\n                 zero.policy = TRUE)\no <- lmtest::lrtest(SLX_489, SDEM_489)\nattr(o, \"heading\")[2] <- \"Model 1: SLX_489\\nModel 2: SDEM_489\"\no\n# Likelihood ratio test\n# \n# Model 1: SLX_489\n# Model 2: SDEM_489\n#   #Df LogLik Df Chisq Pr(>Chisq)    \n# 1  28    231                        \n# 2  29    311  1   159     <2e-16 ***\n# ---\n# Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1", size: 7.3pt)

但在输出区情形中不需要。

#codeblock("SLX_94 <- lmSLX(form, data = boston_94, listw = lw_q_94)\no <- lmtest::lrtest(SLX_94, SDEM_94)\nattr(o, \"heading\")[2] <- \"Model 1: SLX_94\\nModel 2: SDEM_94\"\no\n# Likelihood ratio test\n# \n# Model 1: SLX_94\n# Model 2: SDEM_94\n#   #Df LogLik Df Chisq Pr(>Chisq)\n# 1  28   81.2                    \n# 2  29   81.3  1  0.22       0.64", size: 7.3pt)

当我们使用按普查区和输出区的住房单元计数作为案例权重时，这些结果仍然成立：

#codeblock("SLX_489w <- lmSLX(form, data = boston_489, listw = lw_q_489,\n                  weights = units, zero.policy = TRUE)\nSDEM_489w <- errorsarlm(form, data = boston_489,\n                        listw = lw_q_489, Durbin = TRUE,\n                        weights = units, zero.policy = TRUE,\n                        control = list(pre_eig = eigs_489))\no <- lmtest::lrtest(SLX_489w, SDEM_489w)\nattr(o, \"heading\")[2] <- \"Model 1: SLX_489w\\nModel 2: SDEM_489w\"\no\n# Likelihood ratio test\n# \n# Model 1: SLX_489w\n# Model 2: SDEM_489w\n#   #Df LogLik Df Chisq Pr(>Chisq)    \n# 1  28    311                        \n# 2  29    379  1   136     <2e-16 ***\n# ---\n# Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1", size: 7.3pt)

#codeblock("SLX_94w <- lmSLX(form, data = boston_94, listw = lw_q_94,\n                 weights = units)\nSDEM_94w <- errorsarlm(form, data = boston_94, listw = lw_q_94,\n                       Durbin = TRUE, weights = units,\n                       control = list(pre_eig = eigs_94))\no <- lmtest::lrtest(SLX_94w, SDEM_94w)\nattr(o, \"heading\")[2] <- \"Model 1: SLX_94w\\nModel 2: SDEM_94w\"\no\n# Likelihood ratio test\n# \n# Model 1: SLX_94w\n# Model 2: SDEM_94w\n#   #Df LogLik Df Chisq Pr(>Chisq)\n# 1  28   97.5                    \n# 2  29   98.0  1  0.92       0.34", size: 7.3pt)

在这种情况下，并基于 Bivand（2017）提出的论点，使用权重是合理的，因为作为加权中位数值基础的报告住房单元普查区计数从 5 变化到 3,031，空气污染模型输出区计数从 25 变化到 12,411。因此，并且由于尚未开发加权一般嵌套模型，我们不能把 GNM 作为从一般到简单检验的起点，而是从 SDEM 模型开始，并使用 Hausman 检验指导观测单元的选择。

== 17.3　影响

十多年来，全局影响一直被视为报告包含空间滞后响应的模型（SLM、SDM、SAC、GNM）拟合结果的关键（LeSage and Pace 2009）。随后扩展到包含空间滞后协变量的其他模型（SLX、SDEM）（Elhorst 2010; Bivand 2012; Halleck Vega and Elhorst 2015）。对于用最大似然或 GMM 拟合的 SLM、SDM、SAC 和 GNM 模型，系数的方差—协方差矩阵可用，并可用于从多元正态分布中随机抽取，其中均值设为系数值、方差设为估计的方差—协方差矩阵。对于使用贝叶斯方法拟合的这些模型，抽取已经可用。在 SDEM 情形中，未滞后协变量回归系数的抽取代表直接影响，空间滞后协变量系数的抽取代表间接影响，其逐次抽取之和为总影响。

由于 SLX 和 SDEM 模型的推断不需要抽样，对于用最大似然拟合的模型使用线性组合；这里仅显示空气污染变量的结果。文献尚未解决如何报告模型输出的问题，因为现在每个协变量由三个影响表示。在包含空间滞后协变量的地方，两个系数被三个影响取代，这里针对关注的空气污染变量。

#codeblock("sum_imp_94_SDEM <- summary(impacts(SDEM_94))\nrbind(Impacts = sum_imp_94_SDEM$mat[5,], \n      SE = sum_imp_94_SDEM$semat[5,])\n#           Direct Indirect   Total\n# Impacts -0.01276 -0.01845 -0.0312\n# SE       0.00235  0.00472  0.0053", size: 7.3pt)

在 SLX 和 SDEM 模型中，直接影响是同一观测实体中空气污染变化对响应的后果，间接（局部）影响是相邻观测实体中空气污染变化对响应的后果。

#codeblock("sum_imp_94_SLX <- summary(impacts(SLX_94))\nrbind(Impacts = sum_imp_94_SLX$mat[5,], \n      SE = sum_imp_94_SLX$semat[5,])\n#          Direct Indirect    Total\n# Impacts -0.0128 -0.01874 -0.03151\n# SE       0.0028  0.00556  0.00611", size: 7.3pt)

把相同方法应用于加权空间回归，空气污染对房屋价值的总影响减小了，但仍然显著：

#codeblock("sum_imp_94_SDEMw <- summary(impacts(SDEM_94w))\nrbind(Impacts = sum_imp_94_SDEMw$mat[5,], \n      SE = sum_imp_94_SDEMw$semat[5,])\n#           Direct Indirect    Total\n# Impacts -0.00592 -0.01076 -0.01668\n# SE       0.00269  0.00531  0.00559", size: 7.3pt)

总的来说，使用仅包含聚合到空气污染模型输出区层的空间滞后协变量的加权空间回归表示，似乎消除了大多数误设问题；并且如 Bivand（2017）更详细讨论的那样，它给出的污染减排支付意愿远大于误设的替代模型：

#codeblock("sum_imp_94_SLXw <- summary(impacts(SLX_94w))\nrbind(Impacts = sum_imp_94_SLXw$mat[5,], \n      SE = sum_imp_94_SLXw$semat[5,])\n#           Direct Indirect    Total\n# Impacts -0.00620 -0.01221 -0.01842\n# SE       0.00326  0.00628  0.00629", size: 7.3pt)

== 17.4　预测

在波士顿普查区数据集中，有 17 个房屋价值中位数（响应）观测被删失。我们将使用 `"Sarlm"` 对象的 `predict()` 方法填补这些值；该方法由 Martin Gubri 基于 Goulard, Laurent, and Thomas-Agnan（2017）重写，另见 Laurent and Margaretic（2021）。`pred.type` 参数指定文章中所呈现预测策略之一。

以这些为例，比较 SDEM 模型的一些 `pred.type` 变体并进行样本外预测，我们可以看到存在差异，表明这是一个值得研究的方向。对于处理缺失变量已有若干替代提议（Gómez-Rubio, Bivand, and Rue 2015; Suesse 2018）。越来越关注预测的另一个原因在于它对机器学习方法至关重要，在机器学习中，对验证和测试数据集的预测驱动模型设定选择。对于相关空间数据，训练集和其他数据集的选择仍是一个开放问题，而且肯定不像独立数据那样简单。

这里，我们将使用三种不同的预测类型列出删失普查区观测的预测，取幂以回到美元房屋价值中位数。注意 `newdata` 对象的 `row.names()` 与全数据空间权重矩阵的 `"region.id"` 属性匹配，使样本外预测成为可能：

#codeblock("nd <- boston_506[is.na(boston_506$median),]\nt0 <- exp(predict(SDEM_489, newdata = nd, listw = lw_q,\n                  pred.type = \"TS\", zero.policy  =TRUE))\n# Warning in subset.nb(x = nb, subset = subset): subsetting caused\n# increase in subgraph count\nsuppressWarnings(t1 <- exp(predict(SDEM_489, newdata = nd,\n                                    listw = lw_q,\n                                    pred.type = \"KP2\",\n                                    zero.policy = TRUE)))\nsuppressWarnings(t2 <- exp(predict(SDEM_489, newdata = nd,\n                                    listw = lw_q,\n                                    pred.type = \"KP5\",\n                                    zero.policy = TRUE)))", size: 7.3pt)

我们还可以在 INLA 中使用 `"slm"` 模型，在模型拟合函数调用中作为一部分预测缺失响应值。由于 `"slm"` 模型仍处于实验阶段，需要一定的设置代码：

#codeblock("library(INLA)\n# Loading required package: foreach\n# Loading required package: parallel\n# Loading required package: sp\n# This is INLA_23.04.24 built 2023-04-24 19:15:35 UTC.\n#  - See www.r-inla.org/contact-us for how to get help.\n#  - To enable PARDISO sparse library; see inla.pardiso()\n# \n# Attaching package: 'INLA'\n# The following object is masked _by_ '.GlobalEnv':\n# \n#     f\nW <- as(lw_q, \"CsparseMatrix\")\nn <- nrow(W)\ne <- eigenw(lw_q)\nre.idx <- which(abs(Im(e)) < 1e-6)\nrho.max <- 1 / max(Re(e[re.idx]))\nrho.min <- 1 / min(Re(e[re.idx]))\nrho <- mean(c(rho.min, rho.max))\nboston_506$idx <- 1:n\nzero.variance = list(prec = list(initial = 25, fixed = TRUE))\nargs.slm <- list(rho.min = rho.min, rho.max = rho.max, W = W,\n                 X = matrix(0, n, 0), Q.beta = matrix(1,0,0))\nhyper.slm <- list(prec = list(prior = \"loggamma\", \n                              param = c(0.01, 0.01)),\n                  rho = list(initial = 0, prior = \"logitbeta\",\n                             param = c(1,1)))\nWX <- create_WX(model.matrix(update(form, CMEDV ~ .), \n                             data = boston_506), lw_q)\nSDEM_506_slm <- inla(update(form, \n                            . ~ . + WX + f(idx, model = \"slm\",\n                                         args.slm = args.slm,\n                                         hyper = hyper.slm)),\n                 data = boston_506, family = \"gaussian\",\n                 control.family = list(hyper = zero.variance),\n                 control.compute = list(dic = TRUE, cpo = TRUE))\nmv_mean <- exp(SDEM_506_slm$summary.fitted.values$mean[\n               which(is.na(boston_506$median))])", size: 7.3pt)

INLA 还提供预测边际分布的格网估计，提供了一种评估预测值相关不确定性的方式。

#codeblock("data.frame(fit_TS = t0[,1], fit_KP2 = c(t1), fit_KP5 = c(t2),\n    INLA_slm = mv_mean, censored = \n      boston_506$censored[as.integer(attr(t0, \"region.id\"))])\n#     fit_TS fit_KP2 fit_KP5 INLA_slm censored\n# 13   23912   29477   28147    29945    right\n# 14   28126   27001   28516    31142    right\n# 15   30553   36184   32476    37074    right\n# 17   18518   19621   18878    19638    right\n# 43    9564    6817    7561     7641     left\n# 50    8371    7196    7383     7056     left\n# 312  51477   53301   54173    56473    right\n# 313  45921   45823   47095    46791    right\n# 314  44196   44586   45361    42738    right\n# 317  43427   45707   45442    46973    right\n# 337  39879   42072   41127    40885    right\n# 346  44708   46694   46108    44728    right\n# 355  48188   49068   48911    48632    right\n# 376  42881   45883   44966    45875    right\n# 408  44294   44615   45670    47014    right\n# 418  38211   43375   41914    41388    right\n# 434  41647   41690   42398    40950    right", size: 7.3pt)

空间回归工具箱仍不完整，填补空白尚需时间。遗憾的是，空间回归中的若干传统似乎很少借鉴彼此的理解和进展。

== 17.5　练习

#glist([参考 Piras and Prucha（2014）和 Raymond J. G. M. Florax, Folmer, and Rey（2003），如果我们选择使用预检验策略，仅房产数据集以及添加了市镇部门变量的房产属性的线性模型是否显示残差空间依赖？预检验可能指示哪些模型设定？], [纳入市镇部门虚拟变量，或市镇部门区制模型，是否有助于减少残差空间依赖？], [尝试对仅房产模型以及添加市镇部门变量后的模型拟合最大似然 SEM 设定（GMM 代码示例见 Bivand, Millo, and Piras 2021）；扩展到 SDEM 模型。用 SLX 模型重复；如何解释 SLX 模型中残差自相关检验的变化？如何解释 SEM 和 SDEM 模型 Hausman 检验的高度显著结果？], [对仅房产模型以及添加市镇部门变量后的模型拟合 GNM 设定；这些模型能否简化为 SDM 或 SDEM 表示？], [第 16 章练习中得到的模型估计是否比本章的估计更清晰？])
