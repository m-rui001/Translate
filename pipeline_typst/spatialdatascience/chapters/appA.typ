// sp-raster（自动装配；译文源：work/typst/spatialdatascience/translated/sp-raster.md）
#import "../template.typ": *

= 附录 A　较早的 R 空间包

== A.1　#strong[rgdal] 与 #strong[rgeos] 退役

接触 R 时间较长（特别是在 #strong[sf] 和 #strong[stars] 等包开发之前就已使用 R）的用户，可能更熟悉 #strong[maptools]、#strong[sp]、#strong[rgeos] 和 #strong[rgdal] 等较早的包。这些用户需要迁移现有代码和/或依赖这些包的现有 R 包。

包 #strong[maptools]、#strong[rgdal] 和 #strong[rgeos] 已于 2023 年退役。退役意味着维护停止，因此这些包已在 CRAN 上归档。R-Forge 上的源代码仓库将随 R-Forge 本身一起存续。退役的一个原因是其维护者已经退休；更重要的原因是它们的作用已被较新的包取代。我们没有寻找新的维护者，因为这些包的大部分代码随着 GEOS、GDAL 和 PROJ 库的发展而逐渐演变，包含大量过时的构造，令人望而生畏。

随着 #strong[rgeos] 和 #strong[rgdal] 的退役，包 #strong[sp] 原本到 #strong[rgdal] 和 #strong[rgeos] 的联系已由到包 #strong[sf] 的联系取代。例如，这涉及坐标参考系统标识符的验证，以及检查环是孔洞还是外环。选定的 #strong[maptools] 函数也被移入 #strong[sp]。

== A.2　sf 与 sp 的联系与差异

#strong[sf] 与 #strong[sp] 之间有许多差异。最值得注意的是，#strong[sp] 类是正式的 S4 类，而 #strong[sf] 使用（更）非正式的 S3 类层次结构。#strong[sf] 对象派生自 data.frame 或 tibble，因此更容易与现有 R 生态系统的大部分接口，特别是与 tidyverse 包家族。`sf` 对象把几何保存在列表列中，意味着几何#emph[总是]列表元素。包 #strong[sp] 使用数据结构要不严格得多；例如 `SpatialPoints` 或 `SpatialPixels` 的所有坐标保存在矩阵中，这对某些问题性能高得多，但用列表列无法做到。从 `sf` 对象 `x` 转换为其 #strong[sp] 等价物通过以下方式完成：

#codeblock("library(sp)\ny = as(x, \"Spatial\")", size: 7.3pt)

反向转换则通过以下方式完成：

#codeblock("x0 = st_as_sf(y)", size: 7.3pt)

这类转换有一些限制：

#glist([#strong[sp] 不区分 `LINESTRING` 与 `MULTILINESTRING` 几何，也不区分 `POLYGON` 与 `MULTIPOLYGON`。例如，`LINESTRING` 转换为 `sp` 后会作为 `MULTILINESTRING` 返回], [#strong[sp] 没有 `GEOMETRYCOLLECTION` 几何的表示，也没有几何类型#emph[不在]“七种基本类型”中的 `sf` 对象的表示（第 3.1.1 节）], [几何类型为 `GEOMETRY`、混合几何类型的 `sf` 或 `sfc` 对象不能转换为 `sp` 对象], [属性—几何关系属性在转换为 #strong[sp] 时丢失], [具有多个几何列表列的 `sf` 对象在转换为 #strong[sp] 时会丢失其次要列表列。])

== A.3　迁移代码与包

#strong[sf] 的 GitHub 网站 wiki 页面（https://github.com/r-spatial/sf/wiki/Migrating）包含 #strong[rgeos]、#strong[rgdal] 和 #strong[sp] 中的方法与函数以及相应的 #strong[sf] 方法或函数列表。这有助于转换现有代码或包。

迁移代码的一种简单方法是当仅使用 `rgdal::readOGR` 读取 `file` 时。作为替代，可以使用

#codeblock("x = as(sf::read_sf(\"file\"), \"Spatial\")", size: 7.3pt)

然而，如果使用了 `readOGR` 的可能参数，则需要更加小心。我们正在进行一项努力，把我们较早的书《Applied Spatial Data Analysis with R》（与 Virgilio Gómez-Rubio，Bivand, Pebesma, and Gómez-Rubio 2013）中的所有代码转换为完全无需 #strong[rgdal]、#strong[rgeos] 和 #strong[maptools] 即可运行，并在可能的地方无需 #strong[sp]。脚本见 https://github.com/rsbivand/sf\_asdar2ed。

== A.4　raster 与 terra 包

包 #strong[raster] 自 2010 年以来一直是使用 R 分析栅格数据的主力包，此后已发展为用于“地理数据分析与建模”的包（Hijmans 2023a），表明它用于各种空间数据。#strong[raster] 包对矢量数据使用 #strong[sp] 对象，并使用 #strong[terra] 读写 GDAL 库所支持格式的数据。其后继包 #strong[terra] 用于“空间数据分析”（Hijmans 2023b），“与 `raster` 包非常相似；但……能做更多，更易于使用，而且……更快”。#strong[terra] 包自带矢量数据类，但接受许多 #strong[sf] 对象，其限制与上面列出的转换到 #strong[sp] 的限制类似。#strong[terra] 包直接链接到 GDAL、GEOS 和 PROJ，因此不再需要其他包来做这些事。

来自 #strong[raster] 或 #strong[terra] 包的栅格地图或栅格栈可以使用 `st_as_stars()` 转换为 `stars` 对象。包 #strong[sf] 为 #strong[terra] 包的 `SpatVector` 对象提供了 `st_as_sf()` 方法。

Robert Hijmans 编写的在线书《Spatial Data Science with R and “terra”》（https://rspatial.org/terra）详细介绍了 #strong[terra] 的空间数据分析方法。包 #strong[sf] 和 #strong[stars] 以及本书讨论的其他若干 r-spatial 包位于 `r-spatial` GitHub 组织（注意 `r` 与 `spatial` 之间的连字符，Hijmans 的组织没有连字符），该组织有一个博客网站，包含指向本书的链接：https://r-spatial.org/book。

一方面 #strong[sf] 和 #strong[stars]，另一方面 #strong[terra]，有许多共同目标，但试图以略有不同的方式实现它们，强调数据分析、软件工程和社区管理的不同方面。尽管这可能使一些用户困惑，但我们相信这些差异丰富了 R 包生态系统，对用户有益，鼓励多样性和选择，并希望鼓励其他人继续在 R 中尝试解决空间数据问题的新想法，帮助扛起 R 空间的大旗。
