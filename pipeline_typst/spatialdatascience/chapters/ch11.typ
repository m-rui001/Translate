// 11-PointPattern（自动装配；译文源：work/typst/spatialdatascience/translated/11-PointPattern.md）
#import "../template.typ": *

= 第 11 章　点模式分析

点模式分析关注描述空间中点的模式，并对可能生成观测模式的点过程作出推断。这里的主要焦点在于点位置所携带的信息；通常这些位置不是由抽样控制的，而是我们所关心的过程（如动物目击、事故、疾病病例或树木位置）的结果。这与地统计过程（第 12 章）相反，在地统计中我们在处处都有某种现象的值，但观测局限于一组#emph[我们可以控制]的位置（至少在原则上）。因此，地统计问题的主要兴趣不在于观测位置，而在于估计未观测位置处所观测现象的值。点模式分析通常假定对于一个观测区域，所有点都是可用的，意味着没有点的位置不像地统计过程那样是未观测的，而是已观测且不含点。就随机过程而言，在点过程中位置是随机变量，而在地统计过程中，测量变量是位置固定的随机场。

本章仅限于描述点模式分析的最基本内容，使用包 #strong[spatstat]（Baddeley, Turner, and Rubak 2022）及同一作者的相关包。Baddeley, Rubak, and Turner（2015）的 #strong[spatstat] 书对点模式理论以及 #strong[spatstat] 包家族的使用作了全面介绍，我们不会试图复制它。本章包含特定主题不应被视为表达这些主题比其他主题更相关。特别是，本章试图说明 #strong[spatstat] 与更面向空间数据科学的包 #strong[sf] 和 #strong[stars] 之间存在的接口。另一本介绍点模式分析的书是 Stoyan et al.（2017）。用于分析时空点过程的 R 包 #strong[stpp]（Gabriel et al. 2022）在 Gabriel, Rowlingson, and Diggle（2013）中讨论。

点模式分析的重要概念是点#emph[模式]与点#emph[过程]之间的区别：后者是随机过程，在被抽样时生成点模式。数据集总是点模式，而推断涉及弄清可能生成像我们观测到的模式那样的过程的性质。空间点过程的性质包括：

#glist([一阶性质：强度函数度量单位面积上的点数；对于#emph[非齐次]点过程，该函数在空间上变化], [二阶性质：给定常数或变化的强度函数，描述点是#emph[相互独立]分布、倾向于相互吸引（聚集），还是相互排斥（比完全空间随机更规则地分布）])

== 11.1　观测窗口

点模式有一个观测窗口。考虑由以下方式随机生成的点：

#codeblock("library(sf)\n# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE\nn <- 30\nset.seed(13531) # remove this to create another random sequence\nxy <- data.frame(x = runif(n), y = runif(n)) |> \n    st_as_sf(coords = c(\"x\", \"y\"))", size: 7.3pt)

那么这些点（按构造）在定义域 $[0,1] times [0,1]$ 上均匀分布，或完全空间随机。对于更大的定义域，它们不再均匀；对于由以下方式创建的两个方形窗口 `w1` 和 `w2`：

#codeblock("w1 <- st_bbox(c(xmin = 0, ymin = 0, xmax = 1, ymax = 1)) |> \n        st_as_sfc() \nw2 <- st_sfc(st_point(c(1, 0.5))) |> st_buffer(1.2)", size: 7.3pt)

如图 11.1 所示。

#codeblock("par(mfrow = c(1, 2), mar = c(2.1, 2.1, 0.1, 0.5), xaxs = \"i\", yaxs = \"i\")\nplot(w1, axes = TRUE, col = 'grey')\nplot(xy, add = TRUE)\nplot(w2, axes = TRUE, col = 'grey')\nplot(xy, add = TRUE, cex = .5)", size: 7.3pt)

#figr("11.1", [取决于观测窗口（灰色），同一点模式可以表现为完全空间随机（左）或聚集（右）], "figures/fig_11_1.png", width: 96%)

#strong[spatstat] 中的点模式是类别为 `ppp` 的对象，包含点和观测窗口（类别为 `owin` 的对象）。我们可以由点创建 `ppp`：

#codeblock("library(spatstat) |> suppressPackageStartupMessages()\nas.ppp(xy)\n# Planar point pattern: 30 points\n# window: rectangle = [0.009, 0.999] x [0.103, 0.996] units", size: 7.3pt)

其中我们看到，当没有指定窗口时，点的包围盒被用作观测窗口。如果添加一个多边形几何作为数据集的第一个要素，则它被用作观测窗口：

#codeblock("(pp1 <- c(w1, st_geometry(xy)) |> as.ppp())\n# Planar point pattern: 30 points\n# window: polygonal boundary\n# enclosing rectangle: [0, 1] x [0, 1] units\nc1 <- st_buffer(st_centroid(w2), 1.2)\n(pp2 <- c(c1, st_geometry(xy)) |> as.ppp())\n# Planar point pattern: 30 points\n# window: polygonal boundary\n# enclosing rectangle: [-0.2, 2.2] x [-0.7, 1.7] units", size: 7.3pt)

为了检验齐性，可以使用适当的样方布局进行样方计数（图 11.2 展示了 3 × 3 布局）：

#codeblock("par(mfrow = c(1, 2), mar = rep(0, 4))\nq1 <- quadratcount(pp1, nx=3, ny=3)\nq2 <- quadratcount(pp2, nx=3, ny=3)\nplot(q1, main = \"\")\nplot(xy, add = TRUE)\nplot(q2, main = \"\")\nplot(xy, add = TRUE)", size: 7.3pt)

#figr("11.2", [两个点模式的 3 × 3 样方计数], "figures/fig_11_2.png", width: 90%)

并对这些计数进行 $chi^2$ 检验：

#codeblock("quadrat.test(pp1, nx=3, ny=3)\n# Warning: Some expected counts are small; chi^2 approximation may be\n# inaccurate\n# \n#   Chi-squared test of CSR using quadrat counts\n# \n# data:  pp1\n# X2 = 8, df = 8, p-value = 0.9\n# alternative hypothesis: two.sided\n# \n# Quadrats: 9 tiles (irregular windows)\nquadrat.test(pp2, nx=3, ny=3)\n# Warning: Some expected counts are small; chi^2 approximation may be\n# inaccurate\n# \n#   Chi-squared test of CSR using quadrat counts\n# \n# data:  pp2\n# X2 = 43, df = 8, p-value = 2e-06\n# alternative hypothesis: two.sided\n# \n# Quadrats: 9 tiles (irregular windows)", size: 7.3pt)

这表明在第二种情况下，有迹象表明这不是一个 CSR（完全空间随机）模式。如警告所示，我们应当对 p 值持保留态度，因为预期计数太小。

核密度可以使用 `density` 计算，其中核形状和带宽可以控制。这里，函数 `bw.diggle` 使用交叉验证指定带宽参数 `sigma`；图如图 11.3 所示。

#codeblock("den1 <- density(pp1, sigma = bw.diggle)\nden2 <- density(pp2, sigma = bw.diggle)", size: 7.3pt)

#codeblock("par(mfrow = c(1, 2), mar = c(0,0,1.1,2))\nplot(den1)\nplot(pp1, add=TRUE)\nplot(den2)\nplot(pp1, add=TRUE)", size: 7.3pt)

#figr("11.3", [两个点模式的核密度], "figures/fig_11_3.png", width: 96%)

以这种方式创建的密度图显然是栅格图像，我们可以通过以下方式把它们转换为 stars 对象：

#codeblock("library(stars)\n# Loading required package: abind\ns1 <- st_as_stars(den1)\n(s2 <- st_as_stars(den2))\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#        Min.  1st Qu. Median Mean 3rd Qu. Max. NA's\n# v  6.28e-15 0.000153  0.304 6.77    13.1 42.7 3492\n# dimension(s):\n#   from  to offset  delta x/y\n# x    1 128   -0.2 0.0187 [x]\n# y    1 128   -0.7 0.0188 [y]", size: 7.3pt)

并且可以通过以下方式验证密度曲面下的面积与样本量（30）相近：

#codeblock("s1$a <- st_area(s1) |> suppressMessages()\ns2$a <- st_area(s2) |> suppressMessages()\nwith(s1, sum(v * a, na.rm = TRUE))\n# [1] 29\nwith(s2, sum(v * a, na.rm = TRUE))\n# [1] 30.7", size: 7.3pt)

更有趣的应用涉及把密度曲面建模为外部变量的函数。假设我们想用泊松点过程（意味着点之间不相互作用）对 `pp2` 的密度建模，其中强度是到“簇”中心距离的函数，而这些距离可在一个 `stars` 对象中获得：

#codeblock("pt <- st_sfc(st_point(c(0.5, 0.5)))\nst_as_sf(s2, as_points = TRUE, na.rm = FALSE) |>\n  st_distance(pt) -> s2$dist", size: 7.3pt)

然后我们可以使用 `ppm` 对密度建模，其中点模式对象的#emph[名称]在 `formula` 的左侧使用：

#codeblock("(m <- ppm(pp2 ~ dist, data = list(dist = as.im(s2[\"dist\"]))))\n# Nonstationary Poisson process\n# Fitted to point pattern dataset 'pp2'\n# \n# Log intensity:  ~dist\n# \n# Fitted trend coefficients:\n# (Intercept)        dist \n#        4.54       -4.25 \n# \n#             Estimate  S.E. CI95.lo CI95.hi Ztest  Zval\n# (Intercept)     4.54 0.341    3.87    5.21   *** 13.32\n# dist           -4.25 0.701   -5.62   -2.88   *** -6.06", size: 7.3pt)

返回的对象类别为 `ppm`，可以绘制：图 11.4 展示了预测曲面。预测标准误也可以绘制。

#codeblock("plot(m, se = FALSE)", size: 7.3pt)

#figr("11.4", [ppm 模型的预测密度], "figures/fig_11_4.png", width: 74%)

该模型还具有 `predict` 方法，返回一个 `im` 对象，可以通过以下方式转换为 `stars` 对象：

#codeblock("predict(m, covariates = list(dist = as.im(s2[\"dist\"]))) |>\n    st_as_stars()\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#      Min. 1st Qu. Median Mean 3rd Qu. Max. NA's\n# v  0.0694   0.527   2.12 6.62     7.3 89.9 3492\n# dimension(s):\n#   from  to offset  delta x/y\n# x    1 128   -0.2 0.0187 [x]\n# y    1 128   -0.7 0.0187 [y]", size: 7.3pt)

== 11.2　坐标参考系统

#strong[spatstat] 中的所有例程都是为具有笛卡尔坐标的二维数据设计的。如果我们试图转换具有大地坐标的对象，会得到错误：

#codeblock("system.file(\"gpkg/nc.gpkg\", package = \"sf\") |> \n    read_sf() |>\n    st_geometry() |>\n    st_centroid() |>\n    as.ppp()\n# Error: Only projected coordinates may be converted to spatstat\n# class objects", size: 7.3pt)

转换为 #strong[spatstat] 数据结构时，我们会丢失开始时使用的坐标参考系统。可以通过 `st_set_crs` 把它重新设置到 `sf` 或 `stars` 对象上。

== 11.3　带标记的点模式、线性网络上的点

还有几种数据类型可以在 #strong[spatstat] 之间来回转换。带标记的点模式是具有“标记”的点模式，标记是每个点的分类标签或数值标签。#strong[spatstat] 中一个带标记的可用数据集是 `longleaf` 松树数据集，包含胸径作为数值标记：

#codeblock("longleaf\n# Marked planar point pattern: 584 points\n# marks are numeric, of storage type  'double'\n# window: rectangle = [0, 200] x [0, 200] metres\nll <- st_as_sf(longleaf)\nprint(ll, n = 3)\n# Simple feature collection with 585 features and 2 fields\n# Geometry type: GEOMETRY\n# Dimension:     XY\n# Bounding box:  xmin: 0 ymin: 0 xmax: 200 ymax: 200\n# CRS:           NA\n# First 3 features:\n#    spatstat.geom..marks.x.  label                           geom\n# NA                      NA window POLYGON ((0 0, 200 0, 200 2...\n# 1                     32.9  point                POINT (200 8.8)\n# 2                     53.5  point                 POINT (199 10)", size: 7.3pt)

值可以用以下方式转换回 `ppp`：

#codeblock("as.ppp(ll)\n# Marked planar point pattern: 584 points\n# Mark variables: spatstat.geom..marks.x., label \n# window: polygonal boundary\n# enclosing rectangle: [0, 200] x [0, 200] units", size: 7.3pt)

#strong[spatstat] 中线段的类别 `psp` 可以转换为具有 `LINESTRING` 几何的简单要素，并带有一个作为观测窗口的 `POLYGON` 要素，反之亦然，如：

#codeblock("print(st_as_sf(copper$SouthLines), n = 5)\n# Simple feature collection with 91 features and 1 field\n# Geometry type: GEOMETRY\n# Dimension:     XY\n# Bounding box:  xmin: -0.335 ymin: 0.19 xmax: 35 ymax: 158\n# CRS:           NA\n# First 5 features:\n#     label                           geom\n# 1  window POLYGON ((-0.335 0.19, 35 0...\n# 2 segment LINESTRING (3.36 0.19, 10.4...\n# 3 segment LINESTRING (12.5 0.263, 11....\n# 4 segment LINESTRING (11.2 0.197, -0....\n# 5 segment LINESTRING (6.35 12.8, 16.5...", size: 7.3pt)

最后，#strong[spatstat] 中用 `lpp` 对象表示的线性网络上的点模式，可以通过以下方式转换为 `sf`：

#codeblock("print(st_as_sf(chicago), n = 5)\n# Simple feature collection with 620 features and 4 fields\n# Geometry type: GEOMETRY\n# Dimension:     XY\n# Bounding box:  xmin: 0.389 ymin: 153 xmax: 1280 ymax: 1280\n# CRS:           NA\n# First 5 features:\n#     label seg tp marks                           geom\n# 1  window  NA NA  <NA> POLYGON ((0.389 153, 1282 1...\n# 2 segment  NA NA  <NA> LINESTRING (0.389 1254, 110...\n# 3 segment  NA NA  <NA> LINESTRING (110 1252, 111 1...\n# 4 segment  NA NA  <NA> LINESTRING (110 1252, 198 1...\n# 5 segment  NA NA  <NA> LINESTRING (198 1277, 198 1...", size: 7.3pt)

其中我们只看到前五个要素；点也存在于该对象中，变量 `label` 表明了这一点：

#codeblock("table(st_as_sf(chicago)$label)\n# \n#   point segment  window \n#     116     503       1", size: 7.3pt)

关于网络#emph[结构]（`LINESTRING` 几何如何连接）的潜在信息在 `sf` 对象中不存在。包 #strong[sfnetworks]（van der Meer et al. 2022）是在 R 中保存此类信息，或把从 OpenStreetMap 导入的网络数据传递给 #strong[spatstat] 的候选包。

== 11.4　空间抽样与模拟点过程

包 #strong[sf] 包含一个 `st_sample` 方法，它使用不同的空间抽样策略从 `MULTIPOINT`、线或多边形几何中采样点。它原生支持“random”、“hexagonal”、“Fibonacci”（第 11.5 节）和“regular”策略，其中“regular”指在正方形规则格网上采样，而“hexagonal”基本上给出三角格网。对于“random”类型，它可以返回恰好请求数量的点；对于其他类型，这是近似的。

当选择其他采样类型值时，`st_sample` 也接口调用 #strong[spatstat] 的点过程模拟函数。例如，设置 `type = Thomas` 时会调用 #strong[spatstat] 函数 `rThomas`（图 11.5）：

#codeblock("kappa <- 30 / st_area(w2) # intensity\nth <- st_sample(w2, kappa = kappa, mu = 3, scale = 0.05, \n    type = \"Thomas\")\nnrow(th)\n# [1] 90", size: 7.3pt)

#codeblock("par(mar = rep(0, 4))\nplot(w2)\nplot(th, add = TRUE)", size: 7.3pt)

#figr("11.5", [参数 mu = 3、scale = 0.05 的 Thomas 过程], "figures/fig_11_5.png", width: 66%)

通过 `?rThomas` 获得的帮助函数详细说明了参数 `kappa`、`mu` 和 `scale` 的含义。模拟点过程意味着给定强度，而不是样本量。以这种方式在观测窗口内得到的样本量是一个随机变量。

== 11.5　在球面上模拟点

#strong[sf] 原生支持的另一种空间随机抽样类型（在 `st_sample` 中）是在球面上模拟随机点。图 11.6 给出了一个例子，其中点被限制在海洋中。通过设置 `type = "Fibonacci"` 的 `st_sample` 可以获得在球面上近似规则分布的点（González 2010）。

#codeblock("par(mar = rep(0, 4), mfrow = c(1, 2))\nlibrary(s2)\ng <- as_s2_geography(TRUE) # Earth\nco <- s2_data_countries()\noc <- s2_difference(g, s2_union_agg(co)) # oceans\nb <- s2_buffer_cells(as_s2_geography(\"POINT(-30 -10)\"), 9800000) # visible half\ni <- s2_intersection(b, oc) # visible ocean\nco <- s2_intersection(b, co)\northo = st_crs(\"+proj=ortho +lat_0=-10 +lon_0=-30\")\n# background:\nst_transform(st_as_sfc(i), ortho) |> plot(col = 'lightblue')\nst_transform(st_as_sfc(co), ortho) |> plot(col = NA, add = TRUE, border = 'grey')\n# sampling randomly from globe:\nsf_use_s2(FALSE) |> suppressMessages()\nif (packageVersion(\"sf\") >= \"1.0.16\") {\n  globe = st_as_stars() |> st_bbox() # st_sample only needs bbox\n} else {\n  globe = st_as_stars() |> st_bbox() |> st_as_sfc()\n}\npts <- st_sample(globe, 1000, exact = FALSE) |> suppressMessages()\nsf_use_s2(TRUE) |> suppressMessages()\ns2_intersection(pts, i) |> st_as_sfc() -> pts\n# add:\nst_transform(pts, ortho) |> plot(add = TRUE, pch = 3, cex = .5)\n# right: background:\nst_transform(st_as_sfc(i), ortho) |> plot(col = 'lightblue')\nst_transform(st_as_sfc(co), ortho) |> plot(col = NA, add = TRUE, border = 'grey')\n# Fibonacci:\nsf_use_s2(FALSE) |> suppressMessages()\nst_sample(globe, 1000, type = \"Fibonacci\", exact = FALSE) |> suppressMessages() -> pts\nsf_use_s2(TRUE) |> suppressMessages()\npts |> s2_intersection(i) |> st_as_sfc() -> pts\nst_transform(pts, ortho) |> plot(add = TRUE, pch = 3, cex = .5)", size: 7.3pt)

#figr("11.6", [在球面上海洋区域采样的点：随机（左）和近似规则（Fibonacci；右），以正射投影显示], "figures/fig_11_6.png", width: 90%)

== 11.6　练习

#glist([加载 #strong[spatstat] 后，使用 #strong[ggplot2] 和 `geom_sf()` 以及 `sf::plot()` 重绘由 `plot(longleaf)` 得到的图。], [把第 12 章使用的 $"NO"_2$ 数据的采样位置转换为具有适当窗口的 `ppp` 对象。], [计算并绘制 $"NO"_2$ 数据集的密度，把密度导入为 `stars` 对象，并计算曲面下的体积。])
