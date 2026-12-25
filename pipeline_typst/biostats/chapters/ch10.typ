#import "../template.typ": *

= 第 10 章　网络与树


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/Darwin_Tree_1837_web.svg", height: 8cm))
]


网络和树常被用来表示关于某个生物系统的知识，也可以用来直接编码来自实验或研究中的观测结果。系统发生树早在达尔文那本著名笔记本上的简笔画之前就已被绘制出来，用以表示物种之间的家族关系和相似性关系；而正是那幅简笔画赋予了这些树以机制性的因果解释。网络中节点和边的含义可以各不相同，因此需要加以明确说明。例如，一个网络可能概括蛋白质之间的关系，如图 10.1 所示，其中节点可以代表基因或其编码的蛋白质，而边则可以代表直接的物理相互作用，或更抽象的、代表实验结果的“功能性”或“遗传性”相互作用。在本书中，我们基本上将 #emph[graph];（图）和 #emph[network];（网络）这两个术语互换使用。前者更能唤起人们对数学结构的联想，后者则更侧重于生物学上的解释。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-chemo-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.1　一个表示蛋白质之间两两关系的小型蛋白质—蛋白质网络。]]
]


我们在第 2 章中看到，可以将状态转移序列建模为马尔可夫链，它可以表示为边上带有权重的有向图。代谢通路中，节点是化学代谢物，边代表化学反应。突变历史树则被用于癌症基因组学中，以表示突变的谱系。


传播网络在研究传染病的流行病学中十分重要。由于真实的网络可能非常庞大，我们需要专门的方法来表示和可视化它们。本章将重点介绍如何把图整合到数据分析工作流程中。


== 10.1　本章目标


在本章中，我们将


- 使用图组件（边、顶点、布局）的形式化定义，了解如何利用邻接矩阵和边列表在 R 中对它们进行操作。
- 我们将把 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 的图对象转换为可以用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 按照 #strong[#link("https://bioconductor.org/packages/ggplot2/")[ggplot2];]; 的图层方式可视化的对象。我们还会尝试将协变量附加到图的边和节点上。
- 图是编码系统先验知识的有效方式，我们将看到如何通过把显著性得分映射到网络上以检测扰动#emph[热点];，从而从简单的基因集分析走向有意义的生物学建议。
- 我们将从 DNA 序列出发构建系统发生树，然后用专门设计的 R 包 #strong[#link("https://cran.r-project.org/web/packages/ape/")[ape];]; 和 #strong[#link("https://cran.r-project.org/web/packages/ggtree/")[ggtree];]; 对这些树进行可视化。
- 我们将把由微生物组 16S rRNA 数据构建的系统发生树与协变量结合起来，展示分类群之间的层级关系如何提高多重假设检验的效能。
- 一种称为最小生成树（MST）的特殊树对于检验图与其他协变量之间的关系非常有用。我们将了解如何实现不同版本的 Friedman-Rafsky 检验。我们将研究小鼠同窝仔中细菌的共现情况，以及 HIV 传染网络中毒株的相似性。


== 10.2　图


=== 10.2.1　什么是图？如何对它进行编码？


#strong[图];定义为两个集合的组合，通常记作 $( V \, E )$。其中，$V$ 是#strong[节点];或#strong[顶点];的集合，$E$ 是顶点之间#strong[边];的集合。$E$ 的每个元素都是一对节点，即由 $V$ 中的两个元素构成。表示图的一种直观方式是#strong[“从—到”];表示法。如果我们把顶点集合记作 $V = ( upright("A") \, upright("B") \, upright("C") \, dots.h )$，那么“从—到”（或#strong[边列表];）表示就是如下形式的表格。


```
  from to
1    A  B
2    B  C
3    A  E
4    C  D
5    E  F
```


“从—到”表中各行的顺序无关紧要。在#strong[有向图];（directed 或 oriented graph）中，边是有序对，即上表的第一行表示存在一条从 A 到 B 的边，但并未说明是否也存在从 B 到 A 的边——如果存在，则需要在表中单独用一行来表示。


在#strong[无向图];中，边是无序对，也就是说，从 A 到 B 的边与从 B 到 A 的边不加区分。无向图编码的是节点之间的对称关系，而有向图表示的是非对称关系。


重要的是不要把图与它的可视化混为一谈。我们可以像图 10.1 那样把图画在一个二维平面上，但这是可选的，而且并不唯一——同一个图总是有许多不同的画法。此外，在这样的可视化中，边也可能发生重叠，这取决于具体的图。图并不存在于物理空间中（无论是二维还是三维），它本质上只是节点和边的集合。


另一种与“从—到”表等价的表示方式是#strong[邻接矩阵];（adjacency matrix），它是一个方阵，行数（和列数）等于图中的节点数。矩阵中第 $i$ 行第 $j$ 列的元素非零，表示第 $i$ 个顶点与第 $j$ 个顶点之间存在一条边。


#callout("warning", [问题 10.1])[
对于无向图，邻接矩阵 $A$ 有什么特殊之处？

]


#callout("note", [解答])[
邻接矩阵是对称的，即 $M = M^T$。图 10.2 和图 10.3 给出了一个例子。#raw("g1"); 由下面的代码从一个“从—到”表（编码在两列矩阵 #raw("edges"); 中）生成。


```r
library("igraph")
edges = matrix(c(1,3, 2,3, 3,4, 4,5, 4,6), byrow = TRUE, ncol = 2)
g1 = graph_from_edgelist(edges, directed = FALSE)
vertex_attr(g1, name = "name") = 1:6
plot(g1, vertex.size = 25, edge.width = 5, vertex.color = "coral")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-igraphplot-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.2　一个节点已编号的小型无向图。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-adjmatrix-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.3　图 10.2 所示图的邻接矩阵是一个由 $0$ 和 $1$ 组成的对称 $n times n$ 矩阵，其中 $n$ 是节点数。]]
]

]


#callout("warning", [问题 10.2])[
除了上面问题 10.1 解答中所示的方法，你还能给出另一种从边列表数据框创建图的方法吗？

]


#callout("note", [解答])[
```r
edges = "1,3\n2,3\n3,4\n4,6\n4,5"
df = read.csv(textConnection(edges), header = FALSE)
sg = graph_from_data_frame(df, directed = FALSE)
sg
```


```
IGRAPH 8d89996 UN-- 6 5 -- 
+ attr: name (v/c)
+ edges from 8d89996 (vertex names):
[1] 1--3 2--3 3--4 4--6 4--5
```


通常，你会使用 #raw("read.csv"); 函数从单独的文件中读取“从—到”表。这里本书作者为了使示例更紧凑，选择直接在代码中创建字符串 #raw("edges");，并用函数 #raw("textConnection"); 将其转换为等价于文件的形式。记号 #raw("\"\\n\""); 表示换行。

]


==== 简单图的要素


- 节点或顶点。即图 10.2 中带有数字的彩色圆圈。
- 边或连接，即连接节点的线段，可以是有向的，也可以是无向的。
- 边属性，例如边的长度。在未特别指明时，我们假定所有边的长度都相同，通常为 1。例如，要计算图中两个节点之间的距离，我们把最短路径上各条边的长度加总起来。
- 边和节点属性：可选地，每条边或每个节点都可以映射到更多的连续型或分类型变量，例如类型、颜色、权重、边宽、节点大小、$. . .$ 几乎任何东西都可以放在这里，取决于具体应用和想要进行的计算。


我们也把带边长的有向图称为#strong[网络];。网络的邻接矩阵是一个 $n times n$ 矩阵，其中的正数对应于各条边的长度。


==== 基本概念


节点的#emph[度];是与它相连的边的数目。在有向图中，我们会针对入边和出边区分#emph[入度];和#emph[出度];。我们还可以进一步区分含有回路的有向图与不含回路的有向图（分别称为有环图和无环图）。


对于大型图，可以通过考察顶点度的分布来概括图的整体结构，还可以借助中心性和介数等度量来识别图中特别值得关注的区域或特定的节点和边。这些度量在多个软件包中都有提供（#strong[#link("https://cran.r-project.org/web/packages/network/")[network];];、#strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];];）。


如果边的数量与节点的数量处于同一数量级（记作 $\# E tilde.op O ( \# V )$），我们就称这个图是#strong[稀疏的];。有些图包含很多节点，例如，#strong[#link("https://bioconductor.org/packages/ppiData/")[ppiData];]; 包中就包含一个预测的蛋白质相互作用（#raw("ppipred");）图，涉及约 2500 个蛋白质、大约 20000 条边#footnote[基因和物种的系统发生树甚至可能要大得多。];。为这样的图存储一个完整的邻接矩阵需要超过 600 万个内存单元，其中大部分存储的都是 0。这是不必要的浪费。同一图的边列表表示则更为紧凑：它只在存在边的地方占用存储空间，在我们的例子中，这相当于 20000 个内存单元。边列表表示的一种特定选择是稀疏矩阵编码，例如 #strong[#link("https://cran.r-project.org/web/packages/Matrix/")[Matrix];]; 包中实现的那种。


另一方面，在#strong[稠密];图中，边的数量与潜在边的数量处于同一数量级，也就是节点数的平方（记作 $\# E tilde.op O ( \# V^2 )$。对于存储大型稠密图而言，内存空间可能成为一个问题。


==== 图布局


我们会看到几个例子，其中出于美观或实用的原因，同一幅图会以不同的方式绘制出来。这是通过选择#strong[图的布局];来实现的。


当边带有表示距离的长度时，对图进行二维表示的问题就等同于我们在第 9 章中看到的多维标度问题。它通常以类似的方式求解，即尽可能地把各个顶点散开。在边不带长度的简单情形下，算法可以采用不同的准则。Fruchterman 和 Reingold 的方法是一个基本的选择。它基于一个受物理学启发的模型，其中相似的点彼此吸引与排斥，就好像处于（牛顿）物理力的作用之下。


#callout("tip", [任务])[
使用 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包完成以下操作


- 创建一个包含 12 个节点和超过 50 条边的稠密随机图。
- 实验：用不同的布局绘制图——把节点放在圆周上，或者尽可能对称地呈现图，避免节点或边相互重叠。

]


==== 从数据构建图


通常，数据并不是以图的形式给出的。图或网络的表示往往是由其他类型的数据转换而来的结果。


#strong[由距离或相似性构建：];图可以通过二值化来简化对象之间的距离或相似性关系。如果两个对象相似或接近，就连接对应的节点，否则不连接。因此，输入是所有感兴趣对象对（基因、蛋白质、物种、表型、$. . .$）之间的相似性或距离度量，然后对其施加一个阈值。这组度量可以存放在一个稠密矩阵中，也可以在需要时即时计算。


#strong[二部图：];有些数据天然表现为两类对象之间的有无关系，例如加拉帕戈斯群岛上的雀科物种与岛屿（图 10.4），或者转录因子与其被认为结合的基因调控区。这类关系可以用 0/1 值编码在一个矩形矩阵中，其中行表示一类对象，列表示另一类。由此得到的图有两类节点，例如雀科物种节点和岛屿节点，并且边只能存在于不同类型的节点之间，例如一个分类单元与一个岛屿之间，而不能存在于分类单元之间，也不能存在于岛屿之间。图 10.4 中的边表示“栖息于”关系。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/BipartiteTaxa.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.4　这个#strong[二部];图把每个分类单元与其被观测到的地点连接起来。]]
]


#callout("warning", [问题 10.3])[
加载 #raw("finch.csv"); 数据，并尝试用绘图来突出它们代表一个二部网络这一事实。

]


#callout("note", [解答])[
以下代码的输出如图 10.5 所示。


```r
finch = readr::read_csv("../data/finch.csv", comment = "#", col_types = "cc")
finch
```


```
# A tibble: 122 × 2
   .tail .head             
   <chr> <chr>             
 1 C     Large ground finch
 2 D     Large ground finch
 3 E     Large ground finch
 4 F     Large ground finch
 5 G     Large ground finch
 6 H     Large ground finch
 7 I     Large ground finch
 8 J     Large ground finch
 9 L     Large ground finch
10 M     Large ground finch
# ℹ 112 more rows
```


```r
library("network")
finch.nw  = as.network(finch, bipartite = TRUE, directed = FALSE)
is.island = nchar(network.vertex.names(finch.nw)) == 1
plot(finch.nw, vertex.cex = 2.5, displaylabels = TRUE, 
     vertex.col = ifelse(is.island, "forestgreen", "gold3"),
     label= sub(" finch", "", network.vertex.names(finch.nw)))
finch.nw |> as.matrix() |> t() |> (\(x) x[, order(colnames(x))])()
```


```
                          A B C D E F G H I J K L M N O P Q
Large ground finch        0 0 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1
Medium ground finch       1 1 1 1 1 1 1 1 1 1 0 1 0 1 1 0 0
Small ground finch        1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 0 0
Sharp-beaked ground finch 0 0 1 1 1 0 0 1 0 1 0 1 1 0 1 1 1
Cactus ground finch       1 1 1 0 1 1 1 1 1 1 0 1 0 1 1 0 0
Large cactus ground finch 0 0 0 0 0 0 0 0 0 0 1 0 1 0 0 0 0
Large tree finch          0 0 1 1 1 1 1 1 1 0 0 1 0 1 1 0 0
Medium tree finch         0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0
Small tree finch          0 0 1 1 1 1 1 1 1 1 0 1 0 0 1 0 0
Vegetarian finch          0 0 1 1 1 1 1 1 1 1 0 1 0 1 1 0 0
Woodpecker finch          0 0 1 1 1 0 1 1 0 1 0 0 0 0 0 0 0
Mangrove finch            0 0 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0
Warbler finch             1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-finches-1-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.5　#raw("finches"); 图。有许多方法可以改进布局，包括更好地考虑该图的二部图性质。]]
]

]


#callout("warning", [问题 10.4])[
使用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 包绘制图 #raw("g1");，可选择布局以及 #raw("geom_edge_link");、#raw("geom_node_point"); 和 #raw("geom_node_text"); 等现成的几何对象。

]


#callout("note", [解答])[
以下代码的输出如图 10.6 所示。


```r
library("ggraph")
ggraph(g1, layout = "nicely") + 
  geom_edge_link() + 
  geom_node_point(size=6,color="#8856a7") + 
  geom_node_text(label=vertex_attr(g1)$name,  color="white")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-ggnetworkong1-1-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.6　一个 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 示例。]]
]

]


==== 一个例子：四状态马尔可夫链


在第 2 章中，我们看到了如何用马尔可夫链来概括核苷酸之间的转移（核苷酸被视为系统的状态）。这通常用图来示意。#strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包为图的“装饰”提供了许多选择：


```r
library("markovchain")
statesNames = c("A", "C", "G","T")
T1MC = new("markovchain", states = statesNames, transitionMatrix =
  matrix(c(0.2,0.1,0.4,0.3,0,1,0,0,0.1,0.2,0.2,0.5,0.1,0.1,0.8,0.0),
         nrow = 4,byrow = TRUE, dimnames = list(statesNames, statesNames)))
plot(T1MC, edge.arrow.size = 0.4, vertex.color = "purple",
     edge.arrow.width = 2.2, edge.width = 5, edge.color = "blue",
     edge.curved = TRUE, edge.label.cex = 2.5, vertex.size= 32,
     vertex.label.cex = 3.5, edge.loop.angle = 3,
     vertex.label.family = "sans", vertex.label.color = "white")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/MarkovACGT.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.7　一个四状态马尔可夫链，箭头表示状态之间可能的转移。]]
]


马尔可夫链是动态系统的简单模型，状态由图中的节点表示。转移矩阵给出了状态之间#strong[有向];边（箭头）上的权重。


#callout("warning", [问题 10.5])[
你认为这条马尔可夫链最终会停留在哪个状态？

]


#callout("note", [解答])[
除 C 之外的所有节点都有出边，C 只有入边和一条自环。因此，C 是一个吸收态。这条链上的任何过程迟早都会进入 C 并停留其中。

]


#callout("tip", [任务])[
+ 尝试修改你的 #raw("set.seed"); 函数的输入，看看图形是否随之改变。
+ 查看这个特定 #raw("plot"); 函数的帮助文档。
+ 重新绘制该图，并用绿色标注转移概率的边、用棕色标注顶点。

]


我们将在练习 10.3 中看到如何构建一个带注释的状态空间马尔可夫链图的完整示例。


=== 10.2.2　多层图：边和节点上的标签


下面是一个示例，展示如何绘制从 #link("https://string-db.org")[STRING]; 数据库下载的图，并在顶点上添加注释。


```r
datf = read.table("../data/string_graph.txt", header = TRUE)
grs = graph_from_data_frame(datf[, c("node1", "node2")], directed = FALSE)
E(grs)$weight = 1
V(grs)$size = centr_degree(grs)$res
ggraph(grs) +
  geom_edge_arc(color = "black",  strength = 0.05, alpha = 0.8)+
  geom_node_point(size = 2.5, alpha = 0.5, color = "orange") +
  geom_node_label(aes(label=vertex_attr(grs)$name), size = 3, alpha = 0.9, color = "#8856a7", repel = TRUE) 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-completechemokine-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.8　#raw("Yu et al. ( 2012 )"); 利用分选 T 细胞的差异表达模式发现的受扰动的趋化因子子网络。注意右下角 CXCR3、CXCL13、CCL19、CSCR5 和 CCR7 这些基因呈现的团块状（clique-like）结构。]]
]


图 10.8 展示了在乳腺癌转移研究中使用 GXNA #raw("( Nacu et al. 2007 )"); 发现、并由 #raw("Yu et al. ( 2012 )"); 报道的完整受扰动趋化因子子网络。


== 10.3　从基因集富集到网络


在第 8 章中，我们学习了寻找差异表达基因列表的方法。样本量小，再加上要控制较低的 FDR，往往导致检测差异表达的效能不足。因此，能够得到一份可以确信地判定为差异表达的长基因列表，起初算得上是一种成功。然而，要理解背后的生物学，仅凭一份显著分子的“清单”是远远不够的。


=== 10.3.1　利用预定义基因集的方法（GSEA）


最早的方法之一是在显著基因清单中寻找#strong[过度代表];（overrepresented）或#strong[富集];（enriched）的基因属性。这些基因类别通常基于基因本体（Gene Ontology，GO）分类（例如，参与器官生长的基因，或参与摄食行为的基因）。基因本体（GO）是描述基因及其产物的三个本体的集合。这些本体是具有有向无环图（DAG）结构的受控词汇表。最具体的术语位于图的叶子节点。GO 图由节点（这里是基因本体术语）和从更具体的术语（子节点）指向较不具体术语（父节点）的边组成，这些边通常是有向的。节点和边可以带有多个可可视化的属性。对实验中判定为显著的一组特定基因使用 GO 注释，其主要目的是寻找某个 GO 术语在该列表中的#strong[富集];，我们将在下文赋予这个术语统计学上的含义。此外还存在许多其他有用的基因集列表。


#callout("tip", [任务])[
找到一个有用的基因集数据库。

]


例如，#raw("MsigDB");分子特征数据库（Molecular Signature Database）#raw("( Liberzon et al. 2011 )");包含许多基因集，可以在 R 中通过 Bioconductor 包 #strong[#link("https://bioconductor.org/packages/GSEABase/")[GSEABase];]; 的函数 #raw("getBroadSets"); 来访问，大致如下：


```r
library("GSEABase")
## This requires a login to the website.
fl   =  "/path/to/msigdb_v5.1.xml"
gss  =  getBroadSets(fl) 
organism(gss[[1]])
table(sapply(gss, organism))
```


=== 10.3.2　基于双向表检验的基因集分析


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[]], [#strong[黄色]], [#strong[蓝色]], [#strong[红色]]),
  [显著], [25], [25], [25],
  [全集], [500], [100], [400],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 10.1　显著基因在三类基因中的分布（示例数据）。]]


这里，我们首先解释一种基本方法，通常称为 #strong[Fisher “精确”检验];或#strong[超几何检验];。


定义一个可能显著出现的候选基因全集；假设该全集的大小为 $N$。我们还有一份实际#strong[确实];显著的基因记录，假设其中有 $m$ 个。


我们用一个涉及盒中球的玩具模型来说明，共有 $N$ 个球，对应于基因全集中识别出的基因。这些基因被划分为不同的功能类别，假设共有 $N = 1 \, 000$ 个基因，其中 500 个是黄色，100 个是蓝色，400 个是红色。然后从中选出 $m = 75$ 个基因标记为#strong[显著];，假设在这些显著且令人感兴趣的基因中，有 25 个黄色、25 个红色和 25 个蓝色。那么蓝色类别是否被富集或过度代表了呢？


我们使用这种超几何双向表检验，以考虑到某些类别数量极多而另一些类别较为稀少的事实。


#callout("warning", [问题 10.6])[
运行一个包含 20,000 次模拟的蒙特卡洛实验，在“显著集合中没有任何类别被过度代表”这一原假设下，计算出现 25 个蓝色的显著性 p 值。

]


#callout("note", [解答])[
在原假设下，这 75 个对象按如下方式从我们的不均匀盒子中随机抽取：


```r
universe = c(rep("Yellow", 500), rep("Blue", 100), rep("Red", 400))
countblue = replicate(20000, {
  pick75 = sample(universe, 75, replace = FALSE)
  sum(pick75 == "Blue")
})
summary(countblue)
```


```
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
  0.000   6.000   7.000   7.482   9.000  18.000 
```


图 10.9 中的直方图表明，在原模型下出现高达 25 的数值将是极其罕见的。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-histblue-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.9　我们可以看到，即使在 20000 次模拟中，也没有任何蓝色计数接近 25。我们可以拒绝“这一事件是偶然发生的”，并得出结论：蓝色是#strong[富集];的。]]
]

]


在一般情况下，基因全集是一个装有 $N$ 个球的罐子，如果我们随机抽取 $m$ 个球，而其中蓝球的比例为 $k \/ N$，那么我们期望在容量为 $k$ 的一次抽取中看到 $k m \/ N$ 个蓝球。


=== 10.3.3　显著子图与高得分模块


我们手头可用的不只是基因本体（Gene Ontology）。有许多不同的基因网络数据库，我们可以从中选择一个#strong[已知骨架];图，然后把差异表达实验得到的 p 值等显著性得分投影到这个图上。我们将沿着 #raw("Ideker et al. ( 2002 )"); 最早提出的一个思路展开，#raw("Nacu et al. ( 2007 )"); 对此作了进一步发展。一个经过精心实现并包含许多改进的工具是 Bioconductor 包 #strong[#link("https://bioconductor.org/packages/BioNet/")[BioNet];]; #raw("( Beisser et al. 2010 )");。这些方法都是在带得分的骨架网络中搜索那些看起来受到特别强烈#strong[扰动];的子图或模块。


网络中的每个基因节点都被赋予一个得分，该得分既可以由 t 统计量计算，也可以由 p 值计算。通路中往往同时包含上调基因和下调基因；正如 #raw("Ideker et al. ( 2002 )"); 所指出的，这可以通过取检验统计量的绝对值，或者直接使用由 p 值计算出的得分来体现#footnote[我们需要类似 $- log p$ 这样的函数，使得小的 p 值对应大的得分。];。#raw("Beisser et al. ( 2010 )"); 对基因的 p 值建模，方式与我们在第 6 章中相同：即未受扰动基因的 p 值服从均匀分布，而受扰动基因的 p 值不服从均匀分布，二者构成一个混合模型。我们按照 #raw("Pounds and Morris ( 2003 )"); 的做法，用 Beta 分布对数据中的信号（即 p 值）进行建模。


给定节点得分函数之后，我们就在图中搜索连通的“热点”，即综合得分较高的基因子图。


==== 使用子图搜索算法


众所周知，在一般的图中寻找得分最大的子图通常是难以求解的（我们说这是一个 NP 难问题），因此人们提出了各种近似算法。#raw("Ideker et al. ( 2002 )"); 建议使用模拟退火，但这种方法速度慢，而且往往产生难以解释的大子图。#raw("Nacu et al. ( 2007 )"); 从一个种子顶点出发，围绕它逐步扩展。#raw("Beisser et al. ( 2010 )"); 则从所谓的最小生成树（MST）开始搜索，这是一种我们将在本章后面研究的图结构。


=== 10.3.4　BioNet 实现的示例


为了说明这一方法，我们展示来自 #strong[#link("https://bioconductor.org/packages/BioNet/")[BioNet];]; 包的数据。


#aside-note[#raw("interactome"); 数据包含网络的一个连通分量，由 2034 种不同的基因产物和 8399 个相互作用构成。这就是我们将要使用的骨架图，参见 #raw("Beisser et al. ( 2010 )");。]


#raw("dataLym"); 包含 3583 个基因的相关 p 值和 $t$ 统计量，你可以按如下方式访问它们并进行分析：


```r
library("BioNet")
library("DLBCL")
data("dataLym")
data("interactome")
interactome
```


```
A graphNEL graph with undirected edges
Number of Nodes = 9386 
Number of Edges = 36504 
```


```r
pval = dataLym$t.pval
names(pval)  =  dataLym$label
subnet = subNetwork(dataLym$label, interactome)
subnet = rmSelfLoops(subnet)
subnet
```


```
A graphNEL graph with undirected edges
Number of Nodes = 2559 
Number of Edges = 7788 
```


==== 拟合 Beta-均匀分布模型


$
f ( x \| a \, pi_0 ) = pi_0 + ( 1 - pi_0 ) a x^(a - 1) #h(2em) 0 < x lt.eq 1 \; #h(0em) 0 < a < 1
$



$
f d r
$



这些 p 值符合我们在 中研究过的那类混合模型：来自原假设的均匀分布成分，其概率为 ；以及一个 Beta 分布（与 成正比），对应于备择假设 的 p 值。以 为 0.001 运行该模型：


#aside-note[该软件包实际上给 $pi_0$ 起了另一个名字：它使用 $lambda$，并称之为混合参数（mixing parameter）。]


```r
fb = fitBumModel(pval, plot = FALSE)
fb
```


```
Beta-Uniform-Mixture (BUM) model

3583 pvalues fitted

Mixture parameter (lambda): 0.482
shape parameter (a):        0.180
log-likelihood:         4471.8
```


```r
scores=scoreNodes(subnet, fb, fdr = 0.001)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-plotFITBum-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.10　qq 图展示了 beta-均匀混合模型对数据的拟合质量。红色点的 x 坐标是来自 Beta 分布的理论分位数，y 坐标是观测到的分位数。蓝色线表明该模型拟合得很好。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-histFITBum-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.11　p 值各混合成分的直方图，Beta 成分为红色，均匀成分为蓝色，$pi_0$ 是分配给原假设成分的混合比例，该成分的分布应当是均匀的。]]
]


然后我们运行一个启发式搜索来寻找得分较高的子图：


```r
hotSub  =  runFastHeinz(subnet, scores)
hotSub
```


```
A graphNEL graph with undirected edges
Number of Nodes = 149 
Number of Edges = 234 
```


```r
logFC=dataLym$diff
names(logFC)=dataLym$label
```


#callout("warning", [问题 10.7])[
我们用以下代码绘制了图 10.12：


```r
plotModule(hotSub, layout = layout.davidson.harel, scores = scores,
                  diff.expr = logFC)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-plotBioNet-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.12　在 ABC 与 GCB 型 B 细胞淋巴瘤之间差异表达富集程度最高的子图。节点以红色和绿色着色：绿色表示在 ACB 中上调，红色表示在 GBC 中上调。节点的形状表示得分：矩形表示负得分，圆形表示正得分。]]
]


使用函数 #raw("igraph.from.graphNEL"); 对模块对象进行变换，并按照 10.2.2 节所示的方法用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 绘图。

]


== 10.4　系统发生树


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/SameTreePhyl.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.13　作为数学对象，层次聚类树（第 5 章中研究过）与系统发育树是相同的。它们都是末端带有标签的#strong[有根二叉];树。]]
]


图在生物学中一个非常重要的应用是构建系统发育树。树是没有#strong[环];（cycle，即回路的正式说法，无论是自环还是经过多个顶点的环）的图。系统发育树通常是有根二叉树，只有末端对应现存#footnote[由于这些类群是现存的，树的表示方式通常使所有叶子到根的距离都相同。];类群的叶子才带有标签。内部节点对应#strong[祖先];序列，这些序列必须从末端的#strong[现存];数据中推断出来。许多方法利用来自不同物种或群体的比对 DNA 序列来推断或估计树。树的末端通常称为 #strong[OTU];（操作分类单元，Operational Taxonomic Units）。这类分析中关注的统计#strong[参数];就是这棵叶子带有 OTU 标签的有根二叉树（详见 #raw("Holmes ( 1999 , 2003b )");）。


==== HIV 的例子


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/hivtreeplos.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.14　这棵系统发育树描述了非洲不同 HIV/SIV 毒株的历史 #raw("( Wertheim and Worobey 2009 )");，\[图片来源\]。]]
]


HIV 是一种通过快速进化来保护自身的病毒（几个月内就可能出现多个突变）。因此它的进化可以被实时追踪；而大型生物的进化则经历了数百万年。构建 HIV 树有医学上的用途，例如检测和理解耐药性。这些树是针对单个基因估计的。不同基因可能表现出不同的进化历史，从而产生不同的#strong[基因树];。图 10.14 中的系统发育树显示了病毒从猴子跨种传播到人类的时间点 #raw("( Wertheim and Worobey 2009 )");。


==== 系统发育中的特殊元素


- 大多数系统发育树都以有根的形式展示，“根”通常通过在树的末端加入一个外群来确定，我们稍后会看到。
- 源自这一共同祖先的性状称为同源的（做群体研究的遗传学家用“血统同一”，identity by descent，IBD 来代替同源这一术语）。
- 树上由共同祖先定义的姐妹群称为分支（clade）或单系群，它们拥有的共同点不仅仅是#emph[相似性];。


=== 10.4.1　进化的马尔可夫模型。


为了从树末端收集的现存数据推断祖先物种中发生了什么，我们必须对替换和缺失随时间发生的方式做出假设。我们所用的模型都是马尔可夫模型，并且被称为时间齐次的：突变率在整个历史中保持恒定。


==== 连续马尔可夫链与生成矩阵


我们将使用图 10.7 中在状态 \[A,C,G,T\] 上的马尔可夫链；不过现在我们假设状态的改变（即突变）发生在随机时刻。这些突变事件之间的间隔服从指数分布。这类连续时间马尔可夫链具有以下性质：


- #strong[无记忆性];。$P ( Y ( u + t ) = j #h(0em) \| #h(0em) Y ( t ) = i )$不依赖于$t$之前的时刻。
- #strong[时间齐次性];。概率$P ( Y ( h + t ) = j thin \| thin Y ( t ) = i )$不依赖于$t$，而依赖于$h$（事件之间的时间间隔），以及$i$和$j$。
- #strong[线性性];。瞬时转移速率具有近似线性的形式


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
P_(i j) ( h ) & = q_(i j) h + o ( h ) \, quad upright("对所有 ") j eq.not i\

P_(i i) ( h ) & = 1 - q_i ( h ) + o ( h ) \, #h(2em) upright("其中 ") q_i = sum_(j eq.not i) q_(i j) .
$, text(size: 9pt)[(10.1)])]



$q_(i j)$被称为瞬时转移速率。这些速率定义出的矩阵如表 10.2 所示。


- 指数分布。假设各次改变之间的时间服从指数分布。


#align(center)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    align: center,
    table(
      columns: 5,
      align: center + horizon,
      inset: 4pt,
      stroke: 0.4pt + luma(180),
      [$Q$], [A], [T], [C], [G],
      [A], [$-3 alpha$], [$alpha$], [$alpha$], [$alpha$],
      [T], [$alpha$], [$-3 alpha$], [$alpha$], [$alpha$],
      [C], [$alpha$], [$alpha$], [$-3 alpha$], [$alpha$],
      [G], [$alpha$], [$alpha$], [$alpha$], [$-3 alpha$],
    ),
    table(
      columns: 5,
      align: center + horizon,
      inset: 4pt,
      stroke: 0.4pt + luma(180),
      [$Q$], [A], [T], [C], [G],
      [A], [$-alpha - 2 beta$], [$beta$], [$beta$], [$alpha$],
      [T], [$beta$], [$-alpha - 2 beta$], [$alpha$], [$beta$],
      [C], [$beta$], [$alpha$], [$-alpha - 2 beta$], [$beta$],
      [G], [$alpha$], [$beta$], [$beta$], [$-alpha - 2 beta$],
    ),
  )
  #v(0.45em)
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    #text(size: 9pt, fill: luma(55))[表 10.2　Jukes–Cantor 模型（左）与 Kimura 模型（右）的瞬时转移速率矩阵。$alpha$ 为 Jukes–Cantor 模型中每个位点的总突变速率参数；在 Kimura 模型中，$alpha$ 与 $beta$ 分别对应转换与颠换的速率参数。]
  ]
]


即瞬时改变概率矩阵，称为#strong[生成元（generator）];。在最简单的模型——称为 Jukes-Cantor 模型——中，所有突变都是等可能的（见表 10.2 左侧）。一个稍微更灵活的模型称为 Kimura 模型，见表 10.2 右侧。


#callout("warning", [问题 10.8])[
为什么说 Kimura 模型更灵活？

]


#callout("note", [解答])[
Jukes-Cantor 模型只有一个参数，该模型假设所有转换和颠换都是等可能的。而在 Kimura 模型中，转换有一个参数，颠换（嘌呤与嘧啶之间发生的突变，或反之）有另一个参数。

]


#callout("note", [术语提示])[
这里的“转换”（transition）指嘌呤内部（A↔G）或嘧啶内部（C↔T）的突变；而前文讨论马尔可夫链时，转移矩阵包含任意状态变化的全部概率。
]


最灵活的模型称为广义时间可逆（GTR）模型，它有 6 个自由参数。下面我们将展示一个例子：根据这些生成模型，从一棵已知的树出发模拟数据。


=== 10.4.2　模拟数据并绘制树


假设我们已经知道自己的系统发育树，想要模拟核苷酸沿这棵树的演化过程。首先我们使用 #raw("ggtree"); 将树 #raw("tree1"); 可视化，加载树和相关的包：


```r
library("phangorn")
library("ggtree")
load(file.path(DATA,"tree1.RData"))
```


#callout("tip", [任务])[
使用 #raw("ggtree"); 函数绘制 #raw("tree1");；将树的末端（tips）设为绿色三角形，祖先节点设为红色圆圈。

]


```r
ggtree(tree1, lwd = 2, color = "darkgreen", alpha = 0.8, right = TRUE) +
  geom_tiplab(size = 7, angle = 90, offset = 0.05) +
  geom_point(aes(shape = isTip, color = isTip), size = 5, alpha = 0.6)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-Atree1b-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.15　这就是我们用作 #emph[真实]; 参数的树。我们从根开始逐个生成核苷酸，并把它们“投掷”到树上。突变以与边长成比例的概率沿分支发生。]]
]


现在我们从树中生成一些序列。每条序列都从根处随机生成的一个新核苷酸字母开始；当我们沿树向下时可能发生突变。在图 10.16 中可以看到，各种颜色出现的比例并不相等，因为根处的频率被设定为不同于均匀分布，参见下面的代码。


```r
seqs6 = simSeq(tree1, l = 60, type = "DNA", bf = c(1, 1, 3, 3)/8, rate = 0.1)
seqs6
```


```
6 sequences with 60 character and 27 different site patterns.
The states are a c g t 
```


```r
mat6df = data.frame(as.character(seqs6))
p = ggtree(tree1, lwd = 1.2) + geom_tiplab(aes(x = branch), size = 5, vjust = 2)
gheatmap(p, mat6df[, 1:60], offset = 0.01, colnames = FALSE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-ggtreeAlignment-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.16　左边的树被用来按照 Jukes-Cantor 模型生成右边的序列。在根处生成的核苷酸频率相当不均衡，#raw("A"); 和 #raw("C"); 生成的频率较低。当序列沿树向下传递时会发生突变，而且突变更可能发生在较长的分支上。]]
]


#callout("warning", [问题 10.9])[
对上面的代码进行实验。修改 #raw("simSeq"); 函数中的 #raw("bf"); 和 #raw("rate"); 参数，使突变更容易发生。你认为用非常高的突变率生成的序列会让推断生成它们的树变得更容易吗？

]


#callout("note", [解答])[
非常高的突变率会导致突变相互覆盖，从而使推断更加困难。当然，存在一个最佳区间，因为必须发生一些突变我们才能分辨出树的分支。经过一定的时间和一定数量的突变之后，可能就很难看出根处发生了什么。详见 #raw("Mossel ( 2003 )");。

]


#callout("warning", [问题 10.10])[
#strong[估计偏差：距离被低估。];#linebreak(); 1）如果我们只用简单的汉明距离来统计两条序列之间发生改变的次数，但这两条序列之间已经发生了大量演化改变，为什么我们会低估序列之间的距离？#linebreak(); 2）演化距离较小时，这种偏差会更大吗？

]


上面介绍的标准马尔可夫演化模型使我们能够改进这些估计。


=== 10.4.3　估计系统发育树


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/Magnify.svg", width: 45%))
]


#aside-note[“在解决这类问题时，最关键的是要能够反向推理。这是一种非常有用、也非常容易掌握的本领，但人们很少练习它。在日常生活中，正向推理更为实用，于是反向推理便被忽视了。能够进行综合推理的人，比能够进行分析推理的人多出五十倍”。#strong[夏洛克·福尔摩斯（Sherlock Holmes）];]


当真实的树参数已知时，上述概率化的进化生成模型告诉我们，在序列中应当预期出现什么样的模式。正如前几章所见，统计学的意义就在于从数据出发，反推出对参数的合理估计；在这里，树本身、分支长度，甚至进化速率，都可以被视为参数。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-igraphsteiner-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.17　一棵 Steiner 树，内部点用方块表示。构造经过外部点 1、2、5、6 的最短树的方法，是创建两个内部（“祖先”）点 3 和 4。]]
]


估计的方法有多种：树的“构建”也不例外，以下是几种主要方法：


#strong[非参数估计：简约树]; 简约法是一种非参数方法，它使解释数据所需的改变次数最小化，其解与 Steiner 树问题的解相同（见图 10.17）。


#strong[参数估计：最大似然树]; 要用最大似然或贝叶斯方法来估计树，需要一个能够整合突变速率与分支边长的分子进化模型。最大似然估计（例如 #raw("Phyml");、#raw("FastML");、#raw("RaxML");）使用高效的优化算法，在模型假设下使树的似然最大化。


#strong[树的贝叶斯后验分布]; 贝叶斯估计方面，MrBayes #raw("( Ronquist et al. 2012 )"); 和 BEAST #raw("( Bouckaert et al. 2014 )"); 都使用 MCMC 来寻找系统发育树的后验分布。贝叶斯方法并未直接集成到 R 中，用户需要导入由蒙特卡洛方法生成的树的集合，以便对它们进行汇总并做出置信性陈述，简单示例参见 #raw("Chakerian and Holmes ( 2012 )");。


#strong[半参数方法：基于距离的方法]; 这些方法称为邻接法（Neighbor Joining）和 UPGMA，与我们在第 5 章已经遇到的层次聚类算法颇为相似。不过，其距离估计步骤使用了表 10.2 中的参数化进化模型；这正是我们称该方法为“半参数”的“参数”部分。


邻接法算法本身使用 Steiner 点作为两个合并点的汇总，并像层次聚类那样迭代进行。它的计算速度可以相当快，常被用作更耗时方法的一个良好起点。


让我们从数据 #raw("seqs6"); 出发估计树，使用基于单参数 Jukes-Cantor 模型的 DNA 距离的 #raw("nj");（邻接法），并用 #raw("ggtree"); 函数绘制图 10.18：


```r
tree.nj = nj(dist.ml(seqs6, "JC69"))
ggtree(tree.nj) + geom_tiplab(size = 7) 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-njtree1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.18　用邻接法构建的树计算速度非常快，常被用作更昂贵的估计方法（如最大似然法或简约法）的初始值。]]
]


#callout("warning", [问题 10.11])[
基于 #raw("seqs6"); 数据计算 tree1 的最大似然得分，并将其与邻接法树的得分进行比较。

]


#callout("note", [解答])[
```r
fit = pml(tree1, seqs6, k = 4)
```

]


#callout("warning", [问题 10.12])[
当我们拥有比对好的氨基酸序列并希望据此推断一棵树时，我们使用（$20 times 20$）转移矩阵。估计系统发生的方法非常相似。请在 phangorn 中用从 #link("https://www.hiv.lanl.gov/content/sequence/NEWALIGN/align.html")[https:\/\/www.hiv.lanl.gov/content/sequence/NEWALIGN/align.html]; 下载的 HIV 氨基酸序列试一试。

]


树估计的质量取决于每个分类单元的序列数量以及与根的距离。我们可以通过参数自助法和非参数自助法，或者使用 MCMC 进行贝叶斯树估计，来评估估计的质量。关于如何可视化和比较树的抽样分布的示例，参见 #raw("Chakerian and Holmes ( 2012 )");。


=== 10.4.4　应用于 16S rRNA 数据


在第 5 章中，我们看到了如何使用概率聚类方法对 16S rRNA 序列进行去噪。现在我们可以重新加载这些去噪后的序列，并在构建它们的系统发生树之前进行预处理#footnote[为了保留全部信息并能够比较来自不同实验的序列，我们直接用序列本身作为它们的标签#raw("( Callahan et al. 2017 )");。];。


```r
library("dada2")
seqtab = readRDS(file.path(DATA,"seqtab.rds"))
seqs = getSequences(seqtab)
names(seqs) = seqs
```


使用像 16S rRNA 基因这样被充分研究的标记基因座的好处之一，是能够对测序得到的变异进行分类学归类。#strong[#link("https://bioconductor.org/packages/dada2/")[dada2];]; 为此包含了一种朴素贝叶斯分类器方法 #raw("( Wang et al. 2007 )");。该分类器将序列变异与已分类序列的训练集进行比较。这里我们使用 RDP v16 训练集 #raw("( Cole et al. 2009 )");#footnote[参见 dada2 网站上的下载链接：#link("https://benjjneb.github.io/dada2/training.html")[https:\/\/benjjneb.github.io/dada2/training.html];];。例如，这样的分类代码可能如下所示。


```r
fastaRef = "../tmp/rdp_train_set_16.fa.gz"
taxtab = assignTaxonomy(seqtab, refFasta = fastaRef)
```


由于 #raw("assignTaxonomy"); 函数需要运行一段时间，上面的代码不是实时执行的，这里我们加载一个先前计算好的结果，即一张包含分类学信息的数据表：


```r
taxtab = readRDS(file.path(DATA,"taxtab16.rds"))
dim(taxtab)
```


```
[1] 268   6
```


#callout("warning", [问题 10.13])[
使用 R 的管道操作符 #raw("|>"); 写出一行代码，只显示分类学信息的前 6 行，且不带行名。

]


#callout("note", [解答])[
```r
head(taxtab) |> `rownames<-`(NULL)
```


```
     Kingdom    Phylum          Class         Order          
[1,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
[2,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
[3,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
[4,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
[5,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
[6,] "Bacteria" "Bacteroidetes" "Bacteroidia" "Bacteroidales"
     Family               Genus        
[1,] "Porphyromonadaceae" NA           
[2,] "Porphyromonadaceae" NA           
[3,] "Porphyromonadaceae" NA           
[4,] "Porphyromonadaceae" "Barnesiella"
[5,] "Bacteroidaceae"     "Bacteroides"
[6,] "Porphyromonadaceae" NA           
```

]


#callout("warning", [问题 10.14])[
分类学信息与系统发育信息有什么区别？

]


请注意，由于 #raw("seqs"); 数据是随机生成的，它们比我们实际需要处理的真实数据要“干净”得多。


尤其是，自然存在的原始序列必须进行#strong[比对];（alignment）。这是必要的，因为某些序列中常常会有额外的核苷酸，这是所谓的 #emph[indel];（插入/缺失）事件的结果#footnote[核苷酸被删除或插入，而究竟发生了哪一种往往很难区分。];。此外还会发生突变，表现为一个核苷酸被另一个核苷酸替换。


下面是一个例子，展示#strong[比对];后序列的前几个字符的样子：


```r
readLines(file.path(DATA,"mal2.dna.txt")) |> head(12) |> cat(sep="\n")
```


```
    11   1620
Pre1        GTACTTGTTA GGCCTTATAA GAAAAAAGT- TATTAACTTA AGGAATTATA
Pme2        GTATCTGTTA AGCCTTATAA AAAGATAGT- T-TAAATTAA AGGAATTATA
Pma3        GTATTTGTTA AGCCTTATAA GAGAAAAGTA TATTAACTTA AGGA-TTATA
Pfa4        GTATTTGTTA GGCCTTATAA GAAAAAAGT- TATTAACTTA AGGAATTATA
Pbe5        GTATTTGTTA AGCCTTATAA GAAAAA--T- TTTTAATTAA AGGAATTATA
Plo6        GTATTTGTTA AGCCTTATAA GAAAAAAGT- TACTAACTAA AGGAATTATA
Pfr7        GTACTTGTTA AGCCTTATAA GAAAGAAGT- TATTAACTTA AGGAATTATA
Pkn8        GTACTTGTTA AGCCTTATAA GAAAAGAGT- TATTAACTTA AGGAATTATA
Pcy9        GTACTCGTTA AGCCTTTTAA GAAAAAAGT- TATTAACTTA AGGAATTATA
Pvi10       GTACTTGTTA AGCCTTTTAA GAAAAAAGT- TATTAACTTA AGGAATTATA
Pga11       GTATTTGTTA AGCCTTATAA GAAAAAAGT- TATTAATTTA AGGAATTATA
```


我们将使用 #strong[#link("https://bioconductor.org/packages/DECIPHER/")[DECIPHER];]; 包#raw("( Wright 2015 )");对 #raw("seqs"); 数据进行多重比对：


```r
library("DECIPHER")
alignment = AlignSeqs(DNAStringSet(seqs), anchor = NA, verbose = FALSE)
```


我们使用 #strong[#link("https://cran.r-project.org/web/packages/phangorn/")[phangorn];]; 包来构建最大似然树（在 GTR 模型下），但会以邻接法树作为起点。


```r
phangAlign = phangorn::phyDat(as(alignment, "matrix"), type = "DNA")
dm = phangorn::dist.ml(phangAlign)
treeNJ = phangorn::NJ(dm)   # Note: tip order != sequence order
fit = phangorn::pml(treeNJ, data = phangAlign)
fitGTR = update(fit, k = 4, inv = 0.2)
fitGTR = phangorn::optim.pml(fitGTR, model = "GTR", optInv = TRUE,
         optGamma = TRUE,  rearrangement = "stochastic",
         control = phangorn::pml.control(trace = 0))
```


== 10.5　将系统发育树整合进数据分析


现在，我们需要把系统发育树和去噪后的序列丰度，与所提供的关于读段来源样本的补充信息结合起来。这些关于样本的信息通常以电子表格（或 #raw(".csv");）的形式提供，有时被称为 #emph[meta]; 数据（元数据）#footnote[我们认为在这里使用前缀 #emph[meta]; 并无帮助，反而可能造成混淆：关于样本的数据就是数据而已。];。#strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 提供的专用容器和访问器使这一数据整合步骤变得更容易。


下面的一系列步骤包含若干数据清理和重组任务——应用统计中枯燥但必要的一部分——最终创建出对象 #raw("ps1");。


```r
samples = read.csv("../data/MIMARKS_Data_combined.csv", header = TRUE)
samples$SampleID = paste0(gsub("00", "", samples$host_subject_id), 
                          "D", samples$age-21) 
samples = samples[!duplicated(samples$SampleID), ] 
stopifnot(all(rownames(seqtab) %in% samples$SampleID))
rownames(samples) = samples$SampleID 
keepCols = c("collection_date", "biome", "target_gene", "target_subfragment", 
  "host_common_name", "host_subject_id", "age", "sex", "body_product", "tot_mass",
  "diet", "family_relationship", "genotype", "SampleID") 
samples = samples[rownames(seqtab), keepCols] 
```


样本—序列特征表、样本（元）数据、序列的分类信息以及系统发育树，被合并为一个单一对象，如下所示：


```r
library("phyloseq")
pso = phyloseq(tax_table(taxtab), 
               sample_data(samples),
               otu_table(seqtab, taxa_are_rows = FALSE), 
               phy_tree(fitGTR$tree))
```


我们已经遇到过若干将异构数据集组合成特殊数据类的例子，这些数据类能够自动完成数据集各部分之间的关联并保持其一致性（例如，在第 8 章中，当我们研究 #raw("pasilla"); 数据时）。


#callout("tip", [任务])[
查看 #strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 的详细#link("https://joey711.github.io/phyloseq/tutorials-index.html")[文档];。尝试一些过滤操作。例如，创建一个数据子集，其中包含树、分类单元丰度表，以及仅针对读数超过 5000 的样本的样本信息和分类单元信息。

]


这可以用一行代码完成：


```r
prune_samples(rowSums(otu_table(pso)) > 5000, pso)
```


```
phyloseq-class experiment-level object
otu_table()   OTU Table:         [ 268 taxa and 10 samples ]
sample_data() Sample Data:       [ 10 samples by 14 sample variables ]
tax_table()   Taxonomy Table:    [ 268 taxa by 6 taxonomic ranks ]
phy_tree()    Phylogenetic Tree: [ 268 tips and 266 internal nodes ]
```


我们还可以进行其他的数据变换，同时保持所有数据组件之间链接的完整性。


#callout("warning", [问题 10.15])[
下面这几行代码是做什么的？


```r
prevalence = apply(X = otu_table(pso),
                   MARGIN = ifelse(taxa_are_rows(pso), yes = 1, no = 2),
                   FUN = function(x) {sum(x > 0)})
prevdf = data.frame(Prevalence = prevalence,
                    TotalAbundance = taxa_sums(pso),
                    tax_table(pso))
tab = table(prevdf$Phylum)
keepPhyla = names(tab)[tab>5]
prevdf1   = subset(prevdf,   Phylum %in% keepPhyla)
ps2v      = subset_taxa(pso, Phylum %in% keepPhyla)
```

]


可以使用条形图来绘制某些细菌的丰度。#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 表达式已被硬编码为 #strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 包中一些合适的一行式调用。此外还有一个基于浏览器的交互式 #link("http://joey711.github.io/shiny-phyloseq/")[Shiny-phyloseq]; 工具 #raw("( McMurdie and Holmes 2015 )");。更多细节请参阅在线小插图（vignettes）。


=== 10.5.1　分层多重检验


假设检验可以识别出丰度与所关注样本变量相关的单个细菌。一种标准做法与我们在第 6 章中已经见过的方法非常相似：对每个分类单元分别计算检验统计量；然后联合调整 p 值，以确保错误发现率（FDR）的上界。然而，这一流程并没有利用被检验假设之间的结构。例如，如果我们观察到某一种 Ruminococcus 物种与年龄强相关，而其生物学原因其实位于属的水平，那么我们就会预期其他物种也存在这样的关联。为了整合这类信息，#raw("Benjamini and Yekutieli ( 2003 )"); 和 #raw("Benjamini and Bogomolov ( 2014 )"); 提出了一种分层检验流程：只有当更高层级的分类群被发现存在关联时，才对更低层级的分类群进行检验。在许多相关物种都带有微弱信号的情况下，这种信息汇集能够提高检验功效。


我们将这一方法用于检验微生物丰度与年龄之间的关联。我们使用数据对象 #raw("ps1");，它与前文的 #raw("pso"); 类似，但经过了额外的变换和过滤步骤。我们还需要应用 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包中提供的归一化方案（该包在第 8 章中讨论过）：对 RNA-Seq 数据遵循 #raw("Love et al. ( 2014 )");，对由 16S rRNA 产生的计数数据遵循 #raw("McMurdie and Holmes ( 2014 )");。


```r
library("DESeq2")
ps1 = readRDS(file.path(DATA,"ps1.rds"))
ps_dds = phyloseq_to_deseq2(ps1, design = ~ ageBin + family_relationship)
```


```
In chunk 'deseq-transform': Warning in DESeqDataSet(se, design = design, ignoreRank): some variables indesign formula are characters, converting to factors
```


```r
geometricmean = function(x)
   if (all(x == 0)) { 0 } else { exp(mean(log(x[x != 0]))) }
geoMeans = apply(counts(ps_dds), 1, geometricmean)
ps_dds = estimateSizeFactors(ps_dds, geoMeans = geoMeans)
ps_dds = estimateDispersions(ps_dds)
abund = getVarianceStabilizedData(ps_dds)
```


我们使用 #strong[#link("https://cran.r-project.org/web/packages/structSSI/")[structSSI];]; 包来执行分层检验 #raw("( Sankaran and Holmes 2014 )");。为了便于打印输出，我们首先缩短这些分类单元的名称：


```r
rownames(abund) = substr(rownames(abund), 1, 5) |> make.names(unique = TRUE)
```


我们接下来要进行的分层检验流程与标准的多重假设检验有所不同：单变量检验不仅针对每个分类单元进行，还要针对每个更高层级的分类群进行。为此有一个辅助函数 #raw("treePValues"); 可供使用：它需要一个编码了父子关系的边列表作为输入，其中第一行指定根节点。


```r
library("structSSI")
el = phy_tree(ps1)$edge
el0 = el
el0 = el0[rev(seq_len(nrow(el))), ]
el_names = c(rownames(abund), seq_len(phy_tree(ps1)$Nnode))
el[, 1] = el_names[el0[, 1]]
el[, 2] = el_names[el0[, 2]]
unadj_p = treePValues(el, abund, sample_data(ps1)$ageBin)
```


现在我们可以使用分层检验流程来进行 FDR 计算。检验结果保证能控制 FDR 的若干变体，只是控制的层级有所不同；具体细节可参见 #raw("( Benjamini and Yekutieli 2003 ; Benjamini and Bogomolov 2014 ; Sankaran and Holmes 2014 )");。


#callout("tip", [任务])[
请尝试运行下面的代码，其中包括会打开一个浏览器窗口的交互式绘图命令：


```r
hfdr_res = hFDR.adjust(unadj_p, el, 0.75)
summary(hfdr_res)
#plot(hfdr_res, height = 5000) # not run: opens in a browser
```

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/structssi-screenshot.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.19　一棵子树的屏幕截图，其中包含许多经分层检验程序判定为丰度存在差异的微生物。当前用户正将鼠标悬停在与微生物 GCGAG.33 相关联的节点上，这会使调整后的 p 值（0.029）显示出来。]]
]


该图会在新的浏览器窗口中打开——图 10.19 展示了一棵子树的静态截图。节点按 p 值着色，从蓝色到橙色，分别代表从最强到最弱的关联。灰色节点从未经过检验，这是为了把检验功效集中在更有希望的子树上。纵览整棵树后可以清楚地看到，年龄组与分类群丰度之间的关联只存在于少数几个孤立的分类群中，而且在这些群中相当强。为了给这些结果提供背景信息，我们可以检索被拒绝的假设所对应的分类地位。


```r
library("dplyr")
options(digits = 3)
tax = tax_table(ps1)[, c("Family", "Genus")] |> data.frame()
tax$seq = rownames(abund)
hfdr_res@p.vals$seq = rownames(hfdr_res@p.vals)
left_join(tax, hfdr_res@p.vals[,-3]) |>
  arrange(adjp) |> head(9) |> dplyr::select(1,2,4,5)
```


```
              Family       Genus hypothesisName hypothesisIndex
1 Porphyromonadaceae        <NA>           <NA>              NA
2 Porphyromonadaceae        <NA>           <NA>              NA
3 Porphyromonadaceae        <NA>           <NA>              NA
4 Porphyromonadaceae Barnesiella           <NA>              NA
5     Bacteroidaceae Bacteroides           <NA>              NA
6 Porphyromonadaceae Barnesiella           <NA>              NA
7      Rikenellaceae   Alistipes           <NA>              NA
8 Porphyromonadaceae        <NA>           <NA>              NA
9 Porphyromonadaceae        <NA>           <NA>              NA
```


看起来，关联最强的细菌都属于 #emph[Lachnospiraceae];（毛螺菌科）。


== 10.6　最小生成树


一种非常简单而有用的图是所谓的#strong[最小生成树];（#strong[MST];）。给定一组顶点，#strong[生成树];是至少经过所有点一次的树。图 10.20 给出了一些例子。在给定顶点间距离的情况下，MST 就是总长度最小的生成树（见图 10.20）。


贪心算法很适合用来计算 MST，R 中有许多实现：#strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 中的 #raw("mstree");、#strong[#link("https://cran.r-project.org/web/packages/ape/")[ape];]; 中的 #raw("mst");、#strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 中的 #raw("spantree");，以及 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 中的 #raw("mst");。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch10/fig-graphs-MST-1.svg", width: 100%),
    image("../figures/ch10/fig-graphs-MST-2.svg", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.20　同一组六个顶点的两棵生成树。如果使用二维平面上各点之间的欧氏距离，那么蓝色的图就是最小生成树。]]
]


这里我们将取来自世界各地患者的 HIV 毒株之间的 DNA 序列距离，并据此构建它们的最小生成树。结果如图 10.21 所示。


```r
load(file.path(DATA, "dist2009c.RData"))
country09 = attr(dist2009c, "Labels")
mstree2009 = ape::mst(dist2009c)
gr09 = graph_from_adjacency_matrix(mstree2009, mode = "undirected")
ggraph(gr09, layout="fr") +
  geom_edge_link(color = "black",alpha=0.5) +
  geom_node_point(aes(color = vertex_attr(gr09)$name), size = 2) +
  geom_node_text(aes(label = vertex_attr(gr09)$name), color="black",size=2) +
  theme_void() +
  guides(color=guide_legend(keyheight=0.1,keywidth=0.1,
      title="Countries"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-HIVMSTi-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.21　根据 2009 年采集的、来源国家已知的样本中 HIV 序列之间的 DNA 距离计算得到的最小生成树，数据发布于 #raw("HIVdb"); 数据库 #raw("( Rhee et al. 2003 )");。]]
]


#callout("warning", [问题 10.16])[
重新绘制网络图，但将 #raw("geom_node_text"); 替换为能够相互排斥的标签，以尽量减少节点标签的重叠。

]


#callout("note", [解答])[
见图 10.22。也许一种更好的（或补充性的）做法是，先把那些彼此非常接近且来自同一国家的顶点聚成一类。


```r
library("ggraph")
ggraph(gr09, layout="fr") +
  geom_edge_link(color = "black",alpha=0.5) +
  geom_node_point(aes(color = vertex_attr(gr09)$name), size = 2) +
  geom_node_label(aes(label = vertex_attr(gr09)$name), color="black",size=2,repel=TRUE) +
  theme_void() +
  guides(color=guide_legend(keyheight=0.1,keywidth=0.1,
      title="Countries"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-graphs-networklabelrepel-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.22　问题 10.16 的解答。]]
]

]


更好的做法或许是使用一种能结合已知地理坐标的#strong[图布局];。这样，我们也许就能看出病毒如何借助旅行者的流动在世界范围内实现远距离传播。我们引入各国的近似坐标，然后对其进行轻微的#strong[抖动];以减少重叠。


```r
library("rworldmap")
mat = match(country09, countriesLow$NAME)
coords2009 = data.frame(
  lat = countriesLow$LAT[mat],
  lon = countriesLow$LON[mat],
  country = country09)
layoutCoordinates = cbind(
  x = jitter(coords2009$lon, amount = 15),
  y = jitter(coords2009$lat, amount = 8))
labc = names(table(country09)[which(table(country09) > 1)])
matc = match(labc, countriesLow$NAME)
dfc = data.frame(
  latc = countriesLow$LAT[matc],
  lonc = countriesLow$LON[matc],
  labc)
dfctrans = dfc
dfctrans[, 1] = (dfc[,1] + 31) / 93
dfctrans[, 2] = (dfc[,2] + 105) / 238
Countries = vertex_attr(gr09)$name 

ggraph(gr09, layout=layoutCoordinates) +
  geom_node_point(aes(color=Countries),size = 3, alpha=0.75) +
  geom_edge_arc(color = "black", alpha = 0.5, strength=0.15) +
  geom_label(data=dfc, aes(x=lonc, y=latc, label=labc, fill=labc),
             colour="white", alpha=0.8, size=3, show.legend=F) +
  theme_void()  
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-HIVmap-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.23　HIV 病例之间的最小生成树。病例的地理位置经过抖动处理以减少重叠。以 HIV 毒株之间的 DNA 序列距离作为无向最小生成树算法的输入。]]
]


最小生成树算法的输入是一个距离矩阵，或是一个带有长度边属性的图。图 10.23 展示了 HIV 病例之间的最小生成树，其毒株信息来自 HIVdb 数据库\@HIVdb。DNA 距离采用 Jukes-Cantor 突变模型计算。


#callout("warning", [问题 10.17])[
上述分析给出的是一个#strong[无向];连接网络；实际上，最小生成树的若干实现（例如 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 中的 #raw("mstree");）会给出一条穿过各点的有向路径，这可以为疾病（表面上的）传播提供有意义的信息。请为上述地图制作一个有向网络版本。

]


MST 是一种简单的非参数检验的有用组成部分，可用于检测映射到其顶点上的各因子之间的差异。


=== 10.6.1　基于 MST 的检验：Friedman–Rafsky 检验


基于图的两样本检验#footnote[用于探究两个样本是否来自同一分布的检验。];由 Friedman 和 Rafsky #raw("( Friedman and Rafsky 1979 )"); 提出，是 Wald-Wolfowitz 游程检验的推广（见图 10.24）。在前面的例子中，图的顶点关联着诸如来源国之类的协变量。这里我们要检验该协变量是否与图结构显著#strong[相关联];。


#strong[Friedman-Rafsky]; 检验在最小生成树上检验两个或多个样本的分离情况。它的构想是对单变量 Wald-Wolfowitz 游程检验的推广。假设我们比较两个样本，比如男性和女性，其坐标代表某个感兴趣的测量值。我们像图 10.24 那样把两组分别涂成蓝色和红色，Wald-Wolfowitz 检验寻找同一种颜色的长游程，因为那表明两组具有不同的均值。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-WWtest-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.24　在一维的两样本非参数 Wald-Wolfowitz 检验中，观察游程的数量可以判断两组是否具有相同的分布。]]
]


我们不再寻找同一类型的连续取值（“游程”），而是统计同一类型相连节点的数量。


最小生成树构建完成后，根据分类变量的不同水平为顶点赋予“颜色”。我们把两个节点具有相同因子变量水平的边称为#strong[纯];边。我们用 $S_O$，即#strong[纯];边的数量，作为检验统计量。为了评估当各组具有相同分布时，我们观测到的值是否可能出于偶然，我们随机置换顶点标签（颜色），并重新统计纯边的数量。这种标签交换会重复多次，从而得到 $S$ 的原分布。


=== 10.6.2　示例：小鼠之间共享的细菌


这里我们以一组小鼠样本为例来说明这一思想，这些小鼠的粪便接受了微生物组成分析。我们读入一个包含许多小鼠和许多分类单元的数据集，计算 Jaccard 距离，然后使用 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包中的 #raw("mst"); 函数。我们用相关的协变量为图添加注释，如下面的代码所示：


```r
ps1  = readRDS(file.path(DATA,"ps1.rds"))
sampledata = data.frame( sample_data(ps1))
d1 = as.matrix(phyloseq::distance(ps1, method="jaccard"))
gr = graph_from_adjacency_matrix(d1,  mode = "undirected", weighted = TRUE)
net = igraph::mst(gr)
V(net)$id = sampledata[names(V(net)), "host_subject_id"]
V(net)$litter = sampledata[names(V(net)), "family_relationship"]
```


我们根据 igraph 生成的最小生成树创建一个 #raw("ggraph"); 对象，然后将其绘制出来，如图 10.25 所示。


```r
ggraph(net, layout="fr")+
  geom_edge_arc(color = "darkgray") +
  geom_node_point(aes(color = id, shape = litter)) + 
  theme(legend.position="bottom")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-mstplot-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.25　基于 Jaccard 相异度的最小生成树，并用小鼠 ID 和窝别因子进行了注释]]
]


现在我们计算该检验的原分布和 p 值，这已在 #strong[phyloseqGraphTest]; 包中实现：


```r
library("phyloseqGraphTest")
gt = graph_perm_test(ps1, "host_subject_id", distance="jaccard",
                     type="mst",  nperm=1000)
gt$pval
```


```
[1] 0.000999
```


我们可以用下面的命令查看通过置换生成的原分布的完整直方图：


```r
plot_permutations(gt)
```


```
In chunk 'fig-mstJaccard': Warning: `qplot()` was deprecated in ggplot2 3.4.0.ℹ The deprecated feature was likely used in the phyloseqGraphTest package.  Please report the issue to the authors.
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-mstJaccard-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.26　由基于 Jaccard 相似度的最小生成树所得网络中纯边数量的置换直方图。]]
]


==== 骨架图的不同选择


定义边的骨架图并不一定要使用最小生成树（MST）。通过连接最近邻 #raw("( Schilling 1986 )"); 或按距离阈值构建的图也同样可行。


Bioconductor 包 #strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 提供了通过函数 #raw("make_network"); 对距离矩阵进行阈值化来构建图的功能。我们构建网络的方式是：在 Jaccard 相异度小于某个阈值的样本之间创建一条边，该阈值通过参数 #raw("max.dist"); 设定。我们还可以使用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 包为顶点添加属性，标明样本来自哪只小鼠以及该小鼠属于哪一窝。从图 10.27 所示的最终网络中可以看到，样本既按小鼠分组，也按窝别分组。


```r
net = make_network(ps1, max.dist = 0.35)
sampledata = data.frame(sample_data(ps1))
V(net)$id = sampledata[names(V(net)), "host_subject_id"]
V(net)$litter = sampledata[names(V(net)), "family_relationship"]
```


```r
ggraph(net, layout="fr") +
  geom_edge_link(color = "darkgray") +
  geom_node_point(aes(color = id, shape = litter)) + 
    theme(plot.margin = unit(c(0, 5, 2, 0), "cm"))+
    theme(legend.position = c(1.4, 0.3),legend.background = element_blank(),
          legend.margin=margin(0, 3, 0, 0, "cm"))+
         guides(color=guide_legend(ncol=2))+
  theme_graph(background = "white")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-ggnetworkplotJ-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.27　通过对 Jaccard 相异度矩阵施加阈值构建的共现网络。颜色表示样本来自哪只小鼠；形状表示该小鼠属于哪一窝。]]
]


请注意，无论我们在样本之间构建什么样的图，都可以通过对图的节点标签进行置换来近似原分布。不过，有时更可取的做法是调整置换分布，以考虑协变量之间已知的结构。


=== 10.6.3　带嵌套协变量的 Friedman–Rafsky 检验


在上面的检验中，我们采用了相当朴素的做法，证明了个体小鼠之间（#raw("host_subject_id"); 变量）存在显著差异。这里我们进行一个略有不同的置换检验，以探究在控制小鼠间差异之后，是否还存在窝别（#raw("family_relationship"); 变量）效应。检验的设置类似，不同的只是置换的生成方式。我们利用 #raw("grouping"); 参数来保持两个因子的嵌套结构：置换 #raw("family_relationship"); 标签，但保持 #raw("host_subject_id"); 结构不变。


```r
gt = graph_perm_test(ps1, "family_relationship",
        grouping = "host_subject_id",
        distance = "jaccard", type = "mst", nperm= 1000)
gt$pval
```


```
[1] 0.004
```


该检验的 p 值很小，因此我们拒绝“两个样本来自同一分布”这一原假设。从图 10.26 的最小生成树图中，我们凭肉眼即可看出，样本按窝别分组的程度超出了随机情况下的预期。


```r
plot_permutations(gt)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-mstpermplotNest-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.28　基于 Jaccard 相似度的最小生成树得到的置换直方图。]]
]


#callout("warning", [问题 10.18])[
$k$-近邻图的构建方式是：只要两个样本中有一个位于另一个的 $k$ 个最近邻之中，就在它们之间连一条边。请使用基于 Jaccard 距离定义的最近邻来重新定义图并重做该检验。你会得出什么结论？

]


#callout("note", [解答])[
```r
gtnn1 = graph_perm_test(ps1, "family_relationship",
                      grouping = "host_subject_id",
                      distance = "jaccard", type = "knn", knn = 1)
gtnn1$pval
```


```
[1] 0.002
```


图 10.29 表明，在这个最近邻图中，有边相连的样本对来自同一窝的可能性要大得多。


```r
plot_test_network(gtnn1)
```


```
In chunk 'fig-knn-1-plot': Warning: `aes_string()` was deprecated in ggplot2 3.0.0.ℹ Please use tidy evaluation idioms with `aes()`.ℹ See also `vignette("ggplot2-in-packages")` for more information.ℹ The deprecated feature was likely used in the phyloseqGraphTest package.  Please report the issue to the authors.
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-knn-1-plot-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.29　基于 Jaccard 相似度的最近邻图所得到的图。]]
]

]


#strong[注：对偶图];#linebreak(); 在上面的例子中，我们试图通过样本共享的分类单元来展示样本之间的关系。我们也可以反过来针对分类单元提出问题：某些分类单元是否比预期更频繁地共同出现？这种方法有助于研究微生物组中微生物“群落”的组装过程。我们上面开发的方法都适用于这一用例，实际上要做的只是对数据进行转置。对于微生物组这类稀疏数据，最好使用 Jaccard 距离，而不要构建相关性网络——后者在其他场景中或许合适。


== 10.7　本章小结


==== 带注释的图


在本章中，我们学习了如何存储和绘制比简单数组结构更复杂的数据：图具有边和节点，还可以关联额外的注释信息，并能有用地展示出来。


==== 图的重要示例与实用的 R 包


我们从一些具体的例子入手，如马尔可夫链图、系统发育树和最小生成树。我们学习了如何使用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 和 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包来可视化图，并通过专门的图布局算法尽可能多地展示信息。


==== 将图与统计数据相结合


接着，我们探讨了如何将已知的“骨架”图融入差异表达分析。这使我们能够定位网络中的扰动热点。我们了解了沿有根二叉树定义的演化模型如何成为系统发育树推断的基础，以及如何利用 R 包 #strong[#link("https://cran.r-project.org/web/packages/structSSI/")[structSSI];]; 和 #strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];];，将这些树作为补充信息纳入差异丰度分析。


==== 将共现关系与其他变量关联


图与网络工具还可以基于共现数据构建网络，并可用于可视化和检验因子型协变量的效应。我们介绍了 Friedman-Rafsky 检验，它提供了一种简便的方法来检验某个变量与骨架图的边结构之间的依赖关系。


==== 背景与解读辅助


本章展示了如何在网络中纳入参与者之间的相互作用，我们也看到了将其与统计得分相结合的价值。这往往能为复杂生物系统的分析提供生物学上的洞见。


==== 已有知识或结果


我们看到，图既可用于编码已有知识——代谢网络信息、基因本体以及已知细菌的系统发育树都可以在标准数据库中获取。在研究中纳入所有已知信息是有益的，通过将这些骨架网络与观测数据相结合，能够帮助我们在已有知识的背景下更好地理解实验结果。


另一方面，图也可以是我们想要预测的结果，而且我们已经看到如何从数据构建图（系统发育树、共现网络和最小生成树）。


== 10.8　延伸阅读


关于系统发育树所用进化模型的完整论述以及许多重要推论，可参阅 #raw("Li ( 1997 ; Li and Graur 1991 )"); 的著作。#raw("Felsenstein ( 2004 )"); 的著作是关于估计系统发育树的经典教材。


由 #strong[#link("https://cran.r-project.org/web/packages/ape/")[ape];]; 包作者撰写的 #raw("Paradis ( 2011 )"); 一书包含许多用例以及有关在 R 中操作树的细节。关于系统发育树自助法的综述可参见 #raw("Holmes ( 2003a )");。


我们还可以通过一种称为 DPCoA（双重主坐标分析，Double principal coordinate analysis）的 PCoA-MDS 扩展方法，将树与列联表数据中的丰度信息结合起来使用。对于微生物组数据，系统发生树提供了分类群之间的距离；这些距离构成了第一次 PCoA 的基础。第二次 PCoA 则实现了加权样本点的投影。这种方法在微生物生态学应用中已被证明非常有效，详见 #raw("Purdom ( 2010 )"); 或 #raw("Fukuyama et al. ( 2012 )");。


图可用于预测顶点的协变量。应用统计与机器学习中有一个很大的领域，把图中的边视为响应变量，基于协变量或对图的部分知识对其进行预测；其中包括 #strong[ERGM];（指数随机图模型，Exponential Random Graph Models，#raw("Robins et al. ( 2007 )");）以及图的核方法 #raw("( Schölkopf et al. 2004 )");。


关于 Friedman-Rafsky 检验的理论性质及更多例子，参见 #raw("Bhattacharya ( 2015 )");。


处理图与网络的软件包完整列表可在以下网址获取：#link("http://www.bioconductor.org/packages/release/BiocViews.html#___GraphAndNetwork")[http:\/\/www.bioconductor.org/packages/release/BiocViews.html\#\_\_\_GraphAndNetwork];。


== 10.9　习题


#callout("important", [习题 10.1])[
编写一个函数，从邻接矩阵出发绘制图。并通过一个例子展示其用法。

]


#callout("note", [解答])[
```r
ggplotadjacency = function(a) {
  n = nrow(a)
  p = ncol(a)
  fromto  = reshape2::melt(a)
  stopifnot(identical(nrow(fromto), n*p))
  fromto$value = as.factor(fromto$value)
  cols = c("white", "darkblue")
  ggplot(data = fromto, aes(x = Var1, y = Var2, fill = value)) +
    geom_tile(colour = "black") +
    coord_fixed(ratio = 1, ylim = c(0.5, n + 0.5), xlim = c(0.5, p + 0.5)) +
    scale_fill_manual(values = cols) +
    scale_x_continuous(name = "" , breaks = 1:p, labels = paste(1:p)) +
    scale_y_reverse(  name = "" , breaks = n:1, labels = paste(n:1)) + 
    theme_bw() +
    theme(axis.text = element_text(size = 14),
      legend.key = element_rect(fill = "white"),
      legend.background = element_rect(fill = "white"),
      panel.border = element_blank(),
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      axis.line = element_line(color = "white"),
      axis.ticks.x = element_blank(),
      axis.ticks.y = element_blank() 
    )
}
```

]


#callout("important", [习题 10.2])[
基因功能之间的关系被层次化地组织成一个称为基因本体（Gene Ontology，GO）图的图。生物过程按越来越精细的尺度加以组织。请选取一个为你感兴趣的物种提供 GO 信息的数据库，选择一个基因列表，并为该列表构建 GO 图。#linebreak(); 提示：一些示例可以在软件包 、 、 中找到。

]


#callout("important", [练习 10.3])[
#emph[阴道微生物群各状态之间转移的马尔可夫链图];：在 #raw("DiGiulio et al. ( 2015 )"); 中，作者使用 #strong[#link("https://cran.r-project.org/web/packages/markovchain/")[markovchain];]; 包，通过 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 绘图来表示各群落状态类型（CST）之间的转移速率。请加载数据，并将转移速率和状态名称存入一个特殊类 #raw("markovchain"); 的对象中，然后仔细调整布局，把早产百分比作为顶点的协变量包含在内（让顶点大小与该变量成比例），并把状态之间的转移规模表示为箭头的宽度。

]


#callout("note", [解答])[
注意：下面的代码并非可直接运行的代码，其中一部分曾经可以运行；这里给出它只是作为读者完成练习的起点，仍有现代化和改进的空间。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/PSB_MC_s.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.30　这张图最初是为 #raw("DiGiulio et al. ( 2015 )"); 中的研究绘制的，其中节点表示阴道微生物组的状态，箭头表示状态之间以不同概率发生的转移。]]
]


```r
library("markovchain")
# Make Markov chain object
mcPreg  =  new("markovchain", states = CSTs,
              transitionMatrix = trans, name="PregCST")
mcPreg
# Set up igraph of the markov chain
netMC  =  markovchain:::.getNet(mcPreg, round = TRUE)
```


现在定义若干绘图参数，并根据各 CST 与早产结局的关联为其指定节点颜色。


```r
wts  =  E(netMC)$weight/100
edgel  =  get.edgelist(netMC)
elcat  =  paste(edgel[,1], edgel[,2])
elrev  =  paste(edgel[,2], edgel[,1])
edge.curved  =  sapply(elcat, function(x) x %in% elrev)
samples_def  =  data.frame(sample_data(ps))
samples_def  =  samples_def[samples$Preterm | samples$Term,] # Only those definitely assigned, i.e. not marginal
premat  =  table(samples_def$CST, samples_def$Preterm)
rownames(premat)  =  markovchain::states(mcPreg)
colnames(premat)  =  c("Term", "Preterm")
premat
premat  =  premat/rowSums(premat)
vert.CSTclrs  =  CSTColors
```


```r
default.par  =  par(no.readonly = TRUE)
# Define color scale
# Plotting function for markov chain
plotMC  =  function(object, ...) {
    netMC  =  markovchain:::.getNet(object, round = TRUE)
    plot.igraph(x = netMC, ...)
}
# Color bar for the markov chain visualization, gradient in strength of preterm association
color.bar  =  function(lut, min, max=-min, nticks=11, ticks=seq(min, max, len=nticks), title=NULL) {
    scale = (length(lut)-1)/(max-min)
    cur.par = par(no.readonly = TRUE)
    par(mar = c(0, 4, 1, 4) + 0.1, oma = c(0, 0, 0, 0) + 0.1)
    par(ps = 10, cex = 0.8)
    par(tcl=-0.2, cex.axis=0.8, cex.lab = 0.8)
    plot(c(min,max), c(0,10), type='n', bty='n', xaxt='n', xlab=", yaxt='n', ylab=", main=title)
    axis(1, c(0, 0.5, 1))
    for (i in 1:(length(lut)-1)) {
      x = (i-1)/scale + min
      rect(x,0,x+1/scale,10, col=lut[i], border=NA)
    }
}

pal  =  colorRampPalette(c("grey50", "maroon", "magenta2"))(101)
vert.clrs  =  sapply(states(mcPreg), function(x) pal[1+round(100*premat[x,"Preterm"])])
vert.sz  =  4 + 2*sapply(states(mcPreg),
              function(x) nrow(unique(sample_data(ps)[sample_data(ps)$CST==x,"SubjectID"])))
vert.sz  =  vert.sz * 0.85
vert.font.clrs  =  c("white", "white", "white", "white", "white")

# E(netMC) to see edge list, have to define loop angles individually by the # in edge list, not vertex
edge.loop.angle = c(0, 0, 0, 0, 3.14, 3.14, 0, 0, 0, 0, 3.14, 0, 0, 0, 0, 0)-0.45
layout  =  matrix(c(0.6,0.95, 0.43,1, 0.3,0.66, 0.55,0.3, 0.75,0.65), nrow = 5, ncol = 2, byrow = TRUE)

# Color by association with preterm birth
layout(matrix(c(1,1,2,2), 2, 2, byrow = TRUE), heights=c(1,10))
color.bar(pal, min=0, max=1, nticks=6, title="Fraction preterm")
par(mar=c(0,1,1,1)+0.1)
edge.arrow.size=0.8
edge.arrow.width=1.4
edge.width = (15*wts + 0.1)*0.6
edge.labels  =  as.character(E(netMC)$weight/100)
edge.labels[edge.labels<0.4]  =  NA  # labels only for self-loops
plotMC(mcPreg, edge.arrow.size=edge.arrow.size, edge.arrow.width = edge.arrow.width,
       edge.width=edge.width, edge.curved=edge.curved,
       vertex.color=vert.clrs, vertex.size=(vert.sz),
       vertex.label.font = 2, vertex.label.cex = 1,
       vertex.label.color = vert.font.clrs, vertex.frame.color = NA,
       layout=layout, edge.loop.angle = edge.loop.angle)
par(default.par)
```

]


#callout("important", [练习 10.4])[
#strong[蛋白质相互作用网络];：阅读关于 #link("https://en.wikipedia.org/wiki/STRING")[STRING]; 数据库（http:\/\/www.string-db.org）的维基百科文章。#linebreak(); 蛋白质 Cyclin B1 由 CCNB1 基因编码，相关介绍可参见维基百科：#link("https://en.wikipedia.org/wiki/Cyclin_B1")[https:\/\/en.wikipedia.org/wiki/Cyclin\_B1];。#linebreak(); 请使用 STRING 生成一个围绕 CCNB1 基因的边列表文本文件（命名为 #emph[ccnb1datsmall.txt];）。只选择有共表达证据支持、置信度高于 0.9 的节点。收集不超过 50 个相互作用，以及图中距离 CCNB1 两步之内的附加节点。

]


#callout("note", [解答])[
+ 访问 #link("http://www.string-db.org")[http:\/\/www.string-db.org];。
+ 输入 CCNB1 作为蛋白质名称，选择 Homo sapiens 作为物种，然后点击“Continue!”。
+ 选择包含蛋白质 CCNB1 的选项（最上面的那个）。
+ 向下滚动到“info and Parameters …”。4a. 在 Active Prediction Methods 中，取消选择除“Co-Expression”以外的所有项。4b. 在 required confidence 中，选择“highest confidence (0.900)”。4c. 在 interactors shown 中，选择“no more than 50 interactors”。4d. 在 additional (white) nodes 中，选择“100”（这些是距离 CCNB1 两步之内的节点）。4e. 点击“Update Parameters”。你应该会得到类似下图的结果。
+ 点击图片下方的“save”（显示为软盘图标）。这会打开一个新窗口，让你选择保存数据的格式。
+ 向下滚动到“Text Summary (TXT - simple tab delimited flatfile)”文件，并将该文档保存为 #emph[ccnb1datsmall.txt];。

]


#callout("important", [习题 10.5])[
将 txt 文件 #emph[ccnb1datsmall.txt]; 读入 R，并使用本章介绍的某一种图可视化方法绘制该图。

]


#callout("note", [解答])[
#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/ccnb1img.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.31　该网络是在 STRING 网站上创建的，以 CCNB1 基因为中心设定两步邻域，共表达水平 $gt.eq$ 0.900。]]
]


```r
dat = read.table(file.path(DATA,"ccnb1datsmall.txt"), header = TRUE, comment.char = "", stringsAsFactors = TRUE)
v = levels(unlist(dat[,1:2]))        # vertex names
n = length(v)                        # number of vertices
e = matrix(match(as.character(unlist(dat[,1:2])), v),ncol=2) # edge list
w = dat$coexpression                 # edge weights
```


M 是我们的共表达网络邻接矩阵。由于 STRING 数据只说明蛋白质 i 和 j 是否共表达，并不区分 (i,j) 与 (j,i)，因此我们希望将 M 设为对称的（无向的），即认为 (i,j) 上的权重与 (j,i) 上的相同。A 是我们的共表达图邻接矩阵，若两者共表达，则令 $A_(i j) = 1$。


```r
M = matrix(0, n, n)
M[e] = w
M = M + t(M)
dimnames(M) = list(v, v)
A = 1*(M > 0)
```


我们使用默认绘图参数，并利用 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包从 #raw("e");（边向量）出发生成图（另一种做法是使用邻接矩阵 A）。


#emph[注意：];我们设置了随机种子，使图每次看起来都一样。图的布局通常包含带随机成分的优化过程，这会使图片看起来不同，尽管图本身是相同的。


```r
library(igraph)
net = network(e, directed=FALSE)
par(mar=rep(0,4))
plot(net, label=v)
```


你也可以用 #strong[#link("https://cran.r-project.org/web/packages/ggraph/")[ggraph];]; 来绘制图。

]


#callout("important", [练习 10.6])[
绘制一个热图，展示练习 10.5 中所创建图的邻接矩阵。

]


#callout("note", [解答])[
绘制热图时我们使用默认设置，只更改了颜色，你可以自行尝试并添加其他参数。


```r
breaks  =  c(0, seq(0.9, 1, length.out=11))
cols  =  grey(1-c(0,seq(0.5,1,length.out=10)))
ccnb1ind  =  which(v == "CCNB1")
vcols  =  rep("white",n)
vcols[ccnb1ind]  =  "blue"
vcols[which(M[,ccnb1ind]>0 | M[ccnb1ind,])]  =  "red"
par(mar = rep(0, 4))
heatmap(M, symm = TRUE, ColSideColors = vcols, RowSideColors = vcols,
        col = cols, breaks = breaks,  frame = TRUE)
legend("topleft", c("Neighbors(CCNB1)", "CCNB1"),
       fill = c("red","blue"),
       bty = "n", inset = 0, xpd = TRUE,  border = FALSE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch10/fig-heatmapCCNB1-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.32　这展示的是 CCNB1 网络的邻接关系——两步邻域、共表达水平 $gt.eq$ 0.900，由 R 生成（颜色越深越接近 1，我们忽略小于 0.9 的值）。]]
]

]


#callout("important", [练习 10.7])[
该可视化展示了 CCNB1 两步邻域中最强的相互作用。绘制的图和热图展示的是同一份数据：似乎存在一簇彼此相似且都与 CCNB1 相似的蛋白质，而在其余蛋白质中还存在另一簇。CCNB1 这一簇中的许多蛋白质彼此之间也同时共表达。#linebreak(); 为什么会这样？#linebreak(); 反过来，与某个和 CCNB1 共表达的蛋白质（相距两步）共表达的蛋白质，彼此之间却往往不共表达。#linebreak(); 对你来说，在两张图（绘制的图或热图）中，是否其中一张比另一张更容易看出这一点？

]


#callout("important", [练习 10.8])[
比较 #strong[#link("https://cran.r-project.org/web/packages/ape/")[ape];]; 和 #strong[#link("https://cran.r-project.org/web/packages/phangorn/")[phangorn];]; 在分析 HIV GAG 数据时的使用。用这两个包分别计算序列间的 Jukes-Cantor 距离，并将其与 Hamming 距离进行比较。


```r
library("ape")
library("phangorn")
GAG = read.dna(file.path(DATA, "DNA_GAG_20.txt"))
```

]


#callout("important", [练习 10.9])[
使用 Bray-Curtis 相异度，在“二近邻”邻接图上执行 Friedman–Rafksy 型检验。

]


#callout("note", [解答])[
```r
gt = graph_perm_test(ps1, "family_relationship", distance = "bray", 
                     grouping = "host_subject_id", type = "knn", knn = 2)
gt$pval
```


```
[1] 0.002
```


```r
plot_test_network(gt)
```


```
In chunk 'fig-knn-2-plot': Warning in fortify(data, ...): Arguments in `...` must be used.✖ Problematic argument:• layout = layoutℹ Did you misspell an argument name?
```


```r
permdf = data.frame(perm=gt$perm)
obs = gt$observed
ymax = max(gt$perm)
ggplot(permdf, aes(x = perm)) + geom_histogram(bins = 20) +
  geom_segment(aes(x = obs, y = 0, xend = obs, yend = ymax/10), color = "red") +
  geom_point(aes(x = obs, y = ymax/10), color = "red") + xlab("Number of pure edges")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch10/fig-knn-2-plot-1.svg", width: 100%),
    image("../figures/ch10/fig-knn-2-plot-2.svg", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 10.33　由采用 Jaccard 相似度的二近邻图得到的图 (a) 与置换直方图 (b)。]]
]

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Beisser, Daniela, Gunnar W Klau, Thomas Dandekar, Tobias Müller, and Marcus T Dittrich. 2010. “BioNet: An R-Package for the Functional Analysis of Biological Networks.” Bioinformatics 26 (8): 1129–30. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Benjamini, Yoav, and Marina Bogomolov. 2014. “Selective Inference on Multiple Families of Hypotheses.” Journal of the Royal Statistical Society: Series B 76 (1): 297–318. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Benjamini, Yoav, and Daniel Yekutieli. 2003. Hierarchical FDR Testing of Trees of Hypotheses. Technical report, Department of Statistics; Operations Research, Tel Aviv University. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bhattacharya, Bhaswar B. 2015. “Power of Graph-Based Two-Sample Tests.” arXiv Preprint arXiv:1508.07530. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bouckaert, Remco, Joseph Heled, Denise Kühnert, et al. 2014. “BEAST 2: A Software Platform for Bayesian Evolutionary Analysis.” PLoS Computational Biology 10 (4): e1003537. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Benjamin J, Paul J McMurdie, and Susan P Holmes. 2017. “Exact Sequence Variants Should Replace Operational Taxonomic Units in Marker Gene Data Analysis.” ISME Journal, 1–5. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chakerian, John, and Susan Holmes. 2012. “Computational Tools for Evaluating Phylogenetic and Hierarchical Clustering Trees.” Journal of Computational and Graphical Statistics 21 (3): 581–99. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cole, J. R., Q. Wang, E. Cardenas, et al. 2009. “The Ribosomal Database Project: Improved Alignments and New Tools for rRNA Analysis.” Nucleic Acids Research 37 (Supplement 1): D141–45. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ DiGiulio, Daniel B., Benjamin J. Callahan, Paul J. McMurdie, et al. 2015. “Temporal and Spatial Variation of the Human Microbiota During Pregnancy.” PNAS. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Felsenstein, Joseph. 2004. Inferring Phylogenies. Sinauer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Friedman, Jerome H, and Lawrence C Rafsky. 1979. “Multivariate Generalizations of the Wald-Wolfowitz and Smirnov Two-Sample Tests.” The Annals of Statistics, 697–717. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Fukuyama, Julia, Paul J McMurdie, Les Dethlefsen, David A Relman, and Susan Holmes. 2012. “Comparisons of Distance Methods for Combining Covariates and Abundances in Microbiome Studies.” Pac Symp Biocomput. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 1999. “Phylogenetic Trees: An Overview.” In Statistics and Genetics. IMA 112. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 2003a. “Bootstrapping Phylogenetic Trees: Theory and Methods.” Statistical Science 18 (2): 241–55. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 2003b. “Statistics for phylogenetic trees.” Theoretical Population Biology 63 (1): 17–32. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ideker, Trey, Owen Ozier, Benno Schwikowski, and Andrew F Siegel. 2002. “Discovering Regulatory and Signalling Circuits in Molecular Interaction Networks.” Bioinformatics 18 Suppl 1 (January): S233–40. http:\/\/bioinformatics.oxfordjournals.org/cgi/reprint/18/suppl\_1/S233. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Li, Wen-Hsiung. 1997. Molecular Evolution. Sinauer Associates Incorporated. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Li, Wen-Hsiung, and Dan Graur. 1991. Fundamentals of Molecular Evolution. Vol. 48. Sinauer Associates Sunderland, MA. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Liberzon, Arthur, Aravind Subramanian, Reid Pinchback, Helga Thorvaldsdóttir, Pablo Tamayo, and Jill P Mesirov. 2011. “Molecular Signatures Database (MSigDB) 3.0.” Bioinformatics 27 (12): 1739–40. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Love, Michael I, Wolfgang Huber, and Simon Anders. 2014. “Moderated Estimation of Fold Change and Dispersion for RNA-seq Data with DESeq2.” Gnome Biology 15 (12): 1–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McMurdie, Paul J, and Susan Holmes. 2014. “Waste Not, Want Not: Why Rarefying Microbiome Data Is Inadmissible.” PLoS Computational Biology 10 (4): e1003531. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McMurdie, Paul J, and Susan Holmes. 2015. “Shiny-Phyloseq: Web Application for Interactive Microbiome Analysis with Provenance Tracking.” Bioinformatics 31 (2): 282–83. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mossel, Elchanan. 2003. “On the Impossibility of Reconstructing Ancestral Data and Phylogenies.” Journal of Computational Biology 10 (5): 669–76. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Nacu, Serban, Rebecca Critchley-Thorne, Peter Lee, and Susan Holmes. 2007. “Gene Expression Network Analysis and Applications to Immunology.” Bioinformatics 23 (7, 7): 850–58. https:\/\/doi.org/10.1093/bioinformatics/btm019. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Paradis, Emmanuel. 2011. Analysis of Phylogenetics and Evolution with r. Springer Science & Business Media. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Pounds, Stan, and Stephan W Morris. 2003. “Estimating the Occurrence of False Positives and False Negatives in Microarray Studies by Approximating and Partitioning the Empirical Distribution of p-Values.” Bioinformatics 19 (10): 1236–42. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Purdom, Elizabeth. 2010. “Analysis of a Data Matrix and a Graph: Metagenomic Data and the Phylogenetic Tree.” Annals of Applied Statistics, July. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rhee, Soo-Yon, Matthew J Gonzales, Rami Kantor, Bradley J Betts, Jaideep Ravela, and Robert W Shafer. 2003. “Human Immunodeficiency Virus Reverse Transcriptase and Protease Sequence Database.” Nucleic Acids Research 31 (1): 298–303. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Robins, Garry, Tom Snijders, Peng Wang, Mark Handcock, and Philippa Pattison. 2007. “Recent Developments in Exponential Random Graph (p\*) Models for Social Networks.” Social Networks 29 (2): 192–215. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ronquist, Fredrik, Maxim Teslenko, Paul van der Mark, et al. 2012. “MrBayes 3.2: Efficient Bayesian Phylogenetic Inference and Model Choice Across a Large Model Space.” Systematic Biology 61 (3): 539–42. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Sankaran, Kris, and Susan Holmes. 2014. “structSSI: Simultaneous and Selective Inference for Grouped or Hierarchically Structured Data.” Journal of Statistical Software 59 (1): 1–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schilling, Mark F. 1986. “Multivariate Two-Sample Tests Based on Nearest Neighbors.” Journal of the American Statistical Association 81 (395): 799–806. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schölkopf, Bernhard, Koji Tsuda, and Jean-Philippe Vert. 2004. Kernel Methods in Computational Biology. MIT press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wang, Q., G. M. Garrity, J. M. Tiedje, and J. R. Cole. 2007. “Naive Bayesian Classifier for Rapid Assignment of rRNA Sequences into the New Bacterial Taxonomy.” Applied and Environmental Microbiology 73 (16): 5261. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wertheim, Joel O, and Michael Worobey. 2009. “Dating the Age of the SIV Lineages That Gave Rise to HIV-1 and HIV-2.” PLoS Computational Biology 5 (5): e1000377. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wright, Erik S. 2015. “DECIPHER: Harnessing Local Sequence Context to Improve Protein Multiple Sequence Alignment.” BMC Bioinformatics 16 (1): 1. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Yu, Hongxiang, Diana L Simons, Ilana Segall, et al. 2012. “PRC2/EED-EZH2 Complex Is up-Regulated in Breast Cancer Lymph Node Metastasis Compared to Primary Tumor and Correlates with Tumor Proliferation in Situ.” PloS One 7 (12): e51239. ]]
]

