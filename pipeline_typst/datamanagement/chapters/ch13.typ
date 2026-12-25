#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(13, "网络数据", "Network Data")

在这最后一章关于高级数据类型的内容中，我们讨论社会科学家经常使用的另一种数据：网络。到目前为止，我们聚焦于覆盖彼此独立实体的数据集合：人、国家、选举或冲突事件。现在我们把视角扩展到除实体本身之外，还考察它们之间的关系。我们把这些关系表示为网络结构。

== 什么是网络数据？

网络是由实体（或节点）及其相互关系组成的结构。更正式地说，网络常称为“图”（graph），节点称为“顶点”（vertex），它们之间由“边”（edge）连接。例如，表示航空网络时，机场构成网络的实体，机场之间的直飞连接是连接这些实体的关系。图也可以表示社交网络，其中个人是网络的节点，相互认识的人之间存在边。图 13.1（左面板）展示了一个简单网络，由四个节点（A–D）和总共四条边组成。

#fig-box("13.1", fig-networks(), [无向图（左）与有向图（右）。])

在上面这个简单网络中，任意一对节点要么由边连接，要么不连接。这称为“无向”图，因为边不指向某个方向——它们只连接一对节点，如图 13.1（左）所示。无向图有许多应用；在社会网络分析中，它们可用于连接具有对称关系的个人，例如共同发表过一篇科学论文的人（Newman, 2004），或共同出演一部电影的人（Albert and Barabási, 2002）。不过对许多其他应用，节点之间的链接必须是有方向的，这称为“有向”图。这仅仅意味着给每条边指定方向。例如在图 13.1（右面板）中，可以看到有一条从 A 到 D 的边，但没有反方向的边；而在 A 与 B 之间两个方向都有边（显示为双向箭头）。有向网络可用于表示某种流动，例如国家之间的贸易流（Barbieri and Keshk, 2017），或一国对另一国的外国直接投资（Lee and Mitchell, 2012）。

许多情况下，仅有带顶点和边的网络还不够，我们还需要存储关于二者更多的信息。为此可以修改简单图模型，把附加信息附着到图中的顶点和边。图 13.2 说明了这一点：有一个含两个节点 A 和 D 的简单网络，每个节点对应一个城市。从 A 到 D 的有向边表示每天从 A 通勤到 D 工作的人。该网络包含关于城市和通勤连接的附加数据，即所谓“属性”（显示为图中的方框）。顶点属性中有每个城市的名称和人口信息，边属性中有通勤人数。

#fig-box("13.2", fig-net-attrs(), [带顶点属性和边属性的图。])

到目前为止，带边和属性的图只是概念数据模型——即关于数据长什么样的想法。实践中如何使用这个数据模型？换言之，如何把网络数据物理地存储在文件中？有两种方式：邻接矩阵（adjacency matrix）或邻接表（adjacency list）。两种情况下都把网络映射为看起来像表的东西。做到这一点后，就可以完全像本书前面章节那样使用这些表：存入文件，或放进表格数据库。先让我们看看邻接矩阵和邻接表如何工作。

邻接矩阵的想法很简单：创建一个方阵表，图中每个顶点对应一行和一列。表中的条目用于存储网络中边的信息，行对应边出发的节点，列对应边到达的节点。用图 13.1（右）的有向网络说明：邻接矩阵有四行四列。为表示有一条从 A 到 D 的边，在第一行第四列放值 1（图中其他边类似）：

#code-block("    A  B  C  D
A   0  1  0  1
B   1  0  1  0
C   1  0  0  0
D   0  0  0  0")

邻接矩阵格式易于理解，但有两个主要缺点。第一，回想第 3 章的建议：表应向下生长，而非横向扩展。邻接矩阵违反这一规则，因为向图添加顶点意味着向矩阵添加列。第二，使用邻接矩阵时添加属性非常困难。一旦想存储不同的边属性，单个矩阵就不可能做到，因为它对每个连接只保存一个值。因此对大多数应用来说邻接表更可取。

邻接表格式采用不同方法：它不列出所有可能的边对然后标示哪些相连，而只包含图中相连的那些边对。对图 13.1 的有向网络，邻接表如下：

#code-block("From  To
A     B
A     D
B     A
B     C
C     A")

该图有五条有向边，每条对应表中的一行。这种格式非常灵活：如果想添加更多顶点或边，只需向表插入更多行。此外，如果想给图添加边属性，只需在表中 `from` 和 `to` 列之外用单独列存储它们。边属性可以这样轻松容纳，而顶点属性通常存储在单独的顶点列表中，下面我们将这样做。

现在我们对网络概念以及如何用表存储它们已有足够知识。接下来快速看看本章的应用例子。

== 应用：贸易与民主

国际贸易格局是国际政治经济学的核心问题。在研究国家是否以及如何贸易时，我们主要感兴趣的不是单个国家及其特征，而是它们之间的互动。因此研究这一问题所需的数据最好表示为网络，其中国家是节点，国家间的贸易联系是边。本例研究一个重要问题：国家的民主水平如何决定它们之间的贸易量（Bliss and Russett, 1998）？分析数据来自两个不同来源。第一个是双边贸易数据集，最初由 Barbieri 等（2009）提出，后由 Barbieri 和 Keshk（2017）更新至 2014 年。该数据集利用不同来源，记录（除其他变量外）1870–2014 年间国家对的年度贸易量。因此数据集不是单个静态贸易网络，而是以年度观测捕捉国际贸易的时间演变。

数据仓库中的 `trade.csv` 文件包含贸易数据的简化版本。其格式对应于上面讨论的邻接表，因此两个国家之间的每条贸易联系构成一条观测。国家按战争相关因素（COW）编码体系编码（Correlates of War Project, 2008），该体系为独立国家分配唯一标识符 COW 代码。对贸易网络中的每条联系，连接的国家存储在 `ccode1` 和 `ccode2` 变量中。由于有年度观测，数据每行还有 `year` 变量。最后三个变量提供给定年份两国之间贸易量的信息：`smoothflow1` 是第一国从第二国进口的总量（百万美元），`smoothflow2` 是反方向的贸易流。两个值都随时间平滑处理（见 Barbieri and Keshk, 2017）。最后，`smoothtotrade` 是给定年份两国间平滑后的贸易总量，不分方向。

本章第二个数据集提供国家本身的信息，日后用来解释国家之间的贸易量。我们依赖哥德堡大学大型民主多样性（V-Dem）数据库的一个子集（Coppedge et al., 2019）。对我们目的最重要的是，V-Dem 提供对国家政治体制许多方面的汇总专家评估，可用来考察民主水平如何影响两国间的贸易。仓库中有 V-Dem 数据的简化版本，包含国家的年度观测，每个都以 `cowcode` 和 `year` 编码。注意 COW 代码有许多缺失值，因为 V-Dem 也追踪 COW 不视为独立国家的政治单位，因而没有 COW 标识符。我们用来测量国家民主水平的变量是 `v2x_polyarchy`，它在 0 到 1 范围上编码“选举民主”（关于该变量及数据集中其他变量的更多细节见 V-Dem 代码本）。文件中还有国家所属世界区域（`e_regiongeo`）以及人均 GDP（`e_migdppc`）。

贸易与 V-Dem 数据集共同构成本章将分析的（纵向）网络。贸易数据集是带附加边属性的邻接表，而 V-Dem 数据是带顶点属性的顶点列表。顶点由 COW 代码标识，因此可以轻松链接两个数据集。

== 用 igraph 在 R 中探索网络数据

处理网络时，需要能处理图结构并允许我们进行网络分析的工具包。R 的基本函数不能做到，因为它们主要为表格数据设计。不过 R 的若干扩展库提供处理网络数据的功能。最强大的之一是本课使用的 `igraph` 包。`igraph` 能读写不同网络数据格式，并允许在 R 中操作和分析网络。一如既往，先加载包：

#code-block("library(igraph)")

把网络载入 `igraph` 有不同方式。我们使用一个函数，提供边列表（贸易数据）和顶点列表，二者都是简单 R 数据框。在此之前，先把两个数据集导入 R。从贸易网络开始。需要注意，贸易数据集把缺失值存为 −9，因此导入时须显式定义这一点。此外还移除缺失值以及双边贸易量为 0 的条目，因为它们表明没有贸易发生，国家之间不连接：

#code-block("trade <- read.csv(file.path(\"ch13\", \"trade.csv.gz\"), na.strings = \"-9\")
trade <- subset(trade, !is.na(smoothtotrade) & smoothtotrade > 0)")

如果看看贸易数据集的摘要，会注意到几件事。毫不奇怪，即使移除了缺失联系，数据集仍然很大，包含约 50 万条观测。这是因为我们以年度估计观测国家对。为便于开始，只用贸易数据的一个子集简化练习：覆盖范围限制为 2014 年，只保留总贸易量至少 1 亿美元的联系：

#code-block("trade <- subset(trade, year == 2014 & smoothtotrade >= 100)")

接下来转向顶点列表，即 V-Dem 数据。将其作为数据框载入，限制到 2014 年，并移除 COW 代码缺失的观测，因为本练习不需要它们：

#code-block("vdem <- read.csv(file.path(\"ch13\", \"vdem.csv\"))
vdem <- subset(vdem, year == 2014 & !is.na(cowcode))")

在 `igraph` 中使用 V-Dem 数据之前，需要整理数据框的列。对边列表，`igraph` 期望前两列包含节点标识符——贸易数据框中已有。对顶点数据，`igraph` 要求第一列是节点标识符，因此需要把 COW 代码作为 `vdem` 的第一列：

#code-block("vdem <- subset(vdem,
select = c(\"cowcode\", \"country_name\", \"year\",
\"v2x_polyarchy\", \"e_regiongeo\"))")

现在两个数据框都应是正确格式，可以在 `igraph` 中从它们创建网络。看看如何工作。使用 `graph_from_data_frame()` 函数，它是 `igraph` 中构造网络的许多函数之一。它以边列表为主要参数，并（可选地）接受带顶点附加数据的顶点数据框。我们还通过把 `directed` 设为 FALSE 把网络定义为无向：

#code-block("tradenetwork <- graph_from_data_frame(trade, directed = F, vertices = vdem)")

这似乎不工作：`igraph` 抱怨贸易数据中有一些顶点未列在 `vdem` 中。原因是我们没有贸易数据中某些国家的 V-Dem 编码——其中许多是微型国家，V-Dem 未覆盖。因此把贸易网络限制为两个国家都有 V-Dem 数据的国家对：

#code-block("trade <- subset(trade, ccode1 %in% vdem$cowcode & ccode2 %in% vdem$cowcode)")

现在再次尝试构造网络：

#code-block("n <- graph_from_data_frame(trade, directed = F, vertices = vdem)")

现在有了 `igraph` 网络 `n`，可以对其应用网络专用函数。先看摘要：

#code-block("summary(n)
IGRAPH 5ad0bc2 UN-- 174 3456 --
+ attr: name (v/c), country_name (v/c), year (v/n), v2x_polyarchy (v/n),
| e_regiongeo (v/n), year (e/n), smoothflow1 (e/n), smoothflow2 (e/n),
| smoothtotrade (e/n)")

我们的网络是无向的（UN），有 174 个顶点和 3,456 条边——想检查的话可以用 `vcount(n)` 和 `ecount(n)` 计算这些数字。摘要还显示了为网络定义的属性。例如 `country_name` 是字符（c）类型的顶点属性（v），而 `smoothflow1` 是数值（n）类型的边属性（e）。

虽然 `igraph` 定义了自己的网络访问和修改方法，其中许多工作方式与 R 类似。例如 `V(n)` 给出对图中全部节点列表的访问，只需索引即可检索其中任何一个。下面的语句返回图中第一个顶点：

#code-block("V(n)[1]
+ 1/174 vertex, named, from 5ad0bc2:
[1] 700")

与数据框类似，可以用 `$` 运算符访问单个属性：

#code-block("V(n)[1]$country_name
[1] \"Afghanistan\"")

也可以用方括号运算符筛选节点子集，例如民主得分高于 0.9 的节点：

#code-block("V(n)[v2x_polyarchy > 0.9]
+ 7/174 vertices, named, from 5ad0bc2:
[1] 225 94 390 220 385 380 2")

对边而言，`E(n)` 函数作用相同。例如，它让我们找出 2014 年贸易总量最大的边：

#code-block("E(n)[which.max(E(n)$smoothtotrade)]
+ 1/3456 edge from 5ad0bc2 (vertex names):
[1] 710--2")

毫不奇怪，这是中国（COW 代码 700）与美国（COW 代码 2）之间的边。到目前为止，我们只用 `igraph` 检索本可从原始表提取的信息。该库真正的附加价值在于执行网络专用计算。其中之一是节点的“中心性”（centrality），网络分析中的关键概念。更中心的节点是与网络中其他节点连接更好的节点。中心性可以用不同方式计算。“度中心性”（degree centrality）是最简单的中心性度量之一，定义为一个节点与其他节点的链接数（“度”）。在 `igraph` 中，可以用 `degree()` 函数计算度中心性，如：

#code-block("degree(n)[1:3]
700 540 339
 13  29  13")

不过度中心性只考虑一个国家拥有的链接数，而不考虑它连接到的另一个国家。另一种中心性度量是特征向量中心性（eigenvector centrality），它给连接到其他高度中心国家的那些国家更高的中心性得分。换言之，它通过识别那些与贸易网络中若干其他有影响力参与者相连的国家来测量中心性。使用向量字段，可以在运行 `igraph` 中相应函数后提取中心性得分：

#code-block("ec <- eigen_centrality(n)$vector")

我们可以用这些中心性得分初步分析民主是否与一国在贸易网络中的位置有关。为此，绘制网络顶点的民主得分与刚计算的中心性度量的双变量图（见图 13.3）。

#fig-box("13.3", image("../figures/fig13-3.svg", width: 60%), [贸易网络中的民主水平与中心性。])

虽然图没有显示清晰模式，但线性拟合是正的。不过这一关系可能受混杂因素影响，因此下面作进一步分析。结束 `igraph` 讨论之前，让我们图形化考察贸易网络。整个网络大而密集连接，因此绘制整个网络用处不大。于是提取网络的一个子集（“子图”），只包含根据 V-Dem 区域编码（区域 18）位于南美洲的国家：

#code-block("sa <- induced_subgraph(n, V(n)[!is.na(e_regiongeo) & e_regiongeo == 18])")

这得到一个只含 12 个节点和 43 条边的小得多的图。绘图之前，定义两个稍后在图中使用的网络属性：第一，设置节点标签，即国家名；第二，定义边权重，以便区分高交易量的贸易关系与低交易量的关系：

#code-block("vertex_attr(sa, \"label\") <- V(sa)$country_name
edge_attr(sa, \"weight\") <- E(sa)$smoothtotrade")

可以对 `igraph` 网络应用通用的 `plot()` 函数并定义若干网络专用参数。特别地，我们为图使用预定义的布局函数，使通过高权重边（即彼此贸易量大）连接的节点彼此靠近。还把节点大小设为与其民主得分成比例，以便直观考察更民主的节点是否在网络中更中心：

#code-block("plot(sa,
layout = layout_with_gem,
vertex.size = 40*V(sa)$v2x_polyarchy,
vertex.color = \"white\")")

#fig-box("13.4", image("../figures/fig13-4.svg", width: 58%), [南美洲贸易网络。])

图 13.4 显示，就南美洲贸易而言，智利等一些国家是更中心的行为者。乍看之下似乎与民主水平有微弱关系，即较不民主的国家（委内瑞拉、厄瓜多尔、玻利维亚）更多位于网络边缘。不过这一关系仍待更系统地探索，这正是下一节要做的。

== 关系数据库中的网络数据

上面的例子用基于文件的工作流在 R 和 `igraph` 包中处理与分析网络数据。对更大更复杂的网络，把数据存入能处理大量数据并以不同格式提供给不同用户的数据库通常很有用。本章研究的贸易网络就是更复杂网络数据集的例子，因为其具有年度观测的纵向结构。上面的例子简单地用 2014 年网络快照回避了这一困难。现在转向数据库支持的架构，我们希望能处理整个数据集而不走捷径。

上一节看到，网络数据可以存储为表格数据，更准确说，是两张表的组合：邻接（边）列表和顶点列表。这使得很容易把这一架构迁移到关系数据库，类似前面章节的做法。假设 PostgreSQL 服务器正在运行，且你已为本章创建 `networkdata` 数据库，我们像之前那样连接：

#code-block("library(RPostgres)
db <- dbConnect(Postgres(),
dbname = \"networkdata\",
user = \"postgres\",
password = \"pgpasswd\")")

首先用 R 的 `dbWriteTable()` 函数导入贸易网络数据。注意要小心数据中缺失值的编码（−9），确保导入时被正确识别为 `NA` 值。

#code-block("trade <- read.csv(file.path(\"ch13\", \"trade.csv.gz\"), na.strings = \"-9\")
dbWriteTable(db, \"trade\", trade)")

对 V-Dem 数据集重复同样过程，它包含节点（国家）的附加属性，同样是年度值：

#code-block("vdem <- read.csv(file.path(\"ch13\", \"vdem.csv\"))
dbWriteTable(db, \"vdem\", vdem)")

贸易网络是无向图还是有向图？在上面 `igraph` 练习中，我们把它当作无向网络，国家之间是对称链接，每条链接表示具有给定总量的贸易关系。然而实际上数据集包含有向信息：两个国家 A 和 B 的 `smoothflow1` 与 `smoothflow2` 变量告诉我们 A 从 B 的进口量，反之亦然。贸易数据集只列出每条连接一次；例如美国（COW 代码 2）与加拿大（COW 代码 20）之间的边每年只出现一次，作为边 2 → 20，而 20 → 2 不作为单独条目列出。

如果想最小化数据文件大小，这种数据结构可能有用，但处理数据时不方便。因此，把贸易数据集变为真正的有向网络很有用，其中每条边有起点和终点，且只有一个属性——贸易量。如何做到？如果假设 `smoothflow1` 是主要边属性，可以保留现有条目，但必须把所有条目再次添加，方向相反且以 `smoothflow2` 作为边属性。下一行正是这样做的：

#code-block("dbExecute(db,
\"INSERT INTO trade (ccode1, ccode2, year, smoothflow1)
SELECT ccode2, ccode1, year, smoothflow2 FROM trade\")")

让我们过一遍语句的不同部分。整体上是一条 `INSERT` 语句，取一些数据加入 `trade` 表。重要的是，它指定新数据应插入表的四个列：`ccode1`、`ccode2`、`year` 和 `smoothflow1`。这些是我们想在带年度观测的有向网络中保留的变量。但要插入的数据是什么？就是整个 `trade` 表，只是列顺序颠倒：`ccode2` 作为 `ccode1` 插入，`ccode1` 作为 `ccode2`，`smoothflow2` 作为 `smoothflow1`，而 `year` 不变。这就是 `INSERT` 语句第二部分所做的：用对同一表的简单 `SELECT` 语句定义要插入的数据，并重排列使它们与现有表的列匹配。

继续之前，先清理表，删除不需要的列 `smoothflow2` 和 `smoothtotrade`：

#code-block("dbExecute(db,
\"ALTER TABLE trade
DROP COLUMN smoothflow2, DROP COLUMN smoothtotrade\")")

另外，贸易数据包含贸易量列有缺失值的条目，或贸易量为零的条目。后者等价于两国之间没有贸易联系，因此删除这些条目：

#code-block("dbExecute(db,
\"DELETE FROM trade WHERE smoothflow1 IS NULL OR smoothflow1 = 0\")")

最后，强烈建议为那些常用于连接表或检索和汇总数据的列建立索引：

#code-block("dbExecute(db, \"CREATE INDEX ON vdem (cowcode)\")
dbExecute(db, \"CREATE INDEX ON vdem (year)\")
dbExecute(db, \"CREATE INDEX ON trade (ccode1)\")
dbExecute(db, \"CREATE INDEX ON trade (ccode2)\")
dbExecute(db, \"CREATE INDEX ON trade (year)\")")

现在直接在数据库中计算一些简单网络统计量。记住 PostgreSQL 等关系数据库没有网络概念，因此不能简单用现有函数推导最短路径长度或中心性度量等网络统计量。不过可以用汇总函数计算不同节点的度中心性。回想度中心性是网络中入链或出链的数量。下面的语句为 2014 年、贸易量至少 1 亿美元的所有贸易链接计算该度量，按降序排列：

#code-block("deg <- dbGetQuery(db,
\"SELECT ccode1, count(*) AS indegree
FROM trade
WHERE year = 2014 AND smoothflow1 >= 100
GROUP BY ccode1
ORDER BY indegree DESC\")
deg[1:3,]
ccode1 indegree
1 710 128
2 2 115
3 750 102")

该语句选择 2014 年的贸易链接，为每个国家（`ccode1`）统计存在的链接数。回想贸易网络中的链接表示进口，意味着上面三个国家是拥有最多进口来源贸易伙伴的国家。例如中国从 128 个其他国家进口，每个国家至少 1 亿美元。类似地，可以把 `count()` 函数换成 `sum()`，以总进口量计算中心性：

#code-block("deg <- dbGetQuery(db,
\"SELECT ccode1, sum(smoothflow1) AS totalimports
FROM trade
WHERE year = 2014
GROUP BY ccode1
ORDER BY totalimports DESC\")
deg[1:3,]
ccode1 totalimports
1 2 2344005
2 710 2075854
3 255 1201135")

注意与使用 `igraph` 不同，我们不必把网络硬编码为例如只包含贸易量 1 亿美元以上的链接；而是可以根据需要动态提取网络的不同部分。这是处理更复杂网络数据的方便方式：完整数据集驻留在关系数据库中，动态提取快照在 `igraph` 或其他网络分析软件中分析。数据库还允许处理数据的时间序列性质。例如下面的代码计算美国随时间的度中心性（同样限制为至少 1 亿美元的链接）：

#code-block("deg <- dbGetQuery(db,
\"SELECT year, count(*) AS indegree
FROM trade
WHERE ccode1 = 2 AND smoothflow1 >= 100
GROUP BY year
ORDER BY year DESC\")
deg[1:7,]
year indegree
1 2014 115
2 2013 116
3 2012 117
4 2011 117
5 2010 118
6 2009 116
7 2008 122")

分析的最后一步，我们更系统地检验民主与贸易之间的联系。为此，以适合回归分析的方式提取网络数据。这里使用简单的二元组（dyadic）设置，把每条贸易链接当作单条观测。分析中，我们把从一国到另一国的贸易量建模为两国经济表现及其民主水平的函数。这是分析网络数据的一种简单方式；一个问题是它忽略了单个二元组之外的全部网络结构。例如在这种二元组分析中，我们把从 A 国到 B 国的进口视为独立于其他贸易流（如从 C 国到 B 国）。更复杂的网络模型可以容纳这些高阶依赖，虽然这会使估计困难得多（Ward et al., 2013）。

对简单二元组模型，必须把数据导出为单个数据框，使 R 能拟合回归模型。该数据框包含关于边和顶点的数据——本质上是本章所用顶点列表和边列表的组合。下面的语句中，我们用 `SELECT` 语句把数据库中的 `trade` 和 `vdem` 表合并成单个数据框。这里使用的连接操作基于 `trade` 表中的条目，并为每个二元组的第一国和第二国都追加 V-Dem 变量。注意我们把 V-Dem 表连接了两次到贸易链接：先为二元组中的第一国 `ccode1`，再为第二国 `ccode2`。因此必须为 V-Dem 表使用两个别名：`vdem1` 和 `vdem2`。还要注意，为使回归模型的估计更快，再次把数据限制为一年 `trade.year = 2014`；不过你可以去掉语句这一部分以获得整个时期的数据：

#code-block("tradedyads <- dbGetQuery(db,
\"SELECT
ccode1, ccode2, trade.year, smoothflow1,
vdem1.v2x_polyarchy AS polyarchy1,
vdem1.e_migdppc AS gdppc1,
vdem2.v2x_polyarchy AS polyarchy2,
vdem2.e_migdppc AS gdppc2
FROM
trade,
vdem vdem1,
vdem vdem2
WHERE
ccode1 = vdem1.cowcode AND
trade.year = vdem1.year AND
ccode2 = vdem2.cowcode AND
trade.year = vdem2.year AND
trade.year = 2014\")")

这种设计省略了彼此没有贸易的国家对。民主是否不仅影响贸易国之间的贸易量，还影响它们之间是否存在贸易联系？为检验这一点，需要构造包含所有可能二元组的数据集，即所有国家对，无论是否有贸易。对所有这些可能二元组，我们添加 V-Dem 关于经济表现和民主水平的数据，然后在回归模型中使用这些数据解释它们是否有贸易联系。

仔细看下面的语句之前，先想想如何生成这样的数据结构。策略分两步：第一，创建所有可能二元组的列表，不论它们之间是否发生贸易；第二，添加贸易链接数据，以便在完整二元组列表中识别实际存在贸易联系的案例。第一步：我们的 `vdem` 表（节点列表）包含样本中所有国家，每年观测一次。要创建所有可能二元组的列表，只需把表与自身连接。如下一条语句所示，`vdem` 表被使用两次：一次作为 `vdem1`，一次作为 `vdem2`。由于我们有年度观测的时间序列数据，必须确保只连接同一年份的观测（`vdem1.year = vdem2.year`），并排除国家到自身的链接（`vdem1.cowcode != vdem2.cowcode`），因为不能有连接一国自身的二元组。完整语句如下：

#code-block("alldyads <- dbGetQuery(db,
\"SELECT
vdem1.cowcode AS ccode1,
vdem2.cowcode AS ccode2,
vdem1.year,
vdem1.v2x_polyarchy AS polyarchy1,
vdem1.e_migdppc AS gdppc1,
vdem2.v2x_polyarchy AS polyarchy2,
vdem2.e_migdppc AS gdppc2
FROM
vdem vdem1,
vdem vdem2
WHERE
vdem1.year = vdem2.year AND
vdem1.cowcode != vdem2.cowcode AND
vdem1.year = 2014\")")

出于性能原因，再次把例子限制为 2014 年的观测。如你所见，这给出了一个有 30,102 条观测的大数据集，比原始贸易数据集多得多。这并不奇怪，因为后者只包含登记了某些贸易的国家对，而我们的数据集列出所有可能的国家对。

现在可以继续第二步：把 `trade` 表中的信息连接到完整二元组列表。下面的语句把上面生成临时虚拟表的代码作为 `SELECT` 语句的一部分。这在 SQL 中用 `WITH` 关键字完成。虚拟表称为 `dyads`，可以像真实表一样在主语句中使用：

#code-block("alldyads <- dbGetQuery(db,
\"WITH dyads AS
(SELECT
vdem1.cowcode AS ccode1,
vdem2.cowcode AS ccode2,
vdem1.year,
vdem1.v2x_polyarchy AS polyarchy1,
vdem1.e_migdppc AS gdppc1,
vdem2.v2x_polyarchy AS polyarchy2,
vdem2.e_migdppc AS gdppc2
FROM vdem vdem1, vdem vdem2
WHERE
vdem1.year = vdem2.year AND
vdem1.cowcode != vdem2.cowcode)
SELECT
dyads.ccode1,
dyads.ccode2,
dyads.year,
polyarchy1,
gdppc1,
polyarchy2,
gdppc2,
smoothflow1
FROM dyads LEFT JOIN trade ON
dyads.ccode1 = trade.ccode1 AND
dyads.ccode2 = trade.ccode2 AND
dyads.year = trade.year
WHERE dyads.year = 2014\")
dbDisconnect(db)")

语句最重要的部分是把 `dyads` 左连接到 `trade`——你可能记得，左连接保留第一张表的全部数据，并连接第二张表中满足连接条件（`ccode1`、`ccode2` 和 `year`）的条目。第二张表的字段（如 `smoothflow1`）对第一张表中没有匹配的行会填充为 `NULL` 值。这个例子再次把数据限制为 2014 年——去掉语句的 `LIMIT` 子句即可获得整个数据集。

这里生成的数据集可用于因变量是一对国家之间是否存在（0/1）贸易链接的分析。我们可以通过检验两国之间进口量是否为 `NA`（对应于 SQL 左连接生成的 `NULL` 值，表明贸易数据集中没有它们之间的链接）来动态生成这个二元因变量。

== 结果：贸易与民主

现在已从关系数据库提取两个数据集。第一个（`tradedyads`）只包含彼此有贸易的国家对，可用来研究民主水平如何影响它们之间的贸易量。`alldyads` 数据集是所有可能二元组的列表，用来分析民主对两国是否贸易的影响。第一个以贸易量为因变量的分析中，我们简单拟合线性回归模型，使用 log10 变换的 `smoothflow1` 变量作为因变量。第二个分析中，用带二元因变量的 logit 模型，当 `smoothflow1` 非 `NA` 时取 1，否则取 0。每个模型包含进口国（`polyarchy1`）和出口国（`polyarchy2`）的民主水平，以及它们的人均 GDP 值（对数变换）。

这里不展示回归表，而是以图形方式给出模型系数（图 13.5）。毫不奇怪，更富裕的国家进口和出口更多，GDP 变量的正系数显示了这一点。除此之外，民主影响贸易：二元组中两国越民主，它们彼此贸易的可能性越大（见 logit 模型的系数）。民主对贸易量的影响不那么明确，OLS 模型结果显示：虽然更民主的国家出口更多，但没有证据表明民主影响一国的进口量。

#fig-box("13.5", image("../figures/fig13-5.svg", width: 72%), [贸易与民主回归模型的系数图。])

== 小结与展望

社会科学中大量研究关注不同类型实体之间的关系，网络数据正是为此设计。网络由节点及其间链接组成，通常存储在邻接矩阵或邻接表中。我们看到后者格式灵活得多，且对应于设计良好的表格数据。更复杂的网络数据中节点和边带有附加属性，可以用节点和边分开的表来存储，并通过唯一节点标识符链接。

本章使用 R 的 `igraph` 包，它专为处理和分析网络数据以及创建灵活可视化而设计。由于这一特殊定位，它能生成网络专用度量，如网络节点的不同类型中心性。我们还讨论了如何在关系数据库中处理网络数据。这种方法的优势在于能利用索引等内置性能改进来处理大型网络数据集。上面的例子展示了如何在把数据保留在关系数据库中的同时，为分析生成不同类型的网络数据集。PostgreSQL 没有针对网络数据的图专用函数，但它在管理网络数据以及以不同方式塑造网络数据方面可能极有帮助。对你处理网络数据的工作，这里有一组建议：

- *始终优先使用邻接表格式：* 如上面例子所示，处理以邻接表而非矩阵形式出现的网络数据容易得多。邻接表符合“长”表格式，有许多优势。最重要的是，诸如每个节点邻居数之类的简单网络查询变成了简单的数据汇总操作，在 R 或 PostgreSQL 中都很容易完成。
- *为网络数据使用表格数据格式：* 与空间数据不同，专门针对网络数据的既定数据格式很少。多数情况下使用其他更通用的格式存储图信息，例如 XML、JSON 或 CSV 格式。这些格式通常是不错的选择，尽管它们不包含网络专用特性。例如像上面的例子那样，用表格数据格式时需要把数据集分发到不同文件中。
- *保持不同数据集（节点和边）一致：* 由于网络数据常分散在不同文件（节点和边）中，它们之间可能存在不一致。例如边列表中引用的节点可能在节点列表中缺失。`igraph` 等工具可以检测这些问题，在 PostgreSQL 中可以用主键和外键的参照完整性检查。
- *对大型网络，图数据库可能有用：* 可以把 PostgreSQL 等关系数据库用于大型网络数据集，从而利用参照完整性检查和索引。不过 PostgreSQL 局限于表格数据，没有任何处理图操作的功能——例如，很难找到给定节点的邻居的邻居。为此可以使用专为图设计的特殊数据库类型，如 Neo4j。
