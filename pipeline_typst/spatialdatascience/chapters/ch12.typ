// 12-Interpolation（自动装配；译文源：work/typst/spatialdatascience/translated/12-Interpolation.md）
#import "../template.typ": *

= 第 12 章　空间插值

空间插值是根据观测值估计空间连续变量（场）在未观测空间位置上的值的活动。空间插值的统计方法称为地统计学，关注空间连续现象的建模、预测和模拟。典型问题是缺失值问题：我们在有限数量的采样位置 $s_i, i = 1, ..., n$ 观测现象 $Z(s)$ 的属性，并关注覆盖关注区域的所有位置 $s_0$ 处的属性值，因此必须为未观测位置预测它。这也称为#emph[克里金]，或高斯过程预测。如果 $Z(s)$ 包含白噪声成分 $epsilon$，如 $Z(s) = S(s) + epsilon$（可能反映测量误差），则另一个类似的目标是预测或模拟 $S(s)$ 而不是 $Z(s)$，这可称为#emph[空间滤波]或#emph[平滑]。

本章展示处理地统计数据的简单方法，演示简单插值方法，并探索空间相关建模、空间预测和模拟。第 13 章关注更复杂的多变量和时空地统计模型。我们使用包 #strong[gstat]（Pebesma and Graeler 2022; Pebesma 2004），它为非贝叶斯地统计分析提供了相当广泛的模型和选项。带有 R 实现的贝叶斯方法见 Diggle, Tawn, and Moyeed（1998）、Diggle and Ribeiro Jr.（2007）、Blangiardo and Cameletti（2015）以及 Wikle, Zammit-Mangion, and Cressie（2019）。Heaton et al.（2018）给出了大型数据集方法的概述和比较。

== 12.1　第一个数据集

我们可以读取站点平均 $"NO"_2$ 值（该数据集在第 13 章准备），从包 #strong[gstat] 加载：

#codeblock("library(tidyverse) |> suppressPackageStartupMessages()\nno2 <- read_csv(system.file(\"external/no2.csv\", \n    package = \"gstat\"), show_col_types = FALSE)", size: 7.3pt)

并使用适当的 UTM 投影把它转换为 `sf` 对象：

#codeblock("library(sf)\n# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE\ncrs <- st_crs(\"EPSG:32632\")\nst_as_sf(no2, crs = \"OGC:CRS84\", coords = \n    c(\"station_longitude_deg\", \"station_latitude_deg\")) |>\n    st_transform(crs) -> no2.sf", size: 7.3pt)

接下来，我们可以加载国界并使用 `ggplot` 绘制这些数据，如图 12.1 所示。

#codeblock("read_sf(\"data/de_nuts1.gpkg\") |> st_transform(crs) -> de", size: 7.3pt)

#codeblock("ggplot() + geom_sf(data = de) + \n    geom_sf(data = no2.sf, mapping = aes(col = NO2))", size: 7.3pt)

#figr("12.1", [2017 年德国农村背景站点的空气 $"NO"_2$ 平均浓度], "figures/fig_12_1.png", width: 66%)

如果我们想插值，首先需要决定在哪里插值。这通常在覆盖关注区域的规则格网上进行。从对象 `de` 中的国家轮廓开始，我们可以通过以下方式在德国创建一个规则的 10 km × 10 km 格网：

#codeblock("library(stars) |> suppressPackageStartupMessages()\nst_bbox(de) |>\n  st_as_stars(dx = 10000) |>\n  st_crop(de) -> grd\ngrd\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#         Min. 1st Qu. Median Mean 3rd Qu. Max. NA's\n# values     0       0      0    0       0    0 2076\n# dimension(s):\n#   from to  offset  delta            refsys x/y\n# x    1 65  280741  10000 WGS 84 / UTM z... [x]\n# y    1 87 6101239 -10000 WGS 84 / UTM z... [y]", size: 7.3pt)

这里，我们选择的格网像元不太细，以便在图中仍能看到它们。

也许最简单的插值方法就是反距离加权插值，它是一种加权平均，权重与插值位置的距离成反比：

$ hat(z)(s_0) = frac(sum_(i=1)^n w_i z(s_i), sum_(i=1)^n w_i) $

其中 $w_i = abs(s_0 - s_i)^(-p)$，反距离幂次 $p$ 通常取 2，或使用交叉验证优化。我们可以使用 `gstat::idw` 计算反距离插值：

#codeblock("library(gstat)\ni <- idw(NO2~1, no2.sf, grd)\n# [inverse distance weighted interpolation]", size: 7.3pt)

并把它们绘制在图 12.2 中。

#codeblock("ggplot() + geom_stars(data = i, \n                      aes(fill = var1.pred, x = x, y = y)) + \n    xlab(NULL) + ylab(NULL) +\n    geom_sf(data = st_cast(de, \"MULTILINESTRING\")) + \n    geom_sf(data = no2.sf)", size: 7.3pt)

#figr("12.2", [德国上空 $"NO"_2$ 的反距离加权插值], "figures/fig_12_2.png", width: 66%)

== 12.2　样本变异函数

为了使用地统计方法进行空间预测，我们首先需要确定均值模型和空间相关模型。在最简单的模型 $Z(s) = m + e(s)$ 中，均值是未知常数 $m$，此时空间相关可以用变异函数建模：$gamma(h) = 0.5 E (Z(s) - Z(s+h))^2$。对于具有有限方差 $C(0)$ 的过程，变异函数通过 $gamma(h) = C(0) - C(h)$ 与协变异函数或协方差函数相关联。

样本变异函数通过为距离区间 $h_i = [h_(i,0), h_(i,1)]$ 计算 $gamma(h)$ 的估计得到：

#eqn("12.1")[$ hat(gamma)(h_i) = frac(1, 2 N(h_i)) sum_(j=1)^(N(h_i)) (z(s_i) - z(s_i + h'))^2, quad h_(i,0) <= h' < h_(i,1) $]

其中 $N(h_i)$ 是距离区间 $h_i$ 可用的样本对数量。函数 `gstat::variogram` 计算样本变异函数：

#codeblock("v <- variogram(NO2~1, no2.sf)", size: 7.3pt)

绘制结果如图 12.3 所示。

#codeblock("plot(v, plot.numbers = TRUE, xlab = \"distance h [m]\",\n     ylab = expression(gamma(h)),\n     xlim = c(0, 1.055 * max(v$dist)))", size: 7.3pt)

#figr("12.3", [样本变异函数图], "figures/fig_12_3.png", width: 83%)

函数 `variogram` 为最大距离（`cutoff`：包围盒对角线长度的三分之一）和（恒定）区间宽度（`width`：cutoff 除以 15）选择默认值。这些默认值可以通过以下方式更改：

#codeblock("v0 <- variogram(NO2~1, no2.sf, cutoff = 100000, width = 10000)", size: 7.3pt)

如图 12.4 所示。

#codeblock("plot(v0, plot.numbers = TRUE, xlab = \"distance h [m]\",\n     ylab = expression(gamma(h)),\n     xlim = c(0, 1.055 * max(v0$dist)))", size: 7.3pt)

#figr("12.4", [调整 cutoff 和滞后宽度后的样本变异函数图], "figures/fig_12_4.png", width: 83%)

注意公式 `NO2~1` 用于从数据文件中选择关注变量（`NO2`），并指定均值模型：`~1` 指定仅截距（未知常数均值）模型。

== 12.3　拟合变异函数模型

为了进一步进行空间预测，我们需要对（潜在的）所有距离 $h$ 的变异函数#emph[模型] $gamma(h)$，而不是上面导出的一组估计值。如果用直线连接这些估计值，或假定它们在各自的距离区间上反映常数值，会导致协方差矩阵非正定的统计模型，从而阻碍在预测中使用它们。

为避免这一点，我们把参数模型 $gamma(h)$ 拟合到估计 $hat(gamma)(h_i)$，其中取 $h_i$ 为估计 $hat(gamma)(h_i)$ 涉及的所有 $h'$ 值的均值。例如，我们可以通过以下方式拟合指数变异函数模型：

#codeblock("v.m <- fit.variogram(v, vgm(1, \"Exp\", 50000, 1))", size: 7.3pt)

如图 12.5 中实线所示。

#codeblock("fit.variogram_ml <- function(formula, data, init, ...) {\n  stopifnot(nrow(init) <= 2, inherits(data, \"sf\"), inherits(formula, \"formula\"),\n    inherits(init, \"variogramModel\"))\n  if (nrow(init) == 2)\n    stopifnot(\"Nug\" %in% init$model)\n\n  # convert from parameter vector to \"variogramModel\" class:\n  # x is c(sill, range) or: c(sill, range, nugget)\n  get_model <- function(x, model, min_range = 1e-10) {\n    sill <- x[1]\n    range <- max(x[2], min_range)\n    nugget <- if (length(x) == 3)\n            x[3]\n      else\n            0.\n    m <- vgm(sill, model, range, nugget)\n  }\n\n  # with A <- chol(Q), solve Q x = b for x:\n  ch_solve <- function(A, b) {\n    backsolve(A, forwardsolve(A, b, upper.tri = TRUE, transpose = TRUE))\n  }\n\n  # negative log likelihood, excluding the constant:\n  nll <- function(x, d, res, model, ...) {\n    m <- get_model(x, model, ...)\n    Q <- variogramLine(m, dist_vector = d, covariance = TRUE)\n    Qc <- chol(Q)\n    det <- 2 * sum(log(diag(Qc)))\n    det + t(res) %*% ch_solve(Qc, res)\n  }\n\n  # distance matrix, for optim stability rescaled to [0,1] range\n  d <- st_distance(data) |> units::drop_units()\n  max_d <- max(d)\n  d <- d / max_d\n  # residuals y - X beta: scale to sd 1\n  res <- residuals(lm(formula, data))\n  v <- var(res)\n  res <- res/sqrt(v)\n  if (nrow(init) == 2) {\n    o.init <- c(init$psill[2], init$range[2], init$psill[0])\n    model <- as.character(init$model[2])\n  } else {\n    o.init <- c(init$psill[1], init$range[1])\n    model <- as.character(init$model[1])\n  }\n  o.init[2] <- o.init[2] / max_d # scale to [0,1]\n  o.init[-2] <- o.init[-2] / v   # scale to sd 1\n  o <- optim(o.init, nll, d = d, res = res, model = model, \n            lower = rep(0, length(o.init)), method = \"L-BFGS-B\", ...)$par\n  o[2] <- o[2] * max_d # scale back to distance units\n  o[-2] <- o[-2] * v # scale back to variance v\n  get_model(o, model)\n}\n# use WLS fit model v.m for initial parameters:\nv.ml <- fit.variogram_ml(NO2~1, no2.sf, v.m)\n# plot(v, v.ml, plot.numbers = TRUE)\n# plot(v, v.m, plot.numbers = TRUE) ## draws a single model; draw 2 models in single plot:\npar(xaxs = \"i\", yaxs = \"i\")\nplot(gamma ~ dist, v, \n     xlim = c(0, 1.075 * max(v$dist)), ylim = c(0, 1.05 * max(v$gamma)),\n     xlab = \"distance h [m]\", ylab = expression(gamma(h)))\nlines(variogramLine(v.m, 1.075 * max(v$dist)), lty = 1, col = 'blue')\nlines(variogramLine(v.ml, 1.075 * max(v$dist)), lty = 2, col = 'blue')\ntext(v$dist, v$gamma, v$np, pos = 4)", size: 7.3pt)

#figr("12.5", [样本变异函数（圆点）及使用加权最小二乘（实线）和最大似然估计（虚线）拟合的模型], "figures/fig_12_5.png", width: 90%)

所绘直线的拟合通过加权最小二乘完成，最小化

#eqn("12.2")[$ sum_(i=1)^n w_i (gamma(h_i) - hat(gamma)(h_i))^2, $]

默认权重 $w_i$ 等于 $N(h_i) \/ h^2$。其他权重选项可通过参数 `fit.method` 使用。

作为加权最小二乘拟合的替代方案，可以使用最大似然（ML）或限制最大似然参数估计（Kitanidis and Lane 1985）；在此情况下，它导致相对相似的拟合模型，如图 12.5 中虚线所示。ML 类方法的优点是不需要在式 12.1 中选择距离区间 $h_i$，也不需要在式 12.2 中选择权重 $w_i$。缺点在于它们依赖多元正态分布数据的更强假设，并且对于较大数据集需要迭代求解大小等于观测数量的线性系统；Heaton et al.（2018）比较了专门用于拟合大型数据集模型的方法。

== 12.4　克里金插值

通常，当我们对变量插值时，我们在覆盖目标区域的规则格网的点上进行。首先创建一个带有覆盖目标区域的栅格、外部为 `NA` 的 `stars` 对象。

克里金涉及在任意位置 $s_0$ 对 $Z(s_0)$ 的预测。我们可以使用 `gstat::krige` 对 $"NO"_2$ 进行克里金，参数为趋势模型、数据、预测格网和变异函数模型（图 12.6）：

#codeblock("k <- krige(NO2~1, no2.sf, grd, v.m)\n# [using ordinary kriging]", size: 7.3pt)

#codeblock("ggplot() + geom_stars(data = k, aes(fill = var1.pred, x = x, y = y)) + \n    xlab(NULL) + ylab(NULL) +\n    geom_sf(data = st_cast(de, \"MULTILINESTRING\")) + \n    geom_sf(data = no2.sf) +\n    coord_sf(lims_method = \"geometry_bbox\")", size: 7.3pt)

#figr("12.6", [德国上空的克里金 $"NO"_2$ 浓度], "figures/fig_12_6.png", width: 66%)

== 12.5　区域均值：块克里金

计算区域均值有几种方式。最简单的是取落在目标多边形内的点样本的平均值：

#codeblock("a <- aggregate(no2.sf[\"NO2\"], by = de, FUN = mean)", size: 7.3pt)

更复杂的方式是使用#emph[块克里金]（Journel and Huijbregts 1978），它使用#emph[所有]数据估计变量在目标区域上的均值。用 `krige` 时，可以把目标区域（多边形）作为 `newdata` 参数给出：

#codeblock("b <- krige(NO2~1, no2.sf, de, v.m)\n# [using ordinary kriging]", size: 7.3pt)

现在可以把两幅地图合并为单个对象以创建单幅图（图 12.7）：

#codeblock("b$sample <- a$NO2\nb$kriging <- b$var1.pred", size: 7.3pt)

#codeblock("b |> select(sample, kriging) |> \n        pivot_longer(1:2, names_to = \"var\", values_to = \"NO2\") -> b2\nb2$var <- factor(b2$var, levels = c(\"sample\", \"kriging\"))\nggplot() + geom_sf(data = b2, mapping = aes(fill = NO2)) + facet_wrap(~var) +\n     scale_fill_gradientn(colors = sf.colors(20))", size: 7.3pt)

#figr("12.7", [简单平均（左）和块克里金（右）得到的聚合 $"NO"_2$ 值], "figures/fig_12_7.png", width: 83%)

我们看到信号相似，但简单平均得到的样本均值比块克里金值变异更大；这可能是克里金的平滑效应：聚合区域外的数据点也获得权重。

为了比较均值的标准误，对于样本均值，我们可以通过 $sqrt(sigma^2 \/ n)$ 粗略估计标准误：

#codeblock("SE <- function(x) sqrt(var(x)/length(x))\na <- aggregate(no2.sf[\"NO2\"], de, SE)", size: 7.3pt)

如果样本是通过空间随机抽样获得的，这将是基于设计推断（第 10.4 节）中的实际估计。块克里金方差是基于模型的估计，是克里金的副产品。我们可以在图 12.8 中比较两者，看到与块克里金相比，简单平均方法对区域均值的预测误差给出更大的变异和通常更大的值。

#codeblock("b$sample <- a$NO2\nb$kriging <- sqrt(b$var1.var)\nb |> select(sample, kriging) |> \n        pivot_longer(1:2, names_to = \"var\", \n                     values_to = \"Standard_error\") -> b2\nb2$var <- factor(b2$var, levels = c(\"sample\", \"kriging\"))\nggplot() +\n    geom_sf(data = b2, mapping = aes(fill = Standard_error)) +\n    facet_wrap(~var, as.table = FALSE) + \n    scale_fill_gradientn(colors = sf.colors(20))", size: 7.3pt)

#figr("12.8", [简单平均（左）和块克里金（右）得到的平均 $"NO"_2$ 值标准误], "figures/fig_12_8.png", width: 90%)

== 12.6　条件模拟

如果需要场 $Z(s)$ 的一个或多个条件实现，而不是它们的条件均值，可以通过#emph[条件模拟]获得。这样做的原因可能是需要估计 $g(Z(s))$ 的区域均值，其中 $g(dot)$ 是非线性函数；一个简单例子是 $Z(s)$ 超过阈值的区域比例。

`gstat` 使用的默认方法是顺序模拟算法。这是一个简单算法，随机遍历预测位置，在每个位置：

#glist([进行克里金预测], [从均值和方差等于克里金方差的正态分布中抽取随机变量], [把该值加入条件数据集], [寻找新的随机模拟位置])

直到访问完所有位置。

当 `nsim` 设为一个正值时，这由 `gstat::krige` 执行：

#codeblock("set.seed(13341)\n(s <- krige(NO2~1, no2.sf, grd, v.m, nmax = 30, nsim = 6))\n# drawing 6 GLS realisations of beta...\n# [using conditional Gaussian simulation]\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#       Min. 1st Qu. Median Mean 3rd Qu. Max.  NA's\n# var1  -5.7    6.12   8.68 8.88    11.5 23.9 12456\n# dimension(s):\n#        from to  offset  delta            refsys        values x/y\n# x         1 65  280741  10000 WGS 84 / UTM z...          NULL [x]\n# y         1 87 6101239 -10000 WGS 84 / UTM z...          NULL [y]\n# sample    1  6      NA     NA                NA sim1,...,sim6", size: 7.3pt)

这里调用了 `set.seed()` 以允许复现。

通常需要通过设置 `nmax` 限制克里金估计中包含的（最大）最近邻数量，因为数据集每一步都会增长，否则很快会导致非常长的计算时间和大的内存需求。所得条件模拟如图 12.9 所示。

#codeblock("library(viridis)\ng <- ggplot() + coord_equal() +\n    scale_fill_viridis() +\n    theme_void() +\n    scale_x_discrete(expand=c(0,0)) +\n    scale_y_discrete(expand=c(0,0))\ng + geom_stars(data = s[,,,1:6]) + facet_wrap(~sample)", size: 7.3pt)

#figr("12.9", [$"NO"_2$ 值的六次条件模拟], "figures/fig_12_9.png", width: 74%)

最近已向 `gstat` 添加了条件模拟的替代方法，包括实现圆嵌入法的 `krigeSimCE`（Davies and Bryant 2013），以及实现转向带法的 `krigeSTSimTB`（Schlather 2011）。这些方法对较大数据集或时空数据的条件模拟特别有意义。

== 12.7　趋势模型

本章迄今使用的克里金和条件模拟假定所有空间变异性都是随机过程，由空间协方差模型表征。如果我们有其他与目标变量有意义相关的变量，可以在趋势的线性回归模型中使用它们：

$ Z(s) = sum_(j=0)^p beta_j X_j (s) + e(s) $

其中 $X_0 (s) = 1$，$beta_0$ 是截距，其余 $beta_j$ 是回归系数。添加变量通常会减小残差 $e(s)$ 中的空间相关性及其方差，并带来更精确的预测和更相似的条件模拟。作为例子，我们将使用人口密度来部分解释 $"NO"_2$ 的变化。

=== 12.7.1　人口格网

作为空气中 $"NO"_2$ 的潜在预测变量，我们使用人口密度。$"NO"_2$ 主要由交通产生，而交通在人口密集区域更为密集。人口密度来自 2011 年人口普查，下载为 csv 文件，包含每个 100 m × 100 m 格网像元的居民人数。我们可以通过对居民人数求和把这些数据聚合到目标格网像元：

#codeblock("v <- vroom::vroom(\"aq/pop/Zensus_Bevoelkerung_100m-Gitter.csv\")\nv |> filter(Einwohner > 0) |> \n    select(-Gitter_ID_100m) |>\n    st_as_sf(coords = c(\"x_mp_100m\", \"y_mp_100m\"), crs = 3035) |>\n    st_transform(st_crs(grd)) -> b\na <- aggregate(b, st_as_sf(grd, na.rm = FALSE), sum)", size: 7.3pt)

现在我们有 `a` 中每个格网像元的人口计数。要得到人口密度，需要求出每个像元的面积；对于跨越国界的像元，面积将小于 10 × 10 km：

#codeblock("grd$ID <- 1:prod(dim(grd)) # to identify grid cells\nii <- st_intersects(grd[\"ID\"],\n  st_cast(st_union(de), \"MULTILINESTRING\"), as_points = FALSE)\ngrd_sf <- st_as_sf(grd[\"ID\"], na.rm = FALSE)[lengths(ii) > 0,]\nst_agr(grd_sf) = \"identity\"\niii <- st_intersection(grd_sf, st_union(de))\ngrd$area <- st_area(grd)[[1]] + \n    units::set_units(grd$values, m^2)\ngrd$area[iii$ID] <- st_area(iii)", size: 7.3pt)

除了上面先找出跨越边界的像元再计算其面积的两阶段过程，我们也可以直接对所有像元使用 `st_intersection`，但那会耗时得多。由计数和面积可以计算出密度（图 12.10）并验证总量：

#codeblock("grd$pop_dens <- a$Einwohner / grd$area\nsum(grd$pop_dens * grd$area, na.rm = TRUE) # verify\n# 80323301 [1]\nsum(b$Einwohner)\n# [1] 80324282", size: 7.3pt)

这表明高度一致。使用 `st_interpolate_aw` 会得到完全匹配。

#codeblock("g + geom_stars(data = grd, aes(fill = sqrt(pop_dens), x = x, y = y))", size: 7.3pt)

#figr("12.10", [100 m × 100 m 格网像元的人口密度], "figures/fig_12_10.png", width: 66%)

我们需要把居民人数除以贡献给它的 100 m × 100 m 格网像元数量，才能把人口计数转换为人口密度。

为了在监测网络站点获得人口密度值，我们可以使用 `st_extract`：

#codeblock("grd |>\n  select(\"pop_dens\") |>\n  st_extract(no2.sf) |>\n  pull(\"pop_dens\") |> \n  mutate(no2.sf, pop_dens = _) -> no2.sf", size: 7.3pt)

然后可以考察监测站位置处 $"NO"_2$ 与人口密度之间的线性关系：

#codeblock("summary(lm(NO2~sqrt(pop_dens), no2.sf))\n# \n# Call:\n# lm(formula = NO2 ~ sqrt(pop_dens), data = no2.sf)\n# \n# Residuals:\n#    Min     1Q Median     3Q    Max \n# -7.990 -2.052 -0.505  1.610  8.095 \n# \n# Coefficients:\n#                Estimate Std. Error t value Pr(>|t|)    \n# (Intercept)       4.537      0.685    6.62  5.5e-09 ***\n# sqrt(pop_dens)  326.154     49.366    6.61  5.8e-09 ***\n# ---\n# Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1\n# \n# Residual standard error: 3.13 on 72 degrees of freedom\n# Multiple R-squared:  0.377,   Adjusted R-squared:  0.369 \n# F-statistic: 43.7 on 1 and 72 DF,  p-value: 5.82e-09", size: 7.3pt)

相应的散点图如图 12.11 所示。

#codeblock("plot(NO2 ~ sqrt(pop_dens), no2.sf)\nabline(lm(NO2 ~ sqrt(pop_dens), no2.sf))", size: 7.3pt)

#figr("12.11", [2017 年年均 $"NO"_2$ 浓度与人口密度的散点图，针对农村背景空气质量站], "figures/fig_12_11.png", width: 83%)

在新模型下进行预测涉及首先对残差变异函数建模：

#codeblock("no2.sf <- no2.sf[!is.na(no2.sf$pop_dens),]\nvr <- variogram(NO2~sqrt(pop_dens), no2.sf)\nvr.m <- fit.variogram(vr, vgm(1, \"Exp\", 50000, 1))", size: 7.3pt)

#codeblock("plot(vr, vr.m, plot.numbers = TRUE)", size: 7.3pt)

#figr("12.12", [减去人口密度趋势后的残差变异函数], "figures/fig_12_12.png", width: 83%)

如图 12.12 所示。随后，通过以下方式进行克里金预测（图 12.13）：

#codeblock("kr <- krige(NO2 ~ sqrt(pop_dens), no2.sf, \n            grd[\"pop_dens\"], vr.m)\n# [using universal kriging]", size: 7.3pt)

#codeblock("k$kr1 <- k$var1.pred\nk$kr2 <- kr$var1.pred\nst_redimension(k[c(\"kr1\", \"kr2\")], \n    along = list(what = c(\"kriging\", \"residual kriging\"))) |>\n    setNames(\"NO2\") -> km\ng + geom_stars(data = km, aes(fill = NO2, x = x, y = y)) + \n    geom_sf(data = st_cast(de, \"MULTILINESTRING\")) + \n    geom_sf(data = no2.sf) + facet_wrap(~what) +\n    coord_sf(lims_method = \"geometry_bbox\")", size: 7.3pt)

#figr("12.13", [使用人口密度作为趋势变量对 $"NO"_2$ 值进行克里金], "figures/fig_12_13.png", width: 83%)

其中关键的是，`pop_dens` 值现在可在 `newdata` 对象 `grd` 中的预测位置获得。

与（普通）克里金相比，我们看到一些明显差异：在趋势中使用人口密度的地图跟随人口密度的极值，而不是监测站的极值，并且其值域扩展了普通克里金的值域。然而应当对其持很大保留态度，因为所用站点被过滤为“农村背景”类别，表明它们只代表较低人口密度的条件。图 12.11 的散点图揭示，站点位置处的人口密度比人口密度地图中的密度有限得多，因此右图是在对图 12.11 所示关系进行强烈外推的基础上得到的。

== 12.8　练习

#glist([创建一幅类似图 12.13 的图，把图 12.2 的反距离插值地图添加在左侧。], [创建 idw 地图值与克里金地图值的散点图，以及 idw 与残差克里金地图值的散点图。], [通过在 `krige()` 中设置 `block` 参数，执行#emph[块克里金]，预测以格网像元为中心的块的块平均值，并分别对 10 km（格网像元大小）、50 km 和 200 km 的块大小执行。把这三种块大小得到的估计地图与点克里金得到的地图进行比较，并对所有相关克里金标准误做同样的事情。], [根据上面得到的残差克里金结果，在假定克里金误差服从正态分布的条件下，计算 95% 置信区间下界和上界的地图，并在具有单个（联合）图例的图中显示它们。], [在假定克里金误差服从正态分布的条件下，计算并显示 $"NO"_2$ 点值超过 15 ppm 水平的概率地图。])
