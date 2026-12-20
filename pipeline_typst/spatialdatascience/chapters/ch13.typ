// 13-Geostatistics（自动装配；译文源：work/typst/spatialdatascience/translated/13-Geostatistics.md）
#import "../template.typ": *

= 第 13 章　多变量与时空地统计学

在第 12 章介绍的简单插值方法基础上，本章继续讨论多变量地统计学和时空地统计学。多变量地统计学（Bivand, Pebesma, and Gómez-Rubio 2013 有更广泛的说明）将被简要介绍。时空地统计学则通过一个完整的时空插值案例研究来说明，使用 $"NO"_2$ 空气质量数据，并以人口密度作为协变量。

== 13.1　准备空气质量数据集

我们使用的数据集来自欧洲环境署（EEA）的空气质量数据集。欧洲成员国向该机构报告空气质量测量值。所谓#emph[经过验证的]数据由成员国进行质量控制，并按年报告。它们构成政策合规评估和（应对）措施的基础。

EEA 的空气质量电子报告网站提供对欧洲成员国报告数据的访问。我们决定下载逐小时（时间序列）数据，这是主要测量的数据。一个 Web 表单帮助把简单选择条件转换为 http `GET` 请求。该 URL 用于选择德国（`CountryCode=DE`）2017 年（`Year_from`、`Year_to`）的所有经过验证的（`Source=E1a`）$"NO"_2$（`Pollutant=8`）数据。它返回一个文本文件，其中包含一组 CSV 文件的 URL，每个 CSV 包含单个测量站在整个时段的逐小时值。这些文件被下载并使用 `dos2unix` 命令行工具转换为正确编码。

下面，我们把除包含站点元数据的单个文件之外的所有文件读入列表：

#codeblock("files <- list.files(\"aq\", pattern = \"*.csv\", full.names = TRUE)\nfiles <- setdiff(files, \"aq/AirBase_v8_stations.csv\") # metadata file\nr <- lapply(files, function(f) read.csv(f))", size: 7.3pt)

然后把时间变量转换为 `POSIXct` 变量，并按时间排序：

#codeblock("Sys.setenv(TZ = \"UTC\") # don't use local time zone\nr <- lapply(r, function(f) {\n        f$t = as.POSIXct(f$DatetimeBegin) \n        f[order(f$t), ] \n    }\n)", size: 7.3pt)

我们移除较小的子数据集（它们在这个数据集中没有逐小时数据）：

#codeblock("r <- r[sapply(r, nrow) > 1000]\nnames(r) <- sapply(r,\n               function(f) unique(f$AirQualityStationEoICode))\nlength(r) == length(unique(names(r)))\n# [1] TRUE", size: 7.3pt)

然后用 `xts::cbind` 合并所有文件，使记录根据匹配时间组合：

#codeblock("library(xts) |> suppressPackageStartupMessages()\nr <- lapply(r, function(f) xts(f$Concentration, f$t))\naq <- do.call(cbind, r)", size: 7.3pt)

对这个数据集，通常的进一步选择是选择 75% 的已测逐小时值有效的站点，即丢弃缺失逐小时值超过 25% 的站点。已知 `mean(is.na(x))` 给出向量 `x` 中缺失值的#emph[比例]，我们可以把这个函数应用于各列（站点）：

#codeblock("sel <- apply(aq, 2, function(x) mean(is.na(x)) < 0.25)\naqsel <- aq[, sel]", size: 7.3pt)

接下来，读取站点元数据，并通过以下方式筛选德国的农村背景站点（`"DE"`）：

#codeblock("library(tidyverse) |> suppressPackageStartupMessages()\nread.csv(\"aq/AirBase_v8_stations.csv\", sep = \"\\t\") |>\n    as_tibble() |> \n    filter(country_iso_code == \"DE\",\n           station_type_of_area == \"rural\",\n           type_of_station == \"Background\") -> a2", size: 7.3pt)

这些站点包含坐标，通过以下方式创建带有（静态）站点元数据的 `sf` 对象：

#codeblock("library(sf) |> suppressPackageStartupMessages()\na2.sf <- st_as_sf(a2, crs = 'OGC:CRS84',\n  coords = c(\"station_longitude_deg\", \"station_latitude_deg\"))", size: 7.3pt)

现在我们把空气质量测量值取子集，只包含农村背景类型的站点，保存在 `a2` 中：

#codeblock("sel <- colnames(aqsel) %in% a2$station_european_code\naqsel <- aqsel[, sel]\ndim(aqsel)\n# [1] 8760   74", size: 7.3pt)

我们可以计算站点均值并通过以下方式把其连接到站点位置：

#codeblock("tb <- tibble(NO2 = apply(aqsel, 2, mean, na.rm = TRUE), \n            station_european_code = colnames(aqsel))\ncrs <- st_crs('EPSG:32632')\nright_join(a2.sf, tb) |> st_transform(crs) -> no2.sf \nread_sf(\"data/de_nuts1.gpkg\") |> st_transform(crs) -> de", size: 7.3pt)

站点平均 $"NO"_2$ 浓度以及国界如图 12.1 所示。

== 13.2　多变量地统计学

多变量地统计学涉及多个变量的#emph[联合]建模、预测和模拟：

$ Z_1 (s) = X_1 beta_1 + e_1 (s) $

$ dots $

$ Z_n (s) = X_n beta_n + e_n (s). $

除了每个变量的观测、趋势模型和变异函数之外，还需要每对残差变量的#emph[交叉]变异函数，描述 $e_i (s)$、$e_j (s+h)$ 的协方差。如果这种交叉协方差非零，那么对 $e_j (s+h)$ 的了解可能有助于预测（或模拟）$e_i (s)$。当 $Z_j (s)$ 的采样比 $Z_i (s)$ 更密集时尤其如此。在这个模型下的预测和模拟称为协同克里金和协同模拟。使用 gstat 的例子可在运行以下演示脚本时找到：

#codeblock("library(gstat)\ndemo(cokriging)\ndemo(cosimulation)", size: 7.3pt)

Bivand, Pebesma, and Gómez-Rubio（2013）对其作了进一步说明和讨论。

在考虑的变量观测于同一组位置（例如不同空气质量参数）的情况下，使用协同克里金相对于直接（单变量）克里金的统计#emph[增益]往往是有限的，甚至可忽略不计。不过，增益可能在于预测是真正的多变量预测：除了预测向量 $hat(Z(s_0)) = (hat(Z)_1 (s_0), ..., hat(Z)_n (s_0))$ 之外，我们还得到预测误差的完整协方差矩阵（Ver Hoef and Cressie 1993）。利用这些预测误差协方差，对 $hat(Z)(s_0)$ 的任何线性组合（如 $hat(Z)_2 (s_0) - hat(Z)_1 (s_0)$），都可以得到该组合的标准误。

尽管直接变异函数和交叉变异函数集可以自动计算和拟合，但当变量数量变大时，多变量地统计建模很快变得难以管理，因为所需的直接和交叉变异函数数量为 $n(n+1)\/2$。

如果不同变量指代在不同时间步取得的同一变量，可以使用多变量（协同克里金）预测方法，但这不允许在两个时间步之间插值。为此，以及为了处理在许多时间瞬间观测数据的情况，还可以把其变化建模为连续空间#emph[和]时间的函数，即 $Z(s, t)$，这将在下一节进行。

== 13.3　时空地统计学

时空地统计过程被建模为在空间和时间处处都有值的变量 $Z(s, t)$，其中 $s$ 和 $t$ 是连续索引的空间和时间索引。给定观测 $Z(s_i, t_j)$ 和变异函数（协方差）模型 $gamma(s, t)$，我们可以使用标准高斯过程理论在任意空间/时间位置 $(s_0, t_0)$ 预测 $Z(s_0, t_0)$。

最近有几本书讨论了处理和建模时空地统计数据的现代方法，包括 Wikle, Zammit-Mangion, and Cressie（2019）以及 Blangiardo and Cameletti（2015）。这里我们使用 Gräler, Pebesma, and Heuvelink（2016），并给出一些简单例子，使用上一章也使用的数据集。

=== 13.3.1　时空变异函数模型

从本章开头构造的 `aq` 中 $"NO"_2$ 数据的时空矩阵开始，我们把在农村背景站点取得的完整记录选入 `aqsel`。可以通过以下方式选择这 74 个站点的空间位置：

#codeblock("sfc <- st_geometry(a2.sf)[match(colnames(aqsel),\n                           a2.sf$station_european_code)] |>\n  st_transform(crs)", size: 7.3pt)

最后构建以时间和站点为维度的 `stars` 矢量数据立方体：

#codeblock("library(stars)\n# Loading required package: abind\nst_as_stars(NO2 = as.matrix(aqsel)) |>\n    st_set_dimensions(names = c(\"time\", \"station\")) |>\n    st_set_dimensions(\"time\", index(aqsel)) |>\n    st_set_dimensions(\"station\", sfc) -> no2.st\nno2.st\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#      Min. 1st Qu. Median Mean 3rd Qu. Max.  NA's\n# NO2  -8.1    3.02   5.66 8.39    10.4  197 16134\n# dimension(s):\n#         from   to         offset   delta            refsys point\n# time       1 8760 2017-01-01 UTC 1 hours           POSIXct    NA\n# station    1   74             NA      NA WGS 84 / UTM z...  TRUE\n#                                          values\n# time                                       NULL\n# station POINT (439814 ...,...,POINT (456668 ...", size: 7.3pt)

由此，可以使用以下方式计算时空变异函数：

#codeblock("library(gstat)", size: 7.3pt)

#codeblock("v.st <- variogramST(NO2~1, no2.st[,1:(24*31)], tlags = 0:48, \n    cores = getOption(\"mc.cores\", 2))", size: 7.3pt)

如图 13.1 所示。

#codeblock("v1 <- plot(v.st)\nv2 <- plot(v.st, map = FALSE, legend = list())\nprint(v1, split = c(1,1,2,1), more = TRUE)\nprint(v2, split = c(2,1,2,1), more = FALSE)", size: 7.3pt)

#figr("13.1", [2017 年德国农村背景站点逐小时 $"NO"_2$ 浓度的时空样本变异函数；右图中颜色对应时间滞后（黄色表示更晚）；距离单位为 m], "figures/fig_13_1.png", width: 83%)

对这个样本变异函数，我们可以拟合变异函数模型。这里尝试的一个相对灵活的模型是乘积和模型（Gräler, Pebesma, and Heuvelink 2016），通过以下方式拟合：

#codeblock("# product-sum\nprodSumModel <- vgmST(\"productSum\",\n    space = vgm(150, \"Exp\", 200000, 0),\n    time = vgm(20, \"Sph\", 6, 0),\n    k = 2)\n#v.st$dist = v.st$dist / 1000\nStAni <- estiStAni(v.st, c(0,200000))\n(fitProdSumModel <- fit.StVariogram(v.st, prodSumModel,\n    fit.method = 7, stAni = StAni, method = \"L-BFGS-B\",\n    control = list(parscale = c(1,100000,1,1,0.1,1,10)),\n    lower = rep(0.0001, 7)))\n# space component: \n#   model    psill range\n# 1   Nug   0.0166     0\n# 2   Exp 152.7046 83590\n# time component: \n#   model   psill range\n# 1   Nug  0.0001  0.00\n# 2   Sph 25.5736  5.77\n# k: 0.00397635996859073", size: 7.3pt)

如图 13.2 所示，也可以绘制为线框图，如图 13.3 所示。拟合这个模型对所选参数相当敏感，原因可能是可用的监测网站点数量相对较少（74 个）。

#codeblock("plot(v.st, fitProdSumModel, wireframe = FALSE, all = TRUE, \n     scales = list(arrows = FALSE), zlim = c(0, 150))", size: 7.3pt)

#figr("13.2", [拟合到时空样本变异函数的乘积和模型], "figures/fig_13_2.png", width: 83%)

#codeblock("plot(v.st, model = fitProdSumModel, wireframe = TRUE, all = TRUE, \n     scales = list(arrows = FALSE), zlim = c(0, 185))", size: 7.3pt)

#figr("13.3", [拟合的时空变异函数模型的线框图], "figures/fig_13_3.png", width: 90%)

Gräler, Pebesma, and Heuvelink（2016）给出了关于拟合策略和时空变异函数替代模型的提示。

利用这个拟合模型和给定观测，我们可以在任意空间和时间点进行克里金或模拟。例如，我们可以估计（或模拟）时间序列中现在缺失的值：这种情况经常发生，而在第 12.4 节中，我们使用的基于时间序列的均值简单地忽略了多达 25% 的观测；在计算年均值之前，根据（空间和时间上）相邻的观测用估计或模拟值替换这些缺失值，似乎是更合理的方法。

更一般地，我们可以在任意位置和时间点估计，并将通过预测特定位置的时间序列以及预测空间切片来说明这一点（Gräler, Pebesma, and Heuvelink 2016）。我们可以通过以下方式为两个随机选择的空间点和所有时间瞬间创建一个 `stars` 对象：

#codeblock("set.seed(1331)\npt <- st_sample(de, 2)\nt <- st_get_dimension_values(no2.st, 1)\nst_as_stars(list(pts = matrix(1, length(t), length(pt)))) |>\n    st_set_dimensions(names = c(\"time\", \"station\")) |>\n    st_set_dimensions(\"time\", t) |>\n    st_set_dimensions(\"station\", pt) -> new_pt", size: 7.3pt)

并使用 `krigeST` 在这两个点获得时空预测：

#codeblock("no2.st <- st_transform(no2.st, crs)\nnew_ts <- krigeST(NO2~1, data = no2.st[\"NO2\"], newdata = new_pt,\n         nmax = 50, stAni = StAni, modelList = fitProdSumModel,\n         progress = FALSE)", size: 7.3pt)

结果如图 13.4 所示。

#codeblock("plot(as.xts(new_ts[2]))", size: 7.3pt)

#figr("13.4", [两个点的时空预测时间序列图], "figures/fig_13_4.png", width: 83%)

或者，我们可以为一组在 2017 年均匀分布的时间戳栅格地图创建时空预测，通过以下方式创建：

#codeblock("st_bbox(de) |>\n  st_as_stars(dx = 10000) |>\n  st_crop(de) -> grd\nd <- dim(grd)\nt4 <- t[(1:4 - 0.5) * (3*24*30)]\nst_as_stars(pts = array(1, c(d[1], d[2], time = length(t4)))) |>\n    st_set_dimensions(\"time\", t4) |>\n    st_set_dimensions(\"x\", st_get_dimension_values(grd, \"x\")) |>\n    st_set_dimensions(\"y\", st_get_dimension_values(grd, \"y\")) |>\n    st_set_crs(crs) -> grd.st", size: 7.3pt)

随后的预测通过以下方式获得：

#codeblock("new_int <- krigeST(NO2~1, data = no2.st[\"NO2\"], newdata = grd.st,\n         nmax = 200, stAni = StAni, modelList = fitProdSumModel,\n         progress = FALSE)\nnames(new_int)[2] = \"NO2\"", size: 7.3pt)

如图 13.5 所示。

#codeblock("library(viridis)\nlibrary(viridisLite)\nlibrary(ggplot2)\ng <- ggplot() + coord_equal() +\n    scale_fill_viridis() +\n    theme_void() +\n    scale_x_discrete(expand=c(0,0)) +\n    scale_y_discrete(expand=c(0,0))\ng + geom_stars(data = new_int, aes(fill = NO2, x = x, y = y)) + \n    facet_wrap(~as.Date(time)) +\n    geom_sf(data = st_cast(de, \"MULTILINESTRING\")) + \n    geom_sf(data = no2.sf, col = 'grey', cex = .5) + \n    coord_sf(lims_method = \"geometry_bbox\")", size: 7.3pt)

#figr("13.5", [四个选定时间切片的时空预测], "figures/fig_13_5.png", width: 56%)

这里需要更大的 `nmax` 值，以减小由离散邻域选择造成的可见扰动（尖锐边缘），这些选择现在同时在空间#emph[和]时间中进行。

=== 13.3.2　不规则时空数据

对于观测在经常变化的位置采集，或在固定位置但没有共同时间基准的情况下采集的情形，`stars` 对象（矢量数据立方体）不能很好地表示它们。这种不规则的时空观测可以用包 #strong[sftime]（Teickner, Pebesma, and Graeler 2022）提供的 `sftime` 对象表示，它们本质上是带有指定时间列的 `sf` 对象。其用法示例见包 #strong[gstat] 提供的 `demo(sftime)`。

== 13.4　练习

#glist([在第 13.1 节中，当应用站点必须 75% 完整这一标准时，移除了多少比例的站点？], [由 `no2.st` 中的逐小时时间序列，使用 `aggregate` 计算日均浓度，并计算其时空变异函数。它与逐小时值的变异函数相比如何？], [对图 13.5 所示日期对应的日平均值进行时空插值，并比较结果。], [按照第 13.2 节所指演示脚本中的示例，对图 13.5 所示四天的日均站点数据进行协同克里金。], [后一种方法与时空克里金有何不同？])
