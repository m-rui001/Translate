// 07-Introsf（自动装配；译文源：work/typst/spatialdatascience/translated/07-Introsf.md）
#import "../template.typ": *

= 第 7 章　sf 与 stars 入门

本章介绍 R 包 #strong[sf] 和 #strong[stars]。#strong[sf] 为简单要素提供表格式，其中要素几何存储在一个列表列中。R 包 #strong[stars] 是为支持栅格和矢量数据立方体（第 6 章）而编写的，将栅格图层、栅格栈以及要素时间序列作为特例加以支持。#strong[sf] 于 2016 年首次出现在 CRAN 上，#strong[stars] 于 2018 年出现。两个包的开发都得到了 R 联盟的支持以及社区的积极参与。这两个包被设计为协同工作。作用于 #strong[sf] 或 #strong[stars] 对象的函数或方法都以 `st_` 开头，便于识别它们，也便于在使用命令行补全时搜索它们。

== 7.1　#strong[sf] 包

R 包 #strong[sf]（Pebesma 2018）旨在继承并取代 R 包 #strong[sp]、#strong[rgeos] 以及 #strong[rgdal] 的矢量部分，其开发目标在于使 R 中的空间数据分析更接近工业和开源项目中基于标准的方法，建立在更现代的开源地理空间软件栈（图 1.7）之上，并在需要时允许 R 空间软件与 tidyverse（Wickham et al. 2019）集成。

为此，R 包 #strong[sf] 在 R 中原生提供简单要素访问（Herring et al. 2011）。它提供了到若干 #strong[tidyverse] 包的接口，特别是 #strong[ggplot2]、#strong[dplyr] 和 #strong[tidyr]。它可以通过 GDAL 读写数据，使用 GEOS（用于投影坐标）或 s2geometry（用于大地坐标）执行几何操作，并使用 PROJ 进行坐标变换或转换。外部 C++ 库通过 R 包 #strong[Rcpp]（Eddelbuettel 2013）接口调用。

包 #strong[sf] 在 `sf` 对象中表示简单要素集合，`sf` 对象是 `data.frame` 或 tibble 的子类。`sf` 对象至少包含一个类型为 `sfc` 的#emph[几何列表列]，其中每个元素包含一个类型为 `sfg` 的 R 对象形式的几何。几何列表列像 `data.frame` 或 tibble 中的变量一样工作，但比数值或字符变量等基本向量具有更复杂的结构（第 B.3 节）。

`sf` 对象具有以下元数据：

#glist([（活动）几何列的名称，保存在属性 `sf_column` 中], [对每个非几何变量，保存属性—几何关系（第 5.1 节），保存在属性 `agr` 中])

`sfc` 几何列表列通过 `st_geometry` 从 `sf` 对象中提取，并具有以下元数据：

#glist([坐标参考系统，保存在属性 `crs` 中], [包围盒，保存在属性 `bbox` 中], [精度，保存在属性 `precision` 中], [空几何的数量，保存在属性 `n_empty` 中])

这些属性最好通过 `st_bbox`、`st_crs`、`st_set_crs`、`st_agr`、`st_set_agr`、`st_precision` 和 `st_set_precision` 等函数来访存。

`sf` 对象中的几何列可以使用 `st_geometry<-` 或 `st_set_geometry` 设置或替换。

=== 7.1.1　创建

`sf` 对象可以从头创建：

#codeblock("library(sf)\n# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE\np1 <- st_point(c(7.35, 52.42))\np2 <- st_point(c(7.22, 52.18))\np3 <- st_point(c(7.44, 52.19))\nsfc <- st_sfc(list(p1, p2, p3), crs = 'OGC:CRS84')\nst_sf(elev = c(33.2, 52.1, 81.2), \n      marker = c(\"Id01\", \"Id02\", \"Id03\"), geom = sfc)\n# Simple feature collection with 3 features and 2 fields\n# Geometry type: POINT\n# Dimension:     XY\n# Bounding box:  xmin: 7.22 ymin: 52.2 xmax: 7.44 ymax: 52.4\n# Geodetic CRS:  WGS 84 (CRS84)\n#   elev marker              geom\n# 1 33.2   Id01 POINT (7.35 52.4)\n# 2 52.1   Id02 POINT (7.22 52.2)\n# 3 81.2   Id03 POINT (7.44 52.2)", size: 7.3pt)

#figcetz("7.1", [#strong[sf] 对象的组成部分], cetz_7_1(), width: 96%)

图 7.1 对打印出的各个组成部分作了说明。R 中的空间数据通常不是从头创建，而是从外部来源读取，外部来源可以是：

#glist([外部文件], [数据库中的表（或一组表）], [对 Web 服务的请求], [以某种形式保存在另一个 R 包中的数据集])

下一节介绍从文件读取。第 9.1 节讨论处理大到无法装入工作内存的数据集。

=== 7.1.2　读取与写入

从外部“数据源”（文件、Web 服务甚至字符串）读取数据集使用 `st_read`：

#codeblock("library(sf)\n(file <- system.file(\"gpkg/nc.gpkg\", package = \"sf\"))\n# [1] \"/home/edzer/R/x86_64-pc-linux-gnu-library/4.4/sf/gpkg/nc.gpkg\"\nnc <- st_read(file)\n# Reading layer `nc.gpkg' from data source \n#   `/home/edzer/R/x86_64-pc-linux-gnu-library/4.4/sf/gpkg/nc.gpkg' \n#   using driver `GPKG'\n# Simple feature collection with 100 features and 14 fields\n# Geometry type: MULTIPOLYGON\n# Dimension:     XY\n# Bounding box:  xmin: -84.3 ymin: 33.9 xmax: -75.5 ymax: 36.6\n# Geodetic CRS:  NAD27", size: 7.3pt)

这里，文件名称和路径 `file` 从 #strong[sf] 包中读取，它在每台机器上路径不同，因此可以保证在每次 #strong[sf] 安装中都存在。

命令 `st_read` 有两个参数：#emph[数据源名称]（`dsn`）和#emph[图层]。在上面的例子中，#emph[geopackage]（GPKG）文件只包含正在读取的单个图层。如果它包含多个图层，则会读取第一个图层并发出警告。数据集的可用图层可以通过以下方式查询：

#codeblock("st_layers(file)\n# Driver: GPKG \n# Available layers:\n#   layer_name geometry_type features fields crs_name\n# 1    nc.gpkg Multi Polygon      100     14    NAD27", size: 7.3pt)

简单要素对象可以用 `st_write` 写入，例如：

#codeblock("(file = tempfile(fileext = \".gpkg\"))\n# [1] \"/tmp/RtmpkkMEP2/file1b633a7dc82c53.gpkg\"\nst_write(nc, file, layer = \"layer_nc\")\n# Writing layer `layer_nc' to data source \n#   `/tmp/RtmpkkMEP2/file1b633a7dc82c53.gpkg' using driver `GPKG'\n# Writing 100 features with 14 fields and geometry type Multi Polygon.", size: 7.3pt)

其中文件格式（GPKG）由文件扩展名推导得到。使用参数 `append`，`st_write` 可以把记录追加到已有图层或替换已有图层；如果不设置，当图层已存在时会报错。tidyverse 风格的 `write_sf` 在未设置 `append` 时会静默替换已有图层。图层也可以用 `st_delete` 删除，当图层与数据库中的表相关联时尤其方便。

对于支持 WKT-2 坐标参考系统的文件格式，`sf_read` 和 `sf_write` 会读写它。对于 `csv` 等简单格式，这不可行。shapefile 格式只支持非常有限的 CRS 编码。

=== 7.1.3　子集化

一种非常常见的操作是对对象取子集；基础 R 可以使用 `[` 完成。适用于 `data.frame` 对象的规则同样适用于 `sf` 对象：通过以下方式选择第 2 至第 5 条记录以及第 3 至第 7 列：

#codeblock("nc[2:5, 3:7]", size: 7.3pt)

但还有一些附加特性，特别是：

#glist([`drop` 参数默认为 `FALSE`，意味着几何列#emph[总是]被选中并返回一个 `sf` 对象；当它设为 `TRUE` 且几何列#emph[未]被选中时，几何列被丢弃并返回 `data.frame`], [以空间对象（`sf`、`sfc` 或 `sfg`）作为第一个参数进行选择时，会选中与该对象在空间上#emph[相交]的要素（见下一节）；除 #emph[intersects] 之外的其他谓词可以通过把参数 `op` 设为 `st_covers` 等函数或第 3.2.2 节列出的任何其他二元谓词函数来选择。])

=== 7.1.4　二元谓词

`st_intersects`、`st_covers` 等二元谓词（第 3.2.2 节）接收两组要素或要素几何，并对所有配对返回谓词为 `TRUE` 还是 `FALSE`。对于大型集合，这可能产生一个巨大的矩阵，通常大部分填充为 `FALSE`，因此默认返回稀疏表示：

#codeblock("nc5 <- nc[1:5, ]\nnc7 <- nc[1:7, ]\n(i <- st_intersects(nc5, nc7))\n# Sparse geometry binary predicate list of length 5, where the\n# predicate was `intersects'\n#  1: 1, 2\n#  2: 1, 2, 3\n#  3: 2, 3\n#  4: 4, 7\n#  5: 5, 6", size: 7.3pt)

#codeblock("plot(st_geometry(nc7))\nplot(st_geometry(nc5), add = TRUE, border = \"brown\")\ncc = st_coordinates(st_centroid(st_geometry(nc7)))\ntext(cc, labels = 1:nrow(nc7), col = \"blue\")", size: 7.3pt)

#figr("7.2", [北卡罗来纳州前七个县], "figures/fig_7_2.png", width: 96%)

图 7.2 展示了如何理解前五个县与前七个县的交集。我们可以把稀疏逻辑矩阵转换为稠密矩阵：

#codeblock("as.matrix(i)\n#       [,1]  [,2]  [,3]  [,4]  [,5]  [,6]  [,7]\n# [1,]  TRUE  TRUE FALSE FALSE FALSE FALSE FALSE\n# [2,]  TRUE  TRUE  TRUE FALSE FALSE FALSE FALSE\n# [3,] FALSE  TRUE  TRUE FALSE FALSE FALSE FALSE\n# [4,] FALSE FALSE FALSE  TRUE FALSE FALSE  TRUE\n# [5,] FALSE FALSE FALSE FALSE  TRUE  TRUE FALSE", size: 7.3pt)

`nc5` 中每个县与之相交的县的数量是：

#codeblock("lengths(i)\n# [1] 2 3 2 2 2", size: 7.3pt)

反过来，`nc7` 中每个县与 `nc5` 中多少个县相交是：

#codeblock("lengths(t(i))\n# [1] 2 3 2 1 1 1 1", size: 7.3pt)

对象 `i` 的类别是 `sgbp`（稀疏几何二元谓词），它是一个整数向量列表，每个元素表示逻辑谓词矩阵中的一行，保存该行中 `TRUE` 值所在的列索引。它还保存一些元数据，如所用谓词和总列数。`sgbp` 对象可用的方法包括：

#codeblock("methods(class = \"sgbp\")\n#  [1] as.data.frame as.matrix     coerce        dim          \n#  [5] initialize    Ops           print         show         \n#  [9] slotsFromS3   t            \n# see '?methods' for accessing help and source code", size: 7.3pt)

其中唯一可用的 `Ops` 方法是取反操作 `!`。

=== 7.1.5　tidyverse

#strong[tidyverse] 包加载一组协同工作的数据科学包（Wickham and Grolemund 2017; Wickham et al. 2019）。包 #strong[sf] 具有 #strong[tidyverse] 风格的读写函数 `read_sf` 和 `write_sf`，它们：

#glist([返回 tibble 而不是 `data.frame`], [不打印任何输出], [默认覆盖已有数据])

更多对 `sf` 对象有方法的 #strong[tidyverse] 泛型包括 `filter`、`select`、`group_by`、`ungroup`、`mutate`、`transmute`、`rowwise`、`rename`、`slice`、`summarise`、`distinct`、`gather`、`pivot_longer`、`spread`、`nest`、`unnest`、`unite`、`separate`、`separate_rows`、`sample_n` 和 `sample_frac`。这些方法大多只是管理 `sf` 对象的元数据，并确保几何仍然存在。如果用户想要移除几何，可以在选择之前使用 `st_drop_geometry`，或者直接强制转换为 `tibble` 或 `data.frame`：

#codeblock("library(tidyverse) |> suppressPackageStartupMessages()\nnc |> as_tibble() |> select(BIR74) |> head(3)\n# # A tibble: 3 × 1\n#   BIR74\n#   <dbl>\n# 1  1091\n# 2   487\n# 3  3188", size: 7.3pt)

`sf` 对象的 `summarise` 方法有两个特殊参数：

#glist([`do_union`（默认 `TRUE`）决定返回时是否对分组几何求并，使它们构成有效几何], [`is_coverage`（默认 `FALSE`）用于分组几何构成覆盖（没有重叠）的情况，设为 `TRUE` 可以加快求并])

`distinct` 方法选择不同记录，其中使用 `st_equals` 评估几何是否不同。

`filter` 可以与通常的谓词一起使用；当想把它与空间谓词一起使用，例如选择距离 Orange 县不到 50 km 的所有县时，可以使用：

#codeblock("orange <- nc |> dplyr::filter(NAME == \"Orange\")\nwd <- st_is_within_distance(nc, orange, \n                            units::set_units(50, km))\no50 <- nc |> dplyr::filter(lengths(wd) > 0)\nnrow(o50)\n# [1] 17", size: 7.3pt)

（这里我们使用 `dplyr::filter` 而不是 `filter`，以避免与基础 R 中的 `filter` 混淆。）

图 7.3 展示了该分析的结果，此外还展示了县边界周围的缓冲区。注意这个缓冲区仅用于说明：它#emph[并没有]用于选择县。

#codeblock("og <- st_geometry(orange)\nbuf50 <- st_buffer(og, units::set_units(50, km))\nall <- c(buf50, st_geometry(o50))\nplot(st_geometry(o50), lwd = 2, extent = all)\nplot(og, col = 'orange', add = TRUE)\nplot(buf50, add = TRUE, col = NA, border = 'brown')\nplot(st_geometry(nc), add = TRUE, border = 'grey')", size: 7.3pt)

#figr("7.3", [Orange 县（橙色）、50 km 半径内的县（黑色）、Orange 县周围 50 km 缓冲区（棕色）以及其余县（灰色）], "figures/fig_7_3.png", width: 90%)

== 7.2　空间连接

在常规（左、右或内）连接中，当一对表中一个或多个选定属性匹配（相同）时，报告#emph[连接]后的记录。空间连接类似，但连接记录的标准不是属性相等，而是空间谓词。这为定义#emph[空间上]匹配的记录留下了多种选择，使用第 3.2.2 节列出的二元谓词。“左”、“右”、“内”或“全”连接的概念与非空间连接相同，作为处理没有空间匹配记录的方式。

使用空间连接时，每条记录可能有多个匹配记录，产生较大的结果表。降低这种复杂性的一种方法可能是从匹配记录中选择与目标几何重叠最大的一个。图 7.4（视觉上）给出了一个例子；这是使用 `st_join` 并设置参数 `largest = TRUE` 完成的。

#codeblock("# example of largest = TRUE:\nsystem.file(\"gpkg/nc.gpkg\", package=\"sf\") |> \n    read_sf() |>\n    st_transform('EPSG:2264') -> nc\ngr <- st_sf(\n         label = apply(expand.grid(1:10, LETTERS[10:1])[,2:1], 1, paste0, collapse = \"\"),\n         geom = st_make_grid(nc))\ngr$col <- sf.colors(10, categorical = TRUE, alpha = .3)\n# cut, to verify that NA's work out:\ngr <- gr[-(1:30),]\nsuppressWarnings(nc_j <- st_join(nc, gr, largest = TRUE))\npar(mfrow = c(2,1), mar = rep(0,4))\nplot(st_geometry(nc_j), border = 'grey')\nplot(st_geometry(gr), add = TRUE, col = gr$col)\ntext(st_coordinates(st_centroid(st_geometry(gr))), labels = gr$label, cex = .85)\n# the joined dataset:\nplot(st_geometry(nc_j), border = 'grey', col = nc_j$col)\ntext(st_coordinates(st_centroid(st_geometry(nc_j))), labels = nc_j$label, cex = .7)\nplot(st_geometry(gr), border = '#88ff88aa', add = TRUE)", size: 7.3pt)

#figr("7.4", [使用 `st_join` 且 `largest = TRUE` 的示例：上图中有最大相交面积的多边形标签被赋给下图中与其相交的多边形], "figures/fig_7_4.png", width: 74%)

另一种缩小结果集的方法是在连接后使用 `aggregate`，合并所有匹配记录并对它们的几何求并；见第 5.4 节。

=== 7.2.1　采样、格网化、插值

包 #strong[sf] 提供了几个便利函数，这里讨论其中一些。函数 `st_sample` 从目标几何中随机采样生成点样本，目标几何可以是点、线或多边形几何。采样策略可以是（完全）随机、规则，或（对多边形）三角形。第 11 章解释了包 #strong[spatstat] 中可用的空间采样（或点模式模拟）方法如何通过 `st_sample` 接口调用。

函数 `st_make_grid` 在一个区域上创建正方形、矩形或六边形格网，或创建格网中心或角点处的点。它被用于创建图 7.4 中的矩形格网。

函数 `st_interpolate_aw` 把面积值“插值”到新区域，如第 5.3 节所述，适用于强度变量和广延变量。

== 7.3　大地坐标

未投影数据具有以向东和向北的度表示的大地坐标。如第 4.1 节所述，点之间的“直线”是弯曲的最短路径（“测地线”）。默认情况下，#strong[sf] 使用 `s2geometry` 库的几何操作，通过 #strong[s2] 包（Dunnington, Pebesma, and Rubak 2023）接口调用，因此我们看到例如点

#codeblock("\"POINT(50 50.1)\" |> st_as_sfc(crs = \"OGC:CRS84\") -> pt", size: 7.3pt)

落在多边形#emph[内部]：

#codeblock("\"POLYGON((40 40, 60 40, 60 50, 40 50, 40 40))\" |>\n  st_as_sfc(crs = \"OGC:CRS84\") -> pol\nst_intersects(pt, pol)\n# Sparse geometry binary predicate list of length 1, where the\n# predicate was `intersects'\n#  1: 1", size: 7.3pt)

如图 7.5 所示（左：在以绘图区域为中心的正射投影上的直线）。

#codeblock("par(mfrow = c(1, 2))\npar(mar = c(2.1, 2.1, 1.2, .5))\northo <- st_crs(\"+proj=ortho +lon_0=50 +lat_0=45\")\npol |> st_transform(ortho) |> plot(axes = TRUE, graticule = TRUE, \n                                   main = 's2geometry')\npt |> st_transform(ortho) |> plot(add = TRUE, pch = 16, col = 'red')\n# second plot:\nplot(pol, axes = TRUE, graticule = TRUE, main = 'GEOS')\nplot(pt, add = TRUE, pch = 16, col = 'red')", size: 7.3pt)

#figr("7.5", [相交取决于我们使用测地线/大圆弧（左：s2）还是笛卡尔坐标（右）], "figures/fig_7_5.png", width: 83%)

如果希望 #strong[sf] 把大地坐标当作笛卡尔坐标使用，可以关闭 #strong[s2]：

#codeblock("old <- sf_use_s2(FALSE)\n# Spherical geometry (s2) switched off\nst_intersects(pol, pt)\n# although coordinates are longitude/latitude, st_intersects assumes\n# that they are planar\n# Sparse geometry binary predicate list of length 1, where the\n# predicate was `intersects'\n#  1: (empty)\nsf_use_s2(old) # restore\n# Spherical geometry (s2) switched on", size: 7.3pt)

然后交集为空，如图 7.5 所示（右：在等距圆柱投影上的直线）。警告表明对大地坐标作了平面假设。

出于性能或与遗留实现兼容的原因，可以关闭 #strong[s2]。底层库 #strong[GEOS]（用于笛卡尔几何）和 #strong[s2geometry]（用于球面几何）（图 1.7）的开发动机不同，通过 #strong[sf] 使用它们在某些方面存在差异：

#glist([某些操作在其中一个中可能比另一个快得多], [某些函数可能只在其中一个中可用（例如 `st_relate` 只存在于 GEOS 中）], [使用变换器时，#strong[GEOS] 返回顺时针节点化的外多边形环（`st_sfc(..., check_ring_dir = TRUE)` 可用于恢复为逆时针），而 #strong[s2geometry] 返回逆时针环])

== 7.4　#strong[stars] 包

尽管包 #strong[sp] 对栅格数据的支持一直有限，但在过去十年中，R 包 #strong[raster]（Hijmans 2023a）显然已成为强大、灵活且可扩展的栅格分析的主要包。包 #strong[raster]（及其后继者 #strong[terra]（Hijmans 2023b））的栅格数据模型是二维规则栅格，或一组栅格图层（“栅格栈”）。这与经典的静态“GIS 视角”一致，即世界被建模为一组图层，每个图层表示一个不同的主题。然而，今天可用的大量数据是动态的，以栅格或栅格栈的时间序列形式出现。栅格栈不能有意义地反映这一点，需要用户记录哪个图层表示什么。

此外，#strong[raster] 包及其后继者 #strong[terra] 在把计算扩展到不超过本地存储（计算机硬盘）大小的数据规模并快速完成方面做得非常出色。然而，最近的数据集（包括卫星影像、气候模型或天气预报数据）往往不再能装入本地存储（第 9 章）。包 #strong[spacetime]（Pebesma 2012, 2022）确实处理了矢量几何或栅格格网像元时间序列的分析，但没有扩展到更高维数组或大到无法装入主内存的数据集。

这里，我们介绍用于分析栅格和矢量数据立方体的包 #strong[stars]。该包：

#glist([允许表示动态（时变）栅格栈], [致力于可扩展，甚至超出本地磁盘大小], [在 GDAL 库中提供栅格函数的强集成], [除规则格网之外，还处理旋转、剪切、直线型和曲线型栅格（图 1.6）], [与包 #strong[sf] 紧密集成], [处理具有非栅格空间维度的数组数据，即#emph[矢量数据立方体]], [遵循 tidyverse 设计原则])

矢量数据立方体包括例如简单要素的时间序列，或空间图数据，如可能动态的起止点矩阵。空间矢量和栅格数据立方体的概念在第 6 章已经解释。不规则的时空观测可以用包 #strong[sftime]（Teickner, Pebesma, and Graeler 2022）提供的 `sftime` 对象表示，它用时间列扩展了 `sf` 对象（第 13.3 节）。

=== 7.4.1　读写栅格数据

栅格数据通常从文件读取。我们使用一个包含 Landsat 7 影像一部分的数据集，它具有六个 30 m 分辨率波段（波段 1—5 和 7），覆盖巴西奥林达市所在区域。我们可以从包 #strong[stars] 中读取保存规则、未旋转格网的示例 GeoTIFF 文件：

#codeblock("tif <- system.file(\"tif/L7_ETMs.tif\", package = \"stars\")\nlibrary(stars)\n# Loading required package: abind\n(r <- read_stars(tif))\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     1      54     69 68.9      86  255\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

从中我们看到偏移、像元大小、坐标参考系统和维度。维度表对每个维度包含以下字段：

#glist([`from`：起始索引], [`to`：结束索引], [`offset`：第一个像元起点（边缘）处的维度值], [`delta`：像元大小；负的 `delta` 值表示像元索引随维度值减小而增加], [`refsys`：参考系统], [`point`：逻辑值，表示像元值具有点支撑还是像元支撑], [`x/y`：表示维度是否与空间栅格 x 轴或 y 轴相关联])

另一个字段 `values` 因为未使用而隐藏在这里。对于规则、旋转或剪切格网或其他规则离散维度（如时间），`offset` 和 `delta` 不是 `NA`；对于不规则情形，`offset` 和 `delta` 为 `NA`，而 `values` 属性包含以下之一：

#glist([对于直线型空间栅格或不规则时间维度，值或区间的序列], [对于矢量数据立方体，与空间维度关联的几何], [对于曲线型栅格，每个栅格像元的坐标值矩阵], [对于离散维度，与维度值关联的波段名称或标签])

对象 `r` 的类别为 `stars`，它是一个长度为 1 的简单列表，保存一个三维数组：

#codeblock("length(r)\n# [1] 1\nclass(r[[1]])\n# [1] \"array\"\ndim(r[[1]])\n#    x    y band \n#  349  352    6", size: 7.3pt)

此外还保存一个属性，其中包含维度表以及了解数组维度所指内容所需的全部元数据，通过以下方式获得：

#codeblock("st_dimensions(r)", size: 7.3pt)

我们可以通过以下方式获取数组的空间范围：

#codeblock("st_bbox(r)\n#    xmin    ymin    xmax    ymax \n#  288776 9110729  298723 9120761", size: 7.3pt)

栅格数据可以使用 `write_stars` 写入本地磁盘：

#codeblock("tf <- tempfile(fileext = \".tif\")\nwrite_stars(r, tf)", size: 7.3pt)

这里数据格式（此例中为 GeoTIFF）同样由文件扩展名推导得到。与简单要素一样，读写使用 GDAL 库；栅格数据的可用驱动程序列表可通过以下方式获得：

#codeblock("st_drivers(\"raster\")", size: 7.3pt)

=== 7.4.2　`stars` 数据立方体的子集化

数据立方体可以使用 `[` 运算符或 tidyverse 动词取子集。第一种方式使用 `[`，带以下逗号分隔参数：

#glist([属性在前（按名称、索引或逻辑向量）], [随后是每个维度。])

这意味着 `r[1:2, 101:200, , 5:10]` 从 `r` 中选择属性 1—2、维度 1 的索引 101—200 以及维度 3 的索引 5—10；省略维度 2 意味着不对其取子集。对于属性，可以使用属性名、索引或逻辑向量。对于维度，不支持逻辑向量。不连续范围的选择只在它是规则序列时受支持。默认情况下 `drop` 为 FALSE，设为 `TRUE` 时，具有单个值的维度会被丢弃：

#codeblock("r[,1:100, seq(1, 250, 5), 4] |> dim()\n#    x    y band \n#  100   50    1\nr[,1:100, seq(1, 250, 5), 4, drop = TRUE] |> dim()\n#   x   y \n# 100  50", size: 7.3pt)

要选择维度#emph[值]的特定范围，可以使用 `filter`（加载 `dplyr` 后）：

#codeblock("library(dplyr, warn.conflicts = FALSE)\nfilter(r, x > 289000, x < 290000)\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     5      51     63 64.3      75  242\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1  35  289004  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6       1     1                NA    NA", size: 7.3pt)

这会改变 $x$ 维度的偏移。特定的立方体切片也可以用 `slice` 获得，如

#codeblock("slice(r, band, 3)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif    21      49     63 64.4      77  255\n# dimension(s):\n#   from  to  offset delta            refsys point x/y\n# x    1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y    1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]", size: 7.3pt)

这会丢弃单值维度 `band`。`mutate` 可以用于 `stars` 对象，把新数组添加为现有数组的函数；`transmute` 则丢弃现有数组。

=== 7.4.3　裁剪

可以使用 `sf`、`sfc` 或 `bbox` 类的空间对象进行进一步子集化，例如：

#codeblock("b <- st_bbox(r) |>\n    st_as_sfc() |>\n    st_centroid() |>\n    st_buffer(units::set_units(500, m))\nr[b]\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max. NA's\n# L7_ETMs.tif    22      54     66 67.7    78.2  174 2184\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x     157 193  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y     159 194 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

选择直径为 500 米的中心圆形区域，其第一个波段如图 7.6 所示：

#codeblock("plot(r[b][,,,1], reset = FALSE)\nplot(b, border = 'brown', lwd = 2, col = NA, add = TRUE)", size: 7.3pt)

#figr("7.6", [Landsat 7 影像的中心圆形区域（波段 1）], "figures/fig_7_6.png", width: 74%)

其中我们看到空间对象外部的像元被赋予 `NA` 值。该对象仍然具有相对于 `r` 的 `offset` 和 `delta` 值的维度索引；我们可以用以下方式把这些索引重置为新的 `offset`：

#codeblock("r[b] |> st_normalize() |> st_dimensions()\n#      from to  offset delta            refsys point x/y\n# x       1 37  293222  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 36 9116258 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1  6      NA    NA                NA    NA", size: 7.3pt)

默认情况下，结果栅格被裁剪到选择对象的范围；使用以下方式可以得到与输入对象维度相同的对象：

#codeblock("r[b, crop = FALSE]\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.   NA's\n# L7_ETMs.tif    22      54     66 67.7    78.2  174 731280\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

裁剪 `stars` 对象也可以直接使用 `st_crop` 完成，如

#codeblock("st_crop(r, b)", size: 7.3pt)

=== 7.4.4　重定维度与合并 `stars` 对象

包 #strong[stars] 使用包 #strong[abind]（Plate and Heiberger 2016）进行若干数组操作。其中之一是 `aperm`，它通过置换来转置数组。为 `stars` 对象提供了方法，并且

#codeblock("aperm(r, c(3, 1, 2))\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     1      54     69 68.9      86  255\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# band    1   6      NA    NA                NA    NA    \n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]", size: 7.3pt)

会改变结果对象的维度顺序。

属性和维度可以使用 `split` 和 `merge` 互换：

#codeblock("(rs <- split(r))\n# stars object with 2 dimensions and 6 attributes\n# attribute(s):\n#     Min. 1st Qu. Median Mean 3rd Qu. Max.\n# X1    47      67     78 79.1      89  255\n# X2    32      55     66 67.6      79  255\n# X3    21      49     63 64.4      77  255\n# X4     9      52     63 59.2      75  255\n# X5     1      63     89 83.2     112  255\n# X6     1      32     60 60.0      88  255\n# dimension(s):\n#   from  to  offset delta            refsys point x/y\n# x    1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y    1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\nmerge(rs, name = \"band\") |> setNames(\"L7_ETMs\")\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#          Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs     1      54     69 68.9      86  255\n# dimension(s):\n#      from  to  offset delta            refsys point    values x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE      NULL [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE      NULL [y]\n# band    1   6      NA    NA                NA    NA X1,...,X6", size: 7.3pt)

`split` 把 `band` 维度分配到二维数组的六个属性上，`merge` 逆转这一操作。`st_redimension` 可用于更通用的操作，例如把单个数组维度拆分为两个新维度：

#codeblock("st_redimension(r, c(x = 349, y = 352, b1 = 3, b2 = 2))\n# stars object with 4 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     1      54     69 68.9      86  255\n# dimension(s):\n#    from  to  offset delta            refsys point x/y\n# x     1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y     1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# b1    1   3      NA    NA                NA    NA    \n# b2    1   2      NA    NA                NA    NA", size: 7.3pt)

具有相同维度的多个 `stars` 对象可以使用 `c` 组合。默认情况下，数组作为额外属性组合，但通过指定 `along` 参数，数组沿新维度合并：

#codeblock("c(r, r, along = \"new_dim\")\n# stars object with 4 dimensions and 1 attribute\n# attribute(s), summary of first 1e+05 cells:\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif    47      65     76 77.3      87  255\n# dimension(s):\n#         from  to  offset delta            refsys point x/y\n# x          1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y          1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band       1   6      NA    NA                NA    NA    \n# new_dim    1   2      NA    NA                NA    NA", size: 7.3pt)

其用途在第 7.5.2 节说明。

=== 7.4.5　提取点样本与聚合

栅格数据立方体分析的一个非常常见的用例是在特定位置提取值，或对特定几何计算聚合。`st_extract` 提取点值。我们将对在 `r` 的包围盒上随机采样的一些点执行这一操作：

#codeblock("set.seed(115517)\npts <- st_bbox(r) |> st_as_sfc() |> st_sample(20)\n(e <- st_extract(r, pts))\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif    12    41.8     63   61    80.5  145\n# dimension(s):\n#          from to            refsys point\n# geometry    1 20 SIRGAS 2000 / ...  TRUE\n# band        1  6                NA    NA\n#                                           values\n# geometry POINT (293002 ...,...,POINT (290941 ...\n# band                                        NULL", size: 7.3pt)

结果为具有 20 个点和 6 个波段的矢量数据立方体。（设置随机种子可以保证复现时得到相同样本；若要生成更多随机点，不应再设置它。）

从数据立方体提取信息的另一种方式是聚合。一种方式是对空间多边形或线在空间上聚合值（第 6.4 节）。例如，我们可以对六个波段中的每一个以及图 1.4(d) 所示的三个圆中的每一个计算最大像元值：

#codeblock("circles <- st_sample(st_as_sfc(st_bbox(r)), 3) |>\n    st_buffer(500)\naggregate(r, circles, max)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif    73    94.2    117  121     142  205\n# dimension(s):\n#          from to            refsys point\n# geometry    1  3 SIRGAS 2000 / ... FALSE\n# band        1  6                NA    NA\n#                                           values\n# geometry POLYGON ((2913...,...,POLYGON ((2921...\n# band                                        NULL", size: 7.3pt)

这给出具有三个几何和六个波段的（矢量）数据立方体。沿时间维度的聚合通过把时间变量作为第二个参数传给 `aggregate` 完成，该参数可以是：

#glist([一组表示时间区间起点的时间戳，], [由 `make_intervals` 定义的一组时间区间，或], [诸如 `"weeks"`、`"5 days"` 或 `"years"` 的时间段。])

=== 7.4.6　预测模型

R 中典型的模型预测工作流程如下：

#glist([使用包含响应变量和预测变量（协变量）的 `data.frame`], [基于该 `data.frame` 创建模型对象], [用该模型对象和目标预测变量值构成的 `data.frame` 调用 `predict`])

包 #strong[stars] 为 `stars` 对象提供了 `predict` 方法，它实质上包装了最后一步：创建 `data.frame`，对其调用 `predict` 方法，并重建带有预测值的 `stars` 对象。

我们将用示例 Landsat 数据集中的一个简单二分类例子——区分陆地与海洋——来说明这一点，使用上面提取的样本点，如图 7.7 所示。

#codeblock("plot(r[,,,1], reset = FALSE)\ncol <- rep(\"yellow\", 20)\ncol[c(8, 14, 15, 18, 19)] = \"red\"\nst_as_sf(e) |> st_coordinates() |> text(labels = 1:20, col = col)", size: 7.3pt)

#figr("7.7", [随机选择的训练样本位置；红色：水域，黄色：陆地], "figures/fig_7_7.png", width: 74%)

从该图中，我们可以“肉眼”读出点 8、14、15、18 和 19 在水域，其余在陆地。使用线性判别（“最大似然”）分类器，我们通过以下方式得到图 7.8 所示的模型预测：

#codeblock("rs <- split(r)\ntrn <- st_extract(rs, pts)\ntrn$cls <- rep(\"land\", 20)\ntrn$cls[c(8, 14, 15, 18, 19)] <- \"water\"\nmodel <- MASS::lda(cls ~ ., st_drop_geometry(trn))\npr <- predict(rs, model)", size: 7.3pt)

这里我们使用 `MASS::` 前缀以避免加载 #strong[MASS]，因为加载它会遮蔽 #strong[dplyr] 中的 `select`。需要 `split` 步骤把波段维度转换为属性，以便把它们作为一组预测变量提供。

#codeblock("plot(pr[1], key.pos = 4, key.width = lcm(3.5), key.length = lcm(2))", size: 7.3pt)

#figr("7.8", [基于图 7.7 训练数据的陆地/水域线性判别分类器], "figures/fig_7_8.png", width: 74%)

我们还看到图 7.8 中绘制的图层是带有类别标签的 `factor` 变量。

=== 7.4.7　绘制栅格数据

#codeblock("plot(r)", size: 7.3pt)

#figr("7.9", [巴西奥林达的六个 30 m Landsat 波段，降采样到 90 m], "figures/fig_7_9.png", width: 74%)

我们可以使用 `stars` 对象的基础 `plot` 方法，`plot(r)` 创建的图如图 7.9 所示。默认颜色尺度使用灰度色调，并对其进行拉伸，使颜色断点对应于所有波段上的数据分位数（“直方图均衡”）。设置 `breaks = "equal"` 给出等宽颜色断点；也可以给出数值断点序列。图 7.10 所示的 RGB 或假彩色合成可能更为熟悉。

#codeblock("par(mfrow = c(1, 2))\nplot(r, rgb = c(3,2,1), reset = FALSE, main = \"RGB\")    # rgb\nplot(r, rgb = c(4,3,2), main = \"False colour (NIR-R-G)\") # false colour", size: 7.3pt)

#figr("7.10", [两种彩色合成], "figures/fig_7_10.png", width: 83%)

更多细节和选项在第 8 章给出。

=== 7.4.8　分析栅格数据

`stars` 对象上的逐元素数学函数（第 6.3.2 节）直接传递给数组。这意味着我们可以调用函数并创建表达式：

#codeblock("log(r)\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     0    3.99   4.23 4.12    4.45 5.54\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA\nr + 2 * log(r)\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     1      62   77.5 77.1    94.9  266\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

甚至可以屏蔽某些值：

#codeblock("r2 <- r\nr2[r < 50] <- NA\nr2\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.   NA's\n# L7_ETMs.tif    50      64     75   79      90  255 149170\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

或者取消屏蔽区域：

#codeblock("r2[is.na(r2)] <- 0\nr2\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     0      54     69   63      86  255\n# dimension(s):\n#      from  to  offset delta            refsys point x/y\n# x       1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y       1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]\n# band    1   6      NA    NA                NA    NA", size: 7.3pt)

在维度方面，我们可以像 `apply` 对数组那样，对 `stars` 对象的选定数组维度应用函数（第 6.3.3 节）。例如，我们可以通过以下方式对每个像元计算六个波段值的均值：

#codeblock("st_apply(r, c(\"x\", \"y\"), mean)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#       Min. 1st Qu. Median Mean 3rd Qu. Max.\n# mean  25.5    53.3   68.3 68.9      82  255\n# dimension(s):\n#   from  to  offset delta            refsys point x/y\n# x    1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y    1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]", size: 7.3pt)

更有意义的函数例如可以计算 NDVI（归一化差值植被指数）：

#codeblock("ndvi <- function(b1, b2, b3, b4, b5, b6) (b4 - b3)/(b4 + b3)\nst_apply(r, c(\"x\", \"y\"), ndvi)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#         Min. 1st Qu.  Median    Mean 3rd Qu.  Max.\n# ndvi  -0.753  -0.203 -0.0687 -0.0643   0.187 0.587\n# dimension(s):\n#   from  to  offset delta            refsys point x/y\n# x    1 349  288776  28.5 SIRGAS 2000 / ... FALSE [x]\n# y    1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE [y]", size: 7.3pt)

或者也可以定义为

#codeblock("ndvi2 <- function(x) (x[4]-x[3])/(x[4]+x[3])", size: 7.3pt)

当波段数量很大时它更方便，但也比 `ndvi` 慢得多，因为它需要对每个像元调用，而 `ndvi` 可以一次对所有像元或大块像元调用。每个波段在整个图像上的均值通过以下方式计算：

#codeblock("st_apply(r, c(\"band\"), mean) |> as.data.frame()\n#   band mean\n# 1    1 79.1\n# 2    2 67.6\n# 3    3 64.4\n# 4    4 59.2\n# 5    5 83.2\n# 6    6 60.0", size: 7.3pt)

其结果足够小，可以在此作为 `data.frame` 打印。在这两个例子中，整个维度都消失了。有时这不会发生（第 6.3.2 节）；例如，我们可以计算每个波段的三个四分位数：

#codeblock("st_apply(r, c(\"band\"), quantile, c(.25, .5, .75))\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif    32    60.8   66.5 69.8    78.8  112\n# dimension(s):\n#          from to        values\n# quantile    1  3 25%, 50%, 75%\n# band        1  6          NULL", size: 7.3pt)

并看到这会#emph[创建]一个新维度 `quantile`，具有三个值。或者，对每个像元的六个波段计算三个分位数可通过以下方式获得：

#codeblock("st_apply(r, c(\"x\", \"y\"), quantile, c(.25, .5, .75))\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     4      55   69.2 67.2    81.2  255\n# dimension(s):\n#          from  to  offset delta            refsys point\n# quantile    1   3      NA    NA                NA    NA\n# x           1 349  288776  28.5 SIRGAS 2000 / ... FALSE\n# y           1 352 9120761 -28.5 SIRGAS 2000 / ... FALSE\n#                 values x/y\n# quantile 25%, 50%, 75%    \n# x                 NULL [x]\n# y                 NULL [y]", size: 7.3pt)

=== 7.4.9　曲线型栅格

非规则栅格的出现有多种原因（图 1.6）。其一，当数据附着于地球时，规则栅格不能拟合弯曲的地球表面。其他原因包括：

#glist([当把规则栅格数据转换或变换到另一个坐标参考系统时，除非重采样（扭曲；第 7.8 节），否则它会变成曲线型；扭曲总是以一定的数据损失为代价，并且不可逆], [观测可能导致不规则栅格：对于较低级别的卫星产品，在卫星方向上可能存在规则栅格（不与 $x$ 或 $y$ 对齐），而在与之垂直的方向上可能是直线型的（例如当传感器把视角#emph[角度]等分为若干部分时）])

=== 7.4.10　GDAL 工具

GDAL 库通常附带若干可执行二进制程序，即用于数据转换和处理的 GDAL 命令行工具。其中若干工具（除用 Python 编写的之外）也作为 C 函数存在于 GDAL 库中，通过“GDAL Algorithms C API”提供。如果像 `sf` 这样链接到 GDAL 库的 R 包使用这些 C API 算法，就意味着用户除了 R 包之外不再需要安装任何 GDAL 二进制命令行工具。

包 #strong[sf] 允许通过函数 `gdal_utils` 调用这些 C API 算法，其第一个参数是工具名称（去掉 `gdal` 前缀）：

#glist([`info` 打印 GDAL（栅格）数据集的信息], [`warp` 把栅格扭曲到新栅格，可能位于另一个 CRS], [`rasterize` 栅格化矢量数据集], [`translate` 把栅格文件转换为另一种格式], [`vectortranslate`（对应 ogr2ogr）把矢量文件转换为另一种格式], [`buildvrt` 创建虚拟栅格瓦片（由多个文件创建的栅格）], [`demprocessing` 对数字高程模型（dem）执行各种处理步骤], [`nearblack` 把近黑/白边界转换为黑色], [`grid` 从散乱数据创建规则格网], [`mdiminfo` 打印多维数组的信息], [`mdimtranslate` 把多维数组转换为另一种格式])

这些工具作用于文件，而不是直接作用于 `sf` 或 `stars` 对象。不过，`stars_proxy` 对象本质上是指向文件的指针，其他对象也可以写入文件。其中若干工具被（总是或可选地）使用，例如被 `st_mosaic`、`st_warp` 或 `st_write` 使用。R 包 #strong[gdalUtilities]（O’Brien 2022）提供了更多围绕 `sf::gdal_utils` 的包装函数，其函数参数名与二进制工具的命名字符串参数相匹配。

== 7.5　矢量数据立方体示例

=== 7.5.1　示例：聚合空气质量时间序列

我们使用欧洲空气质量数据库的一个小片段来说明矢量数据立方体上的聚合操作。同一数据源曾被 Gräler, Pebesma, and Heuvelink（2016）使用，也将在第 12 章和第 13 章中使用。对德国农村背景站点计算了 1998—2009 年期间的日均 $"PM"_(10)$ 值。

我们可以由 `air` 矩阵、`dates` 日期向量和 `stations` 的 `SpatialPoints` 对象创建 `stars` 对象：

#codeblock("load(\"data/air.rda\") # this loads several datasets in .GlobalEnv\ndim(air)\n# space  time \n#    70  4383\nstations |>\n    st_as_sf(coords = c(\"longitude\", \"latitude\"), crs = 4326) |>\n    st_geometry() -> st\nd <- st_dimensions(station = st, time = dates)\n(aq <- st_as_stars(list(PM10 = air), dimensions = d))\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#       Min. 1st Qu. Median Mean 3rd Qu. Max.   NA's\n# PM10     0    9.92   14.8 17.7      22  274 157659\n# dimension(s):\n#         from   to     offset  delta refsys point\n# station    1   70         NA     NA WGS 84  TRUE\n# time       1 4383 1998-01-01 1 days   Date FALSE\n#                                          values\n# station POINT (9.59 53.7),...,POINT (9.45 49.2)\n# time                                       NULL", size: 7.3pt)

从图 7.11 可以看出，时间序列相当长，但也存在较大的缺失值间隙。图 7.12 展示了监测站的空间分布以及平均 $"PM"_(10)$ 值。

#codeblock("par(mar = c(5.1, 4.1, 0.3, 0.1))\nimage(aperm(log(aq), 2:1), main = NULL)", size: 7.3pt)

#figr("7.11", [按时间和站点绘制的 $"PM"_(10)$ 测量值时空图], "figures/fig_7_11.png", width: 83%)

#codeblock("de_nuts1 <- read_sf(\"data/de_nuts1.gpkg\")\nst_as_sf(st_apply(aq, 1, mean, na.rm = TRUE)) |>\n    plot(reset = FALSE, pch = 16, extent = de_nuts1)\nst_union(de_nuts1) |> plot(add = TRUE)", size: 7.3pt)

#figr("7.12", [$"PM"_(10)$ 监测站位置，显示均值], "figures/fig_7_12.png", width: 74%)

我们可以把这些站点时间序列聚合为区域均值，主要作为简单练习。为此，我们使用 `stars` 对象的 `aggregate` 方法：

#codeblock("(a <- aggregate(aq, de_nuts1, mean, na.rm = TRUE))\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#       Min. 1st Qu. Median Mean 3rd Qu. Max.  NA's\n# PM10  1.08    10.9   15.3 17.9    21.8  172 25679\n# dimension(s):\n#      from   to     offset  delta refsys point\n# geom    1   16         NA     NA WGS 84 FALSE\n# time    1 4383 1998-01-01 1 days   Date FALSE\n#                                       values\n# geom MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# time                                    NULL", size: 7.3pt)

现在可以通过以下方式展示任意选择的六天的地图（图 7.13）：

#codeblock("library(tidyverse)\na |> filter(time >= \"2008-01-01\", time < \"2008-01-07\") |> \n    plot(key.pos = 4)", size: 7.3pt)

#figr("7.13", [六天的区域平均 $"PM"_(10)$ 值], "figures/fig_7_13.png", width: 83%)

或者通过以下方式创建单个州的均值时间序列图（图 7.14）：

#codeblock("library(xts) |> suppressPackageStartupMessages()\nplot(as.xts(a)[,4], main = de_nuts1$NAME_1[4])", size: 7.3pt)

#figr("7.14", [单个州的区域平均 $"PM"_(10)$ 时间序列], "figures/fig_7_14.png", width: 83%)

=== 7.5.2　示例：布里斯托尔起止点数据立方体

该示例使用的数据来自 Lovelace, Nowosad, and Muenchow（2019），涉及起止点（OD）计数：按交通方式统计从区域 A 到区域 B 的人数。我们在 `sf` 对象 `bristol_zones` 中拥有 102 个起点和终点区域的要素几何，如图 7.15 所示。

#codeblock("library(spDataLarge)\nplot(st_geometry(bristol_zones), axes = TRUE, graticule = TRUE)\nplot(st_geometry(bristol_zones)[33], col = 'red', add = TRUE)", size: 7.3pt)

#figr("7.15", [英国布里斯托尔的起止点数据分区，其中 33 号区（E02003043）标为红色], "figures/fig_7_15.png", width: 90%)

OD 计数存储在表 `bristol_od` 中，非零 OD 对作为记录，交通方式作为变量：

#codeblock("head(bristol_od)\n# # A tibble: 6 × 7\n#   o         d           all bicycle  foot car_driver train\n#   <chr>     <chr>     <dbl>   <dbl> <dbl>      <dbl> <dbl>\n# 1 E02002985 E02002985   209       5   127         59     0\n# 2 E02002985 E02002987   121       7    35         62     0\n# 3 E02002985 E02003036    32       2     1         10     1\n# 4 E02002985 E02003043   141       1     2         56    17\n# 5 E02002985 E02003049    56       2     4         36     0\n# 6 E02002985 E02003054    42       4     0         21     0", size: 7.3pt)

零 OD 值的数量通过从 OD 组合总数中减去非零记录数得到：

#codeblock("nrow(bristol_zones)^2 - nrow(bristol_od) \n# [1] 7494", size: 7.3pt)

我们将形成一个以起点、终点和交通方式为维度的三维矢量数据立方体。为此，首先用 `pivot_longer` 把 `bristol_od` 表“整理”为包含起点（o）、终点（d）、交通方式（mode）和计数（n）变量的表：

#codeblock("# create O-D-mode array:\nbristol_tidy <- bristol_od |> \n    select(-all) |> \n    pivot_longer(3:6, names_to = \"mode\", values_to = \"n\")\nhead(bristol_tidy)\n# # A tibble: 6 × 4\n#   o         d         mode           n\n#   <chr>     <chr>     <chr>      <dbl>\n# 1 E02002985 E02002985 bicycle        5\n# 2 E02002985 E02002985 foot         127\n# 3 E02002985 E02002985 car_driver    59\n# 4 E02002985 E02002985 train          0\n# 5 E02002985 E02002987 bicycle        7\n# 6 E02002985 E02002987 foot          35", size: 7.3pt)

接下来，形成填满零的三维数组 `a`：

#codeblock("od <- bristol_tidy |> pull(\"o\") |> unique()\nnod <- length(od)\nmode <- bristol_tidy |> pull(\"mode\") |> unique()\nnmode = length(mode)\na = array(0L,  c(nod, nod, nmode), \n    dimnames = list(o = od, d = od, mode = mode))\ndim(a)\n# [1] 102 102   4", size: 7.3pt)

我们看到维度用区域名称（o、d）和交通方式名称（mode）命名。`bristol_tidy` 的每一行表示一个数组条目，我们可以用它来填充 `a` 的非零项，以 `bristol_tidy` 表提供索引（`o`、`d` 和 `mode`）和值（`n`）：

#codeblock("a[as.matrix(bristol_tidy[c(\"o\", \"d\", \"mode\")])] <- \n        bristol_tidy$n", size: 7.3pt)

为了确保 `bristol_zones` 中的区域与 `bristol_tidy` 中的区域名称之间不存在顺序不匹配，我们可以通过以下方式获得正确顺序的区域集合：

#codeblock("order <- match(od, bristol_zones$geo_code)\nzones <- st_geometry(bristol_zones)[order]", size: 7.3pt)

（碰巧顺序已经正确，但好的做法是不假定这一点。）

接下来，用区域和方式可以创建 stars 维度对象：

#codeblock("library(stars)\n(d <- st_dimensions(o = zones, d = zones, mode = mode))\n#      from  to refsys point                                  values\n# o       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# d       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# mode    1   4     NA FALSE                       bicycle,...,train", size: 7.3pt)

最后从 `a` 和 `d` 构建 stars 对象：

#codeblock("(odm <- st_as_stars(list(N = a), dimensions = d))\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#    Min. 1st Qu. Median Mean 3rd Qu. Max.\n# N     0       0      0  4.8       0 1296\n# dimension(s):\n#      from  to refsys point                                  values\n# o       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# d       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# mode    1   4     NA FALSE                       bicycle,...,train", size: 7.3pt)

我们可以对这个三维数组取单个切片，例如取 33 号区（图 7.15），通过 `odm[ , , 33]`，并用以下方式绘制：

#codeblock("plot(adrop(odm[,,33]) + 1, logz = TRUE)", size: 7.3pt)

#figr("7.16", [按交通方式切片的 33 号终点区 OD 矩阵], "figures/fig_7_16.png", width: 83%)

结果如图 7.16 所示。这样取子集时，由于第一个参数为空，我们取所有属性（只有一个：N）；取所有起点区域（第二个参数为空）；取 33 号终点区（第三个参数）；以及所有交通方式（第四个参数为空或缺失）。

我们绘制这个特定区域，是因为它作为目的地拥有最多的出行者人数。通过对所有起点和交通方式按目的地求和，可以找出这一点：

#codeblock("d <- st_apply(odm, 2, sum)\nwhich.max(d[[1]])\n# [1] 33", size: 7.3pt)

我们可以执行的其他聚合包括：

按 OD 汇总的总出行量（102 × 102）：

#codeblock("st_apply(odm, 1:2, sum)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#      Min. 1st Qu. Median Mean 3rd Qu. Max.\n# sum     0       0      0 19.2      19 1434\n# dimension(s):\n#   from  to refsys point                                  values\n# o    1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# d    1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...", size: 7.3pt)

按交通方式统计的起点总量：

#codeblock("st_apply(odm, c(1,3), sum)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#      Min. 1st Qu. Median Mean 3rd Qu. Max.\n# sum     1    57.5    214  490     771 2903\n# dimension(s):\n#      from  to refsys point                                  values\n# o       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# mode    1   4     NA FALSE                       bicycle,...,train", size: 7.3pt)

按交通方式统计的终点总量：

#codeblock("st_apply(odm, c(2,3), sum)\n# stars object with 2 dimensions and 1 attribute\n# attribute(s):\n#      Min. 1st Qu. Median Mean 3rd Qu.  Max.\n# sum     0      13    104  490     408 12948\n# dimension(s):\n#      from  to refsys point                                  values\n# d       1 102 WGS 84 FALSE MULTIPOLYGON (...,...,MULTIPOLYGON (...\n# mode    1   4     NA FALSE                       bicycle,...,train", size: 7.3pt)

对交通方式求和的起点总量：

#codeblock("o <- st_apply(odm, 1, sum)", size: 7.3pt)

对交通方式求和的终点总量（前面已有）：

#codeblock("d <- st_apply(odm, 2, sum)", size: 7.3pt)

我们把 `o` 和 `d` 连接后一起绘制：

#codeblock("x <- (c(o, d, along = list(od = c(\"origin\", \"destination\"))))\nplot(x, logz = TRUE)", size: 7.3pt)

#figr("7.17", [按起点（左）或终点（右）求和的总通勤量], "figures/fig_7_17.png", width: 83%)

结果如图 7.17 所示。

有一种观点认为这样的地图传递了错误信息，因为数量（颜色）和多边形大小都给人数量的印象。为了在计数中去掉数量影响，我们可以按以下方式计算密度（计数/$"km"^2$）：

#codeblock("library(units)\na <- set_units(st_area(st_as_sf(o)), km^2)\no$sum_km <- o$sum / a\nd$sum_km <- d$sum / a\nod <- c(o[\"sum_km\"], d[\"sum_km\"], along = \n        list(od = c(\"origin\", \"destination\")))\nplot(od, logz = TRUE)", size: 7.3pt)

#figr("7.18", [按起点区域面积（左）或终点区域面积（右）统计的每平方千米总通勤量], "figures/fig_7_18.png", width: 83%)

如图 7.18 所示。对这些总量进行归一化的另一种方式是除以人口规模。

=== 7.5.3　整洁数组数据

#emph[整洁数据]论文（Wickham 2014）可能建议，此类数组数据不应作为数组处理，而应以长（非规范化）表形式处理，每一行保存（区域、类别、年份、值），能够这样做总是好的。然而，对于主要处理和存储，这通常不是一个选项，因为：

#glist([许多数组数据是以数组数据形式采集或生成的，例如由影像或其他传感设备，或由气候模型生成], [从数组导出长表形式比反过来更容易], [长表形式需要多得多的内存，因为维度值占用的空间是 $O(Pi n_i)$，而不是 $O(Sigma n_i)$，其中 $n_i$ 是维度 $i$ 的基数（大小）], [当丢弃缺失值像元时，长表形式失去了数组形式的隐式索引])

把这个论点推到极端，例如所有图像、视频和声音数据都以数组形式存储；很少有人会真正主张改用长表形式存储。尽管如此，像 #strong[tsibble]（Wang et al. 2022）这样的 R 包采用了这种方法，并且必须处理不同空间要素具有相同时间步长的多条记录之间模糊的顺序并建立索引；而使用数组形式时，这两个问题都#emph[自动]得到解决——代价是使用稠密数组（在包 #strong[stars] 中）。

包 #strong[stars] 试图遵循整洁宣言来处理数组集合，并特别发展了对一个或多个维度涉及空间和/或时间的情况的支持。

=== 7.5.4　矢量数据立方体的文件格式

常规表形式，包括长表形式，是可行的但使用笨拙：上面的起止点数据示例和第 13 章说明了从表形式重建矢量数据立方体的复杂性。像 NetCDF 或 Zarr 这样的数组格式是为存储数组数据而设计的。然而它们可以用于#emph[任何]数据结构，也带来文件一旦写入就难以复用的风险。对于具有由点、(多)线串或(多)多边形组成的#emph[单一]几何维度的矢量立方体，CF 约定（Eaton et al. 2022）描述了一种编码此类几何的方式。`stars::read_mdim` 和 `stars::write_mdim` 可以按照这些约定读写矢量数据立方体。

== 7.6　栅格到矢量、矢量到栅格

第 1.3 节已经展示了栅格到矢量和矢量到栅格转换的一些示例。本节将补充一些代码细节和示例。

=== 7.6.1　矢量到栅格

`st_as_stars` 意在作为把对象转换为 `stars` 对象的方法。然而并非所有 stars 对象都是 `raster` 对象；对 `sf` 对象的方法会创建一个矢量数据立方体，以几何作为其空间（矢量）维度，以属性作为属性。当给定要素#emph[几何]（`sfc`）对象时，`st_as_stars` 会将其栅格化，如第 7.8 节和图 7.19 所示。

#codeblock("file <- system.file(\"gpkg/nc.gpkg\", package=\"sf\")\nread_sf(file) |> \n    st_geometry() |>\n    st_as_stars() |>\n    plot(key.pos = 4)", size: 7.3pt)

#figr("7.19", [使用 `st_as_stars` 栅格化矢量几何], "figures/fig_7_19.png", width: 90%)

这里，`st_as_stars` 可以通过参数控制像元大小、像元数量和/或范围。对于中心点位于几何外部的像元返回值 0，对于中心点位于几何内部或边界上的像元返回值 1。栅格化已有要素使用 `st_rasterize` 完成，如图 1.5 中也展示了这一点：

#codeblock("library(dplyr)\nread_sf(file) |>\n    mutate(name = as.factor(NAME)) |>\n    select(SID74, SID79, name) |>\n    st_rasterize()\n# stars object with 2 dimensions and 3 attributes\n# attribute(s):\n#      SID74           SID79            name       \n#  Min.   : 0      Min.   : 0      Sampson :  655  \n#  1st Qu.: 3      1st Qu.: 3      Columbus:  648  \n#  Median : 5      Median : 6      Robeson :  648  \n#  Mean   : 8      Mean   :10      Bladen  :  604  \n#  3rd Qu.:10      3rd Qu.:13      Wake    :  590  \n#  Max.   :44      Max.   :57      (Other) :30952  \n#  NA's   :30904   NA's   :30904   NA's    :30904  \n# dimension(s):\n#   from  to offset   delta refsys point x/y\n# x    1 461  -84.3  0.0192  NAD27 FALSE [x]\n# y    1 141   36.6 -0.0192  NAD27 FALSE [y]", size: 7.3pt)

类似地，线和点几何也可以被栅格化，如图 7.20 所示。

#codeblock("read_sf(file) |>\n    st_cast(\"MULTILINESTRING\") |>\n    select(CNTY_ID) |>\n    st_rasterize() |>\n    plot(key.pos = 4)", size: 7.3pt)

#figr("7.20", [栅格化北卡罗来纳州各县边界], "figures/fig_7_20.png", width: 90%)

== 7.7　坐标变换与转换

=== 7.7.1　`st_crs`

类别为 `sf` 或 `stars` 的空间对象包含坐标参考系统，可以用 `st_crs` 获取或替换，或者在管道中用 `st_set_crs` 设置或替换。坐标参考系统可以用 EPSG 代码设置（如 `st_crs(4326)`，它会被转换为 `st_crs('EPSG:4326')`），也可以用 PROJ.4 字符串（如 `"+proj=utm +zone=25 +south"`）、名称（如“WGS84”）或由权威机构前缀的名称（如“OGC:CRS84”）设置。替代方案包括 WKT、WKT-2（第 2.5 节）或 PROJJSON 中的坐标参考系统定义。`st_crs` 返回的对象包含两个字段：

#glist([`wkt`，WKT-2 表示], [`input`，用户输入（如果有），或坐标参考系统的可读描述（如果可用）])

注意 PROJ.4 字符串可以用于#emph[定义]某些坐标参考系统，但不能用于#emph[表示]坐标参考系统。通过 `$proj4string` 方法把 `crs` 对象中的 WKT-2 转换为 proj4string，例如：

#codeblock("x <- st_crs(\"OGC:CRS84\")\nx$proj4string\n# [1] \"+proj=longlat +datum=WGS84 +no_defs\"", size: 7.3pt)

可能成功，但一般来说不是无损或可逆的。使用 PROJ.4 字符串（例如#emph[定义]参数化的投影坐标参考系统）只要与 WGS84 基准相关联就没有问题。

=== 7.7.2　`st_transform`、`sf_project`

`sf` 或 `stars` 对象的坐标变换或转换（第 2.4 节）通过 `st_transform` 执行，它的第一个参数是设置了坐标参考系统的 `sf` 或 `stars` 空间对象，第二个参数是 `crs` 对象（或可用 `st_crs` 转换为它的对象）。当 PROJ 找到从源 `crs` 到目标 `crs` 的多个变换或转换可能性时，它选择声明精度最高的一个。对选项更细粒度的控制见第 7.7.5 节。对于具有规则栅格维度的 `stars` 对象，`st_transform` #emph[只]变换坐标，并且总是得到曲线型格网。`st_warp` 可用于通过重网格化（第 7.8 节）在新坐标参考系统中创建规则栅格。

用于变换或转换#emph[不在] `sf` 或 `stars` 对象中的坐标的较底层函数是 `sf_project`：它接收坐标矩阵以及源和目标 `crs`，返回变换或转换后的坐标。

=== 7.7.3　`sf_proj_info`

函数 `sf_proj_info` 可用于查询 PROJ 软件中可用的投影、椭球、单位和本初子午线。它接收单个参数 `type`，可取以下值：

#glist([`type = "proj"` 列出可用投影的短名称和长名称；短名称可用于“+proj=name”字符串], [`type = "ellps"` 列出可用椭球及其名称、长名称和椭球参数], [`type = "units"` 列出可用长度单位及其到米的换算常数], [`type = "prime_meridians"` 列出本初子午线及其相对于格林尼治子午线的位置])

=== 7.7.4　基准格网、proj.db、cdn.proj.org 与本地缓存

基准格网（第 2.4 节）可以本地安装，也可以从 PROJ 基准格网 CDN（https://cdn.proj.org/）读取。如果本地安装，它们从 PROJ 搜索路径读取，该路径可通过以下方式显示：

#codeblock("sf_proj_search_paths()\n# [1] \"/home/edzer/.local/share/proj\" \"/usr/share/proj\"", size: 7.3pt)

主要的 PROJ 数据库是 `proj.db`，一个 sqlite3 数据库，通常位于：

#codeblock("paste0(tail(sf_proj_search_paths(), 1), .Platform$file.sep, \n       \"proj.db\")\n# [1] \"/usr/share/proj/proj.db\"", size: 7.3pt)

它可以被读取。每个 PROJ 发行版中包含的 EPSG 数据库快照版本在 `proj.db` 的 `"metadata"` 表中说明；#strong[sf] 使用的 PROJ 运行时版本通过以下方式显示：

#codeblock("sf_extSoftVersion()[\"PROJ\"]\n#    PROJ \n# \"9.4.0\"", size: 7.3pt)

如果对于特定坐标变换在本地没有找到基准格网，当

#codeblock("sf_proj_network()\n# [1] FALSE", size: 7.3pt)

返回 `TRUE` 时，PROJ 会在 PROJ CDN 中搜索在线基准格网。默认情况下它被设为 `FALSE`，但

#codeblock("sf_proj_network(TRUE)\n# [1] \"https://cdn.proj.org\"", size: 7.3pt)

将其设为 `TRUE` 并返回所用网络资源的 URL。该资源也可以设为另一个可能更快或限制更少的资源。

在 CDN 上查询基准格网后，PROJ 把所查询格网的#emph[部分]（默认不是整个格网）写入本地缓存，这是位于本地用户目录中的另一个 sqlite3 数据库，可通过以下方式列出：

#codeblock("list.files(sf_proj_search_paths()[1], full.names = TRUE)\n# [1] \"/home/edzer/.local/share/proj/cache.db\"", size: 7.3pt)

在之后的基准格网查询中会首先搜索它。

=== 7.7.5　变换管线

在内部，PROJ 使用所谓的#emph[坐标操作管线]来表示从源 CRS 到目标 CRS 的操作序列。给定从源到目标的多个选项，`st_transform` 选择精度最高的一个。我们可以通过 `sf_proj_pipelines` 查询可用选项：

#codeblock("(p <- sf_proj_pipelines(\"OGC:CRS84\", \"EPSG:22525\"))\n# Candidate coordinate operations found:  5 \n# Strict containment:     FALSE \n# Axis order auth compl:  FALSE \n# Source:  OGC:CRS84 \n# Target:  EPSG:22525 \n# Best instantiable operation has accuracy: 2 m\n# Description: axis order change (2D) + Inverse of Corrego Alegre\n#              1970-72 to WGS 84 (2) + UTM zone 25S\n# Definition:  +proj=pipeline +step +proj=unitconvert +xy_in=deg\n#              +xy_out=rad +step +inv +proj=hgridshift\n#              +grids=br_ibge_CA7072_003.tif +step\n#              +proj=utm +zone=25 +south +ellps=intl", size: 7.3pt)

并看到对精度最高的管线进行了概括；可以看到它指定使用基准格网。如果没有打开网络搜索，我们会得到不同的结果：

#codeblock("sf_proj_network(FALSE)\n# character(0)\nsf_proj_pipelines(\"OGC:CRS84\", \"EPSG:22525\")\n# Candidate coordinate operations found:  5 \n# Strict containment:     FALSE \n# Axis order auth compl:  FALSE \n# Source:  OGC:CRS84 \n# Target:  EPSG:22525 \n# Best instantiable operation has accuracy: 5 m\n# Description: axis order change (2D) + Inverse of Corrego Alegre\n#              1970-72 to WGS 84 (4) + UTM zone 25S\n# Definition:  +proj=pipeline +step +proj=unitconvert +xy_in=deg\n#              +xy_out=rad +step +proj=push +v_3 +step\n#              +proj=cart +ellps=WGS84 +step\n#              +proj=helmert +x=206.05 +y=-168.28\n#              +z=3.82 +step +inv +proj=cart\n#              +ellps=intl +step +proj=pop +v_3 +step\n#              +proj=utm +zone=25 +south +ellps=intl\n# Operation 4 is lacking 1 grid with accuracy 2 m\n# Missing grid: br_ibge_CA7072_003.tif \n# URL: https://cdn.proj.org/br_ibge_CA7072_003.tif", size: 7.3pt)

以及缺少基准格网的报告。`sf_proj_pipelines` 返回的对象是子类化的 `data.frame`，其列包括：

#codeblock("names(p)\n# [1] \"id\"           \"description\"  \"definition\"   \"has_inverse\" \n# [5] \"accuracy\"     \"axis_order\"   \"grid_count\"   \"instantiable\"\n# [9] \"containment\"", size: 7.3pt)

例如，我们可以通过以下方式列出精度：

#codeblock("p |> pull(accuracy)\n# [1]  2  5  5  8 NA", size: 7.3pt)

这里，`NA` 指“粗略精度”（ballpark accuracy），其值可能在 30—120 m 范围内：

#codeblock("p |> filter(is.na(accuracy))\n# Candidate coordinate operations found:  1 \n# Strict containment:     FALSE \n# Axis order auth compl:  FALSE \n# Source:  OGC:CRS84 \n# Target:  EPSG:22525 \n# Best instantiable operation has only ballpark accuracy \n# Description: Ballpark geographic offset from WGS 84 (CRS84) to\n#              Corrego Alegre 1970-72 + UTM zone 25S\n# Definition:  +proj=pipeline +step +proj=unitconvert +xy_in=deg\n#              +xy_out=rad +step +proj=utm +zone=25\n#              +south +ellps=intl", size: 7.3pt)

`st_transform` 选择的默认最高精度管线可以通过指定 `pipeline` 参数覆盖，该参数从 `p$definition` 中的选项集合里选择。

=== 7.7.6　坐标轴顺序与方向

如第 2.5 节所述，`EPSG:4326` 定义第一个轴与纬度关联，第二个轴与经度关联；许多其他大地坐标参考系统也是如此。尽管这是权威机构（EPSG）所规定的，但大多数数据集目前并不是这样存储的。与大多数其他软件一样，包 #strong[sf] 默认忽略这一点，把大地坐标对解释为（经度，纬度）。然而，如果数据需要从符合权威机构约定的数据源读取（例如从 WFS 服务读取），可以设置

#codeblock("st_axis_order(TRUE)", size: 7.3pt)

以全局指示 #strong[sf] 在调用 GDAL 和 PROJ 例程时假定符合权威机构约定（纬度、经度顺序）。预计在符合权威机构约定时可能会出现问题，例如绘制数据时。`sf` 对象的 `plot` 方法会遵循坐标轴顺序标志，并在绘图前使用变换管线 `"+proj=pipeline +step +proj=axisswap +order=2,1"` 交换坐标，但 `ggplot2` 中的 `geom_sf` 尚未修改以执行这一操作。如前所述，`EPSG:4326` 的坐标轴顺序歧义通过替换为 `OGC:CRS84` 来解决。

与坐标轴顺序无关的是，并非所有坐标参考系统的坐标轴方向都是向北和向东为正。R 中的大多数绘图函数无法处理坐标轴方向相反的数据。坐标轴方向和单位的信息可以通过以下方式获取：

#codeblock("st_crs(4326)$axes\n#                 name orientation\n# 1  Geodetic latitude           1\n# 2 Geodetic longitude           3\nst_crs(4326)$ud_unit\n# 1 [°]\nst_crs(\"EPSG:2053\")$axes\n#       name orientation\n# 1  Westing           4\n# 2 Southing           2\nst_crs(\"EPSG:2053\")$ud_unit\n# 1 [m]", size: 7.3pt)

== 7.8　栅格的变换与扭曲

对栅格数据集使用 `st_transform` 时，如：

#codeblock("tif <- system.file(\"tif/L7_ETMs.tif\", package = \"stars\")\nread_stars(tif) |>\n    st_transform('OGC:CRS84')\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max.\n# L7_ETMs.tif     1      54     69 68.9      86  255\n# dimension(s):\n#      from  to         refsys point                    values x/y\n# x       1 349 WGS 84 (CRS84) FALSE [349x352] -34.9,...,-34.8 [x]\n# y       1 352 WGS 84 (CRS84) FALSE [349x352] -8.04,...,-7.95 [y]\n# band    1   6             NA    NA                      NULL    \n# curvilinear grid", size: 7.3pt)

我们看到创建了一个#emph[曲线型]栅格，这意味着对每个格网像元都在新 CRS 中计算坐标，这些坐标不再形成#emph[规则]格网。绘制这样的数据极其缓慢，因为要为每个格网像元计算小多边形然后再绘制。这样做的优点是没有信息损失：投影后格网像元值保持不变。

当我们从规则格网上的栅格开始，想在新坐标参考系统中获得#emph[规则]格网时，需要#emph[扭曲]格网：在新位置重新创建格网，并使用某种规则把值赋给新格网像元。规则可以涉及使用最近的值或某种形式的插值。该操作不是无损的，也不可逆。

扭曲的最佳方法是把目标格网指定为 `stars` 对象。当只指定目标 CRS 时，会选择目标格网的默认选项，这些选项可能完全不适用于当前问题。只使用目标 CRS 的示例工作流程是：

#codeblock("read_stars(tif) |>\n    st_warp(crs = st_crs('OGC:CRS84')) |>\n    st_dimensions()\n#      from  to offset     delta         refsys x/y\n# x       1 350  -34.9  0.000259 WGS 84 (CRS84) [x]\n# y       1 352  -7.95 -0.000259 WGS 84 (CRS84) [y]\n# band    1   6     NA        NA             NA", size: 7.3pt)

它创建了相当接近的栅格，而且这里的变换也相对温和。对于先创建目标栅格的工作流程（这里行数和列数与原始栅格完全相同），可以使用：

#codeblock("r <- read_stars(tif)\ngrd <- st_bbox(r) |>\n        st_as_sfc() |>\n        st_transform('OGC:CRS84') |>\n        st_bbox() |>\n        st_as_stars(nx = dim(r)[\"x\"], ny = dim(r)[\"y\"])\nst_warp(r, grd)\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#              Min. 1st Qu. Median Mean 3rd Qu. Max. NA's\n# L7_ETMs.tif     1      54     69 68.9      86  255 6180\n# dimension(s):\n#      from  to offset     delta         refsys x/y\n# x       1 349  -34.9   0.00026 WGS 84 (CRS84) [x]\n# y       1 352  -7.95 -0.000259 WGS 84 (CRS84) [y]\n# band    1   6     NA        NA             NA", size: 7.3pt)

其中我们看到 $x$ 和 $y$ 方向上的格网分辨率略有变化。

== 7.9　练习

使用 R 解决以下练习。

#glist([找出与 `LINESTRING(-84 35,-78 35)` 相交的 `nc` 县的名称；为此使用 `[`，并作为替代使用 `st_join`。], [在设置 `sf_use_s2(FALSE)` 后重复上述操作，并#emph[计算]差异（提示：使用 `setdiff`），用颜色 `#88000088` 给差异中的县着色。], [在单个图中绘制两条不同的线；注意 R 在当前使用的投影中总是把直线绘制成直线；`st_segmentize` 可用于在直线上或对大地坐标的大圆上添加点。], [NDVI（归一化差值植被指数）计算为 `(NIR-R)/(NIR+R)`，其中 NIR 为近红外，R 为红波段。把 `L7_ETMs.tif` 文件读入对象 `x`，并用 `split(x, "band")` 把波段维度分配到属性上。然后，使用直接引用 NIR（波段 4）和 R（波段 3）属性的表达式，向该对象添加 NDVI 属性。], [使用 `st_apply` 和函数 `ndvi = function(x) { (x[4]-x[3])/(x[4]+x[3]) }` 约简波段维度，计算 `L7_ETMs.tif` 图像的 NDVI。绘制结果，并把结果写入 GeoTIFF。], [使用 `st_transform` 把从 `L7_ETMs.tif` 读取的 `stars` 对象变换到 `OGC:CRS84`。打印该对象。它是规则格网吗？使用参数 `axes=TRUE` 和 `border=NA` 绘制第一个波段，并解释为什么耗时如此之长。], [使用 `st_warp` 把 `L7_ETMs.tif` 对象扭曲到 `OGC:CRS84`，并用 `axes=TRUE` 绘制结果对象。为什么绘图比 `st_transform` 之后快得多？], [使用栅格 `L7_ETMs` 的矢量表示，绘制与 `POINT(293716 9113692)` 周围半径 75 m 的圆形区域的交集，并计算该圆的面积加权平均像元值。把面积加权值与使用矢量数据通过 `aggregate` 得到的值，以及使用栅格数据通过 `aggregate` 在 `exact=FALSE`（默认）和 `exact=TRUE` 下得到的值进行比较。解释差异。])
