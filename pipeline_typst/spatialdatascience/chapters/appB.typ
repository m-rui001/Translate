// rbasics（自动装配；译文源：work/typst/spatialdatascience/translated/rbasics.md）
#import "../template.typ": *

= 附录 B　R 基础

本章提供一些最基本的 R 基础知识，可能使阅读本书更容易。关于 R 基础的更全面书籍见 Wickham（2014）第 2 章。

== B.1　管道

`|>`（管道）符号应读作#emph[然后]：我们把

#codeblock("a |> b() |> c() |> d(n = 10)", size: 7.3pt)

读作\*对 `a` 执行 `b`，然后执行 `c`，然后执行 `d`，其中 `n` 为 10\*，这只是以下写法的替代语法：

#codeblock("d(c(b(a)), n = 10)", size: 7.3pt)

或

#codeblock("tmp1 <- b(a)\ntmp2 <- c(tmp1)\nd(tmp2, n = 10)", size: 7.3pt)

对许多人来说，管道形式更易读，因为执行顺序遵循阅读顺序，从左到右。与嵌套函数调用一样，它避免了需要为中间结果选择名称。与嵌套函数调用一样，偏离预期的中间结果难以调试。注意中间结果确实存在于内存中，因此两种形式都不节省内存分配。本书使用的 `|>` 原生管道出现于 R 4.1.0，可以安全地用包 #strong[magrittr] 的 `%>%` 管道替代。

== B.2　数据结构

正如 Chambers（2016）所指出的，#emph[R 中存在的一切都是对象]。这包括使事情发生的对象，如语言对象或函数，也包括更基本的“东西”，如数据对象。现在讨论一些基本 R 数据结构。

=== B.2.1　同质向量

数据对象包含数据，可能还有元数据。数据总是以向量的形式存在，向量可以有不同的类型。我们可以通过 `typeof` 找到类型，通过 `length` 找到向量长度。向量由 `c` 创建，它组合各个元素：

#codeblock("typeof(1:10)\n# [1] \"integer\"\nlength(1:10)\n# [1] 10\ntypeof(1.0)\n# [1] \"double\"\nlength(1.0)\n# [1] 1\ntypeof(c(\"foo\", \"bar\"))\n# [1] \"character\"\nlength(c(\"foo\", \"bar\"))\n# [1] 2\ntypeof(c(TRUE, FALSE))\n# [1] \"logical\"", size: 7.3pt)

这种向量只能有一种类型。

注意向量可以具有零长度：

#codeblock("i <- integer(0)\ntypeof(i)\n# [1] \"integer\"\ni\n# integer(0)\nlength(i)\n# [1] 0", size: 7.3pt)

我们可以使用 `[` 或 `[[` 检索（或在赋值中替换）向量中的元素：

#codeblock("a <- c(1,2,3)\na[2]\n# [1] 2\na[[2]]\n# [1] 2\na[2:3]\n# [1] 2 3\na[2:3] <- c(5,6)\na\n# [1] 1 5 6\na[[3]] <- 10\na\n# [1]  1  5 10", size: 7.3pt)

区别在于 `[` 可以作用于索引#emph[范围]（或多个索引），而 `[[` 作用于单个向量值。

=== B.2.2　异质向量：`list`

另一种向量类型是 `list`，它可以组合任何类型的元素：

#codeblock("l <- list(3, TRUE, \"foo\")\ntypeof(l)\n# [1] \"list\"\nlength(l)\n# [1] 3", size: 7.3pt)

对于列表，`[` 和 `[[` 之间还有进一步区别：单个 `[` 总是返回列表，而 `[[` 返回列表元素的#emph[内容]：

#codeblock("l[1]\n# [[1]]\n# [1] 3\nl[[1]]\n# [1] 3", size: 7.3pt)

对于替换，提供列表时可以使用 `[`，提供新值时使用 `[[`：

#codeblock("l[1:2] <- list(4, FALSE)\nl\n# [[1]]\n# [1] 4\n# \n# [[2]]\n# [1] FALSE\n# \n# [[3]]\n# [1] \"foo\"\nl[[3]] <- \"bar\"\nl\n# [[1]]\n# [1] 4\n# \n# [[2]]\n# [1] FALSE\n# \n# [[3]]\n# [1] \"bar\"", size: 7.3pt)

如果列表元素是#emph[有名称的]，如

#codeblock("l <- list(first = 3, second = TRUE, third = \"foo\")\nl\n# $first\n# [1] 3\n# \n# $second\n# [1] TRUE\n# \n# $third\n# [1] \"foo\"", size: 7.3pt)

我们可以使用 `l[["second"]]` 这样的名称，这可以缩写为

#codeblock("l$second\n# [1] TRUE\nl$second <- FALSE\nl\n# $first\n# [1] 3\n# \n# $second\n# [1] FALSE\n# \n# $third\n# [1] \"foo\"", size: 7.3pt)

这很方便，但也需要在 names 属性中进行名称查找（见下文）。

=== B.2.3　NULL 与删除列表元素

`NULL` 是 R 中的空值；它特殊在于不能在简单比较中使用：

#codeblock("3 == NULL # not FALSE!\n# logical(0)\nNULL == NULL # not even TRUE!\n# logical(0)", size: 7.3pt)

而必须使用 `is.null` 特殊处理：

#codeblock("is.null(NULL)\n# [1] TRUE", size: 7.3pt)

当我们想删除一个或多个列表元素时，可以创建一个不包含需要删除元素的新列表，如

#codeblock("m <- l[c(1,3)] # remove second, implicitly\nm\n# $first\n# [1] 3\n# \n# $third\n# [1] \"foo\"", size: 7.3pt)

但也可以把 `NULL` 赋给要消除的元素：

#codeblock("l$second <- NULL\nl\n# $first\n# [1] 3\n# \n# $third\n# [1] \"foo\"", size: 7.3pt)

=== B.2.4　属性

我们可以把任意元数据对象粘附到数据对象上，如

#codeblock("a <- 1:3\nattr(a, \"some_meta_data\") = \"foo\"\na\n# [1] 1 2 3\n# attr(,\"some_meta_data\")\n# [1] \"foo\"", size: 7.3pt)

这可以通过以下方式检索或替换：

#codeblock("attr(a, \"some_meta_data\")\n# [1] \"foo\"\nattr(a, \"some_meta_data\") <- \"bar\"\nattr(a, \"some_meta_data\")\n# [1] \"bar\"", size: 7.3pt)

本质上，对象的属性是一个命名列表，我们可以通过以下方式获取或设置整个列表：

#codeblock("attributes(a)\n# $some_meta_data\n# [1] \"bar\"\nattributes(a) = list(some_meta_data = \"foo\")\nattributes(a)\n# $some_meta_data\n# [1] \"foo\"", size: 7.3pt)

许多属性由 R 特殊处理，完整细节见 `?attributes`。现在解释其中一些特殊属性。

==== B.2.4.1　对象类与 `class` 属性

R 中每个对象“都有一个类”，意味着 `class(obj)` 返回带 `obj` 类的字符向量。有些对象具有#emph[隐式]类，如基本向量：

#codeblock("class(1:3)\n# [1] \"integer\"\nclass(c(TRUE, FALSE))\n# [1] \"logical\"\nclass(c(\"TRUE\", \"FALSE\"))\n# [1] \"character\"", size: 7.3pt)

但我们也可以显式设置类，使用 `attr` 或在表达式左侧使用 `class`：

#codeblock("a <- 1:3\nclass(a) <- \"foo\"\na\n# [1] 1 2 3\n# attr(,\"class\")\n# [1] \"foo\"\nclass(a)\n# [1] \"foo\"\nattributes(a)\n# $class\n# [1] \"foo\"", size: 7.3pt)

此时新设置的类覆盖先前的隐式类。这样，我们可以通过把类名附加到方法名后，为类 `foo` 添加方法：

#codeblock("print.foo <- function(x, ...) { \n    print(paste(\"an object of class foo with length\", length(x)))\n}\na # when not assigned, a is printed:\n# [1] \"an object of class foo with length 3\"", size: 7.3pt)

提供此类方法通常旨在创建更有用的软件，但同时可能使对象更加不透明。有时在移除 `class` 属性后打印对象，以查看对象“由什么组成”是有用的，如

#codeblock("unclass(a)\n# [1] 1 2 3", size: 7.3pt)

作为更精细的例子，考虑使用包 #strong[sf] 创建多边形的情形：

#codeblock("library(sf) |> suppressPackageStartupMessages()\np <- st_polygon(list(rbind(c(0,0), c(1,0), c(1,1), c(0,0))))\np\n# POLYGON ((0 0, 1 0, 1 1, 0 0))", size: 7.3pt)

它会打印众所周知的文本形式；要理解数据结构是什么样，我们可以使用

#codeblock("unclass(p)\n# [[1]]\n#      [,1] [,2]\n# [1,]    0    0\n# [2,]    1    0\n# [3,]    1    1\n# [4,]    0    0", size: 7.3pt)

==== B.2.4.2　`dim` 属性

`dim` 属性设置矩阵或数组维度：

#codeblock("a <- 1:8\nclass(a)\n# [1] \"integer\"\nattr(a, \"dim\") <- c(2,4) # or: dim(a) = c(2,4)\nclass(a)\n# [1] \"matrix\" \"array\"\na\n#      [,1] [,2] [,3] [,4]\n# [1,]    1    3    5    7\n# [2,]    2    4    6    8\nattr(a, \"dim\") <- c(2,2,2) # or: dim(a) = c(2,2,2)\nclass(a)\n# [1] \"array\"\na\n# , , 1\n# \n#      [,1] [,2]\n# [1,]    1    3\n# [2,]    2    4\n# \n# , , 2\n# \n#      [,1] [,2]\n# [1,]    5    7\n# [2,]    6    8", size: 7.3pt)

=== B.2.5　`names` 属性

命名向量把名称保存在 `names` 属性中。我们上面看到了列表的例子；数值向量的例子是：

#codeblock("a <- c(first = 3, second = 4, last = 5)\na[\"second\"]\n# second \n#      4\nattributes(a)\n# $names\n# [1] \"first\"  \"second\" \"last\"", size: 7.3pt)

其他名称属性包括 `matrix` 或 `array` 的 `dimnames`，它不仅命名维度，还命名每个维度关联值的标签：

#codeblock("a <- matrix(1:4, 2, 2)\ndimnames(a) <- list(rows = c(\"row1\", \"row2\"),\n                    cols = c(\"col1\", \"col2\"))\na\n#       cols\n# rows   col1 col2\n#   row1    1    3\n#   row2    2    4\nattributes(a)\n# $dim\n# [1] 2 2\n# \n# $dimnames\n# $dimnames$rows\n# [1] \"row1\" \"row2\"\n# \n# $dimnames$cols\n# [1] \"col1\" \"col2\"", size: 7.3pt)

data.frame 对象有行和列，各自都有名称：

#codeblock("df <- data.frame(a = 1:3, b = c(TRUE, FALSE, TRUE))\nattributes(df)\n# $names\n# [1] \"a\" \"b\"\n# \n# $class\n# [1] \"data.frame\"\n# \n# $row.names\n# [1] 1 2 3", size: 7.3pt)

=== B.2.6　使用 `structure`

编程时，在返回对象前添加或修改属性的模式极为常见，例如：

#codeblock("f <- function(x) {\n   a <- create_obj(x) # call some other function\n   attributes(a) <- list(class = \"foo\", meta = 33)\n   a\n}", size: 7.3pt)

最后两条语句可以缩并到：

#codeblock("f <- function(x) {\n   a <- create_obj(x) # call some other function\n   structure(a, class = \"foo\", meta = 33)\n}", size: 7.3pt)

其中函数 `structure` 对其第一个参数的对象添加、替换或（值为 `NULL` 时）移除属性。

== B.3　解剖 `MULTIPOLYGON`

我们可以使用上面的例子把具有 `MULTIPOLYGON` 的 `sf` 对象解剖成片段。假设我们使用 `nc` 数据集：

#codeblock("system.file(\"gpkg/nc.gpkg\", package = \"sf\") %>%\n    read_sf() -> nc", size: 7.3pt)

从 `nc` 的属性可以看出：

#codeblock("attributes(nc)\n# $names\n#  [1] \"AREA\"      \"PERIMETER\" \"CNTY_\"     \"CNTY_ID\"   \"NAME\"     \n#  [6] \"FIPS\"      \"FIPSNO\"    \"CRESS_ID\"  \"BIR74\"     \"SID74\"    \n# [11] \"NWBIR74\"   \"BIR79\"     \"SID79\"     \"NWBIR79\"   \"geom\"     \n# \n# $row.names\n#   [1]   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15\n#  [16]  16  17  18  19  20  21  22  23  24  25  26  27  28  29  30\n#  [31]  31  32  33  34  35  36  37  38  39  40  41  42  43  44  45\n#  [46]  46  47  48  49  50  51  52  53  54  55  56  57  58  59  60\n#  [61]  61  62  63  64  65  66  67  68  69  70  71  72  73  74  75\n#  [76]  76  77  78  79  80  81  82  83  84  85  86  87  88  89  90\n#  [91]  91  92  93  94  95  96  97  98  99 100\n# \n# $class\n# [1] \"sf\"         \"tbl_df\"     \"tbl\"        \"data.frame\"\n# \n# $sf_column\n# [1] \"geom\"\n# \n# $agr\n#      AREA PERIMETER     CNTY_   CNTY_ID      NAME      FIPS \n#      <NA>      <NA>      <NA>      <NA>      <NA>      <NA> \n#    FIPSNO  CRESS_ID     BIR74     SID74   NWBIR74     BIR79 \n#      <NA>      <NA>      <NA>      <NA>      <NA>      <NA> \n#     SID79   NWBIR79 \n#      <NA>      <NA> \n# Levels: constant aggregate identity", size: 7.3pt)

几何列名为 `geom`。当我们取出该列时，

#codeblock("nc$geom\n# Geometry set for 100 features \n# Geometry type: MULTIPOLYGON\n# Dimension:     XY\n# Bounding box:  xmin: -84.3 ymin: 33.9 xmax: -75.5 ymax: 36.6\n# Geodetic CRS:  NAD27\n# First 5 geometries:\n# MULTIPOLYGON (((-81.5 36.2, -81.5 36.3, -81.6 3...\n# MULTIPOLYGON (((-81.2 36.4, -81.2 36.4, -81.3 3...\n# MULTIPOLYGON (((-80.5 36.2, -80.5 36.3, -80.5 3...\n# MULTIPOLYGON (((-76 36.3, -76 36.3, -76 36.3, -...\n# MULTIPOLYGON (((-77.2 36.2, -77.2 36.2, -77.3 3...", size: 7.3pt)

我们看到一个具有以下属性的对象：

#codeblock("attributes(nc$geom)\n# $n_empty\n# [1] 0\n# \n# $crs\n# Coordinate Reference System:\n#   User input: NAD27 \n#   wkt:\n# GEOGCRS[\"NAD27\",\n#     DATUM[\"North American Datum 1927\",\n#         ELLIPSOID[\"Clarke 1866\",6378206.4,294.978698213898,\n#             LENGTHUNIT[\"metre\",1]]],\n#     PRIMEM[\"Greenwich\",0,\n#         ANGLEUNIT[\"degree\",0.0174532925199433]],\n#     CS[ellipsoidal,2],\n#         AXIS[\"geodetic latitude (Lat)\",north,\n#             ORDER[1],\n#             ANGLEUNIT[\"degree\",0.0174532925199433]],\n#         AXIS[\"geodetic longitude (Lon)\",east,\n#             ORDER[2],\n#             ANGLEUNIT[\"degree\",0.0174532925199433]],\n#     USAGE[\n#         SCOPE[\"Geodesy.\"],\n#         AREA[\"North and central America: Antigua and Barbuda - onshore. Bahamas - onshore plus offshore over internal continental shelf only. Belize - onshore. British Virgin Islands - onshore. Canada onshore - Alberta, British Columbia, Manitoba, New Brunswick, Newfoundland and Labrador, Northwest Territories, Nova Scotia, Nunavut, Ontario, Prince Edward Island, Quebec, Saskatchewan and Yukon - plus offshore east coast. Cuba - onshore and offshore. El Salvador - onshore. Guatemala - onshore. Honduras - onshore. Panama - onshore. Puerto Rico - onshore. Mexico - onshore plus offshore east coast. Nicaragua - onshore. United States (USA) onshore and offshore - Alabama, Alaska, Arizona, Arkansas, California, Colorado, Connecticut, Delaware, Florida, Georgia, Idaho, Illinois, Indiana, Iowa, Kansas, Kentucky, Louisiana, Maine, Maryland, Massachusetts, Michigan, Minnesota, Mississippi, Missouri, Montana, Nebraska, Nevada, New Hampshire, New Jersey, New Mexico, New York, North Carolina, North Dakota, Ohio, Oklahoma, Oregon, Pennsylvania, Rhode Island, South Carolina, South Dakota, Tennessee, Texas, Utah, Vermont, Virginia, Washington, West Virginia, Wisconsin and Wyoming - plus offshore . US Virgin Islands - onshore.\"],\n#         BBOX[7.15,167.65,83.17,-47.74]],\n#     ID[\"EPSG\",4267]]\n# \n# $class\n# [1] \"sfc_MULTIPOLYGON\" \"sfc\"             \n# \n# $precision\n# [1] 0\n# \n# $bbox\n#  xmin  ymin  xmax  ymax \n# -84.3  33.9 -75.5  36.6", size: 6.3pt)

当我们取第四个列表元素的#emph[内容]时，得到：

#codeblock("nc$geom[[4]] |> format(width = 60, digits = 5)\n# [1] \"MULTIPOLYGON (((-76.009 36.32, -76.017 36.338, -76.033 36...\"", size: 7.3pt)

这是一个（有类的）列表，

#codeblock("typeof(nc$geom[[4]])\n# [1] \"list\"", size: 7.3pt)

具有属性：

#codeblock("attributes(nc$geom[[4]])\n# $class\n# [1] \"XY\"           \"MULTIPOLYGON\" \"sfg\"", size: 7.3pt)

以及长度：

#codeblock("length(nc$geom[[4]])\n# [1] 3", size: 7.3pt)

长度表示外环的数量：多边形多部件可以由多个多边形组成。我们看到大多数县只有一个多边形：

#codeblock("lengths(nc$geom)\n#   [1] 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1\n#  [32] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 2 1 1 1 1 1\n#  [63] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 2 1 1\n#  [94] 1 2 1 1 1 1 1", size: 7.3pt)

多边形多部件是一个由多边形组成的列表：

#codeblock("typeof(nc$geom[[4]])\n# [1] \"list\"", size: 7.3pt)

而第四个多边形多部件的#emph[第一个]多边形又是一个列表，因为多边形有一个外环，#emph[可能]后跟多个内环（孔洞）：

#codeblock("typeof(nc$geom[[4]][[1]])\n# [1] \"list\"", size: 7.3pt)

我们看到它只包含一个环，即外环：

#codeblock("length(nc$geom[[4]][[1]])\n# [1] 1", size: 7.3pt)

我们可以通过以下方式打印类型、维度和第一组坐标：

#codeblock("typeof(nc$geom[[4]][[1]][[1]])\n# [1] \"double\"\ndim(nc$geom[[4]][[1]][[1]])\n# [1] 26  2\nhead(nc$geom[[4]][[1]][[1]])\n#       [,1] [,2]\n# [1,] -76.0 36.3\n# [2,] -76.0 36.3\n# [3,] -76.0 36.3\n# [4,] -76.0 36.4\n# [5,] -76.1 36.3\n# [6,] -76.2 36.4", size: 7.3pt)

现在我们可以例如把第三个坐标的纬度改为：

#codeblock("nc$geom[[4]][[1]][[1]][3,2] <- 36.5", size: 7.3pt)
