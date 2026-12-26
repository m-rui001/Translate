// 08-Plotting（自动装配；译文源：work/typst/spatialdatascience/translated/08-Plotting.md）
#import "../template.typ": *

= 第 8 章　绘制空间数据

与时间线一样，地图属于最有力的图形，也许是因为我们能立即把自己与图上的空间位置联系起来，无论我们现在或曾经在哪里。最近两本关于可视化的书（Healy 2018; Wilke 2019）都包含可视化地理空间数据或地图的章节。这里，我们不打算指出哪些地图好、哪些地图坏，而是介绍创建地图的若干可能性、过程中的挑战以及缓解这些挑战的可能方法。

== 8.1　每张图都是一次投影

世界是圆的，但绘图设备是平的。如第 2.2.2 节所述，每当我们以任何方式在平面设备上可视化世界时，我们都在进行投影：把大地坐标转换为笛卡尔坐标。这包括我们以为自己“什么都没做”的情况，如图 8.1（左），或者我们“如实”展示世界，就像从太空看到的那样（图 8.1 右）。

#codeblock("library(sf)\nlibrary(rnaturalearth)\nw <- ne_countries(scale = \"medium\", returnclass = \"sf\")\nsuppressWarnings(st_crs(w) <- st_crs('OGC:CRS84'))\nlayout(matrix(1:2, 1, 2), c(2,1))\npar(mar = rep(0, 4))\nplot(st_geometry(w))\n\n# sphere:\nold <- options(s2_oriented = TRUE) # don't change orientation from here on\ncountries <- s2::s2_data_countries() |> st_as_sfc()\nglobe <- st_as_sfc(\"POLYGON FULL\", crs = st_crs(countries))\noceans <- st_difference(globe, st_union(countries))\nvisible <- st_buffer(st_as_sfc(\"POINT(-30 -10)\", crs = st_crs(countries)), 9800000) # visible half\nvisible_ocean <- st_intersection(visible, oceans)\nvisible_countries <- st_intersection(visible, countries)\nst_transform(visible_ocean, \"+proj=ortho +lat_0=-10 +lon_0=-30\") |>\n    plot(col = 'lightblue')\nst_transform(visible_countries, \"+proj=ortho +lat_0=-10 +lon_0=-30\") |>\n    plot(col = NA, add = TRUE)\noptions(old)", size: 7.0pt)

#figr("8.1", [地球国界；左：把经度/纬度线性映射到 $x$ 和 $y$（等距圆柱/普拉特卡雷投影）；右：从无穷远处看到的样子（正射投影）], "figures/fig_8_1.png", width: 96%)

图 8.1 的左图通过以下方式获得：

#codeblock("library(sf)\nlibrary(rnaturalearth)\nw <- ne_countries(scale = \"medium\", returnclass = \"sf\")\nplot(st_geometry(w))", size: 7.3pt)

这表明这是具有大地坐标的全球数据的默认投影：

#codeblock("st_is_longlat(w)\n# [1] TRUE", size: 7.3pt)

图 8.1（左）采用的投影是等矩形（或等距圆柱）投影，它把经度和纬度线性映射到 $x$ 轴和 $y$ 轴，并保持纵横比为 1。如果我们对不在赤道上的较小区域这样做，那么选择一种绘图纵横比使绘图区域中心处东西方向的一个距离单位等于南北方向的一个距离单位就很有意义；这是未投影 `sf` 或 `stars` 数据集的 `plot` 方法的默认行为，也是 `ggplot2::geom_sf` 的默认行为（第 8.4 节）。

我们也可以在绘图前执行这种投影。假设我们想绘制德国，那么在加载（粗略的）国家轮廓后，使用 `st_transform` 进行投影：

#codeblock("DE <- st_geometry(ne_countries(country = \"germany\",\n                              returnclass = \"sf\"))\nDE |> st_transform(\"+proj=eqc +lat_ts=51.14 +lon_0=90w\") ->\n    DE.eqc", size: 7.3pt)

这里，`eqc` 指 PROJ 的“等距圆柱”投影。这里的投影参数是 `lat_ts`，即#emph[真比例尺]纬度，在该纬度处南北方向的一个长度单位等于东西方向的一个长度单位。它被选在包围盒纬度的中间：

#codeblock("print(mean(st_bbox(DE)[c(\"ymin\", \"ymax\")]), digits = 4)\n# [1] 51.14", size: 7.3pt)

我们在图 8.2 中绘制两幅地图，它们除了坐标轴上的数值之外看起来完全相同：大地坐标（左）为度，投影（笛卡尔，右）坐标为米。

#codeblock("par(mfrow = c(1, 2), mar = c(2.2, 2.2, 0.3, 0.5))\nplot(DE, axes = TRUE)\nplot(DE.eqc, axes = TRUE)", size: 7.3pt)

#figr("8.2", [等矩形投影中的德国：坐标轴单位为度（左），以及等距圆柱投影中单位为米（右）], "figures/fig_8_2.png", width: 83%)

=== 8.1.1　什么样的投影适合我的数据？

遗憾的是，这里没有银弹。保持所有距离的投影并不存在；只有地球仪可以做到。最常用的投影试图保持：

#glist([面积（等面积）], [方向（正形，如#emph[墨卡托]）], [距离的某些性质（#emph[等矩形]保持沿子午线的距离，#emph[方位等距]保持到中心点的距离）])

或这些性质的某种折中。投影参数决定了地图中心显示什么、边缘显示什么，哪些区域朝上、哪些朝下，以及哪些区域被最大程度放大。所有这些选择最终都是政治决定。

摆弄不同的投影并理解其后果通常很有趣，有时也很有教育意义。但当地图的主要目的不是娱乐或展示投影多样性时，选择一个著名的或较少令人惊讶的投影，并把使用哪种投影的讨论移到单独的决策过程中可能更好。不过对于全球地图，几乎所有情况下等面积投影都优于普拉特卡雷或 Web 墨卡托投影。

== 8.2　绘制点、线、多边形、格网像元

由于地图只是统计图形的一种特殊形式，通常的规则仍然适用。常见的挑战包括：

#glist([多边形可能非常小，绘制时消失], [取决于数据，不同要素的多边形可能重叠，只能部分可见；使用透明填充颜色可能有助于识别它们], [用符号绘制点时，点很容易重叠并被遮挡；密度图（第 11 章）可能更有帮助], [着色时线可能难以辨读，而且无论线宽如何都可能重叠])

=== 8.2.1　颜色

绘制用颜色填充的多边形时，可以选择绘制多边形边界或将其抑制。如果多边形边界过于引人注目，可以改用灰色调或其他不干扰填充颜色的颜色。当完全抑制边界时，具有（几乎）相同颜色的多边形将不再能通过视觉区分。如果指示填充颜色的属性在区域上是常量，例如土地覆盖类型，那么这不是问题；但如果属性是聚合值，那么它被聚合的区域就丢失了，从而也丢失了正确的解释。特别是对于广延变量（如一个多边形内的人口数），这会产生强烈误导。但即使绘制了多边形边界，对广延变量使用填充多边形也可能不是好主意，因为地图颜色把数量和面积大小混为一谈。

对连续变化变量使用没有明显颜色断点的连续色彩尺度可能看起来吸引人，但往往花哨多于实用：

#glist([很难把地图上的颜色与图例值匹配], [颜色渐变在数值范围上往往是非线性拉伸的，难以传达大小])

只有在识别数值不如地图连续性重要的情况下（如高分辨率数字地形模型的着色），它才能达到目的。好的色彩尺度和调色板可在函数 `hcl.colors` 或 `palette.colors`，以及包 #strong[RColorBrewer]（Neuwirth 2022）、#strong[viridis]（Garnier 2021）或 #strong[colorspace]（Ihaka et al. 2023; Zeileis et al. 2020）中找到。

=== 8.2.2　颜色断点：`classInt`

当使用有限的一组颜色（或符号）绘制连续几何属性时，需要根据数据划分类别。R 包 #strong[classInt]（Bivand 2022）提供了多种方法。默认方法是“quantile”：

#codeblock("library(classInt)\n# set.seed(1) if needed ?\nr <- rnorm(100)\n(cI <- classIntervals(r))\n# style: quantile\n#   one of 1.49e+10 possible partitions of this variable into 8 classes\n#    [-2.12,-1.21)   [-1.21,-0.732)  [-0.732,-0.398) [-0.398,-0.0145) \n#               13               12               13               12 \n#  [-0.0145,0.379)    [0.379,0.815)     [0.815,1.18)      [1.18,2.76] \n#               12               13               12               13\ncI$brks\n# [1] -2.1247 -1.2066 -0.7323 -0.3977 -0.0145  0.3790  0.8146  1.1757\n# [9]  2.7616", size: 7.3pt)

它接收参数 `n` 表示区间数，以及 `style`，可取“fixed”、“sd”、“equal”、“pretty”、“quantile”、“kmeans”、“hclust”、“bclust”、“fisher”或“jenks”之一。风格“pretty”可能不服从 `n`；如果缺少 `n`，则使用 `nclass.Sturges`；还有另外两个方法可用于自动选择 `n`。如果观测数大于 3000，则对“fisher”和“jenks”使用 10% 的样本创建断点。

=== 8.2.3　经纬网与其他导航辅助

经纬网是地图上沿恒定纬度或经度延伸的线网。图 1.1 显示了用灰色绘制的经纬网，图 1.2 中则是白色。地图上常绘制经纬网以提供位置参考。在图 1.1 的第一张地图中，我们可以读出所绘区域大约在北纬 35$degree$、西经 80$degree$。如果我们在投影坐标系中绘制这些线，它们会是直线，其实际数值除了在单位已知且为读图者熟悉时提供对大小或距离的解释外，不会很有信息量。经纬网还能揭示使用了哪种投影：等矩形或墨卡托投影具有直的垂直和水平线，圆锥投影具有直但发散的子午线，等面积投影可能具有弯曲的子午线。

在图 8.1 和大多数其他地图上，真正的导航帮助来自地理要素，如州界、国界、海岸线、河流、道路、铁路等。如果这些要素添加得稀疏且充分，经纬网也可以省略。在这种情况下，没有坐标轴、刻度和标签的地图看起来很好，留出大量绘图空间来填充实际地图数据。

== 8.3　基础 `plot`

`sf` 和 `stars` 对象的 `plot` 方法试图快速生成有用的探索性图；对于更高质量和可配置性更高的图，包 #strong[ggplot2]（Wickham et al. 2022）、#strong[tmap]（Tennekes 2022, 2018）或 #strong[mapsf]（Giraud 2022）等提供了更多控制和/或更好默认值的替代方案。

默认情况下，plot 方法试图绘制给它的“全部”内容。这意味着：

#glist([只给定几何（`sfc`）时，绘制几何，不着色], [给定几何和属性时，根据属性值为几何着色，对 `factor` 或 `logical` 属性使用定性色彩尺度，否则使用连续尺度，并添加颜色图例], [给定多个属性时，绘制多幅地图，每幅都有色彩尺度，但默认省略图例，因为颜色分配是按子图进行的], [对于具有多个属性的 `stars` 对象，只绘制第一个属性；对于三维栅格立方体，沿第三维度的所有切片都作为子图绘制])

=== 8.3.1　向带图例的图中添加元素

`stars` 和 `sf` 对象的 `plot` 方法可能在一侧显示颜色图例（图 1.1）。要用 `base::plot` 做到这一点，绘图区域被分成两部分并创建两幅图：一幅是地图，另一幅是图例。默认情况下，`plot` 函数会重置图形设备（使用 `layout(matrix(1))`），以便后续绘图不受设备被分成两部分的影响，但这会妨碍随后添加图形元素。要#emph[向]已有带颜色图例的图中#emph[添加]元素，需要通过在使用 `plot` 命令时设置 `reset = FALSE` 来防止设备重置，并在后续调用 `plot` 时使用 `add = TRUE`。一个例子是

#codeblock("library(sf)\nnc <- read_sf(system.file(\"gpkg/nc.gpkg\", package = \"sf\"))\nplot(nc[\"BIR74\"], reset = FALSE, key.pos = 4)\nplot(st_buffer(nc[1,1], units::set_units(10, km)), col = 'NA', \n     border = 'red', lwd = 2, add = TRUE)", size: 7.3pt)

#figr("8.3", [用图例标注基础图], "figures/fig_8_3.png", width: 90%)

如图 8.3 所示。当显示#emph[单个] stars 图层时，可以用同样方式标注 `stars` 图。对具有多个立方体切片的 `stars` 分面图进行标注，可以添加一个“hook”函数，它会在每个显示的切片上调用，如

#codeblock("library(stars)\n# Loading required package: abind\nsystem.file(\"tif/L7_ETMs.tif\", package = \"stars\") |>\n    read_stars() -> r\nst_bbox(r) |> st_as_sfc() |> st_sample(5) |> \n    st_buffer(300) -> circ\nhook <- function() { \n    plot(circ, col = NA, border = 'yellow', add = TRUE)\n}\nplot(r, hook = hook, key.pos = 4)", size: 7.3pt)

#figr("8.4", [带标注的多切片 stars 图], "figures/fig_8_4.png", width: 83%)

如图 8.4 所示。hook 函数可以访问分面参数、分面标签和包围盒。

基础绘图方法可以访问屏幕设备的分辨率，因此 `stars` 和 `stars_proxy` 对象的基础绘图方法会对稠密栅格降采样，只以适合可用设备的密度绘制像元。

=== 8.3.2　基础图中的投影

基础 `plot` 方法使用等矩形投影绘制具有大地坐标的数据，使用等于数据包围盒中间纬度的纬度参数（图 8.2）。要控制这个参数，可以在绘图前应用投影到另一个等矩形投影，或者设置参数 `asp` 来覆盖：`asp=1` 会导致普拉特卡雷投影（图 8.1 左）。后续绘图需要位于同一坐标参考系统中，才能与叠加绘图有意义；这一点不会被检查。

=== 8.3.3　颜色与颜色断点

在基础绘图中，参数 `nbreaks` 可用于设置颜色断点数量，参数 `breaks` 可设为实际断点的数值向量，或设为用于 `classInt::classIntervals` 中 `style` 参数的风格值。

== 8.4　使用 `ggplot2` 绘制地图

包 #strong[ggplot2]（Wickham et al. 2022; Wickham 2016）可以创建更复杂、更美观的图；它有一个几何 `geom_sf`，与 `sf` 的开发协同演进，有助于创建漂亮的地图。Moreno and Basille（2018）给出了介绍。第一个例子见图 1.2。该图所用代码是：

#codeblock("library(tidyverse) |> suppressPackageStartupMessages()\nnc.32119 <- st_transform(nc, 32119) \nyear_labels <- \n    c(\"SID74\" = \"1974 - 1978\", \"SID79\" = \"1979 - 1984\")\nnc.32119 |> select(SID74, SID79) |> \n    pivot_longer(starts_with(\"SID\")) -> nc_longer", size: 7.3pt)

#codeblock("ggplot() + geom_sf(data = nc_longer, aes(fill = value), linewidth = 0.4) + \n  facet_wrap(~ name, ncol = 1, \n             labeller = labeller(name = year_labels)) +\n  scale_y_continuous(breaks = 34:36) +\n  scale_fill_gradientn(colours = sf.colors(20)) +\n  theme(panel.grid.major = element_line(colour = \"white\"))", size: 7.3pt)

其中我们看到，在把两个属性作为分面绘制之前必须将它们堆叠（`pivot_longer`）：这正是“整洁”数据背后的思想，而 `sf` 对象的 `pivot_longer` 方法会自动堆叠几何列。

由于 `ggplot2` 在绘制前创建图形#emph[对象]，它可以控制所有涉及元素的坐标参考系统，并把所有后续对象变换或转换到第一个对象的坐标参考系统。它还会为（默认的）灰色背景上的细白线绘制经纬网，并为此使用基准（默认：WGS84）。`geom_sf` 可以与其他几何组合，例如用于标注图。

对于包 #strong[stars]，在撰写本文时 `geom_stars` 的作用范围相当有限：它对地图布局和矢量数据立方体使用 `geom_sf`，对规则栅格添加 `geom_raster`，对直线型栅格添加 `geom_rect`。如果用户指定降采样率，它就会降采样，但无法访问屏幕尺寸以自动选择降采样率。这可能已经足够，例如图 8.5 由以下命令创建：

#codeblock("library(ggplot2)\nlibrary(stars)\nr <- read_stars(system.file(\"tif/L7_ETMs.tif\", package = \"stars\"))\nggplot() + geom_stars(data = r) +\n        facet_wrap(~band) + coord_equal() +\n        theme_void() +\n        scale_x_discrete(expand = c(0,0)) + \n        scale_y_discrete(expand = c(0,0)) +\n        scale_fill_viridis_c()", size: 7.3pt)

#figr("8.5", [使用 `ggplot2` 和 `geom_stars` 的简单分面栅格图], "figures/fig_8_5.png", width: 83%)

更多基于 `ggplot2` 的 `stars` 对象精细图可以使用包 #strong[ggspatial]（Dunnington 2022）获得。不兼容但仍是 `ggplot2` 风格的图可以用 `tmap`（一个致力于高质量地图的包）创建（第 8.5 节）。

当组合多个具有不同坐标参考系统的要素集时，使用 `geom_sf` 会把所有要素集变换到第一个要素集的参考系统。要进一步控制“基础”坐标参考系统，可以使用 `coord_sf`。例如，这允许在投影系统中工作，同时组合#emph[不是] `sf` 对象的图形元素，而是与 WGS84 关联的大地坐标的常规 `data.frame`。

Claus Wilke 的一条推文线程对此作了说明。

== 8.5　使用 `tmap` 绘制地图

包 #strong[tmap]（Tennekes 2022, 2018）以全新的视角看待 R 中的空间数据绘图。它在通过构建 `grid` 包先组合图形对象再打印、并用 `+` 连接地图元素等方面与 `ggplot2` 相似，但除此之外它完全独立于 `ggplot2`，且与它不兼容。它有许多选项可以生成高度专业的地图，并且许多默认值经过精心选择。使用 `tm_polygons` 和两个属性可以创建带有两个相似属性的地图，我们可以使用

#codeblock("library(tmap)\nsystem.file(\"gpkg/nc.gpkg\", package = \"sf\") |>\n    read_sf() |> st_transform('EPSG:32119') -> nc.32119\ntm_shape(nc.32119) + \n    tm_polygons(c(\"SID74\", \"SID79\"), title = \"SIDS\") +\n    tm_layout(legend.outside = TRUE, \n              panel.labels = c(\"1974-78\", \"1979-84\")) +\n    tm_facets(free.scales=FALSE)", size: 7.3pt)

创建图 8.6：

#codeblock("library(tmap)\n# \n# Attaching package: 'tmap'\n# The following object is masked from 'package:datasets':\n# \n#     rivers\nsystem.file(\"gpkg/nc.gpkg\", package = \"sf\") |>\n    read_sf() |>\n    st_transform('EPSG:32119') -> nc.32119\ntm_shape(nc.32119) + tm_polygons(c(\"SID74\", \"SID79\"), title=\"SIDS\") + \n    tm_layout(legend.outside=TRUE, panel.labels=c(\"1974-78\", \"1979-84\")) + \n    tm_facets(free.scales=FALSE)\n# \n# ── tmap v3 code detected ───────────────────────────────────────────\n# [v3->v4] `tm_polygons()`: migrate the argument(s) related to the\n# legend of the visual variable `fill` namely 'title' to 'fill.legend\n# = tm_legend(<HERE>)'\n# tm_facets(): the argument free.scales is deprecated. Specify this via the layer functions (e.g. fill.free in tm_polygons)", size: 6.8pt)

#figr("8.6", [#strong[tmap]：使用带有两个属性名的 `tm_polygons()`], "figures/fig_8_6.png", width: 83%)

也可以从由 `pivot_longer` 得到的长表形式使用 `+ tm_polygons("SID") + tm_facets(by = "name")`。

包 #strong[tmap] 也支持 `stars` 对象，使用以下方式创建的一个例子为

#codeblock("tm_shape(r) + tm_raster()", size: 7.3pt)

#figr("8.7", [使用 tmap 的简单栅格图], "figures/fig_8_7.png", width: 83%)

如图 8.7 所示。#strong[tmap] 使用的更多示例在第 14—16 章给出。

== 8.6　交互式地图：`leaflet`、`mapview`、`tmap`

如图 1.3 所示的交互式地图可以用 R 包 #strong[leaflet]、#strong[mapview] 或 #strong[tmap] 创建。包 #strong[mapview] 为 #strong[leaflet] 增加了许多能力，包括地图图例、点击要素时可配置的弹出窗口、对栅格数据的支持、使用 FlatGeobuf 文件格式处理超大型要素集的可扩展地图，以及能够对缩放和平移操作同步响应的分面地图。包 #strong[tmap] 有一个选项，在给出

#codeblock("tmap_mode(\"view\")", size: 7.3pt)

之后所有常规 `tmap` 命令都作用于交互式 html/leaflet 控件；而在

#codeblock("tmap_mode(\"plot\")", size: 7.3pt)

之后，所有输出再次发送到 R 自己的（静态）图形设备。

== 8.7　练习

#glist([对于印度尼西亚和加拿大两个国家，分别使用等矩形、正射和兰伯特等面积投影创建单独的图，并为区域选择合理的投影参数。], [用 #strong[ggplot2] 和 #strong[tmap] 重绘图 8.3。], [使用 `viridis` 色彩渐变重绘图 8.7。], [使用 `tmap` 的“view”（交互式）模式查看图 8.7，并探索可能的交互；也探索添加 `+ tm_facets(as.layers=TRUE)` 并尝试打开和关闭图层。再尝试把透明度值设为 0.5。])
