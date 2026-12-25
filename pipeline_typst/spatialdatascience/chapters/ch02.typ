// 02-Spaces（自动装配；译文源：work/typst/spatialdatascience/translated/02-Spaces.md）
#import "../template.typ": *

= 第 2 章　坐标

#blockquote[#emph[“数据不只是数字，而是带有背景的数字”]；“#emph[在数据分析中，背景赋予意义]”（Cobb and Moore 1997）]

在我们尝试理解点、线、多边形、覆盖和格网等几何之前，先回顾坐标系统是有益的，这样我们才能知道点的坐标究竟反映什么。对于空间数据，观测的位置由坐标来表征，而坐标定义在坐标系统中。可以使用不同的坐标系统，最重要的区别在于坐标是定义在参照正交轴的二维或三维空间上（笛卡尔坐标），还是使用距离和方向（极坐标、球面坐标和大地坐标）。除了观测位置，所有观测都与观测时间相关联，因此也简要讨论时间坐标系统。首先简要回顾#emph[量]，以了解单位和基准是什么。

== 2.1　量、单位、基准

VIM（《国际计量学词汇》，BIPM et al. 2012）将#emph[量]定义为“现象、物体或物质的属性，该属性具有可以用数字和参考表示的幅值”，其中“参考可以是计量单位、测量程序、参考物质，或它们的组合”。尽管人们可以争论是否所有数据都由量构成，但无需争论的是，恰当的数据处理要求数字（或符号）伴随着说明其含义的信息，特别是说明它们指代什么。

测量系统由基本量的#emph[基本单位]和导出量的#emph[导出单位]组成。例如，国际单位制（Bureau International des Poids et Mesures 2006）包含七个基本单位：长度（米，m）、质量（千克，kg）、时间（秒，s）、电流（安培，A）、热力学温度（开尔文，K）、物质的量（摩尔，mol）和发光强度（坎德拉，cd）。导出单位由基本单位的整数次幂的乘积构成；例如速度（$"m" thin "s"^(-1)$）、密度（$"kg" thin "m"^(-3)$）和面积（$"m"^2$）。

无量纲度量的特殊情况可以指单位相互抵消的情形（例如质量分数：kg/kg，或弧度表示的角度：m/m），也可以指对象或事件被计数的情形（如“5 个苹果”）。把角度加到苹果计数上没有意义；把 5 个苹果加到 3 个橙子上，如果结果被重新解释为上位类别（这里是#emph[水果块]），则可能是有意义的。许多数据变量的单位无法用 SI 基本单位或导出单位表示。Hand（2004）在计量单位的语境下讨论了许多这样的测量尺度，包括社会科学中用于度量智力等变量的尺度。

对于许多量而言，值的自然原点为零。这对数量成立，此时数量之间的差产生有意义的负值。对于位置和时间，差值有自然的零解释：距离和持续时间。绝对位置（位置）和时间需要一个固定的原点，我们才能有意义地度量其他绝对时空点：我们称之为#strong[基准]。对于空间，基准涉及不止一个维度。基准与计量单位（尺度）的组合是一个#emph[参考系统]。

现在我们来详细说明空间位置如何表示为大地坐标或笛卡尔坐标。接下来的几节将讨论时间和空间参考系统，以及如何在 R 中处理它们。

== 2.2　大地坐标

#codeblock("par(mar = rep(0,4))\nplot(3, 4, xlim = c(-6,6), ylim = c(-6,6), asp = 1)\naxis(1, pos = 0, at = 0:6)\naxis(2, pos = 0, at = -6:6)\nxd <- seq(-5, 5, by = .1)\nlines(xd, sqrt(25 - xd^2), col = 'grey')\nlines(xd, -sqrt(25 - xd^2), col = 'grey')\narrows(0, 0, 3, 4, col = 'red', length = .15, angle = 20)\ntext(1.5, 2.7, label = \"r\", col = 'red')\nxd <- seq(3/5, 1, by = .1)\nlines(xd, sqrt(1 - xd^2), col = 'red')\ntext(1.2, 0.5, label = parse(text = \"phi\"), col = 'red')\nlines(c(3,3), c(0,4), lty = 2, col = 'blue')\nlines(c(0,3), c(4,4), lty = 2, col = 'blue')\ntext(3.3, 0.3, label = \"x\", col = 'blue')\ntext(0.3, 4.3, label = \"y\", col = 'blue')", size: 7.3pt)

#figcetz("2.1", [二维极坐标（红色）与笛卡尔坐标（蓝色）], cetz_2_1(), width: 83%)

图 2.1 同时展示了二维情形下的极坐标和笛卡尔坐标。在笛卡尔坐标中，所示点为 $(x,y) = (3,4)$；在极坐标中为 $(r,phi) = (5, "arctan"(4/3))$，其中 $"arctan"(4/3)$ 约为 $0.93$ 弧度，即 $53 degree$。注意 $x$、$y$ 和 $r$ 都具有长度单位，而 $phi$ 是角度（无量纲的长度/长度比）。在笛卡尔坐标与极坐标之间来回转换是平凡的：

$ x = r thin "cos" phi, quad y = r thin "sin" phi, quad "and" $

$ r = sqrt(x^2 + y^2), quad phi = "atan2"(y, x) $

其中使用 $"atan2"$ 而不是 $"atan"(y/x)$，以正确处理所在的象限。

=== 2.2.1　球面或椭球坐标

在三维中，笛卡尔坐标表示为 $(x,y,z)$；球面坐标是极坐标的三维对应，可以表示为 $(r,lambda,phi)$，其中：

#glist([$r$ 是球体半径，], [$lambda$ 是经度，在 $(x,y)$ 平面内从正 $x$ 轴逆时针度量，以及], [$phi$ 是纬度，即向量与 $(x,y)$ 平面之间的夹角。])

图 2.2 展示了笛卡尔地心坐标与大地坐标。

#codeblock("library(sf) |> suppressPackageStartupMessages()\ne <- cbind(-90:90,0) # equator\nf1 <- rbind(cbind(0, -90:90)) # 0/antimerid.\nf2 <- rbind(cbind(90, -90:90), cbind(270, 90:-90))# +/- 90\neq <- st_sfc(st_linestring(e), st_linestring(f1), st_linestring(f2), crs='OGC:CRS84')\n\ngeoc <- st_transform(eq, \"+proj=geocent\")\ncc <- rbind(geoc[[1]], NA, geoc[[2]], NA, geoc[[3]])\nfrom3d <- function(x, offset, maxz, minz) {\n    x = x[,c(2,3,1)] + offset # move to y right, x up, z backw\n    x[,2] = x[,2] - maxz      # shift y to left\n    d = maxz\n    z = x[,3] - minz + offset\n    x[,1] = x[,1] * (d/z)\n    x[,2] = x[,2] * (d/z)\n    x[,1:2]\n}\nmaxz <- max(cc[,3], na.rm = TRUE)\nminz <- min(cc[,3], na.rm = TRUE)\noffset <- 3e7\ncirc <- from3d(cc, offset, maxz, minz)\nmx <- max(cc, na.rm = TRUE) * 1.1\nx <- rbind(c(0, 0, 0), c(mx, 0, 0))\ny <- rbind(c(0, 0, 0), c(0, mx, 0))\nz <- rbind(c(0, 0, 0), c(0, 0, mx))\nll <- rbind(x, NA, y, NA, z)\nl0 <-  from3d(ll, offset, maxz, minz)\nmx <- max(cc, na.rm = TRUE) * 1.2\nx <- rbind(c(0, 0, 0), c(mx, 0, 0))\ny <- rbind(c(0, 0, 0), c(0, mx, 0))\nz <- rbind(c(0, 0, 0), c(0, 0, mx))\nll <- rbind(x, NA, y, NA, z)\nl <-  from3d(ll, offset, maxz, minz)\n\npar(mfrow = c(1, 2))\npar(mar = rep(0,4))\nplot.new()\nplot.window(xlim = c(min(circ[,1],na.rm = TRUE), 3607103*1.02), \n                        ylim = c(min(circ[,2],na.rm = TRUE), 2873898*1.1), asp = 1)\nlines(circ)\nlines(l0)\ntext(l[c(2,5,8),], labels = c(\"x\", \"y\", \"z\"), col = 'red')\n# add POINT(60 47)\np <- st_as_sfc(\"POINT(60 47)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np <- p[[1]]\npts <- rbind(c(0,0,0), c(p[1],0,0), c(p[1],p[2],0), c(p[1],p[2],p[2]))\nptsl <- from3d(pts, offset, maxz, minz)\nlines(ptsl, col = 'blue', lty = 2, lwd = 2)\npoints(ptsl[4,1], ptsl[4,2], col = 'blue', cex = 1, pch = 16)\n\nplot.new()\nplot.window(xlim = c(min(circ[,1],na.rm = TRUE), 3607103*1.02), \n                        ylim = c(min(circ[,2],na.rm = TRUE), 2873898*1.1), asp = 1)\nlines(circ)\n\np <- st_as_sfc(\"POINT(60 47)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np <- p[[1]]\npts <- rbind(c(0,0,0), c(p[1],p[2],p[3]))\npt <-  from3d(pts, offset, maxz, minz)\nlines(pt)\npoints(pt[2,1], pt[2,2], col = 'blue', cex = 1, pch = 16)\n\np0 <- st_as_sfc(\"POINT(60 0)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np0 <- p0[[1]]\npts <- rbind(c(0,0,0), c(p0[1],p0[2],p0[3]))\npt <-  from3d(pts, offset, maxz, minz)\nlines(pt)\n\np0 <- st_as_sfc(\"POINT(0 0)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np0 <- p0[[1]]\npts <- rbind(c(0,0,0), c(p0[1],p0[2],p0[3]))\npt <-  from3d(pts, offset, maxz, minz)\nlines(pt)\n\np0 <- st_as_sfc(\"POINT(0 90)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np0 <- p0[[1]]\npts <- rbind(c(0,0,0), c(p0[1],p0[2],p0[3]))\npt <-  from3d(pts, offset, maxz, minz)\nlines(pt, lty = 2)\n\np0 <- st_as_sfc(\"POINT(90 0)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np0 <- p0[[1]]\npts <- rbind(c(0,0,0), c(p0[1],p0[2],p0[3]))\npt <-  from3d(pts, offset, maxz, minz)\nlines(pt, lty = 2)\n\nf1 <- rbind(cbind(0:60, 0))\narc <- st_sfc(st_linestring(f1), crs='OGC:CRS84')\ngeoc <- st_transform(arc, \"+proj=geocent\")\ncc <- rbind(geoc[[1]])\ncirc <- from3d(cc, offset, maxz, minz)\nlines(circ, col = 'red', lwd = 2, lty = 2)\n\nf1 <- rbind(cbind(60, 0:47))\narc <- st_sfc(st_linestring(f1), crs='OGC:CRS84')\ngeoc <- st_transform(arc, \"+proj=geocent\")\ncc <- rbind(geoc[[1]])\ncirc <- from3d(cc, offset, maxz, minz)\nlines(circ, col = 'blue', lwd = 2, lty = 2)\n\ntext(pt[1,1]+100000, pt[1,2]+50000, labels = expression(phi), col = 'blue') # lat\ntext(pt[1,1]+20000, pt[1,2]-50000, labels = expression(lambda), col = 'red') # lng", size: 7.3pt)

#figr("2.2", [笛卡尔地心坐标（左）度量三个距离；大地坐标（右）度量两个角度，以及可能的椭球高], "figures/fig_2_2.svg", width: 90%)

$lambda$ 通常在 $-180 degree$ 到 $180 degree$ 之间变化（或者从 $0 degree$ 到 $360 degree$），$phi$ 从 $-90 degree$ 到 $90 degree$。当我们只关心给定半径的球面#emph[上]的点时，可以去掉 $r$：现在 $(lambda,phi)$ 就足以确定任意一点。

应当注意，这只是一个定义；例如也可以选择度量极角，即向量与 $z$ 轴之间的夹角，而不是纬度。长期以来也有把点记为 $(phi,lambda)$ 的传统，但在本书中我们将坚持使用经度—纬度，即 $(lambda,phi)$。图 2.2 中所示的点具有以度为单位的角度值 $(lambda,phi)$（或椭球坐标）：

#codeblock("p <- st_as_sfc(\"POINT(60 47)\", crs = 'OGC:CRS84')\np[[1]]", size: 7.3pt)

#outblock("# POINT (60 47)")

以及以米为单位的地心坐标：

#codeblock("p <- st_as_sfc(\"POINT(60 47)\", crs = 'OGC:CRS84') |> st_transform(\"+proj=geocent\")\np[[1]]", size: 7.3pt)

#outblock("# POINT Z (2178844 3773868 4641765)")

对于椭圆上的点，角度有两种表达方式（图 2.3）：从椭圆中心度量（$psi$），或垂直于目标点处椭圆切线度量（$phi$）。

#codeblock("par(mar = rep(0,4))\nx <- 4\ny <- 5/8 * sqrt(48)\nplot(x, y, xlim = c(-6,6), ylim = c(-8,8), asp = 1)\naxis(1, pos = 0, at = 0:9)\naxis(2, pos = 0, at = -5:5)\nxd <- seq(-8, 8, by = .1)\nlines(xd, 5/8 * sqrt(64 - xd^2), col = 'grey')\nlines(xd, 5/8 * -sqrt(64 - xd^2), col = 'grey')\narrows(0, 0, x, y, col = 'red', length = .15, angle = 20)\nb <- (x * 25) / (-y * 64)\na <- y - x * b\nabline(a, b, col = 'grey')\nb <- -1/b\nx0 <- x - y / b\narrows(x0, 0, x, y, col = 'blue', length = .15, angle = 20)\ntext(1.2, 0.5, label = parse(text = \"psi\"), col = 'red')\ntext(3, 0.5, label = parse(text = \"phi\"), col = 'blue')", size: 7.3pt)

#figcetz("2.3", [椭圆上的角度：大地纬度（蓝色）与地心纬度（红色）], cetz_2_3(), width: 83%)

地球最常用的参数模型是#emph[旋转椭球]，即具有两个相等半轴的椭球（Iliffe and Lott 2008）。实际上，它是一个扁球体：两极之间的距离比赤道上两个相对点之间的距离略小（约 0.33%）。在这一模型下，经度总是沿圆度量（如图 2.2），纬度沿椭圆度量（如图 2.3）。如果把图 2.3 看作穿过两极的地球横截面，则#emph[大地]纬度 $phi$ 是在没有进一步说明时使用的纬度；纬度 $psi$ 称为#emph[地心纬度]。

我们可以把#emph[高程]或海拔加到经度和纬度上，以定义位于椭球之上或之下的点，从而再次得到一个三维空间。定义高程时，需要选择：

#glist([零高程在哪里：在椭球面上，还是相对于近似平均海平面的表面（大地水准面）？], [哪个方向为正，以及], [哪个方向是“正上方”：垂直于椭球表面，还是沿重力方向、垂直于大地水准面？])

所有这些选择都可能重要，取决于应用领域和所需的测量精度。

地球的形状并不是完美的椭球。因此，人们使用若干具有不同形状参数并以不同方式附着于地球的椭球。这样的椭球称为#emph[基准]，将在第 2.3 节连同#emph[坐标参考系统]一起简要讨论。

=== 2.2.2　投影坐标、距离

由于纸质地图和计算机屏幕比地球仪丰富且实用得多，当我们查看空间数据时，看到的是#emph[投影]后的数据：绘制在平面二维表面上。计算二维空间中的位置意味着我们使用#emph[投影]坐标。投影大地坐标意味着形状、方向、面积甚至三者全部会发生畸变（Iliffe and Lott 2008）。

笛卡尔坐标中两点 $p_i$ 与 $p_j$ 之间的距离按欧氏距离计算；在二维中为

$ d_(i j) = sqrt((x_i - x_j)^2 + (y_i - y_j)^2) $

其中 $p_i = (x_i, y_i)$；在三维中为

$ d_(i j) = sqrt((x_i - x_j)^2 + (y_i - y_j)^2 + (z_i - z_j)^2) $

其中 $p_i = (x_i, y_i, z_i)$。这些距离表示两点 $i$ 和 $j$ 之间#emph[直线]的长度。

对于圆上的两点 $c_1 = (r, phi_1)$ 和 $c_2 = (r, phi_2)$，两点间弧长为

$ s_(i j) = r |phi_1 - phi_2| = r theta $

其中 $theta$ 是 $phi_1$ 与 $phi_2$ 之间的夹角（弧度）。对于非常小的 $theta$，有 $s_(i j) approx d_(i j)$，因为小弧段近似为直线。

对于半径为 $r'$ 的球面上的两点 $p_1 = (lambda_1, phi_1)$ 和 $p_2 = (lambda_2, phi_2)$，#emph[大圆距离]是过 $p_1$、$p_2$ 且以球心为圆心的圆上 $p_1$ 与 $p_2$ 之间的弧长，由 $s_(12) = r theta_(12)$ 给出，其中

$ theta_(12) = arccos(sin phi_1 dot sin phi_2 + cos phi_1 dot cos phi_2 dot cos(|lambda_1 - lambda_2|)) $

是 $p_1$ 与 $p_2$ 之间的夹角（弧度）。

球体上两点之间的弧长距离计算更为复杂；Karney（2013）对此进行了很好的讨论，并解释了 GeographicLib（PROJ 的一部分）中实现的方法。

为了说明这些距离度量确实给出不同的值，我们计算了柏林—巴黎之间的距离。这里 `gc_` 指椭球与球面上的大圆距离，`str_` 指直线距离，即在 WGS84 椭球与球面上关联的笛卡尔地心坐标之间的欧氏距离：

#codeblock("pts <- st_sfc(st_point(c(13.4050, 52.5200)), st_point(c(2.3522, 48.8566)), crs = 'OGC:CRS84')\ns2_orig <- sf_use_s2(FALSE)\nd1 <- c(gc_ellipse = st_distance(pts)[1,2])\nsf_use_s2(TRUE)\n# or, without using s2, use st_distance(st_transform(pts, \"+proj=cart +ellps=sphere\"))\nd2 <- c(gc_sphere = st_distance(pts)[1,2])\np <- st_transform(pts, \"+proj=cart +ellps=WGS84\")\nd3 <- c(str_ellipse = units::set_units(sqrt(sum(apply(do.call(cbind, p), 1, diff)^2)), m))\np2 <- st_transform(pts, \"+proj=cart +ellps=sphere\")\nd4 <- c(str_sphere = units::set_units(sqrt(sum(apply(do.call(cbind, p2), 1, diff)^2)), m))\nres <- c(d1, d3, d2, d4) # note order\n# print as km, re-add names:\nsf_use_s2(s2_orig) # back to what it was before changing\nres |> units::set_units(km) |> setNames(names(res)) |> print(digits = 5)", size: 7.0pt)

#outblock("# Units: [km]\n#  gc_ellipse str_ellipse   gc_sphere  str_sphere \n#      879.70      879.00      877.46      876.77")

=== 2.2.3　有界空间与无界空间

二维和三维欧氏空间（$R^2$ 和 $R^3$）是无界的。空间中的每条线都有无限长度，面积或体积没有自然上限。相比之下，定义在圆（$S^1$）或球面（$S^2$）上的空间定义了一个有界集合：虽然可能有无限多个点，但圆的长度和面积，以及球体的半径、面积和体积都是有界的。

这听起来可能微不足道，但在处理空间数据时会带来一些有趣的挑战。$R^2$ 上的多边形明确地具有内部和外部。在球面 $S^2$ 上，任何多边形都把球面分成两部分，哪一部分算内部、哪一部分算外部是有歧义的，需要由遍历方向来定义。第 4 章将进一步讨论在 $S^2$ 上处理几何的后果。

== 2.3　坐标参考系统

我们遵循 Lott（2015）来定义以下概念（斜体表示原文直引）：

#glist([#strong[坐标系统]是#emph[一组数学规则，用于规定如何将坐标赋予点]；], [#strong[基准]是#emph[定义坐标系统原点位置、尺度和方向的一个参数或一组参数]；], [#strong[大地基准]是#emph[描述二维或三维坐标系统与地球之间关系的基准]；以及], [#strong[坐标参考系统]是#emph[通过基准与物体相关联的坐标系统；对于大地基准和垂向基准，该物体就是地球]。])

Iliffe and Lott（2008）对这些概念作了进一步解释。

地球并不遵循规则形状。地球的地形当然变化很大，但平均海平面处等重力形成的表面——大地水准面——也是不规则的。一种常用的、拟合大地水准面的模型是旋转椭球，即具有两个相同短轴的椭球。将这样的椭球拟合到地球就得到一个基准。然而，将其拟合到不同区域，或基于不同的参考点集合，会得到不同的拟合，从而得到不同的基准：例如，基准可以固定于特定构造板块（如 1989 年欧洲地面参考系统 ETRS89），其他基准可以在全球范围拟合（如 WGS84）。更局部的拟合会带来更小的近似误差。

上述定义意味着，以经纬度表示的坐标只有在给出其关联的基准时，才具有意义并且能够被明确解释为地球坐标。

注意，对于投影数据，#emph[曾经]被投影的数据与一个参考椭球（基准）相关联。在#emph[不]改变基准的情况下从一种投影转换到另一种投影称为#emph[坐标转换]，并经过与所涉及基准关联的大地坐标。该过程是无损且可逆的：与#emph[转换]相关的参数和方程不是经验性的。在新基准中重新计算坐标称为#emph[坐标变换]，并且是近似的：因为基准是模型拟合的结果，基准之间的变换也是拟合得到的模型；涉及的方程是经验性的，而且可能存在多条基于不同模型拟合、具有不同精度的变换路径。

板块构造意味着，在一个全球基准中，固定物体的坐标可能随时间变化，而且从一个基准到另一个基准的变换可能依赖于时间。地震是造成更局部、更突然坐标变化的原因。局部基准可以固定于构造板块（如 ETRS89），也可以是动态的。

== 2.4　PROJ 与制图精度

活跃在开源地理空间软件领域的在世者中，很少有人记得 PROJ 之前的时代。PROJ（Evenden 1990）始于 20 世纪 70 年代的一个 Fortran 项目，1985 年作为用于地图投影的 C 库发布。它附带用于正投影和反投影的命令行工具，并可以链接到软件中，使其直接支持（重）投影。最初，基准被认为是隐含的，不允许进行基准变换。

21 世纪初，PROJ 因其从未改变的主版本号而被称为 PROJ.4。受 GPS 兴起等因素的推动，对基准变换的需求增加，PROJ.4 增加了初步的基准支持。坐标参考系统的 PROJ 定义如下所示：

`+proj=utm +zone=33 +datum=WGS84 +units=m +no_defs`

其中#emph[键]=#emph[值]对以 `+` 开头，并以空格分隔。这种形式被称为“PROJ.4 字符串”，因为 PROJ 项目几十年来一直停留在 4.x 版本。其他基准会带有如下字段：

`+ellps=bessel +towgs84=565.4,50.3,465.6,-0.399,0.344,-1.877,4.072`

这表示另一个椭球，以及从该椭球变换到 WGS84（“1984 年世界大地坐标系统”全球基准，曾因 GPS 而普及）的七（或三）个参数，实际上是以相对于 WGS84 的变换来定义基准。

伴随 PROJ.4 而来的是一组包含已知（已注册）投影的数据库，其中最著名的是欧洲石油调查组织（EPSG）注册表。国家测绘机构会提供（并随时间更新）其对国家坐标参考系统的 `+towgs84` 参数的最佳估计，并通过 EPSG 注册表分发，而 EPSG 注册表是 PROJ 发行版的一部分。对于某些变换，#emph[基准格网]可作为 PROJ.4 的一部分获取和分发：这样的格网是栅格地图，为每个位置提供特定基准变换中经度、纬度或高程偏移的预计算值。

在 PROJ.4 中，每个坐标变换都必须经过与 WGS84 之间的转换；即使重新投影与 WGS84 不同基准关联的数据，也必须经过与 WGS84 之间的变换。对于不太小的区域，高达 100 m 的相关误差对于制图目的是可接受的，但有些应用需要更高精度的变换，例如精准农业、无人机飞行规划或目标跟踪。

2018 年，在成功的“GDAL 坐标系统谷仓搭建”（GDAL Coordinate System Barn Raising）倡议之后，许多从开源地理空间软件栈中获益的公司支持在 PROJ 中开发更现代、成熟的坐标变换系统。几年间，PROJ.4 经历了版本 5、6、7、8 和 9 的演进，并因此更名为 PROJ（或 PR$phi$J）。

最显著的变化包括：

#glist([尽管 PROJ.4 字符串仍可用于初始化某些坐标参考系统，但它们已不足以表示所有坐标参考系统；一种新格式 WKT-2（下一节描述）取代了它], [放弃了以 WGS84 作为枢纽基准：坐标变换不再需要经过某个特定基准], [从 CRS A 到 CRS B 可以使用多条转换或变换路径（所谓管线），并可与相关精度一起报告；PROJ 默认使用最精确的一条，但用户也可以控制], [变换管线可以串联任意数量的基本变换操作，包括交换坐标轴和单位变换], [基准格网（现在#emph[多]得多）不再随库分发，而是可从内容分发网络（CDN）访问；PROJ 允许启用或禁用对这些格网的网络访问，并且只下载实际需要的格网部分，存储在用户机器上的缓存中以备将来使用], [坐标变换获得对历元、时变变换的支持（因此支持四维坐标，包括源时间和目标时间）], [已注册坐标参考系统的文件集合在 SQLite 数据库中管理], [不再总是按（经度，纬度）处理坐标轴顺序；当权威机构另有定义时，现在会遵照执行（但见第 2.5 节和第 7.7.6 节）])

所有这些点听起来都是巨大的改进，变换精度可以低于 1 米。有趣的一点是最后一条：许多年来我们可以安全地假定，具有大地坐标的空间数据采用（经度，纬度）的坐标轴顺序，但现在不再如此。我们将在第 7.7.6 节看到如何处理这一点。

#codeblock("library(stars)\nlibrary(rnaturalearth)\nlibrary(dplyr) |> suppressPackageStartupMessages()\ncountries110 |> \n    st_as_sf() |>\n    filter(ADMIN == \"United Kingdom\") |>\n    st_geometry() -> uk\nfilename = \"data/uk_os_OSTN15_NTv2_OSGBtoETRS.tif\"\nr <- if (file.exists(filename)) {\n    r <- read_stars(filename)\n  } else {\n    read_stars(\"/vsicurl/https://cdn.proj.org/uk_os_OSTN15_NTv2_OSGBtoETRS.tif\")\n  }\nhook <- function() {\n        plot(uk, border = \"orange\", col = NA, add = TRUE)\n}\nplot(r[,,,1:2], axes = TRUE, hook = hook, key.pos = 4)", size: 7.3pt)

#figr("2.4", [英国水平基准格网，从 OSGB 1936 基准（EPSG:4277）到 ETRS89 基准（EPSG:4258）；单位为角秒], "figures/fig_2_4.png", width: 74%)

#codeblock("filename = \"data/uk_os_OSGM15_GB.tif\"\nh <- if (file.exists(filename)) {\n    read_stars(filename)\n  } else {\n    read_stars(\"/vsicurl/https://cdn.proj.org/uk_os_OSGM15_GB.tif\")\n  } \nplot(h, axes = TRUE, reset = FALSE)\nplot(uk, border = \"orange\", col = NA, add = TRUE)", size: 7.3pt)

#figr("2.5", [英国垂向基准格网，从 ETRS89（EPSG:4937）到 ODN 高程（EPSG:5701），单位为 m], "figures/fig_2_5.svg", width: 83%)

从 cdn.proj.org 下载的水平基准格网示例见图 2.4，垂向基准格网示例见图 2.5。基准格网可能带有逐像元的精度值。

== 2.5　WKT-2

Lott（2015）描述了一种使用#emph[众所周知的文本]（well-known text）编码坐标参考系统及其间变换的标准；该标准（和格式）被非正式地称为 WKT-2。如上所述，GDAL 和 PROJ 完全支持这一编码。CRS `EPSG:4326` 的一个 WKT-2 示例是：

#codeblock("GEOGCRS[\"WGS 84\",\nENSEMBLE[\"World Geodetic System 1984 ensemble\",\nMEMBER[\"World Geodetic System 1984 (Transit)\"],\nMEMBER[\"World Geodetic System 1984 (G730)\"],\nMEMBER[\"World Geodetic System 1984 (G873)\"],\nMEMBER[\"World Geodetic System 1984 (G1150)\"],\nMEMBER[\"World Geodetic System 1984 (G1674)\"],\nMEMBER[\"World Geodetic System 1984 (G1762)\"],\nMEMBER[\"World Geodetic System 1984 (G2139)\"],\nELLIPSOID[\"WGS 84\",6378137,298.257223563,\nLENGTHUNIT[\"metre\",1]],\nENSEMBLEACCURACY[2.0]],\nPRIMEM[\"Greenwich\",0,\nANGLEUNIT[\"degree\",0.0174532925199433]],\nCS[ellipsoidal,2],\nAXIS[\"geodetic latitude (Lat)\",north,\nORDER[1],\nANGLEUNIT[\"degree\",0.0174532925199433]],\nAXIS[\"geodetic longitude (Lon)\",east,\nORDER[2],\nANGLEUNIT[\"degree\",0.0174532925199433]],\nUSAGE[\nSCOPE[\"Horizontal component of 3D system.\"],\nAREA[\"World.\"],\nBBOX[-90,-180,90,180]],\nID[\"EPSG\",4326]]", size: 7.3pt)

这展示了一个坐标轴顺序为#emph[纬度、经度]的坐标系统，尽管在大多数实际情况下使用的坐标轴顺序是#emph[经度、纬度]。所列的 WGS84 椭球#emph[集合]表示其随时间的各种更新。某个数据集应使用该集合中的#emph[哪一个]成员存在歧义，这会导致数米的不确定性。坐标参考系统 `OGC:CRS84` 消除了坐标轴顺序的歧义，并明确声明其为 `longitude, latitude`，对于使用该坐标轴顺序的 WGS84 数据集，它是推荐的替代方案。它并没有消除基准集合问题。

Bivand（2020）在 Knudsen and Evers（2017）以及 Evers and Knudsen（2017）工作的基础上，给出了关于 PROJ 历史及近期变化的较长介绍。

== 2.6　练习

尝试用 R 解决以下练习（不加载包）；在适当的地方尽量使用函数：

#glist([列出三个没有自然零原点的#emph[地理]度量：纬度、经度、高程], [将 $(x,y)$ 点 $(10,2)$、$(-10,-2)$、$(10,-2)$ 和 $(0,10)$ 转换为极坐标], [将极坐标 $(r,phi)$ 点 $(10, 45 degree)$、$(0, 100 degree)$ 和 $(5, 359 degree)$ 转换为笛卡尔坐标], [假设地球是半径为 6371 km 的球体，对 $(lambda,phi)$ 点计算 $(10,10)$ 与 $(11,10)$、$(10,80)$ 与 $(11,80)$、$(10,10)$ 与 $(10,11)$、以及 $(10,80)$ 与 $(10,81)$ 之间的大圆距离（单位为度）。距离单位是什么？])
