#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(11, "空间数据", "Spatial Data")

前面所有章节处理的都是社会科学中最常见的数据格式：表。这些表通常包含数字和文本。我们讨论了如何把表存入文件、在 R 中读取和处理它们，或使用关系数据库操作分布在多张表中的数据。然而对某些应用，我们需要超越这个简单模型。有些特殊类型的数据是表格数据模型无法胜任的。本书这一部分考察其中三种。本章介绍空间数据，即带有地理坐标的观测。换言之，对空间数据而言，每条观测都指定了地球上的特定位置。后续章节将讨论作为数据的文本，最后是应用性的网络数据一章。

== 什么是空间数据？

空间数据与地理信息系统（GIS）世界紧密相关，GIS 是收集、处理和分析带空间坐标数据的软件。空间数据有两大类型：矢量数据和栅格数据。本章只讨论前者。你可以把矢量数据集视为类似迄今所用表格的数据表，只是每一行都附有某种地理信息。看看图 11.1 的例子：右边是一张标准表，包含城市信息，这与我们迄今使用的数据模型类型相同。

#fig-box("11.1", fig-spatial-fig1(), [带有城市信息的表（右），每个城市关联一个空间坐标（左）。])

然而在矢量 GIS 数据集中，这种表格信息（称为“属性表”）会附加空间坐标。如例子所示，表中每个城市对应地图上的一个点（左侧），表示相应城市在地理空间中的位置。因此矢量数据集与标准表密切相关，唯一区别是存在一种带地理信息的新列类型。该列包含我们通常所说的给定条目的*几何*（geometry）。在上面的例子中，几何只是一个二维点，即一对 (x, y) 坐标。不过 GIS 系统也允许更复杂的几何类型。图 11.2 展示了一条线几何，可用于表示例如河流或道路。最后，多边形几何用于表示封闭区域，如湖泊或国家边界。线是一系列 (x, y) 点，多边形则是一条闭合的线。

#fig-box("11.2", fig-vector-types(), [不同类型的矢量数据。])

我们无法深入讨论的一个问题是：如何从三维表面（地球）得到二维地图，因此这里只传达一些基本直觉。有两种基本方法。第一种是为（大致球形的）地球表面定义坐标系（见图 11.3 左）。这就是使用经度和纬度坐标时所做的：赤道纬度为 0，赤道以北（以南）的位置纬度为正值（负值），都以弧度坐标衡量。经度 0 定义为穿过格林尼治，向东移动经度增加，同样以弧度坐标衡量。这样，地球上的每个点都可以由经度（x）和纬度（y）值唯一标识，这称为地理坐标系。重要的是，我们需要小心在这个坐标系中能做什么、不能做什么。例如，距离计算可能很棘手，因为球面上按弧度坐标的距离不能像平面那样计算。

把地球三维表面变成二维地图的第二种方法是*投影*（见图 11.3 右）。投影本质上是把地球上的点映射到地图上相应点的指令。有许多不同方式，其中一些为特定目的设计（例如能正确计算点之间的距离，从而避免地理坐标系那样的问题）。不同投影的特性在这里不重要，但你需要记住，地理数据集的坐标系和投影是处理空间数据时须知道的重要参数。某些空间数据操作（例如测量多边形面积）只有在合适的投影下进行才能产生有效结果。如果想深入了解这个话题，我强烈推荐博尔德大学的“地球数据分析”在线课程，其中有一整章关于空间坐标系（Wasser, 2020）。

#fig-box("11.3", fig-coordsys(), [空间数据的坐标系：左为在球面上使用弧度坐标的地理（未投影）坐标系，右为投影坐标系。])

GIS 软件专为处理空间数据而设计——允许你读取、修改、分析或可视化它。可用的 GIS 系统有很多：ArcGIS 是最广泛使用的商业系统之一。如果想试用开源 GIS，我推荐 QGIS，可在 https://www.qgis.org/ 免费获取，适用于所有主流操作系统。本章不依赖专门的 GIS 软件，而是使用本书前面部分介绍的工具的扩展：R 统计软件实际上可以变成处理和分

析空间数据的强大工具。此外 PostgreSQL 有一个名为 PostGIS 的空间扩展，使我们能在 SQL 中执行空间操作，同时结合关系数据库已有的全部优势。不过在讨论用 R 和 PostGIS 管理空间数据之前，先简要介绍本章使用的应用例子。

== 应用：波斯尼亚内战中的暴力模式

本章的实践练习考察关于波斯尼亚内战（1992–1995）暴力事件的数据集。南斯拉夫联邦解体伴随着三大人口群体之间暴力的爆发。大部分暴力发生在（现已独立的）波斯尼亚和黑塞哥维那共和国，本章聚焦于此。具体来说，我们分析波斯尼亚暴力在空间上的分布，以识别哪里最严重。虽然不做完整的解释性分析来研究暴力的驱动因素，但这里介绍的方法通常适用于任何涉及空间数据的统计分析。

我们使用来自“地理参照事件数据集”（GED）的暴力事件数据，由乌普萨拉冲突数据项目收集和维护（Sundberg and Melander, 2013; Högbladh, 2019）。GED 属于与政治暴力相关的一系列数据集，当前版本的数据及大量附加文档和信息可在其网站上找到。GED 是事件数据集，意味着它提供个别事件层面的信息。对 GED 而言，每个事件是冲突双方之间的一次暴力、致命的对抗。数据集记录事件日期、涉及的行为者、伤亡人数以及若干附加变量。下面是数据集中一条（精简的）条目：

#code-block("id      side_a       side_b    source_article  date_start  longitude  latitude
200416  Gvt. of BH   Civilians BBC Monit.      1993-10-26  17.28      44.55")

每个事件有一个 `id`，并标识事件参与者（`side_a` 和 `side_b`）。上面的例子记录了一次由政府军对平民实施的暴力事件，信息来自 BBC Monitoring 的一篇文章（`source_article`）。事件发生在 1993 年 10 月 26 日，位置为给出的地理坐标（经度和纬度）。从后两个坐标可见，GED 的每条记录对应地图上的一个点，因此在下面的应用中可以把整个集合当作 GIS 矢量数据集处理。

为考察暴力的空间模式，我们使用波斯尼亚战前的行政区划。最小的行政单位是市镇（opština），波斯尼亚有 109 个（首都萨拉热窝分为五个市镇）。本练习的目标是计算战争期间每个市镇的暴力水平。用行政区划作为空间观测单位只是开展空间分析的一种方式。虽然这里不这样做，但你可以用这种方法把要解释的结果（本例中是暴力）与在行政区划层面测量的特定社会人口变量（例如市镇的族群构成，Weidmann, 2011）联系起来。空间分析的替代方法包括使用人工网格单元作为观测单位（Tollefsen et al., 2012），或完全不使用固定空间单元，如点过程模型（Warren, 2015）。

因此，下面分析的任务是把暴力事件（点）的矢量数据集与波斯尼亚市镇（用多边形表示）的数据集结合起来。我们通过识别发生在某个市镇内的暴力事件来做这件事。换言之，利用事件和市镇的空间坐标相互链接。在 GIS 世界中这称为“叠加”（overlay）操作，也可以称为“空间”连接——基于空间关系（本例中是点位于多边形内）连接数据。下一节先用 R 及一些扩展包处理空间数据，然后介绍作为替代工作流的 PostGIS 空间数据库。

== 在 R 中读取与可视化空间数据

虽然大多数空间数据通常在专门的 GIS 系统中处理，但由于新扩展库的发展，R 本身已成长为一个强大而多才多艺的 GIS。本节使用 R 的简单要素（sf）库，一个相对较新的通用矢量数据库。术语“要素”（feature）在 GIS 世界中常指现实世界物体（如房屋或湖泊）的计算表示。`sf` 是 R 空间库的最新成员，很可能取代 `sp` 包等旧库。一如既往，要使用该包的功能，须先加载它：

#code-block("library(sf)")

如上所述，矢量数据集本质上是数据表，多了一种新列类型，包含相应记录的空间表示。该列称为其几何，几何可以是点、线或多边形。`sf` 包完全遵循这一方法：它使用 R 的标准数据框，但为几何添加了新的列类型。因此，`sf` 中的空间数据集就是一张有特定空间信息列的常规表。让我们看看如何在 R 中创建这样的表。首先载入 GED 的暴力事件数据，该数据集是常规 CSV 文件：

#code-block("events <- read.csv(file.path(\"ch11\", \"ged.csv\"))")

为便于跟随下面的练习，我从数据集中删除了许多列。与原始版本相比，精简数据集只包含波斯尼亚的事件，且只包含确切位置已知的事件。此外，数据集只保留有限的一组列，即每个事件的唯一 ID、发生日期、事件位置（存在 `longitude` 和 `latitude` 列中）以及伤亡人数（GED 提供的最佳估计）：

#code-block("summary(events)
id date_start latitude longitude best
Min. :199077 Length:1136 Min. :42.71 Min. :15.78 Min. : 0.00
1st Qu.:199690 Class:character 1st Qu.:43.85 1st Qu.:18.10 1st Qu.: 1.00
Median :200136 Mode:character Median :43.85 Median :18.38 Median : 3.00
Mean :200106 Mean :44.11 Mean :18.16 Mean : 17.29
3rd Qu.:200503 3rd Qu.:44.54 3rd Qu.:18.38 3rd Qu.: 6.00
Max. :200874 Max. :45.19 Max. :19.54 Max. :8106.00")

目前 R 把 `events` 表当作常规数据框处理，不知道每条记录附有空间点坐标。因此需要“空间启用”数据集，只需把它转换为 `sf` 类型的空间对象。`st_as_sf()` 函数接受常规数据框，并要求指定存储空间坐标的列名。除坐标列名外，还需要指定数据集使用什么空间参考系统。^[空间参考系统由欧洲石油调查组织（EPSG）定义；在线目录可访问例如 https://spatialreference.org 或 https://epsg.io。] 经度/纬度坐标表示地理坐标系（见图 11.3），其 ID 为 4326。如果数据使用不同参考系统或是投影的，在这里正确指定坐标系很重要：

#code-block("events <- st_as_sf(events, coords = c(\"longitude\", \"latitude\"), crs = 4326)")

现在你会看到 `events` 不再只是数据框，而是更多东西：

#code-block("print(events, n=2)
Simple feature collection with 1136 features and 3 fields
Geometry type: POINT
Dimension: XY
Bounding box: xmin: 15.78194 ymin: 42.71194 xmax: 19.53556 ymax: 45.18944
Geodetic CRS: WGS 84
First 2 features:
id date_start best geometry
1 199885 1993-02-01 6 POINT (18.80833 44.87278)
2 199767 1994-03-03 1 POINT (15.91861 44.84444)")

输出中看到什么？我们的数据集共有 1,136 个要素，每个都是一次冲突事件。数据使用点作为几何，位于二维空间（因此维度为 XY）。我们还看到数据集的总体空间范围，称为“包围盒”（bounding box）——即由 x 轴和 y 轴最小和最大坐标定义的矩形。

`sf` 提供了专为空间数据设计的绘图函数。最简单的方法是只把事件绘制为点：用 `st_geometry()` 函数从数据集提取几何，并把它放进 `plot` 函数：

#code-block("plot(st_geometry(events))")

结果见图 11.4。不过，我们常常想根据与要素相关的某种量对其着色/设置样式。例如可以按事件严重程度或发生年份给点着色。在 `sf` 中，可以通过把数据取子集到用于着色的变量，再次使用 `plot()` 函数，例如 `plot(events["best"])`。还有许多其他调整空间要素绘图的选项，有兴趣可查阅 `sf` 手册。

#fig-box("11.4", image("../figures/fig11-4.svg", width: 62%), [GED 中冲突事件的简单绘图。])

现在已经从 CSV 文件导入了事件数据，并将其转换为带点几何的空间数据集。空间分析所需的第二个数据集包含各市镇。每个市镇的边界存储为多边形，因此不能简单地把坐标存在 CSV 表的两列中。相反，市镇边界数据集以 shapefile 格式提供，这是 GIS 矢量数据集的旧式遗留格式。如数据仓库中所见，一个 shapefile 实际上至少由三个同名但结尾不同的文件组成（`.shp`、`.shx` 和 `.dbf`）。由于该格式仍被广泛使用，包括 `sf` 在内的所有 GIS 工具都能导入它。导入时，必须像上面那样用 `crs` 参数手动把坐标参考系统设为标准经度/纬度系统：

#code-block("municipalities <- st_read(file.path(\"ch11\", \"bosnia.shp\"), crs = 4326)
Reading layer `bosnia\' from data source
`/Users/nilsw/Books/DataManagement/dmbook/ch11/bosnia.shp\'
using driver `ESRI Shapefile\'
Simple feature collection with 109 features and 2 fields
Geometry type: POLYGON
Dimension: XY
Bounding box: xmin: 15.74059 ymin: 42.56583 xmax: 19.61979 ymax: 45.26595
Geodetic CRS: WGS 84")

事件数据和行政边界都已导入 R，让我们快速看一下组合图。对图 11.5 的地图，先绘制底层的市镇，再用 `add=T` 参数把事件放在上面：

#code-block("plot(st_geometry(municipalities), col = \"lightgrey\")
plot(st_geometry(events), pch = 16, add = T)")

#fig-box("11.5", image("../figures/fig11-5.svg", width: 60%), [市镇边界与冲突事件。])

我们看到有些区域事件很多，另一些则没有发生暴力。不过仍难确切判断：发生在同一位置的事件坐标相同，因而相互重叠绘制，使我们无法区分。因此继续练习，统计每个市镇的事件数，帮助衡量全国暴力的空间分布。

=== 在 sf 中叠加不同的空间数据集

我们不只是把两个数据集——市镇和事件——相互叠加绘制，现在还需要把事件链接到各自所属的市镇，以便计数。在此之前，先简短说明术语。在 GIS 世界中，项目中使用的空间数据集通常称为*图层*（layer）。因此本例有两个图层——市镇边界图层和事件图层。基于位置把事件链接到市镇，是 GIS 术语中所谓叠加操作的一个例子。不过从关系数据库视角看，我们也可以把这些图层视为带空间坐标的表。这样，叠加操作就等价于基于位置连接表：不是基于共同属性链接记录（常规连接的做法），而是按位置链接。本例中，我们想把每个事件与其发生的市镇组合起来。换言之，这种叠加就是一种空间连接；下面演示如何在 R 和 `sf` 中完成。

`st_join()` 函数用于执行空间连接，让我们看看它做什么：

#code-block("joined <- st_join(events, municipalities)
print(joined, n = 2)
Simple feature collection with 1136 features and 5 fields
Geometry type: POINT
Dimension: XY
Bounding box: xmin: 15.78194 ymin: 42.71194 xmax: 19.53556 ymax: 45.18944
Geodetic CRS: WGS 84
First 2 features:
id.x date_start best id.y name geometry
1 199885 1993-02-01 6 115 Breko POINT (18.80833 44.87278)
2 199767 1994-03-03 1 26 Bihac POINT (15.91861 44.84444)")

空间连接与常规的非空间连接非常类似：它把一张表的记录链接到另一张表的对应记录。因此对每个冲突事件，函数追加该事件所在市镇的属性。在上例中，ID 为 199767 的事件发生于 1994 年 3 月 3 日，位于编号 26 的市镇 Bihać。连接后的数据集仍是空间数据集，从 geometry 列可以看出，因为它保留了第一个数据集（事件）的空间坐标。

这样使用 `st_join()` 函数隐藏了空间连接的大部分能力和复杂性。没有额外指定时，图层基于相交的几何进行连接；也就是说，如果事件的几何与市镇的几何（多边形）相交，就把该事件链接到该市镇。这正是我们要的。不过对不同类型几何或它们之间的不同关系，情况可能更复杂。例如，可以在几何相切（但不交叠）或彼此位于一定距离内时进行空间连接。为说明空间连接的基本思想，这里不再深入细节。

现在已连接两个图层，使每个事件链接到相应市镇。要绘制波斯尼亚暴力强度的地图，还剩两步：第一，按市镇汇总连接后的数据集，统计每个市镇的事件数；第二，把该信息追加到原始市镇数据集，以便绘图。先从第一步开始。为方便起见，我们使用 tidyverse 的汇总与合并方法（见第 7 章），当然也可以用 base R 完成：

#code-block("library(tidyverse)
eventcounts <- joined %>%
as.data.frame() %>%
group_by(id.y) %>%
count(name = \"num_events\")
print(eventcounts, n = 3)
# A tibble: 79 x 2
# Groups: id.y [79]
id.y num_events
<int> <int>
1 1 1
2 2 7
3 4 1
# ... with 76 more rows")

上面的代码先用 `as.data.frame()` 把连接后的空间数据集转换为常规非空间数据框，因为我们不再需要市镇的几何。然后使用标准 tidyverse 方法按 `id.y` 变量（即市镇标识符）分组，并统计每组记录数。由此得到市镇 ID（`id.y`）及这些市镇发生的事件数列表。注意不含任何事件的市镇不会出现在这个列表中。`eventcounts` 只包含 79 个市镇的事件计数，意味着根据 GED，109 个市镇中有 30 个没有发生任何冲突事件。

剩下的工作是把这个信息与现有 `municipalities` 数据集合并。这里需要小心，因为带事件计数的数据框比完整市镇列表短得多。因此使用左连接，保留全部市镇列表：

#code-block("municipalities_sf <- municipalities %>%
left_join(eventcounts, by=c(\"id\" = \"id.y\"))")

本章末尾，我们将用这个新数据集绘制波斯尼亚各市镇暴力分布。

== 关系数据库中的空间数据

本章前半部分依赖存储在文件中的空间数据，再导入 R 处理。这种基于文件的方法只是处理空间数据的一种方式。与处理非空间数据的关系数据库类似，我们也可以用这些数据库存储和处理带空间坐标的数据。后者有多种优势，例如更高效地处理大型数据集，以及多个用户并发访问数据。

本章再次依赖 PostgreSQL 关系数据库系统。如你所知，PostgreSQL 是处理表格数据的绝佳工具——前面章节已详细讨论。但事实证明，只要启用 PostGIS 空间扩展，PostgreSQL 也能处理空间数据。PostgreSQL/PostGIS 的组合（下文简称为 PostGIS）于是成为强大的空间数据库，是进行更复杂空间数据操作的理想工具。与 PostGIS 交互的方式与只用 PostgreSQL 时相同：需要数据库服务器正在运行，并按第 2 章所述为本章建立新数据库（我们称为 `spatialdata`）。然后像前面章节那样连接数据库：

#code-block("library(RPostgres)
db <- dbConnect(Postgres(),
dbname = \"spatialdata\",
user = \"postgres\",
password = \"pgpasswd\")")

现在我们有一个空的 PostgreSQL 关系数据库，用表保存数据。不过要能处理空间参照数据，需要通过开启 PostGIS 扩展来空间启用数据库：

#code-block("dbExecute(db, \"CREATE EXTENSION postgis\")")

检查 PostGIS 是否正常工作。下面的代码应输出一行类似下面的内容，表明系统上安装的 PostGIS 版本：

#code-block("dbGetQuery(db,
\"SELECT name, installed_version
FROM pg_available_extensions
WHERE name = \'postgis\'\")
name installed_version
1 postgis 3.1.5")

现在可以把空间数据集导入 PostGIS。我们再次使用你从上面练习中熟悉的波斯尼亚冲突事件和市镇数据。先从事件开始：先读取 CSV 文件，把它作为简单表写入数据库：

#code-block("events <- read.csv(file.path(\"ch11\", \"ged.csv\"))
dbWriteTable(db, \"events\", events)")

这一步与非空间表完全相同。到目前为止，表还没有“空间启用”，即 PostGIS 还不知道每个事件实际上关联一个具有 x 和 y（更准确说经度和纬度）坐标的点。因此与上面的 R 工作流类似，需要在 `events` 表中显式创建一个列保存每行关联的空间位置。与 R 的 `sf` 包一样，该列称为几何列，我们用 `ALTER TABLE` 语句创建它。回想前面在 PostgreSQL 中使用过不同列类型，如数字的 `integer` 或文本的 `varchar`（见第 8 章）。启用 PostGIS 后，现在可以定义 `geometry` 类型的列。对几何列，需要指定几何类型（点、线或多边形）以及坐标参考系统（上面使用的 EPSG ID）：

#code-block("dbExecute(db,
\"ALTER TABLE events ADD COLUMN geom geometry(point, 4326)\")")

现在可以用表中 `longitude` 和 `latitude` 字段的数据，把几何列更新为新创建的点几何。这里 `st_point()` 函数创建点，`st_setSRID()` 函数定义空间坐标系统（上一节已熟悉）：

#code-block("dbExecute(db,
\"UPDATE events
SET geom = st_setSRID(st_point(longitude, latitude), 4326)\")")

完成！`events` 表现在把所有事件的空间坐标保存在新列中，日后可用于空间计算。接下来需要把市镇导入数据库。这里采用稍有不同的方法：先用 `sf` 包的 `st_read()` 函数导入 shapefile（见上文），把几何列重命名为 `geom` 以保持一致，然后把（空间）表发送给 PostGIS。后者用 `sf` 的 `st_write()` 函数完成，它本质上是前面章节所用 `dbWriteTable()` 的空间等价物。该函数需要指定数据库连接（即 `db` 对象）以及要在数据库中创建的图层名称。

#code-block("municipalities <- st_read(file.path(\"ch11\", \"bosnia.shp\"), crs = 4326) %>%
rename(geom = geometry)
st_write(municipalities, dsn = db, layer = \"municipalities\")")

让我们统计两个空间表的记录数，确保导入成功：

#code-block("dbGetQuery(db, \"SELECT count(*) FROM municipalities\")
count
1 109
dbGetQuery(db, \"SELECT count(*) FROM events\")
count
1 1136")

=== 用 PostGIS 进行空间连接

两张表已正确导入：数据库中有 109 个市镇和 1,136 个事件。现在可以用两张表的几何列进行空间连接。先回顾两表连接做什么：它基于两表属性之间定义的关系，把一张表的记录链接到另一张表的记录。在常规连接中，通常要求一张表的属性等于另一张表的属性，例如上一章基于政党 ID 属性把政党与选举连接起来。

在空间连接中，我们不再基于共同属性匹配记录，而是基于它们的空间坐标。具体来说，如果事件位于给定市镇内，就把该事件与该市镇连接。因此只需把常规连接中的连接条件（通常要求两个给定属性相等）替换为空间条件（即一个几何包含在另一个几何中）。让我们看看在 `SELECT` 语句中如何做：

#code-block("dbGetQuery(db,
\"SELECT municipalities.id, events.id
FROM municipalities JOIN events
ON st_contains(municipalities.geom, events.geom)
LIMIT 3\")
id id..2
1 115 199885
2 26 199767
3 70 200575")

这条查询演示了如何基于几何连接两张表。查询的基本结构应当熟悉：指定想看到的字段（本例中是市镇 ID 和对应事件 ID），以及从哪些表选择。这里用 `JOIN` 关键字连接 `municipalities` 和 `events`。新的部分是连接条件：用 PostGIS 的 `st_contains()` 函数要求只保留市镇几何（多边形）包含事件几何（点）的记录对。

因此输出中的每个条目都是一对满足连接条件的市镇 ID 与事件 ID，即市镇包含该事件。由于市镇互不重叠，每个点最多只能链接一个市镇，所以该表最多可能有 1,136 条记录（事件数）。连接市镇和事件只是第一步。再次像上面的 R 示例那样，需要汇总该表以统计每个市镇的事件数。你应已熟悉 SQL 的汇总——只需指定汇总函数（`count(*)`）和分组层级（`GROUP BY`）：

#code-block("dbGetQuery(db,
\"SELECT municipalities.id, count(*) as num_events
FROM municipalities JOIN events
ON st_contains(municipalities.geom, events.geom)
GROUP BY municipalities.id
LIMIT 3\")
id num_events
1 1 1
2 2 7
3 4 1")

现在我们得到了所需信息——每个市镇发生的冲突事件数。最后一步是把该信息添加到 `municipalities` 表，以便与已有市镇数据一起访问。为此先向该表添加一个新列，之后用它存储事件计数：

#code-block("dbExecute(db, \"ALTER TABLE municipalities ADD COLUMN num_events integer\")")

回想上面的例子，我们先把事件计数存入单独的表，再与主市镇数据框合并。在 SQL 中也可以做类似的事。不过，与其为事件计数创建一张日后还得删除的新表，不如在语句中使用“临时”表。该表在运行查询时即时创建，仅为该查询存在，随后删除。可以用 `WITH` 关键字定义这样的临时表。下面语句中，我们用与上一例完全相同的 SQL 代码定义名为 `eventcounts` 的临时表，然后在 `UPDATE` 语句中使用该表，通过市镇 ID 把它与主 `municipalities` 表链接：

#code-block("dbExecute(db,
\"WITH eventcounts AS (
SELECT municipalities.id, count(*) as num_events
FROM municipalities JOIN events
ON st_contains(municipalities.geom, events.geom)
GROUP BY municipalities.id)
UPDATE municipalities
SET num_events = eventcounts.num_events FROM eventcounts
WHERE municipalities.id = eventcounts.id\")")

只有 78 个市镇被更新，因为其他市镇不含任何事件。最后，把 `municipalities` 表作为空间数据集导出到 R，以便稍后绘制波斯尼亚暴力地图。`st_read()` 函数不仅可以从文件读取数据（如上），还可以从数据库连接读取。完成后就可以关闭数据库连接。

#code-block("municipalities_pg <- st_read(dsn = db, layer = \"municipalities\")
dbDisconnect(db)")

== 结果：波斯尼亚内战中的暴力模式

我们用两种方式计算了每个市镇的事件数：第一，用 R 的 `sf` 包；第二，用 PostGIS 空间数据库。这给了我们两个空间数据集：`municipalities_sf` 是前一种方法的结果，`municipalities_pg` 是后一种方法的结果。二者结构相同：每个条目对应一个市镇，`num_events` 列包含相应市镇的事件计数，没有事件的市镇为 `NA`。现在可以用其中任一数据集绘制波斯尼亚战争中暴力分布的地图，如图 11.6 所示。

#fig-box("11.6", fig-bosnia-map(), [波斯尼亚内战中的暴力，以 GED 中的冲突事件数衡量。])

这张地图显示了内战中受暴力打击最重的市镇（按事件数衡量）。萨拉热窝市的一部分（显示为黑色）遭受了大部分袭击，但在该国北部和西北部还有其他地区 GED 记录了许多冲突事件。当然，我们可以争论用事件计数来近似暴力模式是否是有效方法；也可以采用其他方法，例如使用 GED 的伤亡统计。

== 小结与展望

空间数据是带有地理坐标的经验观测，因而可被分配到地球上的特定地点。本章聚焦矢量数据，它可以是不同类型：表示单个位置的点、表示河流或道路的线，以及表示政治单元的多边形。GIS 矢量数据集通常由一组地理要素组成，每个要素链接到属性表中包含的附加数据。在 R 或 GIS 中处理矢量数据时，我们使用标准表格数据结构的修改版本，带有特殊列类型，即存储相应空间要素的列类型。

我们讨论了如何在 R 中（用 `sf` 包）以及 PostgreSQL 的 PostGIS 扩展中创建这些空间启用的表。练习中用了两个空间数据集：波斯尼亚内战中暴力事件的点数据集，以及市镇边界多边形数据集。用这两个数据集，我们执行了空间叠加操作，把点叠加到边界上以查明哪些事件发生在各市镇。用数据库术语说，这就是空间连接，我们基于两表之间的空间关系（本例中是点是否位于多边形内）链接条目。

本章及后续章节中，我们同时使用基于文件和数据库驱动的工作流处理数据。你现在已有足够经验决定哪种更适合你的项目：用 R 及其扩展包处理存储在文件中的数据在技术基础设施方面更容易，但对涉及多位协作者和/或大型数据集的项目可能不理想。空间操作可能很耗时，因此常常有用的是在 PostGIS 等空间数据库中执行它们。特别是，虽然上面的例子不需要，你也可以像上一章那样为空间列建立索引，在许多情况下会带来显著的性能提升。除本章涵盖的话题外，以下建议可能对你有帮助：

- *进一步探索空间数据世界：* 如果本章激发了你对空间数据的兴趣，还有更多可探索。我们的例子只用了一种空间数据——矢量数据——和有限的操作集合。特别是与栅格数据结合时，空间分析在社会科学中有许多其他有用应用，其他更聚焦的入门资料能帮助你进步（参见例如 Lovelace et al., 2019）。
- *尽可能可视化空间数据：* 处理空间数据时，绘制数据通常很有用。看地图有助于更好地理解数据，并识别否则难以发现的错误或伪影。因此建议用 R 的绘图功能或 QGIS 等交互式 GIS 程序（见下一点）直观探索数据。
- *用 QGIS 轻松浏览 GIS 数据集：* 常常有用的是查看空间数据集以探索其结构或浏览内容。图形化 GIS 对此很有用。QGIS 是强大的开源 GIS 工具，可从 https://www.qgis.org/ 免费获取，适用于所有主流操作系统。用 QGIS 甚至可以连接 PostGIS 空间数据库，直观探索不同空间表。
- *不要气馁，GIS 数据格式可能令人困惑：* GIS 有大量不同文件格式，其中许多是遗留格式（如 shapefile），仍在该领域使用。此外，矢量与栅格两种非常不同方法的混合增加了复杂性。随着空间分析不断深入，你会遇到更多文件格式，查阅各种在线参考资料了解其规范会很有用。
