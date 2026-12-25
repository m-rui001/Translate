// 04-Spherical（自动装配；译文源：work/typst/spatialdatascience/translated/04-Spherical.md）
#import "../template.typ": *

= 第 4 章　球面几何

#blockquote[#emph[“当为局部投影笛卡尔坐标而构建的地理软件被应用于全球尺度时，会产生太多错误的结论和愚蠢的测量”]（Chrisman 2012）]

上一章讨论了定义在平面 $R^2$ 上的几何。本章讨论当我们考虑的不是平面上的几何，而是球面（$S^2$）上的几何时，会发生哪些变化。

尽管我们在第 2 章了解到地球形状通常用椭球近似，但图 1.7 中以绿色显示的库都没有提供在椭球上计算的完整函数集。只有 s2geometry（Dunnington, Pebesma, and Rubak 2023; Veach et al. 2020）库提供了这一能力，并且使用的是球面而非椭球。然而，与上一章使用的平面（投影）空间相比，球面是对椭球#emph[好得多]的近似。

== 4.1　直线

第 3 章#emph[简单要素]的基本前提是：几何由#emph[用直线连接]的点序列表示。在 $R^2$（或任意笛卡尔空间）中这是平凡的，但在球面上直线并不存在。连接两点的最短线是过两点和球心的圆的一段弧，也称为#emph[大圆弧段]。其推论是：连接球面相对两侧两点的“那条”最短距离线并不存在，因为连接它们的任意大圆弧段长度都相等。注意 GeoJSON 标准（Butler et al. 2016）在大地坐标中有自己的直线定义（见本章末尾练习 1）。

== 4.2　环方向与全球多边形

球面上的任何多边形都把球面分成面积有限的两部分：内部和外部。像在 $R^2$ 中那样使用“逆时针规则”行不通，因为方向的解释取决于什么被定义为内部。这里的一个约定是：按顺序遍历多边形边界点时，把左侧（或右侧）定义为内部。反转节点顺序就会交换内部和外部。

除了空多边形之外，还可以在球面上定义#emph[全球多边形]（full polygon），它包含整个球面。这很有用，例如在计算海洋时，可以把海洋计算为全球多边形与陆地质量并集之间的几何差（见图 8.1 和图 11.6）。

== 4.3　包围盒、矩形与球冠

在 $R^2$ 中，人们可以很容易地把包围盒定义为 $x$ 和 $y$ 坐标的取值范围；对于大地坐标，当几何跨越国际日期变更线（经度 +/- 180）或某个极点时，这些范围就不太有用。$R^2$ 中“较小的 $x$ 值在较大的 $x$ 值以西”的假设在跨越国际日期变更线时不成立。在球面上描述区域更自然的替代方案是#emph[包围球冠]，由其中心坐标和半径定义。对于南极洲，如图 4.1(a) 和 (c) 所示，由坐标范围形成的包围盒是

#codeblock("library(sf) |> suppressPackageStartupMessages()\nlibrary(maps) |> suppressPackageStartupMessages()\nlibrary(dplyr) |> suppressPackageStartupMessages()\nmap(fill = TRUE, plot = FALSE) |>\n  st_as_sf() |>\n  filter(ID == \"Antarctica\") -> a\nst_bbox(a)", size: 7.3pt)

#outblock("#   xmin   ymin   xmax   ymax \n# -180.0  -85.2  179.6  -60.5")

这显然不包含该区域（`ymin` 为 -90，`xmax` 为 180）。确实包含该区域的两个几何是包围球冠：

#codeblock("library(s2)\ns2_bounds_cap(a)", size: 7.3pt)

#outblock("#   lng lat angle\n# 1   0 -90  29.5")

以及包围#emph[矩形]：

#codeblock("s2_bounds_rect(a)", size: 7.3pt)

#outblock("#   lng_lo lat_lo lng_hi lat_hi\n# 1   -180    -90    180  -60.5")

对于跨越国际日期变更线的区域（这里是斐济群岛国），包围盒：

#codeblock("map(fill = TRUE, plot = FALSE) |>\n  st_as_sf() |>\n  filter(ID == \"Fiji\") -> Fiji\nst_bbox(Fiji)", size: 7.3pt)

#outblock("#   xmin   ymin   xmax   ymax \n# -179.9  -21.7  180.2  -12.5")

看起来跨越了地球的大部分，而包围矩形：

#codeblock("s2_bounds_rect(Fiji)", size: 7.3pt)

#outblock("#   lng_lo lat_lo lng_hi lat_hi\n# 1    175  -21.7   -178  -12.5")

其中 `lng_lo` #emph[大于] `lng_hi` 表示包围矩形跨越国际日期变更线。这一性质无法从坐标范围推断出来。

== 4.4　球面上的有效性

许多全球数据集以大地坐标给出，但其准备方式使得它们在 $[-180,180] times [-90,90]$ 的 $R^2$ 空间中解释时能够“工作”。这意味着：

#glist([跨越国际日期变更线（经度 +/- 180）的几何被切成两半，使其不再跨越该线（但几乎彼此接触）], [包含极点的几何（如南极洲）在 +/- 180 处被切开，并经过 -180,-90 和 180,-90（两者都表示地理南极）做一次绕行])

图 4.1 展示了南极洲的两种不同表示：把大地坐标当作 $R^2$ 绘制（上），以及在极方位立体投影中绘制（下），分别不使用（左）和使用（右）经过地理南极的绕行。在所绘制的投影中，多边形 (b) 和 (c) 有效，多边形 (a) 因为自相交而无效，多边形 (d) 因为两次遍历到南极的同一条边而无效。在球面（$S^2$）上，多边形 (a) 有效，而 (b) 无效，原因与 (d) 无效相同。

#codeblock("# maps:\npar(mfrow = c(2,2))\npar(mar = c(1,1.2,1,1))\nm <- st_as_sf(map(fill=TRUE, plot=FALSE))\nm <- m[m$ID == \"Antarctica\", ]\nplot(st_geometry(m), asp = 2)\ntitle(\"a (not valid)\")\n# ne:\nlibrary(rnaturalearth)\nne <- ne_countries(returnclass = \"sf\")\nne <- ne[ne$region_un == \"Antarctica\", \"region_un\"]\nplot(st_geometry(ne), asp = 2)\ntitle(\"b (valid)\")\n# 3031\nm |>\n  st_geometry() |>\n  st_transform(3031) |>\n  plot()\ntitle(\"c (valid)\")\nne |>\n  st_geometry() |>\n  st_transform(3031) |>\n  plot()\ntitle(\"d (not valid)\")", size: 7.3pt)

#figr("4.1", [南极洲多边形：(a, c) #emph[不]经过 `POINT(-180 -90)`；(b, d) 经过 `POINT(-180 -90)` 和 `POINT(180 -90)`], "figures/fig_4_1.svg", width: 83%)

== 4.5　练习

以下练习尽可能或视情况使用 R。

#glist([GeoJSON 格式（Butler et al. 2016）如何定义大地坐标之间的“直线”（第 3.1.1 节）？使用这种直线定义，`LINESTRING(0 85,180 85)` 在北极极地投影中是什么样子？如何修改该几何使其穿过北极？], [对于 $S^2$ 上的典型多边形，如何判断环方向？], [使用包围球冠相比包围盒有优势吗？如果有，请列出。], [为什么对于小区域，以该区域为中心的正射投影是在 $S^2$ 上处理的几何的良好近似？], [对于 `rnaturalearth::ne_countries(country = "Fiji", returnclass = "sf")`，检查几何在 $R^2$ 上、在以该国为中心的正射投影上以及在 $S^2$ 上是否有效。如何使几何在 $S^2$ 上有效？把结果几何重新绘制到 $R^2$ 上。比较在 $R^2$ 和 $S^2$ 上计算的国家质心，以及两者之间的距离。], [考虑 R 包 #strong[giscoR] 中的数据集 `gisco_countries`，选择 `NAME_ENGL == "Fiji"` 的国家。它在球面上是否具有有效几何？如果是，是如何实现的？])
