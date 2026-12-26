#import "../template.typ": *

= 第 5 章　聚类


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/starlings_copyrightfree.jpg", width: 45%))
]


发现类别——细胞、生物体、疾病等的类别——并为之命名，是自然科学中的一项核心活动。在第 4 章中我们看到，有些数据可以用简单的参数化生成模型建模为来自不同组或总体的混合。我们学习了如何用 EM 算法来分离各个成分。现在，我们要把在数据中寻找分组或聚类的思想扩展到聚类不一定具有规整参数化形状的情形。


聚类以一组由#emph[特征];描述的#emph[对象];为输入，并为每个对象添加一个新的分类型#emph[组];变量。这通常可以简化决策，尽管代价是忽略了中间状态。例如，用简单的分组取代复杂的高维诊断测量，可以简化医疗决策：空腹血糖、糖化血红蛋白和摄入后两小时血浆血糖的完整测量报告，被“是否诊断为糖尿病”所取代。


聚类与#emph[平滑];之间还存在一种概念上的联系：数据中的每个个体对象，都可以看作是我们真正想要理解的某个“柏拉图理念”的含噪实例。我们将在单细胞 RNA 测序数据中探讨这一点：每个细胞都是通过对其真实转录组内容的稀疏抽样来呈现的。我们对细胞进行聚类，期望这些聚类对应于“细胞类型”。对于每个聚类，我们可以对观测到的测序计数求和（或求平均），从而得到该细胞类型典型表达谱的更精确的平均估计。


在本章中，我们将学习如何使用非参数方法在低维和高维数据中寻找聚类。但有一个需要注意的地方：聚类算法的设计目的就是寻找聚类，因此它们总会找到聚类——即使数据中根本不存在聚类#footnote[这一点与人类很相似：我们总喜欢看到模式——即使在随机性中也是如此。];。聚类#emph[验证];是这一过程中必不可少的环节，尤其是在没有先验知识支持聚类存在的情况下。


== 5.1　本章目标


在本章中，我们将：


- 研究一些适合进行聚类的数据实例。
- 了解定义聚类所需的（不）相似性和距离度量。
- 在给定数十万个细胞的特征数据时使用聚类。我们将看到，例如免疫细胞可以自然地划分为紧密的亚群。
- 在真实的单细胞数据上运行非参数算法，例如 $k$ -均值、 $k$ -中心点算法。
- 尝试用递归方法进行聚类，将观测值和组别合并成一个集合的层次结构。这类方法被称为层次聚类。
- 学习如何通过基于重抽样的方法验证聚类，并将在一个单细胞数据集上进行演示。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/SnowMapSmallest_web.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.1　John Snow 的霍乱病例地图：每栋房屋处的小条形图显示了确诊病例的聚类情况。]]
]


== 5.2　数据是什么，我们为什么要对它们聚类？


=== 5.2.1　聚类可以带来发现


#link("https://en.wikipedia.org/wiki/John_Snow")[John Snow]; 绘制了霍乱病例的地图，并识别出了病例在空间上的#emph[聚类];。随后他收集了关于各个水泵位置的更多信息。密集病例簇与宽街水泵在空间上的邻近，提示该水泵的水可能是罪魁祸首。正是聚类使他得以推断出霍乱暴发的源头。


现在，让我们来看另一幅伦敦地图，如图 5.2 所示。红点标示的是二战期间遭到轰炸的地点。战争期间，分析团队提出了许多理论，试图为轰炸模式找到合理的解释（例如靠近发电厂、军械库、$. . .$等）。事实上，战后披露的信息表明，轰炸是随机的，并没有刻意瞄准特定目标。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/RedBombsLondon_web.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.2　1940 年 9 月 7 日伦敦炸弹落点位置图，取自英国国家档案馆网站的 #link("http://bombsight.org")[http:\/\/bombsight.org];。]]
]


另一个例子是聚类如何帮助研究者加深对癌症生物学的理解。那些从解剖位置和组织病理学上看似乎相同的肿瘤，根据其分子特征（如基因表达数据）却被划分到多个不同的簇中 #raw("( Hallett et al. 2012 )");。最终，这样的聚类可能会催生新的、更具相关性的疾病类型的定义。这种相关性是有据可循的，例如不同的簇对应着不同的最佳治疗方案，或不同的患者预后。本章的目标就是理解图 5.3 这类图形是如何构建的，以及如何解读它们。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/BreastCancerSubType_Biomed.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.3　乳腺癌样本（来自癌症基因组图谱（TCGA）和国际乳腺癌分子分类联盟（METABRIC））可以依据其 miRNA 表达被划分为若干组 #raw("( Aure et al. 2017 )");。作者在下方的图中展示了不同 % 组的生存时间存在差异。因此，这些聚类在生物学和临床上都是有意义的。这类分析的前景在于，可以利用这些分组来提供更具针对性、更优化的治疗。]]
]


在第 4 章中，我们已经学习了一种聚类技术——EM 算法，它通过为各组设定参数来实现聚类。本章将探讨的技术更为通用，可应用于更复杂的数据。其中许多方法都基于观测值两两之间的距离（可以是所有观测值两两比较，有时也可以只做部分比较），并且不对数据的生成机制做出涉及特定分布族（如正态分布、gamma-泊松分布等）的显式假设。文献和科学软件领域中聚类算法层出不穷，这可能会让人望而生畏。事实上，这种繁多的局面与不同领域的数据类型和所追求目标的多样性密切相关。合理方法的多样性也表明了这一问题的难度，尤其是其主观性：并不存在放之四海而皆准的解决方案。


#callout("tip", [任务])[
请查阅 #link("http://www.bioconductor.org/packages/release/BiocViews.html")[BiocViews 的 Clustering（聚类）页面];或 #link("https://cran.r-project.org/web/views/Cluster.html")[CRAN 上的 Cluster 视图];，数一数提供聚类工具的软件包有多少个。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/ClusteringA.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.4　我们按照聚类算法所采取的步骤来分解其中的各种选择：从一个“观测 × 特征”的矩形数据表 $X$ 出发，我们选定一种观测与观测之间的距离度量并计算距离矩阵，这里用三角形示意。这些距离被用来构建聚类。左侧示意的是凝聚式方法，它们构建层次聚类树；右侧示意的是划分式方法，它们把数据分割成若干子集。这两类方法都需要做出一个选择：聚类的数目 $k$。对于 $k$-均值这类划分式方法，这个选择必须在开始时就确定；而对于层次聚类，则可以推迟到分析的最后再决定。]]
]


== 5.3　我们如何度量相似性？


#callout("warning", [问题 5.1])[
#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/clustering-cats-and-dogs.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[这些动物中哪些彼此最相似？是同一行里的，还是同一列里的？]]
]

]


#callout("note", [解答])[
这个例子颇为直白地说明了一个事实：相似性是见仁见智的。如果你关心的是遗传学，那么两只猫之间的相似性以及两只狗之间的相似性，都要高于这些物种之间的相似性。如果你更关心行为特征，或者更关心在野外遇到这些动物时的感受，那么你可能会认为第一行中的动物彼此更相似，第二行中的动物也是如此。


我们可以把每只动物想象成由一个多维特征向量来描述，它们之间的（不）相似性则可以用该空间中的距离来度量。（从数学上讲，任何度量空间都可以，不必是向量空间。）

]


因此，我们的第一步是确定#emph[相似];的含义，也就是说，我们需要选择一种度量。可供选择的做法有无数种。第一步是决定究竟要纳入哪些特征。其次，各特征可能处于不同的尺度上，例如，身高可以用米或英尺来度量，体重可以用千克或英石来度量，皮肤表面积可以用平方厘米或平方英寸来度量，采用哪一种单位，数字看起来就会不一样。我们可能还想对特征进行变换：对于这里提到的示例特征，我们也许（也许不）想对面积取平方根、对体重取立方根，以校正基本的物理尺度定律。我们可以选择将每个特征除以其尺度的一个度量（例如标准差）——就所隐含的距离而言，这相当于假定所有特征同等重要。接下来，我们需要为度量选定数学公式。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/FourDistances_a.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.5　欧氏距离的等距离等高线图。任一条曲线上的各点到中心点的距离都相同。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/FourDistances_b.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.6　某种马氏距离的等距离等高线图。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/FourDistances_c.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.7　曼哈顿距离或 L1 距离的等距离等高线图。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/FourDistances_d.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.8　最大距离的等距离等高线图。]]
]


#strong[欧氏距离];：$p$ 维空间（对应 $p$ 个特征）中两点 $A = ( a_1 \, . . . \, a_p )$ 与 $B = ( b_1 \, . . . \, b_p )$ 之间的欧氏距离，是在全部 $p$ 个坐标方向上差值平方和的平方根（图 5.5），


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
d ( A \, B ) = sqrt(( a_1 - b_1 )^2 + ( a_2 - b_2 )^2 + . . . + ( a_p - b_p )^2) .
$, text(size: 9pt)[(5.1)])]



#strong[加权欧氏距离];是对普通欧氏距离的推广，它为特征空间中的不同方向赋予不同的权重。我们在第 2 章中已经遇到过加权欧氏距离的一个例子，即 $chi^2$ 距离。它用于比较列联表中的各行，每个特征的权重是期望值的倒数。#emph[Mahalanobis]; 距离是另一种加权欧氏距离，它考虑到了这样的事实：不同特征可能具有不同的动态范围，而且某些特征之间可能呈正相关或负相关（图 5.6）。这种情况下的权重由各特征的协方差矩阵推导而来。另见问题 5.2。


#strong[闵可夫斯基距离];：允许指数取 $m$，而不是像欧氏距离中那样取 $2$，便得到 #link("https://en.wikipedia.org/wiki/Hermann_Minkowski")[Minkowski]; 距离，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
d ( A \, B ) = (lr(|a_1 - b_1|)^m + lr(|a_2 - b_2|)^m + dots.h + lr(|a_p - b_p|)^m)^(1 / m) .
$, text(size: 9pt)[(5.2)])]



特例 $m = 1$ 也称为 #strong[曼哈顿];距离、城市街区距离、出租车距离或 #strong[$L_1$]; 距离（图 5.7）。它取所有坐标上绝对差之和，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
d ( A \, B ) = \| a_1 - b_1 \| + \| a_2 - b_2 \| + dots.h + \| a_p - b_p \| .
$, text(size: 9pt)[(5.3)])]



特例 $m arrow.r oo$ 则给出 #strong[最大值];距离或 #strong[$L_oo$]; 距离（图 5.8）。它取所有坐标上绝对差的最大值，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
d ( A \, B ) = max_i \| a_i - b_i \| .
$, text(size: 9pt)[(5.4)])]



#strong[编辑距离、汉明距离];：这种距离是比较字符序列最简单的方法。它只是简单地统计两个字符串之间差异的个数。它可以应用于核苷酸或氨基酸序列——不过在这种情况下，不同的字符替换通常对距离有不同的贡献（以顾及物理或进化上的相似性），而且也可以允许缺失和插入。


#strong[二元距离];：当两个向量的坐标为二进制位时，我们可以把非零元素看作“开”，把零元素看作“关”。二元距离指的是：在至少有一位为“开”的那些特征中，只有一位为“开”的特征所占的比例。


#strong[Jaccard 距离];：在生态学数据或突变数据中，性状或特征的出现情况可以转化为“存在”与“不存在”，并编码为 1 和 0。在这种情况下，共同出现往往比共同缺失更具信息量。例如，在比较 HIV 的突变模式时，两个不同毒株中同时存在某个突变，往往比两者都不存在该突变更值得注意。因此，生物学家使用 #strong[Jaccard 指数];。设 $f_11$ 为某个特征在 $A$ 和 $B$ 中共同出现的次数，$f_10$（以及 $f_01$）为该特征在 $A$ 中出现而在 $B$ 中不出现（反之亦然）的次数，$f_00$ 为该特征共同缺失的次数。Jaccard 指数定义为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
J ( A \, B ) = frac(f_11, f_01 + f_10 + f_11) \,
$, text(size: 9pt)[(5.5)])]



（注意它会忽略 $f_00$），而#strong[Jaccard 距离];为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
d ( A \, B ) = 1 - J ( A \, B ) = frac(f_01 + f_10, f_01 + f_10 + f_11) .
$, text(size: 9pt)[(5.6)])]



#strong[基于相关性的距离];：下面的公式认为两个向量 $A$ 和 $B$ 相似（$d ( A \, B ) = 0$），如果它们的相关性很高（即 $c o r ( A \, B ) = 1$）；当它们不相关时，赋予中间距离 $sqrt(2)$；当它们完全负相关时，赋予最大距离 $2$。也可以采用其他变换。


$
d ( A \, B ) = sqrt(2 ( 1 - upright("cor") ( A \, B ) )) .
$



#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-Mahalanobis-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.9　使用马氏距离（Mahalanobis distance）来衡量一个新数据点（红色）与两个聚类中心之间距离的示例。]]
]


#callout("warning", [问题 5.2])[
图 5.9 中的两个聚类中心，红色点距离哪一个更近？

]


#callout("note", [解答])[
一个想当然的答案会使用欧氏度量，并判定红点更靠近左边的聚类中心（x）。然而，观察数据点（小黑点）的分布可以发现，两个聚类的散布方式不同，因此更好的距离度量可以说是红点与某个聚类中心之间的密度等高线数目。按这一度量，红点更靠近右边的聚类中心（+）。


在这个例子中，只使用了两个特征，分别显示在 $x$ 轴和 $y$ 轴上。我们可以用任意密度估计来获得等高线，从而得到距离。在许多应用中，特征数目要大得多，非参数密度估计变得困难甚至不可行，此时用多元正态分布来近似各聚类的密度会很方便，其等高线是椭圆。这种近似得到的距离称为#strong[马氏距离];（Mahalanobis distance）。


在图 5.9 中，每个聚类都有不同的分布（不同的协方差，因而椭圆有不同的取向和离心率，从而有不同的马氏距离）。有时，对所有聚类使用同一个马氏距离是有意义的；或者使用进一步的正则化来减少需要估计的参数的有效数目。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/DistanceTriangle.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.10　下三角距离矩阵可以用各种 R 包中的上百个不同函数来计算（#strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 中的 #raw("vegdist");、#strong[#link("https://cran.r-project.org/web/packages/cluster/")[cluster];]; 中的 #raw("daisy");、#strong[#link("https://cran.r-project.org/web/packages/gstudio/")[gstudio];]; 中的 #raw("genetic_distance");、#strong[#link("https://cran.r-project.org/web/packages/ape/")[ape];]; 中的 #raw("dist.dna");、#strong[#link("https://cran.r-project.org/web/packages/amap/")[amap];]; 中的 #raw("Dist");、#strong[#link("https://cran.r-project.org/web/packages/ecodist/")[ecodist];]; 中的 #raw("distance");、#strong[#link("https://cran.r-project.org/web/packages/distory/")[distory];]; 中的 #raw("dist.multiPhylo");、#strong[#link("https://cran.r-project.org/web/packages/gdistance/")[gdistance];]; 中的 #raw("shortestPath");，以及 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 中的 #raw("dudi.dist"); 和 #raw("dist.genet");）。]]
]


=== 5.3.1　R 中与距离相关的计算


$n$ 个对象两两之间共有 $n times n$ 个距离，但由于对称性（$d ( A \, B ) = d ( B \, A )$）和 $d ( A \, A ) = 0$，它们只由 $n times ( n - 1 ) \/ 2$ 个不同的数值组成。R 中的 #raw("dist"); 函数可以计算六种距离之一（euclidean、maximum、manhattan、canberra、binary、minkowski），并输出一个内存高效的 #raw("dist"); 类对象，其中包含这些数值。完整的 $n times n$ 矩阵总是可以由它重构出来。下面是一个 3 个对象的例子：


```r
o1  = c(0, 0, 0, 1, 1, 1)
o2  = c(1, 0, 1, 1, 0, 1)
o3  = c(1, 1, 1, 0, 1, 1)
mat = rbind(o1, o2, o3)
dist(mat)
```


```
         o1       o2
o2 1.732051         
o3 2.000000 1.732051
```


```r
dist(mat, method = "binary")
```


```
          o1        o2
o2 0.6000000          
o3 0.6666667 0.5000000
```


要访问某个特定的距离（例如 #raw("o1"); 与 #raw("o2"); 之间的距离），最简单的方法是把 #raw("dist"); 对象转换回矩阵。


```r
load("../data/Morder.RData")
sqrt(sum((Morder[1, ] - Morder[2, ])^2))
```


```
[1] 5.593667
```


```r
as.matrix(dist(Morder))[2, 1]
```


```
[1] 5.593667
```


下面我们来看看如何计算上文定义的 HIV 毒株之间的 Jaccard 距离。


```r
mut = read.csv("../data/HIVmutations.csv")
mut[1:3, 10:16]
```


```
  p32I p33F p34Q p35G p43T p46I p46L
1    0    1    0    0    0    0    0
2    0    1    0    0    0    1    0
3    0    1    0    0    0    0    0
```


#callout("warning", [问题 5.3])[
比较 HIV 数据 #raw("mut"); 中各突变之间的 Jaccard 距离（可通过 R 包 #strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 中的函数 #raw("vegdist"); 计算）与基于相关性的距离。

]


#callout("note", [解答])[
```r
library("vegan")
mutJ = vegdist(mut, "jaccard")
mutC = sqrt(2 * (1 - cor(t(mut))))
mutJ
```


```
      1     2     3     4
2 0.800                  
3 0.750 0.889            
4 0.900 0.778 0.846      
5 1.000 0.800 0.889 0.900
```


```r
as.dist(mutC)
```


```
     1    2    3    4
2 1.19               
3 1.10 1.30          
4 1.32 1.13 1.30     
5 1.45 1.19 1.30 1.32
```

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/birds_and_dinosaurs.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.11　计算共表型距离的一个示例（xkcd）。]]
]


用相异性或距离来比较那些并非传统向量或实数的复杂对象，也很有意思。对于混合类型的数据（既包含分类因子又包含连续变量），可以用 #raw("daisy"); 函数计算 Gower 距离。事实上，距离可以定义在任意一对对象之间，而不仅限于 $bb(R)^p$ 中的点或字符序列。例如，我们将在第 10 章看到的 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包中的 #raw("shortest.paths"); 函数可以计算图上顶点之间的距离，而 #raw("cophenetic"); 函数则计算树的叶节点之间的距离，如图 5.11 所示。我们还可以用 #strong[#link("https://cran.r-project.org/web/packages/distory/")[distory];]; 包中的 #raw("dist.multiPhylo"); 来计算树与树之间的距离。


CRAN 的各个包中有多种实现可用于计算 Haversine 距离，即在一个与地球同样大小的球面上、由经度和纬度指定的两点之间的距离；此外，#strong[#link("https://cran.r-project.org/web/packages/manifold/")[manifold];]; 包还提供了在其他一些黎曼流形上计算测地距离的功能。


图之间的 Jaccard 指数可以这样计算：在相同的节点上构建两个图，然后统计共同出现的边的数量。这一功能已在 #strong[#link("https://cran.r-project.org/web/packages/igraph/")[igraph];]; 包的 #raw("similarity"); 函数中实现。距离与不相似度也被用于比较图像、声音、地图和文档。距离可以有效地融入领域知识，如果选择得当，还能帮助解决许多涉及异构数据的难题。思考一下，对于你的数据而言，什么样的“接近”或相似性概念才是#emph[相关的];，这能为数据的表示提供有用的思路，我们将在第 9 章中对此进行探讨。


== 5.4　非参数混合检测


=== 5.4.1　$k$-方法：$k$-均值、$k$-中心点与 PAM


划分法或迭代重定位法在高维情形下效果很好；在这种情形下，我们无法像第 4 章那样方便地使用概率密度、EM 算法和参数化混合模型#footnote[这是所谓的“维数灾难”所致，我们将在第 12 章更详细地讨论这个问题。];。除了距离度量之外，需要做出的主要选择是聚类的数目 $k$。PAM（围绕中心点划分，partitioning around medoids，#raw("Kaufman and Rousseeuw ( 2009 )");）方法如下：


+ 从对 $n$ 个观测测量的 $p$ 个特征的矩阵出发。
+ 从 $n$ 个观测中随机选取 $k$ 个互不相同的#emph[聚类中心];（“种子”）。
+ 把其余每个观测分配到距离其中心最近的组。
+ 对每个组，从组内的观测中选出一个新中心，使组内成员到该中心的距离之和最小；这个中心称为#emph[中心点];（medoid）。
+ 重复步骤 3 和步骤 4，直到各组不再变化为止。


算法每次运行时，步骤 2 中选出的初始种子都会不同，这通常会导致不同的最终结果。一个常用的实现是 #strong[#link("https://cran.r-project.org/web/packages/cluster/")[cluster];]; 包中的 #raw("pam"); 函数。


该方法的一个小小变体是用聚类的算术平均值（重心）代替中心点，称为 $k$-均值法。在 PAM 中，中心是观测点本身，而 $k$-均值法中的中心通常并非如此。函数 #raw("kmeans"); 随 R 的每次安装都附带在 #strong[#link("https://cran.r-project.org/web/packages/stats/")[stats];]; 包中；一个运行示例见图 5.12。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/fig-clust-kmeansastep1-1.png", width: 100%),
    image("../figures/ch05/fig-clust-kmeansastep1-2.png", width: 100%),
    image("../figures/ch05/fig-clust-kmeansastep1-3.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.12　$k$-均值算法的一次运行示例。(a) 中显示了初始随机选取的中心（黑色圆点）和分组（颜色）。各点根据其到中心的距离被分配到相应的组。在每次迭代（b）和（c）中，组的中心被重新定义，各点被重新分配到聚类中心。]]
]


这些所谓的 $k$-方法是最常用的现成聚类方法；当各聚类大小相近且呈凸形（团块状）时，它们的效果尤其好。另一方面，如果真实的聚类大小差异很大，较大的聚类往往会被拆散；对于形状明显非球形或非椭圆形的组，情况也是如此。


#callout("warning", [问题 5.4])[
$k$-均值算法在计算平均点与将点分配到簇之间交替进行。这种交替迭代的 方法与 EM 算法有何不同？

]


#callout("note", [解答])[
在 EM 算法中，每个点都会通过分配给它的概率权重参与所有组均值的计算。而在 $k$-均值方法中，每个点要么被归入某个簇，要么不被归入，因此每个点只完整地参与某一个簇中心的计算。

]


=== 5.4.2　基于重抽样的紧密簇


有一些巧妙的方法可以多次重复这一过程，使用不同的初始中心或重抽样的数据集。对同一数据多次重复聚类过程、但采用不同的起点，会按照 #raw("Diday and Brito ( 1989 )"); 的定义产生#emph[强形式];（strong forms）。对数据集反复进行子抽样并应用聚类方法，会得到“几乎总是”被归为一组的观测集合，这些被称为#emph[紧密簇];（tight clusters）#raw("( Tseng and Wong 2005 )");。研究强形式或紧密簇有助于选择簇的数目。一个最近开发的、用于整合和比较多种不同聚类结果的 R 包是 #strong[#link("https://bioconductor.org/packages/clusterExperiment/")[clusterExperiment];];。下面我们给出其 vignette 中的一个例子。单细胞 RNA-Seq 实验提供来自单个细胞的、代表基因转录本的读段计数。单细胞分辨率使科学家能够追踪细胞谱系动态等诸多信息。聚类已被证明对分析这类数据非常有用。


#callout("warning", [问题 5.5])[
请按照 #strong[#link("https://bioconductor.org/packages/clusterExperiment/")[clusterExperiment];]; 包的 vignette 操作。调用集成聚类函数 #raw("clusterMany");，并使用 #raw("pam"); 进行各个单独的聚类。将所选基因分别设定为变异程度最高的 60、100 或 150 个基因。绘制 $k$ 在 4 到 9 之间变化时的聚类结果。你注意到了什么？

]


#callout("note", [解答])[
下面的代码生成了图 5.13。


```r
library("clusterExperiment")
fluidigm = scRNAseq::ReprocessedFluidigmData()
se = fluidigm[, fluidigm$Coverage_Type == "High"]
assays(se) = list(normalized_counts = as.matrix(limma::normalizeQuantiles(assay(se))))
ce = clusterMany(se, clusterFunction = "pam", ks = c(5, 7, 9), run = TRUE,
                 isCount = TRUE, reduceMethod = "var", nFilterDims = c(60, 100, 150))
```


```
9 parameter combinations, 0 use sequential method, 0 use subsampling method
Running Clustering on Parameter Combinations...
done.
```


```r
clusterLabels(ce) = sub("FilterDims", "", clusterLabels(ce))
plotClusters(ce, whichClusters = "workflow", axisLine = -1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-quiltclust-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.13　不同纳入基因数目和不同簇数 $k$ 下聚类结果（按行）的比较。热图的每一列对应一个细胞，颜色表示簇的分配情况。]]
]

]


== 5.5　聚类实例：流式细胞术与质谱流式细胞术


对单个细胞进行测量研究，可以提高我们分析细胞类型与细胞动态时的聚焦能力和分辨率。流式细胞术能够同时测量约 10 种不同的细胞标志物。质谱流式细胞术则将测量范围扩展到每个细胞多达 80 种蛋白质。这项技术一个特别有前景的应用是研究免疫细胞动态。


=== 5.5.1　流式细胞术与质谱流式细胞术


免疫细胞在发育的不同阶段，会在其表面表达独特的蛋白质组合。这些蛋白质标记物被称为 #strong[CD];（#strong[clusters of differentiation];，分化簇），可通过流式细胞术（利用荧光，见 #raw("Hulett et al. ( 1969 )");）或质谱流式细胞术（利用重金属元素报告离子的单细胞原子质谱，见 #raw("Bendall et al. ( 2012 )");）来检测。一个常用的 CD 例子是 CD4，该蛋白由辅助性 T 细胞表达，这类细胞因此被称为“CD4+”细胞。但要注意，有些细胞也表达 CD4（因此是 CD4+），却并非真正的辅助性 T 细胞。我们首先加载几个处理流式细胞数据的常用 Bioconductor 包，#strong[#link("https://bioconductor.org/packages/flowCore/")[flowCore];]; 和 #strong[#link("https://bioconductor.org/packages/flowViz/")[flowViz];];，然后按如下方式读入一个示例数据对象 #raw("fcsB");：


```r
library("flowCore")
library("flowViz")
fcsB = read.FCS("../data/Bendall_2011.fcs", truncate_max_range = FALSE)
slotNames(fcsB)
```


```
[1] "exprs"       "parameters"  "description"
```


图 5.14 展示了 #raw("fcsB"); 数据中两个变量的散点图。（我们将在下文介绍如何绘制这类图形。）可以看到，在这两个维度上存在明显的双峰性和聚类结构。


#callout("warning", [问题 5.6])[
+ 查看 fcsB 对象的结构（提示：使用 colnames 函数）。一共测量了多少个变量？
+ 对数据进行子集化，查看前几行（提示：使用 Biobase::exprs(fcsB) ）。一共测量了多少个细胞？

]


=== 5.5.2　数据预处理


首先，我们加载记录同位素与标记物（抗体）对应关系的表格数据，然后将 #raw("fcsB"); 列名中的同位素名称替换为标记物名称。这样可以使后续的分析和绘图代码更易读：


```r
markersB = readr::read_csv("../data/Bendall_2011_markers.csv")
mt = match(markersB$isotope, colnames(fcsB))
stopifnot(!any(is.na(mt)))
colnames(fcsB)[mt] = markersB$marker
```


现在我们就可以生成图 5.14 了


```r
flowPlot(fcsB, plotParameters = colnames(fcsB)[2:3], logy = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-ObviousClusters-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.14　在两个维度上呈现出明显聚类的细胞测量数据。]]
]


如图 5.14 那样在二维平面上绘制数据，已经可以看出这些细胞可以划分为若干亚群。有时仅凭其中一个标记物就能单独定义细胞群；这种情况下可以使用简单的#strong[矩形设门];（rectangular gating）来分离不同的群体；例如，可以取 CD4 标记值较高的亚群来对 CD4+ 细胞设门。通过仔细选择数据变换，可以改善细胞聚类效果。图 5.15 左侧是变换前的一维直方图；图 5.15 右侧是变换后的分布。可以看出其双峰性以及两个细胞群的存在。


#strong[数据变换：反双曲正弦（asinh）];。流式细胞术和质谱流式细胞术数据通常都用几种特殊函数之一进行变换。我们以反双曲正弦函数（asinh）为例：


$
"asinh" ( x ) = log ( x + sqrt(x^2 + 1) ) .
$



由此可以看出，当 $x$ 取较大值时，$"asinh" ( x )$ 的表现类似于对数函数，实际上等于 $log ( x ) + log ( 2 )$；当 $x$ 较小时，该函数关于 $x$ 近似为线性。


#callout("tip", [任务])[
请尝试运行下面的代码，观察该变换的两种主要情形：小值和大值。


```r
v1 = seq(0, 1, length.out = 100)
plot(log(v1), asinh(v1), type = 'l')
```


```r
plot(v1, asinh(v1), type = 'l')
```


```r
v3 = seq(30, 3000, length.out = 100)
plot(log(v3), asinh(v3), type= 'l')
```

]


这是方差稳定变换的又一个例子，第 4 章和第 8 章中也提到过。图 5.15 由以下代码生成，其中使用了 #strong[#link("https://bioconductor.org/packages/flowCore/")[flowCore];]; 包中的 #raw("arcsinhTransform"); 函数。


```r
asinhtrsf = arcsinhTransform(a = 0.1, b = 1)
fcsBT = transform(fcsB, transformList(colnames(fcsB)[-c(1, 2, 41)], asinhtrsf))
densityplot(~`CD3all`, fcsB)
densityplot(~`CD3all`, fcsBT)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/fig-plotTransformations-1.png", height: 6cm),
    image("../figures/ch05/fig-plotTransformations-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.15　面板 (a) 显示了 CD3all 变量的直方图：细胞聚集在 0 附近，只有少数较大的值。在 (b) 中可以看到，经过 asinh 变换后，细胞聚集成簇，并分为两组（两种类型）。]]
]


#callout("warning", [问题 5.7])[
下面的代码使用 $k$-means 将数据分成 2 组时用了几个维度？


```r
kf = kmeansFilter("CD3all" = c("Pop1","Pop2"), filterId="myKmFilter")
fres = flowCore::filter(fcsBT, kf)
summary(fres)
```


```
Pop1: 33434 of 91392 events (36.58%)
Pop2: 57958 of 91392 events (63.42%)
```


```r
fcsBT1 = flowCore::split(fcsBT, fres, population = "Pop1")
fcsBT2 = flowCore::split(fcsBT, fres, population = "Pop2")
```

]


图 5.16 由以下代码生成，它将数据朴素地投影到由 CD3 和 CD56 标记物张成的两个维度上：


```r
library("flowPeaks")
fp = flowPeaks(Biobase::exprs(fcsBT)[, c("CD3all", "CD56")])
plot(fp)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-flowCD3CD56-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.16　变换之后，使用 #raw("kmeans"); 对这些细胞进行了聚类。]]
]


在绘制密集填充某一区域的点时，我们应尽量避免过度重叠（overplotting）。我们在第 3 章已经见过一些常用的处理技巧；这里我们使用等高线和阴影。具体做法如下：


```r
flowPlot(fcsBT, plotParameters = c("CD3all", "CD56"), logy = FALSE)
contour(fcsBT[, c(40, 19)], add = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-groupcontourCD3CD56-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.17　与图 5.16 类似，使用等高线。]]
]


这会生成图 5.17——它是图 5.16 的一个信息量更大的版本。


#callout("tip", [任务])[
Bioconductor 软件包 #strong[#link("https://bioconductor.org/packages/ggcyto/")[ggcyto];]; 可以使用 #raw("ggplot"); 将每位患者的数据绘制在不同的分面（facet）中。请尝试按照下面的思路，将这种方法得到的输出与我们在上面所做的进行比较：


```r
library("ggcyto")
library("labeling")

p1 = ggcyto(fcsB, aes(x = CD4)) + geom_histogram(bins = 60)
p2 = ggcyto(fcsB, aes(x = CD8)) + geom_histogram(bins = 60)
p3 = ggcyto(fcsB, aes(x = CD4, y = CD8)) + geom_density2d(colour = "black")

fcsBT = transform(fcsB, transformList(colnames(fcsB)[-c(1, 2, 41)], 
                                      arcsinhTransform(a = 0, b = 1)))
                                      
p1t = ggcyto(fcsBT, aes(x = CD4))            + geom_histogram(bins = 90)
p2t = ggcyto(fcsBT, aes(x = CD4,y = CD8))    + geom_density2d(colour = "black")
p3t = ggcyto(fcsBT, aes(x = CD45RA,y = CD20))+ geom_density2d(colour = "black")
```

]


=== 5.5.3　基于密度的聚类


像流式细胞术数据这样只包含少量标志物和大量细胞的数据集，适合使用基于密度的聚类方法。该方法寻找由较稀疏区域分隔开的高密度区域。它的优点是能够处理不一定是凸形状的簇。此类方法的一种实现叫做 dbscan。让我们通过运行以下代码来看一个例子。


```r
library("dbscan")
mc5 = Biobase::exprs(fcsBT)[, c(15,16,19,40,33)]
res5 = dbscan::dbscan(mc5, eps = 0.65, minPts = 30)
mc5df = data.frame(mc5, cluster = as.factor(res5$cluster))
table(mc5df$cluster)
```


```

    0     1     2     3     4     5     6     7     8 
76053  4031  5450  5310   257   160    63    25    43 
```


```r
ggplot(mc5df, aes(x=CD4,    y=CD8,  col=cluster))+geom_density2d()
ggplot(mc5df, aes(x=CD3all, y=CD20, col=cluster))+geom_density2d()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/fig-dbscanfcs5-1.png", height: 6cm),
    image("../figures/ch05/fig-dbscanfcs5-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.18　这两幅图展示了使用五个标志物、通过 #raw("dbscan"); 进行聚类的结果。这里我们只展示数据在 CD4-CD8 和 C3all-CD20 平面上的投影。]]
]


输出结果如图 5.18 所示。各聚类在二维投影中的重叠让我们得以体会聚类的多维本质。


#callout("warning", [问题 5.8])[
尝试通过从输入数据中添加一个 CD 标记变量，将维度增加到 6。#linebreak(); 然后改变 #raw("eps");，试着找到四个聚类，使得其中至少两个包含超过 100 个点。#linebreak(); 再用 7 个 CD 标记变量重复此操作，你注意到了什么？

]


#callout("note", [解答])[
使用以下 6 个标记的一个例子


```r
mc6 = Biobase::exprs(fcsBT)[, c(15, 16, 19, 33, 25, 40)]
res = dbscan::dbscan(mc6, eps = 0.65, minPts = 20)
mc6df = data.frame(mc6, cluster = as.factor(res$cluster))
table(mc6df$cluster)
```


```

    0     1     2     3     4     5     6 
91068    34    61    20    67   121    21 
```


我们看到，当 eps=0.75 时比取 eps=0.65 更容易找到足够大的聚类，而当 eps=0.55 时则不可能。当维度增加到 7 时，我们必须把 eps 设得更大。


```r
mc7 = Biobase::exprs(fcsBT)[, c(11, 15, 16, 19, 25, 33, 40)]
res = dbscan::dbscan(mc7, eps = 0.95, minPts = 20)
mc7df = data.frame(mc7, cluster = as.factor(res$cluster))
table(mc7df$cluster)
```


```

    0     1     2     3     4     5     6     7     8     9    10 
90249    21   102   445   158   119    19   224    17    20    18 
```


这展示了所谓的#strong[维度灾难];的实际作用，第 12 章将对此作更多讨论。

]


==== 基于密度的聚类（dbscan）是如何工作的？


dbscan 方法依据#emph[密度连通性];准则对密集区域中的点进行聚类。它考察半径为 $epsilon.alt$ 的小邻域球，以判断各点是否相互连通。


dbscan 的基本构件是密度可达这一概念：如果点 $q$ 与点 $p$ 的距离不超过给定阈值 $epsilon.alt$，并且 $p$ 周围有足够多的点，使得我们可以认为 $p$（以及 $q$）属于某个稠密区域，那么就称 $q$ 从 $p$ 出发是#strong[直接密度可达];的。如果存在一列点 $p_1 \, . . . \, p_n$，满足 $p_1 = p$ 和 $p_n = q$，使得每个 $p_(i + 1)$ 都从 $p_i$ 直接密度可达，我们就说  从  出发是#emph[密度可达];的。


一个#emph[聚类];就是满足下列性质的一个点的子集：


+ 聚类内的所有点彼此密度连通。
+ 如果一个点与聚类中的任意一点密度连通，那么它也属于该聚类。
+ 一组点必须至少包含 #raw("MinPts"); 个点才能算作一个聚类。


== 5.6　层次聚类


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/LinnaeusClass-01.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.19　Linnus 分类体系的一个片段，它依据特征相似性对生物进行聚类。]]
]


层次聚类是一种自下而上的方法，通过迭代的方式将相似的观测和子类逐步合并。图 5.19 展示了林奈如何根据特定特征将生物组织成嵌套的聚类。这种层次化的组织方式在许多领域都很有用，其思想可以追溯到亚里士多德提出的“自然阶梯”。


#strong[树状图的排序];。如图 5.20 的示例所示，在兄弟节点对之间，标签的顺序并不重要。水平距离通常没有意义，而垂直距离确实编码了一些信息。在解读那些并非单系（即不在同一子树或分支中）、却在图中看起来相邻的邻居时，记住这些性质非常重要（例如右侧树中的 B 和 D 就是非单系的邻居）。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/SameTree-01.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.20　#strong[同一个];层次聚类树的三种表示。]]
]


#strong[自顶向下的层次聚类];。另一种自顶向下的方法是先取全部对象，然后按照选定的准则逐步对它们进行拆分。这类方法称为#strong[递归划分];，常用于构建决策树。它们在预测中很有用（例如，根据医学诊断预测生存时间）：在这类情形下，我们希望通过划分把异质的总体拆分成更同质的子群。本章我们重点关注自底向上的方法。在第 12 章讨论监督学习与分类时，我们会再回到划分这个话题。


=== 5.6.1　如何计算聚合后的簇之间的（不）相似度？


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/ClusterStepChoiceSingle1b.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.21　在单连接（single linkage）方法中，组 $C_1$ 与 $C_2$ 之间的距离定义为两组中相距最近的两点之间的距离。]]
]


层次聚类算法采用聚合的方式，入门很容易：先把最相似的观测值归为一组。但仅有所有个体对象两两之间的距离还不够。每次聚合之后，还必须说明如何计算新形成的聚类与所有其他点（或已有聚类）之间的距离。有多种不同的选择，它们都基于对象与对象之间的距离，而每种选择都会产生一种不同类型的层次聚类。


#strong[最小跳跃];法（minimal jump），也称为#strong[单连接];（single linkage）或最近邻法，把两个聚类之间的距离定义为这两个聚类中任意两点之间的最小距离（如图 5.21 所示）：


$
d_12 = min_(i in C_1 \, j in C_2) d_(i j) .
$



这种方法倾向于形成看起来像连续点串的聚类，其聚类树往往形似梳子。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/ClusterStepChoiceComplete1b.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.22　在完全连接法中，组 $C_1$ 与 $C_2$ 之间的距离定义为来自两组的点对之间的最大距离。]]
]


#strong[最大跳跃];法（maximum jump，或称#strong[完全连接];法，complete linkage）把聚类之间的距离定义为两个聚类中任意两个对象之间的最大距离，如图 5.22 所示：


$
d_12 = max_(i in C_1 \, j in C_2) d_(i j) .
$



#strong[平均联结法];则介于上述两种方法之间（这里，$\| C_k \|$ 表示簇 $k$ 中元素的个数）：


$
d_12 = frac(1, \| C_1 \| \| C_2 \|) sum_(i in C_1 \, j in C_2) d_(i j)
$



#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/BetweenWithinb.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.23　Ward 法最大化组间平方和（红色边），同时最小化组内平方和（黑色边）。]]
]


#strong[Ward 法];采用方差分析的思路，其目标是最小化簇内方差。这种方法非常高效，但倾向于生成规模较小的簇。


#align(center)[#text(size: 9pt, fill: luma(55))[表 5.1　定义聚合体之间距离的各种方法的优缺点（Chakerian and Holmes 2012）。]]
#table(
  columns: 3,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[方法]], [#strong[优点]], [#strong[缺点]]),
  [单连接], [聚类数目], [梳状树],
  [完全连接], [紧凑的类], [单个观测即可改变分组],
  [平均连接], [类的大小和方差相近], [不够稳健],
  [质心法], [对离群值稳健], [聚类数目较少],
  [Ward 距离], [最小化惯性（类内平方和）], [若变异较大，则类应较小],
)


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/CalderHand.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.24　层次聚类的输出具有类似于悬挂饰品的性质：各个分支可以绕其悬挂点自由旋转。]]
]


这些就是构建层次聚类树时需要做出的选择。与划分式聚类方法相比，层次聚类的一个优势在于它提供了一种图形化的诊断手段来评估分组强度：即树中内部边的长度。


当我们事先知道各个簇的大小大致相同时，采用平均连锁或 Ward 的最小化类内方差方法是最佳策略。


#callout("warning", [问题 5.9])[
#strong[细胞群体的层次聚类]; #raw("Morder"); 数据集包含来自 10 名患者、三种类型（初始型、效应型、记忆型）T 细胞的 156 个基因的表达测量值#raw("( Holmes et al. 2005 )");。请使用 #strong[#link("https://cran.r-project.org/web/packages/pheatmap/")[pheatmap];]; 包，分别针对这些数据的欧氏距离和曼哈顿距离，绘制两个不带树状图且不重新排序的简单热图。

]


#callout("warning", [问题 5.10])[
接下来，观察基于这两种距离的层次聚类树在排序上的差异。可以注意到哪些显著的不同？

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/single14heatmap.png", height: 6cm),
    image("../figures/ch05/average14heatmap.png", height: 6cm),
    image("../figures/ch05/complete14heatmap.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.25　采用不同聚合方式绘制的三幅层次聚类图。注意 (a) 中单连锁呈现出的梳状结构。平均连锁 (b) 和完全连锁 (c) 的树仅在内部边长度上有所差异。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/apeclust14.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.26　这棵树可以有很多种不同的画法。这里叶子呈现出的排列顺序是 $( 8 \, 11 \, 9 \, 10 \, 7 \, 5 \, 6 \, 1 \, 4 \, 2 \, 3 )$。]]
]


#callout("warning", [问题 5.11])[
层次聚类树就像图 5.24 中的 Calder 动态雕塑，它可以绕许多内部支点摆动，从而在给定同一棵树的情况下产生许多与之一致的末端排列方式。请看图 5.26 中的树。有多少种排列末端标签的方式仍能与这棵树保持一致？

]


常见的热图会根据层次聚类树来排列行和/或列。有时这会让某些聚类看起来非常强——比树真正蕴含的程度更强。其实还有其他排列热图行和列的方法，例如 #strong[#link("https://cran.r-project.org/web/packages/NeatMap/")[NeatMap];]; 包，它使用排序（ordination）方法#footnote[这些内容将在第 9 章中讲解。];来确定排列顺序。


== 5.7　评估聚类结果的质量；选择簇的数目


我们前面介绍的这些聚类方法，旨在按照对“良好”的各种定义、并遵循各种约束条件，给出数据的良好分组。但请记住，聚类方法总会给出分组——即使数据中根本不存在分组。如何利用客观标准来验证聚类方法的输出，或者如何在同一数据上比较不同方法产生的不同输出，是一个合理的问题。例如，如果数据中并不存在真实的簇，层次聚类树可能会显示出相对较短的内部分支；但这一点很难量化。聚类质量评估或基准测试的问题，既涉及聚类方法本身的选择，也涉及其参数的选择，例如簇的数目。


一个准则是考察聚类在多大程度上最大化了组间差异，同时使组内距离保持较小（即图 5.23 中使红色线条的长度最大化、黑色线条的长度最小化）。我们用组内平方距离和（WSS）来将其形式化：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("WSS")_k = sum_(ell = 1)^k sum_(x_i in C_ell) d^2 ( x_i \, macron(x)_ell )
$, text(size: 9pt)[(5.7)])]



这里，$k$ 是聚类的数目，$C_ell$ 是第 $ell$ 个聚类中的对象集合，$macron(x)_ell$ 是第 $ell$ 个聚类的质心（平均点）。我们在式 5.7 中标明了 WSS 对 $k$ 的依赖关系，因为我们关注的是在同一个聚类算法下，比较不同 $k$ 取值时该量的变化。然而，按此定义的 WSS 并不是一个充分的准则：WSS 的最小值只需让每个点各自成为一个聚类即可得到。WSS 是一个有用的基本构件，但我们需要比单纯盯着这个数字更精巧的思路。


一种思路是把 $upright("WSS")_k$ 看作 $k$ 的函数。它总是一个递减函数，但如果存在一个明显的区域，函数在其中急剧下降然后趋于平缓，我们就称之为#emph[肘部];（elbow），并可能将其视为聚类数目的一个潜在最佳取值点。


#callout("warning", [问题 5.12])[
#strong[$upright("WSS")_k$ 的另一种表达式];。用 R 计算一个聚类中所有点对之间距离的总和，并将其与 $upright("WSS")_k$ 进行比较。你能看出 $upright("WSS")_k$ 也可以写成：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("WSS")_k = sum_(ell = 1)^k frac(1, 2 n_ell) sum_(x_i in C_ell) sum_(x_j in C_ell) d^2 ( x_i \, x_j ) \,
$, text(size: 9pt)[(5.8)])]



其中 $n_ell$ 是第 $ell$ 个聚类的大小。

]


问题 5.12 告诉我们，簇内平方和 $upright("WSS")_k$ 既度量了一个聚类中所有点到其中心的距离，也度量了该聚类中所有点对之间的平均距离。


在考察各种有助于判断数据适合多少个聚类的指标和统计量的行为时，研究一些我们实际上已知正确答案的案例会很有帮助。


首先，我们模拟来自四个组的数据。我们使用管道（#raw("%>%");）运算符和 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包中的 #raw("bind_rows"); 函数，把对应于各个聚类的四个 #emph[tibble]; 拼接成一个大 #emph[tibble];。#footnote[管道运算符把其左侧的值传递给其右侧的函数。这可以让代码中的数据流向更易于理解：#raw("f(x) %>% g(y)"); 等价于 #raw("g(f(x), y)");。];


```r
library("dplyr")
simdat = lapply(c(0, 8), function(mx) {
  lapply(c(0,8), function(my) {
    tibble(x = rnorm(100, mean = mx, sd = 2),
           y = rnorm(100, mean = my, sd = 2),
           class = paste(mx, my, sep = ":"))
   }) |> bind_rows()
}) |> bind_rows()
simdat
```


```
# A tibble: 400 × 3
        x      y class
    <dbl>  <dbl> <chr>
 1 -2.42  -4.59  0:0  
 2  1.89  -1.56  0:0  
 3  0.558  2.17  0:0  
 4  2.51  -0.873 0:0  
 5 -2.52  -0.766 0:0  
 6  3.62   0.953 0:0  
 7  0.774  2.43  0:0  
 8 -1.71  -2.63  0:0  
 9  2.01   1.28  0:0  
10  2.03  -1.25  0:0  
# ℹ 390 more rows
```


```r
ggplot(simdat, aes(x = x, y = y, col = class)) + geom_point() + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-simdat-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.27　按类别标签着色的 #raw("simdat"); 数据。这里我们知道标签，因为数据是我们自己生成的——通常情况下我们是不知道标签的。]]
]


我们计算 $k$-均值方法所得聚类的组内平方和：


```r
simdatxy = simdat[, c("x", "y")]         # without class label
wss = tibble(k = 1:8, value = NA_real_)
wss$value[1] = sum(scale(simdatxy, scale = FALSE)^2)
for (i in 2:nrow(wss)) {
  km  = kmeans(simdatxy, centers = wss$k[i])
  wss$value[i] = sum(km$withinss)
}
ggplot(wss, aes(x = k, y = value)) + geom_col()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-WSS-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.28　WSS 统计量随 $k$ 变化的条形图表明，最后一次大幅下降出现在 $k = 4$ 之前。这表明对这些数据而言，最佳选择是 $k = 4$。]]
]


#callout("warning", [问题 5.13])[
+ 多次运行上面的代码，并比较 wss 值在不同运行中会有所不同。为什么？
+ 创建一组与 simdat 具有相同取值范围和维度的数据，但用均匀分布代替正态分布。计算这组数据的 WSS 值。你能得出什么结论？

]


#callout("warning", [问题 5.14])[
所谓的 #strong[Calinski-Harabasz]; 指数利用了 WSS 和 BSS（组间平方和）。它的灵感来自方差分析中使用的 $F$ 统计量——即某因子解释的平均平方和与平均残差平方和之比：


$
upright("CH") ( k ) = upright("BSS")_k / upright("WSS")_k times frac(N - k, N - 1) #h(2em) upright("其中") quad upright("BSS")_k = sum_(ell = 1)^k n_ell ( macron(x)_ell - macron(x) )^2 \,
$



其中 $macron(x)$ 是整体质心（平均点）。为 #raw("simdat"); 数据绘制 Calinski-Harabasz 指数。

]


#callout("note", [解答])[
以下是生成图 5.29 的代码。


```r
library("fpc")
library("cluster")
CH = tibble(
  k = 2:8,
  value = sapply(k, function(i) {
    p = pam(simdatxy, i)
    calinhara(simdatxy, p$clustering)
  })
)
ggplot(CH, aes(x = k, y = value)) + geom_line() + geom_point() +
  ylab("CH index")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-CHIndex-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.29　在 #raw("simdat"); 数据上，针对不同的 $k$ 取值计算的 Calinski-Harabasz 指数，即组间方差与组内方差之比。]]
]

]


=== 5.7.1　使用 gap 统计量


对组内平方和 $log ( upright("WSS")_k )$ 取对数，并将其与来自结构较弱的模拟数据的平均值进行比较，可以成为选择 $k$ 的好方法。这就是 #raw("Tibshirani et al. ( 2001 )"); 提出的 #strong[gap 统计量];的基本思想。我们对一系列聚类数 $k$ 的取值计算 $log ( upright("WSS")_k )$，并将其与在维度相近、具有各种可能“非聚类”分布的参考数据上得到的结果进行比较。我们可以像前面那样使用均匀分布的数据，也可以使用与原始数据具有相同协方差结构的模拟数据。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/roulette.png", width: 45%))
]


#aside-note[该算法是一种蒙特卡洛方法，它将观测数据的 gap 统计量与具有相似结构的模拟数据的平均值进行比较。]


#strong[计算间隙统计量的算法]; #raw("( Tibshirani et al. 2001 )");：


+ 将数据聚为 $k$ 个簇，并针对 $k$ 的各种取值计算 $upright("WSS")_k$。
+ 利用蒙特卡洛抽样从均匀分布中生成 $B$ 个合理的参考数据集，并对这些新的模拟数据重复上述第 1 步。由此得到 $B$ 个新的模拟数据组内平方和 $W_(k b)^(*)$，其中 $b = 1 \, . . . \, B$。
+ 计算 $upright("gap") ( k )$ 统计量：


$
upright("gap") ( k ) = overline(l)_k - log upright("WSS")_k quad upright("其中") quad overline(l)_k = 1 / B sum_(b = 1)^B log W_(k b)^(*)
$



注意，如果聚类效果好（即 WSS 较小），第一项应大于第二项；因此 gap 统计量大多为正值，我们要找的是它的最大值。


+ 我们可以利用标准差


$
upright("sd")_k^2 = frac(1, B - 1) sum_(b = 1)^B (log ( W_(k b)^(*) ) - overline(l)_k)^2
$



来帮助选择最佳的 $k$。有几种可选方案，例如选取满足以下条件的最小 $k$：


$
upright("gap") ( k ) gt.eq upright("gap") ( k + 1 ) - s'_(k + 1) #h(2em) upright("其中 ") s'_(k + 1) = upright("sd")_(k + 1) sqrt(1 + 1 \/ B) .
$



#strong[#link("https://cran.r-project.org/web/packages/cluster/")[cluster];]; 和 #strong[#link("https://cran.r-project.org/web/packages/clusterCrit/")[clusterCrit];]; 这两个包提供了相应的实现。


#callout("warning", [问题 5.15])[
编写一个函数，按图 5.30 的方式绘制 gap 统计量。展示对 #raw("simdat"); 示例数据集用 #raw("pam"); 函数聚类后的输出结果。

]


#callout("note", [解答])[
```r
library("cluster")
library("ggplot2")
pamfun = function(x, k)
  list(cluster = pam(x, k, cluster.only = TRUE))

gss = clusGap(simdatxy, FUNcluster = pamfun, K.max = 8, B = 50,
              verbose = FALSE)
plot_gap = function(x) {
  gstab = data.frame(x$Tab, k = seq_len(nrow(x$Tab)))
  ggplot(gstab, aes(k, gap)) + geom_line() +
    geom_errorbar(aes(ymax = gap + SE.sim,
                      ymin = gap - SE.sim), width=0.1) +
    geom_point(size = 3, col=  "red")
}
plot_gap(gss)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-GapStat-1-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.30　gap 统计量，见问题 5.15。]]
]

]


现在我们在一个真实的例子上使用这种方法。我们加载在第 3 章中已经探索过的 #strong[#link("https://bioconductor.org/packages/Hiiragi/")[Hiiragi];]; 数据，看看这些细胞会如何聚类。


```r
library("Hiiragi2013")
data("x")
```


我们首先选取变异程度最高的 50 个基因（特征）#footnote[这一步的目的是减弱技术（或批次）效应的影响。这类效应虽然单个来看很小，但当在 #raw("x"); 的全部 45101 个特征上累积起来时——其中许多特征对应的基因表达很弱或不表达——如果不做这一特征筛选步骤，它们很容易淹没生物学信号。];。


```r
selFeats = order(MatrixGenerics::rowVars(Biobase::exprs(x)), decreasing = TRUE)[1:50]
embmat = t(Biobase::exprs(x)[selFeats, ])
embgap = clusGap(embmat, FUNcluster = pamfun, K.max = 24, verbose = FALSE)
k1 = maxSE(embgap$Tab[, "gap"], embgap$Tab[, "SE.sim"])
k2 = maxSE(embgap$Tab[, "gap"], embgap$Tab[, "SE.sim"],
           method = "Tibs2001SEmax")
c(k1, k2)
```


```
[1] 9 7
```


聚类数目的默认选择 #raw("k1");，是使 gap 值不大于第一个局部最大值减去一个标准误 $s$ 的第一个 $k$ 值（见 #raw("clusGap"); 函数的手册页）。这给出的聚类数为 $k = 9$，而 #raw("Tibshirani et al. ( 2001 )"); 推荐的选择是满足 $upright("gap") ( k ) gt.eq upright("gap") ( k + 1 ) - s'_(k + 1)$ 的最小 $k$，这给出 $k = 7$。我们来绘制 gap 统计量（图 5.31）。


```r
plot(embgap, main = "")
cl = pamfun(embmat, k = k1)$cluster
table(pData(x)[names(cl), "sampleGroup"], cl)
```


```
                 cl
                   1  2  3  4  5  6  7  8  9
  E3.25           23 11  1  1  0  0  0  0  0
  E3.25 (FGF4-KO)  0  0  1 16  0  0  0  0  0
  E3.5 (EPI)       2  1  0  0  0  8  0  0  0
  E3.5 (FGF4-KO)   0  0  8  0  0  0  0  0  0
  E3.5 (PE)        0  0  0  0  9  2  0  0  0
  E4.5 (EPI)       0  0  0  0  0  0  0  4  0
  E4.5 (FGF4-KO)   0  0  0  0  0  0  0  0 10
  E4.5 (PE)        0  0  0  0  0  0  4  0  0
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-gapHiiragi-1-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.31　#strong[#link("https://bioconductor.org/packages/Hiiragi2013/")[Hiiragi2013];]; 数据的 gap 统计量。]]
]


上面我们比较了由 #raw("pamfun"); 得到的聚类结果与数据注释中的样本标签。


#callout("warning", [问题 5.16])[
如果使用 #raw("x"); 中的所有特征，而不是只取方差最大的前 50 个基因，结果会有什么变化？

]


=== 5.7.2　基于自助法的聚类验证


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/BootstrapClusterNew.png", width: 100%),
    image("../figures/ch05/BootstrapCluster2New.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.32　来自同一分布 $F$ 的不同样本会导致不同的聚类结果。在 (a) 中，我们看到的是真实的抽样变异性。自助法通过以经验分布函数 $hat(F)_n$ 抽取子样本来模拟这种抽样变异性，如 (b) 所示。]]
]


我们在第 4 章已经了解了自助法的基本原理：理想情况下，我们希望从底层数据生成过程中获得许多新样本（数据集），对每一个样本应用我们的聚类方法，然后利用上面用来比较聚类的某种指标，考察这些聚类结果的稳定性，或者说它们的变化程度。当然，我们并没有这些额外的样本。因此，我们实际上要通过从数据中抽取不同的随机子样本来创建新数据集，观察每次得到的聚类结果，并对它们进行比较。#raw("Tibshirani et al. ( 2001 )"); 建议使用自助法重抽样并结合 gap 统计量来推断聚类的数目。


我们将继续使用 #strong[#link("https://bioconductor.org/packages/Hiiragi2013/")[Hiiragi2013];]; 数据。这里我们检验这样一个假设：胚胎第 3.5 天（E3.5）小鼠胚泡的内细胞团（ICM）会“自然地”分成两个聚类，分别对应多能性上胚层（EPI）和原始内胚层（PE），而胚胎第 3.25 天（E3.25）的数据尚未表现出这种对称性破缺。


我们在聚类时不会使用真实的分组标签，只在最后解释结果时才用到它们。我们将分别对两个不同的数据集（E3.5）和（E3.25）应用自助法。自助法的每一步都会对数据的一个随机子集生成一个聚类，我们需要通过一个聚类集成的共识来比较这些结果。#strong[#link("https://cran.r-project.org/web/packages/clue/")[clue];]; 包 #raw("( Hornik 2005 )"); 为此提供了一个有用的框架。取自 #raw("Ohnishi et al. ( 2014 )"); 补充材料的函数 #raw("clusterResampling"); 实现了这一方法：


```r
clusterResampling = function(x, ngenes = 50, k = 2, B = 250,
                             prob = 0.67) {
  mat = Biobase::exprs(x)
  ce = clue::cl_ensemble(list = lapply(seq_len(B), function(b) {
    selSamps = sample(ncol(mat), size = round(prob * ncol(mat)),
                      replace = FALSE)
    submat = mat[, selSamps, drop = FALSE]
    sel = order(MatrixGenerics::rowVars(submat), decreasing = TRUE)[seq_len(ngenes)]
    submat = submat[sel,, drop = FALSE]
    pamres = pam(t(submat), k = k)
    pred = clue::cl_predict(pamres, t(mat[sel, ]), "memberships")
    clue::as.cl_partition(pred)
  }))
  cons = clue::cl_consensus(ce)
  ag = sapply(ce, clue::cl_agreement, y = cons)
  list(agreements = ag, consensus = cons)
}
```


函数 #raw("clusterResampling"); 执行以下步骤：


+ 通过无放回地抽取 67% 的样本，从数据中抽取一个随机子集（数据要么全部是 E3.25 样本，要么全部是 E3.5 样本）。
+ 按总体方差（在该子集中）选取前 #raw("ngenes"); 个特征。
+ 应用 $k$-均值聚类，并利用 #strong[#link("https://cran.r-project.org/web/packages/clue/")[clue];]; 包中的 #raw("cl_predict"); 方法，根据样本与聚类中心的接近程度，预测不在该子集中的样本的聚类归属。
+ 重复步骤 1–3 共 #raw("B"); 次。
+ 应用一致性聚类（#raw("cl_consensus");）。
+ 对于 #raw("B"); 次聚类中的每一次，通过函数（#raw("cl_agreement");）衡量其与一致性结果的一致程度。一致程度好时该值为 1，一致程度越差则值越小。如果总体一致程度较高，则说明将样本聚为 $k$ 类是稳定且可重复的；反之，如果一致程度较低，则表明样本不存在明显稳定的 $k$ 簇划分。


作为一致性聚类中簇间距离的度量，使用的是隶属关系的#emph[欧氏];不相似度，即 $upright(bold(u))$ 与 $upright(bold(v))$ 的所有列置换之间平方差之和的最小值的平方根，其中 $upright(bold(u))$ 和 $upright(bold(v))$ 是簇隶属矩阵。步骤 \[clueagree\] 中的一致性度量使用量 $1 - d \/ m$，其中 $d$ 是欧氏不相似度，$m$ 是最大欧氏不相似度的一个上界。


```r
iswt = (x$genotype == "WT")
cr1 = clusterResampling(x[, x$Embryonic.day == "E3.25" & iswt])
cr2 = clusterResampling(x[, x$Embryonic.day == "E3.5"  & iswt])
```


结果如图 5.33 所示。这些结果证实了 E.35 数据可分为两个簇的假设。


```r
ag1 = tibble(agreements = cr1$agreements, day = "E3.25")
ag2 = tibble(agreements = cr2$agreements, day = "E3.5")
p1 <- ggplot(bind_rows(ag1, ag2), aes(x = day, y = agreements)) +
  geom_boxplot() +
  ggbeeswarm::geom_beeswarm(cex = 1.5, col = "#0000ff40")
mem1 = tibble(y = sort(clue::cl_membership(cr1$consensus)[, 1]),
              x = seq_along(y), day = "E3.25")
mem2 = tibble(y = sort(clue::cl_membership(cr2$consensus)[, 1]),
              x = seq_along(y), day = "E3.5")
p2 <- ggplot(bind_rows(mem1, mem2), aes(x = x, y = y, col = day)) +
  geom_point() + facet_grid(~ day, scales = "free_x")
gridExtra::grid.arrange(p1, p2, widths = c(2.4,4.0))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-figClue1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.33　用 E3.25 和 E3.5 样本进行的聚类稳定性分析。左：#raw("B"); 次聚类与一致性结果的簇一致程度的蜂群图；$1$ 表示完全一致，值越低表示一致程度越低。右：一致性聚类的隶属概率。对于 E3.25，概率较为分散，表明各次聚类之间常常不一致；而对于 E3.5，分布呈双峰，只有一个样本归属不明确。]]
]


== 5.8　聚类作为去噪的一种手段


设想有一组测量数据，它们反映了某种潜在的真实值（比如由基因组 DNA 序列所代表的物种），但受到了技术噪声的干扰。聚类可以用来去除这类噪声。


=== 5.8.1　具有不同基线频率的含噪观测


假设我们有一组二元分布的观测数据，其误差方差相同。然而，抽样来自两个基线频率差异很大的组。再进一步假设误差服从连续独立的二元正态分布。我们有 #raw("seq1"); 的 $10^3$ 个观测和 #raw("seq2"); 的 $10^5$ 个观测，例如可由以下代码生成：


```r
library("mixtools")
seq1 = rmvnorm(n = 1e3, mu = -c(1, 1), sigma = 0.5 * diag(c(1, 1)))
seq2 = rmvnorm(n = 1e5, mu =  c(1, 1), sigma = 0.5 * diag(c(1, 1)))
twogr = data.frame(
  rbind(seq1, seq2),
  seq = factor(c(rep(1, nrow(seq1)),
                 rep(2, nrow(seq2))))
)
colnames(twogr)[1:2] = c("x", "y")
library("ggplot2")
ggplot(twogr, aes(x = x, y = y, colour = seq,fill = seq)) +
  geom_hex(alpha = 0.5, bins = 50) + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-seqradius-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.34　尽管两组的噪声分布方差相同，但两组表观上的半径却差别很大。#raw("seq2"); 中的 $10^5$ 个实例出现错误的机会远多于 #raw("seq1");，后者只有 $10^3$ 个。由此可见，频率在对数据进行聚类时十分重要。]]
]


观测值看起来会如图 5.34 所示。


#callout("warning", [问题 5.17])[
取数据 #raw("seq1"); 和 #raw("seq2");，按其到各组中心的距离将它们聚成两类。你认为结果是否应当取决于这两种序列类型各自的频率？

]


#callout("note", [解答])[
这种方法常用于分类聚类（也称为 OTU——操作分类单元聚类#raw("( Caporaso et al. 2010 ; Schloss et al. 2009 )");）方法中，但它并非最优。


仅基于相似性的方法会受到#emph[代表性];启发式固有的偏差影响。让我们简要岔开话题，谈谈认知心理学，这有助于解释为什么我们在聚类和分类归属中倾向于只使用代表性和基于距离的启发式方法，从而导致有偏差的结果。


20 世纪 70 年代，#raw("Tversky and Kahneman ( 1975 )"); 指出，我们通常是通过观察最相似的#emph[代表];来划分群体的。在聚类和分组归属中，这意味着根据新序列到各群组中心的距离将其归入某个群组。实际上，这相当于采用相同半径的球，而不考虑不同群组在出现频率上的差异。这种心理学上的错误最早在一篇重要的《科学》（Science）论文中被讨论，该论文涵盖了多种不同的启发式方法和偏差#raw("( Tversky and Kahneman 1974 )");。

]


#callout("tip", [任务])[
模拟 #raw("n=2000"); 个长度为 #raw("len=200"); 的二元变量，用于表示 #raw("n"); 条长度为 #raw("len"); 的测序读段的质量。为简单起见，我们假设测序错误以概率 #raw("perr=0.001"); 独立且均匀地发生。也就是说，我们只关心某个碱基是否被正确判读（#raw("TRUE");）或未被正确判读（#raw("FALSE");）。


```r
n    = 2000
len  = 200
perr = 0.001
seqs = matrix(runif(n * len) >= perr, nrow = n, ncol = len)
```


现在，计算所有读段之间的两两距离。


```r
dists = as.matrix(dist(seqs, method = "manhattan"))
```


对于读段数目 #raw("k"); 的各种取值（从 2 到 #raw("n");），下面的代码计算了这组读段内的最大距离，结果如图 5.35 所示。


```r
library("tibble")
dfseqs = tibble(
  k = 10 ^ seq(log10(2), log10(n), length.out = 20),
  diameter = vapply(k, function(i) {
    s = sample(n, i)
    max(dists[s, s])
    }, numeric(1)))
ggplot(dfseqs, aes(x = k, y = diameter)) + geom_point()+geom_smooth()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-diameter-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.35　一组序列的直径随序列数目的变化。]]
]

]


接下来，我们将使用一种结合错误概率的去噪机制来改进 16SrRNA 读段的聚类。


=== 5.8.2　16S rRNA 序列的去噪


#strong[数据是什么？];细菌的 16SrRNA 基因中存在所谓的#strong[可变区];，它们具有类群特异性。这些可变区提供了指纹信息，可用于#emph[分类单元];#footnote[将不同的细菌类群称为#emph[分类单元];（taxa）而非#emph[物种];（species），凸显了这一概念的近似性，因为物种的概念在细菌中比在动物等类群中更加模糊。];的鉴定。原始数据是 FASTQ 文件，其中包含经质量评分的 PCR 扩增 DNA 区域序列#footnote[FASTQ 格式在#link("https://en.wikipedia.org/wiki/FASTQ_format")[这里];有描述。];。我们采用一种迭代交替的方法#footnote[类似于我们在第 4 章看到的 EM 算法。];，从数据中构建概率噪声模型。我们称之为 #emph[de novo];（从头）方法，因为我们使用了聚类，并将聚类中心作为去噪后的序列变体（即扩增子序列变体，ASV，参见 #raw("( Callahan et al. 2017 )");）。在找到所有去噪变体之后，我们构建它们在不同样本中计数的列联表。我们将在第 10 章展示如何利用网络和图，基于这些表来推断潜在细菌群落的性质。


为了提高数据质量，往往必须从原始数据出发，仔细地对所有变异来源进行建模。可以把这看作“从零开始烹饪”的一个例子（详见 #raw("Ben J. Callahan et al. ( 2016 )"); 中的具体细节以及练习 5.5）。


#callout("warning", [问题 5.18])[
假设我们的样本中有两条长度为 200 的序列（#raw("seq1"); 和 #raw("seq2");），它们的丰度差异很大。已知技术性测序误差对每个核苷酸而言都是独立的 Bernoulli(0.0005) 随机事件。#linebreak(); 每条序列的错误数服从什么分布？

]


#callout("note", [解答])[
概率论告诉我们，200 个独立的 Poisson(0.0005) 之和服从 Poisson(0.1)。


我们也可以通过蒙特卡洛模拟来验证这一点：


```r
simseq10K = replicate(1e5, sum(rpois(200, 0.0005)))
mean(simseq10K)
```


```
[1] 0.10143
```


```r
vcd::distplot(simseq10K, "poisson")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-seqradiusex-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.36　#raw("distplot"); 数据的 #raw("simseq10K");。]]
]

]


图 5.36 展示了该分布与泊松分布有多接近。


=== 5.8.3　推断序列变体


DADA 方法（Divisive Amplicon Denoising Algorithm，分裂式扩增子去噪算法，#raw("Rosen et al. ( 2012 )");）使用一个参数化的替换错误模型，将测序错误与真实的生物学变异区分开来。该模型计算碱基替换的概率，例如把 $mono("C")$ 读成 $mono("A")$ 的概率。它假设这些概率与序列上的位置无关。由于错误率在不同测序批次和 PCR 方案之间差异很大，模型参数是通过 EM 类方法从数据本身估计得到的。在给定当前参数的情况下，每条读段被判定为含噪或精确，随后噪声模型参数也相应地得到更新#footnote[对于大规模数据集，噪声模型的估计步骤不必在完整数据上进行。处理大数据集时的技巧和工具参见 #link("https://benjjneb.github.io/dada2/bigdata.html")[https:\/\/benjjneb.github.io/dada2/bigdata.html];。];。


先读入去冗余后的序列#footnote[F 代表正向链，R 代表反向链。];，然后使用 #raw("dada"); 函数运行分裂式去噪与估计，代码如下：


```r
derepFs = readRDS(file="../data/derepFs.rds")
derepRs = readRDS(file="../data/derepRs.rds")
library("dada2")
ddF = dada(derepFs, err = NULL, selfConsist = TRUE)
ddR = dada(derepRs, err = NULL, selfConsist = TRUE)
```


为了验证错误转移率是否得到了较为合理的估计，我们考察观测错误率（黑点）与拟合错误率（黑线）之间的拟合情况（图 5.37）。


```r
plotErrors(ddF)
```


```
In chunk 'fig-rerrorprofile1': Warning: Removed 164 rows containing missing values or values outside the scale range(`geom_line()`).
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch05/fig-rerrorprofile1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.37　#raw("plotErrors(ddF)"); 给出的正向转换错误率。该图展示了各类核苷酸转换的频率随质量值变化的情况。]]
]


误差估计完成后，算法会在数据上重新运行，以找出序列变异：


```r
dadaFs = dada(derepFs, err=ddF[[1]]$err_out, pool = TRUE)
dadaRs = dada(derepRs, err=ddR[[1]]$err_out, pool = TRUE)
```


#strong[注意：];序列推断函数可以以两种不同的模式运行：按样本独立推断（#raw("pool = FALSE");），以及将所有样本的测序读段合并后进行的合并推断。独立推断有两个优点：计算时间随样本数量呈线性增长，而内存需求保持恒定。合并推断的计算开销更大，但它能改善对稀有变异的检测——这类变异在单个样本中仅出现一两次，但在所有样本中则出现得更为频繁。由于该数据集并不算特别大，我们采用了合并推断。


序列推断几乎去除了数据中所有的替换和#strong[插入缺失];#footnote[#emph[indel]; 一词是 insertion-deletion（插入-缺失）的缩写；当比较两条相差一小段字符的序列时，这一小段究竟算作插入还是缺失，取决于观察的角度，因此得名。];错误。我们将推断得到的正向序列与反向序列合并，同时去除未能完全重叠的配对序列，以此作为对残留错误的最后一道控制。


```r
mergers = mergePairs(dadaFs, derepFs, dadaRs, derepRs)
```


我们生成一个 ASV 计数的列联表。这是“OTU#footnote[操作分类单元（operational taxonomic units）]; 表”的高分辨率类似物，即一个样本×特征表，其单元格中记录着每个序列变体在每个样本中被观测到的次数。


```r
seqtab.all = makeSequenceTable(mergers[!grepl("Mock",names(mergers))])
```


#callout("warning", [问题 5.19])[
探索对象 #raw("dadaRs"); 和 #raw("mergers"); 的各个组成部分。

]


#callout("note", [解答])[
#raw("dadaRs"); 是一个长度为 20 的列表。其元素是 #emph[dada]; 类的对象，其中包含去噪后的序列读段。我们将在第 10 章中介绍如何对这些序列进行比对、分配分类学信息，并将它们与样本信息结合起来用于下游分析。


```
[1] 20
```


```
[1] 20
```


```
[1] "list"
```


```
 [1] "F3D0"   "F3D1"   "F3D141" "F3D142" "F3D143" "F3D144" "F3D145" "F3D146"
 [9] "F3D147" "F3D148" "F3D149" "F3D150" "F3D2"   "F3D3"   "F3D5"   "F3D6"  
[17] "F3D7"   "F3D8"   "F3D9"   "Mock"  
```


```
[1] "list"
```


```
[1] 20
```

]


嵌合体是在 PCR 扩增过程中，由两条（少数情况下为更多条）原始序列融合而人为产生的序列。为了完成去噪流程，我们调用函数 #raw("removeBimeraDenovo"); 将其去除，从而得到一个干净的列联表，供后续使用。


```r
seqtab = removeBimeraDenovo(seqtab.all)
```


#callout("warning", [问题 5.20])[
你认为为什么嵌合体比较容易识别？#linebreak(); 在 #raw("seqtab.all"); 数据中，嵌合体序列占读段的比例是多少？#linebreak(); 嵌合体序列占独特序列变异的比例又是多少？

]


#callout("note", [解答])[
在这里我们观察到一些序列变异被判定为嵌合体，但它们仅占全部读段的 7%。

]


== 5.9　计算与内存问题


需要记住的是，对 $n$ 个对象计算所有两两之间的距离，在时间和内存上都是 $O ( n^2 )$ 的操作。经典的层次聚类方法（例如 #strong[#link("https://cran.r-project.org/web/packages/stats/")[stats];]; 包中的 #raw("hclust");）在时间上甚至需要 $O ( n^3 )$。对于较大的 $n$，这可能会变得不切实际#footnote[例如，一百万个对象的距离矩阵若以 8 字节浮点数存储，将占用约 4 TB 的空间；即使乐观地假设每次迭代只需一纳秒，一个类似 #raw("hclust"); 的算法也要运行 30 年。];。我们可以避免完整计算所有两两之间的距离矩阵。例如，$k$-means 的优势在于只需要 $O ( n )$ 次计算，因为它只跟踪每个对象与聚类中心之间的距离，而聚类中心的数目在 $n$ 增大时保持不变。


诸如 #strong[#link("https://cran.r-project.org/web/packages/fastclust/")[fastclust];]; #raw("( Müllner 2013 )"); 和 #strong[#link("https://cran.r-project.org/web/packages/dbscan/")[dbscan];]; 之类的快速实现经过了精心优化，能够处理大量观测。


== 5.10　本章小结


#strong[如何比较观测];：我们在本章开头看到，#strong[选择距离度量];是聚类分析中至关重要的第一步；这正是“垃圾进，垃圾出”这句格言适用的情形。务必选择在科学上有意义的距离，并尽可能比较多种距离下的输出结果；有时在追求不同科学目标时，同一份数据需要使用不同的距离。


我们看到聚类主要有两大类方法：


- 迭代式划分方法，如 $k$-means 和 $k$-medoids（PAM），它们在估计聚类中心与将点分配到各中心之间交替进行；#linebreak();
- 层次聚类方法，先对点进行凝聚，随后对不断增大的簇进行凝聚，形成嵌套的集合序列，可以用层次聚类#emph[树];来表示。


#strong[生物学实例];。聚类是在单细胞测量数据（例如免疫学领域）中发现潜在类别的重要工具。我们看到，基于密度的聚类适用于稀疏性不成问题的较低维数据。


#strong[验证];。聚类算法#emph[总是];会给出聚类结果，因此我们需要评估其质量，并谨慎选择聚类的数目。我们已经看到，当数据的分组结构已知时，可以通过模拟来校准 WSS/BSS 或 $log ( upright("WSS") )$ 这类统计量，从而为在新数据上选择聚类数目提供有用的基准。其他重要工具还包括数据可视化，以及考察聚类结果在有意义扰动下的稳定性，例如对数据进行（重）抽样。然而，聚类重抽样并非万能 #raw("( Luxburg 2010 )");。利用生物学信息来解释并确认新发现的聚类的含义，始终是最好的验证方法。


一般而言，可以说并不存在可用于对照聚类结果的“真值”。“所有模型都是错的，但有些是有用的”这句老话在此同样适用。好的聚类，就是最终被证明有用的聚类。


#strong[距离与概率]; 最后：距离并非一切。我们已经看到，在聚类时考虑基线频率和局部密度是多么重要。在某些情形下这一点至关重要，例如为了去除噪声而对 16S rRNA 测序读段进行聚类时，真实的类别或分类群出现的频率差异极大。


== 5.11　延伸阅读


关于#emph[Finding Groups in Data];（在数据中寻找分组）的完整专著，参见 #raw("Kaufman and Rousseeuw ( 2009 )");。#strong[#link("https://bioconductor.org/packages/clusterExperiment/")[clusterExperiment];]; 包的 vignette 包含一个完整的工作流程，使用多种不同的技术生成聚类，其中包括我们将在第 7 章介绍的初步降维（主成分分析）。在缺乏连续的生物学信息时，对于用多少个聚类来描述数据这一问题，各种判定方法尚无共识。不过，对#emph[强形态];进行层次聚类是一种方法，其优点在于允许用户自行决定在层次树的哪个位置进行切割，同时注意不要在内部分支较短的地方切割。参见 #strong[#link("https://bioconductor.org/packages/clusterExperiment/")[clusterExperiment];]; 的 vignette 中在单细胞 RNA 实验数据上的应用。


在分析 Hiiragi 数据时，我们使用了聚类概率，这一概念在第 4 章已有提及，EM 算法将其作为权重来计算期望值统计量。概率化聚类的思想在贝叶斯非参数混合框架中得到了充分发展，它将我们在第 4 章介绍的混合模型推广到更一般的情形。关于使用该框架进行流式细胞术分析的实际例子，参见 #raw("Dundar et al. ( 2014 )");。在去除噪声以及将高通量测序读段归入特定的细菌或病毒株系时，聚类是必不可少的。在存在噪声的情况下，将数据聚成大小极不均等的#emph[真实];株系分组可能颇具挑战性。利用数据构建噪声模型，可以同时实现去噪和聚类归属。#raw("Rosen et al. ( 2012 )"); 或 #raw("Benjamin J. Callahan et al. ( 2016 )"); 提出的去噪算法采用了受 EM 方法启发的迭代工作流程 #raw("( McLachlan and Krishnan 2007 )");。


== 5.12　习题


#callout("important", [习题 5.1])[
我们可以把一个点 $x_i$ 到某个簇 $C_k$ 的平均相异度定义为从 $x_i$ 到 $C_k$ 中所有点的距离的平均值。令 $A ( i )$ 为 $x_i$ 所属簇内所有点的平均相异度。令 $B ( i )$ 为 $x_i$ 到其他任何不包含 $x_i$ 的簇的平均相异度中的最小值。具有这个最低平均相异度的簇被称为 $x_i$ 的#strong[邻近簇];（neighboring cluster），因为它是点 $x_i$ 的次优归属簇。#strong[轮廓指数];（silhouette index）为


$
S ( i ) = frac(B ( i ) - A ( i ), max_i ( A ( i ) \, B ( i ) )) .
$



为我们在 5.7 节中模拟的 #raw("simdat"); 数据计算轮廓指数。


```r
library("cluster")
pam4 = pam(simdatxy, 4)
sil = silhouette(pam4, 4)
plot(sil, col=c("red","green","blue","purple"), main="Silhouette")
```


改变簇的数目 $k$，并评估哪个 $k$ 能给出最佳的轮廓指数。


然后，对在整个取值范围内呈均匀（无聚类）分布的数据重复上述操作。

]


#callout("important", [练习 5.2])[
使用函数 #raw("symnum");，为 #strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 包中 #raw("dune"); 数据的 20 个位置之间的距离制作一种“字符”表示。


绘制这些距离的热图。

]


#callout("important", [练习 5.3])[
加载 #strong[#link("https://cran.r-project.org/web/packages/kernlab/")[kernlab];]; 包中的 #raw("spirals"); 数据。对这份数据使用 $k$-均值聚类并绘制结果。你应该会得到与图 5.38 类似的图形。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/fig-kmeanspital1-1.png", height: 6cm),
    image("../figures/ch05/fig-kmeanspital1-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.38　非凸形状聚类的示例。在 (a) 中，我们展示了使用 $k = 2$ 的 $k$ 均值聚类的结果。在 (b) 中，是 #raw("dbscan"); 的输出。颜色表示算法在相应设置下找到的三个聚类。]]
]


你会注意到，图 5.38 中的聚类结果似乎并不令人满意。请说明如何用另一种方法，例如 #raw("specc"); 或 #raw("dbscan");，以更有用的方式对 #raw("spirals"); 数据进行聚类。


用不同的参数重复 #raw("dbscan"); 聚类。分组数目对参数的稳健性如何？

]


#callout("important", [练习 5.4])[
在简单的二维地图上观察图形化呈现，往往能揭示重要的聚集模式。我们之前已经见过这样一个例子：正是借助地图，Snow 发现了伦敦霍乱疫情的源头。这类聚类通常能提示作用于观测数据的隐藏变量的重要信息。请查看美国乳腺癌发病率的地图：#linebreak(); #link("http://www.huffingtonpost.com/bill-davenhall/post_1663_b_817254.html")[http:\/\/www.huffingtonpost.com/bill-davenhall/post\_1663\_b\_817254.html]; #raw("( Mandal et al. 2009 )");；高发病率的区域似乎在空间上呈聚类分布。你能猜出这种聚类以及西海岸、东海岸和芝加哥周边高发病率的原因吗？

]


#callout("important", [练习 5.5])[
#strong[扩增子生物信息学：从原始读段到去冗余序列];。作为补充练习，我们提供 16S rRNA 序列去噪完整数据预处理流程所需的中间步骤。首先设置目录并加载已下载的数据：


```r
base_dir = "../data"
miseq_path = file.path(base_dir, "MiSeq_SOP")
filt_path = file.path(miseq_path, "filtered")
fnFs = sort(list.files(miseq_path, pattern="_R1_001.fastq"))
fnRs = sort(list.files(miseq_path, pattern="_R2_001.fastq"))
sampleNames = sapply(strsplit(fnFs, "_"), `[`, 1)
if (!file_test("-d", filt_path)) dir.create(filt_path)
filtFs = file.path(filt_path, paste0(sampleNames, "_F_filt.fastq.gz"))
filtRs = file.path(filt_path, paste0(sampleNames, "_R_filt.fastq.gz"))
fnFs = file.path(miseq_path, fnFs)
fnRs = file.path(miseq_path, fnRs)
print(length(fnFs))
```


```
[1] 20
```


数据是高度重叠的 Illumina MiSeq $2 times 250$ 扩增子序列，来自 16S rRNA 基因的 V4 区#raw("( Kozich et al. 2013 )");。最初共有 360 个粪便样本，是在 12 只小鼠出生后的第一年内纵向采集的。这些样本由 #raw("Schloss et al. ( 2012 )"); 采集，用于研究小鼠微生物组的建立与稳定。我们选取了其中 20 个样本来演示如何预处理数据。


我们需要过滤掉低质量读段，并将其修剪为一致的长度。虽然一般推荐的过滤和修剪参数可以作为起点，但没有任何两个数据集是完全相同的，因此在继续之前，检查数据的质量总是值得的。图 5.39 展示了前两个样本的序列质量图。它们由以下代码生成：


```r
plotQualityProfile(fnFs[1:2]) + ggtitle("Forward")
plotQualityProfile(fnRs[1:2]) + ggtitle("Reverse")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch05/fig-profile-1-1.png", height: 6cm),
    image("../figures/ch05/fig-profile-1-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 5.39　质量分数。线条表示按位置的汇总统计量：绿色为均值，橙色为中位数，橙色虚线为第 25 和第 75 分位数。]]
]


注意，在图 5.39 中，我们还能以灰度热图的形式看到每个位置上质量分数的背景分布。颜色越深表示频率越高。

]


#callout("important", [练习 5.6])[
为随机选取的四组正向和反向读段生成类似的图。比较正向与反向读段的质量；你注意到了什么？

]


#callout("note", [解答])[
```r
ii = sample(length(fnFs), 4)
plotQualityProfile(fnFs[ii]) + ggtitle("Forward")
```


```r
plotQualityProfile(fnRs[ii]) + ggtitle("Reverse")
```

]


#callout("important", [练习 5.7])[
在这里，正向读段（forward reads）在整个长度上都保持高质量，而反向读段（reverse reads）的质量在大约第 160 个位置开始显著下降。因此，我们在第 240 个位置截断正向读段，并修剪掉前 10 个核苷酸，因为这些位置质量较低。反向读段则在第 160 个位置截断。请将这些修剪参数与标准的过滤参数结合起来使用，并记住强制要求每条读段的期望错误数不超过 2。（提示：对配对读段同时进行修剪和过滤，即两条读段都必须通过过滤，该读段对才能通过。输入参数应仔细参照 #strong[#link("https://bioconductor.org/packages/dada2/")[dada2];]; 的 vignette 来选择。我们建议过滤掉所有含模糊核苷酸的读段。）

]


#callout("note", [解答])[
大多数 Illumina 测序数据都呈现出读段末端质量下降的趋势。


```r
out = filterAndTrim(fnFs, filtFs, fnRs, filtRs, truncLen=c(240,160),
        maxN=0, maxEE=2, truncQ=2, rm.phix=TRUE,  trimLeft=10,
        compress=TRUE, multithread=TRUE) # On Windows set multithread=FALSE
head(out)
```


```
                              reads.in reads.out
F3D0_S188_L001_R1_001.fastq       7793      7139
F3D1_S189_L001_R1_001.fastq       5869      5314
F3D141_S207_L001_R1_001.fastq     5958      5478
F3D142_S208_L001_R1_001.fastq     3183      2926
F3D143_S209_L001_R1_001.fastq     3178      2955
F3D144_S210_L001_R1_001.fastq     4827      4323
```


#raw("maxN"); 参数会剔除含有多于 #raw("maxN = 0"); 个模糊核苷酸的读段，而 #raw("maxEE"); 设为 2 时会剔除预期错误数超过 2 的读段。


序列数据从去多路分解（demultiplexed）的 #emph[fastq]; 文件（即每个样本对应一个 #emph[fastq]; 文件）导入 R，并同时进行去冗余（dereplicate）处理以去除重复序列。请按样本来源为生成的对象命名；它们的类为 #emph[derep];。


```r
derepFs = derepFastq(filtFs, verbose = FALSE)
derepRs = derepFastq(filtRs, verbose = FALSE)
names(derepFs) = sampleNames
names(derepRs) = sampleNames
```

]


#callout("important", [练习 5.8])[
使用 R 绘制一幅类似图 5.2 的地图。提示：访问英国国家档案馆的#link("http://bombsight.org")[网站];，下载爆炸命中地点的街道地址，再利用地址解析服务将其转换为地理坐标，并在伦敦地图上以点的形式显示出来。

]


#callout("note", [解答])[
参见 Andrzej Oles 的 Gist：#link("https://gist.github.com/wolfganghuber/523622aff6a156d26e77a87ccbe7bd0d")[https:\/\/gist.github.com/wolfganghuber/523622aff6a156d26e77a87ccbe7bd0d];。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Aure, Miriam Ragle, Valeria Vitelli, Sandra Jernström, et al. 2017. “Integrative Clustering Reveals a Novel Split in the Luminal A Subtype of Breast Cancer with Impact on Outcome.” Breast Cancer Research 19 (1): 44. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bendall, Sean C, Garry P Nolan, Mario Roederer, and Pratip K Chattopadhyay. 2012. “A Deep Profiler’s Guide to Cytometry.” Trends in Immunology 33 (7): 323–32. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Ben J, Kris Sankaran, Julia A Fukuyama, Paul J McMurdie, and Susan P Holmes. 2016. “Bioconductor Workflow for Microbiome Data Analysis: From Raw Reads to Community Analyses.” F1000Research 5. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Benjamin J, Paul J McMurdie, and Susan P Holmes. 2017. “Exact Sequence Variants Should Replace Operational Taxonomic Units in Marker Gene Data Analysis.” ISME Journal, 1–5. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Benjamin J, Paul J McMurdie, Michael J Rosen, Andrew W Han, Amy J Johnson, and Susan P Holmes. 2016. “DADA2: High Resolution Sample Inference from Amplicon Data.” Nature Methods, 1–4. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Caporaso, J. G., J. Kuczynski, J. Stombaugh, et al. 2010. “QIIME Allows Analysis of High-Throughput Community Sequencing Data.” Nature Methods 7 (5): 335–36. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chakerian, John, and Susan Holmes. 2012. “Computational Tools for Evaluating Phylogenetic and Hierarchical Clustering Trees.” Journal of Computational and Graphical Statistics 21 (3): 581–99. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diday, Edwin, and M Paula Brito. 1989. “Symbolic Cluster Analysis.” In Conceptual and Numerical Analysis of Data. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Dundar, Murat, Ferit Akova, Halid Z. Yerebakan, and Bartek Rajwa. 2014. “A Non-Parametric Bayesian Model for Joint Cell Clustering and Cluster Matching: Identification of Anomalous Sample Phenotypes with Random Effects.” BMC Bioinformatics 15 (1): 1–15. https:\/\/doi.org/10.1186/1471-2105-15-314. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Freedman, David A. 1991. “Statistical Models and Shoe Leather.” Sociological Methodology 21 (2): 291–313. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hallett, Robin M, Anna Dvorkin-Gheva, Anita Bane, and John A Hassell. 2012. “A Gene Signature for Predicting Outcome in Patients with Basal-Like Breast Cancer.” Scientific Reports 2. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan, Michael He, Tong Xu, and Peter P Lee. 2005. “Memory t Cells Have Gene Expression Patterns Intermediate Between Naive and Effector.” PNAS 102 (15): 5519–23. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hornik, Kurt. 2005. “A CLUE for CLUster Ensembles.” Journal of Statistical Software 14 (12). ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hulett, Henry R, William A Bonner, Janet Barrett, and Leonard A Herzenberg. 1969. “Cell Sorting: Automated Separation of Mammalian Cells as a Function of Intracellular Fluorescence.” Science 166 (3906): 747–49. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kahneman, Daniel. 2011. Thinking, Fast and Slow. Macmillan. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kaufman, Leonard, and Peter J Rousseeuw. 2009. Finding Groups in Data: An Introduction to Cluster Analysis. Vol. 344. John Wiley & Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kozich, James J, Sarah L Westcott, Nielson T Baxter, Sarah K Highlander, and Patrick D Schloss. 2013. “Development of a Dual-Index Sequencing Strategy and Curation Pipeline for Analyzing Amplicon Sequence Data on the MiSeq Illumina Sequencing Platform.” Applied and Environmental Microbiology 79 (17): 5112–20. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Luxburg, Ulrike von. 2010. “Clustering Stability: An Overview.” arXiv, ahead of print. https:\/\/doi.org/10.1561/2200000008. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mandal, Rakesh, Sophie St-Hilaire, John G Kie, and DeWayne Derryberry. 2009. “Spatial Trends of Breast and Prostate Cancers in the United States Between 2000 and 2005.” International Journal of Health Geographics 8 (1): 53. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McLachlan, Geoffrey, and Thriyambakam Krishnan. 2007. The EM Algorithm and Extensions. Vol. 382. John Wiley & Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Müllner, Daniel. 2013. “Fastcluster: Fast Hierarchical, Agglomerative Clustering Routines for r and Python.” Journal of Statistical Software 53 (9): 1–18. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ O’ Neill, Kieran, Nima Aghaeepour, Josef Špidlen, and Ryan Brinkman. 2013. “Flow Cytometry Bioinformatics.” PLoS Computational Biology 9 (12): e1003365. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ohnishi, Y., W. Huber, A. Tsumura, et al. 2014. “Cell-to-Cell Expression Variability Followed by Signal Reinforcement Progressively Segregates Early Mouse Lineages.” Nature Cell Biology 16 (1): 27–37. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rosen, Michael J, Benjamin J Callahan, Daniel S Fisher, and Susan P Holmes. 2012. “Denoising PCR-Amplified Metagenome Data.” BMC Bioinformatics 13 (1): 283. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schloss, P D, S L Westcott, T Ryabin, et al. 2009. “Introducing mothur: Open-Source, Platform-Independent, Community-Supported Software for Describing and Comparing Microbial Communities.” Applied and Environmental Microbiology 75 (23): 7537–41. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schloss, P. D., A. M. Schuber, J. P. Zackular, K. D. Iverson, Young V. B., and Petrosino J. F. 2012. “Stabilization of the Murine Gut Microbiome Following Weaning.” Gut Microbes 3 (4): 383–93. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tibshirani, Robert, Guenther Walther, and Trevor Hastie. 2001. “Estimating the Number of Clusters in a Data Set via the Gap Statistic.” JRSSB 63 (2): 411–23. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tseng, George C, and Wing H Wong. 2005. “Tight Clustering: A Resampling-Based Approach for Identifying Stable and Tight Patterns in Data.” Biometrics 61 (1): 10–16. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tversky, Amos, and Daniel Kahneman. 1974. “Heuristics and Biases: Judgement Under Uncertainty.” Science 185: 1124–30. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tversky, Amos, and Daniel Kahneman. 1975. “Judgment Under Uncertainty: Heuristics and Biases.” In Utility, Probability, and Human Decision Making. Springer. ]]
]

