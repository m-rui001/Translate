// 09-Large（自动装配；译文源：work/typst/spatialdatascience/translated/09-Large.md）
#import "../template.typ": *

= 第 9 章　大数据与云原生

本章描述如何用 R 处理大型空间和时空数据集，重点介绍包 #strong[sf] 和 #strong[stars]。从实用角度，我们把大型数据集分为大到：

#glist([无法装入工作内存，], [无法装入本地硬盘，或], [无法下载到本地管理的基础设施（如网络附加存储）])

这三类（今天）大致对应吉字节、太字节和拍字节大小的数据集。除了规模考虑，访问和处理速度也起作用，特别是对于较大的数据集或交互式应用。云原生地理空间格式是为在云基础设施上处理而优化的格式，其中需要考虑和优化计算与存储成本。这些成本可以通过以下方式降低：

#glist([使用压缩，例如用于云优化 GeoTIFF 的 LERC（有限误差栅格压缩）算法，或用于 ZARR 数组数据的 BLOSC 压缩器], [对空间子区域的快速访问，例如通过为云优化 GeoTIFF 启用 HTTP 范围请求，或 GeoParquet 和 GeoArrow 格式中的列式数据访问], [以增量分辨率访问/查看数据（低分辨率图像在全分辨率被读取之前或无需读取即可用），由渐进式 JPEG 格式原生实现，或在其他栅格格式中使用图像金字塔（或概览图）实现], [针对特定云存储或对象存储协议优化数据访问。])

应当注意，这个领域没有银弹：为一种特定访问模式优化存储会导致其他访问方式变慢。例如，如果栅格数据为了以不同空间分辨率最优访问空间区域而存储，那么把数据读作像元时间序列可能非常慢。压缩带来较低的存储和带宽成本，但在读取时由于需要解压，处理成本更高。

== 9.1　矢量数据：`sf`

=== 9.1.1　从本地磁盘读取

函数 `st_read` 使用 GDAL 从磁盘读取矢量数据，然后把读入的数据保存在工作内存中。如果文件太大无法读入工作内存，有几种选项可以读取文件的一部分。第一种是设置参数 `wkt_filter` 为包含几何的 WKT 文本字符串；只有目标文件中与该几何相交的几何会被返回。一个例子是

#codeblock("library(sf)\n# Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.4.0; sf_use_s2() is TRUE\nfile <- system.file(\"gpkg/nc.gpkg\", package = \"sf\")\nc(xmin = -82,ymin = 36, xmax = -80, ymax = 37) |>\n    st_bbox() |> st_as_sfc() |> st_as_text() -> bb\nread_sf(file, wkt_filter = bb) |> nrow() # out of 100\n# [1] 16", size: 7.3pt)

这里，使用 `read_sf` 作为 `st_read` 的替代，以抑制输出。

第二种选项是使用 `st_read` 的 `query` 参数，它可以是“OGR SQL”方言中的任意查询。例如，这可用于从图层中选择要素，或限制字段。一个例子是：

#codeblock("q <- \"select BIR74,SID74,geom from 'nc.gpkg' where BIR74 > 1500\"\nread_sf(file, query = q) |> nrow()\n# [1] 61", size: 7.3pt)

注意 `nc.gpkg` 是#emph[图层名]，可以通过 `st_layers` 从 `file` 获得。可以使用 `LIMIT` 和 `OFFSET` 读取记录序列；要读取第 51—60 条记录，使用：

#codeblock("q <- \"select BIR74,SID74,geom from 'nc.gpkg' LIMIT 10 OFFSET 50\"\nread_sf(file, query = q) |> nrow()\n# [1] 10", size: 7.3pt)

进一步的查询选项包括按几何类型或多边形面积选择。当查询的数据集是空间数据库时，查询被传递给数据库，而不是由 GDAL 解释；这意味着将有更强大的功能可用。更多信息见 GDAL 文档中的“OGR SQL dialect”。

非常大的文件或压缩的目录可以在不解压的情况下读取，使用 `/vsizip`（用于 zip）、`/vsigzip`（用于 gzip）或 `/vsitar`（用于 tar 文件）前缀加到文件路径前。其后是 zip 文件的路径，然后是 zip 文件内部的文件路径。以这种方式读取文件可能带来一定的计算成本。

=== 9.1.2　从数据库读取，#strong[dbplyr]

尽管 GDAL 支持若干空间数据库，并且如上所述会把 `query` 参数中的 SQL 传递给数据库，但有时使用 DBI R 数据库驱动直接读写空间数据库是有益的。一个例子是：

#codeblock("pg <- DBI::dbConnect(\n    RPostgres::Postgres(),\n    host = Sys.getenv(\"DB_HOST\"),\n    user = Sys.getenv(\"DB_USERNAME\"),\n    dbname = \"postgis\")\nread_sf(pg, query = \n        \"select BIR74,wkb_geometry from nc limit 3\") |> nrow()\n# [1] 3", size: 7.3pt)

其中数据库主机和用户名来自环境变量，数据库名为 `postgis`。

空间查询可能如下所示：

#codeblock("q <- \"SELECT BIR74,wkb_geometry FROM nc WHERE \\\nST_Intersects(wkb_geometry, 'SRID=4267;POINT (-81.50 36.43)');\"\nread_sf(pg, query = q) |> nrow()\n# [1] 1", size: 7.3pt)

这里，交集在数据库内部执行，并在存在空间索引时使用它。使用带有数据库后端的 `dplyr` 时，同样的机制也有效：

#codeblock("library(dplyr, warn.conflicts = FALSE)\nnc_db <- tbl(pg, \"nc\")", size: 7.3pt)

可以构造空间查询并将其传递给数据库：

#codeblock("nc_db |> \n     filter(ST_Intersects(wkb_geometry, \n                        'SRID=4267;POINT (-81.50 36.43)')) |>\n     collect()\n# # A tibble: 1 × 16\n#   ogc_fid  area perimeter cnty_ cnty_id name  fips  fipsno cress_id\n#     <int> <dbl>     <dbl> <dbl>   <dbl> <chr> <chr>  <dbl>    <int>\n# 1       1 0.114      1.44  1825    1825 Ashe  37009  37009        5\n# # ℹ 7 more variables: bir74 <dbl>, sid74 <dbl>, nwbir74 <dbl>,\n# #   bir79 <dbl>, sid79 <dbl>, nwbir79 <dbl>,\n# #   wkb_geometry <pq_gmtry>\nnc_db |> filter(ST_Area(wkb_geometry) > 0.1) |> head(3)\n# # Source:   SQL [?? x 16]\n# # Database: postgres  [edzer@localhost:5432/postgis]\n#   ogc_fid  area perimeter cnty_ cnty_id name   fips  fipsno cress_id\n#     <int> <dbl>     <dbl> <dbl>   <dbl> <chr>  <chr>  <dbl>    <int>\n# 1       1 0.114      1.44  1825    1825 Ashe   37009  37009        5\n# 2       3 0.143      1.63  1828    1828 Surry  37171  37171       86\n# 3       5 0.153      2.21  1832    1832 North… 37131  37131       66\n# # ℹ 7 more variables: bir74 <dbl>, sid74 <dbl>, nwbir74 <dbl>,\n# #   bir79 <dbl>, sid79 <dbl>, nwbir79 <dbl>,\n# #   wkb_geometry <pq_gmtry>", size: 7.3pt)

（注意 PostGIS 的 `ST_Area` 计算出的面积与 `nc` 中的 `AREA` 字段相同，后者是通过把大地坐标当作投影坐标解释而得到的一个无意义值。）

=== 9.1.3　从在线资源或 Web 服务读取

GDAL 驱动程序支持从在线资源读取，只需在以 `https://` 开头的 URL 前加上 `/vsicurl/`。若干针对特定云的类似驱动包括用于 Amazon S3 的 `/vsis3/`、用于 Google Cloud Storage 的 `/vsigs/`、用于 Azure 的 `/vsiaz/`、用于阿里云的 `/vsioss/` 或用于 OpenStack Swift 对象存储的 `/vsiswift/`。第 9.3.2 节有一个使用 `/vsicurl/` 的例子。

这些前缀可以与 `/vsizip/` 组合，以从压缩的在线资源中读取文件。取决于所用文件格式，以这种方式读取信息可能需要读取整个文件，或多次读取，可能并不总是处理资源的最有效方式。云原生格式针对使用 `HTTP` 请求高效工作进行了优化。

=== 9.1.4　API、OpenStreetMap

典型的地理空间数据 Web 服务动态生成数据并通过 API 提供访问。例如，OpenStreetMap 数据可以批量下载并在本地读取（例如使用 GDAL 矢量驱动），但更典型的情况是用户想获取数据的一小部分子集或对数据做小查询。存在若干查询 OpenStreetMap 数据的 R 包：

#glist([包 #strong[OpenStreetMap]（Fellows and JMapViewer library by Jan Peter Stotz 2019）以栅格瓦片下载数据，通常用作绘制其他要素的背景或参考], [包 #strong[osmdata]（Mark Padgham et al. 2017）以 #strong[sf] 或 #strong[sp] 格式下载点、线或多边形矢量数据], [包 #strong[osmar]（来自 CRAN 归档）返回矢量数据，此外还返回网络拓扑（作为 `igraph` 对象），包含道路元素如何连接，并具有计算最短路径的函数])

当 URL 中提供正确构造的 API 调用时，高度可配置的 GDAL OSM 驱动（在 `st_read` 中）可以读取“.osm”文件（xml），并返回包含五个图层的数据集：具有重要标签的 `points`、具有非面“way”要素的 `lines`、具有“relation”要素的 `multilinestrings`、具有“relation”要素的 `multipolygons`，以及 `other_relations`。对 OpenStreetMap 的一个简单且非常小的包围盒查询可以如下所示：

#codeblock("download.file(paste0(\"https://openstreetmap.org/api/0.6/map?\",\n       \"bbox=7.595,51.969,7.598,51.970\"),\n    \"data/ms.osm\", method = \"auto\")", size: 7.3pt)

从这个文件我们可以读取 `lines` 图层，并绘制其第一个属性：

#codeblock("o <- read_sf(\"data/ms.osm\", \"lines\")\np <- read_sf(\"data/ms.osm\", \"multipolygons\")\nst_bbox(c(xmin = 7.595, ymin = 51.969, \n          xmax = 7.598, ymax = 51.970), crs = 'OGC:CRS84') |>\n    st_as_sfc() |>\n    plot(axes = TRUE, lwd = 2, lty = 2, cex.axis = .5)\nplot(o[,1], lwd = 2, add = TRUE)\nplot(st_geometry(p), border = NA, col = '#88888888', add = TRUE)", size: 7.3pt)

#figr("9.1", [OpenStreetMap 矢量数据], "figures/fig_9_1.svg", width: 90%)

结果如图 9.1 所示。Overpass API 为 OpenStreetMap 数据提供了更通用、更强大的查询功能。

=== 9.1.5　GeoParquet 与 GeoArrow

两种专用于云原生分析的格式源自 Apache 项目 Parquet 和 Arrow。两者都提供表格数据的列式存储，这意味着与大多数其他数据库的记录式存储相比，为许多记录读取单个字段很快。两者的地理扩展都涉及：

#glist([一种存储几何列的方式，可以是以众所周知的二进制或文本形式，或是以一种更高效的形式，其中子几何被预先索引], [坐标参考系统的存储。])

在撰写本书时，两种格式都在积极开发中，但 GDAL 从 3.5 版起提供了读取或创建它们的驱动。两种格式都允许压缩存储。区别在于 (Geo)Parquet 更面向持久存储，而 (Geo)Arrow 更面向快速访问和快速计算。例如，Arrow 既可以是内存格式，也可以是磁盘格式。

== 9.2　栅格数据：#strong[stars]

栅格数据集的一个常见挑战不仅在于它们以大型文件形式出现（单个 Sentinel-2 瓦片约 1 GB），而且在于需要其中许多文件（可能数千或数百万个）才能覆盖所关注的区域和时间段。2022 年，运行所有 Sentinel 卫星的哥白尼计划每天发布 160 TB 图像。这意味着使用 R 的经典模式——下载数据到本地磁盘、把数据加载到内存并分析——将不再可行。

像 Google Earth Engine（Gorelick et al. 2017）、Sentinel Hub 或 openEO.cloud 这样的基于云的地球观测处理平台认识到了这一点，让用户能够相当容易且高度交互地处理高达拍字节范围的数据集。它们具有以下共同性质：

#glist([尽可能推迟计算（惰性求值）], [只计算和返回用户请求的数据，不多做], [避免存储中间结果，转而进行即时计算], [快速生成并显示具有有用结果的地图，以支持交互式模型开发])

这类似于 #strong[dbplyr] 对数据库和基于云的分析环境的接口，但在我们想快速看到#emph[什么]方面有所不同：我们想要的不是 #strong[dbplyr] 惰性表的前 $n$ 条记录，而是结果的快速#emph[概览]，形式为覆盖整个区域或部分区域的地图，但采用屏幕分辨率而不是原始（观测）分辨率。

例如，如果我们想在 $1000 times 1000$ 像素的屏幕上“看到”美国的结果，我们只需要为这么多像素计算结果，这大致对应于 $3000 "m" times 3000 "m"$ 格网像元的数据。对于 10 m 分辨率的 Sentinel-2 数据，这意味着可以降采样 300 倍，得到 $3 "km" times 3 "km"$ 分辨率。与在原始 $10 "m" times 10 "m"$ 分辨率上工作相比，处理、存储和网络需求降低 $300^2 approx 10^5$ 倍。在上述平台上，放大地图会触发对更精细分辨率和更小范围的进一步计算。

遵循这些思路的一个简单优化是 `stars` 对象 plot 方法的工作方式。在绘制大型栅格时，它在绘图前对数组降采样，大幅节省时间。降采样程度由绘图区域大小和绘图分辨率（像素密度）推得。对于 pdf 等矢量设备，R 把绘图分辨率设为 75 dpi，对应每像素 0.3 mm。放大图可能揭示这一点，但重新绘制到放大的设备将按目标密度创建图。对于 `geom_stars`，用户必须指定 `downsample` 速率，因为 #strong[ggplot2] 不向该函数提供设备大小。

=== 9.2.1　`stars` 代理对象

为了处理大到无法装入内存的数据集，#strong[stars] 提供 `stars_proxy` 对象。为了演示其用法，我们使用 #strong[starsdata] 包，这是一个包含较大数据集（总共约 1 GB）的 R 数据包。可以通过以下方式安装：

#codeblock("options(timeout = 600) # or larger in case of slow network\ninstall.packages(\"starsdata\", \n  repos = \"http://cran.uni-muenster.de/pebesma/\", type = \"source\")", size: 7.3pt)

我们可以通过以下方式从中“加载”一幅 Sentinel-2 图像：

#codeblock("library(stars) |> suppressPackageStartupMessages()\nf <- paste0(\"sentinel/S2A_MSIL1C_20180220T105051_N0206\",\n           \"_R051_T32ULE_20180221T134037.zip\")\ngranule <- system.file(file = f, package = \"starsdata\")\nfile.size(granule)\n# [1] 7.69e+08\nbase_name <- strsplit(basename(granule), \".zip\")[[1]]\ns2 <- paste0(\"SENTINEL2_L1C:/vsizip/\", granule, \"/\", base_name, \n    \".SAFE/MTD_MSIL1C.xml:10m:EPSG_32632\")\n(p <- read_stars(s2, proxy = TRUE))\n# stars_proxy object with 1 attribute in 1 file(s):\n# $EPSG_32632\n# [1] \"[...]/MTD_MSIL1C.xml:10m:EPSG_32632\"\n# \n# dimension(s):\n#      from    to offset delta            refsys    values x/y\n# x       1 10980  3e+05    10 WGS 84 / UTM z...      NULL [x]\n# y       1 10980  6e+06   -10 WGS 84 / UTM z...      NULL [y]\n# band    1     4     NA    NA                NA B4,...,B8\nobject.size(p)\n# 12576 bytes", size: 7.3pt)

我们看到这实际上并不加载#emph[任何]像元值，而是保留对数据集的引用并填写维度表。（需要复杂的 `s2` 名称来指向包含总共 115 个文件的 `.zip` 文件内的正确文件。）

代理对象的思想是我们可以构建表达式，如

#codeblock("p2 <- p * 2", size: 7.3pt)

但其中的计算被推迟。只有当我们真正需要数据时，才计算 `p * 2`。当我们需要数据时：

#glist([用 `plot` 绘图，], [用 `write_stars` 把对象写入磁盘，或], [用 `st_as_stars` 显式地把对象加载到内存])

如果整个对象不能装入内存，`plot` 和 `write_stars` 选择不同的策略来处理：

#glist([`plot` 只获取通过降采样可见的像元，而不是读取所有可用像元], [`write_stars` 逐块读取、处理并写入数据])

#codeblock("plot(p)\n# downsample set to 18", size: 7.3pt)

#figr("9.2", [降采样后的 Sentinel-2 场景 10 m 波段], "figures/fig_9_2.svg", width: 74%)

降采样和分块是为空间稠密图像实现的，但尚未为稠密时间序列或其他稠密维度实现。例如，`plot(p)` 的输出（图 9.2）只获取绘图设备上可见的像元，而不是每个波段中可用的 $10980 times 10980$ 个像元。采用的降采样比率为

#codeblock("(ds <- floor(sqrt(prod(dim(p)) / prod(dev.size(\"px\")))))\n# [1] 19", size: 7.3pt)

意味着对原始图像中每 $19 times 19$ 的子图像，只读取并绘制一个像元。

=== 9.2.2　代理对象上的操作

为 `stars_proxy` 对象提供了若干专用方法：

#codeblock("methods(class = \"stars_proxy\")\n#  [1] [               [[<-            [<-             adrop          \n#  [5] aggregate       aperm           as.data.frame   c              \n#  [9] coerce          dim             droplevels      filter         \n# [13] hist            image           initialize      is.na          \n# [17] Math            merge           mutate          Ops            \n# [21] plot            prcomp          predict         print          \n# [25] pull            rename          select          show           \n# [29] slice           slotsFromS3     split           st_apply       \n# [33] st_as_sf        st_as_stars     st_crop         st_dimensions<-\n# [37] st_downsample   st_mosaic       st_normalize    st_redimension \n# [41] st_sample       st_set_bbox     transmute       write_stars    \n# see '?methods' for accessing help and source code", size: 7.3pt)

我们已经看到 `plot` 和 `print` 的实际使用；`dim` 从维度元数据表中读出维度。

实际获取数据的三个方法是 `st_as_stars`、`plot` 和 `write_stars`。`st_as_stars` 把实际数据读入 `stars` 对象，其参数 `downsample` 控制降采样率。`plot` 也这样做，从设备分辨率选择合适的 `downsample` 值，并绘制对象。`write_stars` 把 `stars_proxy` 对象写入磁盘。

`stars_proxy` 对象的其他所有方法实际上并不作用于栅格数据，而是把操作添加到附在对象上的#emph[待办]列表中。只有实际获取栅格数据时（例如调用 `plot` 或 `st_as_stars` 时），该列表中的命令才会被执行。

`st_crop` 限制将被读取的栅格的范围（区域）。`c` 组合 `stars_proxy` 对象，但仍不读取任何数据。`adrop` 丢弃空维度，`aperm` 可以改变维度顺序。

`write_stars` 按块读取并处理其输入；它有一个参数 `chunk_size`，让用户控制空间块的大小。

=== 9.2.3　远程栅格资源

像“云优化 GeoTIFF”（COG）这样的格式经过专门设计，在许多情况下高效且资源友好，例如只读取元数据、只读取概览图（全幅图像的低分辨率版本），或使用 `/vsixxx/` 机制读取空间区域（第 9.1.3 节）。COG 也可以使用 GDAL 的 GeoTIFF 驱动创建，在 `write_stars` 调用中设置正确的数据集创建选项。

== 9.3　超大型数据立方体

到了某个阶段，需要分析的数据集大到下载不再可行；即使本地存储足够，网络带宽也可能成为限制。例子包括 Landsat 和哥白尼（Sentinel-x）等卫星图像档案，或模型计算如 ERA5（Hersbach et al. 2020），这是从 1950 年起全球大气、陆表和海洋波浪的模型再分析。在这些情况下，最有帮助的可能是访问云中拥有这些数据的虚拟机，或使用让用户执行计算而无需担心虚拟机和存储的系统。两种选择都将讨论。

=== 9.3.1　查找和处理资产

在云虚拟机上工作时，第一个任务通常是找到要处理的资产（文件）。获取文件列表，然后解析像

`S2A_MSIL1C_20180220T105051_N0206_R051_T32ULE_20180221T134037.zip`

这样的文件名以获取元数据（包括采集日期和覆盖的空间瓦片代码）看起来很吸引人。然而，当瓦片数量达到数百万时，获取这样的文件列表通常计算量非常大，处理结果也是如此。

解决方案是使用目录。最近开发并越来越广泛部署的 STAC（#emph[时空资产目录]）提供了一个 API，可用于按包围盒、日期、波段和云覆盖等属性查询图像集合。R 包 #strong[rstac]（Simoes, Carvalho, and Brazil Data Cube Team 2023）提供了 R 接口来创建查询并管理返回的信息。

处理得到的文件可能涉及从可能跨越一系列坐标参考系统（例如多个 UTM 带）的图像创建较低空间和/或时间分辨率的数据立方体。从这样的图像集合创建规则数据立方体的 R 包是 #strong[gdalcubes]（Appel 2023; Appel and Pebesma 2019），它也可以直接使用 STAC（Appel, Pebesma, and Mohr 2021）来识别图像。

=== 9.3.2　云原生存储：Zarr

COG 为栅格图像提供云原生存储，而 Zarr 是用于大型多维数组云原生存储的格式。它可以看作 NetCDF 的后继者，似乎遵循类似的约定，被气候和预报社区使用（Eaton et al. 2022）。Zarr“文件”实际上是包含压缩数据块的子目录的目录。压缩算法和分块策略会影响读取或写入特定子立方体的速度。

函数 `stars::read_mdim` 可以读取整个数据立方体，但具有读取子立方体的选项，可以指定每个维度的偏移、像元数量，以及以较低分辨率读取维度的步长（Pebesma 2022）。同样，`stars::write_mdim` 可以把多维数组写入 Zarr 或 NetCDF 文件，或支持 GDAL C++ 多维数组 API 的其他格式。

要读取远程（基于云的）Zarr 文件，需要在 URL 前加上关于格式和访问协议的指示：

#codeblock("dsn = paste0('ZARR:\"/vsicurl/https://ncsa.osn.xsede.org',\n       '/Pangeo/pangeo-forge/gpcp-feedstock/gpcp.zarr\"')", size: 7.3pt)

之后我们可以使用以下方式读取前 10 个时间步：

#codeblock("library(stars)\nbounds = c(longitude = \"lon_bounds\", latitude = \"lat_bounds\")\n(r = read_mdim(dsn, bounds = bounds, count = c(NA, NA, 10)))\n# stars object with 3 dimensions and 1 attribute\n# attribute(s):\n#               Min. 1st Qu. Median Mean 3rd Qu. Max.\n# precip [mm/d]    0       0      0 2.25     1.6  109\n# dimension(s):\n#           from  to     offset  delta refsys x/y\n# longitude    1 360          0      1     NA [x]\n# latitude     1 180        -90      1     NA [y]\n# time         1  10 1996-10-01 1 days   Date\nst_bbox(r)\n# xmin ymin xmax ymax \n#    0  -90  360   90", size: 7.3pt)

在这个例子中，

#glist([`count` 的 `NA` 值表示获取该维度所有可用值], [这里，`bounds` 变量需要显式指定，因为数据源不遵循较新的 CF（1.10）约定；忽略 bounds 会导致栅格的包围盒具有超出 $[-90, 90]$ 的纬度值。])

=== 9.3.3　数据 API：GEE、openEO

不需要管理云#emph[内]虚拟机并编程、而是直接提供对受管图像访问的平台包括 GEE、openEO 和气候数据商店。

Google Earth Engine（GEE）是一个云平台，允许用户对大量地球观测数据以及建模产品进行计算（Gorelick et al. 2017）。它具有强大的分析能力，包括第 6.3 节解释的大部分数据立方体操作。它有一个可以用 JavaScript 编写脚本的接口，以及具有相同功能的 Python 接口。GEE 的代码不是开源的，不能用 Python 或 R 等语言的任意用户自定义函数扩展。R 包 #strong[rgee]（Aybar 2022）提供到 GEE 的 R 客户端接口。

完全围绕开源软件构建的基于云的数据立方体处理平台正在出现，其中若干使用 openEO API（Schramm et al. 2021）。该 API 允许用 Python 或 R 编写的用户自定义函数（UDF）通过 API 传递并在像元级别执行，例如使用自定义 reducer 聚合或约简维度。R 中的 UDF 把要处理的数据块表示为 `stars` 对象；在 Python 中使用 `xarray` 对象。

其他平台包括哥白尼气候数据商店（Raoult et al. 2017）或大气数据商店，它们允许处理来自 ECMWF 的大气或气候数据，包括 ERA5。具有到这两个数据商店接口的 R 包是 #strong[ecmwfr]（Hufkens 2023）。

== 9.4　练习

使用 R 解决以下练习。

#glist([对于上面的 S2 图像，使用 `st_get_dimension_values()` 找出波段的顺序，并尝试找出它们对应的光谱波段/颜色。], [使用 `st_apply` 和适当的 `ndvi` 函数计算 S2 图像的 NDVI。把结果绘制到屏幕，然后把结果写入 GeoTIFF。解释绘图与写入之间运行时间的差异。], [使用 `plot()` 的 `rgb` 参数绘制 S2 图像的 RGB 合成图，然后先使用 `st_rgb()` 再绘制。], [从 `S2` 的包围盒中选择五个随机点，并在这些点处提取波段值；把返回的对象转换为 `sf` 对象。], [对于 `POINT(390000 5940000)` 周围 10 km 半径的圆，使用 `aggregate` 计算在把图像降采样 30 倍时以及原始分辨率下 S2 图像的均值像元值。计算结果之间的相对差异。], [使用 `hist` 计算降采样 S2 图像的直方图。对每个波段也这样做。使用 `ggplot2` 计算包含全部四个直方图的单幅图。], [使用 `st_crop` 把 S2 图像裁剪到 10 km 圆覆盖的区域。绘制结果。探索设置参数 `crop = FALSE` 的效果。], [对于降采样图像，计算四个波段像元值都高于 1000 的逻辑图层。对四个波段使用栅格代数表达式（先使用 `split`），或为此使用 `st_apply`。])
