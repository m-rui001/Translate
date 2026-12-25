// 14-Areal（自动装配；译文源：work/typst/spatialdatascience/translated/14-Areal.md）
#import "../template.typ": *

= 第 14 章　邻近性与区域数据

当同时取得的观测被聚合到互不重叠的边界内时，区域观测单元就经常被使用。这些边界可能是行政实体的边界，也可能与潜在空间过程（如通勤流）相关，但通常是任意的。如果它们与一个或多个关注变量背后的、未被观测的空间过程不匹配，邻近的区域单元将包含潜在过程的部分，从而产生空间自相关。所谓邻近，我们指对所认为涉及的数据生成过程而言有意义的#emph[接近]方式。在具有点支撑的横截面地统计分析中，对于典型的数据生成过程，测量的距离是有意义的。在对区域数据的类似分析中，共享边界可能更有意义，因为那是我们确实知道的，但我们无法以同样充分的方式度量区域之间的距离。

数据的支撑指与单个观测单元（测量；见第 5 章）相关联的物理大小（长度、面积、体积）。尽管区域数据具有多边形支撑，但可以用点来表示其支撑。多边形的质心可以作为代表点，或多边形多部件中最大多边形的质心。当把具有内在点支撑的数据当作区域数据处理时，支撑变化方向相反，从已知点变为互不重叠的镶嵌（如 Voronoi 图或 Dirichlet 镶嵌或 Thiessen 多边形），通常通过使用投影坐标进行 Delaunay 三角剖分来实现。这里也可以选择不同的度量，或在网络上而不是平面上度量距离。还有文献在局部分析中使用加权 Voronoi 图（例如 Boots and Okabe 2007; Okabe et al. 2008; She et al. 2015）。

当数据的固有支撑用点表示，但潜在过程存在于邻近观测之间而不是主要由观测间距离驱动时，数据可能是聚合计数或总量（投票站、零售营业额），或表示观测的直接观测特征（投票站开放时间）。显然，在所有这些情况下，错误表示潜在空间过程足迹的风险依然存在，尤其是因为在关注区域整体镶嵌的情况下，观测被视为涵盖潜在过程的全部。这与地统计情形不同，后者观测是根据某种方案在关注区域内抽取的样本。它也部分不同于在关注区域内设置面积样地的做法（通常仅覆盖区域一小部分），后者常用于生态和环境研究。

为了在第 15—17 章探索和分析这类区域数据，需要表示观测邻近性的方法。本章考虑此类方法的一个子集，其中空间过程被看作通过邻近性起作用，而邻近性首先被理解为邻接性，即把观测作为邻居联系起来的一张图。这张图通常是无向无权的，但在某些设置中可以是有向的和/或加权的，这又带来关于对称性的进一步问题。原则上，邻近性在空间中应被预期为对称地起作用，即 $i$ 对 $j$ 的影响和 $j$ 对 $i$ 的影响根据其相对位置应等价。标准处理中不考虑边缘效应。

== 14.1　在 `spdep` 中表示邻近性

使用图上邻居关系处理空间自相关时，图由分析者选择并视为给定。这不同于地统计方法：后者由分析者选择经验变异函数的分箱和所用函数，然后选择变异函数的拟合方式。两者都涉及先验选择，但以不同方式表示潜在相关性（Wall 2004）。Bavaud（1998）及引用其贡献的工作试图把基于图的邻居置于更广泛的背景中。

创建表示邻域关系的对象时出现的一个问题是没有邻居的区域单元（Bivand and Portnov 2004）。岛屿或被河流分隔的单元，在单元具有面积支撑并使用共享边界等拓扑关系时，可能不被识别为邻居。在某些设置中，例如 `mgcv::gam` 中的 `mrf`（马尔可夫随机场）项和类似模型拟合函数，需要无向连通图；当存在不连通子图时这会被违反。

当点之间使用距离阈值，且阈值小于最大最近邻距离时，也可能出现无邻居观测。共享边界邻接性不受使用地理、未投影坐标的影响，但所有基于点的方法都以某种方式使用距离，需要以适当方式计算距离。

#strong[spdep] 包为邻居提供 `nb` 类，这是一个长度等于观测数量的列表，分量为整数向量。无邻居编码为只有一个元素 `0L` 的整数向量，有邻居的观测为排序的整数向量，包含 `1L:n` 中指向相邻观测的值。这是典型的按行稀疏邻居表示。#strong[spdep] 提供许多构造 `nb` 对象的方式，其表示和构造函数被其他包广泛使用。

#strong[spdep] 在 `nb` 表示（无向或有向图）基础上构建 `listw` 对象，这是一个具有三个分量的列表：一个 `nb` 对象、一个匹配的数值权重列表，以及一个包含计算权重方式单字母名称的单元素字符向量。社会科学中最常用的方法是通过行标准化计算权重，使一个观测的所有非零权重都为其邻居集合基数的倒数（`1/card(nb)[i]`）。

本章将使用 2015 年波兰总统选举的选举数据，包含 2495 个市镇和华沙行政区（见图 14.1 中用 #strong[tmap]（第 8.5 节）绘制的市镇类型图），以及从投票站聚合到这些区域单元的完整计数数据。数据是一个 #strong[sf] `sf` 对象：

#codeblock("library(sf)\n# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE", size: 7.3pt)

#codeblock("data(pol_pres15, package = \"spDataLarge\")\npol_pres15 |>\n    subset(select = c(TERYT, name, types)) |>\n    head()\n# Simple feature collection with 6 features and 3 fields\n# Geometry type: MULTIPOLYGON\n# Dimension:     XY\n# Bounding box:  xmin: 235000 ymin: 367000 xmax: 281000 ymax: 413000\n# Projected CRS: ETRF2000-PL / CS92\n#    TERYT                name       types\n# 1 020101         BOLESŁAWIEC       Urban\n# 2 020102         BOLESŁAWIEC       Rural\n# 3 020103            GROMADKA       Rural\n# 4 020104        NOWOGRODZIEC Urban/rural\n# 5 020105          OSIECZNICA       Rural\n# 6 020106 WARTA BOLESŁAWIECKA       Rural\n#                         geometry\n# 1 MULTIPOLYGON (((261089 3855...\n# 2 MULTIPOLYGON (((254150 3837...\n# 3 MULTIPOLYGON (((275346 3846...\n# 4 MULTIPOLYGON (((251770 3770...\n# 5 MULTIPOLYGON (((263424 4060...\n# 6 MULTIPOLYGON (((267031 3870...", size: 7.3pt)

#codeblock("if (tmap4) {\n    tm_shape(pol_pres15) +\n        tm_fill(\"types\", fill.scale = tm_scale(values = \"brewer.set3\"),\n           fill.legend = tm_legend(position = tm_pos_in(\"left\", \"bottom\"),\n               frame.lwd=0, item.r = 0)\n        )\n} else {\n    tm_shape(pol_pres15) + tm_fill(\"types\")\n}", size: 7.3pt)

#figr("14.1", [2015 年波兰市镇类型], "figures/fig_14_1.png", width: 74%)

为安全起见，我们强制施加拓扑有效性：

#codeblock("if (!all(st_is_valid(pol_pres15)))\n        pol_pres15 <- st_make_valid(pol_pres15)", size: 7.3pt)

从 2002 年初到 2019 年 4 月，#strong[spdep] 包含构造和处理邻居与空间权重对象的函数、空间自相关检验以及模型拟合函数。后者已被拆分到 #strong[spatialreg]，将在后续章节讨论。#strong[spdep]（Bivand 2022）现在直接支持使用 #strong[sf] 类和 #strong[sp] 类表示的对象。

#codeblock("library(spdep) |> suppressPackageStartupMessages()", size: 7.3pt)

== 14.2　邻接邻居

#strong[spdep] 中的 `poly2nb` 函数接收构成对象中多边形边界的边界点，该对象作为 `pl` 参数传入，通常是具有 `"POLYGON"` 或 `"MULTIPOLYGON"` 几何的 `"sf"` 或 `"sfc"` 对象。对每个观测，该函数检查至少一个（`queen=TRUE`，默认）或至少两个（rook，`queen=FALSE`）点是否在彼此的 `snap` 距离单位内。距离以原始坐标单位在平面上计算，忽略地理投影。一旦找到所需数量的足够接近的点，搜索就停止。

#codeblock("args(poly2nb)", size: 7.3pt)

从 #strong[spdep] 1.1-7 起，在 `poly2nb` 中使用 #strong[sf] 包的 GEOS 接口查找候选邻居，并在内部填充 `foundInBox`。在这种情况下，通过 #strong[sf] 使用 GEOS 中的空间索引（STRtree 查询）是默认方式：

#codeblock("pol_pres15 |> poly2nb(queen = TRUE) -> nb_q", size: 7.3pt)

print 方法显示邻居对象的摘要结构：

#codeblock("nb_q\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 14242 \n# Percentage nonzero weights: 0.229 \n# Average number of links: 5.71", size: 7.3pt)

从 #strong[sf] 1.0-0 版起，默认对球面几何使用 #strong[s2] 包（Dunnington, Pebesma, and Rubak 2023），因为 `poly2nb` 中使用的 `st_intersects` 把计算传递给 `s2::s2_intersects_matrix`（见第 4 章）。从 #strong[spdep] 1.1-9 版起，如果 `sf_use_s2()` 为 `TRUE`，则使用球面相交查找候选邻居；与 GEOS 一样，底层的 `s2` 库使用快速空间索引。

#codeblock("old_use_s2 <- sf_use_s2()", size: 7.3pt)

#codeblock("sf_use_s2(TRUE)", size: 7.3pt)

#codeblock("(pol_pres15 |> st_transform(\"OGC:CRS84\") -> pol_pres15_ll) |> \n    poly2nb(queen = TRUE) -> nb_q_s2", size: 7.3pt)

在这种情况下，输入多边形的球面相交与平面相交产生相同的邻接邻居；两种情况下都希望输入几何有效：

#codeblock("all.equal(nb_q, nb_q_s2, check.attributes=FALSE)\n# [1] TRUE", size: 7.3pt)

注意 `nb` 对象同时记录对称邻居关系 `i` 到 `j` 和 `j` 到 `i`，因为这些对象也允许非对称关系，但对象构造并不需要这些重复。

大多数构造邻居对象的 #strong[spdep] 函数接收 `row.names` 参数，其值存储为 `region.id` 属性。如果未给出，则从第一个参数的 `row.names()` 取值。这些可用于检查邻居对象与数据的顺序是否相同。如果对 `nb` 对象取子集，索引会变化以继续保持在 `1:length(subsetted_nb)` 内，但 `region.id` 属性值仍指回构造它的对象。这用于第 17.4 节简要讨论的空间回归模型样本外预测。

我们还可以使用 `n.comp.nb` 函数检查这个无向图是否连通；虽然有些模型估计技术不支持不连通图，但了解可能的问题是有帮助的（Freni-Sterrantino, Ventrucci, and Rue 2018）：

#codeblock("(nb_q |> n.comp.nb())$nc\n# [1] 1", size: 7.3pt)

这种方法等价于把邻居对象视为图并在该图上进行图分析（Csardi and Nepusz 2006; Nepusz 2022），首先强制转换为二元稀疏矩阵（Bates, Maechler, and Jagan 2022）：

#codeblock("library(Matrix, warn.conflicts = FALSE)\nlibrary(spatialreg, warn.conflicts = FALSE)\nnb_q |> \n    nb2listw(style = \"B\") |> \n    as(\"CsparseMatrix\") -> smat\nlibrary(igraph, warn.conflicts = FALSE)\n(smat |> graph_from_adjacency_matrix() -> g1) |> \n    count_components()\n# [1] 1", size: 7.3pt)

邻居对象可以 GAL 格式导出和导入以与其他软件交换，使用 `write.nb.gal` 和 `read.gal`：

#codeblock("tf <- tempfile(fileext = \".gal\")\nwrite.nb.gal(nb_q, tf)", size: 7.3pt)

== 14.3　基于图的邻居

如果区域单元是适当的表示，但只观测到平面上的点，则邻接关系可以用基于图的邻居近似。在这种情况下，推算的边界对平面进行镶嵌，使得比其他观测更接近某一观测的点落在其多边形内。最简单的形式是使用三角剖分，这里使用 #strong[deldir] 包中的 `deldir` 函数。由于函数返回从 $i$ 到 $j$ 的标识符，很容易构造 `listw` 对象的长表示，如 S-Plus SpatialStats 模块和 `sn2listw` 函数内部用于构造 `nb` 对象（不规则宽表示）那样。GEOS 等替代方案往往不能返回足够的信息以识别邻居。

这些函数的输出随后使用 `graph2nb` 转换为 `nb` 表示，并可以使用 `sym` 参数强制对称。我们取每个观测最大组成多边形的质心作为点表示；如果有可用的人口加权质心，可能会是更好的选择：

#codeblock("pol_pres15 |> \n    st_geometry() |> \n    st_centroid(of_largest_polygon = TRUE) -> coords \n(coords |> tri2nb() -> nb_tri)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 14930 \n# Percentage nonzero weights: 0.24 \n# Average number of links: 5.98", size: 7.3pt)

平均邻居数量与 Queen 边界邻接情形相似，但如果使用 `nbdists()` 查看边长分布，可以看到虽然上四分位数约为 15 km，但最大值近 300 km，是沿凸包一侧大部分长度的一条边。短的最小距离也值得注意，因为许多城市市镇的质心非常接近其周围农村市镇的质心。

#codeblock("nb_tri |> \n    nbdists(coords) |> \n    unlist() |> \n    summary()\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. \n#     247    9847   12151   13485   14994  296974", size: 7.3pt)

三角剖分邻居也产生连通图：

#codeblock("(nb_tri |> n.comp.nb())$nc\n# [1] 1", size: 7.3pt)

基于图的方法包括这里讨论的 `soi.graph`、`relativeneigh` 和 `gabrielneigh`。

影响球 `soi.graph` 函数接收三角剖分邻居，并剪除由对每个点而言异常长的边表示的邻居关系，特别是在凸包周围（Avis and Horton 1985）。

#codeblock("(nb_tri |> \n        soi.graph(coords) |> \n        graph2nb() -> nb_soi)\n# Warning in graph2nb(soi.graph(nb_tri, coords)): neighbour object\n# has 16 sub-graphs\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 12792 \n# Percentage nonzero weights: 0.205 \n# Average number of links: 5.13 \n# 16 disjoint connected subgraphs", size: 7.3pt)

然而，去除三角剖分邻居确实去掉了底层图的连通特性：

#codeblock("(nb_soi |> n.comp.nb() -> n_comp)$nc\n# [1] 16", size: 7.3pt)

该算法去除了较长的边，导致城市与农村市镇对（其质心彼此非常接近，因为农村市镇完全包围城市市镇）产生 15 对与主图不连通的邻居：

#codeblock("table(n_comp$comp.id)\n# \n#    1    2    3    4    5    6    7    8    9   10   11   12   13 \n# 2465    2    2    2    2    2    2    2    2    2    2    2    2 \n#   14   15   16 \n#    2    2    2", size: 7.3pt)

沿凸包的最长边已被去除，但在出现不连通邻居对的地方出现了“空洞”。`nb_tri` 与 `nb_soi` 之间的差异在图 14.2 中以橙色显示。

#codeblock("opar <- par(mar = c(0,0,0,0)+0.5)\npol_pres15 |> \n    st_geometry() |> \n    plot(border = \"grey\", lwd = 0.5)\nnb_soi |> plot(coords = coords, add = TRUE, \n               points = FALSE, lwd = 0.5)\nnb_tri |> \n    diffnb(nb_soi) |> \n    plot(coords = coords, col = \"orange\", add = TRUE,\n         points = FALSE, lwd = 0.5)\n# Warning in diffnb(nb_tri, nb_soi): neighbour object has 1567\n# sub-graphs\npar(opar)", size: 7.3pt)

#figr("14.2", [三角剖分邻居（橙色 + 黑色）和影响球邻居（黑色）；影响球邻居中，当城市市镇被占主导的农村市镇包围时出现明显空洞（见图 14.1）], "figures/fig_14_2.svg", width: 74%)

== 14.4　基于距离的邻居

基于距离的邻居可以用 `dnearneigh` 构造，其距离带由 `bounds` 参数控制下界 `d1` 和上界 `d2`。如果使用球面坐标且在坐标对象 `x` 中指定，或者 `x` 是两列矩阵且 `longlat=TRUE`，则将假定 WGS84 参考椭球计算以千米为单位的大圆距离，或者如果 `use_s2=TRUE`（默认值）则使用椭球体（见第 4 章）。如果 `dwithin` 为 `FALSE` 且 #strong[s2] 版本高于 `1.0.7`，可使用 `s2_closest_edges`；如果为 `TRUE` 且 `use_s2=TRUE`，使用 `s2_dwithin_matrix`；这两种方法都使用快速球面空间索引，但由于 `s2_closest_edges` 接受最小和最大边界，它在 `dnearneigh` 的 R 代码中只需要一遍。

已添加参数以使用 #strong[dbscan] 包（Hahsler and Piekenbrock 2022）中的功能，默认在二维或三维中使用平面空间索引查找邻居，并且不检验输出邻居对象的对称性。此外，还有三个参数涉及球面几何距离测量的使用。

用于 $k$ 最近邻的 `knearneigh` 函数返回 `knn` 对象，使用 `knn2nb` 转换为 `nb` 对象。它也可以使用大圆距离，尤其是因为当未投影坐标被当作平面时最近邻可能不同。`k` 应取一个小数。对于投影坐标，使用 #strong[dbscan] 包更高效地计算最近邻。注意以这种方式构造的 `nb` 对象很可能是非对称的，因此 `knn2nb` 有一个 `sym` 参数允许强制对称，这意味着所有单元至少有 `k` 个邻居，而不是所有单元恰好有 `k` 个邻居。当 `sf_use_s2()` 为 `TRUE` 时，如果输入对象类别为 `"sf"` 或 `"sfc"`，`knearneigh` 将使用快速球面空间索引。

`nbdists` 函数返回邻居关系边的长度，如果坐标是投影坐标则使用坐标单位，否则以千米为单位。为了设置距离带的上限，可以先用 `unlist` 去除返回对象的列表结构，找出最大第一最近邻距离。当 `sf_use_s2()` 为 `TRUE` 时，如果输入对象类别为 `"sf"` 或 `"sfc"`，`nbdists` 将使用快速球面距离计算。

#codeblock("coords |> \n    knearneigh(k = 1) |> \n    knn2nb() |> \n    nbdists(coords) |> \n    unlist() |> \n    summary()\n# Warning in knn2nb(knearneigh(coords, k = 1)): neighbour object has\n# 695 sub-graphs\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. \n#     247    6663    8538    8275   10124   17979", size: 7.3pt)

这里最大的第一最近邻距离略低于 18 km，因此把它用作上限阈值可以确保所有单元至少有一个邻居：

#codeblock("coords |> dnearneigh(0, 18000) -> nb_d18\n# Warning in dnearneigh(coords, 0, 18000): neighbour object has 2\n# sub-graphs", size: 7.3pt)

对于这个中等数量的观测，使用空间索引在运行时间上没有优势：

#codeblock("coords |> dnearneigh(0, 18000, use_kd_tree = FALSE) -> nb_d18a\n# Warning in dnearneigh(coords, 0, 18000, use_kd_tree = FALSE):\n# neighbour object has 2 sub-graphs", size: 7.3pt)

且输出对象相同：

#codeblock("all.equal(nb_d18, nb_d18a, check.attributes = FALSE)\n# [1] TRUE", size: 7.3pt)

#codeblock("nb_d18\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 20358 \n# Percentage nonzero weights: 0.327 \n# Average number of links: 8.16 \n# 2 disjoint connected subgraphs", size: 7.3pt)

然而，尽管没有无邻居观测（print 方法会报告其存在），图并不连通，因为有一对观测互为唯一的邻居。

#codeblock("(nb_d18 |> n.comp.nb() -> n_comp)$nc\n# [1] 2", size: 7.3pt)

#codeblock("table(n_comp$comp.id)\n# \n#    1    2 \n# 2493    2", size: 7.3pt)

把阈值增加 300 m 就得到一个没有无邻居单元的邻居对象，且所有单元都可以在图上从其他单元到达。

#codeblock("(coords |> dnearneigh(0, 18300) -> nb_d183)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 21086 \n# Percentage nonzero weights: 0.339 \n# Average number of links: 8.45", size: 7.3pt)

#codeblock("(nb_d183 |> n.comp.nb())$nc\n# [1] 1", size: 7.3pt)

基于距离的邻居的一个特征是，人口更稠密的区域（面积上更小的单元）具有更高的邻居数（华沙行政区平均小得多，但按此距离标准有近 30 个邻居）。拥有许多邻居会在更多邻居间平滑邻居关系。

为了后续使用，我们还使用 16 km 阈值构造一个有邻居缺失单元的邻居对象：

#codeblock("(coords |> dnearneigh(0, 16000) -> nb_d16)\n# Warning in dnearneigh(coords, 0, 16000): neighbour object has 17\n# sub-graphs\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 15850 \n# Percentage nonzero weights: 0.255 \n# Average number of links: 6.35 \n# 7 regions with no links:\n# 569, 1371, 1522, 2374, 2385, 2473, 2474\n# 17 disjoint connected subgraphs", size: 7.3pt)

可以使用 $k$ 最近邻直接控制邻居数量，既可以接受非对称邻居：

#codeblock("((coords |> knearneigh(k = 6) -> knn_k6) |> knn2nb() -> nb_k6)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 14970 \n# Percentage nonzero weights: 0.24 \n# Average number of links: 6 \n# Non-symmetric neighbours list", size: 7.3pt)

也可以强制对称：

#codeblock("(knn_k6 |> knn2nb(sym = TRUE) -> nb_k6s)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 16810 \n# Percentage nonzero weights: 0.27 \n# Average number of links: 6.74", size: 7.3pt)

这里 `k` 的大小足以确保连通性，尽管图不是平面的，因为边在节点以外的位置交叉，而邻接或基于图的邻居不是这样。

#codeblock("(nb_k6s |> n.comp.nb())$nc\n# [1] 1", size: 7.3pt)

对于球面上的点（见第 4 章），`st_centroid` 的输出会不同，因此我们不是对点进行反投影，而是从反投影的多边形几何中以地理坐标提取点：

#codeblock("old_use_s2 <- sf_use_s2()", size: 7.3pt)

#codeblock("sf_use_s2(TRUE)", size: 7.3pt)

#codeblock("pol_pres15_ll |> \n    st_geometry() |> \n    st_centroid(of_largest_polygon = TRUE) -> coords_ll", size: 7.3pt)

对于球面坐标，距离边界以千米为单位：

#codeblock("(coords_ll |> dnearneigh(0, 18.3, use_s2 = TRUE, \n                         dwithin = TRUE) -> nb_d183_ll)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 21140 \n# Percentage nonzero weights: 0.34 \n# Average number of links: 8.47", size: 7.3pt)

这些邻居与球面 18.3 km 邻居不同，这在意料之中：

#codeblock("isTRUE(all.equal(nb_d183, nb_d183_ll, check.attributes = FALSE))\n# [1] FALSE", size: 7.3pt)

如果可用提供更快距离邻居索引的 #strong[s2]，默认对地理坐标使用 `s2_closest_edges`：

#codeblock("(coords_ll |> dnearneigh(0, 18.3) -> nb_d183_llce)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 21140 \n# Percentage nonzero weights: 0.34 \n# Average number of links: 8.47", size: 7.3pt)

其中两个基于 #strong[s2] 的邻居对象相同：

#codeblock("isTRUE(all.equal(nb_d183_llce, nb_d183_ll,\n                 check.attributes = FALSE))\n# [1] TRUE", size: 7.3pt)

#strong[s2] 中的快速球面空间索引用于查找 $k$ 最近邻：

#codeblock("(coords_ll |> knearneigh(k = 6) |> knn2nb() -> nb_k6_ll)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 14970 \n# Percentage nonzero weights: 0.24 \n# Average number of links: 6 \n# Non-symmetric neighbours list", size: 7.3pt)

这些邻居与平面 `k=6` 最近邻不同（这在意料之中），但也与遗留的暴力椭球距离略有不同：

#codeblock("isTRUE(all.equal(nb_k6, nb_k6_ll, check.attributes = FALSE))\n# [1] FALSE", size: 7.3pt)

当 `"sf"` 或 `"sfc"` 输入对象为地理坐标时，`nbdists` 函数也使用 #strong[s2] 查找球面上的距离（返回的距离以千米为单位）：

#codeblock("nb_q |> nbdists(coords_ll) |> unlist() |> summary()\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. \n#     0.2     9.8    12.2    12.6    15.1    33.0", size: 7.3pt)

对于使用平面坐标时相同的权重对象，这些距离略有不同（平面几何以点的度量单位返回距离，椭球和球面几何以千米返回）：

#codeblock("nb_q |> nbdists(coords) |> unlist() |> summary()\n#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. \n#     247    9822   12173   12651   15117   33102", size: 7.3pt)

#codeblock("sf_use_s2(old_use_s2)", size: 7.3pt)

== 14.5　权重设定

一旦有了邻居对象，在设定权重对象时还需要作出进一步选择。`nb2listw` 函数用于创建 `listw` 权重对象，带有 `nb` 对象、匹配的权重向量列表以及风格设定。由于现在处理无邻居观测开始变得重要，引入了 `zero.policy` 参数。默认情况下它为 `FALSE`，表示无邻居观测将导致错误，因为没有邻居的观测其空间滞后值不可用。按约定，零被代入滞后值，作为零值权重向量与数据向量的叉积，因此称为 `zero.policy`。

#codeblock("args(nb2listw)", size: 7.3pt)

下面我们将使用辅助函数 `spweights.constants` 来展示不同风格选择的一些后果。它返回 `listw` 对象的常数，$n$ 是观测数量，`n1` 到 `n3` 是 $n-1, ...$，`nn` 是 $n^2$，$S_0$、$S_1$ 和 $S_2$ 是常数，$S_0$ 是权重之和。Bivand and Wong（2018）对这些常数有完整讨论。

#codeblock("args(spweights.constants)", size: 7.3pt)

`"B"` 二元风格给每个邻居关系权重 1，通常会给研究区域边缘没有边界的单元更高权重，因为它们有更高的邻居数。

#codeblock("(nb_q |> \n    nb2listw(style = \"B\") -> lw_q_B) |> \n    spweights.constants() |> \n    data.frame() |> \n    subset(select = c(n, S0, S1, S2))\n#      n    S0    S1     S2\n# 1 2495 14242 28484 357280", size: 7.3pt)

`"W"` 行标准化风格会提高研究区域边缘必然邻居较少的单元的权重。这种风格首先给每个邻居关系权重 1，然后把这些权重除以每个单元的权重总和。自然，在没有邻居的地方会导致除以零，得到非数结果，除非所选策略允许无邻居观测。我们可以看到 $S_0$ 现在等于 $n$。

#codeblock("(nb_q |> \n        nb2listw(style = \"W\") -> lw_q_W) |> \n    spweights.constants() |> \n    data.frame() |> \n    subset(select = c(n, S0, S1, S2))\n#      n   S0  S1    S2\n# 1 2495 2495 958 10406", size: 7.3pt)

反距离权重用于若干科学领域。有些人使用稠密反距离矩阵，但许多反距离接近零，实际贡献很小，特别是空间过程矩阵本身也是稠密的。反距离权重可以通过取边长度、转换单位以避免大多数权重过大或过小（这里从米到千米）、取倒数，并传递到 `nb2listw` 的 `glist` 参数来构造：

#codeblock("nb_d183 |> \n    nbdists(coords) |> \n    lapply(function(x) 1/(x/1000)) -> gwts\n(nb_d183 |> nb2listw(glist=gwts, style=\"B\") -> lw_d183_idw_B) |> \n    spweights.constants() |> \n    data.frame() |> \n    subset(select=c(n, S0, S1, S2))\n#      n   S0  S1   S2\n# 1 2495 1841 534 7265", size: 7.3pt)

无邻居处理默认阻止权重对象的构造，使分析者必须对如何继续表明立场。

#codeblock("try(nb_d16 |> nb2listw(style=\"B\") -> lw_d16_B)\n# Error in nb2listw(nb_d16, style = \"B\") : \n#   Empty neighbour sets found (zero.policy: FALSE)", size: 7.3pt)

可以对许多与 `nb` 和 `listw` 对象一起使用的函数使用 `zero.policy` 参数。

#codeblock("nb_d16 |> \n    nb2listw(style=\"B\", zero.policy=TRUE) |> \n    spweights.constants(zero.policy=TRUE) |> \n    data.frame() |> \n    subset(select=c(n, S0, S1, S2))\n#      n    S0    S1     S2\n# 1 2488 15850 31700 506480", size: 7.3pt)

注意默认情况下 `spweights.constants` 的 `adjust.n` 参数设为 `TRUE`，从观测数量中减去无邻居观测的数量，因此 $n$ 更小，可能对推断产生影响。可以通过修改参数获得完整计数。

== 14.6　高阶邻居

我们回顾基于 Queen 邻接的邻居对象的特征：

#codeblock("nb_q\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 14242 \n# Percentage nonzero weights: 0.229 \n# Average number of links: 5.71", size: 7.3pt)

如果我们想创建显示 $i$ 到 $k$ 邻居的对象，其中 $i$ 是 $j$ 的邻居，而 $j$ 又是 $k$ 的邻居，即在邻居图上走两步，可以使用 `nblag`，它会自动去除 $i$ 到 $i$ 的自邻居：

#codeblock("(nb_q |> nblag(2) -> nb_q2)[[2]]\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 32930 \n# Percentage nonzero weights: 0.529 \n# Average number of links: 13.2", size: 7.3pt)

`nblag_cumul` 函数对整个滞后列表累积邻居列表：

#codeblock("nblag_cumul(nb_q2)\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 47172 \n# Percentage nonzero weights: 0.758 \n# Average number of links: 18.9", size: 7.3pt)

而集合操作 `union.nb` 接受两个对象，这里给出相同结果：

#codeblock("union.nb(nb_q2[[2]], nb_q2[[1]])\n# Neighbour list object:\n# Number of regions: 2495 \n# Number of nonzero links: 47172 \n# Percentage nonzero weights: 0.758 \n# Average number of links: 18.9", size: 7.3pt)

回到同一邻居对象的图表示，我们可以问遍历图可能需要多少步：

#codeblock("diameter(g1)\n# [1] 52", size: 7.3pt)

我们从每个观测沿图向外走，以确定通过最短路径到达每个其他观测所需的步数（创建 $n times n$ 矩阵 `sps`），再次找到相同的最大计数。

#codeblock("g1 |> distances() -> sps\n(sps |> apply(2, max) -> spmax) |> max()\n# [1] 52", size: 7.3pt)

计数最大的市镇叫 Lutowiska，靠近乌克兰边境，位于该国东南部：

#codeblock("mr <- which.max(spmax)\npol_pres15$name0[mr]\n# [1] \"Lutowiska\"", size: 7.3pt)

图 14.3 显示，邻接邻居以与距离相同的方式表示与其他观测的关系。有些方法偏好距离邻居，理由是例如反距离邻居清楚地显示所有观测如何相互关联。然而，空间自相关检验和空间回归模型的发展涉及空间过程模型的逆，而后者又可以表示为系数与空间权重矩阵乘积的幂级数之和，内在承认了所有观测与其他所有观测的关系。稀疏邻接邻居对象能够容纳丰富的依赖结构，而不需要使结构显式化。

#codeblock("pol_pres15$sps1 <- sps[,mr]\nif (!tmap4) {\n  tm1 <- tm_shape(pol_pres15) +\n          tm_fill(\"sps1\", title = \"Shortest path\\ncount\")\n} else {\n  tm1 <- tm_shape(pol_pres15) +\n      tm_fill(\"sps1\",\n          fill.scale = tm_scale(values = \"brewer.yl_or_br\"),\n          fill.legend = tm_legend(\"Shortest path\\ncount\", item.r = 0,\n              frame = FALSE, position = tm_pos_in(\"left\", \"bottom\")))\n}\ncoords[mr] |> \n    st_distance(coords) |> \n    c() |> \n    (function(x) x/1000)() |> \n    units::set_units(NULL) -> pol_pres15$dist_52\nlibrary(ggplot2)\ng1 <- ggplot(pol_pres15, aes(x = sps1, y = dist_52)) +\n        geom_point() +\n        xlab(\"Shortest path count\") +\n        ylab(\"km distance\")\ngridExtra::grid.arrange(tmap_grob(tm1), g1, nrow=1)", size: 7.3pt)

#figr("14.3", [Lutowiska 最短路径与距离的关系；左图：从 Lutowiska 出发的最短路径计数；右图：从 Lutowiska 到其他观测的最短路径与其他观测到 Lutowiska 的距离之图], "figures/fig_14_3.svg", width: 83%)

== 14.7　练习

#glist([哪种几何支撑适合哪些创建邻居对象的函数？], [哪些创建邻居对象的函数只适合平面表示？], [在国际象棋棋盘上，选择 `rook` 而不是 `queen` 邻接会有什么差异？], [邻居集合基数（邻居数）与行标准化权重之间是什么关系，它们如何使分析容易受到边缘效应影响？使用练习 3 中构造的棋盘，分别对 `rook` 和 `queen` 邻居进行。])
