// 03-Geometries（自动装配；译文源：work/typst/spatialdatascience/translated/03-Geometries.md）
#import "../template.typ": *

= 第 3 章　几何

在学习了如何表示坐标系统之后，我们可以定义如何使用这些坐标系统来描述几何。本章将解释：

#glist([#emph[简单要素]，一种描述点、线和多边形几何及其操作的标准；], [几何上的操作；], [覆盖，即空间或时空的函数；], [镶嵌，即把较大区域细分为子区域；以及], [网络。])

球面上的几何将在第 4 章讨论，栅格以及空间或时空的其他矩形细分将在第 6 章讨论。

== 3.1　简单要素几何

简单要素几何是一种描述#emph[要素]几何的方式。所谓#emph[要素]，我们指具有几何的#emph[事物]，可能隐含某些时间属性，以及进一步的#emph[属性]，其中可以包括描述该事物的标签和/或定量度量它的数值。简单要素几何的主要应用是用点、线或多边形来描述二维空间中的几何。“简单”这一形容词指的是线或多边形几何由点序列组成，这些点用不自相交的直线连接。

#emph[简单要素访问]（Simple Features Access）是一项用于描述简单要素几何的标准（Herring 2011, 2010; ISO 2004）。它包括：

#glist([类层次结构], [一组操作], [二进制和文本编码])

我们将首先讨论七种最常见的简单要素几何类型。

=== 3.1.1　七种基本类型

用于表示#emph[单个]要素的最常见简单要素几何是：

#block(breakable: false)[
  #tabcap("", [3.1　七种基本简单要素几何类型])
  #maketable((28%, 72%), (table.header([类型], [描述]), [`POINT`], [单点几何], [`MULTIPOINT`], [点集], [`LINESTRING`], [单条线串（两个或更多点由直线连接）], [`MULTILINESTRING`], [线串集合], [`POLYGON`], [外环与零个或多个内环（表示孔洞）], [`MULTIPOLYGON`], [多边形集合], [`GEOMETRYCOLLECTION`], [上述几何的集合]))
]

#codeblock("library(sf) |> suppressPackageStartupMessages()\npar(mfrow = c(2,4))\npar(mar = c(1,1,1.2,1))\n\n# 1\np <- st_point(0:1)\nplot(p, pch = 16)\ntitle(\"point\")\nbox(col = 'grey')\n\n# 2\nmp <- st_multipoint(rbind(c(1,1), c(2, 2), c(4, 1), c(2, 3), c(1,4)))\nplot(mp, pch = 16)\ntitle(\"multipoint\")\nbox(col = 'grey')\n\n# 3\nls <- st_linestring(rbind(c(1,1), c(5,5), c(5, 6), c(4, 6), c(3, 4), c(2, 3)))\nplot(ls, lwd = 2)\ntitle(\"linestring\")\nbox(col = 'grey')\n\n# 4\nmls <- st_multilinestring(list(\n  rbind(c(1,1), c(5,5), c(5, 6), c(4, 6), c(3, 4), c(2, 3)),\n  rbind(c(3,0), c(4,1), c(2,1))))\nplot(mls, lwd = 2)\ntitle(\"multilinestring\")\nbox(col = 'grey')\n\n# 5 polygon\npo <- st_polygon(list(rbind(c(2,1), c(3,1), c(5,2), c(6,3), c(5,3), c(4,4), c(3,4), c(1,3), c(2,1)),\n    rbind(c(2,2), c(3,3), c(4,3), c(4,2), c(2,2))))\nplot(po, border = 'black', col = '#ff8888', lwd = 2)\ntitle(\"polygon\")\nbox(col = 'grey')\n\n# 6 multipolygon\nmpo <- st_multipolygon(list(\n    list(rbind(c(2,1), c(3,1), c(5,2), c(6,3), c(5,3), c(4,4), c(3,4), c(1,3), c(2,1)),\n        rbind(c(2,2), c(3,3), c(4,3), c(4,2), c(2,2))),\n    list(rbind(c(3,7), c(4,7), c(5,8), c(3,9), c(2,8), c(3,7)))))\nplot(mpo, border = 'black', col = '#ff8888', lwd = 2)\ntitle(\"multipolygon\")\nbox(col = 'grey')\n\n# 7 geometrycollection\ngc <- st_geometrycollection(list(po, ls + c(0,5), st_point(c(2,5)), st_point(c(5,4))))\nplot(gc, border = 'black', col = '#ff6666', pch = 16, lwd = 2)\ntitle(\"geometrycollection\")\nbox(col = 'grey')", size: 7.0pt)

#figcetz("3.1", [主要简单要素几何类型示意], cetz_3_1(), width: 83%)

图 3.1 给出了这些基本几何类型的示例。所绘制几何的人类可读“众所周知的文本”（WKT）表示如下：

#codeblock("p\nmp\nls\nmls\npo\nmpo\ngc", size: 7.3pt)

#codeblock("POINT (0 1)\nMULTIPOINT ((1 1), (2 2), (4 1), (2 3), (1 4))\nLINESTRING (1 1, 5 5, 5 6, 4 6, 3 4, 2 3)\nMULTILINESTRING ((1 1, 5 5, 5 6, 4 6, 3 4, 2 3), (3 0, 4 1, 2 1))\nPOLYGON ((2 1, 3 1, 5 2, 6 3, 5 3, 4 4, 3 4, 1 3, 2 1),\n(2 2, 3 3, 4 3, 4 2, 2 2))\nMULTIPOLYGON (((2 1, 3 1, 5 2, 6 3, 5 3, 4 4, 3 4, 1 3, 2 1),\n(2 2, 3 3, 4 3, 4 2, 2 2)), ((3 7, 4 7, 5 8, 3 9, 2 8, 3 7)))\nGEOMETRYCOLLECTION (\nPOLYGON ((2 1, 3 1, 5 2, 6 3, 5 3, 4 4, 3 4, 1 3, 2 1),\n(2 2 , 3 3, 4 3, 4 2, 2 2)),\nLINESTRING (1 6, 5 10, 5 11, 4 11, 3 9, 2 8),\nPOINT (2 5),\nPOINT (5 4)\n)", size: 7.4pt)

在这种表示中，坐标以空格分隔，点以逗号分隔。集合用圆括号分组，并用逗号分隔。多边形由一个外环后跟零个或多个表示孔洞的内环组成。

几何中的单个点包含至少两个坐标：首先是 $x$，然后是 $y$。如果这些坐标指大地坐标，$x$ 和 $y$ 通常分别指经度和纬度，尽管有时也指纬度和经度（见第 2.4 节和第 7.7.6 节）。

=== 3.1.2　简单几何、有效几何与环方向

当线串不自相交时，称为#emph[简单]线串：

#codeblock("(ls <- st_linestring(rbind(c(0,0), c(1,1), c(2,2), c(0,2), c(1,1), c(2,0))))", size: 7.3pt)

#outblock("# LINESTRING (0 0, 1 1, 2 2, 0 2, 1 1, 2 0)")

#codeblock("c(is_simple = st_is_simple(ls))", size: 7.3pt)

#outblock("# is_simple \n#     FALSE")

有效的多边形和多边形多部件满足以下所有性质：

#glist([多边形的环是闭合的（最后一个点等于第一个点）], [多边形的孔洞（内环）位于其外环内部], [多边形内环与外环最多在单点处接触，而不是沿一条线接触], [多边形的环不重复自身的路径], [在多边形多部件中，一个外环与另一个外环最多在单点处接触，而不是沿一条线接触])

如果情况并非如此，相关几何就无效。无效几何通常会在处理时导致错误，但通常可以修复使其有效。

另一个约定是，多边形的外环按逆时针方向绕行，而孔洞按顺时针方向绕行，但不满足这一约定的多边形仍被视为有效。对于球面上的多边形，“顺时针”概念不太有用：例如，如果取赤道作为多边形，北半球还是南半球是“内部”？这里采用的约定是，遍历多边形时左侧区域被视为多边形的内部（另见第 7.3 节）。

=== 3.1.3　Z 和 M 坐标

除 X 和 Y 坐标之外，简单要素几何的单个点（顶点）可以具有：

#glist([表示高程的 `Z` 坐标，和/或], [表示某种“量测”的 `M` 值])

`M` 属性应当是顶点的属性。例如，把时间戳编码进去以将移动数据（轨迹）打包进 `LINESTRING` 中听起来很吸引人。然而，一旦轨迹自相交（这里自相交只考虑 `X` 和 `Y`），这些几何就变得无效（或“非简单”）。

`Z` 和 `M` 都不常见，用它们做有用事情的软件支持（仍然）很少。它们的 WKT 表示相当容易理解：

#codeblock("st_point(c(1,3,2))", size: 7.3pt)

#outblock("# POINT Z (1 3 2)")

#codeblock("st_point(c(1,3,2), dim = \"XYM\")", size: 7.3pt)

#outblock("# POINT M (1 3 2)")

#codeblock("st_linestring(rbind(c(3,1,2,4), c(4,4,2,2)))", size: 7.3pt)

#outblock("# LINESTRING ZM (3 1 2 4, 4 4 2 2)")

=== 3.1.4　空几何

要素几何框架中一个非常重要的概念是空几何。当我们进行几何操作（第 3.2 节）时，空几何会自然出现；例如，当我们想知道 `POINT (0 0)` 与 `POINT (1 1)` 的交集时：

#codeblock("(e <- st_intersection(st_point(c(0,0)), st_point(c(1,1))))\n# GEOMETRYCOLLECTION EMPTY", size: 7.3pt)

它本质上表示空集：将空点与其他非空几何合并（求并）时，它会消失。

所有几何类型都有一个表示空（有类型）几何的特殊值，例如

#codeblock("st_point()", size: 7.3pt)

#outblock("# POINT EMPTY")

#codeblock("st_linestring(matrix(1,1,3)[0,], dim = \"XYM\")", size: 7.3pt)

#outblock("# LINESTRING M EMPTY")

等等，但它们都指向空集，只是维度不同（第 3.2.2 节）。

=== 3.1.5　另外十种几何类型

还有 10 种更少见但越来越多被实现的几何类型：

#block(breakable: false)[
  #tabcap("", [3.2　另外十种几何类型])
  #maketable((28%, 72%), (table.header([类型], [描述]), [`CIRCULARSTRING`], [圆弧线串是基本曲线类型，类似于线性世界中的 LineString。单个弧段需要三个点：起点和终点（第一个和第三个）以及弧上的任意其他一点。闭合圆的例外是起点和终点相同，此时第二个点必须是弧的圆心，即圆的对侧。要将弧连接起来，前一个弧的最后一点成为下一个弧的第一点，就像 LineString 一样。因此，有效的圆弧线串必须有大于 1 的奇数个点。], [`COMPOUNDCURVE`], [复合曲线是一条连续曲线，同时具有曲线（圆弧）段和直线段。这意味着除了各组件本身格式正确外，除最后一个组件外，每个组件的终点必须与下一个组件的起点重合。], [`CURVEPOLYGON`], [曲线多边形中的复合曲线示例：`CURVEPOLYGON( COMPOUNDCURVE( CIRCULARSTRING(0 0,2 0, 2 1, 2 3, 4 3),(4 3, 4 5, 1 4, 0 0)), CIRCULARSTRING(1.7 1, 1.4 0.4, 1.6 0.4, 1.6 0.5, 1.7 1))`], [`MULTICURVE`], [多曲线是一维 GeometryCollection，其元素为曲线。它可以包括线串、圆弧线串或复合线串。], [`MULTISURFACE`], [多曲面是二维 GeometryCollection，其元素为曲面，且都使用同一坐标参考系统的坐标。], [`CURVE`], [曲线是一维几何对象，通常存储为点序列，其子类型规定点之间的插值形式。], [`SURFACE`], [曲面是二维几何对象。], [`POLYHEDRALSURFACE`], [多面体表面是共享公共边界段的连续多边形集合。], [`TIN`], [TIN（不规则三角网）是仅由三角形面片组成的多面体表面。], [`TRIANGLE`], [三角形是三个不同且不共线的顶点构成的多边形，没有内部边界。]))
]

`CIRCULARSTRING`、`COMPOUNDCURVE` 和 `CURVEPOLYGON` 未在 SFA 标准中描述，而是在 SQL-MM 第 3 部分标准中描述。上述描述复制自 PostGIS 手册。

=== 3.1.6　文本与二进制编码

简单要素标准的一部分是两种编码：文本编码和二进制编码。上面使用的众所周知的文本编码是人类可读的；众所周知的二进制编码是机器可读的。众所周知的二进制（WKB）编码是无损的，通常比文本编码（和解码）更快，例如 R 包 #strong[sf] 与 GDAL、GEOS、liblwgeom 和 s2geometry 库之间的所有通信都使用它（图 1.7）。

== 3.2　几何上的操作

可以查询简单要素几何的属性，也可以将它们变换或组合成新几何，还可以查询几何组合的进一步属性。本节概述完全聚焦于#emph[几何]属性的操作。第 5 章关注非几何要素属性与其几何关系的分析。本节的部分内容曾在 Pebesma（2018）中出现。

我们可以根据操作的输入和输出来对几何上的操作进行分类。就输出而言，有返回以下内容的操作：

#glist([#strong[谓词]：断言某个性质为 `TRUE` 的逻辑值], [#strong[度量]：一个量（数值，可能带计量单位）], [#strong[变换]：新生成的几何])

就操作对象而言，我们区分：

#glist([#strong[一元]操作：作用于单个几何], [#strong[二元]操作：作用于几何对], [#strong[n 元]操作：作用于几何集合])

=== 3.2.1　一元谓词

一元谓词描述几何的某个性质。谓词 `is_simple`、`is_valid` 和 `is_empty` 分别返回几何是否简单、是否有效或是否为空。给定坐标参考系统时，`is_longlat` 返回坐标是地理坐标还是投影坐标。`is(geometry, class)` 检查几何是否属于某个特定类。

=== 3.2.2　二元谓词与 DE-9IM

维度扩展九交模型（DE-9IM，Clementini, Di Felice, and Oosterom 1993; Egenhofer and Franzosa 1991）是一个描述二维空间（$R^2$）中任意两个几何之间定性关系的模型。任何几何都有一个#emph[维度]值：

#glist([点为 0，], [线性几何为 1，], [多边形几何为 2，以及], [空几何为 F（false）])

任何几何还有内部（I）、边界（B）和外部（E）；这些角色对多边形来说显而易见，但对于：

#glist([#strong[线]，边界由端点构成，内部由线上所有非端点构成], [#strong[点]具有零维内部，但没有边界])

#codeblock("library(sf)\npolygon <- po <- st_polygon(list(rbind(c(0,0), c(1,0), c(1,1), c(0,1), c(0,0))))\np0 <- st_polygon(list(rbind(c(-1,-1), c(2,-1), c(2,2), c(-1,2), c(-1,-1))))\nline <- li <- st_linestring(rbind(c(.5, -.5), c(.5, 0.5)))\ns <- st_sfc(po, li)\n\npar(mfrow = c(3,3))\npar(mar = c(1,1,1,1))\n\n# \"1020F1102\"\n# 1: 1\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"I(pol)\",intersect(),\"I(line) = 1\")))\nlines(rbind(c(.5,0), c(.5,.495)), col = 'red', lwd = 2)\npoints(0.5, 0.5, pch = 1)\n\n# 2: 0\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"I(pol)\",intersect(),\"B(line) = 0\")))\npoints(0.5, 0.5, col = 'red', pch = 16)\n\n# 3: 2\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"I(pol)\",intersect(),\"E(line) = 2\")))\nplot(po, col = '#ff8888', add = TRUE)\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', add = TRUE)\n\n# 4: 0\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"B(pol)\",intersect(),\"I(line) = 0\")))\npoints(.5, 0, col = 'red', pch = 16)\n\n# 5: F\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"B(pol)\",intersect(),\"B(line) = F\")))\n\n# 6: 1\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"B(pol)\",intersect(),\"E(line) = 1\")))\nplot(po, border = 'red', col = NA, add = TRUE, lwd = 2)\n\n# 7: 1\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"E(pol)\",intersect(),\"I(line) = 1\")))\nlines(rbind(c(.5, -.5), c(.5, 0)), col = 'red', lwd = 2)\n\n# 8: 0\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"E(pol)\",intersect(),\"B(line) = 0\")))\npoints(.5, -.5, col = 'red', pch = 16)\n\n# 9: 2\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', main = expression(paste(\"E(pol)\",intersect(),\"E(line) = 2\")))\nplot(p0 / po, col = '#ff8888', add = TRUE)\nplot(s, col = c(NA, 'darkgreen'), border = 'blue', add = TRUE)", size: 6.8pt)

#figr("3.2", [DE-9IM：多边形（行）与线串（列）的内部、边界和外部之间的交集，用红色标出], "figures/fig_3_2.png", width: 74%)

图 3.2 展示了多边形与线串的 I、B、E 分量之间的交集，以红色标出；子图标题给出这些交集的维度（0、1、2 或 F）。多边形与线几何之间的关系是这些维度的串联：

#codeblock("st_relate(polygon, line)", size: 7.3pt)

#outblock("#      [,1]       \n# [1,] \"1020F1102\"")

其中前三个字符与#emph[第一个]几何（多边形）的内部相关联：图 3.2 按行进行概括。利用这种表达关系的能力，我们还可以用#emph[掩码字符串]中表达的特定条件查询几何对。例如，当第二个几何与第一个几何的内部有一个或多个边界#emph[点]公共时，字符串 `"*0*******"` 求值为 `TRUE`；符号 `*` 表示“任意维度”（0、1、2 或 F）。掩码字符串 `"T********"` 匹配内部相交的几何对，其中符号 `T` 表示维度为 0、1 或 2 的任意非空交集。

二元谓词还使用自然语言动词和 DE-9IM 定义来进一步描述。例如，谓词 `equals` 对应关系 `"T*F**FFF*"`。如果任意两个几何满足这一关系，它们在拓扑上相等，但节点的顺序可能不同。

非空几何的二元谓词及其含义列表如下：

#block(breakable: false)[
  #tabcap("", [3.3　二元谓词及其含义])
  #maketable((18%, 56%, 26%), (table.header([谓词], [A #emph[谓词] B 的含义], [逆谓词]), [`contains`], [B 在 A 的外部没有点，#emph[并且] A 与 B 的内部至少有一个公共点], [`within`], [`contains_properly`], [A 包含 B，#emph[并且] B 与 A 的边界没有公共点], [], [`covers`], [B 在 A 的外部没有点], [`covered_by`], [`covered_by`], [`covers` 的逆], [`covers`], [`crosses`], [A 与 B 有一些但并非全部内部点公共], [], [`disjoint`], [A 与 B 没有公共点], [`intersects`], [`equals`], [A 与 B 在拓扑上相等：节点顺序或节点数可以不同；等同于 A 包含 B #emph[且] A 位于 B 内], [], [`equals_exact`], [A 等于 B，#emph[且] A 与 B 的节点顺序完全相同], [], [`intersects`], [A 与 B 不相离], [`disjoint`], [`is_within_distance`], [A 到 B 的最短距离在给定距离之内], [], [`within`], [A 在 B 的外部没有点，#emph[并且] A 与 B 的内部至少有一个公共点], [`contains`], [`touches`], [A 与 B 至少有一个公共边界点，但没有公共内部点], [], [`overlaps`], [A 与 B 维度相同，且有些但并非全部点公共；公共点的维度与 A 和 B 相同], [], [`relate`], [给定掩码字符串，返回 A #emph[relate] B 是否遵循其模式], []))
]

维基百科的 DE-9IM 页面给出了这些动词各自对应的 `relate` 模式。检查这些模式很重要；例如 #emph[covers] 和 #emph[contains]（及其逆）常常并不完全符合直觉：

#glist([如果 A #emph[contains] B，则 B 在 A 的外部#emph[或边界]上没有公共点], [如果 A #emph[covers] B，则 B 在 A 的外部没有公共点])

例如，这意味着一个多边形覆盖它自己的边界，但不包含它自己的边界。

=== 3.2.3　一元度量

一元度量返回描述几何属性的度量或量：

#block(breakable: false)[
  #tabcap("", [3.4　一元度量])
  #maketable((28%, 72%), (table.header([度量], [返回值]), [`dimension`], [点返回 0，线性几何返回 1，多边形返回 2，空几何可能返回 `NA`], [`area`], [几何的面积], [`length`], [线性几何的长度]))
]

=== 3.2.4　二元度量

`distance` 返回几何对之间的距离。定性度量 `relate`（不带掩码）给出关系模式。两个几何之间几何关系的描述见第 3.2.2 节。

=== 3.2.5　一元变换器

一元变换按几何逐个工作，并为每个几何返回一个新几何。

#block(breakable: false)[
  #tabcap("", [3.5　一元变换器])
  #maketable((28%, 72%), (table.header([变换器], [返回的几何……]), [`centroid`], [类型为 `POINT`，即几何的质心], [`buffer`], [根据缓冲区大小，比输入几何更大（或更小）的几何], [`jitter`], [使用二元均匀分布在空间中移动了一定距离的几何], [`wrap_dateline`], [切成不再覆盖或跨越国际日期变更线的片段], [`boundary`], [输入几何的边界], [`convex_hull`], [输入几何的凸包（图 3.3）], [`line_merge`], [将 `MULTILINESTRING` 中相连的 `LINESTRING` 元素合并为更长 `LINESTRING`], [`make_valid`], [有效的几何], [`node`], [在线性几何无节点的交点处添加节点；仅对单个线性几何有效], [`point_on_surface`], [曲面上的（任意）一点], [`polygonize`], [由构成闭合环的线生成的多边形], [`segmentize`], [在给定密度或最小距离处添加节点的（线性）几何], [`simplify`], [通过移除顶点/节点（线或多边形）简化的几何], [`split`], [被分割线串分割的几何], [`transform`], [变换或转换到新坐标参考系统的几何（第 2 章）], [`triangulate`], [具有 Delaunay 三角剖分的多边形（图 3.3）], [`voronoi`], [输入几何的 Voronoi 镶嵌（图 3.3）], [`zm`], [移除或添加了 `Z` 和/或 `M` 坐标的几何], [`collection_extract`], [从 `GEOMETRYCOLLECTION` 中提取特定类型的子几何], [`cast`], [转换为另一种类型的几何], [`+`], [平移给定向量的几何], [`*`], [乘以标量或矩阵的几何]))
]

#codeblock("par(mar = rep(0,4), mfrow = c(1, 3))\nset.seed(133331)\nmp <- st_multipoint(matrix(runif(20), 10))\nplot(mp, cex = 2)\nplot(st_convex_hull(mp), add = TRUE, col = NA, border = 'red')\nbox()\nplot(mp, cex = 2)\nplot(st_voronoi(mp), add = TRUE, col = NA, border = 'red')\nbox()\nplot(mp, cex = 2)\nplot(st_triangulate(mp), add = TRUE, col = NA, border = 'darkgreen')\nbox()", size: 7.3pt)

#figr("3.3", [对一组点：左为凸包（红色）；中为 Voronoi 多边形；右为 Delaunay 三角剖分], "figures/fig_3_3.png", width: 83%)

=== 3.2.6　二元变换器

二元变换器是基于对一对几何的操作返回几何的函数，包括：

#block(breakable: false)[
  #tabcap("", [3.6　二元变换器])
  #maketable((18%, 24%, 24%, 34%), (table.header([函数], [返回值], [中缀运算符], []), [`intersection`], [一对几何的重叠几何], [`&`], [], [`union`], [几何的组合；移除内部边界以及重复的点、节点或线段], [\`\\], [\`], [`difference`], [第一个几何去除与第二个几何重叠部分后的几何], [`/`], [], [`sym_difference`], [去除相交部分后几何的组合；`intersection` 的否定（相反）], [`%/%`], []))
]

=== 3.2.7　n 元变换器

n 元变换器作用于几何集合。`union` 可以应用于几何集合以返回其几何并集。否则，当几何维度相同时，任意几何集合可以组合为 `MULTI` 类型几何，或者组合为 `GEOMETRYCOLLECTION`。如果不求并，可能会产生无效几何，例如两个多边形环共享一条边界线时。

n 元 `intersection` 和 `difference` 接受单个参数，但（顺序地）作用于所有对、三元组、四元组等。考虑图 3.4 中的图：我们如何识别三个方框全部重叠的区域？使用二元交集可以得到所有对的交集：1-1、1-2、1-3、2-1、2-2、2-3、3-1、3-2、3-3，但这不能让我们识别多于两个几何相交的区域。图 3.4（右）展示了 n 元交集：由一、二#emph[或更多]个几何相交产生的七个唯一且互不重叠的几何。

#codeblock("par(mar = rep(.1, 4), mfrow = c(1, 2))\nsq <- function(pt, sz = 1) st_polygon(list(rbind(c(pt - sz), \n  c(pt[1] + sz, pt[2] - sz), c(pt + sz), c(pt[1] - sz, pt[2] + sz), c(pt - sz))))\nx <- st_sf(box = 1:3, st_sfc(sq(c(0, 0)), sq(c(1.7, -0.5)), sq(c(0.5, 1))))\nplot(st_geometry(x), col = NA, border = sf.colors(3, categorical = TRUE), lwd = 3)\nplot(st_intersection(st_geometry(x)), col = sf.colors(7, categorical=TRUE, alpha = .5))", size: 7.3pt)

#figr("3.4", [左：三个重叠的正方形——如何识别三个正方形全部重叠的小方框？右：唯一且互不重叠的 n 元交集], "figures/fig_3_4.png", width: 96%)

类似地，可以通过构造差集 $\{s_1, s_2 - s_1, s_3 - s_2 - s_1, ...\}$，从集合 $\{s_1, s_2, s_3, ...\}$ 计算 n 元#emph[差集]。图 3.5 展示了原始集合（左）以及将其顺序反转后的集合（右），以说明这里的结果依赖于输入几何的顺序。同样，得到的几何互不重叠。

#codeblock("par(mar = rep(.1, 4), mfrow = c(1, 2)) \nxg <- st_geometry(x)\nplot(st_difference(xg), col = sf.colors(3, alpha = .5, categorical=TRUE))\nplot(st_difference(xg[3:1]), col = sf.colors(3, alpha = .5, categorical=TRUE))", size: 7.3pt)

#figr("3.5", [后续方框之间的差集：左为原始顺序；右为相反顺序], "figures/fig_3_5.png", width: 96%)

== 3.3　精度

几何操作（例如判断某个点是否在线上）在坐标用双精度浮点数（如 R 中使用的 8 字节双精度数）表示时可能会失败。一种常用的补救措施是在操作前限制坐标的精度。为此采用一个#emph[精度模型]；最常见的是选择因子 $p$，由原始坐标 $c$ 计算舍入后的坐标 $c'$：

$ c' = "round"(p dot c) \/ p $

这种舍入把坐标带到间距为 $1\/p$ 的规则格网点上，这对几何计算是有益的。当然，它也会影响面积和距离等所有计算，并可能把有效几何变成无效几何。哪种精度值最适合哪种应用，通常需要结合常识与反复试验。

== 3.4　覆盖：镶嵌与栅格

开放地理空间信息联盟将#emph[覆盖]定义为“一种要素，它作为函数，为其时空域内任意直接位置返回其值域中的值”（Baumann, Hirschorn, and Masó 2017）。具有#emph[函数]意味着对于每个时空“点”，即时空域中空间点与时间点的每种组合，我们都有一个值域中的#emph[单一]值。这对时空现象来说是非常常见的情形，可以举几个例子：

#glist([撇开边界争议不谈，在给定时刻，一个区域（定义域）中的每个点属于单一行政单元（值域）], [在任意给定时刻，一个区域（定义域）中的每个点具有某个#emph[土地覆盖类型]（值域）], [一个区域（定义域）中的每个点具有单一地表高程（值域），可以相对于给定的平均海平面表面进行量测], [三维空气体（定义域）中的每个时空点具有单一温度值（值域）])

这里需要提醒的是，由于观测或测量总是需要时间且占据空间，测量值总是某个时空体积上的平均值，因此值域变量很少能对真正零体积的“点”进行测量；不过在许多实际情况下，测量体积足够小，可以被视为“点”。对于像#emph[土地覆盖类型]这样的变量，需要选择体积，使得所区分的类型相对于测量的面积单位是有意义的。

在上述例子中，前两个的值域变量是#emph[分类]的，后两个的值域变量是#emph[连续]的。对于分类值域变量，如果大的连通区域具有常数值域，表示这些数据的一种有效方式是存储常数值区域的边界，例如国界。尽管这可以通过一组简单要素几何（多边形或多边形多部件）来完成（而且经常这样做），但它带来一些挑战：

#glist([很难保证这样一组简单要素多边形互不重叠，或者它们之间没有不想要的缝隙], [简单要素无法把两个相邻多边形边界#emph[上]的点唯一地分配给单个多边形，这与作为覆盖的解释相冲突])

=== 3.4.1　拓扑模型

一种保证多边形覆盖不会出现意外缝隙或重叠的数据模型是#emph[拓扑]模型，其例子见于 GRASS GIS 或 ArcGIS 等地理信息系统（GIS）。拓扑模型只存储多边形之间的边界一次，并记录边界两侧分别是哪个多边形区域。

从拓扑模型推导出每个常数值区域的（多）多边形集合是直接的；反过来，从一组多边形重建拓扑通常涉及设置误差阈值并处理缝隙或重叠。

=== 3.4.2　栅格镶嵌

镶嵌是通过多边形把空间（面积、体积）细分为更小元素。规则镶嵌使用规则多边形（三角形、正方形或六边形）进行细分。使用正方形的镶嵌常用于空间数据，称为#emph[栅格数据]。栅格数据把每个空间维度 $d$ 镶嵌为规则像元，由左闭右开区间 $d_i$ 构成：

$ d_i = d_0 + [i times delta, (i+1) times delta) $

其中 $d_0$ 是偏移量，$delta$ 是区间（像元）大小，像元索引 $i$ 是任意但连续的一组整数。对于 $y$ 轴（北向），$delta$ 常取负值，表示向南递增的栅格行号对应于向北递增的 $y$ 坐标。

在任意多边形镶嵌中，对于落在两个多边形共享边界上的点，点到多边形的分配是有歧义的；而在规则镶嵌中使用左闭“\[”和右开“)”区间消除了这种歧义。这意味着，对于 $y$ 坐标 $delta$ 为负、$x$ 坐标 $delta$ 为正的栅格，每个栅格像元只包含左上角点。由此产生的一个伪影如图 3.6 所示。

#codeblock("library(stars) |> suppressPackageStartupMessages()\npar(mar = rep(1, 4))\nls <- st_sf(a = 2, st_sfc(st_linestring(rbind(c(0.1, 0), c(1, .9)))))\ngrd <- st_as_stars(st_bbox(ls), nx = 10, ny = 10, xlim = c(0, 1.0), ylim = c(0, 1),\n   values = -1)\nr <- st_rasterize(ls, grd, options = \"ALL_TOUCHED=TRUE\")\nr[r == -1] <- NA\nplot(st_geometry(st_as_sf(grd)), border = 'orange', col = NA, \n     reset = FALSE, key.pos = NULL)\nplot(r, axes = FALSE, add = TRUE, breaks = \"equal\", main = NA) # ALL_TOUCHED=FALSE;\nplot(ls, add = TRUE, col = \"red\", lwd = 2)", size: 7.3pt)

#figr("3.6", [栅格化伪影：由于只有左上角属于栅格像元，只有接触红线且位于对角线以下的像元被栅格化], "figures/fig_3_6.png", width: 66%)

用左闭右开区间对时间维度进行镶嵌非常常见，它反映了 R 中 #strong[xts] 等时间序列软件所隐含的假设：时间戳表示时间区间的起点。不同模型可以组合：可以使用简单要素多边形对空间进行镶嵌，并与时间的规则镶嵌相结合，从而覆盖一个时空#emph[矢量数据立方体]。栅格与矢量数据立方体将在第 6 章讨论。

如上所述，除正方形像元之外，能对 $R^2$ 进行规则镶嵌的另外两种形状是三角形和六边形。在球面上还有几种更多，包括立方体、八面体、二十面体和十二面体。基于立方体构建的空间索引是 s2geometry；H3 库使用二十面体，并用（主要是）六边形对其进行加密。覆盖整个地球的镶嵌也称为#emph[离散全球格网]。

== 3.5　网络

空间网络通常由线性（`LINESTRING`）元素组成，但具有描述网络连贯性的进一步拓扑性质：

#glist([线串的起点和终点可以与其他线串的起点或终点相连，形成一组节点和边], [边可以是有向的，只允许单向连接（流动、运输）])

R 包包括 #strong[osmar]（Schlesinger and Eugster 2013）、#strong[stplanr]（Lovelace, Ellison, and Morgan 2022）和 #strong[sfnetworks]（van der Meer et al. 2022），提供构造网络对象并对其进行操作的功能，包括计算穿过网络的最短或最快路线。包 #strong[spatstat]（Baddeley, Turner, and Rubak 2022; Baddeley, Rubak, and Turner 2015）具有分析线性网络上点模式的基础设施（第 11 章）。Lovelace, Nowosad, and Muenchow（2019）第 12 章给出了使用网络的交通应用。

== 3.6　练习

以下练习尽可能使用 R。

#glist([给出二维（平面）空间中不能表示为简单要素几何的两个几何示例，并绘制它们。], [使用精度值 1、1e3、1e6 和 1e-2 重新计算坐标 10.542、0.01、45321.6789。], [描述一个需要 n 元交集的实际问题。], [如何创建对每个点都有一个闭合多边形的 Voronoi 图（图 3.3）？], [给出几何 `POINT Z (0 1 1)`、`LINESTRING Z (0 0 1,1 1 2)` 和 `POLYGON Z ((0 0 0,1 0 0,1 1 0,0 0 0))` 的一元度量 `dimension`。], [给出 `LINESTRING(0 0,1 0)` 与 `LINESTRING(0.5 0,0.5 1)` 之间的 DE-9IM 关系；解释各个字符。], [一组简单要素多边形能构成覆盖吗？如果能，在什么约束下？], [对于 R 包 #strong[sf] 附带的数据集中的 `nc` 各县，找出被四个县接触的点。], [如果 $y$ 坐标的 $delta$ 为正，图 3.6 会是什么样子？])
