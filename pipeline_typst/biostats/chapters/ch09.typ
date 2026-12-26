#import "../template.typ": *

= 第 9 章　异质数据的多元方法


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/Brighton_West_Pier_20090214_sunset.jpg", width: 45%))
]


#aside-note[现实中的情形往往涉及点云、梯度、图形、吸引点、噪声以及不同的空间环境，有点像这幅图：我们有一个刚性的骨架、波浪、太阳和椋鸟。]


在第 7 章中，我们学习了如何对列由连续变量构成的矩形矩阵进行汇总。我们绘制的图使用了无监督降维技术，例如主成分分析，其目标是在所有列都具有有意义方差的情况下，分离出矩阵 $X$ 中最重要的#emph[信号];成分。


本章我们将把这些思想扩展到更复杂的异质数据，其中连续变量与分类变量结合在一起。实际上，有时我们的观测无法用一组单独的变量或坐标来轻松描述——但我们可以确定它们之间的距离或（不）相似性，或者用图或树来描述它们之间的关系。例子包括物种树中的物种或生物序列。在生物学之外，例子包括文本文档或电影文件：我们可能有合理的方法来确定它们之间的（不）相似性，却没有明显的变量或坐标。


本章包含更高级的技术，我们常常省略技术细节。走到这一步，我们希望通过给你一些结合实例的动手经验，并提供大量参考文献，使你能够理解并使用非线性多元分析中一些较为“前沿”的技术。


== 9.1　本章目标


在本章中，我们将：


- 将线性降维方法扩展到已知观测之间距离的情形，即所谓的#strong[多维];缩放（#strong[m];ulti#strong[d];imensional #strong[s];caling，MDS）或主坐标分析。
- 寻找对离群值稳健的非线性 MDS 改进方法。
- 对分类数据与连续数据的组合以及所谓的“补充”信息进行编码。我们将看到，这使我们能够处理#emph[批次效应];。
- 使用卡方距离和#strong[对应分析];（CA）来查看分类数据（列联表）中存在哪些显著的依赖关系。
- 推广聚类方法，使其能够揭示非分类的潜在变量。这将使我们能够检测数据中的梯度、“拟时序”和隐藏的非线性效应。
- 将方差和协方差的概念推广到来自多个不同数据域的数据表的研究中。


== 9.2　多维缩放与排序


有时，数据并#emph[不];以特征空间中点的形式表示。当我们得到的是药物、图像、树或其他复杂对象之间的（不）相似性矩阵时，就会出现这种情况，而这些对象在 $bb(R)^n$ 中没有明显的坐标。


在第 5 章中，我们看到了如何从距离得到#emph[聚类];。这里我们的目标是将数据可视化到低维空间（例如平面）的地图中，类似于我们在主成分分析中由前几个主轴得到的图。


我们从一个使用地理数据的直观例子开始。图 9.1 展示了乌克兰#footnote[这些数据的来源在 data 文件夹中的脚本 ukraine-dists.R 中有说明。];各城市和地点之间距离的热图与聚类结果。


```r
library("pheatmap")
data("ukraine_dists", package = "MSMB")
as.matrix(ukraine_dists)[1:4, 1:4]
```


```
               Kyiv    Odesa Sevastopol Chernihiv
Kyiv         0.0000 441.2548   687.7551  128.1287
Odesa      441.2548   0.0000   301.7482  558.6483
Sevastopol 687.7551 301.7482     0.0000  783.6561
Chernihiv  128.1287 558.6483   783.6561    0.0000
```


```r
pheatmap(as.matrix(ukraine_dists), 
  color = colorRampPalette(c("#0057b7", "#ffd700"))(50),
  breaks = seq(0, max(ukraine_dists)^(1/2), length.out = 51)^2,
  treeheight_row = 10, treeheight_col = 10)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-HeatDists-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.1　#raw("ukraine_dists"); 距离矩阵的热图。距离以千米为单位。该函数重新排列了城市的顺序，并将距离最近的城市归为一组。]]
]


除了包含两两距离的 #raw("ukraine_dists"); 之外，我们上面加载的 RData 文件还包含带有经度和纬度的数据框 #raw("ukraine_coords");，稍后我们将把它作为真值使用。给定这些距离，多维缩放（MDS）可以提供各城市相对位置的“地图”。我们不可能在二维平面上安排这些城市的位置，使其欧氏距离精确地再现给定的距离矩阵：这些城市位于地球的弯曲表面上，而不是在一个平面上。尽管如此，我们仍然可以期望找到一个能很好地表示这些数据的二维嵌入。对于生物数据，我们的二维嵌入很可能远没有这么清晰。我们用如下方式调用该函数：


```r
ukraine_mds = cmdscale(ukraine_dists, eig = TRUE)
```


我们编写一个函数，在本章中会多次复用它，用于根据 #raw("cmdscale"); 函数的调用结果绘制碎石图：


```r
library("dplyr")
library("ggplot2")
plotscree = function(x, m = length(x$eig)) {
  ggplot(tibble(eig = x$eig[seq_len(m)], k = seq_along(eig)),
    aes(x = k, y = eig)) + theme_minimal() +
    scale_x_discrete("k", limits = as.factor(seq_len(m))) + 
    geom_bar(stat = "identity", width = 0.5, fill = "#ffd700", col = "#0057b7")
}
```


```r
plotscree(ukraine_mds, m = 4)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-plotscreeeig-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.2　前四个特征值的碎石图。前两个特征值之后出现了明显的下降，这表明数据可以由二维嵌入很好地描述。]]
]


#callout("warning", [问题 9.1])[
查看 #raw("cmdscale"); 函数输出的全部特征值：你注意到了什么？

]


#callout("note", [解答])[
如果你执行：


```r
ukraine_mds$eig |> signif(3)
```


```
 [1]  3.91e+06  1.08e+06  3.42e+02  4.84e-01  2.13e-01  3.83e-05  5.90e-06
 [8]  5.83e-07  8.79e-08  4.95e-08  7.70e-10  2.41e-10  1.82e-10  1.64e-10
[15]  9.17e-11  5.76e-11 -3.66e-11 -4.63e-11 -6.30e-11 -6.86e-11 -1.36e-10
[22] -1.44e-10 -1.78e-10 -3.75e-10 -4.24e-10 -2.35e-09 -1.52e-08 -9.60e-05
[29] -2.51e-04 -1.41e-02 -1.19e-01 -3.58e+02 -8.85e+02
```


```r
plotscree(ukraine_mds)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-plotscreeeigall-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.3　所有特征值的碎石图。]]
]


你会注意到，与 PCA 不同的是，其中存在一些负特征值。这是由 #raw("cmdscale"); 的工作方式所致。

]


#raw("cmdscale"); 函数的主要输出是二维嵌入的坐标，我们在图 9.4 中将其展示出来（我们将在下一节讨论该算法的工作原理）。


```r
ukraine_mds_df = tibble(
  PCo1 = ukraine_mds$points[, 1],
  PCo2 = ukraine_mds$points[, 2],
  labs = rownames(ukraine_mds$points)
)
library("ggrepel")
g = ggplot(ukraine_mds_df, aes(x = PCo1, y = PCo2, label = labs)) +
  geom_point() + geom_text_repel(col = "#0057b7") + coord_fixed() 
g
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ukrainemds1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.4　基于距离的 MDS 地图。]]
]


请注意，虽然相对位置是正确的，但地图的朝向不合常规：克里米亚位于顶部。这是从距离重建平面嵌入的方法中常见的现象。由于点与点之间的距离在旋转和反射（坐标轴翻转）下保持不变，因此任何一个解与通过旋转或反射与之相关联的其他解一样好。像 #raw("cmdscale"); 这样的函数会从中选取一个同样最优的解，而具体选择哪一个可能取决于数据的细微细节或所使用的计算平台。在这里，我们可以通过反转 $y$ 轴的符号，将结果变换为更符合惯例的朝向。我们在图 9.5 中重新绘制了地图，并将其与 #raw("ukraine_coords"); 数据框中的真实经纬度进行比较（图 9.6）。


```r
g + mutate(ukraine_mds_df, PCo1 = PCo1, PCo2 = -PCo2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ukrainemds2-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.5　与图 9.4 相同，但 y 轴已翻转。]]
]


```r
data("ukraine_coords", package = "MSMB")
print.data.frame(ukraine_coords[1:4,  c("city", "lat", "lon")])
```


```
        city      lat      lon
1       Kyiv 50.45003 30.52414
2      Odesa 46.48430 30.73229
3 Sevastopol 44.60544 33.52208
4  Chernihiv 51.49410 31.29433
```


```r
ggplot(ukraine_coords, aes(x = lon, y = lat, label = city)) +
  geom_point() + geom_text_repel(col = "#0057b7")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ukrainecoord1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.6　真实的纬度和经度，取自 #raw("ukraine_coords"); 数据框。]]
]


#callout("warning", [问题 9.2])[
我们在图 9.6 的右图中绘制经度和纬度时没有注意纵横比。这幅图的正确纵横比应该是多少？

]


#callout("note", [解答])[
经度变化 1 度所对应的距离与纬度变化 1 度所对应的距离之间没有简单的关系，因此这个选择并不容易。即使在我们地球是球形且半径为 6371 km 的简化假设下，情况也很复杂：纬度上的 1 度始终对应 111 km 的距离（$6371 times 2 pi \/ 360$），赤道上的经度 1 度也是如此。然而，当你离开赤道时，经度 1 度所对应的距离会越来越短（在两极则完全不对应任何距离）。从实用角度出发，对于如图 9.6 这样的显示，我们可以选择一个介于最北点和最南点之间某个中间值的纵横比，比如说，取 48 度的余弦值。

]


#callout("warning", [问题 9.3])[
在图 9.6 中添加国界线以及河流等地理要素。

]


#callout("note", [解答])[
下面的代码提供了一个起点，它将国界线作为多边形添加进来（图 9.7）。


```r
library("maps")
ua_borders = dplyr::filter(map_data("world"), region == "Ukraine")
ggplot(ukraine_coords, aes(x = lon, y = lat)) + 
  geom_polygon(data = ua_borders, aes(x = long, y = lat, group = subregion), fill = "#ffd700", color = "#0057b7") +
  geom_point() + 
  geom_text_repel(aes(label = city)) +
  coord_fixed(1/cos(48/180*pi))
```


R 中有大量#link("https://cran.r-project.org/web/views/Spatial.html")[可用于地理空间数据的额外基础设施];，包括矢量数据和栅格数据类型。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ukrainewithborders-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.7　图 9.6 中添加了国界线。]]
]


#strong[注：];MDS 产生的输出与 PCA 类似，但数据只有一个“维度”（即样本点）。不存在“对偶”维度，没有双标图，也没有载荷向量。这在解释图形时是一个缺点。仔细考察处于极端位置的点及其差异，可以帮助解释。


=== 9.2.1　该方法是如何工作的？


让我们看看，如果我们真的是从坐标已知的点出发，会发生什么#footnote[这里我们稍微有点“滥用”：把城市的经度和纬度当作笛卡尔坐标来使用，而忽略了地球表面的弯曲。读者可在互联网上查阅有关 Haversine 公式的信息。];。我们将这些坐标放入一个矩阵的两列中，该矩阵的行数与点的数目相同。接着，我们根据这些坐标计算各点之间的距离。要从坐标 $X$ 得到距离，我们写作


$
d_(i \, j)^2 = ( x_i^1 - x_j^1 )^2 + dots.h + ( x_i^p - x_j^p )^2 .
$



我们将把平方距离矩阵在 R 中记为 #raw("DdotD");，在正文中记为 $D bullet D$。我们希望找到一些点，使它们的距离平方尽可能接近观测到的 $D bullet D$。#footnote[这里我们稍微有点“滥用”：把城市的经度和纬度当作笛卡尔坐标来使用，而忽略了它们其实是类球面上的曲线坐标这一事实。];


#aside-note[这与 $D D$ 或 $D^2$ 不同，它们是 $D$ 与其自身作矩阵乘法的结果。]


```r
X = with(ukraine_coords, cbind(lon, lat * cos(48)))
DdotD = as.matrix(dist(X)^2)
```


相对距离不依赖于数据的原点。我们使用中心化矩阵 $H$ 对数据进行中心化，该矩阵定义为 $H = I - 1 / n upright(bold(11))^t$。让我们用下面的方式检验 $H$ 的#emph[中心化];性质：


```r
n = nrow(X)
H = diag(rep(1,n))-(1/n) * matrix(1, nrow = n, ncol = n)
Xc = sweep(X,2,apply(X,2,mean))
Xc[1:2, ]
```


```
            lon          
[1,] -1.1722946 -1.184705
[2,] -0.9641429  1.353935
```


```r
HX = H %*% X
HX[1:2, ]
```


```
            lon          
[1,] -1.1722946 -1.184705
[2,] -0.9641429  1.353935
```


```r
apply(HX, 2, mean)
```


```
          lon               
-1.530923e-15  2.016353e-16 
```


#callout("warning", [问题 9.4])[
将中心化矩阵同时左乘和右乘到 #raw("DdotD"); 上，所得矩阵记为 #raw("B0");。考虑由 $H X$ 矩阵给出的以原点为中心的点，并计算其叉积，我们称之为 #raw("B2");。要对 #raw("B0"); 做什么才能使它等于 #raw("B2");？

]


#callout("note", [解答])[
```r
B0 = H  %*% DdotD %*% H
B2 = HX %*% t(HX)
B2[1:3, 1:3] / B0[1:3, 1:3]
```


```
     [,1] [,2] [,3]
[1,] -0.5 -0.5 -0.5
[2,] -0.5 -0.5 -0.5
[3,] -0.5 -0.5 -0.5
```


```r
max(abs(-0.5 * B0 - B2))
```


```
[1] 9.237056e-14
```

]


因此，给定行间平方距离（$D bullet D$）以及中心化矩阵 $B = ( H X ) ( H X )^t$ 的叉积，我们已经证明了：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
- 1 / 2 H ( D bullet D ) H = B
$, text(size: 9pt)[(9.1)])]



这一关系总是成立，我们利用它来逆向构造一个满足式 9.1 的 $X$：即从给定的 $D bullet D$ 出发。


==== 利用奇异向量从 $D bullet D$ 得到 $X$。


我们可以从矩阵 $D bullet D$ 反向得到 $X$，方法是对式 9.1 中定义的 $B$ 做特征分解。这也使我们能够为 $X$ 矩阵选择所需的坐标数（即列数）。这与主成分分析（PCA）提供最优秩 $r$ 近似的方式非常相似。#linebreak(); #strong[注];：与 PCA 一样，我们可以利用 $H X$ 的奇异值分解（或 $H X ( H X )^t$ 的特征分解）将其写为：


$
H X^(( r )) = U S^(( r )) V^t \, quad upright("其中 ") S^(( r )) upright(" 是由前 ") r upright(" 个奇异值构成的对角矩阵") \,
$



这给出了在维度为 $r$ 的欧氏空间中最优的近似表示。该算法给出的点的坐标，其距离与 $D$ 矩阵所提供的距离近似相同。


#aside-note[$S^(( r )) = mat(delim: "(", s_1, 0, 0, 0, . . .; 0, s_2, 0, 0, . . .; 0, 0, . . ., . . ., . . .; 0, 0, . . ., s_r, . . .; . . ., . . ., . . ., 0, 0; #none)$]


#aside-note[该方法通常称为主坐标分析（Principal Coordinates Analysis，PCoA），这一名称强调了它与 PCA 的联系。]


==== 经典 MDS 算法。


总结一下，给定一个由点间平方距离组成的 $n times n$ 矩阵 $D bullet D$，我们可以通过以下运算求得这些点及其坐标 $tilde(X)$：


+ 对点间平方距离矩阵做双重中心化，并乘以 $- 1 / 2$：#linebreak(); $B = - 1 / 2 H D bullet D H$。
+ 对 $B$ 做对角化：$quad B = U Lambda U^t$。
+ 提取 $tilde(X)$：$quad tilde(X) = U Lambda^(1 \/ 2)$。


==== 寻找合适的潜在维度。


举个例子，我们来看这样一些对象：我们有它们的相似性（作为距离的替代量），但它们并不存在天然的潜在欧几里得空间。


在 20 世纪 50 年代的一项心理学实验中，#raw("Ekman ( 1954 )"); 让 31 名受试者对 14 种不同颜色之间的相似性进行排序。他的目的是理解颜色知觉背后的维度结构。相似性（混淆）矩阵被缩放到 0 与 1 之间，经常被混淆的颜色其相似度接近 1。我们用 1 减去这些值，把数据转换成相异性：


```r
ekm = read.table("../data/ekman.txt", header=TRUE)
rownames(ekm) = colnames(ekm)
disekm = 1 - ekm - diag(1, ncol(ekm))
disekm[1:5, 1:5]
```


```
     w434 w445 w465 w472 w490
w434 0.00 0.14 0.58 0.58 0.82
w445 0.14 0.00 0.50 0.56 0.78
w465 0.58 0.50 0.00 0.19 0.53
w472 0.58 0.56 0.19 0.00 0.46
w490 0.82 0.78 0.53 0.46 0.00
```


```r
disekm = as.dist(disekm)
```


我们计算 MDS 坐标和特征值，并把特征值汇总成图 9.8 所示的碎石图：


```r
mdsekm = cmdscale(disekm, eig = TRUE)
plotscree(mdsekm)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ekmanMDSeig-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.8　碎石图表明，这一现象基本上是二维的。]]
]


我们用前两个主坐标绘制各种颜色，如下所示：


```r
dfekm = mdsekm$points[, 1:2] |>
  `colnames<-`(paste0("MDS", 1:2)) |>
  as_tibble() |>
  mutate(
    name = rownames(ekm),
    rgb = photobiology::w_length2rgb(as.numeric(sub("w", "", name))))
ggplot(dfekm, aes(x = MDS1, y = MDS2)) +
  geom_point(col = dfekm$rgb, size = 4) +
  geom_text_repel(aes(label = name)) + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ekmanMDS-1-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.9　散点在前两个维度上的排布呈马蹄形。标签和颜色表明，这条拱形与波长相对应。]]
]


图 9.9 展示了新坐标下的 Ekman 数据。其中有一个引人注目、亟待解释的模式。数据点呈现的这种马蹄形或拱形结构往往预示着数据中存在某种潜在的顺序排列或梯度 #raw("( Diaconis et al. 2008 )");。我们将在 9.5 节再来讨论这一现象。


=== 9.2.2　MDS 的稳健版本


多维缩放的目标是最小化 $D bullet D$ 所给出的平方距离与新坐标下各点之间平方距离的差异。遗憾的是，这一目标函数往往对离群值很敏感：仅一个与其他所有点距离都很远的数据点，就可能主导并因此使整个分析发生偏斜。通常我们希望使用更稳健的方法，实现途径之一是不考虑距离的具体数值，只要求原始距离与新距离的相对排序尽可能相似。这种基于秩的方法是稳健的：它对离群值的敏感性降低了。


#aside-note[#strong[稳健性：];如果一个方法不会受到少数离群值的过大影响，我们就称它是稳健的。例如，对于一组 $n$ 个数，即使把其中 20 个数改成任意大的值，中位数也不会有太大变化；要想大幅移动中位数，必须改动超过一半的数。相比之下，只需改动其中一个数，就能让均值发生很大变化。我们说中位数的#emph[崩溃点];是 1/2，而均值的崩溃点仅为 $1 \/ n$。均值和中位数都是分布#emph[位置];的估计量（即这些数的“典型”值是多少），但中位数更为稳健。中位数基于秩；更一般地说，基于秩的方法往往比基于实际数值的方法更稳健。许多非参数检验都基于把数据约化成秩。]


我们将使用 Ekman 数据来说明，当我们对测量的“尺度”不太确定时，稳健方法是多么有用。稳健排序方法称为非度量多维标度分析（简称 NMDS），它只试图把点嵌入到一个新空间中，使得新地图中重构距离的#strong[顺序];与原始距离矩阵的排序一致。


非度量 MDS 寻找对矩阵 $d$ 中给定相异度的一个变换 $f$，以及低维空间（#emph[即地图];）中的一组坐标，使得新地图中的距离满足 $tilde(d)$ 和 $f ( d ) approx tilde(d)$。近似的质量可以用标准化残差平方和（stress，应力）函数来度量：


$
upright("应力")^2 = frac(sum ( f ( d ) - tilde(d) )^2, sum d^2) .
$



NMDS 不是顺序性的，也就是说我们必须在一开始就指定底层维度数，然后运行优化，按照该维度数最大化距离的重构效果。它没有 PCA 那种由各个轴解释的变异百分比的概念。不过，我们可以通过让程序依次运行所有 $k$ 的取值（$k = 1 \, 2 \, 3 \, . . .$），观察 stress 如何下降，来绘制一个类似碎石图（screeplot）的图。下面是一个考察这些逐次近似及其拟合优度的例子。与聚类诊断的情形一样，我们取 stress 出现陡降#strong[之后];的轴数。


由于每次计算 NMDS 结果都需要一次新的优化，而该优化既是随机的又依赖于 $k$ 的取值，因此我们采用与第 4 章聚类中类似的做法。我们对 $k$ 的四个可能取值，分别将 #raw("metaMDS"); 函数执行，比如说，100 次，并记录 stress 值。


```r
library("vegan")
nmds.stress = function(x, sim = 100, kmax = 4) {
  sapply(seq_len(kmax), function(k)
    replicate(sim, metaMDS(x, k = k, autotransform = FALSE)$stress))
}
stress = nmds.stress(disekm, sim = 100)
dim(stress)
```


我们来看结果的箱线图。这可以作为选择 $k$ 的一个有用的诊断图（图 9.10）。


```r
dfstr = reshape2::melt(stress, varnames = c("replicate","dimensions"))
ggplot(dfstr, aes(y = value, x = dimensions, group = dimensions)) +
  geom_boxplot()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-NMDSscreeplot-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.10　在每个维度上运行了多次重复，以评估 stress 的稳定性。我们看到，当维度为 2 或更多时，stress 急剧下降，这表明二维解在这里是合适的。]]
]


我们还可以比较距离及其近似值，例如使用所谓的 Shepard 图来考察 $k = 2$，计算方法如下：


```r
nmdsk2 = metaMDS(disekm, k = 2, autotransform = FALSE)
stressplot(nmdsk2, pch = 20)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-Shepardsplot-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.11　Shepard 图将原始距离或相异度（横轴）与重构距离进行比较，这里是针对 $k = 2$ 的情形（纵轴）。]]
]


图 9.11 的 Shepard 图和图 9.10 的碎石图都指向 Ekman 颜色混淆研究的二维解。让我们比较两个不同 MDS 程序的输出：经典的度量最小二乘近似与非度量秩近似方法。图 9.12 的右图是非度量秩近似的结果，左图与图 9.9 相同。两种情形下的投影几乎完全一致。对于这份数据，使用欧氏多维标度方法还是非度量多维标度方法几乎没有差别。


```r
nmdsk2$points[, 1:2] |> 
  `colnames<-`(paste0("NmMDS", 1:2)) |>
  as_tibble() |> 
  bind_cols(dplyr::select(dfekm, rgb, name)) |>
  ggplot(aes(x = NmMDS1, y = NmMDS2)) +
    geom_point(col = dfekm$rgb, size = 4) +
    geom_text_repel(aes(label = name))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-ekmannonMDS-1-1.png", height: 6cm),
    image("../figures/ch09/fig-ekmannonMDS-1-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.12　(a) 经典多维标度分析（与图 9.9 相同）与 (b) 非度量版本的输出比较。]]
]


== 9.3　连续或补充信息


在第 3 章中，我们介绍了 R 的 #emph[data.frame]; 类，它使我们能够组合不同类型的数据：分类因子、文本和连续值。数据框的每一行对应一个对象或一条记录，而各列则是不同的变量或特征。


关于样本批次、测量日期、不同实验方案等的额外信息通常被称为#emph[元数据];（metadata）；如果这暗示元数据在某种程度上不那么重要，那么这个名称就有些名不副实。这类信息是#emph[真实数据];，需要整合到分析中。我们通常将其存储在 #emph[data.frame]; 或类似的 R 类中，并与主要的实验测定数据紧密关联。


=== 9.3.1　数据中已知的批次


这里我们展示一个由 #raw("Holmes et al. ( 2011 )"); 完成的分析示例，数据来自 #emph[Phylochip]; #raw("( Brodie et al. 2006 )"); 微阵列上的细菌丰度数据。该实验旨在检测一组健康大鼠与一组患有肠易激综合征#raw("( Nelson et al. 2010 )");的大鼠之间的差异。这个例子展示了干扰性的批次效应在实验数据分析中变得显而易见的一种情形。它说明了一个事实：数据分析的最佳实践是循序渐进的，最好在数据收集过程中就进行分析，以便#emph[在问题出现时];及时调整实验设计中的严重缺陷，而不是等到事后#emph[再亡羊补牢];#footnote[Fisher 的术语，见第 13 章。];。


当这个项目的数据收集开始时，第 1 天和第 2 天的数据送达了，我们绘制了图 9.14 中的图形。图中显示出明显的#emph[日期];效应。在探究这一效应的来源时，我们发现第 1 天和第 2 天的实验方案和芯片都不同。这导致了变异来源的不确定性，我们称之为效应的#strong[混杂];（confounding）。


我们加载本节要用的数据和软件包：


```r
IBDchip = readRDS("../data/vsn28Exprd.rds")
library("ade4")
library("factoextra")
library("sva")
```


#callout("warning", [问题 9.5])[
#raw("IBDchip"); 是什么类？查看矩阵的最后一行，你注意到了什么？

]


#callout("note", [解答])[
```r
class(IBDchip)
```


```
[1] "matrix" "array" 
```


```r
dim(IBDchip)
```


```
[1] 8635   28
```


```r
tail(IBDchip[,1:3])
```


```
                                 20CF     20DF     20MF
bm-026.1.sig_st              7.299308 7.275802 7.383103
bm-125.1.sig_st              8.538857 8.998562 9.296096
bru.tab.d.HIII.Con32.sig_st  6.802736 6.777566 6.859950
bru.tab.d.HIII.Con323.sig_st 6.463604 6.501139 6.611851
bru.tab.d.HIII.Con5.sig_st   5.739235 5.666060 5.831079
day                          2.000000 2.000000 2.000000
```


```r
table(IBDchip[nrow(IBDchip), ])
```


```

 1  2  3 
 8 16  4 
```

]


数据是在 28 个样本上测得的 8634 个分类单元的标准化丰度测量值。我们使用秩阈值变换，给丰度最高的 3000 个分类单元赋予从 3000 到 1 的分数，其余（低丰度的）分类单元的分数均为 1。我们还将正式的实验测定数据与（位置不太合理的）日期变量分开，后者应被视为一个因子#footnote[下面我们将展示如何把这些数据整理成 Bioconductor 的 #raw("SummarizedExperiment");，这是存储此类数据的一种合理得多的方式。];：


```r
assayIBD = IBDchip[-nrow(IBDchip), ]
day      = factor(IBDchip[nrow(IBDchip), ])
```


我们不使用经过某种标准化的连续数据，而是采用稳健的分析方法，用秩来替换原始数值。较低的值被视为并列，编码为一个阈值，该阈值的选择反映了预期存在的分类单元数量：


```r
rankthreshPCA = function(x, threshold = 3000) {
  ranksM = apply(x, 2, rank)
  ranksM[ranksM < threshold] = threshold
  ranksM = threshold - ranksM
  dudi.pca(t(ranksM), scannf = FALSE, nf = 2)
}
pcaDay12 = rankthreshPCA(assayIBD[, day != 3])
fviz_eig(pcaDay12, bar_width = 0.6) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-screepc12-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.13　碎石图告诉我们，这些样本可以有效地用二维嵌入来表示。]]
]


```r
day12 = day[ day!=3 ]
rtPCA1 = fviz(pcaDay12, element = "ind", axes = c(1, 2), geom = c("point", "text"),
  habillage = day12, repel = TRUE, palette = "Dark2",
  addEllipses = TRUE, ellipse.type = "convex") + ggtitle("") +
  coord_fixed()
rtPCA1
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-rankthreshPCA-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.14　我们用颜色来区分不同的日期，同时也保留了样本标签。我们还为每一天添加了凸包。组均值用较大的符号（圆形、三角形或方形）来标识。]]
]


#callout("warning", [问题 9.6])[
为什么我们要为秩设置一个阈值？

]


#callout("note", [解答])[
低丰度（处于噪声水平）出现在那些实际并不存在的物种上，而这类物种占了一半以上。这些观测值的秩很容易在没有任何实质原因的情况下出现大幅跳动。因此，我们为低丰度值制造了大量的并列秩。

]


图 9.14 表明，样本按照采样日期自然地分成了两个不同的组。发现这一效应后，我们深入探究了可能解释这些不同聚类的差异。实验中使用了两种不同的方案（第 1 天用方案 1，第 2 天用方案 2），#emph[而且];不巧的是，这两天所用的芯片还来自两个不同的来源（第 1 天用芯片 1，第 2 天用芯片 2）。


为了拆解这一混杂效应，不得不收集第三组数据（共四个样本）。第 3 天将芯片 2 与方案 2 搭配使用。图 9.15 展示了由以下代码生成的、包含全部样本的新 PCA 图：


```r
pcaDay123 = rankthreshPCA(assayIBD)
fviz(pcaDay123, element = "ind", axes = c(1, 2), geom = c("point", "text"),
  habillage = day, repel = TRUE, palette = "Dark2",
  addEllipses = TRUE, ellipse.type = "convex") + 
  ggtitle("") + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-Threesetspca123-1.png", height: 6cm),
    image("../figures/ch09/fig-Threesetspca123-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.15　将三天的分析与前两天的分析进行比较时，我们注意到第二轴上坐标的符号发生了反转：这并没有生物学上的意义。重要的发现是，第 3 组与第 1 组高度重叠，这表明正是第 2 天的方案改变造成了这种变异。]]
]


#callout("warning", [问题 9.7])[
在什么情况下，更适合使用下面的代码在组均值周围绘制置信椭圆？


```r
fviz_pca_ind(pcaDay123, habillage = day, labelsize = 3,
  palette = "Dark2", addEllipses = TRUE, ellipse.level = 0.69)
```

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-screepc123-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.16　3 组情形下的特征值碎石图与图 9.13 所示的两组情形极为相似。]]
]


通过这一可视化，我们得以发现原始实验设计中的一个缺陷。图中以绿色和棕色显示的前两批，就 IBS 大鼠与健康大鼠而言都是平衡的，但它们在变异水平和整体多元坐标上却表现出很大差异。实际上，这里存在两个#strong[混杂];的效应：这两天的芯片和实验方案都不相同。我们不得不在第 3 天进行第三批实验（以紫色表示），该批实验使用了第 1 天的方案和第 2 天的芯片。第三组与第 1 批完全重叠，这说明是实验方案的改变导致了这种变异。


=== 9.3.2　去除批次效应


将 #raw("assayIBD"); 的连续型测量数据与作为因子的#strong[补充];批次编号相结合，PCA 图为我们提供了一个极为宝贵的探索工具。这是#strong[补充点];#footnote[之所以称为补充点，是因为这些新的观测点并未参与矩阵分解。];应用的一个很好的例子。均值重心点是通过取三组中各组的组均值创建的，作为图上的额外标记。


我们可以通过减去组均值来重新对齐这三组，使所有批次都以原点为中心。一种稍微更有效的方法是使用 #strong[#link("https://bioconductor.org/packages/sva/")[sva];]; 包中提供的 #raw("ComBat"); 函数。该函数采用一种类似但更为精细的方法（经验贝叶斯混合模型方法 #raw("( Leek et al. 2010 )");）。我们可以通过重新做稳健 PCA 来观察它对数据的效果（结果见图 9.17）：


```r
model0 = model.matrix(~1, day)
combatIBD = ComBat(dat = assayIBD, batch = day, mod = model0)
pcaDayBatRM = rankthreshPCA(combatIBD)
fviz(pcaDayBatRM, element = "ind", geom = c("point", "text"),
  habillage = day, repel=TRUE, palette = "Dark2", addEllipses = TRUE,
  ellipse.type = "convex", axes =c(1,2)) + coord_fixed() + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-CombatIBD-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.17　去除批次效应后修改的数据显示，三个批次组高度重叠，并且几乎以原点为中心。]]
]


=== 9.3.3　混合数据与 Bioconductor 容器


将批次和处理信息组合到一个复合对象的各个组成部分中，更合理的做法是使用 #emph[SummarizedExperiment]; 类。它为测定数据（assay）提供了专门的#emph[槽（slot）];，其中行代表感兴趣的特征（如基因、转录本、外显子等），列代表样本。关于特征的补充信息可以存储在一个 #emph[DataFrame]; 对象中，通过函数 #raw("rowData"); 访问。#emph[DataFrame]; 的每一行对应 #emph[SummarizedExperiment]; 对象中相应行的特征信息。


这里我们将 day 和 treatment 两个协变量插入 #raw("colData"); 对象，并将其与测定数据组合成一个新的 #emph[SummarizedExperiment]; 对象。


```r
library("SummarizedExperiment")
treatment  = factor(ifelse(grepl("Cntr|^C", colnames(IBDchip)), "CTL", "IBS"))
sampledata = DataFrame(day = day, treatment = treatment)
chipse = SummarizedExperiment(assays  = list(abundance = assayIBD),
                              colData = sampledata)
```


这是将所有相关数据保存在一起的最佳方式，还能让你在快速筛选数据的同时保持所有信息正确对齐。


#callout("warning", [问题 9.8])[
选取第 2 天创建的样本子集，构建一个新的 #emph[SummarizedExperiment]; 对象。

]


#callout("note", [解答])[
```r
chipse[, day == 2]
```


```
class: SummarizedExperiment 
dim: 8634 16 
metadata(0):
assays(1): abundance
rownames(8634): 01010101000000.2104_gPM_GC 01010101000000.2141_gPM_GC
  ... bru.tab.d.HIII.Con323.sig_st bru.tab.d.HIII.Con5.sig_st
rowData names(0):
colnames(16): 20CF 20DF ... IBSM IBSP
colData names(2): day treatment
```

]


#emph[DataFrame]; 的各列代表目标特征的不同属性，例如基因或转录本 ID 等。下面是一个来自单细胞实验的混合数据容器的例子（更多细节参见 #raw("Perraudeau et al. ( 2017 )"); 中的 Bioconductor 工作流程）。


```r
corese = readRDS("../data/normse.rds")
norm = assays(corese)$normalizedValues
```


按照工作流程规定的预处理和标准化步骤之后，我们保留了在 747 个细胞上测得的变异程度最高的 1000 个基因。


#callout("warning", [问题 9.9])[
这些细胞分属多少个不同的批次？

]


#callout("note", [解答])[
```r
length(unique(colData(corese)$Batch))
```


```
[1] 18
```

]


我们可以对标准化后的数值做主成分分析（PCA），并通过图形检查批次效应是否已被去除：


```r
respca = dudi.pca(t(norm), nf = 3, scannf = FALSE)
plotscree(respca, 15)
PCS = respca$li[, 1:3]
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-screeplotnorm-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.18　标准化数据 PCA 的碎石图。]]
]


由于图 9.18 的碎石图表明第 2 轴和第 3 轴不可忽略，我们将使用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包绘制三维图。我们使用以下交互式代码：


```r
library("rgl")
```


```
In chunk 'screeplotnorm-2': Warning in rgl.init(initValue, onlyNULL): RGL: unable to open X11 display
```


```
In chunk 'screeplotnorm-2': Warning: 'rgl.init' failed, will use the null device.See '?rgl.useNULL' for ways to avoid this warning.
```


```r
batch = colData(corese)$Batch
plot3d(PCS,aspect=sqrt(c(84,24,20)),col=col_clus[batch])
plot3d(PCS,aspect=sqrt(c(84,24,20)),
col = col_clus[as.character(publishedClusters)])
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/plotnormpcabatch1.png", width: 100%),
    image("../figures/ch09/plotnormpclust1.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.19　三维 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 图的二维截图。(a) 中的点按批次编号着色，(b) 中的点按原始聚类结果着色。可以看到批次效应已被有效去除，且细胞呈现出原始的聚类结构。]]
]


#strong[注意：];当然，书籍这一媒介在此有所局限，因为我们展示的只是两幅静态投影图，无法体现使用 #raw("plot3d"); 函数查看交互式动态图时所呈现的立体效果。我们鼓励读者对这些交互式包以及其他类似工具进行充分的实验，它们能提供对数据直观得多的体验。


== 9.4　列联表的对应分析


=== 9.4.1　交叉制表与列联表


在生物学场景中，分类数据随处可见：序列状态（CpG/非CpG）、表型、分类单元等常常像第 2 章中那样被编码为因子。对两个这样的变量做交叉列表，就得到一个#strong[列联表];（contingency table）；也就是统计两种表型共同出现次数的结果（性别与色盲就是一个这样的例子）。我们看到，第一步是考察这两个分类变量是否相互独立；衡量独立性的标准统计量是#strong[卡方距离];（chisquare distance）。这个量将取代我们在连续型测量中所用的方差。


表的行与列具有相同的“地位”，而且我们并不处于监督学习/回归类型的设定中。我们不会看到样本/变量的划分；因此行与列将具有相同的地位，我们会同时对行和列进行“中心化”。这种对称性也会体现在我们对#strong[双标图];（biplots）的使用中，两个维度会出现在同一张图上。


#table(
  columns: 5,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[患者]], [#strong[Mut1]], [#strong[Mut2]], [#strong[Mut3]], [#strong[...]]),
  [AHX112], [0], [0], [0], [],
  [AHX717], [1], [0], [1], [],
  [AHX543], [1], [0], [0], [],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 9.1　三名患者的 HIV 突变指示变量（0/1）。]]


==== 将数据转换为表格形式。


如果数据是以长列表的形式收集的，每个受试者（或样本）都关联着其分类变量的各个水平，那么我们可能需要把它们转换成列联表。这里有一个例子。表 9.1 中，HIV 突变被列成指示（0/1）二值变量。这些数据随后被转换成#strong[突变共现矩阵];（mutation co-occurrence matrix），如表 9.2 所示。


#table(
  columns: 5,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[患者]], [#strong[Mut1]], [#strong[Mut2]], [#strong[Mut3]], [#strong[...]]),
  [Mut1], [853], [29], [10], [],
  [Mut2], [29], [853], [52], [],
  [Mut3], [10], [52], [853], [],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 9.2　由表 9.1 转换得到的 HIV 突变共现矩阵。]]


#callout("warning", [问题 9.10])[
这种交叉表丢失了哪些信息？#linebreak(); 什么时候这会带来影响？

]


下面是来自 HIV 数据库#raw("( Rhee et al. 2003 )");的一些共现数据。其中一些突变有共同出现的倾向。


#callout("warning", [问题 9.11])[
检验各突变相互独立的假设。

]


在详细解释对应分析的原理之前，我们先来看看众多对应分析函数之一的输出结果。我们使用 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 包中的 #raw("dudi.coa"); 将突变绘制在一个低维投影中；其步骤与我们做主成分分析时相同。


```r
cooc = read.delim2("../data/coccurHIV.txt", header = TRUE, sep = ",")
cooc[1:4, 1:11]
```


```
    X4S X6D X6K X11R X20R X21I X35I X35L X35M X35T X39A
4S    0  28   8    0   99    0   22    5   15    3   45
6D   26   0   0   34  131    0  108    4   30   13   84
6K    7   0   0    6   45    0    5   13   38   35   12
11R   0  35   7    0  127   12   60   17   15    6   42
```


```r
HIVca = dudi.coa(cooc, nf = 4, scannf = FALSE)
fviz_eig(HIVca, geom = "bar", bar_width = 0.6) + ggtitle("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-HIVnnrti-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.20　HIV 突变之间的依赖关系显然是一个三维现象，前三个特征值在数据中显示出清晰的信号。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/scatter3d-HIV.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.21　交互式三维绘图函数（#raw("plot3d");）输出的截图。]]
]


查看碎石图后，我们发现潜在变异的维度确定是三维的，于是我们绘制这三个维度。理想情况下，这应该用交互式三维绘图函数来完成，例如 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包提供的函数，如图 9.21 所示。


#callout("warning", [问题 9.12])[
使用 #strong[#link("https://cran.r-project.org/web/packages/car/")[car];]; 和 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 这两个包，绘制一个类似于图 9.21 的三维散点图。#linebreak(); 将 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 的 plot3d 函数在 aspect=FALSE 时得到的图与之比较。#linebreak(); 旋转这团点云时，你注意到了什么结构？

]


#callout("note", [解答])[
```r
library("rgl")
CA1=HIVca$li[,1];CA2=HIVca$li[,2];CA3=HIVca$li[,3]
plot3d(CA1,CA2,CA3,aspect=FALSE,col="purple")
```

]


```r
fviz_ca_row(HIVca,axes = c(1, 2),geom="text", col.row="purple",
  labelsize=3)+ggtitle("") + xlim(-0.55, 1.7) + ylim(-0.53,1.1) +
  theme_bw() +  coord_fixed()
```


```
In chunk 'fig-HIVca': Warning: Removed 7 rows containing missing values or values outside the scale range(`geom_text()`).
```


```r
fviz_ca_row(HIVca,axes = c(1, 3), geom="text",col.row="purple",
    labelsize=3)+ggtitle("")+ xlim(-0.55, 1.7)+ylim(-0.5,0.6) +
    theme_bw() + coord_fixed()
```


```
In chunk 'fig-HIVca': Warning: Removed 7 rows containing missing values or values outside the scale range(`geom_text()`).
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-HIVca-1.png", width: 100%),
    image("../figures/ch09/fig-HIVca-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.22　突变的两幅平面图，横轴对应于对应分析的第一特征向量，纵轴在 (a) 中为第二轴，在 (b) 中为第三轴；注意两者高度上的差异。]]
]


#callout("warning", [问题 9.13])[
给出绘制对应分析第 1 轴和第 3 轴所定义平面的代码，并保持纵轴的比例，如图 9.22 下图所示。

]


#callout("note", [解答])[
```r
fviz_ca_row(HIVca, axes=c(1, 3), geom="text", col.row="purple", labelsize=3) +
  ggtitle("") + theme_minimal() + coord_fixed()
```

]


第一个例子展示了如何以类似于主成分分析投影连续变量的方式，将一个分类变量（突变）的所有不同水平映射到平面上。接下来我们将探讨如何把这一方法扩展到两个或更多分类变量。


=== 9.4.2　发色、眼色与表型的共现


我们将考虑一个小型列联表，以便能详细跟进整个分析过程。数据是学生中发色与眼色表型共现的列联表，如表 9.3 所示。在第 2 章中，我们曾用 $chi^2$ 检验来检测可能存在的依赖关系：


```r
HairColor = HairEyeColor[,,2]
chisq.test(HairColor)
```


```

    Pearson's Chi-squared test

data:  HairColor
X-squared = 106.66, df = 9, p-value < 2.2e-16
```


#table(
  columns: 5,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[]], [#strong[棕色]], [#strong[蓝色]], [#strong[榛色]], [#strong[绿色]]),
  [黑色], [36], [9], [5], [2],
  [棕色], [66], [34], [29], [14],
  [红色], [16], [7], [7], [7],
  [金色], [4], [64], [5], [8],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 9.3　学生发色与眼色的列联表。]]


然而，仅仅指出发色与眼睛颜色之间存在#emph[非独立性];是不够的。我们需要更详细地解释这种依赖关系出现在哪里：哪种发色更常与绿眼睛同时出现？是否某些变量水平之间是独立的？事实上，我们可以使用 SVD 的一种特殊加权版本来研究对独立性的偏离。这种方法可以理解为 PCA 和 MDS 向列联表的一个简单扩展。


==== 独立性：从计算和可视化两方面入手。


我们首先计算行和与列和；利用它们构建一个假设两种表型相互独立时期望得到的表。我们把这个期望表记作 #raw("HCexp");。


```r
rowsums = as.matrix(apply(HairColor, 1, sum))
rowsums
```


```
      [,1]
Black   52
Brown  143
Red     37
Blond   81
```


```r
colsums = as.matrix(apply(HairColor, 2, sum))
t(colsums)
```


```
     Brown Blue Hazel Green
[1,]   122  114    46    31
```


```r
HCexp = rowsums %*%t (colsums) / sum(colsums)
```


接下来我们计算 $chi^2$（卡方）统计量，它是表中每个单元格的缩放残差之和：


```r
sum((HairColor  - HCexp)^2/HCexp)
```


```
[1] 106.6637
```


我们可以研究这些相对于期望表的残差，先从数值上入手，再参见图 9.23。


```r
round(t(HairColor-HCexp))
```


```
       Hair
Eye     Black Brown Red Blond
  Brown    16    10   2   -28
  Blue    -10   -18  -6    34
  Hazel    -3     8   2    -7
  Green    -3     0   3     0
```


```r
library("vcd")
mosaicplot(HairColor, shade=TRUE, las=1, type="pearson", cex.axis=0.7, main="")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-MosaicHair-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.23　对独立性偏离的可视化。此时，方框的大小与实际观测计数成比例，我们不再具有“矩形”性质。对独立性的偏离用每个方框的卡方距离来度量，并根据残差是否大且为正来着色。深蓝色表示正相关，例如蓝眼睛与金发之间的关联；红色表示负相关，例如金发与棕色眼睛的情形。]]
]


==== 数学表述。


下面把我们刚才在 R 中完成的计算用更数学化的形式表达出来。考虑一个一般的列联表 $upright(bold(N))$，它有 $I$ 行、$J$ 列，总样本量为 $n = sum_(i = 1)^I sum_(j = 1)^J n_(i j) = n_(dot.op dot.op)$。如果两个分类变量相互独立，那么每个单元格的频数应近似等于


$
n_(i j) = n_(i dot.op) / n n_(dot.op j) / n times n
$



也可以写作：


$
upright(bold(N)) = upright(bold(c)) r' times n \, #h(2em) upright("其中 ") c = 1 / n upright(bold(N)) bb(1)_m #h(0em) upright(" 且 ") #h(0em) r' = 1 / n upright(bold(N))' bb(1)_p
$



偏离独立性的程度由 $chi^2$ 统计量来度量


$
cal(X)^2 = sum_(i,j) frac((n_(i j) - frac(n_(i dot), n) frac(n_(dot j), n) n)^2, frac(n_(i dot) n_(dot j), n^2) n)
$



一旦我们确认两个变量不独立，就使用基于 $chi^2$ 距离的加权多维标度来将这些关联可视化。


#aside-note[#strong[对应分析函数];：#strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 中的 #raw("CCA");、#strong[#link("https://cran.r-project.org/web/packages/FactoMineR/")[FactoMineR];]; 中的 #raw("CA");、#strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 中的 #raw("ordinate");、#strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 中的 #raw("dudi.coa");。]


该方法称为#strong[对应分析（CA）];或#strong[对偶标度];，有多个 R 包实现了它。


这里我们对头发颜色和眼睛颜色做一个简单的双标图。


```r
HC = as.data.frame.matrix(HairColor)
coaHC = dudi.coa(HC,scannf=FALSE,nf=2)
round(coaHC$eig[1:3]/sum(coaHC$eig)*100)
```


```
[1] 89 10  2
```


```r
fviz_ca_biplot(coaHC, repel=TRUE, col.col="brown", col.row="purple") +
  ggtitle("") + ylim(c(-0.5,0.5))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-HCscatter-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.24　对应分析图呈现了数据与独立性假设下期望值之间卡方距离的很大一部分。第一轴显示了黑发学生与金发学生之间的对比，这一对比与棕眼和蓝眼的对立互为映照。在对应分析中，两个类别扮演着对称的角色，我们可以将蓝眼与金发在图上的接近解读为这些类别之间存在强烈的共现关系。]]
]


#callout("warning", [问题 9.14])[
对应分析的前两个轴解释了卡方统计量的百分之多少？

]


#callout("warning", [问题 9.15])[
将结果与使用 #strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 包中的 #raw("CCA"); 并为 #raw("scaling"); 参数设置合适取值所得的结果进行比较。

]


#callout("note", [解答])[
```r
library("vegan")
res.ca = vegan::cca(HairColor)
plot(res.ca, scaling=3)
```

]


==== 解读双标图


CA 具有一种特殊的重心性质：双标图所采用的标度经过选择，使得行点落在各列水平按其相应权重计算出的重心位置上。例如，Blue eyes 列点就位于 (Black, Brown, Red, Blond) 的重心处，权重与 (9, 34, 7, 64) 成正比。Blond 行点的权重非常大，这就是图 9.24 中 Blond 与 Blue 相当接近的原因。


== 9.5　寻找时间……以及其他重要梯度


我们在前面几节中学习的所有方法通常统称为#strong[排序];（ordination）方法。正如#strong[聚类];使我们能够检测并解读隐藏的因子/分类变量，排序方法使我们能够检测并解读数据中隐藏的顺序、梯度或潜在变量。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/ProustProxy.png", width: 45%))
]


生态学家长期以来一直将对应分析和主成分分析中由观测点形成的拱形解读为生态梯度 #raw("( Prentice 1977 )");。首先，我们用一个非常简单的数据集来演示这一点，并在其上进行对应分析。


#aside-note[排序或年代检测的最早例子是 #raw("Kendall ( 1969 )"); 对考古文物的研究，他利用陶器上特征的有无来断定其年代。这些所谓的排序方法至今仍然有用，例如我们在单细胞数据中追踪发育轨迹时就会用到。]


```r
load("../data/lakes.RData")
lakelike[1:3,1:8]
```


```
     plant1 plant2 plant3 plant4 plant5 plant6 plant7 plant8
loc1      6      4      0      3      0      0      0      0
loc2      4      5      5      3      4      2      0      0
loc3      3      4      7      4      5      2      1      1
```


```r
reslake=dudi.coa(lakelike,scannf=FALSE,nf=2)
round(reslake$eig[1:8]/sum(reslake$eig),2)
```


```
[1] 0.56 0.25 0.09 0.03 0.03 0.02 0.01 0.00
```


我们同时绘制行位置点（图 9.25 (a)）以及位置与植物物种的双标图，见图 9.25 (b) 的下半部分；该图由以下代码生成：


```r
fviz_ca_row(reslake,repel=TRUE)+ggtitle("")+ylim(c(-0.55,1.7))
fviz_ca_biplot(reslake,repel=TRUE)+ggtitle("")+ylim(c(-0.55,1.7))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-LakeCAr-1.png", width: 100%),
    image("../figures/ch09/fig-LakeCAr-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.25　湖边的各个位置沿一条弧线排列，如 (a) 所示。在双标图 (b) 中，通过观察离蓝色点最近的红色三角形，我们可以看出哪些植物在哪些位置最为常见。]]
]


#callout("warning", [问题 9.16])[
回看矩阵 #raw("lakes"); 呈现出来的样子，你能从它的元素中看出某种模式吗？#linebreak(); 比如说，如果这些植物是按照实际的分类群名称来排序的，又会怎样？

]


=== 9.5.1　细胞发育的动态过程


现在我们来分析一个更有趣的数据集，它由 #raw("Moignard et al. ( 2015 )"); 发表。这篇论文描述了血细胞发育的动态过程。数据是对 3,934 个具有血液和内皮潜能的细胞进行的单细胞基因表达测量，这些细胞来自胚胎第 E7.0 天至 E8.25 天之间的五个细胞群。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/CellTree.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.26　这里研究的四个细胞群代表了三个连续的状态（PS、NP、HF）以及两个可能的最终分支（4SG 和 4SFG$""^(-)$）。]]
]


回顾第 4 章的内容，我们有若干种不同的距离可用于比较这些细胞。这里，我们首先计算这 3,934 个细胞之间的 $L_2$ 距离和 $ell_1$ 距离。


```r
Moignard = readRDS("../data/Moignard.rds")
cellt = rowData(Moignard)$celltypes
colsn = c("red", "purple", "orange", "green", "blue")
blom = assay(Moignard)
dist2n.euclid = dist(blom)
dist1n.l1     = dist(blom, "manhattan")
```


对这两个距离矩阵进行经典多维标度分析可以用如下代码实现：


```r
ce1Mds = cmdscale(dist1n.l1,     k = 20, eig = TRUE)
ce2Mds = cmdscale(dist2n.euclid, k = 20, eig = TRUE)
perc1  = round(100*sum(ce1Mds$eig[1:2])/sum(ce1Mds$eig))
perc2  = round(100*sum(ce2Mds$eig[1:2])/sum(ce2Mds$eig))
```


我们来看一下潜在的维度，从图 9.27 可以看到，两个维度就能解释相当大比例的方差。


```r
plotscree(ce1Mds, m = 4)
plotscree(ce2Mds, m = 4)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-CMDSplotscree-1.png", height: 6cm),
    image("../figures/ch09/fig-CMDSplotscree-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.27　基于 $ell_1$ 距离（a）和 $L_2$ 距离（b）进行 MDS 得到的碎石图。可以看到两者的特征值极为相似，都指向一个 $2$ 维的现象。]]
]


当细胞之间使用 $ell_1$ 距离时，前两个坐标解释了 78% 的变异性；而使用 $L^2$ 距离时则为 57%。图 9.28（a）展示了对细胞间 $ell_1$ 距离做 MDS 得到的第一平面：


```r
c1mds = ce1Mds$points[, 1:2] |>
        `colnames<-`(paste0("L1_PCo", 1:2)) |>
        as_tibble()
ggplot(c1mds, aes(x = L1_PCo1, y = L1_PCo2, color = cellt)) +
  geom_point(aes(color = cellt), alpha = 0.6) +
  scale_colour_manual(values = colsn) + guides(color = "none")
c2mds = ce2Mds$points[, 1:2] |>
        `colnames<-`(paste0("L2_PCo", 1:2)) |>
        as_tibble()
ggplot(c2mds, aes(x = L2_PCo1, y = L2_PCo2, color = cellt)) +
  geom_point(aes(color = cellt), alpha = 0.6) +
   scale_colour_manual(values = colsn) + guides(color = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-CMDSplotL2-1.png", height: 6cm),
    image("../figures/ch09/fig-CMDSplotL2-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.28　按细胞类型着色（蓝色：PS，绿色：NP，黄色：HF，红色：4SG，紫色：4SFG$""^(-)$）的 Moignard 细胞数据，绘制在所创建的二维 MDS 图上。（a）使用 $ell_1$ 距离，（b）使用 L2 距离。]]
]


图 9.28（b）以同样的方式创建，展示了对 L2 距离做 MDS 得到的二维投影。


图 9.28 表明，两种距离（L1 和 L2）为 MDS 给出了相同的第一平面，对细胞所遵循的潜在梯度的呈现也非常相似。


从图 9.28 可以看出，在我们所考察的低维空间中，细胞的分布并不均匀，点的分布呈现出明显的组织结构。所有以红色表示的 4SG 型细胞形成一个拉长的聚类，与其他细胞类型的混合程度要低得多。


=== 9.5.2　局部非线性方法


多维标度分析和非度量多维标度分析的目标是尽可能精确地表示#strong[所有];距离，而相距很远的点之间的大距离会使表示结果发生偏斜。在寻找梯度或低维流形时，只对彼此靠近的点做近似往往是有益的。这就需要这样一类方法：它们力图很好地表示局部（小）距离，而不试图过于精确地逼近相距很远的点之间的距离。


近年来，这类方法取得了长足进展。利用由计算得到的点间距离构造的#strong[核];（kernel），可以降低相距很远的点的重要性。径向基核的形式为


$
1 - exp (- frac(d ( x \, y )^2, sigma^2)) \, quad upright("其中 ") sigma^2 upright(" 固定")
$



它的效果是大幅折减较大的距离。这非常有用，因为点间距离的精度通常在较小范围内更高；本章末尾的练习 9.6 中给出了此类方法的几个例子。


#callout("warning", [问题 9.17])[
为什么我们要用 1 减去指数项？#linebreak(); 当 $x$ 与 $y$ 之间的距离非常大时会发生什么？

]


==== t-SNE。


这种被广泛使用的方法为上面定义的核增加了灵活性，并允许 $sigma^2$ 参数在局部变化（有一个归一化步骤，使其平均值为一）。t-SNE 方法从高维空间中点的位置出发，在点对的集合上推导出一个概率分布，使得概率与点之间的邻近程度或相似性成正比。然后它利用这个分布在低维空间中构建数据集的一种表示。该方法并不稳健，并且具有人为地分离点簇的特性；不过，这一特性也有助于厘清复杂的情况。可以把它看作一种类似于图（或网络）布局算法的方法。这类算法会拉伸数据，以澄清非常接近（在网络中即相连）的点之间的关系，但较远（在网络中即不相连）的点之间的距离不能被解释为在图的不同区域具有相同的尺度。特别是，这些距离会依赖于局部的点密度。下面是 t-SNE 应用于细胞数据的一个输出示例：


```r
library("Rtsne")
restsne = Rtsne(blom, dims = 2, perplexity = 30, verbose = FALSE,
                max_iter = 900)
dftsne = restsne$Y[, 1:2] |>
         `colnames<-`(paste0("axis", 1:2)) |>
         as_tibble()
ggplot(dftsne,aes(x = axis1, y = axis2, color = cellt)) +
  geom_point(aes(color = cellt), alpha = 0.6) +
   scale_color_manual(values = colsn) + guides(color = "none")
restsne3 = Rtsne(blom, dims = 3, perplexity = 30, verbose = FALSE,
                 max_iter = 900)
dftsne3 = restsne3$Y[, 1:3] |>
          `colnames<-`(paste0("axis", 1:3)) |> 
          as_tibble()
ggplot(dftsne3,aes(x = axis3, y = axis2, group = cellt)) +
      geom_point(aes(color = cellt), alpha = 0.6) +
      scale_colour_manual(values = colsn) + guides(color = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-tsnecells-1.jpeg", height: 6cm),
    image("../figures/ch09/fig-tsnecells-2.jpeg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.29　这里研究的四个细胞群代表三个先后状态（PS、NP、HF）和两个可能的最终分支（4SG 和 4SFG$""^(-)$）。左图是在困惑度取 30 时为 t-SNE 选择 2 个维度得到的。下图是选择 3 个维度得到的，可以看到这第三个 t-SNE 轴在这里表示为水平轴。]]
]


在这个例子中，要想看出 MDS 与 t-SNE 之间的细微差别，确实需要使用三维绘图。


#callout("tip", [任务])[
使用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包查看三个 t-SNE 维度，并在显示中添加正确的细胞类型颜色。

]


图 9.30 展示了其中两幅三维快照，我们可以看到紫色点的聚集程度比 MDS 图中强得多。


#strong[注意：];想进一步了解 t-SNE 方法对复杂度和 $sigma$ 参数的敏感性，可以访问 #link("http://distill.pub/2016/misread-tsne")[http:\/\/distill.pub/2016/misread-tsne];，这个网站值得一读。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/tsnemoignard3scrop.png", height: 6cm),
    image("../figures/ch09/tsnemoignard3crop.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.30　Moignard 细胞数据按细胞类型着色（蓝色：PS，绿色：NP，黄色：HF，红色：4SG，紫色：4SFG$""^(-)$）后的三维 t-SNE 布局。可以看到紫色细胞（4SFG$""^(-)$）分布在点云顶部的外壳上。]]
]


#callout("warning", [问题 9.18])[
对 9.2 节中的 Ukraine 距离做二维 t-SNE 嵌入的可视化。

]


#callout("note", [解答])[
```r
ukraine_tsne = Rtsne(ukraine_dists, is_distance = TRUE, perplexity = 8)
ukraine_tsne_df = tibble(
  PCo1 = ukraine_tsne$Y[, 1],
  PCo2 = ukraine_tsne$Y[, 2],
  labs = attr(ukraine_dists, "Labels")
)
ggplot(ukraine_tsne_df, aes(x = PCo1, y = PCo2, label = labs)) +
  geom_point() + geom_text_repel(col = "#0057b7") + coord_fixed() 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ukrainetsne-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.31　基于 Ukraine 数据的 t-SNE 图。]]
]

]


还有其他一些非线性方法可用于估计相关状态空间中各点所遵循的非线性轨迹。下面举几个例子。


#strong[#link("https://cran.r-project.org/web/packages/RDRToolbox/")[RDRToolbox];]; 局部线性嵌入（#strong[LLE];）和 #strong[isomap];


#strong[#link("https://cran.r-project.org/web/packages/diffusionMap/")[diffusionMap];]; 该包将点之间的连接建模为马尔可夫核。


#strong[#link("https://cran.r-project.org/web/packages/kernlab/")[kernlab];]; 核方法


#strong[#link("https://cran.r-project.org/web/packages/LPCM-package/")[LPCM-package];]; 局部主曲线


== 9.6　多表技术


当前的研究常常试图量化不同实验条件下微生物、基因组和代谢测量值的变异。因此，对同一批生物样本进行多种检测，并探究哪些特征——例如微生物、基因或代谢物——与不同的样本条件相关联，是很常见的做法。处理这些问题有多种方法，选择哪种取决于研究的关注点。


=== 9.6.1　协变、惯性、协惯性与 RV 系数


与物理学中一样，我们把惯性定义为带“权重”的点的距离之和。这使得我们可以把列联表中计数的惯性计算为观测频数与期望频数之间距离平方的加权和（类似于卡方统计量的做法）。


#aside-note[方差—惯性的另一个推广是有用的系统发育多样性（Phylogenetic diversity）指数，即通过树计算一个分类单元子集内各分类单元之间的距离之和。其他有用的推广还包括利用标准空间统计学中图上点的变异性。]


如果我们想同时研究在相同 10 个地点测得的两个标准化变量，就要用到它们的#strong[协方差];。设 $x$ 表示标准化的 PH，$y$ 表示标准化的湿度，我们用下面的均值来度量它们的协同变化：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("cov") ( x \, y ) = upright("mean") ( x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + dots.h.c + x 10 * y 10 ) .
$, text(size: 9pt)[(9.2)])]



如果 $x$ 和 $y$ 朝同一方向协同变化，这个值就会很大。我们在第 8 章定义的相关系数在多元分析中非常有用，而多表的推广形式同样会很有用。


=== 9.6.2　Mantel 系数与距离相关性检验


Mantel 系数是最早的一类关联度量之一，如今大概也是最流行的一种，尤其是在生态学中 #raw("( Josse and Holmes 2016 )");。给定与 $X$ 和 $Y$ 相关联的两个相异度矩阵 $D^X$ 和 $D^Y$，按照 R 的 #raw("dist"); 函数的做法把这两个矩阵拉直成向量，然后计算它们的线性相关。一个典型的应用是：例如，根据 17 个不同地点的土壤化学数据计算 $D^X$，并用 $D^Y$ 表示同样这 17 个地点之间以 Jaccard 指数度量的植物出现情况的相异度。Mantel 系数在数学上定义为：


$
r_m ( X \, Y ) = frac(sum_(i eq.not j) (d_(i j)^X - macron(d)^X) (d_(i j)^Y - macron(d)^Y), sqrt((sum_(i eq.not j) (d_(i j)^X - macron(d)^X)^2) (sum_(i eq.not j) (d_(i j)^Y - macron(d)^Y)^2))) \,
$



其中 $macron(d)^X$（相应地，$macron(d)^Y$）是与 $d^X$（相应地，与 $d^Y$）相关联的相异度矩阵上三角元素（对角线以上部分）的均值。Mantel 系数与 RV 或 dCov 等其他系数的主要区别在于没有做双重中心化。由于距离矩阵内部存在依赖性，Mantel 相关的原分布及其统计显著性无法像普通相关系数那样简单地评估，而通常要通过置换检验来评估。关于其历史背景与现代应用的综述，参见 #raw("Josse and Holmes ( 2016 )");。该系数及相关检验已在多个 R 包中实现，例如 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; #raw("( Chessel et al. 2004 )");、#strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 和 #strong[#link("https://cran.r-project.org/web/packages/ecodist/")[ecodist];]; #raw("( Goslee et al. 2007 )");。


=== 9.6.3　RV 系数


要度量两个数据表（而非两个向量）之间的整体相似性，可以通过协方差的一种推广来实现，即利用数据表之间的内积得到 RV 系数。它是一个介于 0 和 1 之间的数，就像相关系数一样，只不过是针对数据表的。


$
R V ( A \, B ) = frac(T r ( A' B A B' ), sqrt(T r ( A' A )) sqrt(T r ( B' B )))
$



在 #strong[#link("https://cran.r-project.org/web/packages/MatrixCorrelation/")[MatrixCorrelation];]; 包中还有其他几种矩阵相关性的度量方法可用。


如果我们确实确定了两个矩阵之间的关联，接下来就需要找到一种方法来理解这种关联。下一节将介绍其中一种方法。


=== 9.6.4　典型相关分析（CCA）


CCA 是一种与主成分分析类似的方法，它由 Hotelling 在 20 世纪 30 年代提出，用于寻找两组连续变量 $X$ 和 $Y$ 之间的关联。其目标是找到第一组变量的一个线性投影，使其与第二组变量的一个线性投影之间的相关性最大化。


通过舍弃特定表示形式的细节（噪声），找出同一现象的两种视角之间相关的函数（协变量），有望揭示导致这种相关性的潜在隐藏却具有重要影响的因素。


我们来考虑两个矩阵：


- 即 $n times p$ 矩阵 $X$ ，以及
- 即 $n times p$ 矩阵 $Y$ .


$X$ 的 $p$ 列和 $Y$ 的 $q$ 列对应变量，而行则对应相同的 $n$ 个实验单元。我们把矩阵 $X$ 的第 $j$ 列记作 $X_j$，同样把 $Y$ 的第 $k$ 列记作 $Y_k$。不失一般性，假设 $X$ 和 $Y$ 的各列均已标准化（均值为 0、方差为 1）。


经典 CCA 假设 $p lt.eq n$ 且 $q lt.eq n$，并且矩阵 $X$ 和 $Y$ 的列秩分别为满秩 $p$ 和 $q$。下面我们把 CCA 作为一个可通过迭代算法求解的问题来介绍。CCA 的第一步是找出两个向量 $a = ( a_1 \, . . . \, a_p )^t$ 和 $b = ( b_1 \, . . . \, b_q )^t$，使线性组合 $U$ 与 $V$ 之间的相关性最大化，其中这两个线性组合定义为


$
U = X a & =  a_1 X_1 + a_2 X_2 + dots.h.c a_p X_p\

V = Y b & =  b_1 Y_1 + b_2 Y_2 + dots.h.c a_q Y_q
$



并假设向量 $a$ 和 $b$ 已归一化，使得 $upright("var") ( U ) = upright("var") ( V ) = 1$。换言之，该问题就是求 $a$ 和 $b$，使得


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
rho_1 = upright("cor") ( U \, V ) = max_(a \, b) upright("cor") ( X a \, Y b ) quad upright("满足") quad upright("var") ( X a ) = upright("var") ( Y b ) = 1 .
$, text(size: 9pt)[(9.3)])]



所得的变量 $U$ 和 $V$ 称为第一典型变量，$rho_1$ 则称为第一典型相关。


#strong[注意：];更高阶的典型变量和典型相关可以作为一个逐步问题来求解。对于 $s = 1 \, . . . \, p$，我们可以依次找到正相关 $rho_1 gt.eq rho_2 gt.eq . . . gt.eq rho_p$ 及其对应的向量 $( a^1 \, b^1 ) \, . . . \, ( a^p \, b^p )$，只需最大化


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
rho_s = upright("cor") ( U^s \, V^s ) = max_(a^s \, b^s) upright("cor") ( X a^s \, Y b^s ) quad upright("满足") quad upright("var") ( X a^s ) = upright("var") ( Y b^s ) = 1
$, text(size: 9pt)[(9.4)])]



并在附加约束条件


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("cor") ( U^s \, U^t ) = upright("cor") ( V^s \, V^t ) = 0 quad upright("对") quad 1 lt.eq t < s lt.eq p .
$, text(size: 9pt)[(9.5)])]



我们可以把 CCA 看作 PCA 的一种推广，此时我们最大化的“方差”就是两个矩阵之间的“协方差”（更多细节参见 #raw("Holmes ( 2006 )");）。


=== 9.6.5　稀疏典型相关分析（sCCA）


当每个表中的变量数目非常大时，找出两个高度相关的向量可能过于容易且不稳定：我们的自由度太多了。


此时，加入一个惩罚项、把非零系数的数目维持在最小，会是有益的。这种方法称为稀疏典型相关分析（sparse CCA 或 sCCA），它既适合对样本进行探索性比较，也适合识别具有有趣#strong[共];变关系的特征。我们将使用 #strong[#link("https://cran.r-project.org/web/packages/PMA/")[PMA];]; 包中的一个实现。


这里我们研究 #raw("Kashyap et al. ( 2013 )"); 收集的一个包含两个表的数据集。一个是细菌丰度的列联表，另一个是代谢物的丰度表。共有 12 个样本，因此 $n = 12$。代谢物表包含 $p = 637$ 个特征的测量值，而细菌丰度总共有 $q = 20,609$ 个 OTU，我们会将其过滤到 200 个左右。首先加载数据。


```r
library("genefilter")
load("../data/microbe.rda")
metab = read.csv("../data/metabolites.csv", row.names = 1) |> as.matrix()
```


我们首先筛选出感兴趣的细菌和代谢物，手工剔除在许多样本中取值为零的那些，并给较大的值设置 50 的上限。然后对数据进行变换，以削弱重尾。


```r
library("phyloseq")
metab   = metab[rowSums(metab == 0) <= 3, ]
microbe = prune_taxa(taxa_sums(microbe) > 4, microbe)
microbe = filter_taxa(microbe, filterfun(kOverA(3, 2)), TRUE)
metab   = log(1 + metab, base = 10)
X       = log(1 + as.matrix(otu_table(microbe)), base = 10)
```


初步分析的第二步，是使用 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 包中的 #raw("RV.test"); 来查看这两个矩阵之间是否存在关联：


```r
colnames(metab) = colnames(X)
pca1 = dudi.pca(t(metab), scale = TRUE, scannf = FALSE)
pca2 = dudi.pca(t(X), scale = TRUE, scannf = FALSE)
rv1 = RV.rtest(pca1$tab, pca2$tab, 999)
rv1
```


```
Monte-Carlo test
Call: RV.rtest(df1 = pca1$tab, df2 = pca2$tab, nrepet = 999)

Observation: 0.8400429 

Based on 999 replicates
Simulated p-value: 0.002 
Alternative hypothesis: greater 

    Std.Obs Expectation    Variance 
5.911826097 0.317788091 0.007804079 
```


现在我们可以应用稀疏 CCA。这种方法在高维数据表之间比较特征集合，其中测量到的特征数目可能多于样本数目。在此过程中，它会从现有特征中选出一个能捕获最多协方差的子集——这些特征正是那些反映了跨多个数据表存在的信号的特征。然后，我们对这个选出的特征子集应用 PCA。从这个意义上说，我们是把稀疏 CCA 用作一种筛选程序，而不是一种排序方法。


具体实现如下。参数 #raw("penaltyx"); 和 #raw("penaltyz"); 是稀疏性惩罚项。#raw("penaltyx"); 的取值越小，被选中的微生物就越少；类似地，#raw("penaltyz"); 调节被选中的代谢物的数量。我们手动调节这两个参数以便于后续解读——通常我们偏好比默认参数所给出的更强的稀疏性。


```r
library("PMA")
ccaRes = CCA(t(X), t(metab), penaltyx = 0.15, penaltyz = 0.15, 
             typex = "standard", typez = "standard")
```


```
123456789
```


```r
ccaRes
```


```
Call: CCA(x = t(X), z = t(metab), typex = "standard", typez = "standard", 
    penaltyx = 0.15, penaltyz = 0.15)


Num non-zeros u's:  5 
Num non-zeros v's:  16 
Type of x:  standard 
Type of z:  standard 
Penalty for x: L1 bound is  0.15 
Penalty for z: L1 bound is  0.15 
Cor(Xu,Zv):  0.9904707
```


利用这些参数，根据解释两个数据表之间协变异的能力，选出了 5 种细菌和 16 种代谢物。此外，这些特征使两个数据表之间的相关性达到 0.99。我们将此解读为：微生物数据与代谢组数据反映了相似的潜在信号，并且这些信号可以被所选特征很好地近似。不过要警惕这个相关值，因为得分远非通常的二元正态云状分布。另外请注意，其他特征子集也可能同样好地解释这些数据——稀疏 CCA 最小化了特征之间的冗余，但并不保证这些特征在任何意义上都是“真正”的特征。


尽管如此，我们仍然可以用这 21 个特征来压缩两个数据表的信息，而几乎不损失信息。为了将恢复出的代谢物和 OTU 与测量它们的样本特征联系起来，我们把它们作为普通 PCA 的输入。我们省略了生成图 9.32 所用的代码，读者可参考本书的在线配套材料或 #raw("Callahan et al. ( 2016 )"); 中发表的工作流程。


图 9.32 展示了 PCA 的#emph[三重图];（triplot），其中我们展示了不同类型的样本以及跨域特征（代谢物和 OTU）。这样既能比较所测样本——三角形代表基因敲除型，圆圈代表野生型——又能刻画不同特征的影响——带文字标签的菱形。例如，我们可以看到数据中的主要变异来自 PD 和 ST 样本之间，它们对应不同的饮食。此外，15 个特征取较大值与 ST 状态相关，而其中 5 个特征取较小值则指示 PD 状态。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-multitableinterpretpca-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.32　由 CCA 从多种数据类型（代谢物和 OTU）中选出的特征生成的 PCA 三重图。]]
]


稀疏 CCA 筛选的优势现在很清楚了——我们可以用一张相对简单的图展示样本间的大部分变异，并且避免了绘制展示全部特征所需的数百个额外点。


=== 9.6.6　典范（或约束性）对应分析（CCpnA）


“约束性对应分析”这一名称表明，该方法类似于约束性回归。它试图强制潜变量与作为“解释变量”提供的环境变量相关。


CCpnA 生成的双标图中，样本的位置由物种特征与环境特征两方面的相似性共同决定。相比之下，主成分分析或对应分析只考虑物种特征。更正式地说，它保证所得的 CCpnA 方向落在环境变量张成的空间之内。详细的解释参见 #raw("Braak ( 1985 ; Greenacre 2007 )");。


该方法可以通过 #strong[#link("https://bioconductor.org/packages/phyloseq/")[phyloseq];]; 中的函数 #raw("ordinate"); 来运行。为了使用样本数据中的协变量，我们需要提供一个额外的参数，指定要考虑哪些特征。


这里，我们使用第 4 章中用 #strong[#link("https://bioconductor.org/packages/dada2/")[dada2];]; 去噪的数据。关于创建 #emph[phyloseq]; 对象的更多细节将在第 10 章介绍。目前，我们使用其中包含不同分类群计数列联表的 #raw("otu_table"); 组件。我们希望计算约束对应分析，用年龄和家系关系来解释分类群的丰度（这两个变量都包含在 #raw("ps1"); 对象的 #raw("sample_data"); 槽中）。


我们想绘制二维图形，只使用丰度最高的四个分类群（这样双标图更易读）：


```r
ps1=readRDS("../data/ps1.rds")
ps1p=filter_taxa(ps1, function(x) sum(x) > 0, TRUE)
psCCpnA = ordinate(ps1p, "CCA",
                 formula = ps1p ~ ageBin + family_relationship)
```


要获取双标图所需的坐标，可以使用 #strong[#link("https://cran.r-project.org/web/packages/vegan/")[vegan];]; 中的 #raw("scores"); 函数。此外，为了便于图形标注，我们还将位点得分与 #raw("sample_data"); 槽中的环境数据合并。在总共 23 个分类目中，我们只显式标注丰度最高的四个——这样双标图更易读。


```r
evalProp = 100 * psCCpnA$CCA$eig[1:2] / sum(psCCpnA$CA$eig)
ggplot() +
 geom_point(data = sites,aes(x =CCA2, y =CCA1),shape =2,alpha=0.5) +
 geom_point(data = species,aes(x =CCA2,y =CCA1,col = Order),size=1)+
 geom_text_repel(data = dplyr::filter(species, CCA2 < (-2)),
                   aes(x = CCA2, y = CCA1, label = otu_id),
                   size = 2, segment.size = 0.1) +
 facet_grid(. ~ ageBin) +
 guides(col = guide_legend(override.aes = list(size = 2))) +
 labs(x = sprintf("Axis2 [%s%% variance]", round(evalProp[2])),
      y = sprintf("Axis1 [%s%% variance]", round(evalProp[1]))) +
 scale_color_brewer(palette = "Set1") + theme(legend.position="bottom")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ccpnaplotage-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.33　CCpnA 生成的小鼠与分类群得分。位点（小鼠样本）用三角形表示，物种用圆圈表示。不同面板对应不同的年龄组。]]
]


#callout("warning", [问题 9.19])[
请查阅本书在线资源中创建 #raw("tax"); 和 #raw("species"); 对象的补充代码。然后绘制与图 9.33 类似的图形，但以窝别（litter）作为分面变量。

]


#block(breakable: false)[
  #callout("note", [解答])[
  #block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, image("../figures/ch09/fig-ccpnaplotlitter-1.png", height: 13cm))
    #v(0.45em)
    #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.34　与图 9.33 类似的图形，但按窝别而非年龄区间分面。]]
  ]
  ]
]


图 9.33 和图 9.34 展示了这些带标注得分的图形，分别按年龄区间和窝别对位点进行分组。注意，为了在分面的情况下保持合适的纵横比，我们把纵轴作为第一典型成分。我们标注了沿第二 CCpnA 方向为离群值的一些细菌。


显然，第一 CCpnA 方向区分了两个主要年龄区间中的小鼠。双标图左侧和右侧的圆圈分别代表年幼小鼠和年长小鼠的特征性细菌。第二 CCpnA 方向把年龄最大的那一组中为数不多的小鼠分离出来；它也在一定程度上区分了两个窝别。这些在第二 CCpnA 方向上得分较低的样本，其离群细菌的含量高于其他样本。


这一 CCpnA 分析支持如下结论：不同小鼠的微生物组群落之间的主要差异沿年龄轴分布。然而，在环境变量的影响不那么强的情形下，CCA 在检测此类关联时可能具有更强的功效。一般而言，只要希望纳入补充数据，就可以应用它，而且其方式（1）不如监督方法那样激进，（2）可以同时使用多个环境变量。


== 9.7　本章小结


#strong[异质数据]; 对于由许多连续变量和少数分类变量混合而成的数据，可以把分类变量作为补充信息加入 PCA 来处理。具体做法是把一组内所有点的均值投影到图上。


#strong[距离的使用];数据对象之间的关系通常可以概括为点间距离（无论是树、图像、图还是其他复杂对象之间的距离）。


#strong[排序];这些距离有一种有用的表示方法，即一种类似于主成分分析（PCA）的方法，称为多维标度（MDS），也叫 PCoA（主坐标分析）。把这些分析的结果理解为对潜在变量的揭示会很有帮助。在聚类中，潜在变量是分类型的；而在排序中，潜在变量则是诸如时间或环境梯度（如离水体的距离）之类的变量。这正是这些方法常被称为排序（ordination）的原因。


#strong[稳健版本];当点间距离差异极大时可以使用。NMDS（非度量多维标度）的目标是生成一组坐标，使点间距离的排序尽可能得到保持。


#strong[对应分析];：一种计算低维投影的方法，用于解释分类型数据中的依赖关系。它对卡方距离进行分解，方式与 PCA 分解方差大致相同。对应分析通常是在卡方检验结果显著之后进行深入分析的最佳方法。一旦我们确认了类别不同水平之间存在显著的依赖关系，就可以通过绘图和双标图把它们映射出来，并根据图上的邻近程度进行解释。


#strong[距离的置换检验];给定同一组点之间的两组距离，我们可以用 Mantel 置换检验来衡量它们是否相关。


#strong[方差与协方差的推广];当处理针对同一数据的多个测量矩阵时，我们可以把协方差和相关的概念推广为共惯性的向量式度量。


#strong[典型相关];是一种寻找来自每个表的少数几个变量线性组合的方法，要求这些线性组合之间尽可能相关。在变量数目很大的矩阵上使用该方法时，我们会采用带 L1 惩罚的正则化版本，以减少非零系数的个数。


== 9.8　延伸阅读


PCoA 图和非线性嵌入的解读也可以像我们对 PCA 那样，通过补充点方法的推广来增强，参见 #raw("Trosset and Priebe ( 2008 )"); 或 #raw("Bengio et al. ( 2004 )");。我们在第 7 章中看到了如何将一个分类变量投影到 PCA 上。对应分析框架实际上允许我们将若干分类变量与任意数量的连续变量混合在一起。这可以通过一种称为多重对应分析（MCA）的扩展来实现，借助它我们可以对大量二元分类变量做同样的分析并得到有用的图。这里的关键在于先把连续变量转化为分类变量。使用 R 的详尽示例可参见 #raw("Pagès ( 2016 )"); 的著作。


#raw("Hastie and Stuetzle ( 1989 )"); 提出了对 PCA 的一个简单扩展，允许用#strong[非线性];的主曲线估计来代替由特征向量定义的主方向，相关实现见 #strong[#link("https://cran.r-project.org/web/packages/princurve/")[princurve];]; 包。


在高于 $1$ 维的空间中寻找包含高密度数据的弯曲子空间，如今被称为流形嵌入，可以通过拉普拉斯特征映射 #raw("( Belkin and Niyogi 2003 )");、局部线性嵌入（如 #raw("Roweis and Saul ( 2000 )");）或 isomap 方法 #raw("( Tenenbaum et al. 2000 )"); 来实现。关于非线性无监督学习方法的教科书可参见 #raw("Hastie et al. ( 2008, chap. 14 )"); 或 #raw("Izenman ( 2008 )");。


关于多种多表相关系数的综述及其应用分析可参见 #raw("Josse and Holmes ( 2016 )");。


== 9.9　习题


#callout("important", [习题 9.1])[
我们将再次考察 Phylochip 数据，把原始的表达值替换为有/无（presence/absence）。我们对数据进行阈值处理，只保留在至少 8 个样本中取值不低于 8.633 的那些数据#footnote[这些数值的选取是为了保留大约 3,000 个分类单元，与我们之前选择的阈值相近。];。


```r
ibd.pres = ifelse(assayIBD[, 1:28] > 8.633, 1, 0)
```


对这些二元数据做对应分析，并将你得到的图与图 9.15 中的结果进行比较。

]


#callout("note", [解答])[
见图 9.35。


```r
IBDca = dudi.coa(ibd.pres, scannf = FALSE, nf = 4)
fviz_eig(IBDca, geom = "bar", bar_width = 0.7) +
    ylab("Percentage of chisquare") + ggtitle("")
fviz(IBDca, element = "col", axes = c(1, 2), geom = "point",
     habillage = day, palette = "Dark2", addEllipses = TRUE, color = day,
     ellipse.type = "convex", alpha = 1, col.row.sup =  "blue",
     select = list(name = NULL, cos2 = NULL, contrib = NULL),
     repel = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-Threesetscoa-1.png", height: 6cm),
    image("../figures/ch09/fig-Threesetscoa-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.35　二元数据的对应分析。]]
]

]


#callout("important", [习题 9.2])[
对颜色联想表做对应分析：#linebreak(); 下面这个例子中的数据是通过统计成对单词查询在 Google 上返回的命中次数收集得到的。表 9.4 中的数字需乘以 1000。例如，单词组合“quiet”和“blue”返回了 2,150,000 条命中结果。


#table(
  columns: 8,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[]], [#strong[黑色]], [#strong[蓝色]], [#strong[绿色]], [#strong[灰色]], [#strong[橙色]], [#strong[紫色]], [#strong[白色]]),
  [安静], [2770], [2150], [2140], [875], [1220], [821], [2510],
  [愤怒], [2970], [1530], [1740], [752], [1040], [710], [1730],
  [聪明], [1650], [1270], [1320], [495], [693], [416], [1420],
  [沮丧], [1480], [957], [983], [147], [330], [102], [1270],
  [快乐], [19300], [8310], [8730], [1920], [4220], [2610], [9150],
  [活泼], [1840], [1250], [1350], [659], [621], [488], [1480],
  [困惑], [110], [71], [80], [19], [23], [15], [109],
  [善良], [179], [80], [102], [20], [25], [17], [165],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 9.4　颜色—单词联想表的共现计数（单位：千次）。]]


对这些数据进行对应分析。观察二维双标图时，你注意到了什么？

]


#callout("note", [解答])[
见图 9.36。代码未在此处渲染，但显示在文档的源文件中。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/fig-ColorBiplot-1-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.36　对应分析可以对两个分类变量给出对称的图形表示，在本例中即颜色与情绪，数据是如表 9.4 那样的共现列联表。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/PlatoTableImage.png", width: 45%))
]

]


#callout("important", [练习 9.3])[
柏拉图撰写其各部著作的具体日期已不可考。我们提取句子的结尾部分，并将这些模式的出现频率作为数据。


```r
platof = read.table("../data/platof.txt", header = TRUE)
platof[1:4, ]
```


```
      Rep Laws Crit Phil Pol Soph Tim
uuuuu  42   91    5   24  13   26  18
-uuuu  60  144    3   27  19   33  30
u-uuu  64   72    3   20  24   31  46
uu-uu  72   98    2   25  20   24  14
```


```r
resPlato = dudi.coa(platof, scannf = FALSE, nf = 2)
fviz_ca_biplot(resPlato, axes=c(2, 1)) + ggtitle("")
fviz_eig(resPlato, geom = "bar", width = 0.6) + ggtitle("")
```


+ 根据图 9.37 中的双标图（biplot），你能猜测出柏拉图著作的时间先后顺序吗？#linebreak(); 提示：已知最早的一部是《理想国》（#emph[Republica];），最晚的一部是《法律》（#emph[Laws];）。
+ 柏拉图早年更常使用哪种句尾？
+ 图 9.37 中的映射解释了多大比例的惯量（$chi^2$ 距离）？

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-platoca-1.png", width: 100%),
    image("../figures/ch09/fig-platoca-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.37　柏拉图著作对应分析的双标图（左）与特征值碎石图（右）。左图中变量箭头的方向可提示各著作年代的先后；右图给出各轴所解释的惯量比例。]]
]


#callout("note", [解答])[
要计算前两个轴所解释的惯量百分比，我们取特征值累积和在 2 处的值：


```r
names(resPlato)
```


```
 [1] "tab"  "cw"   "lw"   "eig"  "rank" "nf"   "c1"   "li"   "co"   "l1"  
[11] "call" "N"   
```


```r
sum(resPlato$eig)
```


```
[1] 0.132618
```


```r
percentageInertia=round(100*cumsum(resPlato$eig)/sum(resPlato$eig))
percentageInertia
```


```
[1]  69  85  92  96  98 100
```


```r
percentageInertia[2]
```


```
[1] 85
```

]


#callout("important", [练习 9.4])[
我们将考察两个数据集，其中一个是另一个经过扰动后的版本，二者都呈现出生态学数据中常见的梯度。读入两个物种计数矩阵 #raw("lakelike"); 和 #raw("lakelikeh");，它们存储在对象 #raw("lakes.RData"); 中。分别对这两个数据集比较对应分析与主成分分析的输出结果；只考虑两个维度。在图形和特征值方面，你注意到了什么？

]


#callout("note", [解答])[
```r
load("../data/lakes.RData")
lakelike[ 1:3, 1:8]
```


```
     plant1 plant2 plant3 plant4 plant5 plant6 plant7 plant8
loc1      6      4      0      3      0      0      0      0
loc2      4      5      5      3      4      2      0      0
loc3      3      4      7      4      5      2      1      1
```


```r
lakelikeh[1:3, 1:8]
```


```
     plant1 plant2 plant3 plant4 plant5 plant6 plant7 plant8
loc1      6      4      0      3      0      0      0      0
loc2      4      5      5      3      4      2      0      0
loc3      3      4      7      4      5      2      1      1
```


```r
e_coa  = dudi.coa(lakelike,  scannf = FALSE, nf = 2)
e_pca  = dudi.pca(lakelike,  scannf = FALSE, nf = 2)
eh_coa = dudi.coa(lakelikeh, scannf = FALSE, nf = 2)
eh_pca = dudi.pca(lakelikeh, scannf = FALSE, nf = 2)
```


比较（输出未显示）：


```r
scatter(e_pca)
```


```r
scatter(e_coa)
```


```r
s.label(e_pca$li)
```


```r
s.label(e_coa$li)
```


```r
s.label(eh_pca$co)
```


```r
s.label(eh_pca$li)
```


```r
s.label(eh_coa$li)
```


```r
s.label(eh_coa$co)
```

]


#callout("important", [练习 9.5])[
我们在 9.5.1 节中分析过归一化后的 Moignard 数据。现在请用#emph[原始];数据（文件 #emph[nbt.3154-S3-raw.csv];）重新进行分析，并将结果与使用归一化数据得到的结果进行比较。

]


#callout("note", [解答])[
```r
moignard_raw = as.matrix(read.csv("../data/nbt.3154-S3-raw.csv", row.names = 1))
dist2r.euclid = dist(moignard_raw)
dist1r.l1     = dist(moignard_raw, "manhattan")
cells1.cmds = cmdscale(dist1r.l1,     k = 20, eig = TRUE)
cells2.cmds = cmdscale(dist2r.euclid, k = 20, eig = TRUE)
sum(cells1.cmds$eig[1:2]) / sum(cells1.cmds$eig)
```


```
[1] 0.776075
```


```r
sum(cells2.cmds$eig[1:2]) / sum(cells2.cmds$eig)
```


```
[1] 0.6297133
```

]


#callout("important", [练习 9.6])[
我们将探索核方法的使用。


+ 使用 #strong[#link("https://cran.r-project.org/web/packages/kernlab/")[kernlab];]; 包，在核定义中选取不同的 sigma 调节参数取值，计算 Moignard 数据的核化距离。然后对这些核化距离进行 MDS 分析。核多维缩放前四个成分所解释的变异性有什么差异？
+ 制作各成分的交互式三维可视化：是否存在某个投影，能让你看到紫色点构成的分支？

]


#callout("note", [解答])[
+ 核化距离


```r
library("kernlab")
laplacedot1 = laplacedot(sigma = 1/3934)
rbfdot1     = rbfdot(sigma = (1/3934)^2 )
Klaplace_cellsn   = kernelMatrix(laplacedot1, blom)
KGauss_cellsn     = kernelMatrix(rbfdot1, blom)
Klaplace_rawcells = kernelMatrix(laplacedot1, moignard_raw)
KGauss_rawcells   = kernelMatrix(rbfdot1, moignard_raw)
```


使用核化距离可以抵御离群值的影响，并有助于发现非线性成分。


```r
dist1kr = 1 - Klaplace_rawcells
dist2kr = 1 - KGauss_rawcells
dist1kn = 1 - Klaplace_cellsn
dist2kn = 1 - KGauss_cellsn

cells1.kcmds = cmdscale(dist1kr, k = 20, eig = TRUE) 
cells2.kcmds = cmdscale(dist2kr, k = 20, eig = TRUE) 

percentage = function(x, n = 4) round(100 * sum(x[seq_len(n)]) / sum(x[x>0]))
kperc1 = percentage(cells1.kcmds$eig)
kperc2 = percentage(cells2.kcmds$eig)

cellsn1.kcmds = cmdscale(dist1kn, k = 20, eig = TRUE) 
cellsn2.kcmds = cmdscale(dist2kn, k = 20, eig = TRUE)
```


+ 以交互方式使用三维散点图：


```r
colc = rowData(Moignard)$cellcol
library("scatterplot3d")
scatterplot3d(cellsn2.kcmds$points[, 1:3], color=colc, pch = 20,
   xlab = "Axis k1", ylab = "Axis k2", zlab = "Axis k3", angle=15)
scatterplot3d(cellsn2.kcmds$points[, 1:3], color=colc, pch = 20,
   xlab = "Axis k1", ylab = "Axis k2", zlab = "Axis k3", angle = -70)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/fig-KernelMDSplots-1.png", height: 6cm),
    image("../figures/ch09/fig-KernelMDSplots-2.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.38　核多维缩放。]]
]

]


#callout("important", [练习 9.7])[
#strong[细胞数据的高分辨率研究。];#linebreak(); 取我们在 9.5.1 节中生成的原始表达数据 #raw("blom");，将变异程度最高的 10 个基因各自的表达强度映射到由扩散映射绘制的三维图上。哪一个维度，或者说主坐标 (1,2,3,4) 中的哪一个，最能看出对 #strong[4SG];（红色）点的聚类效果？

]


#callout("note", [解答])[
```r
library("rgl")
plot3d(cellsn2.kcmds$points[, 1:3], col = colc, size = 3,
       xlab = "Axis1", ylab = "Axis2", zlab = "Axis3")
plot3d(cellsn2.kcmds$points[, c(1,2,4)], col = colc, size = 3,
       xlab = "Axis1", ylab = "Axis2", zlab = "Axis4")
# Using an L1 distance instead.
plot3d(cellsn1.kcmds$points[, 1:3], col = colc, size = 3,
       xlab = "Axis1", ylab = "Axis2", zlab = "Axis3")
plot3d(cellsn1.kcmds$points[, c(1,2,4)], col = colc, size = 3,
       xlab = "Axis1", ylab = "Axis2", zlab = "Axis4")
```


#strong[#link("https://cran.r-project.org/web/packages/LPCM/")[LPCM];]; 包中提供了一个估计主曲线的函数 #raw("lpc");。这里我们只使用扩散映射输出中选定的三个维度，并创建平滑曲线。


```r
library("LPCM")
library("diffusionMap")
dmap1 = diffuse(dist1n.l1, neigen = 10)
```


```
Performing eigendecomposition
Computing Diffusion Coordinates
Elapsed time: 10.37 seconds
```


```r
combs = combn(4, 3)
lpcplots = apply(combs, 2, function(j) lpc(dmap1$X[, j], scale = FALSE))
```


为了直观感受平滑数据向我们展示的内容，我们使用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包中的 #raw("plot3d"); 函数来查看交互式图形。


```r
library("rgl")
for (i in seq_along(lpcplots))
  plot(lpcplots[[i]], type = "l", lwd = 3,
  xlab = paste("Axis", combs[1, i]),
  ylab = paste("Axis", combs[2, i]),
  zlab = paste("Axis", combs[3, i]))
```


同时绘制平滑曲线和数据点的一种方法是使用 #raw("plot3d"); 函数把曲线添加到图上。


```r
outlpce134 = lpc(dmap1$X[,c(1,3,4)], scale=FALSE, h=0.5)
plot3d(dmap1$X[,c(1,3,4)], col=colc, pch=20, 
       xlab="Axis1", ylab="Axis3", zlab="Axis4")
plot3d(outlpce134$LPC, type="l", lwd=7, add=TRUE)

outlpce134 = lpc(dmap1$X[,c(1,3,4)], scale=FALSE, h=0.7)
plot3d(outlpce134$LPC, type="l", lwd=7,
       xlab="Axis1", ylab="Axis3", zlab="Axis4")
plot3d(dmap1$X[,c(1,3,4)], col=colc, 
       xlab="", ylab="", zlab="", add=TRUE)
```

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch09/TripleArm.png", height: 6cm),
    image("../figures/ch09/SmoothLineP134h7.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.39　轴 1、3 和 4 的扩散映射投影。下方的图显示了细胞在发育过程中所经历的平滑路径。]]
]


#callout("important", [练习 9.8])[
在这里，我们将探索更精细的距离方法和扩散映射，它们可以像图 9.41 那样展示细胞发育轨迹。


扩散映射方法将距离的估计限制在局部点上，从而进一步贯彻了这样一种思想：通常只有局部距离才应被精确表示，而随着点之间距离越来越远，它们就不再是在同一“参照系”下被度量了。该方法同样以距离作为输入，但随后会构建局部的概率转移作为相似性的指标，并将它们组合成一个亲和度矩阵，再像标准 MDS 那样计算其特征值和特征向量。


请将 #strong[#link("https://cran.r-project.org/web/packages/diffusionMap/")[diffusionMap];]; 包中 #raw("diffuse"); 函数的输出，分别作用于由 9.5.1 节中 #raw("dist2n.euclid"); 和 #raw("dist1n.l1"); 对象计算得到的细胞 l1 距离和 l2 距离，并比较结果。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch09/dmap134.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 9.41　三维扩散映射投影的输出结果。]]
]


#callout("note", [解答])[
```r
library("diffusionMap")
dmap2 = diffuse(dist2n.euclid, neigen = 11)
```


```
Performing eigendecomposition
Computing Diffusion Coordinates
Elapsed time: 10.41 seconds
```


```r
dmap1 = diffuse(dist1n.l1, neigen = 11)
```


```
Performing eigendecomposition
Computing Diffusion Coordinates
Elapsed time: 8.801 seconds
```


```r
plot(dmap2)
```


请注意，#emph[dmap]; 对象的默认绘图不支持使用颜色。由于颜色对我们理解细胞发育至关重要，我们需要手动添加颜色。当然，这里我们使用的是静态三维图，但还应结合我们在代码中给出的 plot3d 示例加以补充。


我们使用一个定制的包装函数 #raw("scp3d");，以便能够方便地插入相关参数：


```r
library("scatterplot3d")
scp3d = function(axestop = 1:3, dmapRes = dmap1, color = colc,
           anglea = 20, pch = 20)
scatterplot3d(dmapRes$X[, axestop], color = colc,
    xlab = paste("Axis",axestop[1]), ylab = paste("Axis", axestop[2]),
    zlab = paste("Axis",axestop[3]), pch = pch, angle = anglea)
```


```r
scp3d()
scp3d(anglea=310)
scp3d(anglea=210)
scp3d(anglea=150)
```


可视化数据的最佳方式是使用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包制作可旋转的交互式图形。


```r
# interactive plot
library("rgl")
plot3d(dmap1$X[,1:3], col=colc, size=3)
plot3d(dmap1$X[,2:4], col=colc, size=3)
```

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Belkin, Mikhail, and Partha Niyogi. 2003. “Laplacian Eigenmaps for Dimensionality Reduction and Data Representation.” Neural Computation 15 (6): 1373–96. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bengio, Yoshua, Jean-François Paiement, Pascal Vincent, Olivier Delalleau, Nicolas Le Roux, and Marie Ouimet. 2004. “Out-of-Sample Extensions for LLE, Isomap, MDS, Eigenmaps, and Spectral Clustering.” Advances in Neural Information Processing Systems 16: 177–84. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Braak, Cajo ter. 1985. “Correspondence Analysis of Incidence and Abundance Data: Properties in Terms of a Unimodal Respose.” Biometrics 41 (January). ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Brodie, Eoin L, Todd Z DeSantis, Dominique C Joyner, et al. 2006. “Application of a High-Density Oligonucleotide Microarray Approach to Study Bacterial Population Dynamics During Uranium Reduction and Reoxidation.” Applied and Environmental Microbiology 72 (9): 6288–98. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Callahan, Ben J, Kris Sankaran, Julia A Fukuyama, Paul J McMurdie, and Susan P Holmes. 2016. “Bioconductor Workflow for Microbiome Data Analysis: From Raw Reads to Community Analyses.” F1000Research 5. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chessel, Daniel, Anne Dufour, and Jean Thioulouse. 2004. “The ade4 Package - i: One-Table Methods.” R News 4 (1): 5–10. http:\/\/CRAN. R-project.org/doc/Rnews/. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diaconis, Persi, Sharad Goel, and Susan Holmes. 2008. “Horseshoes in Multidimensional Scaling and Kernel Methods.” Annals of Applied Statistics 2: 777. https:\/\/doi.org/DOI:10.1214/08-AOAS165. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ekman, Gosta. 1954. “Dimensions of Color Vision.” The Journal of Psychology 38 (2): 467–74. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Goslee, Sarah C, Dean L Urban, et al. 2007. “The Ecodist Package for Dissimilarity-Based Analysis of Ecological Data.” Journal of Statistical Software 22 (7): 1–19. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Greenacre, Michael J. 2007. Correspondence Analysis in Practice. Chapman & Hall. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Guillot, Gilles, and François Rousset. 2013. “Dismantling the Mantel Tests.” Methods in Ecology and Evolution 4 (4): 336–44. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hastie, Trevor, and Werner Stuetzle. 1989. “Principal Curves.” Journal of the American Statistical Association 84 (406): 502–16. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hastie, Trevor, Robert Tibshirani, and Jerome Friedman. 2008. The Elements of Statistical Learning. $2^(upright("nd"))$. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 2006. “Multivariate Analysis: The French way.” In Probability and Statistics: Essays in Honor of David a. Freedman, edited by D. Nolan and T. P. Speed, vol. 56. IMS Lecture Notes–Monograph Series. IMS. http:\/\/www.imstat.org/publications/lecnotes.htm. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan, Alexander V Alekseyenko, Alden Timme, Tyrrell Nelson, Pankaj Jay Pasricha, and Alfred Spormann. 2011. “Visualization and Statistical Comparisons of Microbial Communities Using r Packages on Phylochip Data.” Pacific Symposium on Biocomputing, 142–53. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Izenman, Alan Julian. 2008. “Nonlinear Dimensionality Reduction and Manifold Learning.” In Modern Multivariate Statistical Techniques: Regression, Classification, and Manifold Learning. Springer New York. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Josse, Julie, and Susan Holmes. 2016. “Measuring Multivariate Association and Beyond.” Statistics Surveys 10: 132–67. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kashyap, Purna C, Angela Marcobal, Luke K Ursell, et al. 2013. “Genetically Dictated Change in Host Mucus Carbohydrate Landscape Exerts a Diet-Dependent Effect on the Gut Microbiota.” PNAS 110 (42): 17059–64. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kendall, David. 1969. “Incidence Matrices, Interval Graphs and Seriation in Archeology.” Pacific Journal of Mathematics 28 (3): 565–70. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Leek, Jeffrey T, Robert B Scharpf, Héctor Corrada Bravo, et al. 2010. “Tackling the Widespread and Critical Impact of Batch Effects in High-Throughput Data.” Nature Reviews Genetics 11 (10): 733–39. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Moignard, Victoria, Steven Woodhouse, Laleh Haghverdi, et al. 2015. “Decoding the Regulatory Network of Early Blood Development from Single-Cell Gene Expression Measurements.” Nature Biotechnology. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Nelson, Tyrell A, Susan Holmes, Alexander Alekseyenko, et al. 2010. “PhyloChip Microarray Analysis Reveals Altered Gastrointestinal Microbial Communities in a Rat Model of Colonic Hypersensitivity.” Neurogastroenterology & Motility. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Pagès, Jérôme. 2016. Multiple Factor Analysis by Example Using R. CRC Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Perraudeau, Fanny, Davide Risso, Kelly Street, Elizabeth Purdom, and Sandrine Dudoit. 2017. “Bioconductor Workflow for Single-Cell RNA Sequencing: Normalization, Dimensionality Reduction, Clustering, and Lineage Inference.” F1000Research 6. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Prentice, IC. 1977. “Non-Metric Ordination Methods in Ecology.” The Journal of Ecology, 85–94. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rhee, Soo-Yon, Matthew J Gonzales, Rami Kantor, Bradley J Betts, Jaideep Ravela, and Robert W Shafer. 2003. “Human Immunodeficiency Virus Reverse Transcriptase and Protease Sequence Database.” Nucleic Acids Research 31 (1): 298–303. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Roweis, Sam T, and Lawrence K Saul. 2000. “Nonlinear Dimensionality Reduction by Locally Linear Embedding.” Science 290 (5500): 2323–26. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tenenbaum, Joshua B, Vin De Silva, and John C Langford. 2000. “A Global Geometric Framework for Nonlinear Dimensionality Reduction.” Science 290 (5500): 2319–23. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Trosset, Michael W, and Carey E Priebe. 2008. “The Out-of-Sample Problem for Classical Multidimensional Scaling.” Computational Statistics & Data Analysis 52 (10): 4635–42. ]]
]

