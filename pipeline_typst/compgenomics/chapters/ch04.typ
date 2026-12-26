#import "../template.typ": *
#import "../cetzfigs.typ": *

= 基于无监督机器学习的探索性数据分析
<sec-unsupervisedLearning>
在本章中，我们将重点介绍如何利用一些机器学习技术来探索基因组学数据。数据探索的目标通常有很多。一般来说，我们希望了解数据集中的变量之间如何相互关联，以及由这些变量定义的样本之间如何相互关联。这些信息可用于提出假设、发现样本中的离群值，或识别需要更多数据点的样本分组。本章将重点介绍两大类技术：“聚类”和“降维”。我们将展示如何使用这些技术，以及如何用 R 对其进行可视化。由于这些技术是数据分析的基础，我们将在 #ref(<sec-rnaseqanalysis>)、#ref(<sec-chipseq>)、#ref(<sec-bsseq>) 和 #ref(<sec-multiomics>) 中看到它们更多的应用场景。

== 聚类：基于相似性对样本分组
<clustering-grouping-samples-based-on-their-similarity>
在基因组学中，我们经常需要评估样本之间的相互关系。我们的重复样本是否彼此相似？同一处理组的样本是否具有相似的全基因组信号？患有相似疾病的患者的基因表达谱是否相似？以最后一个问题为例，我们需要在患者的表达谱之间定义一种距离或相似性度量，并利用该度量找出彼此之间比与其他患者更相似的患者群体。从本质上讲，这就是聚类的基本思想：我们需要一个距离度量，以及一种利用该距离度量来寻找自相似分组的方法。聚类在生物信息学以及任何处理高维数据的领域中都是一种无处不在的操作。几乎每一篇包含多个样本的基因组学论文都会用到某种形式的聚类。正因其普遍性和实用性，它是一项必须掌握的技术。

=== 距离度量
<distance-metrics>
聚类的第一个必要步骤是确定距离度量。它就是衡量基因表达之间相似程度的一种度量方式。距离度量有很多种选择，而度量的选择对聚类至关重要。考虑一个简单的例子：我们有 4 位患者，并测量了 3 个基因的表达，数据记录在 #ref(<tbl-exptable>) 中。根据基因表达谱，哪些患者看起来彼此相似？

#figure(
  align(center)[#table(
    columns: 4,
    align: (left,right,right,right,),
    table.header([], [IRX4], [OCT4], [PAX6],),
    table.hline(),
    [patient1], [11], [10], [1],
    [patient2], [13], [13], [3],
    [patient3], [2], [4], [10],
    [patient4], [1], [3], [9],
  )]
  , caption: [患者的基因表达]
  , kind: table
  )
<tbl-exptable>

乍看之下，从表格中可能看不出这一点，但如果我们为每位患者绘制基因表达谱（如 #ref(<fig-expPlot>) 所示），就会发现患者 1 和患者 2 的表达谱彼此之间比患者 3 或患者 4 更为相似。

#figure(image("../figures/expPlot-1.png", width: 50.0%),
  caption: [     不同患者的基因表达值。某些患者的基因表达值彼此相似。   ]
)
<fig-expPlot>

但我们如何量化所看到的现象呢？对于给定的一对患者，衡量其基因表达向量之间距离的一个简单度量是基因表达值之差的绝对值之和。这可以表述为：$d_(A B) = sum_(i = 1)^n \| e_(A i) - e_(B i) \|$，其中 $d_(A B)$ 是患者 A 与患者 B 之间的距离，$e_(A i)$ 和 $e_(B i)$ 分别是患者 A 和患者 B 第 $i$ 个基因的表达值。这种距离度量被称为 #strong["曼哈顿距离"] 或 #strong["L1 范数"]。

另一种距离度量使用距离的平方和，并对所得结果取平方根；该度量可以表述为：$d_(A B) = sqrt(sum_(i = 1)^n \( e_(A i) - e_(B i) \)^2)$。这种距离被称为 #strong["欧氏距离"] 或 #strong["L2 范数"]。它是许多聚类算法通常采用的默认距离度量。由于平方运算的存在，差异很大的值对距离的贡献更大。因此，与曼哈顿距离相比，它更容易受到离群值的影响。不过，一般而言，如果离群值很少，这种距离度量效果良好。

我们要介绍的最后一个度量是 #strong["相关距离"]。它就是 $d_(A B) = 1 - rho$，其中 $rho$ 是两个向量之间的 Pearson 相关系数；在本例中，这些向量就是患者的基因表达谱。使用这种距离时，具有相似模式的基因表达向量之间距离较小，而当向量具有不同模式时，它们之间的距离则较大。在这种情况下，重要的是向量之间的线性相关性，尽管各向量的尺度可能不同。

现在让我们看看如何在 R 中计算这些距离。首先，我们有每位患者的基因表达表。

```r
df
```

```
##          IRX4 OCT4 PAX6
## patient1   11   10    1
## patient2   13   13    3
## patient3    2    4   10
## patient4    1    3    9
```

接下来，我们使用 `dist()` 函数和 `1-cor()` 表达式来计算距离度量。

```r
dist(df,method="manhattan")
```

```
##          patient1 patient2 patient3
## patient2        7                  
## patient3       24       27         
## patient4       25       28        3
```

```r
dist(df,method="euclidean")
```

```
##           patient1  patient2  patient3
## patient2  4.123106                    
## patient3 14.071247 15.842980          
## patient4 14.594520 16.733201  1.732051
```

```r
as.dist(1-cor(t(df))) # correlation distance
```

```
##             patient1    patient2    patient3
## patient2 0.004129405                        
## patient3 1.988522468 1.970725343            
## patient4 1.988522468 1.970725343 0.000000000
```

==== 计算距离之前先进行缩放
<scaling-before-calculating-the-distance>
在进行聚类之前，还有一件事需要处理。我们应该对数据进行归一化吗？表达矩阵中向量的尺度会影响距离计算。基因表达表可能已经过某种归一化处理，因此数值处于可比的尺度上。但有时，如果某个基因的表达值尺度远高于其他基因，那么在使用欧氏距离或曼哈顿距离时，该基因对距离的影响就会比其他基因更大。如果是这种情况，我们可以对变量进行缩放。缩放变量的传统方法是减去均值再除以标准差，这一操作也称为“标准化”。如果对所有基因都进行这一操作，每个基因对距离度量的影响就会相同。是否应用缩放最终取决于我们的数据以及你想要实现的目标。如果基因表达值事先已在患者之间进行了归一化，那么某些基因主导距离度量可能具有生物学意义，因此可能不宜进一步缩放变量。在 R 中，标准化通过 `scale()` 函数完成。这里我们对基因表达值进行缩放。

```r
df
```

```
##          IRX4 OCT4 PAX6
## patient1   11   10    1
## patient2   13   13    3
## patient3    2    4   10
## patient4    1    3    9
```

```r
scale(df)
```

```
##                IRX4       OCT4       PAX6
## patient1  0.6932522  0.5212860 -1.0733721
## patient2  1.0194886  1.1468293 -0.6214260
## patient3 -0.7748113 -0.7298004  0.9603856
## patient4 -0.9379295 -0.9383149  0.7344125
## attr(,"scaled:center")
## IRX4 OCT4 PAX6 
## 6.75 7.50 5.75 
## attr(,"scaled:scale")
##     IRX4     OCT4     PAX6 
## 6.130525 4.795832 4.425306
```

=== 层次聚类
<hiearchical-clustering>
这是最常用的聚类算法之一。使用该算法，你可以看到单个数据点之间的关系以及各聚类之间的关系。其实现方式是基于聚类间距离，逐步将较小的聚类彼此合并。最终，你会得到一个树状结构，即系统树图（dendrogram），它展示了单个数据点与各聚类之间的关系。系统树图的高度表示聚类之间的距离。下面我们演示如何在来自四位患者的玩具数据集上使用该算法。R 中进行层次聚类的基础函数是 `hclust()`。下面我们将该函数应用于患者之间的欧氏距离。得到的聚类树（即系统树图）如 #ref(<fig-expPlot>) 所示。

```r
d=dist(df)
hc=hclust(d,method="complete")
plot(hc)
```

#figure(image("../figures/toyClust-1.png", width: 50.0%),
  caption: [     距离矩阵的系统树图   ]
)
<fig-toyClust>

在上面的代码片段中，我们使用了 `method="complete"` 参数但没有解释它。`method` 参数定义了指导子聚类如何合并的准则。在聚类过程中，从只含单个成员的聚类开始，各聚类根据彼此之间的距离进行合并。定义聚类间距离的方式有很多种，使用不同的定义会得到不同的层次聚类结果。`method` 参数正是用来控制这一点的。该参数可以取若干个值，我们在下面列出并加以说明：

- #strong["complete"] 代表“完全连接”（Complete Linkage），此时两个聚类之间的距离定义为两个聚类中任意成员之间的最大距离。
- #strong["single"] 代表“单连接”（Single Linkage），此时两个聚类之间的距离定义为两个聚类中任意成员之间的最小距离。
- #strong["average"] 代表“平均连接”（Average Linkage），更准确地说是 UPGMA（非加权组平均法，Unweighted Pair Group Method with Arithmetic Mean）方法。此时两个聚类之间的距离定义为两个聚类中任意成员之间距离的平均值。
- #strong["ward.D2"] 和 #strong["ward.D"] 代表 Ward 最小方差法的不同实现。该方法通过基于聚类方差的变化来选择要合并的聚类，从而找到紧凑的球形聚类。当合并后的总方差相对于各聚类方差之和的增量在所有备选合并方案中最小时，才执行合并。

在实际研究中，我们会得到来自数千个基因的表达谱，而且患者数量通常也远多于我们的玩具示例。有一个这样的数据集：它包含 60 份骨髓样本的基因表达值，这些样本来自患有四种主要白血病类型（ALL、AML、CLL、CML）之一的患者，或是非白血病对照。我们将该数据集精简为变异程度最高的前 1000 个基因，以便更易于处理，因为变异不大的基因对患者之间的距离贡献很小。现在我们将使用这个数据集对患者进行聚类，并将这些数值以热图和树状图的形式展示出来。热图以颜色编码的方式展示各基因在不同患者中的表达值。我们将使用的热图函数 `pheatmap()` 也会同时执行聚类。这个包含基因表达的矩阵以行为基因、列为患者。因此，我们还将使用列侧的颜色编码，依据白血病类型来标记各位患者。在层次聚类中，我们将使用 Ward 方法，它通过 `pheatmap()` 函数的 `clustering_method` 参数来指定。所得到的热图如 #ref(<fig-heatmap1>) 所示。

```r
library(pheatmap)
expFile=system.file("extdata","leukemiaExpressionSubset.rds",
                    package="compGenomRData")
mat=readRDS(expFile)

# set the leukemia type annotation for each sample
annotation_col = data.frame(
                    LeukemiaType =substr(colnames(mat),1,3))
rownames(annotation_col)=colnames(mat)
  

pheatmap(mat,show_rownames=FALSE,show_colnames=FALSE,
         annotation_col=annotation_col,
         scale = "none",clustering_method="ward.D2",
         clustering_distance_cols="euclidean")
```

#figure(image("../figures/heatmap1-1.png", width: 50.0%),
  caption: [     白血病患者基因表达值的热图。每一列代表一位患者。各列依据基因表达进行聚类，并按疾病类型（ALL、AML、CLL、CML 或非白血病）以颜色编码   ]
)
<fig-heatmap1>

正如我们在热图中所观察到的，每个聚类都具有一组独特的表达值。主要的聚类几乎完美地区分了各种白血病类型。只有一位 CML 患者被聚类为非白血病样本。这可能意味着基因表达谱足以对白血病类型进行分类。要验证这一点还需要更详细的分析和实验，但通过审视这一探索性分析，我们可以决定下一步将精力集中在哪里。

==== 在哪里切割树？
<where-to-cut-the-tree>
上面的例子看起来界限分明，我们可以凭肉眼从树状图中挑选出聚类。这主要归功于 Ward 方法，它倾向于形成紧凑的聚类。然而，通常情况下我们并没有患者标签，因此很难判断树状图中哪些叶节点（患者）应被视为属于同一个聚类。换句话说，我们应该在多深的位置切割树状图，才能让仍通过剩余子树状图相互连接的患者样本各自构成聚类。`cutree()` 函数提供了相应的功能，既可以输出指定数量的聚类，也可以输出在树状图某一高度处切割所得到的聚类。下面，我们将使用默认方法“完全连锁”（complete linkage）对患者进行层次聚类，并在某一高度切割树状图。在这个例子中，你还会观察到，从 Ward 距离改为完全连锁对聚类结果产生了影响。此时，原本由 Ward 距离所定义的两个聚类彼此更接近，也更难相互区分，如 #ref(<fig-hclustNcut>) 所示。

```r
hcl=hclust(dist(t(mat)))
plot(hcl,labels = FALSE, hang= -1)
rect.hclust(hcl, h = 80, border = "red")
```

#figure(image("../figures/hclustNcut-1.png", width: 50.0%),
  caption: [     通过层次聚类得到的白血病患者树状图。矩形显示了在 `height=80` 处切割树时我们将得到的聚类。   ]
)
<fig-hclustNcut>

```r
clu.k5=cutree(hcl,k=5) # cut tree so that there are 5 clusters

clu.h80=cutree(hcl,h=80) # cut tree/dendrogram from height 80
table(clu.k5) # number of samples for each cluster
```

```
## clu.k5
##  1  2  3  4  5 
## 12  3  9 12 24
```

除了随意指定高度或聚类数量之外，我们还能如何更系统地定义聚类呢？由于这是一个普遍性的问题，我们将在本章后面展示如何确定最优的聚类数量。

=== K 均值聚类
<k-means-clustering>
另一种非常常用的聚类算法是 k-means。该方法将数据点（在我们的示例中即患者）划分或分割为预先设定的 "k" 个聚类 \(Hartigan and Wong 1979)。因此，这类方法通常被称为“划分”（partitioning）方法。该算法以随机选取的 $k$ 个中心或质心（centroid）作为初始值。从某种意义上说，质心就是一个包含多个取值的数据点。在我们的示例中，它是一个带有基因表达值的假想患者。但在初始化阶段，这些基因表达值是在真实患者的基因表达分布范围内随机选取的。算法的下一步是将每位患者分配到距离最近的质心，在下一次迭代中，质心被设置为该聚类内各基因取值的均值。这个设置质心并将患者分配到聚类的过�程不断重复，直到到各聚类质心的距离平方和达到最小为止。

如你所见，该聚类算法以随机初始质心开始。这一特性可能导致算法每次运行的结果都不相同。下面我们演示如何在基因表达数据集上使用 k-means 方法。为了保证结果可重复，我们将使用 `set.seed()`。在实际工作中，你可能需要多次运行该算法，以检验聚类结果是否稳定。

```r
set.seed(101)

# we have to transpore the matrix t()
# so that we calculate distances between patients
kclu=kmeans(t(mat),centers=5)  

# number of data points in each cluster
table(kclu$cluster)
```

```
## 
##  1  2  3  4  5 
## 12 14 11 12 11
```

现在我们来查看每种白血病类型在各聚类中所占的百分比。我们可以用表格的形式将其可视化。从下面的表格可以看出，5 个聚类中的每一个都主要对应 4 种白血病类型之一，或未患白血病的对照患者。

```r
type2kclu = data.frame(
                    LeukemiaType =substr(colnames(mat),1,3),
                    cluster=kclu$cluster)

table(type2kclu)
```

```
##             cluster
## LeukemiaType  1  2  3  4  5
##          ALL 12  0  0  0  0
##          AML  0  1  0  0 11
##          CLL  0  0  0 12  0
##          CML  0  1 11  0  0
##          NoL  0 12  0  0  0
```

另一种相关且可能更稳健的算法称为 #strong["k-medoids"] 聚类 \(Reynolds et al. 2006)。其流程与 k-means 聚类几乎完全相同，只有几点差异。在这种情况下，所选的中心是真实的数据点（在我们的示例中即患者），而且每次迭代中试图优化的度量基于到中心的曼哈顿距离。而在 k-means 中，优化的是距离平方和，即欧氏距离。下面我们演示如何使用 `cluster` 包中的 k-medoids 聚类函数 `pam()`。}

```r
kmclu=cluster::pam(t(mat),k=5) #  cluster using k-medoids

# make a data frame with Leukemia type and cluster id
type2kmclu = data.frame(
                    LeukemiaType =substr(colnames(mat),1,3),
                    cluster=kmclu$cluster)

table(type2kmclu)
```

```
##             cluster
## LeukemiaType  1  2  3  4  5
##          ALL 12  0  0  0  0
##          AML  0 10  1  1  0
##          CLL  0  0  0  0 12
##          CML  0  0  0 12  0
##          NoL  0  0 12  0  0
```

我们无法像层次聚类那样用树状图来可视化划分方法的聚类结果。即使我们能得到患者之间的距离，该算法也不会直接返回聚类之间的距离。不过，如果我们有办法在二维空间中可视化患者之间的距离，就能看出患者与聚类之间的关系。事实上，确实存在一种将患者间距离压缩到二维图上的方法。实现这一目标的方式有很多种，我们将在本章后面介绍这些降维方法，包括我们即将使用的方法。现在，我们将使用一种称为“多维标度”（multi-dimensional scaling）的方法，把患者绘制在二维图上，并按其聚类归属进行颜色编码，如 #ref(<fig-kmeansmds>) 所示。我们将在下文的 #link(<multi-dimensional-scaling>)[多维标度] 一节中更详细地解释这一方法。

```r
# Calculate distances
dists=dist(t(mat))

# calculate MDS
mds=cmdscale(dists)

# plot the patients in the 2D space
plot(mds,pch=19,col=rainbow(5)[kclu$cluster])

# set the legend for cluster colors
legend("bottomright",
       legend=paste("clu",unique(kclu$cluster)),
       fill=rainbow(5)[unique(kclu$cluster)],
       border=NA,box.col=NA)
```

#figure(image("../figures/kmeansmds-1.png", width: 50.0%),
  caption: [     在多维标度图上展示 k-means 聚类的成员归属   ]
)
<fig-kmeansmds>

我们得到的图展示了各聚类之间的分离情况。然而，它并不能很好地展示聚类 3 和聚类 4 之间的分离，这两个聚类分别代表 CML 患者和“无白血病”患者。我们可能需要另一个维度才能恰当地可视化这种分离。此外，这两个聚类在层次聚类中也是密切相关的。

=== 如何选择聚类数目 "k"
<how-to-choose-k-the-number-of-clusters>
到目前为止，我们一直回避着如何选择最优聚类数目的问题。我们如何确定在树状图的何处剪开，或者该选择哪个 k 值？首先，这是一个困难的问题。通常，各个聚类具有不同的粒度。有些聚类紧密而紧凑，有些则较为宽泛，而且这两类聚类可能出现在同一个数据集中。在可视化时，一些大的聚类看起来可能包含子聚类。那么我们应该把大聚类视为一个聚类，还是把其中的子聚类视为独立的聚类？有一些指标可以提供帮助，但并没有确定的答案。下面我们将介绍其中几个。

==== 轮廓系数（Silhouette）
<silhouette>
衡量聚类质量的一种方法是度量一组聚类中数据点预期的自相似特性。轮廓系数（silhouette value）正是做这件事的，它衡量的是一个数据点与其所属聚类的相似程度，与其他聚类相比如何 \(Rousseeuw 1987)。轮廓系数的取值范围是 -1 到 +1：正值表示该数据点与其所属聚类匹配良好；值为零则属于临界情况；若为负值，则意味着该数据点可能被错误聚类，因为它与相邻聚类更为相似。如果大多数数据点都具有较高的轮廓系数值，那么该聚类就是合适的。理想情况下，可以用不同的 $k$ 参数（表示聚类数目）创建许多不同的聚类结果，并利用平均轮廓系数值来评估它们的合理性。在 R 中，轮廓系数在文档中被称为 silhouette widths。

每个数据点都会计算一个轮廓系数（silhouette value）。在我们当前的例子中，每位患者都会得到一个轮廓系数，用以衡量其与所分配到的簇的匹配程度。形式化地，其计算方式如下。对于每个数据点 $i$，我们计算 $a \( i \)$，它表示 $i$ 与同一簇内所有其他数据点之间的平均距离。这反映了该点与所在簇的契合程度。对于同一个数据点，我们还要计算 $b \( i \)$，它表示 $i$ 到所有其他簇（即 $i$ 不属于的簇）中各点的最低平均距离。具有该最低平均距离 $b \( i \)$ 的簇就是数据点 $i$ 的“邻近簇”，因为它是该数据点的次优归属簇。于是，给定数据点的轮廓系数即为 $s \( i \) = frac(b \( i \) - a \( i \), max { a \( i \) \, b \( i \) })$。

如上所述，当 $b \( i \)$ 较高而 $a \( i \)$ 较低时，该量为正值，意味着数据点 $i$ 与其所在簇高度相似。而如果数据点与其邻近簇的相似程度高于所分配的簇，则轮廓系数 $s \( i \)$ 为负值。

在 R 中，我们可以使用 `cluster::silhouette()` 函数计算轮廓系数。下面，我们使用 `pam()` 函数并结合 `k=5` 来计算 k-medoids 聚类的轮廓系数。所得的轮廓系数如 #ref(<fig-sill>) 所示。

```r
library(cluster)
set.seed(101)
pamclu=cluster::pam(t(mat),k=5)
plot(silhouette(pamclu),main=NULL)
```

#figure(image("../figures/sill-1.png", width: 50.0%),
  caption: [     使用 `k=5` 的 k-medoids 聚类轮廓系数   ]
)
<fig-sill>

现在，让我们计算不同 $k$ 值下的平均轮廓系数并进行比较。我们将使用 `sapply()` 函数来获取 2 到 7 之间各 $k$ 值对应的平均轮廓系数。在 `sapply()` 内部有一个匿名函数，它执行聚类并为每个 $k$ 计算平均轮廓系数。展示不同 $k$ 值下平均轮廓系数的图形见 #ref(<fig-sillav>)。

```r
Ks=sapply(2:7,
    function(i) 
      summary(silhouette(pam(t(mat),k=i)))$avg.width)
plot(2:7,Ks,xlab="k",ylab="av. silhouette",type="b",
     pch=19)
```

#figure(image("../figures/sillav-1.png", width: 40.0%),
  caption: [     `k` 取 2 到 7 之间各值时 k-medoids 聚类的平均轮廓系数   ]
)
<fig-sillav>

在本例中，$k$ 的最佳取值似乎是 4。当 `k=4` 时，k-medoids 函数 `pam()` 通常会把 CML 和“无白血病”病例聚在一起，而根据我们之前进行的层次聚类，它们也是彼此相关的簇。

==== Gap 统计量
<gap-statistic>
由于聚类的目标是找到彼此相似的数据点，因此可以合理地预期：在簇数正确的情况下，簇内总变异应达到最小。单个簇的簇内变异可以简单地定义为相对于簇均值（在本例中即 k-means 算法中定义的质心）的平方和。而簇内总变异则是各簇簇内变异之和。其形式化定义如下：

$W_k = sum_(k = 1)^K sum_(upright(x)_i in C_k) \( upright(x)_i - mu_k \)^2$

其中 $upright(x)_i$ 是簇 $k$ 中的一个数据点，$mu_k$ 是簇均值，$W_k$ 就是我们所描述的簇内总变异量。然而问题在于，该变异量会随簇数的增加而减小。质心越多，各点到质心的距离就越小。一种更可靠的做法是以某种方式从参考零分布中计算出期望变异，并将其与每个 $k$ 下的观测变异进行比较。在 gap 统计量方法中，期望分布是通过从原始数据的边界处采样数据点，并进行多轮采样计算簇内变异量得到的（\(Tibshirani et al. 2001)。这样，我们就得到了无聚类情形下变异性的期望值，然后将其与观测到的簇内变异进行比较。期望变异同样会随簇数增加而下降，但在最优簇数处，期望变异与观测变异之间的距离最远。这个距离被称为 #strong["gap 统计量"]，定义如下：$upright(G a p)_n \( k \) = E_n^(*) { log W_k } - log W_k$，其中 $E_n^(*) { log W_k }$ 是在样本量为 $n$ 时从参考分布得到的对数尺度期望变异，$log W_k$ 是观测变异。我们的目标是选择使 $upright(G a p)_n \( k \)$ 最大化的簇数 $k$。

我们可以用 `cluster::clusGap()` 函数轻松计算 gap 统计量。现在我们将使用该函数来计算患者基因表达数据的 gap 统计量。所得的 gap 统计量如 #ref(<fig-clusGap>) 所示。

```r
library(cluster)
set.seed(101)
# define the clustering function
pam1 <- function(x,k) 
  list(cluster = pam(x,k, cluster.only=TRUE))

# calculate the gap statistic
pam.gap= clusGap(t(mat), FUN = pam1, K.max = 8,B=50)

# plot the gap statistic accross k values
plot(pam.gap, main = "Gap statistic for the 'Leukemia' data")
```

#figure(image("../figures/clusGap-1.png", width: 50.0%),
  caption: [     使用 k-medoids（pam）算法对白血病数据集聚类的 gap 统计量。   ]
)
<fig-clusGap>

在本例中，如果以最大值为最佳，则 gap 统计量显示 $k = 7$ 是最佳选择。然而，在 $k = 6$ 之后，该统计量的曲线大致趋于平稳。这一观察已被纳入基于 gap 统计量选择最佳 $k$ 值的算法中。一种合理的做法是将模拟误差（#ref(<fig-clusGap>) 中的误差条）考虑在内，选取其 gap 统计量大于或等于 $k + 1$ 的 gap 统计量减去模拟误差的最小 $k$。形式化地，我们会选取满足以下条件的最小 $k$：$upright(G a p) \( k \) gt.eq upright(G a p) \( k + 1 \) - s_(k + 1)$，其中 $s_(k + 1)$ 是 $upright(G a p) \( k + 1 \)$ 的模拟误差。

使用这一流程，我们得到 $k = 6$ 作为最优簇数。从生物学角度看，我们知道有 5 个主要的患者类别，但这并不意味着我们所研究的癌症不存在亚类别或亚型。

==== 其他方法
<other-methods>
还有其他多种方法可以帮助判断簇的数量。事实上，`NbClust` 包提供了 30 种不同的方法来确定最优簇数，并可以提供投票机制来选出最佳簇数。下面我们展示如何使用该函数来实现其中一些最优簇数检测方法。}

```r
library(NbClust)
nb = NbClust(data=t(mat), 
             distance = "euclidean", min.nc = 2,
        max.nc = 7, method = "kmeans",
        index=c("kl","ch","cindex","db","silhouette",
                "duda","pseudot2","beale","ratkowsky",
                "gap","gamma","mcclain","gplus",
                "tau","sdindex","sdbw"))

table(nb$Best.nc[1,]) # consensus seems to be 3 clusters 
```

然而，读者应当牢记，聚类是一种探索性技术。如果你对数据点拥有可靠的标签，那么聚类也许只是一种合理性检验，此时你应该转而直接进行预测建模。然而在生物学中，可靠的标签很少见，而且事物具有不同的粒度。以我们一直在使用的白血病患者案例为例，众所周知，白血病类型存在亚型，这些亚型具有不同的突变谱，因而具有不同的分子特征。正因如此，某些最优聚类数方法判定更多的聚类才合适，这并不令人意外。另一方面，CML（慢性髓系白血病）是一种进展缓慢的疾病，其分子特征可能更接近“无白血病”患者，因此聚类算法可能会混淆两者，具体取决于算法运行时所采用的粒度。聚类之后查看热图总是有益的：如果你的数据点具有有意义的自相似性，即使你手头的标签并不认同存在不同的聚类，你也可以进行下游分析，以更好地理解这些子聚类。正如我们所见，我们可以估计最优聚类数，但不能把这一估计当作绝对真理。给定更多数据点或一组不同的表达特征，你可能会得到不同的最优聚类结果，或者所谓的最优聚类可能会忽略数据中先前已知的亚群。

== 降维技术：在二维空间中可视化复杂数据集
<dimensionality-reduction-techniques-visualizing-complex-data-sets-in-2d>
在统计学中，降维技术是一类通过获取一组主变量来减少随机变量数目的过程。例如，在跨不同患者样本的基因表达矩阵这一背景下，这可能意味着获得一组新的变量来覆盖若干组基因中的变异。这样一来，样本就可以用少数几个主变量而非数千个基因来表示。这对可视化、聚类和预测建模都很有用。

=== 主成分分析
<principal-component-analysis>
主成分分析（PCA）也许是考察高维数据最流行的技术。关于 PCA 如何实现降维存在多种解释。我们首先关注几何解释，在这种解释下，该操作可以被理解为对数据的原始维度进行旋转。为此，我们回到示例基因表达数据集。在这个例子中，我们将仅用两个基因 CD33（ENSG00000105383）和 PYGL（ENSG00000100504）的表达谱来表示患者。这样我们就可以在散点图中将它们可视化（见 #ref(<fig-scatterb4PCA>)）。

```r
plot(mat[rownames(mat)=="ENSG00000100504",],
     mat[rownames(mat)=="ENSG00000105383",],pch=19,
     ylab="CD33 (ENSG00000105383)",
     xlab="PYGL (ENSG00000100504)")
```

#figure(image("../figures/scatterb4PCA-1.png", width: 60.0%),
  caption: [     白血病患者中 CD33 和 PYGL 基因的表达值。   ]
)
<fig-scatterb4PCA>

PCA 对原始数据空间进行旋转，使新坐标系的轴指向数据方差最大的方向。这些轴或新变量被称为主成分（PCs），并按方差大小排序：第一主成分 PC 1 代表数据方差最大的方向；第二主成分 PC 2 的方向则代表与第一主成分正交的剩余方差中最大的方向。这一过程可以自然地扩展以获得所需数量的主成分，它们共同张成一个覆盖所需方差量的成分空间。在我们这个只包含两个基因的玩具示例中，主成分被叠加绘制在原始散点图上；在下一幅图中，我们将展示基于主成分的新坐标系。我们将用 `princomp()` 函数计算 PCA；该函数同时也会返回新坐标。这些新坐标只是数据在新坐标系上的投影。我们将用指示最大变异方向的特征向量来装饰散点图。然后，我们将绘制新坐标（结果图见 #ref(<fig-pcaRot>)）。这些新坐标由 `princomp()` 函数自动计算。请注意，在绘制坐标时以及计算 PCA 之前，我们都使用了 `scale()` 函数。该函数对数据进行中心化，也就是从每个列向量中的元素减去该列向量的均值，这实质上使各列的均值为零。它还会将数据除以中心化后各列的标准差。这两个操作有助于把数据带到统一的尺度上，这一点很重要，可以避免 PCA 受数据中不同尺度的影响。

```r
par(mfrow=c(1,2))

# create the subset of the data with two genes only
# notice that we transpose the matrix so samples are 
# on the columns
sub.mat=t(mat[rownames(mat) %in% c("ENSG00000100504","ENSG00000105383"),])

# ploting our genes of interest as scatter plots
plot(scale(mat[rownames(mat)=="ENSG00000100504",]),
     scale(mat[rownames(mat)=="ENSG00000105383",]),
     pch=19,
     ylab="CD33 (ENSG00000105383)",
     xlab="PYGL (ENSG00000100504)",
     col=as.factor(annotation_col$LeukemiaType),
     xlim=c(-2,2),ylim=c(-2,2))

# create the legend for the Leukemia types
legend("bottomright",
       legend=unique(annotation_col$LeukemiaType),
       fill =palette("default"),
       border=NA,box.col=NA)

# calculate the PCA only for our genes and all the samples
pr=princomp(scale(sub.mat))


# plot the direction of eigenvectors
# pr$loadings returned by princomp has the eigenvectors
arrows(x0=0, y0=0, x1 = pr$loadings[1,1], 
         y1 = pr$loadings[2,1],col="pink",lwd=3)
arrows(x0=0, y0=0, x1 = pr$loadings[1,2], 
         y1 = pr$loadings[2,2],col="gray",lwd=3)


# plot the samples in the new coordinate system
plot(-pr$scores,pch=19,
     col=as.factor(annotation_col$LeukemiaType),
     ylim=c(-2,2),xlim=c(-4,4))

# plot the new coordinate basis vectors
arrows(x0=0, y0=0, x1 =-2, 
         y1 = 0,col="pink",lwd=3)
arrows(x0=0, y0=0, x1 = 0, 
         y1 = -1,col="gray",lwd=3)
```

#figure(image("../figures/pcaRot-1.png", width: 60.0%),
  caption: [     PCA 的几何解释：找到指向方差最大方向的特征向量。特征向量可以用作新的坐标系。   ]
)
<fig-pcaRot>

如你所见，新坐标系本身就很有用。代表第一主成分的 X 轴把淋巴母细胞白血病和髓系白血病的数据分离开来。

在这里，PCA 是通过一种称为特征分解的操作计算协方差矩阵的特征向量而得到的。协方差矩阵由表达矩阵中成对变量之间的协方差得到，也就是简单地由 $"cov" \( X \, Y \) = 1 / n sum_(i = 1)^n \( x_i - mu_X \) \( y_i - mu_Y \)$ 给出，其中在本例中 $X$ 和 $Y$ 是某个样本中基因的表达值。这个量衡量的是事物如何共同变化：如果样本 A 中高表达的基因在样本 B 中也高表达，而样本 A 中低表达的基因在样本 B 中也低表达，那么样本 A 和 B 之间就是正协方差。如果情况相反，它们之间就是负协方差。这个量与相关性有关，正如我们在上一章中看到的，相关系数就是标准化后的协方差。变量之间的协方差可以用 `cov()` 函数计算得到，对这样的矩阵进行特征分解会产生一组正交向量，它们张成了变异最大的方向。在二维情形下，你可以把这个操作想象成让两条互相垂直的直线一起旋转，直到它们指向数据中大部分变异所在的方向，类似于 #ref(<fig-pcaRot>)。一个重要的直观认识是：当特征向量所规定的旋转完成后，旋转后数据集中变量之间的协方差将为零。旋转后数据集的协方差与原始数据集的协方差之间存在着严格的数学关系。这就是为什么在协方差矩阵上进行操作与原始数据集的旋转相关联。

```r
cov.mat=cov(sub.mat) # calculate covariance matrix
cov.mat
eigen(cov.mat) # obtain eigen decomposition for eigen values and vectors
```

协方差矩阵的特征向量和特征值分别指示数据变异的方向和大小。在我们的可视化示例中，特征向量就是所谓的主成分。特征向量指示方向，而特征值指示该方向上的变异大小。特征向量和特征值成对出现：每个特征向量都有一个对应的特征值，且特征向量之间彼此线性无关，也就是说它们像上面工作示例中那样是正交的或不相关的。特征向量按其对应的特征值排序，特征值越大，该特征向量越重要，因为与其他特征向量相比，它解释了更多的变异。PCA 的这一特性使降维成为可能。有时我们可以在二维或三维中展示包含许多变量的数据集，因为这些排在最前面的特征向量有时就足以捕获数据中的大部分变异。`screeplot()` 函数以 `princomp()` 或 `prcomp()` 函数的输出作为输入，并绘制各特征向量所解释的方差。

==== 奇异值分解与主成分分析
<singular-value-decomposition-and-principal-component-analysis>
计算 PCA 更常用的方法是通过所谓的奇异值分解（SVD）。这带来了对 PCA 的另一种解释，称为“潜因子”或“潜成分”解释。稍后我们会更清楚地说明“潜因子”的含义。SVD 是一种矩阵分解算法，它将输入矩阵 $X$ 分解为如下三个矩阵：$upright(X) = U S V^T$。本质上，许多矩阵都可以分解为多个矩阵的乘积，本章稍后还会介绍其他技术。奇异值分解如 #ref(<fig-SVDcartoon>) 所示。$U$ 是以特征阵列（eigenarrays）为列的矩阵，其维度与输入矩阵相同；在其他地方你可能会看到这些列被称为特征测定（eigenassays）。$S$ 是对角线上包含奇异值的矩阵。奇异值也被称为特征值，其平方与每个特征向量所解释的变异成正比。最后，矩阵 $V^T$ 的行包含特征向量。其解释仍然与之前相同。从几何上看，特征向量指向数据中方差最大的方向，它们彼此不相关，或在几何上相互正交。这些解释与我们之前所做的完全一致。唯一的细微差别是，分解似乎输出的是 $V^T$，它只是矩阵 $V$ 的转置。不过，R 中的 SVD 算法通常返回矩阵 $V$。如果你想要特征向量，只需使用矩阵 $V$ 的列或 $V^T$ 的行即可。

#figure(image("../figures/SVDcartoon.png", width: 60.0%),
  caption: [     用图解释奇异值分解（SVD）。   ]
)
<fig-SVDcartoon>

#ref(<fig-SVDcartoon>) 中一个新出现的概念是特征阵列（eigenarrays）。特征阵列有时也称为特征测定（eigenassays），代表样本空间，可用于绘制样本之间而非基因之间的关系。这样，SVD 提供了比基于协方差矩阵的 PCA 更多的信息：它为我们提供了一种同时总结基因和样本的方式。我们可以将基因表达谱投影到前两个特征基因（eigengenes）上，得到基因的二维表示；而借助 SVD，我们还可以将样本投影到前两个特征阵列上，得到样本的二维散点图表示。如果我们拥有基于时间的表达谱，特征向量可以代表样本间独立的表达程序，例如细胞周期。然而，并不能保证每个特征向量都具有生物学意义。类似地，每个特征阵列代表具有特定表达特征的样本。例如，激活了某条特定通路的样本可能与 SVD 返回的某个特征阵列相关。

之前，为了将样本映射到降维后的二维空间，我们必须在使用 `princomp()` 函数之前先对“基因×样本”矩阵进行转置。现在，我们将先对“基因×样本”矩阵使用 SVD 得到特征阵列，并用它将样本绘制到降维后的坐标上。我们会将原始表达数据中的列投影到特征阵列上，并在散点图中使用前两个维度。查看代码你会发现，投影使用的是 $U^T X$ 操作，如果遵循线性代数的推导，它其实就是 $S V^T$。这一次我们还会对转置后的“基因×样本”矩阵使用 `prcomp()` 函数执行 PCA，以获得类似的信息，并将样本绘制在降维后的坐标上。

```r
par(mfrow=c(1,2))
d=svd(scale(mat)) # apply SVD
assays=t(d$u) %*% scale(mat) # projection on eigenassays
plot(assays[1,],assays[2,],pch=19,
     col=as.factor(annotation_col$LeukemiaType))
#plot(d$v[,1],d$v[,2],pch=19,
#     col=annotation_col$LeukemiaType)
pr=prcomp(t(mat),center=TRUE,scale=TRUE) # apply PCA on transposed matrix

# plot new coordinates from PCA, projections on eigenvectors
# since the matrix is transposed eigenvectors represent 
plot(pr$x[,1],pr$x[,2],col=as.factor(annotation_col$LeukemiaType))
```

#figure(image("../figures/svd-1.png", width: 65.0%),
  caption: [     对矩阵及其转置进行 SVD   ]
)
<fig-svd>

正如你在 #ref(<fig-svd>) 中所见，两种方法都能实现样本的分离，只是结果略有不同。这种差异来自中心化和缩放。第一种情况我们对列进行缩放和中心化，第二种情况由于矩阵被转置，我们是对行进行缩放和中心化。如果不做任何缩放或中心化，我们会得到完全相同的图。

===== 作为潜因子/潜变量的特征向量
<eigenvectors-as-latent-factorsvariables>
最后，我们可以通过 SVD 引入 PCA 的潜因子解释。如前所述，特征向量也可以被解释为由多个基因共享的表达程序，例如在测量取自不同时间点的样本的基因表达时的细胞周期表达程序。在这种解释下，表达程序的线性组合构成了基因的表达谱。线性组合就是将表达程序乘以一个权重再相加。我们的 $U S V^T$ 矩阵乘法可以被重新整理以得到这样的理解：我们可以将特征数组 $U$ 与对角特征值矩阵 $S$ 相乘，得到一个称为 $W$ 的 m×n 权重矩阵，即 $W = U S$，然后我们可以把等式改写为权重矩阵与特征向量矩阵的乘积 $X = W V^T$，如 #ref(<fig-SVDasWeigths>) 所示。

#figure(image("../figures/SVDasWeights.png", width: 70.0%),
  caption: [     重组为 m×n 权重矩阵与特征向量乘积的奇异值分解（SVD）   ]
)
<fig-SVDasWeigths>

经过这一简单变换后，事情就很清楚了：如果特征向量代表表达程序，那么它们的线性组合就构成了单个基因的表达谱。举例来说，我们可以展示前两个特征向量以一定权重线性组合，能够近似基因表达矩阵中某个假设基因的表达谱。#ref(<fig-SVDlatentExample>) 展示了特征向量 1 和特征向量 2 以 $W$ 矩阵中的某些权重组合后，可以近似我们示例基因的基因表达模式。

#figure(image("../figures/SVDlatentExample.png", width: 55.0%),
  caption: [     一个基因的基因表达可以被视为特征向量的线性组合。   ]
)
<fig-SVDlatentExample>

然而，SVD 并不关心生物学。特征向量只是从数据中在正交性和变异方向的约束下获得的。确实存在特征向量代表真实表达程序的例子，但这并不意味着特征向量总是具有生物学意义。有时它们的组合在生物学上可能比单个特征向量更有意义。对于下文描述的其他矩阵分解技术也是如此。

=== 其他用于降维的矩阵分解方法
<other-matrix-factorization-methods-for-dimensionality-reduction>
我们还必须提到几种在思想上与 SVD 类似的技术。请记住，我们之前提到过，任何矩阵都可以分解为其他矩阵，通过矩阵乘法运算可以重构出原矩阵，这一般称为“矩阵分解”。在 SVD/PCA 的情况下，约束条件是特征向量/特征数组必须正交，但还有其他具有不同约束条件的分解算法。

==== 独立成分分析（ICA）
<independent-component-analysis-ica>
我们首先从独立成分分析（ICA）开始，它是 PCA 的扩展。ICA 算法将给定矩阵 $X$ 分解如下：$X = S A$ \(Hyvärinen 2013)。$A$ 的行可以类似地解释为特征基因（eigengenes），$S$ 的列可以解释为特征数组。这些成分在文献中有时被称为元基因（metagenes）和元样本（metasamples）。传统上，$S$ 被称为源矩阵，$A$ 被称为混合矩阵。ICA 是为解决一个称为“盲源分离”的问题而发展起来的。在这个问题中，多个麦克风录制来自多种乐器的声音，任务是分离出各原始乐器的声音，因为每个麦克风录制的都是声音的组合。从这个角度看，矩阵 $S$ 包含原始信号（来自不同乐器的声音），$A$ 中的权重标识了它们的线性组合，而 $A$ 与 $S$ 的乘积构成了矩阵 $X$，即来自不同麦克风的观测信号。带着这种解释，如果我们的兴趣严格在于代表隐藏表达程序的表达模式，我们会看到基因×样本矩阵被转置为样本×基因矩阵，这样 $S$ 的列就代表这些表达模式，这里称为“元基因”，希望它们能代表不同的表达程序（#ref(<fig-ICAcartoon>)）。

#figure(image("../figures/ICAcartoon.png", width: 55.0%),
  caption: [     独立成分分析（ICA）   ]
)
<fig-ICAcartoon>

ICA 要求 $S$ 矩阵的列——即上例中的“元基因”——在统计上是独立的。这是比不相关性更强的约束。在这种情况下，数据的非线性变换之间也不应存在任何关系。确保这种统计独立性的方法有多种，这也是寻找最优 $A$ 和 $S$ 矩阵时的主要约束。各种 ICA 算法使用不同的统计独立性代理指标，而该代理指标的定义正是许多 ICA 算法之间的主要区别。我们将使用的算法要求 $S$ 矩阵中的元基因或源信号尽可能非高斯（非正态）。非高斯性已被证明与统计独立性相关 \(Hyvärinen 2013)。下面，我们使用 `fastICA::fastICA()` 函数提取 2 个成分，并绘制矩阵 $A$ 中代表元基因的行，如 #ref(<fig-fastICAex>) 所示。这样，我们就可以在二维图中可视化样本。如果想绘制基因之间的关系，我们会使用矩阵 $S$ 的列。

```r
library(fastICA)
ica.res=fastICA(t(mat),n.comp=2) # apply ICA

# plot reduced dimensions
plot(ica.res$S[,1],ica.res$S[,2],col=as.factor(annotation_col$LeukemiaType))
```

#figure(image("../figures/fastICAex-1.png", width: 50.0%),
  caption: [     经 ICA 降维后每位患者白血病基因表达值的展示。   ]
)
<fig-fastICAex>

==== 非负矩阵分解（NMF）
<non-negative-matrix-factorization-nmf>
非负矩阵分解算法是一系列旨在将矩阵 $X$ 分解为矩阵 $W$ 与 $H$ 的乘积 $X = W H$ 的算法（#ref(<fig-NMFcartoon>)）\(Lee and Seung 2001)。其约束条件是 $W$ 和 $H$ 必须包含非负值，$X$ 也必须如此。这非常适合基因表达等不可能出现负值的数据集。这也意味着组分或潜在因子具有可加性。这与如下观点一致：一个基因在多个样本间的表达模式是多个元基因（metagene）的加权和。与 ICA 和 SVD/PCA 不同，元基因之间绝不能以相减的方式组合。从这个意义上说，元基因所捕获的表达程序是以加法方式组合的。

#figure(image("../figures/NMFcartoon.png", width: 70.0%),
  caption: [     非负矩阵分解小结   ]
)
<fig-NMFcartoon>

计算 NMF 的算法试图最小化代价函数 $D \( X \, W H \)$，即 $X$ 与 $W H$ 之间的距离。早期算法仅使用欧氏距离，对应于 $sum \( X - W H \)^2$；这也被称为 Frobenius 范数，在文献中通常写作 :$parallel \| X - W H \| \|_F$。然而，这并非唯一的距离度量，NMF 算法中也会使用其他距离度量。此外，还可能有其他需要优化的参数，与 $W$ 和 $H$ 矩阵的稀疏性相关。当 $W$ 和 $H$ 稀疏时，$X$ 矩阵中的每个元素都表示为少量组分的和。这使解释更加容易：如果权重为 $0$，则相应因子没有贡献。

下面我们绘制组分 1 和组分 3 对应的元基因值（$H$ 的各行），如 #ref(<fig-nmfCode>) 所示。在这一语境下，这些值也可以被解释为样本之间的关系。如果想展示基因之间的关系，则应绘制 $W$ 矩阵的各列。

```r
library(NMF)
res=NMF::nmf(mat,rank=3,seed="nndsvd") # nmf with 3 components/factors
w <- basis(res) # get W
h <- coef(res)  # get H

# plot 1st factor against 3rd factor
plot(h[1,],h[3,],col=as.factor(annotation_col$LeukemiaType),pch=19)
```

#figure(image("../figures/nmfCode-1.png", width: 60.0%),
  caption: [     经 NMF 降维后，每位患者的白血病基因表达值。图中使用的是组分 1 和组分 3。   ]
)
<fig-nmfCode>

需要补充说明的是，由于优化算法的随机起始点，NMF 通常需要运行多次，并在样本聚类时采用一致性聚类（consensus clustering）方法。简单来说，如果样本在多次 NMF 运行中都聚在一起，就将它们归为一类。我们上面使用的 NMF 包内置了实现这一目标的方法。此外，NMF 是一族算法。用于优化 $X$ 与 $W H$ 之间差异的代价函数的选择，以及所采用的优化方法，催生了 NMF 的多个变体。上述 `nmf()` 函数中的 "method" 参数控制 NMF 算法的选择。 }

==== 选择组分数量并按重要性对组分排序
<choosing-the-number-of-components-and-ranking-components-in-importance>
在 ICA 和 NMF 中，都没有明确定义的方法来对组分排序或选择组分数量。有几种方法可能同时适用于 ICA 和 NMF 的组分排序。一种方法是利用混合矩阵中列/行的范数，例如简单地取混合矩阵中各元素绝对值之和。对于上面的 ICA 例子，由于我们在 ICA 之前对输入矩阵 $X$ 做了转置，因此应取 $A$ 各行绝对值之和；而对于 NMF，则应使用 $W$ 的各列。这些思路都假设权重矩阵或混合矩阵中较大的系数代表更重要的组分。

在选择最优组分数量方面，NMF 包提供了多种策略。一种方法是对每个 $k$（即组分数量）计算 RSS，然后选取 RSS 曲线开始趋于平稳的 $k$。然而，这些策略要求你用多个可能的组分数量运行算法。当 `rank` 参数是一个数值向量时，`nmf` 函数会自动完成这些运行。对于 ICA，则没有直接的方法来选择合适的组分数量。一种常见策略是先取与变量数相同的组分数量，再尝试按其有用性进行排序。

#callout[
#strong[想了解更多吗？]

NMF 包的 vignette 包含大量关于如何运行 NMF 以获得稳定结果和组分数量估计的信息：https:\/\/cran.r-project.org/web/packages/NMF/vignettes/NMF-vignette.pdf

]
=== 多维缩放
<multi-dimensional-scaling>
MDS 是一组数据分析技术，它将高维空间中距离数据的结构展示到低维空间中，而几乎不损失信息 \(Cox and Cox 2000)。MDS 的总体目标是用尽可能低的维度忠实地表示这些距离。所谓的“经典多维缩放”算法试图最小化以下函数：

$S t r e s s_D \( z_1 \, z_2 \, . . . \, z_N \) = #scale(x: 300%, y: 300%)[\(] frac(sum_(i \, j) #scale(x: 120%, y: 120%)[\(] d_(i j) - parallel z_i - z_j parallel #scale(x: 120%, y: 120%)[\)]^2, sum_(i \, j) d_(i j)^2) #scale(x: 300%, y: 300%)[\)]^(1 \/ 2)$

该函数将低维空间中的新数据点 $\( z_1 \, z_2 \, . . . \, z_N \)$ 与输入的距离（即我们基因表达示例中数据点之间或样本之间的距离）进行比较。事实证明，这一问题可以通过对缩放后的距离矩阵进行 SVD/PCA 来高效求解，特征向量上的投影就是上述方程的最优解。因此，经典 MDS 在文献中有时也被称为主坐标分析（Principal Coordinates Analysis）。然而，后来的变体以经典 MDS 的结果作为起点并加以改进，优化一个略有不同的代价函数，同样用于衡量低维距离与高维距离的吻合程度。这一变体被称为非度量 MDS（non-metric MDS），由于其代价函数的性质，它假设低维距离 $|z_i - z_j|$ 与输入距离 $d_(i j)$ 之间的关系不那么严格。形式上，该过程试图优化以下函数。

$S t r e s s_D \( z_1 \, z_2 \, . . . \, z_N \) = #scale(x: 300%, y: 300%)[\(] frac(sum_(i \, j) #scale(x: 120%, y: 120%)[\(] parallel z_i - z_j parallel - theta \( d_(i j) \) #scale(x: 120%, y: 120%)[\)]^2, sum_(i \, j) parallel z_i - z_j parallel^2) #scale(x: 300%, y: 300%)[\)]^(1 \/ 2)$

非度量 MDS 算法的核心是一个双重优化过程。首先，需要找到距离的最优单调变换，即上式中的 $theta \( d_(i j) \)$。其次，需要最优地排布低维构型中的点，使它们的距离尽可能接近经过尺度变换后的距离。这两个步骤反复进行，直到满足某个收敛准则为止——这通常意味着代价函数在若干次迭代后不再有明显改善。非度量 MDS 算法的基本步骤如下：

#callout[
#set enum(numbering: "1)", start: 1)
+ 随机初始化一个低维点构型；或者，在我们下面将使用的变体中，以经典 MDS 返回的构型作为起点。
+ 计算低维空间中各点之间的距离 $parallel z_i - z_j parallel$，其中 $z_i$ 和 $z_j$ 是样本 $i$ 和 $j$ 的位置向量。
+ 对输入距离 $theta \( d_(i j) \)$ 寻找最优的单调变换，以使输入距离逼近低维距离。这一步通过等序回归（isotonic regression）实现，即拟合一个单调递增的自由形式函数。这一步实际上保证了低维距离的排序与输入距离的排序相似。
+ 在保持 $theta$ 函数不变的情况下，通过重新配置低维空间来最小化 stress 函数。
+ 从第 2 步开始重复，直至收敛。
]

下面我们将同时演示经典 MDS 和 Kruskal 的等距 MDS。

```r
mds=cmdscale(dist(t(mat)))
isomds=MASS::isoMDS(dist(t(mat)))
```

```
## initial  value 15.907414 
## final  value 13.462986 
## converged
```

```r
# plot the patients in the 2D space
par(mfrow=c(1,2))
plot(mds,pch=19,col=as.factor(annotation_col$LeukemiaType),
     main="classical MDS")
plot(isomds$points,pch=19,col=as.factor(annotation_col$LeukemiaType),
     main="isotonic MDS")
```

#figure(image("../figures/mds2-1.png", width: 60.0%),
  caption: [     经经典 MDS 和等距 MDS 降维后，每位白血病患者在各降维维度上的基因表达值。   ]
)
<fig-mds2>

所得图形如 #ref(<fig-mds2>) 所示。在本例中，等距 MDS 与经典 MDS 之间没有太大差别。但在某些情况下，不同的 MDS 方法可能会在散点图上产生明显的变化。

=== t 分布随机邻域嵌入（t-SNE）
<t-distributed-stochastic-neighbor-embedding-t-sne>
t-SNE 将高维空间中的距离映射到更低维度，在这一点上它与 MDS 方法类似。但这种方法的独特之处在于，它试图保留数据的局部结构，使我们在低维空间（如二维散点图）中观察到的点的距离和分组尽可能接近我们在高维空间中观察到的距离 \(Maaten and Hinton 2008)。与其他降维方法一样，你可以选择需要多少个低维维度。如上所述，t-SNE 的主要区别在于它试图保留数据的局部结构。这种局部结构嵌入在目标类似的 MDS 算法中是缺失的：MDS 试图从整体上优化距离，而 t-SNE 则在优化距离时兼顾局部结构。这一点由参数中的“perplexity”（困惑度）参数定义。该参数控制局部结构对距离计算的影响程度：取值越低，局部结构被考虑得越多。与 MDS 类似，这一过程本质上是一个优化算法。在这里，我们同样试图最小化观测距离与低维距离之间的散度。不过，在 t-SNE 中，观测距离和低维距离会通过一个概率框架进行变换，并考虑它们各自的局部方差。

接下来，如果觉得上面的概念性描述过于浅显，我们将更详细地介绍该算法的工作原理。在 t-SNE 中，数据点之间的欧氏距离被转换为点之间的条件相似度。这是通过在每个数据点上假设一个正态分布来实现的，其方差最终由“perplexity”参数计算得出。从某种意义上说，perplexity 参数是对每个点最近邻数量的一种猜测，将其设置为较高的值会给全局结构赋予更大的权重。设 $d_(i j)$ 为点 $i$ 与 $j$ 之间的欧氏距离，相似度得分 $p_(i j)$ 的计算方式如下所示。

$ p_(j \| i) = frac(exp \( - parallel d_(i j) parallel^2 \/ 2 sigma_i^2 \), sum_(k eq.not i) exp \( - parallel d_(i k) parallel^2 \/ 2 sigma_i^2 \)) $

通过引入 $p_(i \| j)$ 对该距离进行对称化处理，如下所示。

$ p_(i j) = frac(p_(j \| i) + p_(i \| j), 2 n) $

对于降维后的距离，我们使用自由度为 1 的 t 分布。在下式中，$\| y_i - y_j parallel^2$ 是点 $i$ 与 $j$ 在降维空间中的欧氏距离。

$ q_(i j) = frac(\( 1 + parallel y_i - y_j parallel^2 \)^(- 1), \( sum_(k eq.not l) 1 + parallel y_k - y_l parallel^2 \)^(- 1)) $

与本节中介绍的大多数算法一样，t-SNE 本质上也是一个优化过程。在每次迭代中，低维空间中的点会被重新排布，以最小化观测到的联合概率（$p_(i j)$）与低维联合概率（$q_(i j)$）之间所定义的差异。这里我们要比较的是概率分布，此时使用的方法称为 Kullback-Leibler 散度，即 KL 散度。在下式中，由于 $p_(i j)$ 已由原始距离预先确定，唯一的优化途径就是调整 $q_(i j)$，因为它取决于低维空间中点的构型。该构型经过优化，以最小化 $p_(i j)$ 与 $q_(i j)$ 之间的 KL 散度。

$ K L \( P \| \| Q \) = sum_(i \, j) p_(i j) thin log p_(i j) / q_(i j) . $ 严格来说，KL 散度衡量的是：用原始数据点观测得到的分布 $P$ 能被基于低维空间中的点建模得到的分布 $Q$ 近似到什么程度。如果两个分布完全相同，KL 散度将为 $0$。自然地，两个分布差异越大，KL 散度就越高。

下面我们演示如何使用 `Rtsne` 包对基因表达数据集运行 t-SNE。我们设置了随机种子，因为 t-SNE 优化算法同样具有随机的起始点，这可能导致每次运行得到不完全相同的结果。在计算出 t-SNE 的低维嵌入之后，我们将这些点绘制在二维散点图中，如 #ref(<fig-tsne>) 所示。

```r
library("Rtsne")
set.seed(42) # Set a seed if you want reproducible results
tsne_out <- Rtsne(t(mat),perplexity = 10) # Run TSNE
 #image(t(as.matrix(dist(tsne_out$Y))))
# Show the objects in the 2D tsne representation
plot(tsne_out$Y,col=as.factor(annotation_col$LeukemiaType),
     pch=19)

# create the legend for the Leukemia types
legend("bottomleft",
       legend=unique(annotation_col$LeukemiaType),
       fill =palette("default"),
       border=NA,box.col=NA)
```

#figure(image("../figures/tsne-1.png", width: 60.0%),
  caption: [     白血病表达数据集的 t-SNE   ]
)
<fig-tsne>

你可能已经注意到，我们再次用 `set.seed()` 函数设置了随机种子。该优化算法从低维空间中点的随机配置出发，并在每次迭代中尝试改进上一次的低维配置，因此不同的起始点可能导致不同的最终结果。

#callout[
#strong[想了解更多吗？]

- 困惑度（perplexity）如何影响 t-SNE，交互式示例：https:\/\/distill.pub/2016/misread-tsne/
- 关于困惑度的更多内容：https:\/\/blog.paperspace.com/dimension-reduction-with-t-sne/
- t-SNE 入门：https:\/\/www.oreilly.com/learning/an-illustrated-introduction-to-the-t-sne-algorithm

]
== 习题
<exercises>
本组习题我们将使用如下所示的表达数据：

```r
expFile=system.file("extdata",
                    "leukemiaExpressionSubset.rds",
                    package="compGenomRData")
mat=readRDS(expFile)
```

=== 聚类
<clustering>
+ 我们想在本习题中观察数据变换的效果。使用 `scale()` 函数对表达矩阵进行标准化（scaling）。此外，尝试在标准化之前先用 `log2()` 函数对数据取对数。使用 `boxplot()` 函数为未标准化和标准化后的数据集绘制箱线图。\[难度：#strong[初级/中级]\]

+ 针对上面使用未标准化数据及不同数据变换策略的同一问题，在层次聚类中使用 `ward.d` 距离并绘制多个热图。你可以尝试使用 `pheatmap` 库或其他任何能够绘制带树状图热图的库。就疾病类型而言，哪种数据标准化策略能提供更均一的聚类？\[难度：#strong[初级/中级]\]

+ 对于上一习题中经过变换和未变换的数据集，使用轮廓系数（silhouette）来确定层次聚类的聚类数目。\[难度：#strong[中级/高级]\]

+ 接下来，使用 Gap 统计量来确定层次聚类的聚类数目。它与两种方法识别出的聚类数目相同吗？与本章中使用 k-means 算法得到的聚类数目相近吗？\[难度：#strong[中级/高级]\]

=== 降维
<dimension-reduction>
我们将再次使用白血病表达数据集。你可以按照聚类习题中所示的方法获取它。

+ 使用 `princomp()` 函数对表达矩阵进行 PCA，然后用 `screeplot()` 函数可视化各特征向量解释的变异。有多少个前几个主成分能解释 95% 的变异？\[难度：#strong[初级]\]

+ 接下来的任务是移除若干特征向量，并使用 SVD 重建矩阵，然后计算重建误差，即原始矩阵与重建矩阵之间的差异。移除几个特征向量，重建矩阵并计算重建误差。重建误差可以定义为原始矩阵与重建矩阵之间的欧氏距离。提示：你需要使用 `svd()` 函数，并将想要移除的成分的特征值设为 $0$。\[难度：#strong[中级/高级]\]

+ 利用表达数据集构建一个 10 个成分的 ICA。逐一移除每个成分，并测量缺少该成分时的重构误差。按重构误差从大到小对成分排序。\[难度：#strong[进阶]\]

+ 在本练习中，我们在白血病表达数据集上使用 `Rtsne()` 函数。尝试增大和减小 t-SNE 的困惑度（perplexity），并描述在二维图中观察到的变化。\[难度：#strong[初级]\]
