#import "../template.typ": *

= 第 7 章　多元分析


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/TheMatrix.jpg", width: 45%))
]


许多数据集由在同一批研究对象——患者、样本或生物体——上测量的若干变量构成。例如，对于（比如说）一千名患者，我们可能拥有身高、体重、年龄等生物特征，以及血压、血糖、心率等临床变量，还有遗传数据。多元分析的#emph[raison d’être];（存在的意义）就在于考察所测量的不同变量之间的联系或关联。通常，数据以表格数据结构呈现：每个研究对象占一行，每个变量占一列。下面我们将聚焦于每个变量都是数值型的特殊情形，这样就能在 R 中把数据结构表示为一个#emph[矩阵];。


如果矩阵的各列彼此独立（互不相关），我们只需逐列单独研究，对它们逐一做标准的“单变量”统计即可；把它们当作一个矩阵来研究不会有任何好处。


更常见的情况是，数据中会存在模式和相互依赖关系。例如，在细胞生物学中，我们知道增殖速率会同时影响许多基因的表达。在来自患者细胞的许多样本（行）上研究 25,000 个基因（列）的表达时，我们会注意到许多基因是协同作用的：它们要么彼此正相关，要么彼此负相关。如果只逐个基因单独研究，我们将会遗漏大量重要信息。只有把数据当作一个整体来看待——其中每一行代表对同一观测单元所做的众多测量——基因之间的重要联系才能被检测出来。然而，要同时考虑 25,000 个维度的变异是令人生畏的；我们将展示如何在不过多损失信息的前提下，把数据约简为数目更少的最重要的维度#footnote[我们将在下文对降维这一思想做详细得多的阐述。眼下请记住：我们生活在一个四维的世界里。];。


本章给出了我们在高通量实验中遇到的多元数据矩阵的许多例子，也提供了一些更基础的例子，希望能增进你的直觉。本章将重点讨论#strong[P];rincipal #strong[C];omponent #strong[A];nalysis（主成分分析，缩写为 #strong[PCA];），这是一种#strong[降维];方法。我们将给出该算法的几何解释，并提供有助于解读 PCA 分析输出的可视化。


== 7.1　本章目标


在本章中，我们将：


- 了解生物学数据研究中出现的一些矩阵实例。
- 执行降维，以理解变量之间的相关性。
- 在开始多元分析之前，对数据进行预处理、重新缩放和中心化。
- 构建比原始测量值更有用的新变量，即主成分（PC）。
- 一窥 PCA 的“底层机制”：矩阵的奇异值分解。
- 可视化这种分解所达到的效果，并学习如何选择主成分的个数。
- 从头到尾完整地完成一次 PCA 分析。
- 将因子型协变量投影到 PCA 图上，从而对结果做出更有用的解释。


== 7.2　数据是什么？矩阵及其动机


首先，我们来看一组用矩形#strong[矩阵];表示测量数据表的例子。在每个矩阵中，行和列都代表特定的实体。


#strong[龟类：];一个能帮助我们理解基本原理的简单数据集，是对彩龟三项生物测量指标构成的三维矩阵 #raw("( Jolicoeur and Mosimann 1960 )");。


```r
turtles = read.table("../data/PaintedTurtles.txt", header = TRUE)
turtles[1:4, ]
```


```
  sex length width height
1   f     98    81     38
2   f    103    84     38
3   f    103    86     42
4   f    105    86     40
```


最后三列是长度测量值（单位为毫米），而第一列是一个因子变量，标明每只龟的性别。


#strong[运动员：];这个矩阵是来自体育界的一个有趣例子。它记录了 33 名运动员在十项全能十个项目上的成绩：#raw("m100");、#raw("m400"); 和 #raw("m1500"); 分别是 100 米、400 米和 1500 米的用时（单位为秒）；#raw("m110"); 是 110 米跨栏的用时；#raw("pole"); 是撑杆跳的高度，#raw("high"); 和 #raw("long"); 分别是跳高和跳远的成绩，单位均为米；#raw("weight");、#raw("disc"); 和 #raw("javel"); 是运动员投掷铅球、铁饼和标枪的距离（单位为米）。以下是前三位运动员在这些变量上的数据：


```r
data("olympic", package = "ade4")
athletes_1 = setNames(
  olympic$tab,
  c(
    "m100",
    "long",
    "weight",
    "high",
    "m400",
    "m110",
    "disc",
    "pole",
    "javel",
    "m1500"
  )
)
athletes_1[1:3, ]
```


```
  m100 long weight high m400 m110 disc pole javel m1500
1 11.2 7.43   15.5 2.27 48.9 15.1 49.3  4.7  61.3   269
2 10.9 7.45   15.0 1.97 47.7 14.5 44.4  5.1  61.8   273
3 11.2 7.44   14.2 1.97 48.3 14.8 43.7  5.2  64.2   263
```


#strong[细胞类型：];#raw("Holmes et al. ( 2005 )"); 研究了来自不同受试者的分选 T 细胞群体的基因表达谱。各列是基因表达测量值的一个子集，对应 156 个在细胞类型之间表现出差异表达的基因。


```r
load("../data/Msig3transp.RData")
round(Msig3transp, 2)[1:5, 1:6]
```


```
             X3968 X14831 X13492 X5108 X16348  X585
HEA26_EFFE_1 -2.61  -1.19  -0.06 -0.15   0.52 -0.02
HEA26_MEM_1  -2.26  -0.47   0.28  0.54  -0.37  0.11
HEA26_NAI_1  -0.27   0.82   0.81  0.72  -0.90  0.75
MEL36_EFFE_1 -2.24  -1.08  -0.24 -0.18   0.64  0.01
MEL36_MEM_1  -2.68  -0.15   0.25  0.95  -0.20  0.17
```


#strong[细菌物种丰度：];计数矩阵被用于微生物生态学研究（正如我们在第 4 章看到的）。这里各列代表不同的细菌物种（或操作分类单元，OTU），用数字标签标识。各行按其被测量的样本进行标注，（整数）数值表示每个 OTU 在每个样本中被观测到的次数。


```r
data("GlobalPatterns", package = "phyloseq")
GPOTUs = as.matrix(t(phyloseq::otu_table(GlobalPatterns)))
GPOTUs[1:4, 6:13]
```


```
OTU Table:          [4 taxa and 8 samples]
                     taxa are rows
        246140 143239 244960 255340 144887 141782 215972 31759
CL3          0      7      0    153      3      9      0     0
CC1          0      1      0    194      5     35      3     1
SV1          0      0      0      0      0      0      0     0
M31Fcsw      0      0      0      0      0      0      0     0
```


#strong[mRNA 读段：];RNA-Seq 转录组数据报告的是在若干生物样本中，与每个基因#footnote[或者亚基因结构，例如外显子。];匹配的测序读段数量。我们将在第 8 章详细研究这类数据。


```r
library("SummarizedExperiment")
data("airway", package = "airway")
assay(airway)[1:3, 1:4]
```


```
                SRR1039508 SRR1039509 SRR1039512 SRR1039513
ENSG00000000003        679        448        873        408
ENSG00000000005          0          0          0          0
ENSG00000000419        467        515        621        365
```


RNA-Seq 领域的习惯做法——上面的 #raw("airway"); 数据也是如此——是将基因放在行、样本放在列。与我们这里看到的其他矩阵相比，这是#emph[转置];的：行和列互换了。这种不同的约定很容易导致错误，因此值得加以注意#footnote[Bioconductor 项目试图通过定义明确固定此类约定的数据容器，来帮助用户和开发者避免这类歧义。在第 8 章中，我们将看到 #emph[SummarizedExperiment]; 类的例子。];。#strong[蛋白质组谱：];这里，各列是对齐的#strong[质谱];峰，或通过其 $m \/ z$ 比值鉴定的分子；矩阵中的元素是测得的强度#footnote[更多细节可参见例如#link("https://en.wikipedia.org/wiki/Mass_spectrum")[Wikipedia];。];。


```r
metab = t(as.matrix(read.csv("../data/metabolites.csv", row.names = 1)))
metab[1:4, 1:4]
```


```
         146.0985388 148.7053275 310.1505057 132.4512963
KOGCHUM1       29932       17056        1133         786
KOGCHUM2       94068       74632       28241        5232
KOGCHUM3      146411      147789       64950       10283
WTGCHUM1      229913      384933      220730       26115
```


#callout("tip", [任务])[
当质谱运行中某个特定的 $m \/ z$ 值对应的峰未被检测到时，#raw("metab"); 中会记录一个零。类似地，当没有检测到匹配的测序读段时，#raw("GPOTUs"); 或 #raw("airway"); 对象中也会出现零。请对这些数据矩阵中零的出现频率进行列表统计。

]


#callout("warning", [问题 7.1])[
+ 这些数据矩阵的列通常被称作什么？
+ 在上面每个例子中，矩阵的行分别是什么？
+ 矩阵中的一个单元格代表什么？
+ 如果数据矩阵名为 #raw("athletes_1");，而你想查看第五名运动员第三个变量的取值，应该在 R 中输入什么？

]


=== 7.2.1　低维数据汇总与准备


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/flatland.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.1　xkcd：我们所说的低维是什么意思？我们生活在 3 维空间中，如果把时间也算上就是 4 维；平面是 2 维的，直线是 1 维的。点则被称为零维的。关于漫画中提到的那本有趣的小说，参见 #raw("Abbott ( 1884 )");。]]
]


如果我们只研究一个变量，即只看 turtles 矩阵的第三列#footnote[矩阵 $X$ 的第三列在数学上记作 $upright(bold(x))_(dot.op 3)$，在 R 中则可以通过 #raw("X[, 3]"); 来访问。];，我们就说正在处理一维数据。这样的向量，比如所有海龟的体重，可以用我们在第 3.6 节中见过的那些图来可视化，例如直方图。如果我们计算一个只用单个数字表示的汇总统计量，比如均值或中位数，就相当于对一维数据做了一个零维的汇总。这本身就已经是降维的一个例子了。


在第 3 章中，我们研究了二维散点图。我们看到，当观测值过多时，把数据归入（六边形的）分箱会很有帮助：这就是#emph[二维];直方图。当考虑在同一组观测对象上同时测量的两个变量（$x$ 和 $y$）时，#strong[相关系数];衡量的是这两个变量如何共同变化。它是二维数据的一个单数值汇总。其公式涉及汇总量 $macron(x)$ 和 $macron(y)$：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(rho) = frac(sum_(i = 1)^n ( x_i - macron(x) ) ( y_i - macron(y) ), sqrt(sum_(i = 1)^n ( x_i - macron(x) )^2) sqrt(sum_(j = 1)^n ( y_j - macron(y) )^2))
$, text(size: 9pt)[(7.1)])]



在 R 中，我们使用 #raw("cor"); 函数来计算它的值。将该函数应用于矩阵时，它会计算所有连续变量之间的两两相关。在第 9 章中，我们将看到如何分析多元分类数据。


#callout("warning", [问题 7.2])[
计算 turtles 数据中各测量值之间的完整相关矩阵。你注意到了什么？

]


#callout("note", [解答])[
我们取出分类变量并计算该矩阵。


```r
cor(turtles[, -1])
```


```
       length width height
length  1.000 0.978  0.965
width   0.978 1.000  0.961
height  0.965 0.961  1.000
```


可以看到，这个方阵是对称的，且所有数值都接近 1。对角线上的值始终为 1。

]


在开始多元分析之前，先借助可视化手段（例如接下来两个问题中所展示的图形）检查这些简单的一维和二维汇总统计量，总是大有裨益的。


#callout("warning", [问题 7.3])[
+ 为 turtles 数据绘制所有两两散点图，并在对角线上绘制一维直方图。请使用 #link("https://cran.r-project.org/web/packages/GGally/")[GGally]; .
+ 猜一猜这些数据的潜在维度，即“真实维度”是多少？

]


#callout("note", [解答])[
```r
library("ggplot2")
library("dplyr")
library("GGally")
ggpairs(turtles[, -1], axisLabels = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-turtlespairs-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.2　锦龟三项生物测量指标的所有两两二元散点图。]]
]


从图 7.2 可以看出，这三个变量高度相关，基本上反映的是同一个“潜在”变量，我们可以将其理解为龟的#emph[体型大小];。

]


#callout("warning", [问题 7.4])[
计算 #raw("athletes_1"); 数据中所有变量两两之间的相关系数，并以热图形式展示该矩阵。你注意到了什么？

]


#callout("note", [解答])[
```r
library("ComplexHeatmap")
mycolourscale = circlize::colorRamp2(c(-1, 0, 1), c("#FFD700", "#f0f0f0", "#0057B7"))
Heatmap(cor(athletes_1), col = mycolourscale, name = "Correlation")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-heatmapathletes-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.3　#raw("athletes_1"); 数据中各变量之间相关性的热图。层次聚类显示出相关学科的分组。]]
]


图 7.3 展示了这 10 个变量如何聚成几组：跑步、投掷和跳跃。

]


=== 7.2.2　数据预处理


在许多情况下，不同变量采用不同的单位来度量，因此它们具有不同的基线和不同的尺度#footnote[常用的尺度度量是极差和标准差。例如，110 米跑的成绩在 14.18 到 16.2 之间，标准差为 0.51；而 1500 米跑的成绩在 256.64 到 303.17 之间，标准差为 13.66，大了一个数量级以上。此外，#raw("athletes_1"); 数据还包含不同单位（秒、米）的测量值，而单位的选择是任意的（长度也可以用厘米或英尺记录，时间也可以用毫秒记录）。];。其原始形式无法直接比较。


因此，对于主成分分析以及许多其他方法，我们需要把数值变换到某个共同的尺度上，才能使比较有意义。#strong[中心化];是指减去均值，使中心化后数据的均值为零（位于原点）。#strong[缩放];或#strong[标准化];则是指再除以标准差，使新的标准差为 $1$。事实上，在计算相关系数（式 7.1）时我们已经遇到过这些操作：相关系数就是中心化并缩放后的变量的向量内积。R 中的 #raw("scale"); 函数可以执行这些操作，当输入为矩阵或数据框时，其默认行为是使每一列的均值为零、标准差为 $1$。


#callout("warning", [问题 7.5])[
+ 计算 海龟 数据的均值和标准差，然后使用 scale 函数对连续变量进行中心化和标准化。将结果命名为 scaledTurtles ，然后验证 scaledTurtles .
+ 对 turtles 数据中经过标准化（缩放并中心化）的 width 和 height 变量绘制散点图，并按性别为各点上色。

]


#callout("note", [解答])[
```r
apply(turtles[, -1], 2, sd)
```


```
length  width height 
 20.48  12.68   8.39 
```


```r
apply(turtles[, -1], 2, mean)
```


```
length  width height 
 124.7   95.4   46.3 
```


```r
scaledTurtles = scale(turtles[, -1])
apply(scaledTurtles, 2, mean)
```


```
   length     width    height 
-1.43e-18  1.94e-17 -2.87e-16 
```


```r
apply(scaledTurtles, 2, sd)
```


```
length  width height 
     1      1      1 
```


```r
data.frame(scaledTurtles, sex = turtles[, 1]) %>%
  ggplot(aes(x = width, y = height, group = sex)) +
  geom_point(aes(color = sex)) +
  coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-turtlesDim12-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.4　turtles 数据投影到由 #raw("width"); 和 #raw("height"); 变量定义的平面上：每个点按 #raw("sex"); 着色。]]
]

]


在图 7.3 中，我们可以看到径赛项目（#raw("m100");、#raw("m110");、#raw("m400");、#raw("m1500");）与跳跃和投掷项目之间存在负相关。这是因为径赛中成绩越好意味着用时越短（数值越小），而投掷和跳跃中成绩越好则意味着距离越长（数值越大）。我们可以通过把#emph[时间];测量转换为#emph[速度];测量（单位为 m/s）来解决这个问题：


```r
athletes_2 = mutate(athletes_1,
    m100 = 100 / m100,
    m110 = 110 / m110,
    m400 = 400 / m400,
    m1500 = 1500 / m1500
)
```


下面我们重新绘制该图：


```r
library("ComplexHeatmap")
mycolourscale = circlize::colorRamp2(c(-1, 0, 1), c("#FFD700", "#f0f0f0", "#0057B7"))
Heatmap(cor(athletes_2), col = mycolourscale, name = "Correlation")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-heatmapathletes-2-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.5　#raw("athletes_2"); 数据中各变量之间相关性的热图。可与图 7.3 对比。]]
]


我们在第 4 章和第 5 章中已经接触过其他数据变换的选择，当时用到了 #raw("log"); 和 #raw("asinh"); 函数。这些变换的目的（通常）是方差稳定化，即让#emph[同一个变量];在其动态范围不同区段上的重复测量方差更加接近。相比之下，上文所述的标准化变换旨在使#emph[不同变量];的尺度（以均值和标准差来衡量）彼此一致。


有时，让变量保留在不同的尺度上反而更好，因为它们确实具有不同的重要性。如果其原始尺度是有意义的，那么我们就可以（应该）保持数据原样。在另一些情况下，各变量具有先验已知的、彼此不同的精度。我们将在第 9 章看到，对这类变量进行加权有若干种方法。


数据预处理完成后，我们就可以着手通过#strong[降维];来实现数据的#emph[简化];。


#aside-note[包含相关章节的有用参考书有 #raw("Flury ( 1997 )");（入门性介绍）和 #raw("Mardia et al. ( 1979 )");（详尽的数学处理）。]


== 7.3　降维


我们将从几个不同的视角来解释降维。它由 Karl Pearson 于 1901 年发明 #raw("( Pearson 1901 )");，最初是作为把双变量散点图约简为单一坐标的一种方法。20 世纪 30 年代，统计学家用它来汇总对同一批受试者开展的一系列心理测验 #raw("( Hotelling 1933 )");，从而提供能一次性概括众多受测变量的综合得分。


这种#strong[主];得分的想法正是主成分分析（缩写为 PCA）名称的由来。PCA 被称为一种#strong[无监督学习];技术，因为与聚类一样，它把所有变量视为具有相同的#strong[地位];。我们并不是要利用其他变量来预测或解释某个特定变量的取值，而是要为所有变量背后的潜在结构寻找一个数学模型。PCA 主要是一种探索性技术，它以有用的方式生成展示变量之间以及观测之间关系的图示。


我们首先简要展示这种多元分析对数据做了什么。这些方法在线性代数中有一个优雅的数学表述，不过在这里我们会尽量少用数学，而把重点放在数据可视化和数据实例上。


我们使用几何#strong[投影];（projection），把高维空间中的点投影到低维空间。图 7.6 展示了点 $A$ 到由向量 $upright(bold(v))$ 生成的直线上的投影。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-projectv-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.6　点 $A$ 被投影到由向量 $v$ 生成的红色直线上。虚线所示的投影线与红色直线垂直（即#strong[正交];）。投影线与红色直线的交点称为 A 在由向量 $v$ 生成的红色直线上的正交投影。]]
]


主成分分析是一种#strong[线性];技术，也就是说，我们寻找变量之间的线性关系，并且使用的新变量是原始变量的线性函数（$f ( a x + b y ) = a f ( x ) + b ( y )$）。线性约束使计算变得特别简单。我们将在第 9 章介绍非线性技术。


=== 7.3.1　低维投影


这里我们展示一种利用运动员数据将二维数据投影到直线上的方法。下面的代码给出了生成图 7.7 所用的预处理和绘图步骤：


```r
athletes_3 = data.frame(scale(athletes_2))
ath_gg = ggplot(athletes_3, aes(x = weight, y = disc)) +
  geom_point(size = 2, shape = 21)
ath_gg +
  geom_point(aes(y = 0), colour = "red") +
  geom_segment(aes(xend = weight, yend = 0), linetype = "dashed")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-SimpleScatter-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.7　两个变量的散点图，图中以红色显示向水平 x 轴（由 $y = 0$ 定义）的投影，投影线以虚线表示。]]
]


#callout("tip", [任务])[
+ 计算 图 7.7 .
+ 绘制一幅图，显示向 $y$ 轴的投影线及投影后的点。
+ 计算投影到竖直方向的点的方差 $y$ 轴。

]


=== 7.3.2　我们如何用一条直线来概括二维数据？


一般来说，当我们把数据从二维（一个平面）投影到一维（一条直线）时，会丢失关于这些点的信息。如果我们只是使用原始坐标来进行投影，就像图 7.7 中对 #raw("weight"); 变量所做的那样，就会丢失关于 #raw("disc"); 变量的全部信息。我们的目标是尽可能多地保留关于#emph[两个];变量的信息。实际上，把点云投影到一条直线上的方法有很多种，其中一种是使用所谓的#strong[回归线];。下面我们来看看这些直线，以及它们在 R 中是如何构造的。


==== 将一个变量对另一个变量做回归


如果你学过线性回归，那么你已经知道如何计算概括散点图的直线了；#strong[线性回归];是一种#strong[监督];方法，它优先在单一方向上最小化残差平方和：即响应变量所在的方向。


==== #raw("disc"); 变量对 #raw("weight"); 的回归。


在图 7.8 中，我们使用 #raw("lm");（线性模型）函数来求出回归线。其斜率和截距由所得对象 #raw("reg1"); 中 #raw("coefficients"); 槽位里的值给出。


```r
reg1 = lm(disc ~ weight, data = athletes_3)
a1 = reg1$coefficients[1] # intercept
b1 = reg1$coefficients[2] # slope
pline1 = ath_gg +
  geom_abline(intercept = a1, slope = b1, col = "blue", linewidth = 1.5)
pline1 +
  geom_segment(
    aes(xend = weight, yend = reg1$fitted.values),
    colour = "red",
    arrow = arrow(length = unit(0.15, "cm"))
  )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-Reg1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.8　蓝色直线使垂直残差（红色）的平方和最小。]]
]


==== #raw("weight"); 对 #raw("discus"); 的回归。


图 7.9 展示了将两个变量的角色互换后得到的直线；此时 #raw("weight"); 成为响应变量。


```r
reg2 = lm(weight ~ disc, data = athletes_3)
a2 = reg2$coefficients[1] # intercept
b2 = reg2$coefficients[2] # slope
pline2 = ath_gg +
  geom_abline(
    intercept = -a2 / b2,
    slope = 1 / b2,
    col = "darkgreen",
    linewidth = 1.5
  )
pline2 +
  geom_segment(
    aes(xend = reg2$fitted.values, yend = disc),
    colour = "orange",
    arrow = arrow(length = unit(0.15, "cm"))
  )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-Reg2-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.9　绿色直线使水平残差（橙色）的平方和最小。]]
]


图 7.8 和图 7.9 中的每条回归线都给出了 #raw("disc"); 与 #raw("weight"); 之间的一种近似线性关系。然而，这种关系会因我们选择哪个变量作为预测变量、哪个作为响应变量而有所不同。


#callout("warning", [问题 7.6])[
图 7.8 中位于蓝色回归线上的投影点的方差有多大？请将其与数据投影到原始坐标轴 #raw("weight"); 和 #raw("disc"); 上时的方差进行比较。

]


#callout("note", [解答])[
勾股定理告诉我们，直角三角形斜边长度的平方等于另外两条直角边长度的平方之和，我们将其应用如下：


```r
var(athletes_3$weight) + var(reg1$fitted.values)
```


```
[1] 1.65
```


由于我们对变量进行了缩放，各点沿原始坐标轴 #raw("weight"); 和 #raw("disc"); 方向的方差均为 1。

]


==== 在两个方向上都使距离最小化的直线


图 7.10 展示了这样一条直线：它使数据点到该直线的正交（垂直）投影的平方和最小；我们称之为#strong[主成分];直线。我们将三种拟合直线的方法（图 7.8–7.10）汇总在同一幅图中，如图 7.11 所示。


```r
xy = with(athletes_3, cbind(disc, weight))
svda = svd(xy)
pc = xy %*% svda$v[, 1] %*% t(svda$v[, 1])
bp = svda$v[2, 1] / svda$v[1, 1]
ap = mean(pc[, 2]) - bp * mean(pc[, 1])
ath_gg +
  geom_segment(xend = pc[, 1], yend = pc[, 2]) +
  geom_abline(intercept = ap, slope = bp, col = "purple", linewidth = 1.5)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-PCAmin-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.10　紫色的#strong[主成分];直线使正交投影的平方和最小。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-PCAR1R2-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.11　蓝色直线使垂直残差的平方和最小，绿色直线使水平残差的平方和最小，而被称为#strong[主成分];的紫色直线则使正交投影的平方和最小。请注意这三条直线斜率的大小顺序。]]
]


#callout("warning", [问题 7.7])[
+ 紫色直线的斜率有什么特别之处？
+ 用原始（未缩放）的变量重新绘制这些图。会发生什么？

]


#callout("note", [解答])[
这里计算出的直线依赖于单位的选择。由于我们已将两个变量的标准差都设为 1，PCA 直线恰好是位于两条回归线正中间的对角线。又因为数据通过减去均值进行了中心化，所以该直线通过原点 $( 0 \, 0 )$。

]


#callout("warning", [问题 7.8])[
计算紫色直线上各点的方差。

]


#callout("note", [解答])[
在绘图时我们已经计算过这些点的坐标，它们保存在向量 #raw("pc"); 中：


```r
apply(pc, 2, var)
```


```
[1] 0.903 0.903
```


```r
sum(apply(pc, 2, var))
```


```
[1] 1.81
```


可以看到，沿这条轴的方差大于我们在问题 7.6 中计算出的其他方差。

]


勾股定理在这里告诉我们两件有趣的事情：


- 如果同时在水平和竖直两个方向上最小化，实际上就是在最小化每个点到该直线的正交投影距离。
- 点的总变异性由各点到重心投影的平方和来度量；若数据已中心化，重心就是原点 (0,0)。这被称为点云的#emph[总方差];或#strong[惯性];。这一惯性可以分解为：各点到直线的投影的平方和，加上沿该直线的方差。在方差固定的情况下，最小化投影距离同时也使沿该直线的方差最大化。因此，我们通常将第一主成分定义为方差最大的那条直线。


== 7.4　新的线性组合


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/Vegetables_small.jpg", width: 45%))
]


我们在上一节找到的 PC 直线可以写成


#aside-note[图片来源：Sara Holmes]


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
P C = 1 / 2 upright("disc") + 1 / 2 upright("weight") .
$, text(size: 9pt)[(7.2)])]



主成分是原始测量变量的#emph[线性组合];，它们提供了一个#emph[新的坐标系];。为了理解#strong[线性组合];究竟是什么，我们可以打个比方。调制一杯健康果汁时，你会按照类似下面的配方来操作：


$
V & = 2 times upright("Beet") + 1 times upright("Carrot")\

 & + 1 / 2 upright("Gala") + 1 / 2 upright("GrannySmith")\

 & + 0.02 times upright("Ginger") + 0.25 times upright("Lemon") .
$



这个配方就是各种果汁（原始变量）的线性组合。结果得到一个新变量 $V$，而系数 $( 2 \, 1 \, 1 / 2 \, 1 / 2 \, 0.02 \, 0.25 )$ 被称为#strong[载荷];。


#callout("warning", [问题 7.9])[
你会如何计算一杯果汁的卡路里？

]


=== 7.4.1　最优直线


变量的线性组合在高维空间中定义一条直线，这与我们在二维散点图平面上构造直线的方式相同。正如我们在那种情形中所看到的，可以选择用来投影数据的直线有很多条，但对于我们的目的而言，存在一条“最佳”直线。


所有点在所有变量上的总方差是可以分解的。在主成分分析中，我们利用这样一个事实：各点到任意直线的距离的总平方和可以分解为到直线的距离与沿直线的方差两部分。


我们看到，主成分既最小化了到直线的距离，也最大化了沿直线方向的投影方差。


为什么最大化沿直线的方差是个好主意？让我们再看一个从三维投影到二维的例子。事实上，人类的视觉就依赖于这样的降维：


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/CAM3.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.12　一个神秘的剪影。]]
]


#callout("warning", [问题 7.10])[
图 7.12 展示了一个三维物体的二维投影。这个物体是什么？

]


#callout("warning", [问题 7.11])[
图 7.12 和图 7.14 这两个投影，你觉得哪一个信息量更大？为什么？

]


#callout("note", [解答])[
可以认为，使影子面积最大化的投影能展示更多的“信息”。

]


== 7.5　主成分分析的工作流程


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/orgacp1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.13　在主成分分析的过程中需要做出许多选择。]]
]


PCA 所依据的原理是：先找到展现最大惯性/变异性的轴，去掉该方向上的变异性，然后迭代寻找次优的正交轴，依此类推。实际上，我们并不需要真的进行迭代，所有这些轴都可以通过一次被称为#strong[奇];异#strong[值];#strong[分];解（Singular Value Decomposition，SVD）的线性代数运算求得（下文我们会更深入地讨论其中的细节）。


在图 7.13 的示意图中，我们看到首先要计算均值和方差，并且必须决定是直接使用协方差矩阵还是相关矩阵。下一步是选择 $k$，即我们认为与数据相关的成分个数。我们说 $k$ 是该近似的秩。如何最优地选择 $k$ 是一个困难的问题，我们将在下文讨论如何处理它。选择 $k$ 需要查看由各主成分依次解释的方差所绘制的图。一旦选定了 $k$，我们就可以继续把数据投影到新的 $k$ 维子空间中。


主成分分析工作流程的最终结果，是同时展示变量和样本的有用映射图。理解这些图是如何构建的，将使我们能从中获取最多的信息。


== 7.6　主成分分析的内部机制：降秩


这一小节是为那些线性代数知识已有些模糊的读者准备的。它试图在不涉及太多数学记号的情况下，为主成分分析背后的奇异值分解方法提供一些直观理解。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/CAM4.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.14　同一物体的另一个二维投影如图 7.12 所示。这里，这个视角提供了更多信息。一般来说，选择使点的离散程度（也就是方差）最大的视角，通常能提供最多的信息。我们希望尽可能多地看到变异，这正是主成分分析所做的。]]
]


矩阵的奇异值分解会找出横向和纵向的向量（称为奇异向量）以及归一化数值（称为奇异值）。与之前一样，我们先给出正向生成过程的解释，然后再进行实际的反向工程——这正是构建该分解时所用的方法。为了校准每一步的含义，我们将先从一个人工构造的例子开始，再过渡到真实数据的复杂性。


=== 7.6.1　秩一矩阵


一个简单的生成模型可以演示#strong[矩阵的秩];的含义，并解释我们在实践中如何求出它。假设我们有两个向量：$u$（一个单列矩阵）和 $v^t = t ( v )$（一个单行矩阵——即单列矩阵 $v$ 的转置）。例如，$u = vec(1, 2, 3, 4)$ 和 $v = vec(2, 4, 8)$。$v$ 的转置记作 $v^t = t ( v ) = ( 2 #h(0em) 4 #h(0em) 8 )$。我们依次用 $v^t$ 的每个元素去乘 $u$ 的一个副本，如下所示：


第 0 步：#linebreak(); 


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[X]], [#strong[2]], [#strong[4]], [#strong[8]]),
  [1], [], [], [],
  [2], [], [], [],
  [3], [], [], [],
  [4], [], [], [],
)


第 1 步：#linebreak(); 


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[X]], [#strong[2]], [#strong[4]], [#strong[8]]),
  [1], [2], [], [],
  [2], [4], [], [],
  [3], [6], [], [],
  [4], [8], [], [],
)


第 2 步：#linebreak(); 


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[X]], [#strong[2]], [#strong[4]], [#strong[8]]),
  [1], [2], [4], [],
  [2], [4], [8], [],
  [3], [6], [12], [],
  [4], [8], [16], [],
)


第 3 步：#linebreak(); 


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[X]], [#strong[2]], [#strong[4]], [#strong[8]]),
  [1], [2], [4], [8],
  [2], [4], [8], [16],
  [3], [6], [12], [24],
  [4], [8], [16], [32],
)


因此，矩阵 $X$ 的 $( 2 \, 3 )$ 元素记作 $x_(2 \, 3)$，由 $u_2$ 乘以 $v_3$ 得到。我们可以写成


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
X = mat(delim: "(", 2, 4, 8; 4, 8, 16; 6, 12, 24; 8, 16, 32; #none) = u * t ( v ) = u * v^t
$, text(size: 9pt)[(7.3)])]



这里得到的矩阵 $X$ 被称为秩为 1 的矩阵，因为 $u$ 和 $v$ 都只有一列。


#callout("warning", [问题 7.12])[
为什么说写成 $X = u * v^t$ 比完整写出矩阵 $X$ 更为经济？

]


#callout("note", [解答])[
$X$ 有 $4 times 3 = 12$ 个元素，而用 $u$ 和 $v$ 来表示它只需要 $4 + 3 = 7$ 个数。当 $u$ 或 $v$ 更长时，这种压缩效果就更加显著。

]


另一方面，假设我们想反过来处理，化简下面给出的另一个具有 3 行 4 列（12 个数）的矩阵 $X$。我们是否总能以类似的方式把它表示为向量的乘积而不损失信息？在图 7.15 和图 7.16 所示的示意图中，彩色方块的面积与矩阵（7.4）中各单元格的数值成比例。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/SVD-mosaicXplot0.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.15　一些特殊的矩阵，其内部的数值使它们很容易被分解。此图中的每个彩色矩形，其面积都对应于其中的数值。]]
]


#callout("warning", [问题 7.13])[
下面是我们要分解的矩阵 $X$。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
mat(delim: "[", X, x_(.1), x_(.2), x_(.3), x_(.4); x_(1.), 780, 936, 1300, 728; x_(2.), 75, 90, 125, 70; x_(3.), 540, 648, 900, 504)
$, text(size: 9pt)[(7.4)])]



$X$ 已在图 7.15 中重新绘制为一系列矩形。我们应该在白色的 $u$ 和 $v$ 方框中填入什么数，才能使矩形的边长之积给出这些数值？

]


像 $X$ 这样具有完美“矩形”特殊性质的矩阵，被称为秩为 1 的矩阵。我们可以用矩形的面积来表示 $X$ 中的数值，其中矩形的边长由侧边向量（$u$ 和 $v$）中的值给出。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch07/SVD-mosaicXplot1.png", height: 6cm),
    image("../figures/ch07/SVD-mosaicXplot2.png", height: 6cm),
    image("../figures/ch07/SVD-mosaicXplot3.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.16　单元格中的数字等于 (a)、(b) 和 (c) 中相应边缘的乘积。我们可以用几种不同的方式由乘积构造出这些单元格。在 (c) 中，我们强制边缘的范数为 $1$。]]
]


从图 7.16 中我们看到，$X$ 的分解并不唯一：向量 $u$ 和 $v$ 有若干候选选择。我们通过要求每个向量元素的平方和等于 1（即称向量 $v$ 和 $u$ 的范数为 1）来使这一选择唯一。这样一来，我们还需要额外记录一个数字，用它去乘各个乘积，它代表了 $X$ 的“整体尺度”。这就是我们放在左上角的那个数值，称为奇异值 $s_1$。在下面的 R 代码中，我们首先假设已知 #raw("u");、#raw("v"); 和 #raw("s1"); 中的值；稍后我们会看到一个能替我们求出这些值的函数。我们在 R 中检验一下乘法与范数的性质：


```r
u = c(0.8196, 0.0788, 0.5674)
v = c(0.4053, 0.4863, 0.6754, 0.3782)
s1 = 2348.2
sum(u^2)
```


```
[1] 1
```


```r
sum(v^2)
```


```
[1] 1
```


```r
s1 * u %*% t(v)
```


```
     [,1] [,2] [,3] [,4]
[1,]  780  936 1300  728
[2,]   75   90  125   70
[3,]  540  648  900  504
```


```r
X - s1 * u %*% t(v)
```


```
         [,1]   [,2]   [,3]   [,4]
[1,] -0.03419 0.0745 0.1355 0.1221
[2,]  0.00403 0.0159 0.0252 0.0186
[3,] -0.00903 0.0691 0.1182 0.0982
```


#callout("warning", [问题 7.14])[
在 R 中尝试运行 #raw("svd(X)");。仔细查看 #raw("svd"); 函数输出的各个组成部分。检查这次调用所得的各个矩阵中每一列的范数。上面那个 #raw("s1"); = 2348.2 的值是从哪里来的？

]


#callout("note", [解答])[
```r
svd(X)$u[, 1]
svd(X)$v[, 1]
sum(svd(X)$u[, 1]^2)
sum(svd(X)$v[, 1]^2)
svd(X)$d
```

]


事实上，在这个具体例子中我们很幸运：可以看到第二个和第三个奇异值为 0（在我们所关心的数值精度范围内）。这就是为什么我们说 $X$ 的#strong[秩];为 1。对于更一般的矩阵 $X$，很少能够恰好将 $X$ 写成这种两个向量乘积的形式。下一小节将展示当 $X$ 的秩不为 1 时如何对其进行分解：我们只需要更多的成分即可。


=== 7.6.2　我们如何唯一地找到这样的分解？


在上面的分解中，有三个要素：水平方向和垂直方向的奇异向量，以及对角角落处的那个数，称为奇异值。这些都可以用奇异值分解函数（#raw("svd");）求得。例如：


```r
Xtwo = matrix(c(
    12.5, 35,   25, 25,
     9  , 14,   26, 18,
    16. , 21,   49, 32,
    18. , 28,   52, 36,
    18, 10.5, 64.5, 36),
  ncol = 4,
  byrow = TRUE)
USV = svd(Xtwo)
```


#callout("warning", [问题 7.15])[
查看 #raw("USV"); 对象，即调用 #raw("svd"); 函数所得的结果。它包含哪些组成部分？

]


#callout("note", [解答])[
```r
names(USV)
```


```
[1] "d" "u" "v"
```


```r
USV$d
```


```
[1] 1.35e+02 2.81e+01 3.52e-15 9.08e-16
```


所以 135.1 就是第一个奇异值 #raw("USV$d[1]");。

]


#callout("warning", [问题 7.16])[
检验相继的每一对奇异向量如何改进我们对 #raw("Xtwo"); 的近似。关于第三个和第四个奇异值，你注意到了什么？

]


#callout("note", [解答])[
```r
Xtwo - USV$d[1] * USV$u[, 1] %*% t(USV$v[, 1])
```


```
        [,1]   [,2]    [,3]   [,4]
[1,]  0.8748  19.05 -10.104  1.750
[2,]  0.0808   1.76  -0.933  0.162
[3,] -0.0470  -1.02   0.543 -0.094
[4,]  0.1616   3.52  -1.866  0.323
[5,] -0.6963 -15.16   8.043 -1.393
```


```r
Xtwo -
  USV$d[1] * USV$u[, 1] %*% t(USV$v[, 1]) -
  USV$d[2] * USV$u[, 2] %*% t(USV$v[, 2])
```


```
         [,1]      [,2]     [,3]     [,4]
[1,] 7.99e-15  3.55e-15 8.88e-15 7.99e-15
[2,] 1.98e-15 -5.11e-15 9.66e-15 0.00e+00
[3,] 2.92e-15 -2.89e-15 1.61e-14 6.09e-15
[4,] 4.33e-15 -2.22e-15 1.51e-14 7.22e-16
[5,] 2.22e-15 -7.11e-15 2.49e-14 7.99e-15
```


第三个和第四个奇异值非常小，以至于对近似没有改进（在舍入误差范围内），因此我们可以断定 #raw("Xtwo"); 的秩为 2。

]


同样，把像 #raw("Xtwo"); 这样的秩 2 矩阵写成若干秩 1 矩阵之和的方式有很多种：为了保证唯一性，我们对奇异向量再施加一个#footnote[在前文中，我们把向量的范数取为 1。];条件。奇异分解的输出向量不仅范数等于 1，而且 $U$ 矩阵中的每个列向量都与之前的所有列向量正交。我们记作 $u_(dot.op 1) perp u_(dot.op 2)$，这意味着相同位置上的值乘积之和为 $0$：$sum_i u_(i 1) u_(i 2) = 0$。$V$ 矩阵也是如此。


#callout("tip", [任务])[
通过计算 $U$ 矩阵与 $V$ 矩阵的交叉乘积来检验正交归一性：


```r
t(USV$u) %*% USV$u
t(USV$v) %*% USV$v
```

]


下面让我们对 #raw("scaledTurtles"); 矩阵进行奇异值分解。


```r
turtles.svd = svd(scaledTurtles)
turtles.svd$d
```


```
[1] 11.75  1.42  1.00
```


```r
turtles.svd$v
```


```
      [,1]   [,2]   [,3]
[1,] 0.579  0.325  0.748
[2,] 0.578  0.483 -0.657
[3,] 0.575 -0.813 -0.092
```


```r
dim(turtles.svd$u)
```


```
[1] 48  3
```


#callout("warning", [问题 7.17])[
从 #raw("svd"); 的输出中，你能对 turtles 矩阵得出什么结论？

]


#callout("note", [解答])[
#raw("turtles.svd$v"); 的第一列表明，这三个变量的系数几乎相等。其他值得注意的“巧合”包括：


```r
sum(turtles.svd$v[, 1]^2)
```


```
[1] 1
```


```r
sum(turtles.svd$d^2) / 47
```


```
[1] 3
```


我们看到这些系数实际上是 $sqrt(1 \/ 3)$，且奇异值的平方和等于 $( n - 1 ) times p$。

]


=== 7.6.3　奇异值分解


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/SumRankOneD.png", width: 45%))
]


$X$ 被加性分解为若干秩为 1 的部分。$u$ 中的每个向量组合成 $U$ 矩阵，$v$ 中的每个向量组合成 $V$。#emph[奇异值分解];（Singular Value Decomposition）为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright(bold(X)) = U S V^t \, V^t V = bb(I) \, U^t U = bb(I) \,
$, text(size: 9pt)[(7.5)])]



其中 $S$ 是由奇异值构成的对角矩阵，$V^t$ 是 $V$ 的转置，$bb(I)$ 是单位矩阵。表达式 7.5 可以按元素写成


$
X_(i j) = u_(i 1) s_1 v_(1 j) + u_(i 2) s_2 v_(2 j) + u_(i 3) s_3 v_(3 j) + . . . + u_(i r) s_r v_(r j) \,
$



$U$ 和 $V$ 被称为标准正交的#footnote[这与正态分布无关，它表示正交且范数为 1。];，因为它们自身的交叉乘积是单位矩阵。


=== 7.6.4　主成分


奇异值分解得到的奇异向量（由 R 中的 #raw("svd"); 函数提供）包含放在原始变量前面的系数，用来构造信息量更大的变量，我们称之为主成分。我们把它写作：


$
Z_1 = v_11 X_(dot.op 1) + v_21 X_(dot.op 2) + v_31 X_(dot.op 3) + dots.h.c + v_(p 1) X_(dot.op p) .
$



如果 #raw("usv = svd(X)");，那么 $( v_11 \, v_21 \, v_31 \, . . . )$ 由 #raw("usv$v"); 的第一列给出；$Z_2$ 类似地由 #raw("usv$v"); 的第二列给出，依此类推。$p$ 是 $X$ 的列数，也是 $V$ 的行数。这些新变量 $Z_1 \, Z_2 \, Z_3 \, . . .$ 的方差按大小递减：$s_1^2 gt.eq s_2^2 gt.eq s_3^2 gt.eq . . .$。


#callout("warning", [问题 7.18])[
将第一个奇异值 #raw("d[1]"); 与 #raw("u[,1]"); 相乘，计算海龟数据的第一主成分。还有另一种计算它的方法吗？

]


#callout("note", [解答])[
我们用以下代码来演示：


```r
US = turtles.svd$u[, 1, drop = FALSE] %*% turtles.svd$d[1]
XV = scaledTurtles %*% turtles.svd$v[, 1, drop = FALSE]
max(abs(US - XV))
```


我们也可以用矩阵代数看出 $X V$ 与 $U S$ 是相同的。请记住 $V$ 是正交的，因此 $V^t V = bb(I)$ 且 $X V = U S V^t V = U S thin bb(I)$。


#emph[注：];下面代码第一行中的 #raw("drop = FALSE"); 参数确保所选的矩阵列保留 #emph[matrix]; / #emph[array]; 类属性，从而可以用于矩阵乘法运算符。或者，你也可以使用普通的乘法运算符 #raw("*");。在第二行中，#raw("drop = FALSE"); 并非严格必需，但我们为了对称起见仍保留了它。

]


下面是两个有用的事实，先用文字表述，再用数学简写给出。


主成分的个数 $k$ 总是选得少于原始变量的个数或观测的个数。我们是在“降低”问题的维度：


$
k lt.eq min ( n \, p ) .
$



主成分变换的定义是：第一主成分具有尽可能大的方差（也就是说，尽可能多地解释数据中的变异），而其后的每个成分依次在与前面各成分正交的约束下取得尽可能高的方差：


$
max_(a X perp b X) upright("var") ( upright("Proj")_(a X) ( X ) ) \, #h(2em) upright("其中 ") b X = upright("先前的各成分")
$



== 7.7　在主平面上绘制观测点


我们重新来看只含 #raw("discus"); 和 #raw("weight"); 两个变量的运动员数据。在 7.3.2 节中，我们计算了第一主成分，并将其表示为图 7.11 中的紫色直线。我们已经证明 $Z_1$ 是由对角线给出的线性组合。由于这些系数的平方和必须等于 $1$，我们有


$
Z_1 = - 0.707 * upright("athletes disc") - 0.707 * upright("athletes weight") .
$



#aside-note[这就相当于两个坐标分别为 $c_1 = 0.7071$ 和 $c_2 = 0.7071$ 的情形。]


#callout("warning", [问题 7.19])[
#raw("svd"); 函数的输出中，哪一部分给出了第一主成分系数，也就是所谓的 PC #strong[载荷];？

]


#aside-note[注意，我们使用的是 #raw("svda");，它是对 #raw("discus"); 和 #raw("weight"); 这两个变量做 svd 所得到的结果。]


#callout("note", [解答])[
```r
svda$v[, 1]
```


```
[1] -0.707 -0.707
```

]


如果我们旋转 #raw("(discus, weight)"); 平面，使紫色直线成为水平的 $x$ 轴，就得到了所谓的第一个#strong[主平面];。


```r
ppdf = tibble(PC1n = -svda$u[, 1] * svda$d[1], PC2n = svda$u[, 2] * svda$d[2])
gg = ggplot(ppdf, aes(x = PC1n, y = PC2n)) +
  geom_point() +
  geom_hline(yintercept = 0, color = "purple", linewidth = 1.5, alpha = 0.5) +
  xlab("PC1 ") +
  ylab("PC2") +
  xlim(-3.5, 2.7) +
  ylim(-2, 2) +
  coord_fixed()
gg +
  geom_point(aes(x = PC1n, y = 0), color = "red") +
  geom_segment(aes(xend = PC1n, yend = 0), color = "red")
gg +
  geom_point(aes(x = 0, y = PC2n), color = "blue") +
  geom_segment(aes(yend = PC2n, xend = 0), color = "blue") +
  geom_vline(xintercept = 0, color = "skyblue", linewidth = 1.5, alpha = 0.5)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch07/fig-pcablue-1.png", width: 100%),
    image("../figures/ch07/fig-pcablue-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.17　当我们只有两个原始变量时，PCA 变换就是一个简单的旋转；新坐标总是被选为水平轴和垂直轴。]]
]


#callout("warning", [问题 7.20])[
+ 图 7.17 中红色线段的平方和的均值等于多少？ 图 7.17 等于多少？
+ 这与红色点的方差相比如何？
+ 计算图 7.17 中蓝色线段的标准差与红色线段的标准差之比， 图 7.17 。并将其与第 1 和第 2 奇异值之比进行比较。

]


#callout("note", [解答])[
+ 红色线段的平方和对应于第二个奇异值的平方：


```r
sum(ppdf$PC2n^2)
```


```
[1] 6.2
```


```r
svda$d[2]^2
```


```
[1] 6.2
```


由于红色线段的均值为零，上述量也与方差成正比：


```r
mean(ppdf$PC2n)
```


```
[1] 5.45e-16
```


```r
var(ppdf$PC2n) * (nrow(ppdf) - 1)
```


```
[1] 6.2
```


+ 红色点的方差为 var(ppdf\$PC1n) ，它比我们在 a) 中计算的结果要大，这是由第一主成分的设计所决定的。


```r
var(ppdf$PC1n)
```


```
[1] 1.81
```


```r
var(ppdf$PC2n)
```


```
[1] 0.194
```


+ 我们通过如下计算，求出纵轴与横轴上各点所解释的标准差之比：


```r
sd(ppdf$PC1n) / sd(ppdf$PC2n)
```


```
[1] 3.05
```


```r
svda$d[1] / svda$d[2]
```


```
[1] 3.05
```

]


#callout("tip", [任务])[
使用 #raw("prcomp"); 对 athletes 数据的前两列进行主成分分析，查看输出结果，并将其与奇异值分解进行比较。

]


=== 7.7.1　turtles 数据的主成分分析


现在，我们想对 turtles 数据进行一次完整的主成分分析。请回忆一下，我们已经查看过一维和二维数据的汇总统计量。现在我们要回答关于这些重新缩放数据的“真实”维数的问题。


在下面的代码中，我们使用函数 #raw("princomp");。它的返回值是一个列表，包含绘制和解释主成分分析所需的全部重要信息。


```r
cor(scaledTurtles)
```


```
       length width height
length  1.000 0.978  0.965
width   0.978 1.000  0.961
height  0.965 0.961  1.000
```


```r
pcaturtles = princomp(scaledTurtles)
pcaturtles
```


```
Call:
princomp(x = scaledTurtles)

Standard deviations:
Comp.1 Comp.2 Comp.3 
 1.695  0.205  0.145 

 3  variables and  48 observations.
```


```r
library("factoextra")
fviz_eig(pcaturtles, geom = "bar", bar_width = 0.4) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-PCAturtles-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.18　碎石图显示了标准化 turtles 数据的特征值（#raw("scaledTurtles");）：其中一个值较大，另外两个值较小。这些数据（几乎）是一维的。我们将看到为什么这一维度被称为大小轴，这是生物测量数据中常见的现象 #raw("( Jolicoeur and Mosimann 1960 )");。]]
]


#callout("warning", [问题 7.21])[
许多主成分分析函数是由不同团队在不同时期、不同领域开发的。这可能会造成混淆，尤其是因为它们采用了不同的命名约定。我们来比较其中的三个函数；运行下面几行代码，并查看生成的对象：


```r
svd(scaledTurtles)$v[, 1]
prcomp(turtles[, -1])$rotation[, 1]
princomp(scaledTurtles)$loadings[, 1]
library("ade4")
dudi.pca(turtles[, -1], nf = 2, scannf = FALSE)$c1[, 1]
```


如果在 #raw("prcomp"); 和 #raw("princomp"); 函数中禁用缩放，会发生什么？

]


在下文中，我们始终假设矩阵 $X$ 表示经过中心化和缩放后的矩阵。


#callout("warning", [问题 7.22])[
#raw("prcomp"); 函数生成的新变量中观测值的坐标（记作 #raw("res");）保存在结果的 #raw("scores"); 槽中。查看 #raw("turtles"); 的 PC1，并将其与 #raw("res$scores"); 进行比较。将标准差 #raw("sd1"); 与 #raw("res"); 对象中的标准差以及得分的标准差进行比较。

]


#callout("note", [解答])[
```r
res = princomp(scaledTurtles)
PC1 = scaledTurtles %*% res$loadings[, 1]
sd1 = sqrt(mean(res$scores[, 1]^2))
```

]


#callout("warning", [问题 7.23])[
检验 #raw("res$scores"); 矩阵的正交性。为什么我们不能说它是#strong[正交规范];的？

]


现在我们要把 PC 得分（$U S$）和载荷系数（$V$）结合起来。同时展示样本和变量的图称为#strong[双标图（biplot）];。使用下面的 #strong[#link("https://cran.r-project.org/web/packages/factoextra/")[factoextra];]; 包函数，一行代码即可完成。


```r
# See https://github.com/kassambara/ggpubr/issues/645
#| warning.known: !expr c("Using `size` aesthetic for lines was deprecated in ggplot2 3.4.0.")
#| fig-width: 6
#| fig-height: 2
#| fig-margin: false
#| fig-cap-location: margin
#| fig-cap: "A biplot of the first two dimensions showing both variables and observations. The arrows show the variables. The turtles are labeled by sex. The extended horizontal direction is due to the size of the first eigenvalue, which is much larger than the second."
fviz_pca_biplot(pcaturtles, label = "var", habillage = turtles[, 1]) +
  ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-turtlebiplot-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.19　前两个维度的双标图，同时显示变量与观测。箭头表示变量，龟按性别标记；水平方向拉得很长，是因为第一特征值远大于第二特征值。]]
]


#callout("warning", [问题 7.24])[
能否得到一张以 PC1 为横轴、高度大于宽度的 PCA 图？

]


#callout("note", [解答])[
PC1 方向上点的方差是 $lambda_1 = s_1^2$，它总是大于 $lambda_2 = s_2^2$，因此 PCA 图总是宽大于高。

]


#callout("warning", [问题 7.25])[
观察图 7.19：a) 雄龟还是雌龟体型往往更大？#linebreak(); b) 这些箭头告诉我们关于相关性的什么信息？

]


#callout("warning", [问题 7.26])[
将每个新坐标的方差与 PCA #raw("dudi.pca"); 函数返回的特征值进行比较。

]


#callout("note", [解答])[
```r
pcadudit = dudi.pca(scaledTurtles, nf = 2, scannf = FALSE)
apply(pcadudit$li, 2, function(x) sum(x^2) / 48)
```


```
 Axis1  Axis2 
2.9357 0.0428 
```


```r
pcadudit$eig
```


```
[1] 2.9357 0.0428 0.0214
```

]


现在我们通过绘制所谓的相关圆（correlation circle）来考察新旧变量之间的关系。这里纵横比为 1，各变量用箭头表示，如图 7.20 所示。箭头的长度表示投影到第一主平面上的质量：


```r
fviz_pca_var(pcaturtles, col.circle = "black") +
  ggtitle("") +
  xlim(c(-1.2, 1.2)) +
  ylim(c(-1.2, 1.2))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-turtlesCirclef-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.20　“相关圆”的一部分，展示了原始变量。它们彼此之间以及与新主成分之间的相关性，由各向量之间的夹角以及各轴与向量之间的夹角给出。]]
]


#callout("warning", [问题 7.27])[
请解释我们的海龟数据矩阵的行数与下列各数之间的关系：


```r
svd(scaledTurtles)$d / pcaturtles$sdev
sqrt(47)
```

]


#callout("note", [解答])[
在计算方差协方差矩阵时，许多实现使用 $1 \/ ( n - 1 )$ 作为分母。这里 $n = 48$，因此方差之和会偏差一个 48/47 的因子。

]


这组数据很好地说明了：有时数据中几乎所有的变异都可以在一个低维空间中被捕捉到——在这里，三维数据基本上可以用一条直线来替代。请记住：$X^t C = V S U^t U S = V S^2 .$ #strong[主成分];就是矩阵 $C = U S$ 的各列。$U$ 的 $p$ 列（即上面 #raw("svd"); 函数输出中记为 #raw("USV$u"); 的矩阵）被重新缩放，使其范数为 $( s_1^2 \, s_2^2 \, . . . \, s_p^2 )$。每一列都有各自所#emph[负责];解释的方差。注意，这些数值是递减的。


#aside-note[如果我们只想要第一个主成分，那就是 $c_1 = s_1 u_1$。注意 $\| \| c_1 \| \|^2 = s_1^t u_1 u_1^t s_1 = s_1^2 u_1^t u_1 = s_1^2 = lambda_1$]


如果矩阵 $X$ 来自对 $n$ 个不同样本或标本的研究，那么主成分就为这 $n$ 个点提供了新的坐标，如图 7.17 所示。在 PCA 函数的结果中，这些有时被称为#emph[得分];（scores）。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/xkcdEigenVectors.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.21　xkcd 的又一精彩之作：这次是关于特征向量的。]]
]


在深入更详细的例子之前，我们先总结一下 SVD 和 PCA 所提供的内容：


- 每个主成分都有一个由相应特征值（即相应奇异值的平方）度量的方差。
- 新变量被构造为相互正交。由于它们也是中心化的，这意味着它们互不相关。在数据服从正态分布的情况下，这也意味着它们相互独立。
- 当各变量经过重新缩放后，所有变量的方差之和就等于变量的个数（$= p$）。方差之和可以通过将交叉乘积矩阵的对角线元素相加来计算#footnote[对角线元素之和称为矩阵的#strong[迹];。];。
- 主成分按其特征值的大小排序。在决定保留多少个成分之前，我们总是要先查看碎石图。最佳做法还包括像我们在图 7.19 中所做的那样，为每个主成分轴标注其解释的方差比例。


#aside-note[#strong[特征分解：];X 与自身的交叉乘积满足 $X^t X = V S U^t U S V^t = V S^2 V^t = V Lambda V^t$，其中 $V$ 称为对称矩阵 $X^t X$ 的特征向量矩阵，而 $Lambda$ 是由 $X^t X$ 的特征值构成的对角矩阵。]


#callout("tip", [任务])[
在维基百科上查阅“特征值”（eigenvalue）。试着找到一句不用公式就能定义它的句子。为什么特征向量会在《灰姑娘》（Cinderella）中派上用场（勉强说得通的话）？（参见图 7.21 中的 xkcd 漫画。）

]


#aside-note[如果需要线性代数基础方面的帮助，时间紧迫但积极性高的学生可以查阅 #link("https://www.khanacademy.org/math/linear-algebra/alternate-bases/eigen-everything/v/linear-algebra-introduction-to-eigenvalues-and-eigenvectors")[可汗学院（Khan's Academy）];。如果你有更多时间并希望深入学习，#link("http://ocw.mit.edu/courses/mathematics/18-06-linear-algebra-spring-2010")[Gil Strang 在 MIT 的课程];堪称经典，#link("http://math.mit.edu/linearalgebra")[该书的部分内容可在线获取]; #raw("( Strang 2009 )");。]


=== 7.7.2　完整分析：十项全能运动员


我们在本章前面已经开始查看这些数据了。在这里，我们将逐步进行一次完整的多元分析。首先，让我们再看一下相关矩阵，它刻画了变量间的两两关联。我们已经在图 7.5 中将其绘制成了彩色热图。


```r
cor(athletes_3) 
```


```
         m100   long  weight  high    m400  m110    disc   pole   javel   m1500
m100   1.0000 0.5406  0.2099 0.143  0.5951 0.636  0.0495 0.3852  0.0670  0.2442
long   0.5406 1.0000  0.1419 0.273  0.5106 0.481  0.0419 0.3499  0.1817  0.3914
weight 0.2099 0.1419  1.0000 0.122 -0.0972 0.292  0.8064 0.4800  0.5977 -0.2686
high   0.1428 0.2731  0.1221 1.000  0.0850 0.307  0.1474 0.2132  0.1159  0.1066
m400   0.5951 0.5106 -0.0972 0.085  1.0000 0.538 -0.1386 0.3175 -0.1197  0.5819
m110   0.6361 0.4811  0.2921 0.307  0.5383 1.000  0.1091 0.5252  0.0700  0.1320
disc   0.0495 0.0419  0.8064 0.147 -0.1386 0.109  1.0000 0.3440  0.4429 -0.3970
pole   0.3852 0.3499  0.4800 0.213  0.3175 0.525  0.3440 1.0000  0.2742  0.0369
javel  0.0670 0.1817  0.5977 0.116 -0.1197 0.070  0.4429 0.2742  1.0000 -0.0887
m1500  0.2442 0.3914 -0.2686 0.107  0.5819 0.132 -0.3970 0.0369 -0.0887  1.0000
```


然后我们来看碎石图，它将帮助我们选择一个秩 $k$ 来表示这些数据的本质。


```r
pca.ath = dudi.pca(athletes_3, scannf = FALSE)
pca.ath$eig
```


```
 [1] 3.408 2.593 0.943 0.886 0.570 0.496 0.427 0.306 0.268 0.104
```


```r
fviz_eig(pca.ath, geom = "bar", bar_width = 0.3) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-screeplota-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.22　运动员数据的碎石图表明，数据中的大部分变异可以用一个二维平面（由前两个主成分张成）来捕捉。]]
]


图 7.22 中的碎石图显示，特征值在第二个之后出现了明显的下降。这表明在秩为 2 时可以获得很好的近似。让我们通过将原始变量的载荷投影到两个新轴（即主成分）上，来解读前两个轴的含义。


```r
fviz_pca_var(pca.ath, col.var = "blue", repel = TRUE) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-athletecorr-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.23　原始变量的相关圆。]]
]


```r
fviz_pca_ind(pca.ath, repel = TRUE) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-athletepc-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.24　第一主平面，显示了运动员的投影。你注意到这些号码的排布有什么特点吗？]]
]


#callout("warning", [问题 7.28])[
如果我们观察图 7.24 中显示的运动员本身，会注意到一种轻微的排序效应。你能看出运动员的成绩与他们在图 7.24 中的编号之间存在某种关系吗？

]


#callout("note", [解答])[
如果你按照编号顺序玩“连连看”，把各点依次连起来，你可能会发现，与随机分配编号的情形相比，你在图某一侧停留的时间要更多。

]


事实证明，#raw("olympic"); 数据集中还有可用的补充信息。一个名为 #raw("score"); 的额外向量变量记录了比赛的最终得分，即 1988 年奥运会男子十项全能的成绩。


```r
olympic$score
```


```
 [1] 8488 8399 8328 8306 8286 8272 8216 8189 8180 8167 8143 8114 8093 8083 8036
[16] 8021 7869 7860 7859 7781 7753 7745 7743 7623 7579 7517 7505 7422 7310 7237
[31] 7231 7016 6907
```


那么，让我们来看一下运动员的第一主成分坐标与这一得分之间的散点图，如图 7.25 所示。可以看到这两个变量之间存在很强的相关性。我们注意到，1 号运动员（他实际上获得了奥运会十项全能金牌）得分最高，但 PC1 值并不是最高的。你认为这是为什么？


```r
ggplot(
  data = tibble(
    pc1 = pca.ath$li[, 1],
    score = olympic$score,
    label = rownames(athletes_3)
  ),
  mapping = aes(y = score, x = pc1)
) +
  geom_text(aes(label = label)) +
  stat_smooth(method = "lm", se = FALSE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-AthleteScorePCA-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.25　#raw("olympic$score"); 与第一主成分之间的散点图。各点按其在数据集中的顺序标注。可以看到很强的相关性。为什么这不是一条完全线性的拟合？]]
]


=== 7.7.3　如何选择 $k$，即维数？


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-screeploteq-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.26　一张显示“危险地”相近方差的碎石图。若选择以方差的 80% 这一硬性阈值作为截断，会得到不稳定的主成分图。由于没有这样的截断，对应于 3 个相近特征值的三维子空间的坐标轴是不稳定的，无法逐一解释。]]
]


在前面的例子中我们已经看到，主成分分析的第一步是绘制新变量方差（即 #strong[特征值];）的碎石图。在看到这张图之前，我们无法确定需要多少个维度。原因在于，有些情况下主成分的定义并不明确：当相邻的两个或三个主成分的方差非常接近时，会得到如图 7.26 所示的碎石图，此时对应于这组相近特征值的子空间是存在的。在本例中，它就是由 $u_2 \, u_3 \, u_4$ 生成的三维空间。这些向量单独来看并无意义，我们无法解释它们的载荷。这是因为对某个观测稍作改动，就可能得到一组完全不同的三个向量；这些向量会生成相同的三维空间，但载荷却可能大相径庭。我们称这些主成分是不稳定的。


== 7.8　主成分分析作为探索性工具：利用额外信息


我们已经看到，与回归不同，主成分分析对所有变量一视同仁（前提是各变量已经过预处理，具有等价的标准差）。不过，我们仍然可以将其他连续变量或分类因子映射到图上，以帮助解释结果。通常我们掌握着关于样本的补充信息，例如糖尿病数据中的诊断标签，或 T 细胞基因表达数据中的细胞类型。


这里我们来看看如何利用这些额外的变量来辅助解读结果。存储这类所谓#emph[元数据];（metadata）的最佳位置是数据对象的相应槽位（例如 Bioconductor 的 #emph[SummarizedExperiment]; 类）；次佳位置是同时存放数值数据的数据框的附加列。而在实际中，这类信息往往以或多或少难以辨认的方式存储在矩阵的行名中。下面我们需要面对的就是后一种情形，我们借助 #raw("substr"); 技巧来提取细胞类型，并在图 7.27 中展示碎石图，在图 7.28 中展示主成分分析结果。


```r
pcaMsig3 = dudi.pca(
  Msig3transp,
  center = TRUE,
  scale = TRUE,
  scannf = FALSE,
  nf = 4
)
fviz_screeplot(pcaMsig3) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-tcellexpr-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.27　T 细胞表达数据主成分分析的碎石图。]]
]


```r
ids = rownames(Msig3transp)
celltypes = factor(substr(ids, 7, 9))
status = factor(substr(ids, 1, 3))
table(celltypes)
```


```
celltypes
EFF MEM NAI 
 10   9  11 
```


```r
cbind(pcaMsig3$li, tibble(Cluster = celltypes, sample = ids)) %>%
  ggplot(aes(x = Axis1, y = Axis2)) +
  geom_point(aes(color = Cluster), size = 5) +
  geom_hline(yintercept = 0, linetype = 2) +
  geom_vline(xintercept = 0, linetype = 2) +
  scale_color_discrete(name = "Cluster") +
  coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-tcelltypes-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.28　对 156 个与三种不同 T 细胞类型（效应 T 细胞、初始 T 细胞和记忆 T 细胞）的特异性相关的基因表达数据所做的主成分分析。同样可以看到，图形沿第一主轴方向被拉长，因为该轴解释了大部分方差。注意，有一个 T 细胞样本似乎被错误标注了。]]
]


=== 7.8.1　质谱数据分析


这些数据需要经过精细的预处理，才能得到我们想要的矩阵——以相关特征为列、样本为行。从原始质谱读数开始，处理步骤包括提取相关特征的峰、在多个样本间对峰进行对齐，以及估计峰高。具体的繁琐细节请读者参阅 Bioconductor #strong[#link("https://bioconductor.org/packages/xcms/")[xcms];]; 包的 vignette 文档。我们从文件 #raw("mat1xcms.RData"); 中加载一个按上述方式生成的数据矩阵。下面代码的输出见图 7.29 和图 7.30。


```r
load("../data/mat1xcms.RData")
dim(mat1)
```


```
[1] 399  12
```


```r
pcamat1 = dudi.pca(t(mat1), scannf = FALSE, nf = 3)
fviz_eig(pcamat1, geom = "bar", bar_width = 0.7) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-xset3scree-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.29　展示小鼠数据特征值的碎石图。]]
]


```r
dfmat1 = cbind(
  pcamat1$li,
  tibble(
    label = rownames(pcamat1$li),
    number = substr(label, 3, 4),
    type = factor(substr(label, 1, 2))
  )
)
pcsplot = ggplot(
  dfmat1,
  aes(x = Axis1, y = Axis2, label = label, group = number, colour = type)
) +
  geom_text(size = 4, vjust = -0.5) +
  geom_point(size = 3) +
  ylim(c(-18, 19))
pcsplot +
  geom_hline(yintercept = 0, linetype = 2) +
  geom_vline(xintercept = 0, linetype = 2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-Stretchedbiplot-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.30　#raw("mat1"); 数据的第一主平面，它解释了 59% 的方差。]]
]


#callout("warning", [问题 7.29])[
观察图 7.30，这些样本在平面上的分布看起来是随机的吗？你是否注意到任何可以用标签解释的结构？

]


#callout("note", [解答])[
如果你亲自绘制这张图，答案就会（更加）显而易见：基因敲除样本总是位于其配对的野生型样本下方。我们将在下一章讨论监督式多元方法时重新审视这个例子。


```r
pcsplot + geom_line(colour = "red")
```

]


=== 7.8.2　双标图与标度化


在前一个例子中，测量的变量数目太多，无法将变量和样本同时有效地绘制在同一张图上。在这个例子中，我们对一个简单的数据集绘制主成分分析双标图：该数据集包含对不同葡萄酒的化学测量值，同时我们还有一个分类 #raw("wine.class"); 变量。分析从考察变量间的二维相关性以及变量的热图开始。


```r
library("pheatmap")
load("../data/wine.RData")
load("../data/wineClass.RData")
wine[1:2, 1:7]
```


```
  Alcohol MalicAcid  Ash AlcAsh  Mg Phenols Flav
1    14.2      1.71 2.43   15.6 127    2.80 3.06
2    13.2      1.78 2.14   11.2 100    2.65 2.76
```


```r
pheatmap(1 - cor(wine), treeheight_row = 0.2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-WineHeatplot-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.31　1 与相关系数之差可以作为变量之间的距离，用它来绘制变量间关联的热图。]]
]


#strong[双标图（biplot）];是对观测空间和变量空间的同时呈现。在如图 7.32 这样的主成分分析双标图中，箭头表示旧变量投影到由前两个新坐标轴所定义的平面上的方向。图中观测点只是带颜色的圆点，颜色根据所绘制的葡萄酒类型来选定。我们可以结合样本点来解读变量的方向，例如蓝色点来自 barbera 组，其苹果酸（Malic Acid）含量高于其他葡萄酒。


```r
winePCAd = dudi.pca(wine, scannf = FALSE)
table(wine.class)
```


```
wine.class
    barolo grignolino    barbera 
        59         71         48 
```


```r
fviz_pca_biplot(
  winePCAd,
  geom = "point",
  habillage = wine.class,
  col.var = "violet",
  addEllipses = TRUE,
  ellipse.level = 0.69
) +
  ggtitle("") +
  coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-WineBiplot2-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.32　包含三种葡萄酒（barolo、grignolino 和 barbera）椭圆的主成分分析双标图。每个椭圆的轴长由一个标准差给出。向量 #raw("Phenols");、#raw("Flav"); 与 #raw("Proa"); 之间的夹角很小，表明它们高度相关；而 #raw("Hue"); 与 #raw("Alcohol"); 则不相关。]]
]


解读多元分析图形需要尽可能利用所有可获得的信息；这里我们同时利用了样本及其分组以及各变量，来理解不同葡萄酒之间的主要差异。


=== 7.8.3　加权主成分分析的一个例子


有时我们希望考察不同组或不同观测之间的变异，但又想对它们进行加权。例如，当各组的样本量差别很大时就会出现这种情况。让我们重新审视第 3 章中已经见过的 Hiiragi 数据。在下面的代码中，我们选取野生型（WT）样本以及总体方差最大的前 100 个特征。


```r
data("x", package = "Hiiragi2013")
xwt = x[, x$genotype == "WT"]
sel = order(rowVars(Biobase::exprs(xwt)), decreasing = TRUE)[1:100]
xwt = xwt[sel, ]
tab = table(xwt$sampleGroup)
tab
```


```

     E3.25 E3.5 (EPI)  E3.5 (PE) E4.5 (EPI)  E4.5 (PE) 
        36         11         11          4          4 
```


```r
xwt$weight = 1 / as.numeric(tab[xwt$sampleGroup])
pcaMouse = dudi.pca(
  as.data.frame(t(Biobase::exprs(xwt))),
  row.w = xwt$weight,
  center = TRUE,
  scale = TRUE,
  nf = 2,
  scannf = FALSE
)
fviz_eig(pcaMouse) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-resPCADscree-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.33　Hiiragi 数据加权主成分分析的碎石图。第二个特征值之后的骤降表明进行二维主成分分析是合适的。]]
]


```r
fviz_pca_ind(pcaMouse, geom = "point", col.ind = xwt$sampleGroup) +
  ggtitle("") +
  coord_fixed()
```


从 #raw("tab"); 可以看出，各组的代表性相当不均衡。为了解决这一问题，我们按各组样本量的倒数对每个样本重新加权。#strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 包中的 #raw("dudi.pca"); 函数有一个 #raw("row.w"); 参数，我们可以在其中输入权重。代码的输出结果见图 7.33 和图 7.34。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch07/fig-resPCADplot-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.34　对 Hiiragi 数据进行加权主成分分析的输出结果。样本按其所属分组着色。]]
]


== 7.9　本章小结


#strong[矩阵的预处理]; 多元数据分析需要有“意识”的预处理。在查看了所有均值、方差和一维直方图之后，我们学习了如何对数据进行重新缩放和重新中心化。


#strong[投影到新变量上]; 我们了解了如何在不损失太多信息的情况下，将高维数据投影到较低的维度（最常用的是二维平面和三维空间）。主成分分析寻找的是由原始（旧）变量的线性组合构成的、信息量更大的新变量。


#strong[矩阵分解]; PCA 的基础是对矩阵 $X$ 进行所谓的奇异值分解（SVD）。这种分解提供了低秩近似，并且等价于 $X^t X$ 的特征分解。奇异值的平方等于特征值，也等于新变量的方差。在决定需要多少个坐标轴来重现数据中的信号之前，我们总是系统地绘制这些值。


两个非常接近的特征值可能产生高度不稳定的得分或主成分得分。因此必须查看特征值的碎石图，并避免分离对应于这些相近特征值的坐标轴。这可能需要使用交互式的三维或四维投影，多个 R 包都提供了这类功能。


#strong[双标图表示]; 观测空间天然是一个 $p$ 维空间（$p$ 个原始变量提供了坐标），而变量空间则是 $n$ 维的。我们研究过的两种分解（奇异值/特征值和奇异向量/特征向量）为这两个空间都提供了新的坐标，有时我们称其中一个为另一个的对偶。我们可以把观测和变量同时投影到相同的特征向量上，由此得到的双标图（biplot）有助于解释 PCA 的结果。


#strong[投影其他分组变量]; 利用关于观测的冗余数据或相关数据，也可以帮助解释 PCA 的结果。


== 7.10　延伸阅读


加深对奇异值分解理解的最好方式是阅读 #raw("Strang ( 2009 )"); 的第 7 章。该书整本都为理解矩阵秩的含义以及行空间与列空间之间的对偶性奠定了所需的线性代数基础 #raw("( Holmes 2006 )");。


关于 PCA 及其相关方法已有完整的教科书问世。#raw("Mardia et al. ( 1979 )"); 是一部标准教材，以经典的方式、借助线性代数和矩阵涵盖了所有多元方法。通过假设数据来自多元正态分布这一参数化假设，#raw("Mardia et al. ( 1979 )"); 还给出了关于成分个数的推断检验以及主成分的极限性质。#raw("Jolliffe ( 2002 )"); 则用整本书的篇幅全面论述了与 PCA 相关的一切内容，并配有大量实例。


我们可以把补充信息融入观测和变量的权重之中。这一方法由法国数据科学家在 20 世纪 70 年代提出，综述见 #raw("Holmes ( 2006 )");，更多示例见第 9 章。


通过添加一个使线性组合中非零系数个数最小化的惩罚项，可以改进 PCA 的解释性和稳定性。#raw("Zou et al. ( 2006 )"); 和 #raw("Witten et al. ( 2009 )"); 开发了稀疏主成分分析，他们的包 #strong[#link("https://cran.r-project.org/web/packages/elasticnet/")[elasticnet];]; 和 #strong[#link("https://cran.r-project.org/web/packages/PMA/")[PMA];]; 提供了 R 实现。


== 7.11　习题


#callout("important", [习题 7.1])[
请通过阅读#link("http://en.wikipedia.org/wiki/Singular_value_decomposition")[维基百科关于 SVD 的条目];的第 1、2、3 节来复习有关 svd 的内容。同时，阅读#link("http://en.wikipedia.org/wiki/Eigendecomposition_of_a_matrix")[维基百科关于矩阵特征分解的条目];的第 1、2、2.1 节，了解相关的特征值分解也会很有帮助。我们知道，一个 $n$ 行 $p$ 列的秩 1 矩阵 $X$ 可以分解为：


$
* * X * * = mat(delim: "(", x_11, x_12, . . ., x_(1 p); x_21, x_22, . . ., x_(2 p); dots.v, dots.v, dots.v, dots.v; x_(n 1), x_(n 2), . . ., x_(n p)) = vec(u_11, u_21, dots.v, u_(n 1), ) times mat(delim: "(", v_11, v_21, dots.h.c, v_(p 1))
$



+ 如果 $X$ 没有全为零的行和列，那么这个分解是唯一的吗？#linebreak();
+ 生成一个秩 1 矩阵。先取一个长度为 15、取值从 2 到 30、步长为 2 的向量，再取一个长度为 4、取值为 3、6、9、12 的向量，然后计算它们的外积。


```r
u = seq(2, 30, by = 2)
v = seq(3, 12, by = 3)
X1 = u %*% t(v)
```


为什么我们必须取 #raw("t(v)");？


+ 现在我们以矩阵的形式加入一些噪声，记作 Materr 这样我们就得到了一个“近似秩 1”的矩阵。


```r
Materr = matrix(rnorm(60, 1), nrow = 15, ncol = 4)
X = X1 + Materr
```


用 #raw("ggplot"); 对 $X$ 进行可视化。


+ 用一个秩 2 矩阵重做同样的分析。

]


#callout("note", [解答])[
注意 #raw("X1"); 也可以按如下方式计算：


```r
outer(u, v)
```


```r
ggplot(data = data.frame(X), aes(x = X1, y = X2, col = X3, size = X4)) +
  geom_point()
```


这里我们看到数据在所有四个维度上都呈线性关系。这就是秩 1 的含义。现在我们来考虑一个秩 2 矩阵。


```r
n = 100
p = 4
Y2 = outer(rnorm(n), rnorm(p)) + outer(rnorm(n), rnorm(p))
head(Y2)
```


```
       [,1]   [,2]   [,3]   [,4]
[1,] -0.361  0.948  0.329 -1.113
[2,] -0.591  2.266  1.527 -0.835
[3,]  0.116 -1.136 -1.256 -0.789
[4,]  0.448  0.493  1.899  3.675
[5,] -0.298  1.921  1.847  0.651
[6,]  0.177 -0.266  0.114  0.821
```


```r
ggplot(data = data.frame(Y2), aes(x = X1, y = X2, col = X3, size = X4)) +
  geom_point()
```


现在显然至少有两个维度，因为如果将数据投影到前两个坐标上（在 R 中把矩阵转换为数据框时，这两个坐标默认称为 #raw("X1"); 和 #raw("X2");），数据在这两个维度上都有变化。所以下一步是设法判断是否存在多于两个的维度。右上方的点离你最近（它们最大），沿着图中向左下方向，那些点离你越来越远。左侧是最蓝的点，而且随着向右移动，这些点似乎呈线性地变暗。你可能已经察觉到，即使“高维”仅仅意味着 4 维，要在高维空间中用肉眼发现低维结构也非常困难！这正是我们依赖奇异值分解的原因之一。


```r
svd(Y2)$d # two non-zero eigenvalues
```


```
[1] 2.57e+01 1.60e+01 1.67e-15 8.95e-16
```


```r
Y = Y2 + matrix(rnorm(n * p, sd = 0.01), n, p) # add some noise to Y2
svd(Y)$d # four non-zero eigenvalues (but only 2 big ones)
```


```
[1] 25.6836 15.9610  0.0977  0.0884
```


这里有两个非零的维度和两个近似为 0 的维度（对于“Y2”来说，它们在计算机容差的平方根范围内等于 0）。

]


#callout("important", [练习 7.2])[
+ 首先创建一个高度相关的二元数据矩阵，例如图中所示的那种 图 7.35 . 提示：使用函数 mvrnorm .


通过查看矩阵的奇异值来检查它的秩。


+ 进行一次主成分分析，并展示旋转后的主成分轴。

]


#callout("note", [解答])[
+ 我们使用如下代码生成相关的二元正态数据：


```r
library("MASS")
mu1 = 1
mu2 = 2
s1 = 2.5
s2 = 0.8
rho = 0.9
sigma = matrix(c(s1^2, s1 * s2 * rho, s1 * s2 * rho, s2^2), 2)
sim2d = data.frame(mvrnorm(50, mu = c(mu1, mu2), Sigma = sigma))
svd(scale(sim2d))$d
```


```
[1] 9.70 1.99
```


```r
svd(scale(sim2d))$v[, 1]
```


```
[1] -0.707 -0.707
```


+ 我们使用 prcomp 进行主成分分析，所得的得分（scores）就给出了所需的旋转。


```r
respc = princomp(sim2d)
dfpc = data.frame(pc1 = respc$scores[, 1], pc2 = respc$scores[, 2])

ggplot(data.frame(sim2d), aes(x = X1, y = X2)) + geom_point()
ggplot(dfpc, aes(x = pc1, y = pc2)) + geom_point() + coord_fixed(2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch07/fig-binormalpc-1.png", height: 6cm),
    image("../figures/ch07/fig-binormalpc-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 7.35　散点图（A）所示的原始数据，以及使用主成分旋转得到的图（B）。]]
]

]


#callout("important", [练习 7.3])[
图 7.35 的（a）部分显示了一个非常狭长的绘图区域，这是为什么？#linebreak(); 如果不使用 #raw("coord_fixed()"); 选项而使用方形的绘图区域，会发生什么？为什么这可能会产生误导？

]


#callout("important", [练习 7.4])[
让我们重新审视 Hiiragi 数据，并比较加权与未加权两种方法。


+ 为未加权的 Hiiragi 数据 #raw("xwt"); 制作相关圆图。哪些基因在第一主平面上的投影最好（最佳近似）？
+ 制作一幅双标图（biplot），标出在第一平面中解释了大部分方差的极端基因变量的标签，并添加样本点。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Abbott, Edwin A. 1884. Flatland: A Romance of Many Dimensions. OUP Oxford. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Flury, Bernard. 1997. A First Course in Multivariate Statistics. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 2006. “Multivariate Analysis: The French way.” In Probability and Statistics: Essays in Honor of David a. Freedman, edited by D. Nolan and T. P. Speed, vol. 56. IMS Lecture Notes–Monograph Series. IMS. http:\/\/www.imstat.org/publications/lecnotes.htm. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan, Michael He, Tong Xu, and Peter P Lee. 2005. “Memory t Cells Have Gene Expression Patterns Intermediate Between Naive and Effector.” PNAS 102 (15): 5519–23. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hotelling, Harold. 1933. “Analysis of a Complex of Statistical Variables into Principal Components.” Journal of Educational Psychology 24 (6): 417–41. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Jolicoeur, Pierre, and James E Mosimann. 1960. “Size and Shape Variation in the Painted Turtle. A Principal Component Analysis.” Growth 24: 339–54. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Jolliffe, Ian. 2002. Principal Component Analysis. Wiley Online Library. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mardia, Kanti, John T Kent, and John M Bibby. 1979. Multiariate Analysis. Academic Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Pearson, Karl. 1901. “LIII. On Lines and Planes of Closest Fit to Systems of Points in Space.” The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science 2 (11): 559–72. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Strang, Gilbert. 2009. Introduction to Linear Algebra. Fourth. Wellesley-Cambridge Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Witten, Daniela M, Robert Tibshirani, and Trevor Hastie. 2009. “A Penalized Matrix Decomposition, with Applications to Sparse Principal Components and Canonical Correlation Analysis.” Biostatistics, kxp008. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Zou, Hui, Trevor Hastie, and Robert Tibshirani. 2006. “Sparse Principal Component Analysis.” Journal of Computational and Graphical Statistics 15 (2): 265–86. ]]
]

