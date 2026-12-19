#import "../template.typ": *

= 第 12 章　监督学习


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch12/BuildWall.png", height: 6cm),
    image("../figures/ch12/EWall.png", width: 100%)))
]


#aside-note[在监督学习的情境中，我们有一把衡量自身表现好坏的标尺或铅垂线：响应变量本身。]


在生物学和生物医学应用中，一个常见的问题是：我们能否根据一个或多个其他属性（称为#strong[预测变量];）来“预测”我们感兴趣的某个属性（例如疾病类型、细胞类型或患者的预后）。通常，我们的动机来自这样一种情形：待预测的属性是未知的（它属于未来，或者难以测量），而预测变量是已知的。关键在于，我们要从一组#strong[训练数据];中#emph[学习];预测规则，而在这些训练数据中，感兴趣的属性也是已知的。一旦得到这条规则，我们既可以将其应用于新数据，对未知结果做出真正的预测；也可以剖析这条规则，以期更好地理解其背后的生物学机制。


与无监督学习以及我们在第 5、7 和 9 章中所见的方法相比——在那些情形下，我们既不知道自己在寻找什么，也不知道如何判断结果是否“正确”——监督学习让我们站在了更加坚实的基础上：目标明确，而且有直接的标准来衡量我们的表现好坏。


#strong[监督学习];#footnote[有时人们也会使用#strong[统计学习];这一术语，其含义大致可以互换。];的核心问题是#strong[过拟合];与#strong[泛化能力];：我们是否只是通过构建一条在训练数据上达到 100% 准确率的规则，把训练数据“背”了下来，而它在任何新数据上都会表现很差？还是说我们的规则确实捕捉到了所研究系统中的一些关键模式，而这些模式同样适用于尚未见过的新数据？（图 12.1）


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-overfitting-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.1　一个#strong[过拟合];的例子：在 $( x \, y )$ 平面（黑色点）的数据上拟合了两条回归线。我们可以把这样一条线看作一条规则：给定一个 $x$ 值，预测相应的 $y$ 值。两条线都是光滑的，但它们的拟合差异在于所谓的#strong[带宽];，直观上可以理解为线的“刚度”。蓝线似乎过于热衷于追随数据中的微小波动，而橙线则抓住了总体趋势，但细节较少。描述蓝线所需的有效参数个数远高于橙线。此外，如果我们再获得一些新数据，蓝线在对新数据建模时很可能比橙线做得#strong[更差];。我们将在本章后面把训练误差和测试集误差这些概念形式化。虽然这里以直线拟合为例，但这一概念更普遍地适用于各种预测模型。]]
]


== 12.1　本章目标


在本章中，我们将：


- 通过一些示例应用，说明使用监督学习方法的动机。
- 了解判别分析的作用。
- 定义性能度量指标。
- 认识维数灾难，并了解什么是过拟合。
- 了解正则化——尤其是惩罚化——并理解泛化能力和模型复杂度的概念。
- 学习如何使用交叉验证来调整算法的参数。
- 讨论方法黑客行为（method hacking）。


== 12.2　数据是什么？


无论监督学习还是无监督学习，其基本数据结构（至少在概念上）都是一个数据框，其中每一行对应一个对象，各列则是对象的不同特征（通常是数值）#footnote[这是一个简化的描述。机器学习是一个庞大的领域，围绕这个简单的概念图景已经产生了许多推广。仅仅相关特征的构建本身就是一门艺术——我们在第 11 章已经见过以细胞图像为特征的例子；更一般地说，从图像、声音、影片、自由文本等$. . .$中提取特征有非常多的可能性。此外，有一类称为#strong[核方法];（kernel methods）的机器学习方法根本不需要特征；相反，核方法使用对象之间的距离或相似性度量。例如，定义两个自然语言文本对象之间的相似性度量，可能比为它们找到合适的数值特征更容易。核方法超出了本书的范围。];。在无监督学习中，我们的目标是基于对象的特征值找出它们之间的（不）相似性关系（例如通过聚类或排序）；而在监督学习中，我们的目标是找到一个数学函数（或计算算法），能够从其他特征预测出其中某一个特征的值。许多实现方法要求数据中不能有缺失值，而另一些方法则可以在存在一定量缺失数据的情况下正常工作。


我们从所有特征中挑选出来、用于预测目标的那个特征，称为#strong[目标变量];（objective）或#strong[响应变量];（response）。有时这种选择是自然而然的，但有时把两者的角色互换也很有启发意义，尤其是当我们想通过剖析预测函数来增进生物学理解，或者想厘清相关性与因果性的区别时。


监督学习的框架既涵盖连续型响应变量，也涵盖分类型响应变量。连续型的情形我们称之为#strong[回归];（regression），分类型的情形则称为#strong[分类];（classification）。事实证明，这一区别并非细枝末节，因为它对损失函数（见 12.5 节）的选择、进而对算法的选择都有相当深远的影响 #raw("( Friedman 1997 )");。


在任何监督学习任务中，首先要考虑的问题是对象数量与预测变量数量的对比关系。对象越多越好，而监督学习中许多困难的工作，正是要克服训练集有限（而且通常太小）所带来的种种限制。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fourquad.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.2　在监督学习中，我们赋予变量两种不同的角色：解释变量 $X$ 和响应变量 $Y$。此外还有两组不同的观测：训练集 $X_ell$ 和 $Y_ell$，以及测试集 $X_v$ 和 $Y_v$。（下标对应这两组集合的另外两种叫法：“学习集”和“验证集”。）]]
]


#callout("tip", [任务])[
请举出本书中我们遇到过的、响应变量为分类型变量的监督学习的例子。

]


=== 12.2.1　启发性示例


==== 预测糖尿病类型


#raw("diabetes"); 数据集 #raw("( Reaven and Miller 1979 )"); 包含三组不同的糖尿病患者，以及对他们测量的五个临床变量。


```r
data("diabetes", package = "rrcov")
head(diabetes)
```


```
    rw fpg glucose insulin sspg  group
1 0.81  80     356     124   55 normal
2 0.95  97     289     117   76 normal
3 0.94 105     319     143  105 normal
4 1.04  90     356     199  108 normal
5 1.00  90     323     240  143 normal
6 0.76  86     381     157  165 normal
```


这些变量的单变量分布（更准确地说，是它们的某些密度估计）如图 12.3 所示。


```r
library("reshape2")
ggplot(melt(diabetes, id.vars = "group"), aes(x = value, col = group)) +
 geom_density() + facet_wrap( ~variable, ncol = 1, scales = "free") +
 theme(legend.position = "bottom")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-ldagroups-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.3　从一维分布中我们已经可以看出，某些单个变量有可能预测患者更可能属于哪一组。我们的目标是将多个变量结合起来，以改进这类一维预测模型。]]
]


各变量在数据集的帮助页面以及论文 #raw("( Reaven and Miller 1979 )"); 中有说明：


- rw：相对体重
- fpg：空腹血浆血糖
- glucose：三小时口服葡萄糖耐量试验（OGTT）的血浆血糖曲线下面积
- insulin：OGTT 的血浆胰岛素曲线下面积
- sspg：稳态血浆血糖反应
- group：正常、化学性糖尿病和显性糖尿病


==== 预测细胞表型


#raw("Neumann et al. ( 2010 )"); 使用活细胞成像技术观察人类癌细胞。这些细胞经过基因改造，其组蛋白被标记上绿色荧光蛋白（GFP）。研究者将一个全基因组 RNAi 文库应用于这些细胞，针对每次 siRNA 扰动，记录几百个细胞约两天的延时影像，以观察每个基因的敲低对细胞周期、核形态和细胞增殖的影响。他们的论文报告了一种自动化图像分类算法的使用，该算法对每个细胞核的视觉外观进行量化，从而能够预测正常的有丝分裂状态或异常的细胞核。该算法在大约 3000 个由人类专家标注的细胞数据上训练，随后被应用于近 20 亿张细胞核图像（图 12.4）。使用自动化图像分类带来了可扩展性（人工标注 20 亿张图像将耗费极长时间）和客观性。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/Neumann2010Fig1b_web.jpg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.4　数据是来自延时影片的$2 times 10^9$细胞核图像。对图像进行分割以识别细胞核，并为每个细胞核计算数值特征，包括大小、形状、亮度，以及许多其他或多或少抽象的、对像素强度联合分布的定量概括。基于这些特征，细胞被划分为 16 个不同的细胞核形态类别，对应条形图中的各行。每个类别的代表性图像以黑白形式显示在中间一列。各类别的频率（非常不均衡）由条形的长度表示。]]
]


==== 预测胚胎细胞状态


我们将重新审视小鼠胚胎数据#raw("( Ohnishi et al. 2014 )");，该数据已在第 3、5 和 7 章中出现过。我们将在 12.3.2 节和 12.6.3 节中尝试根据基因表达测量值来预测细胞状态和基因型。


== 12.3　线性判别


我们从最简单的判别问题之一#footnote[可以说，最简单的问题只有一个连续特征、两个类别，任务是找到一个阈值来区分两组——如图 6.2 所示。];开始：假设有一些对象由两个连续特征描述（因此可以把它们看作二维平面上的点），并且分为三组。我们的目标是定义类别边界，即二维空间中的直线。


=== 12.3.1　糖尿病数据


我们来看看能否根据 #raw("diabetes"); 数据中的 #raw("sspg"); 和 #raw("glucose"); 变量来预测 #raw("group");。先对数据进行可视化总是一个好主意（图 12.5）。


```r
ggdb = ggplot(mapping = aes(x = sspg, y = glucose)) +
  geom_point(aes(colour = group), data = diabetes)
ggdb
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-scatterdiabetes-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.5　#raw("diabetes"); 数据中两个变量的散点图。每个点代表一个样本，颜色表示 #raw("group"); 变量中编码的糖尿病类型。]]
]


我们将从一种称为#strong[线性判别分析];（#strong[LDA];）的方法开始。该方法分类的基石，许多更复杂（有时也更强大）的算法其实都只是 LDA 的推广。


```r
library("MASS")
diabetes_lda = lda(group ~ sspg + glucose, data = diabetes)
diabetes_lda
```


```
Call:
lda(group ~ sspg + glucose, data = diabetes)

Prior probabilities of groups:
   normal  chemical     overt 
0.5241379 0.2482759 0.2275862 

Group means:
             sspg   glucose
normal   114.0000  349.9737
chemical 208.9722  493.9444
overt    318.8788 1043.7576

Coefficients of linear discriminants:
                LD1         LD2
sspg    0.005036943 -0.01539281
glucose 0.005461400  0.00449050

Proportion of trace:
   LD1    LD2 
0.9683 0.0317 
```


```r
ghat = predict(diabetes_lda)$class
table(ghat, diabetes$group)
```


```
          
ghat       normal chemical overt
  normal       69       12     1
  chemical      7       24     6
  overt         0        0    26
```


```r
mean(ghat != diabetes$group)
```


```
[1] 0.1793103
```


#callout("warning", [问题 12.1])[
上面输出中的各个部分分别是什么含义？

]


现在，让我们将 LDA 的结果可视化。我们将绘制三个组各自的预测区域。做法是创建一个网格点阵，并对每个点应用我们的预测规则。随后我们还会更深入地探究 LDA 的机制，绘制类别中心（#raw("diabetes_lda$means");）以及与拟合协方差矩阵（#raw("diabetes_lda$scaling");）相对应的椭圆。组装这幅可视化图需要我们编写一些代码。


```r
make1Dgrid = function(x) {
  rg = grDevices::extendrange(x)
  seq(from = rg[1], to = rg[2], length.out = 100)
}
```


设置用于预测的点，即一个覆盖数据范围的 $100 times 100$ 网格。


```r
diabetes_grid = with(diabetes,
  expand.grid(sspg = make1Dgrid(sspg),
              glucose = make1Dgrid(glucose)))
```


进行预测。


```r
diabetes_grid$ghat =
  predict(diabetes_lda, newdata = diabetes_grid)$class
```


各组的中心。


```r
centers = diabetes_lda$means
```


计算椭圆。我们从单位圆（用 360 条边的多边形近似）出发，并应用 LDA 输出中相应的仿射变换。


```r
unitcircle = exp(1i * seq(0, 2*pi, length.out = 360)) |>
          (\(z) cbind(Re(z), Im(z)))() 
ellipse = unitcircle %*% solve(diabetes_lda$scaling) |> as_tibble()
```


三个椭圆，每个组中心对应一个。


```r
library("dplyr")
ellipses = lapply(rownames(centers), function(gr) {
  mutate(ellipse,
     sspg    = sspg    + centers[gr, "sspg"],
     glucose = glucose + centers[gr, "glucose"],
     group   = gr)
}) |> bind_rows()
```


现在我们可以绘图了（图 12.6）。


```r
ggdb + geom_raster(aes(fill = ghat),
            data = diabetes_grid, alpha = 0.25, interpolate = TRUE) +
    geom_point(data = as_tibble(centers), pch = "+", size = 8) +
    geom_path(aes(colour = group), data = ellipses) +
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = c(0, 0))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-modeldiabetes-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.6　与图 12.5 相同，但显示了 LDA 模型的分类区域。三个椭圆代表各类的中心以及 LDA 模型的协方差矩阵；注意只有一个协方差矩阵，对三个类别都是相同的。因此三个类别对应的椭圆大小和方向也相同，只有中心位置不同。它们代表类别归属概率相等的等值线。]]
]


#callout("warning", [问题 12.2])[
为什么 #emph[chemical]; 与 #emph[overt]; 的预测区域之间的边界不垂直于两组中心之间的连线？

]


#callout("note", [解答])[
如果这些椭圆是圆形，边界就会垂直。一般而言，边界与类别概率相等的等值线相切，由于等值线呈椭圆形，边界通常不垂直于中心之间的连线。

]


#callout("warning", [问题 12.3])[
对于二维平面中远离所有聚类中心的那些区域，你会对预测有多大的信心？

]


#callout("note", [解答])[
远离任何聚类中心的预测应当审慎评估，因为这相当于向 LDA 模型可能表现不佳、和/或附近可能没有训练数据来支持预测的区域进行外推。对于任意给定的点，我们可以用其到最近中心的距离作为预测置信度的度量；不过我们将会看到，基于重抽样和交叉验证的方法提供了更通用、通常也更可靠的度量手段。

]


#callout("warning", [问题 12.4])[
为什么 #emph[normal]; 和 #emph[chemical]; 的预测区域之间的边界不是位于两类中心的正中间，而是偏向 #emph[normal]; 一侧？提示：看看 #raw("lda"); 的 #raw("prior"); 参数。改用均匀先验再试一次。

]


#callout("note", [解答])[
下面这段代码的结果如图 12.7 所示。后缀 #raw("_up"); 是“均匀先验”（uniform prior）的缩写。


```r
diabetes_up = lda(group ~ sspg + glucose, data = diabetes,
  prior = (\(n) rep(1/n, n)) (nlevels(diabetes$group)))

diabetes_grid$ghat_up =
  predict(diabetes_up, newdata = diabetes_grid)$class

stopifnot(all.equal(diabetes_up$means, diabetes_lda$means))

ellipse_up  = unitcircle %*% solve(diabetes_up$scaling) |> as_tibble()
ellipses_up = lapply(rownames(centers), function(gr) {
  mutate(ellipse_up,
     sspg    = sspg    + centers[gr, "sspg"],
     glucose = glucose + centers[gr, "glucose"],
     group   = gr)
}) |> bind_rows()

ggdb + geom_raster(aes(fill = ghat_up),
            data = diabetes_grid, alpha = 0.4, interpolate = TRUE) +
    geom_point(data = data.frame(centers), pch = "+", size = 8) +
    geom_path(aes(colour = group), data = ellipses_up) +
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = c(0, 0))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-diabetes-lda-uniform-prior-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.7　与图 12.6 相同，但使用了均匀的类别先验。]]
]


#raw("stopifnot"); 这一行证实了类别中心是相同的，因为它们不依赖于先验。而联合协方差则不然。

]


#callout("warning", [问题 12.5])[
图 12.6 和图 12.7 同时展示了拟合的 LDA 模型（通过椭圆）和预测区域（通过区域着色）。这个可视化中哪一部分是各类分类方法通用的，哪一部分是方法特有的？

]


#callout("note", [解答])[
预测区域对任何分类方法都可以展示，包括“黑箱”方法。而图 12.6 和图 12.7 中的聚类中心和椭圆则是方法特有的。

]


#callout("warning", [问题 12.6])[
如果我们使用全部 5 个变量，而不仅仅用 #raw("glucose"); 和 #raw("sspg");，预测准确率会有什么差别？

]


#callout("note", [解答])[
```r
diabetes_lda5 = lda(group ~ rw + fpg + glucose + sspg + insulin, data = diabetes)
diabetes_lda5
```


```
Call:
lda(group ~ rw + fpg + glucose + sspg + insulin, data = diabetes)

Prior probabilities of groups:
   normal  chemical     overt 
0.5241379 0.2482759 0.2275862 

Group means:
                rw       fpg   glucose     sspg  insulin
normal   0.9372368  91.18421  349.9737 114.0000 172.6447
chemical 1.0558333  99.30556  493.9444 208.9722 288.0000
overt    0.9839394 217.66667 1043.7576 318.8788 106.0000

Coefficients of linear discriminants:
                  LD1          LD2
rw       1.3624356881 -3.784142444
fpg     -0.0336487883  0.036633317
glucose  0.0125763942 -0.007092017
sspg     0.0042431866  0.001134070
insulin -0.0001022245 -0.006173424

Proportion of trace:
   LD1    LD2 
0.8812 0.1188 
```


```r
ghat5 = predict(diabetes_lda5)$class
table(ghat5, diabetes$group)
```


```
          
ghat5      normal chemical overt
  normal       73        5     1
  chemical      3       31     5
  overt         0        0    27
```


```r
mean(ghat5 != diabetes$group)
```


```
[1] 0.09655172
```

]


#callout("warning", [问题 12.7])[
不要通过网格点分类来近似预测区域，而是直接由线性判定的系数显式计算出分隔线。

]


#callout("note", [解答])[
参见 #raw("( Hastie et al. 2008 )"); 中的 4.3 节，式 (4.10)。

]


=== 12.3.2　从基因表达预测胚胎细胞状态


假设我们已经知道四个基因 #emph[FN1];、#emph[TIMD2];、#emph[GATA4]; 和 #emph[SOX7]; 与该分类任务相关#footnote[在本章后面，我们将看到可以去掉这一假设、对所有可用特征进行筛选的方法。];。我们想构建一个分类器来预测发育时间（胚胎天数：E3.25、E3.5、E4.5）。我们加载数据并选出对应的四个探针。


```r
library("Hiiragi2013")
data("x")
probes = c("1426642_at", "1418765_at", "1418864_at", "1416564_at")
embryoCells = t(Biobase::exprs(x)[probes, ]) |> as_tibble() |>
  mutate(Embryonic.day = x$Embryonic.day) |>
  dplyr::filter(x$genotype == "WT")
```


我们可以使用与该微阵列配套的 Bioconductor 注释包来验证这些探针确实对应目标基因。


```r
annotation(x)
```


```
[1] "mouse4302"
```


```r
library("mouse4302.db")
anno = AnnotationDbi::select(mouse4302.db, keys = probes,
                             columns = c("SYMBOL", "GENENAME"))
anno
```


```
     PROBEID SYMBOL                                            GENENAME
1 1426642_at    Fn1                                       fibronectin 1
2 1418765_at  Timd2 T cell immunoglobulin and mucin domain containing 2
3 1418864_at  Gata4                              GATA binding protein 4
4 1416564_at   Sox7                SRY (sex determining region Y)-box 7
```


```r
mt = match(anno$PROBEID, colnames(embryoCells))
colnames(embryoCells)[mt] = anno$SYMBOL
```


现在我们可以用成对散点图（图 12.8）来可视化这些数据了。


```r
library("GGally")
ggpairs(embryoCells, mapping = aes(col = Embryonic.day),
  columns = anno$SYMBOL, upper = list(continuous = "points"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-HiiragiFourGenesPairs-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.8　判别基因的表达值，颜色表示预测目标 Embryonic.day。]]
]


现在我们可以对这些数据调用 #raw("lda");。作为判别变量的线性组合 #raw("LD1"); 和 #raw("LD2"); 保存在 #raw("lda"); 输出结果的 #raw("ed_lda$scaling"); 槽中。


```r
ec_lda = lda(Embryonic.day ~ Fn1 + Timd2 + Gata4 + Sox7,
             data = embryoCells)
round(ec_lda$scaling, 1)
```


```
       LD1  LD2
Fn1   -0.2  0.4
Timd2  0.5  0.0
Gata4 -0.1  0.6
Sox7  -0.7 -0.5
```


为了在图 12.9 中可视化学习到的模型，我们需要在两个新坐标 LD1 和 LD2 的空间中扩展网格，从而构建预测区域及其边界。


```r
ec_rot = predict(ec_lda)$x |> as_tibble() |>
           mutate(ed = embryoCells$Embryonic.day)
ec_lda2 = lda(ec_rot[, 1:2], predict(ec_lda)$class)
ec_grid = with(ec_rot, expand.grid(
  LD1 = make1Dgrid(LD1),
  LD2 = make1Dgrid(LD2)))
ec_grid$edhat = predict(ec_lda2, newdata = ec_grid)$class
ggplot() +
  geom_point(aes(x = LD1, y = LD2, colour = ed), data = ec_rot) +
  geom_raster(aes(x = LD1, y = LD2, fill = edhat),
            data = ec_grid, alpha = 0.4, interpolate = TRUE) +
  scale_x_continuous(expand = c(0, 0)) +
  scale_y_continuous(expand = c(0, 0)) +
  coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-edcontour-1-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.9　Embryonic.day 的 LDA 分类区域。]]
]


#callout("warning", [问题 12.8])[
使用二次判别分析（#raw("qda");）重复上述分析。你发现边界的形状有什么不同？

]


#callout("note", [解答])[
见下方代码和图 12.10。


```r
library("gridExtra")

ec_qda = qda(Embryonic.day ~ Fn1 + Timd2 + Gata4 + Sox7,
             data = embryoCells)

variables = colnames(ec_qda$means)
pairs = combn(variables, 2)
lapply(seq_len(ncol(pairs)), function(i) {
  grid = with(embryoCells,
    expand.grid(x = make1Dgrid(get(pairs[1, i])),
                y = make1Dgrid(get(pairs[2, i])))) |>
    `colnames<-`(pairs[, i])

  for (v in setdiff(variables, pairs[, i]))
    grid[[v]] = median(embryoCells[[v]])

  grid$edhat = predict(ec_qda, newdata = grid)$class

  x <- pairs[1,i]
  y <- pairs[2,i]
  ggplot() + 
    geom_point(
      data = embryoCells,
      aes(x = .data[[x]], y = .data[[y]], colour = Embryonic.day)
    ) +
    geom_raster(
      aes(x = .data[[x]], y = .data[[y]], fill = edhat),
      data = grid, alpha = 0.4, interpolate = TRUE
    ) +
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = c(0, 0)) +
    coord_fixed() +
    if (i != ncol(pairs)) theme(legend.position = "none")
}) |> (\(g) grid.arrange(grobs = g, ncol = 2))()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-qdamouse-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.10　小鼠细胞数据的 QDA。图中展示了四个特征的所有两两散点图。在每个图中，另外两个特征均取中位数。]]
]

]


#callout("warning", [问题 12.9])[
如果在 Hiiragi 数据集中使用多得多的基因（比如前 1000 个）来调用 #raw("lda"); 或 #raw("qda");，会发生什么？

]


#callout("note", [解答])[
```r
lda(t(Biobase::exprs(x))[, 1:1000], x$Embryonic.day)
```


```r
warnings()
qda(t(Biobase::exprs(x))[, 1:1000], x$Embryonic.day)
```


```
Error in `qda.default()`:
! some group is too small for 'qda'
```


#raw("lda"); 函数能够拟合出一个模型，但会（通过警告信息）抱怨变量数多于重复样本数这一事实——这意味着这些变量之间不是线性独立的，因而彼此冗余。#raw("qda"); 函数则会报错中止，因为参数如此之多的 QDA 模型无法从现有数据中拟合出来（至少在不引入进一步假设的情况下是如此，例如某种正则化，而它并不具备这种能力）。

]


== 12.4　机器学习与死记硬背式学习


计算机非常擅长记忆事实。在最坏的情况下，机器学习算法不过是实现这一目标的一种迂回方式#footnote[不那么迂回的方式是数据库技术。];。然而，统计学习的核心目标是#emph[泛化能力];（generalizability）。我们希望算法能够泛化，即从给定数据进行内插和外推，从而对未来数据做出良好的预测。


我们来看下面的例子。我们为 #raw("n"); 个对象生成随机数据（#raw("rnorm");），特征数目各不相同（由 #raw("p"); 给出）。我们在这些数据上训练一个 LDA，并计算#strong[错误分类率];（misclassification rate），即预测出错的次数所占的比例（#raw("pred != resp");）。


```r
p = 2:21
n = 20

mcl = lapply(p, function(pp) {
  replicate(100, {
    xmat = matrix(rnorm(n * pp), nrow = n)
    resp = sample(c("apple", "orange"), n, replace = TRUE)
    fit  = lda(xmat, resp)
    pred = predict(fit)$class
    mean(pred != resp)
  }) |> mean() |> (\(x) tibble(mcl = x, p = pp))()
}) |> bind_rows()
```


```r
ggplot(mcl, aes(x = p, y = mcl)) + 
  geom_line() + geom_point() +
  ylab("Misclassification rate")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-learnbyheart-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.11　应用于随机数据的 LDA 的错误分类率。在观测数 #raw("n"); 保持不变（为 20）的情况下，我们将特征数 #raw("p"); 从 2 一直增加到 21。当 #raw("p"); 接近 20 时，错误分类率几乎降为零。此时 LDA 模型变得过于复杂、参数过多，以至于能够把这些随机标签“背”下来。（当 #raw("p"); 进一步增大时，“性能”又会有所下降，这显然是由于此处所用 #raw("lda"); 实现的数值特性所致。）]]
]


#callout("warning", [问题 12.10])[
上面代码中的 #raw("replicate"); 循环起什么作用？如果省略它（或者把 100 换成 1），会发生什么？

]


#callout("note", [解答])[
对于每一次单独的重复实验，曲线都是图 12.11 的一个噪声更大的版本。将 100 次重复实验测得的错分率取平均，可以使估计更加稳定。由于我们使用的是模拟数据，所以可以这样做。

]


图 12.11 似乎暗示，只要模型足够复杂，即参数足够多，我们就能从随机数据中完美地预测随机标签。我们该如何摆脱这个荒谬的结论？上述代码的问题在于，模型性能是在训练它的同一份数据上评估的。这通常会导致正向偏倚，正如你在这个极端例子中所看到的那样。如何克服这个问题？关键思路是：在与训练模型所用的数据不同的数据上评估模型性能。


=== 12.4.1　交叉验证


一种朴素的做法是把数据分成两半，用前一半进行学习（“训练”），用后一半进行评估（“测试”）。事实证明，这种做法既存在不必要的高变异性，也不必要地低效。说它变异性高，是因为只做一次数据划分，结果就会在很大程度上受划分方式偶然性的影响。更好的做法似乎是多次划分并取平均，这样能得到更稳定的结果。说它低效，是因为机器学习算法的性能取决于观测值的数量，而在一半数据上测得的性能很可能#footnote[除非我们的数据多到绰绰有余、划分与否无关紧要。];比使用全部数据时更差。因此，更好的做法是使用规模不等的训练数据和测试数据。在极端情况下，我们用 $n - 1$ 个观测值进行训练，用剩下的一个进行测试。对所有观测值都照此处理后，我们就可以对性能指标取平均。这种方法称为#strong[留一法交叉验证];（leave-one-out cross-validation）。


#aside-note[关于这些权衡的进一步讨论，参见 #raw("Hastie et al. ( 2008 )"); 所著书中《模型评估与选择》（Model Assessment and Selection）一章。]


另一种方法是 #strong[$k$ 折交叉验证];，即将观测值反复划分为大小约为 $n ( k - 1 ) \/ k$ 的训练集和大小约为 $n \/ k$ 的测试集。这两种方法各有优劣，并不存在普适的最佳选择。留一法的优点是用于训练的数据量接近可用的最大数据量；当样本量受限、对算法而言“每一点数据都很重要”时，这一点尤为重要。留一法的缺点是各个训练集都非常相似，因此可能无法充分模拟新数据集出现时预期会发生的抽样变化。当 $n$ 较大时，留一法交叉验证可能不必要地耗时。


```r
estimate_mcl_loocv = function(x, resp) {
  vapply(seq_len(nrow(x)), function(i) {
    fit  = lda(x[-i, ], resp[-i])
    ptrn = predict(fit, newdata = x[-i,, drop = FALSE])$class
    ptst = predict(fit, newdata = x[ i,, drop = FALSE])$class
    c(train = mean(ptrn != resp[-i]), test = (ptst != resp[i]))
  }, FUN.VALUE = numeric(2)) |> rowMeans() |> t() |> as_tibble()
}

xmat = matrix(rnorm(n * last(p)), nrow = n)
resp = sample(c("apple", "orange"), n, replace = TRUE)

mcl = lapply(p, function(k) {
  estimate_mcl_loocv(xmat[, 1:k], resp)
}) |> bind_rows() |> data.frame(p) |> melt(id.vars = "p")
```


```r
ggplot(mcl, aes(x = p, y = value, col = variable)) + geom_line() +
  geom_point() + ylab("Misclassification rate")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-mclcv-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.12　交叉验证：将 LDA 应用于随机数据，并在未用于学习的测试数据上评估时，错分率在 0.5 附近波动，与 #raw("p"); 无关。图中还显示了训练数据上的错分率，其表现与我们在图 12.11 中已经看到的情况类似。]]
]


结果如图 12.12 所示。


#callout("warning", [问题 12.11])[
为什么图 12.12 中的曲线比图 12.11 中的更不稳定（“弯弯曲曲”）？如何克服这一问题？

]


#callout("note", [解答])[
图 12.12 只用了一个数据集（#raw("xmat");、#raw("resp");）来计算，而图 12.11 使用的是在一个 #raw("replicate"); 循环中生成的数据。你可以类似地扩展上面的代码，在许多重复模拟数据集上对错分率曲线取平均。

]


=== 12.4.2　维数灾难


在 12.4.1 节中，我们已经在随机数据上看到了过拟合和交叉验证，但如果实际上确实存在相关的类别分离，情况又会如何？


```r
p   = 2:20
mcl = replicate(100, {
  xmat = matrix(rnorm(n * last(p)), nrow = n)
  resp = sample(c("apple", "orange"), n, replace = TRUE)
  xmat[, 1:6] = xmat[, 1:6] + as.integer(factor(resp))

  lapply(p, function(k) {
    estimate_mcl_loocv(xmat[, 1:k], resp)
  }) |> bind_rows() |> cbind(p = p) |> melt(id.vars = "p")
}, simplify = FALSE) |> bind_rows()
```


```r
mcl = group_by(mcl, p, variable) |> summarise(value = mean(value))

ggplot(mcl, aes(x = p, y = value, col = variable)) + geom_line() +
   geom_point() + ylab("Misclassification rate")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-curseofdim-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.13　随着模型中纳入的特征数量增加，错分率起初会改善；而当我们开始纳入越来越多无关的特征时，错分率又会再次上升，因为我们是在拟合噪声。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/BiasVarianceTradeoff.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.14　图 12.13 的理想化版本，来自 #raw("Hastie et al. ( 2008 )");。机器学习中一个反复出现的目标，就是在方差与偏差的权衡中找到最佳平衡点。]]
]


结果如图 12.13 所示。两组的中心是 $bb(R)^20$ 中的向量，坐标分别为 $( 1 \, 1 \, 1 \, 1 \, 1 \, 1 \, 0 \, 0 \, 0 \, . . . )$（苹果）和 $( 2 \, 2 \, 2 \, 2 \, 2 \, 2 \, 0 \, 0 \, 0 \, . . . )$（橙子），最优决策边界是与两组中心连线正交的超平面。当 $p$ 小于 $6$ 时，决策规则无法到达这个超平面——它是有偏的。因此错分率并非最优，且随 $p$ 的增大而下降。但当 $p$ 大于 $6$ 时会发生什么？该算法原则上能够对最优超平面建模，本不应被额外的特征干扰。问题在于，它确实会被干扰。进入数据集的额外特征越多，其中一个或多个特征碰巧在训练数据中#emph[看起来像];是很好的判别特征的概率就越高——结果只会误导分类器，降低其在测试数据上的表现。稍后我们将看到如何使用惩罚方法来（尝试）控制这一问题。


#strong[维数灾难];这一术语由 #raw("Bellman ( 1961 )"); 提出。它指的是这样一个事实：高维空间即使不是完全不可能，也很难被彻底采样。例如，要用间距为 0.1 的网格点覆盖一个边长为 1 的二维正方形，我们需要 $10^2 = 100$ 个点；而在 100 维中，我们需要 $10^100$ 个点——这比#link("https://en.wikipedia.org/wiki/Eddington_number")[宇宙中质子的数量];还要多。在基因组学中，我们常常要针对具有数千个特征的数据拟合模型。此外，我们关于点与点之间距离、以及体积与其表面积之间关系的直觉，在高维情形下也会失效。在接下来的几个问题中，我们将探索高维空间的一些奇特性质。


#callout("warning", [问题 12.12])[
假设你有一个数据集，包含 1 000 000 个数据点，维度为 $p$。数据均匀分布在单位超立方体中（即所有特征都位于区间 $[ 0 \, 1 ]$ 内）。作为 $p$ 的函数，一个预期恰好包含其中 10 个点的超立方体的边长是多少？

]


#callout("note", [解答])[
见图 12.15。


```r
sideLength = function(p, pointDensity = 1e6, pointsNeeded = 10)
  (pointsNeeded / pointDensity) ^ (1 / p)
ggplot(tibble(p = 1:400, sideLength = sideLength(p)),
       aes(x = p, y = sideLength)) + geom_line(col = "red") +
  geom_hline(aes(yintercept = 1), linetype = 2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-cursedimans1-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.15　在 100 万个均匀分布的点中，期望包含 10 个点的 $p$ 维超立方体的边长，作为维度 $p$ 的函数。当 $p = 1$ 时，这个边长相当小，即 $10 \/ 10^6 = 10^(- 5)$；而当 $p$ 较大时，它会趋近于 1，也就是说，与每个特征的取值范围相同。这意味着包含 10 个点的“局部邻域”所覆盖的数据范围几乎与整个数据集相同。]]
]

]


接下来，我们来看特征空间内部区域与其边界区域之间的关系。一般而言，在特征空间边界处进行预测比在其内部更困难，因为这往往涉及外推而非内插。在下一个问题中，你将看到这种困难如何随特征空间维数的增加而急剧加剧。


#callout("warning", [问题 12.13])[
单位立方体中与任一表面距离小于 0.01 的部分占其总体积的比例是多少？该比例如何随维数变化？

]


#callout("note", [解答])[
参见下面的代码和图 12.16。


```r
tibble(
  p = 1:400,
  volOuterCube = 1 ^ p,
  volInnerCube = 0.98 ^ p,  # 0.98 = 1 - 2 * 0.01
  `V(shell)` = volOuterCube - volInnerCube) |>
ggplot(aes(x = p, y =`V(shell)`)) + geom_line(col = "blue")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-cursedimans2-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.16　单位立方体总体积中位于其“外壳”内的比例（此处操作化定义为与表面距离小于 0.01 的那些点）随维数 $p$ 的变化。]]
]

]


#callout("warning", [问题 12.14])[
单位超立方体中随机选取的两点之间的距离，其变异系数（标准差与平均值之比）如何随维数变化？

]


#callout("note", [解答])[
我们通过模拟来解决这个问题。在超立方体中生成 #raw("n"); 对随机点（#raw("x1");、#raw("x2");），并计算它们的欧氏距离。见图 12.17。这一结果也可以由中心极限定理预测得到。


```r
n = 1000
df = tibble(
  p = round(10 ^ seq(0, 4, by = 0.25)),
  cv = vapply(p, function(k) {
    x1 = matrix(runif(k * n), nrow = n)
    x2 = matrix(runif(k * n), nrow = n)
    d = sqrt(rowSums((x1 - x2)^2))
    sd(d) / mean(d)
  }, FUN.VALUE = numeric(1)))
ggplot(df, aes(x = log10(p), y = cv)) + geom_line(col = "orange") +
  geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-cursedimans3-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.17　单位超立方体中随机选取的点之间距离的变异系数（CV）随维数的变化。随着维数增加，每个点与其他点的距离都差不多：距离之间几乎不再有变异。]]
]

]


== 12.5　目标函数


在图 12.11–12.13 中，我们已经见过用#strong[错分类率];（MCR）来评估分类性能。其总体版本定义为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("MCR") = upright("E") [𝟙_(hat(y) eq.not y)] \, upright("MCR") = upright("E") [𝟙_(hat(y) eq.not y)] \,
$, text(size: 9pt)[(12.1)])]



对于有限样本


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(upright("MCR")) = 1 / n sum_(i = 1)^n 𝟙_(hat(y_i) eq.not y_i) .
$, text(size: 9pt)[(12.2)])]



这并不是我们唯一能做的选择。也许我们更在意把苹果误判为橙子，而不是相反，这时可以在式 12.2 的求和（或式 12.1 的积分）中引入依赖于错误类型的权重来体现这一点。如果类别多于两类，情况还会更加复杂。通常我们希望看到完整的#strong[混淆表];（confusion table），可以通过以下方式得到：


```r
table(truth, response)
```


一个重要的特例是代价不对称的二元分类——比如想想医学检测。此时，#strong[灵敏度];（sensitivity，又称#strong[真阳性率];或#strong[召回率];，recall）与把健康人误判为病人的错误有关，而#strong[特异度];（specificity，或#strong[真阴性率];）则取决于把病人误判为健康人的概率。通常存在一个可以上下调节的单一参数（例如某个阈值），从而在灵敏度与特异度之间进行权衡（等价地，也就是在两类错误之间进行权衡）。在这些情况下，我们通常不满足于只了解分类器在某个单一阈值下的表现，而是想了解在多个（或所有）阈值下的表现。这就引出了#strong[受试者工作特征];（#strong[ROC];）曲线或#strong[精确率-召回率];曲线。


#callout("warning", [问题 12.15])[
各类别的误分类率与灵敏度和特异度之间的确切关系是什么？

]


#callout("note", [解答])[
灵敏度即真阳性率，为


$
upright("TPR") = upright("TP") / upright("P") \,
$



其中 $upright("TP")$ 是真阳性的数量，$upright("P")$ 是所有阳性的数量。特异度即真阴性率，为


$
upright("SPC") = upright("TN") / upright("N") \,
$



其中 $upright("TN")$ 是真阴性的数量，$upright("N")$ 是所有阴性的数量。另见 #link("https://en.wikipedia.org/wiki/Sensitivity_and_specificity")[https:\/\/en.wikipedia.org/wiki/Sensitivity\_and\_specificity];

]


另一种代价函数可以由#strong[Jaccard 指数];计算得到，我们在第 5 章中已经见过它。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
J ( A \, B ) = frac(\| thin A inter B thin \|, \| thin A union B thin \|) \,
$, text(size: 9pt)[(12.3)])]



其中 $A$ 是真实类别为 1 的观测集合（$A = { i thin \| thin y_i = 1 }$），$B$ 是预测类别为 1 的观测集合。数值 $J$ 介于 0 和 1 之间，$J$ 越大，表明两个集合的重叠程度越高。注意，$J$ 不依赖于真实类别和预测类别都为 0 的观测数量——因此它特别适合用来衡量那些试图发现稀有事件的方法的性能。


我们还可以考虑概率形式的类别预测，即形如 $hat(P) ( Y thin \| thin X )$ 的预测。在这种情况下，一种可行的风险函数可以通过考察真实概率分布与估计概率分布之间的距离来得到。对于两类情形，有限样本版本的 $log upright("loss")$ 为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
log upright("loss") = - 1 / n sum_(i = 1)^n y_i log ( hat(p)_i ) + ( 1 - y_i ) log ( 1 - hat(p)_i ) \,
$, text(size: 9pt)[(12.4)])]



其中 $hat(p)_i in [ 0 \, 1 ]$ 是预测值，$y_i in { 0 \, 1 }$ 是真实值。


对于连续的响应变量（回归问题），一个自然的选择是#strong[均方误差];（#strong[MSE];），即误差平方的平均值：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(upright("MSE")) = 1 / n sum_(i = 1)^n ( hat(Y)_i - Y_i )^2 .
$, text(size: 9pt)[(12.5)])]



总体版本的定义方式类似，只需像公式 12.1 和 12.2 那样把求和换成积分。


统计学家对公式 12.1—12.5 这类函数有多种称呼（取决于语境和偏好），如#strong[风险函数];、#strong[代价函数];、#strong[目标函数];#footnote[甚至有一个专门用于评估统计学习器的 R 包，名为 #strong[#link("https://cran.r-project.org/web/packages/metrics/")[metrics];];。];。


== 12.6　方差–偏差权衡


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch12/TargetBias.png", height: 6cm),
    image("../figures/ch12/TargetVariance.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.18　在靶心图（a）中，估计值系统性地偏离目标，但偏离方式相当可重复。绿色线段表示偏差。在靶心图（b）中，估计值是无偏的，因为它们 centered 在正确的位置，但方差很大。我们之所以能区分这两种情形，是因为我们看到了多次射击的结果。如果只有一次射击且未命中靶心，我们就很难判断这是由偏差还是方差造成的。]]
]


有一个重要事实有助于我们理解选择统计学习模型时的各种权衡：MSE 是两项之和，而我们所能做的选择往往会使其中一项下降的同时另一项上升。偏差衡量的是所有不同估计值的平均与真值之间的差异，而方差衡量的是单个估计值偏离平均值的程度（图 12.18）。在实际应用中，我们往往只有一次机会，因此“可靠地接近目标”可能胜过“长期平均正好命中，但今天却差得很远”。该分解


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("MSE") = underbrace(upright("Var") ( hat(Y) ), upright("方差")) + underbrace(bb(E) [ hat(Y) - Y ]^2, upright("偏差"))
$, text(size: 9pt)[(12.6)])]



可以通过简单的代数推导得到。


在尝试最小化 MSE 时，重要的是要认识到，有时我们可以付出少量偏差的代价来大幅降低方差，从而整体上改善 MSE。我们在第 8 章已经遇到过收缩估计。在分类问题中（即响应变量为类别变量时），使用的目标函数不同于 MSE，而且通常不存在公式 12.6 那样直接的分解。好消息是，与连续响应的情形相比，我们通常可以用偏差换方差，走得更远。这是因为响应变量的离散性会吸收某些偏差 #raw("( Friedman 1997 )");，使得更高偏差的代价几乎为零，而我们仍然能获得更小方差带来的好处。


=== 12.6.1　惩罚


在高维统计中，我们始终被方差所困扰：数据总是不足以拟合所有可能的参数。高维统计中最富有成效的思想之一就是#strong[惩罚];：一种主动控制并利用方差–偏差权衡的工具。惩罚是更大的一类正则化方法的组成部分，这些方法用于确保估计的稳定性。


虽然可以把 LDA 推广到高维情形 #raw("( Clemmensen et al. 2011 ; Witten and Tibshirani 2011 )");，但事实证明逻辑回归是一种更一般的方法#footnote[它符合我们在第 8 章中遇到的广义线性模型框架。];，因此我们现在改用逻辑回归，借助 #strong[#link("https://cran.r-project.org/web/packages/glmnet/")[glmnet];]; 包。


对于多项分布——或者在只有两类这一特殊情形下为二项分布——的 logistic 回归模型，$k$ 类与另一类之间的后验对数几率（log-odds）可以写成如下形式（更完整的介绍参见 #raw("Hastie et al. ( 2008 )"); 著作中关于 #emph[Logistic Regression]; 的章节）：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
log frac(P ( Y = i thin \| thin X = x ), P ( Y = k thin \| thin X = x )) = beta_i^0 + beta_i x \,
$, text(size: 9pt)[(12.7)])]



其中 $i = 1 \, . . . \, k - 1$ 枚举各个不同的类别，而第 $k$ 类被选作参照。数据矩阵 $x$ 的维度为 $n times p$，其中 $n$ 是观测数，$p$ 是特征数。$p$ 维向量 $beta_i$ 决定了第 $i$ 类相对于第 $k$ 类的分类几率如何依赖于 $x$。数值 $beta_i^0$ 是截距，除其他因素外，还取决于各类别的先验概率。除了对数几率 12.7（即类别概率之比）之外，我们也可以为类别概率本身写出一个等价的模型；而且这里选用第 $k$ 类作为参照只是一个任意的选择，因为在该选择下模型估计是等变的 #raw("( Hastie et al. 2008 )");。模型通过最大化对数似然 $cal(l) ( beta \, beta^0 \; x )$ 来拟合，其中 $beta = ( beta_1 \, . . . \, beta_(k - 1) )$，$beta^0$ 同理。


到目前为止一切顺利。但随着 $p$ 变大，由于数据中随机抽样的偶然因素，某些估计值严重偏离目标的可能性越来越大（回想图 12.1）。即使向量 $beta_i$ 的每个单独坐标的误差分布都是有界的，情况也是如此：坐标越多，即 $p$ 越大，出现某个坐标落在远端尾部的概率就越高。


一个相关的问题也可能出现，不是在 12.7 中，而是在其他非线性模型中：当模型维度 $p$ 增加而样本量 $n$ 保持不变时，似然曲面在其最大值附近变得越来越平坦，模型参数的最大似然估计变得越来越不稳定。最终，最大值不再是一个点，而是一个子流形，最大似然估计变得不可辨识。这两种局限都可以通过修改目标函数来克服：我们不最大化纯粹的对数似然，而是最大化它的一个带惩罚的版本，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(beta) = arg max_beta cal(l) ( beta \, beta^0 \; x ) + lambda "pen" ( beta ) \,
$, text(size: 9pt)[(12.8)])]



其中 $lambda gt.eq 0$ 是一个实数，$"pen"$ 是一个凸函数，称为#strong[惩罚函数];。常用的选择有 $"pen" ( beta ) = \| beta \|^2$（#strong[岭回归];）和 $"pen" ( beta ) = \| beta \|^1$（#strong[lasso];）。


在#strong[弹性网络];（elastic net）中，岭回归和 lasso 通过惩罚函数 $"pen" ( beta ) = ( 1 - alpha ) \| beta \|^1 + alpha \| beta \|^2$ 被混合起来，其中还引入了另一个参数 $alpha in [ 0 \, 1 ]$。关键当然在于如何选择合适的 $lambda$，我们将在下文讨论这个问题。


=== 12.6.2　示例：根据粪便微生物组组成预测结肠癌


#raw("Zeller et al. ( 2014 )"); 研究了 156 人的粪便样本宏基因组测序数据，其中包括结直肠癌患者和无肿瘤的对照。他们的目的是探究能否识别出有助于肿瘤早期检测的生物标志物（某些分类单元的存在或丰度）。这些数据可通过 #link("https://www.bioconductor.org")[Bioconductor]; 的 #strong[ExperimentHub]; 服务获取，标识符为 EH361。


```r
library("ExperimentHub")
eh = ExperimentHub()
zeller = eh[["EH361"]]
```


```r
table(zeller$disease)
```


```

       cancer large_adenoma             n small_adenoma 
           53            15            61            27 
```


#callout("warning", [问题 12.16])[
探索 #raw("eh"); 对象，看看其中还有哪些数据集。

]


#callout("note", [解答])[
在 R 提示符下输入 #raw("eh");，然后仔细查看输出结果。

]


接下来，我们只关注正常样本和癌症样本，把腺瘤样本放到一边。


```r
zellerNC = zeller[, zeller$disease %in% c("n", "cancer")]
```


在开始拟合模型之前，一如既往，先对数据做一些探索是个好主意。首先，我们来看样本注释信息。下面的代码打印出随机抽取的三个样本的数据。（当然，也可以只用 R 函数 #raw("head"); 查看最前面的几个样本，但它们未必能代表整个数据集。）


```r
pData(zellerNC)[ sample(ncol(zellerNC), 3), ]
```


```
                   subjectID age gender bmi country disease tnm_stage
CCIS62794166ST-4-0    FR-780  68   male  23  france  cancer    t3n1m1
CCIS87167916ST-4-0    FR-223  79   male  30  france  cancer    t4n1m1
CCIS17669415ST-4-0    FR-125  72 female  37  france  cancer    t1n0m0
                   ajcc_stage localization     fobt wif-1_gene_methylation_test
CCIS62794166ST-4-0         iv           lc negative                        <NA>
CCIS87167916ST-4-0         iv       rectum positive                    negative
CCIS17669415ST-4-0          i           lc negative                    positive
                   group bodysite ethnicity number_reads
CCIS62794166ST-4-0   crc    stool     white     39333809
CCIS87167916ST-4-0   crc    stool     white     50204707
CCIS17669415ST-4-0   crc    stool     white     69983469
```


接下来，我们探索一下特征名称：


```r
formatfn = function(x)
   gsub("|", "| ", x, fixed = TRUE) |> lapply(strwrap)

rownames(zellerNC)[1:4]
```


```
[1] "k__Bacteria"                  "k__Viruses"                  
[3] "k__Bacteria|p__Firmicutes"    "k__Bacteria|p__Bacteroidetes"
```


```r
rownames(zellerNC)[nrow(zellerNC) + (-2:0)] |> formatfn()
```


```
[[1]]
[1] "k__Bacteria| p__Proteobacteria| c__Deltaproteobacteria|"         
[2] "o__Desulfovibrionales| f__Desulfovibrionaceae| g__Desulfovibrio|"
[3] "s__Desulfovibrio_termitidis"                                     

[[2]]
[1] "k__Viruses| p__Viruses_noname| c__Viruses_noname| o__Viruses_noname|"
[2] "f__Baculoviridae| g__Alphabaculovirus|"                              
[3] "s__Bombyx_mori_nucleopolyhedrovirus|"                                
[4] "t__Bombyx_mori_nucleopolyhedrovirus_unclassified"                    

[[3]]
[1] "k__Bacteria| p__Proteobacteria| c__Deltaproteobacteria|"         
[2] "o__Desulfovibrionales| f__Desulfovibrionaceae| g__Desulfovibrio|"
[3] "s__Desulfovibrio_termitidis| t__GCF_000504305"                   
```


可以看到，这些特征是不同分类学层级上丰度定量结果的混合，从界（#emph[k];ingdom）、门（#emph[p];hylum）一直到种（#emph[s];pecies）。我们本可以只选取其中一部分，但这里我们继续使用全部特征。接下来，我们看看某些特征的分布。这里我们随意选取了两个特征，编号 510 和 527；实际操作中，快速浏览许多这样的图有助于形成整体印象（图 12.19）。


```r
ggplot(melt(Biobase::exprs(zellerNC)[c(510, 527), ]), aes(x = value)) +
    geom_histogram(bins = 25) +
    facet_wrap( ~ Var1, ncol = 1, scales = "free")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-zellerHist-1-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.19　随机选取的两个特征的分布直方图。这些分布高度偏斜，含有大量零值，非零值则呈现一条细长的尾部。]]
]


在最简单的情况下，我们按如下方式拟合模型 12.7。


```r
library("glmnet")
glmfit = glmnet(x = t(Biobase::exprs(zellerNC)),
                y = factor(zellerNC$disease),
                family = "binomial")
```


#raw("glmnet"); 函数的一个显著特点是，它不仅能针对某一个 $lambda$ 取值拟合模型 12.7，而且能同时针对所有可能的 $lambda$ 值进行拟合。现在，我们来看一下，比如 $lambda = 0.04$ 时的预测性能。该函数参数的名称是 #raw("s");：


```r
predTrsf = predict(glmfit, newx = t(Biobase::exprs(zellerNC)),
                   type = "class", s = 0.04)
table(predTrsf, zellerNC$disease)
```


```
        
predTrsf cancer  n
  cancer     51  0
  n           2 61
```


结果不错——但请记住，这是在训练数据上得到的结果，并未使用交叉验证。我们再仔细看看 #raw("glmfit");。#strong[#link("https://cran.r-project.org/web/packages/glmnet/")[glmnet];]; 包提供了一个值得一看的诊断图（图 12.20）。


```r
plot(glmfit, col = RColorBrewer::brewer.pal(8, "Dark2"), lwd = sqrt(3), ylab = "")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-plotglmfit-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.20　#raw("glmfit"); 的正则化路径。]]
]


#callout("warning", [问题 12.17])[
图 12.20 中的 $x$ 轴和 $y$ 轴分别是什么？那些不同的线又是什么？

]


#callout("note", [解答])[
请查阅 #strong[#link("https://cran.r-project.org/web/packages/glmnet/")[glmnet];]; 包中函数 #raw("plot.glmnet"); 的帮助手册页面。

]


让我们回到如何选择参数 $lambda$ 这个问题。我们可以尝试许多不同的 $lambda$ 取值——事实上可以尝试所有可能的取值——在每种情况下用交叉验证评估分类性能，然后选出最优的 $lambda$。


我们可以像 12.4.1 节中 #raw("estimate_mcl_loocv"); 函数那样，通过编写循环来实现。事实证明，#strong[#link("https://cran.r-project.org/web/packages/glmnet/")[glmnet];]; 包已经内置了这一功能，即函数 #raw("cv.glmnet");，我们可以直接使用它来代替。


```r
cvglmfit = cv.glmnet(x = t(Biobase::exprs(zellerNC)),
                     y = factor(zellerNC$disease),
                     family = "binomial")
plot(cvglmfit)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-colonCV-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.21　#raw("cv.glmnet"); 的诊断图：图中展示的是交叉验证预测性能的度量——偏差（deviance），作为 $lambda$ 的函数。虚线竖线标出了 #raw("lambda.min"); 和 #raw("lambda.1se");。]]
]


诊断图如图 12.21 所示。我们可以通过以下代码获取最优值：


```r
cvglmfit$lambda.min
```


```
[1] 0.06998238
```


由于这个值是通过在一条估计曲线上寻找最小值得到的，结果往往是它偏小，也就是说，其隐含的惩罚太弱。#strong[#link("https://cran.r-project.org/web/packages/glmnet/")[glmnet];]; 包的作者推荐了一种启发式做法：改用一个稍大的值，即让性能度量落在最小值 1 个标准误范围之内的最大 $lambda$ 值。


```r
cvglmfit$lambda.1se
```


```
[1] 0.09691764
```


#callout("warning", [问题 12.18])[
当取 $lambda = #h(0em)$#raw("lambda.1se"); 时，混淆表是什么样的？

]


#callout("note", [解答])[
```r
s0 = cvglmfit$lambda.1se
predict(glmfit, newx = t(Biobase::exprs(zellerNC)),type = "class", s = s0) |>
    table(zellerNC$disease)
```


```
        
         cancer  n
  cancer     37  6
  n          16 55
```

]


#callout("warning", [问题 12.19])[
是哪些特征在驱动这个分类？

]


#callout("note", [解答])[
```r
coefs = coef(glmfit)[, which.min(abs(glmfit$lambda - s0))]
topthree = order(abs(coefs), decreasing = TRUE)[1:3]
as.vector(coefs[topthree])
```


```
[1] -41.884114  -6.396031  -1.234294
```


```r
formatfn(names(coefs)[topthree])
```


```
[[1]]
[1] "k__Bacteria| p__Candidatus_Saccharibacteria|"      
[2] "c__Candidatus_Saccharibacteria_noname|"            
[3] "o__Candidatus_Saccharibacteria_noname|"            
[4] "f__Candidatus_Saccharibacteria_noname|"            
[5] "g__Candidatus_Saccharibacteria_noname|"            
[6] "s__candidate_division_TM7_single_cell_isolate_TM7b"

[[2]]
[1] "k__Bacteria| p__Firmicutes| c__Clostridia| o__Clostridiales|"        
[2] "f__Ruminococcaceae| g__Subdoligranulum| s__Subdoligranulum_variabile"

[[3]]
[1] "k__Bacteria| p__Firmicutes| c__Clostridia| o__Clostridiales|"
[2] "f__Lachnospiraceae| g__Lachnospiraceae_noname|"              
[3] "s__Lachnospiraceae_bacterium_7_1_58FAA"                      
```

]


#callout("warning", [问题 12.20])[
如果我们对数据进行变换，比如采用第 5 章中见过的 #raw("asinh"); 变换，结果会有什么变化？

]


#callout("note", [解答])[
见图 12.22。


```r
cv.glmnet(x = t(asinh(Biobase::exprs(zellerNC))),
          y = factor(zellerNC$disease),
          family = "binomial") |> plot()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-colonCVTrsf-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.22　与图 12.21 类似，但对数据使用了 $upright("asinh")$ 变换。]]
]

]


#callout("warning", [问题 12.21])[
在这些数据上取得良好的分类性能，是否意味着这种检测方法已经可以用于筛查和癌症早期检测了？

]


#callout("note", [解答])[
不能。这里的性能是在病例与对照比例大致相当的样本集上测得的，这足以用来探索生物学问题。然而，在实际应用中，病例要稀少得多。要真正实用，该检测方法必须具有高得多的特异性，也就是说，很少在无病的情况下误诊为患病。要确立特异性，需要对大得多的正常样本集进行检验。

]


=== 12.6.3　示例：根据表达谱对小鼠细胞进行分类


图 12.21 和图 12.22 是教科书式的例子，展示了我们通常所期望的（交叉验证）分类性能随模型复杂度（$lambda$）变化的形态。现在让我们回到小鼠胚胎细胞数据。我们将尝试根据基因型对胚胎第 #raw("E3.25"); 天的细胞进行分类。


```r
sx = x[, x$Embryonic.day == "E3.25"]
embryoCellsClassifier = cv.glmnet(t(Biobase::exprs(sx)), sx$genotype,
                family = "binomial", type.measure = "class")
plot(embryoCellsClassifier)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-mousecvglmfit-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.23　小鼠细胞数据中交叉验证误分类错误率随惩罚参数的变化。]]
]


在图 12.23 中我们看到，误分类错误率随 $lambda$（基本上）单调递增，并在 $lambda arrow.r 0$ 时最小，也就是说，完全不施加惩罚时效果最好。


#callout("warning", [问题 12.22])[
这些数据到底是怎么回事？

]


#callout("note", [解答])[
看起来，纳入更多特征、甚至纳入全部特征，都不会损害分类性能。从某种意义上说，这些数据“太容易了”。让我们对所有特征做 $t$ 检验：


```r
mouse_de = genefilter::rowttests(sx, "genotype")
ggplot(mouse_de, aes(x = p.value)) +
  geom_histogram(boundary = 0, breaks = seq(0, 1, by = 0.01))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-mousecellsrowttst-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.24　E3.25 细胞中各基因型之间逐特征 $t$ 检验的 p 值直方图。]]
]


结果如图 12.24 所示，大量基因存在差异表达，因此对类别区分具有信息量。我们还可以使用全部特征计算所有细胞之间的成对距离。


```r
dists = as.matrix(dist(scale(t(Biobase::exprs(x)))))
diag(dists) = +Inf
```


然后对每个细胞确定其最近邻所属的类别


```r
nn = sapply(seq_len(ncol(dists)), function(i) which.min(dists[, i]))
table(x$sampleGroup, x$sampleGroup[nn]) |> `colnames<-`(NULL)
```


```
                 
                  [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
  E3.25             33    0    0    0    3    0    0    0
  E3.25 (FGF4-KO)    1   15    0    1    0    0    0    0
  E3.5 (EPI)         2    0    3    0    6    0    0    0
  E3.5 (FGF4-KO)     0    0    0    8    0    0    0    0
  E3.5 (PE)          0    0    0    0   11    0    0    0
  E4.5 (EPI)         0    0    0    0    2    2    0    0
  E4.5 (FGF4-KO)     1    0    0    0    0    0    9    0
  E4.5 (PE)          0    0    0    0    2    0    0    2
```


使用全部特征时，1 近邻分类器在几乎所有情况下都是正确的，包括 E3.25 野生型与 FGF4-KO 之间的区分。这意味着对于这些数据，正则化或特征选择并没有明显的收益。使用全部特征的局限性可能只有在真正的新数据上才会显现，但这对交叉验证来说是无法触及的。

]


== 12.7　方法的选择非常丰富


到目前为止，我们已经见过三种分类方法：线性判别分析（#raw("lda");）、二次判别分析（#raw("qda");）以及使用弹性网惩罚的 logistic 回归（#raw("glmnet");）。事实上，R 及其扩展包中提供了数百种不同的学习算法#footnote[关于该主题的一本入门书，使用 R 并提供了大量示例和练习，我们推荐 #raw("( James et al. 2013 )");。];。你可以在 CRAN 任务视图 #link("https://cran.r-project.org/web/views/MachineLearning.html")[Machine Learning & Statistical Learning]; 中获得概览。举几个例子：


- 支持向量机：#strong[#link("https://cran.r-project.org/web/packages/e1071/")[e1071];]; 包中的函数 #raw("svm");；#strong[#link("https://cran.r-project.org/web/packages/kernlab/")[kernlab];]; 中的 #raw("ksvm");
- 基于树的方法：#strong[#link("https://cran.r-project.org/web/packages/rpart/")[rpart];];、#strong[#link("https://cran.r-project.org/web/packages/tree/")[tree];];、#strong[#link("https://cran.r-project.org/web/packages/randomForest/")[randomForest];]; 等包
- 提升方法：#strong[#link("https://cran.r-project.org/web/packages/mboost/")[mboost];]; 包中的函数 #raw("glmboost"); 和 #raw("gamboost");
- #strong[#link("https://cran.r-project.org/web/packages/PenalizedLDA/")[PenalizedLDA];]; 包中的 #raw("PenalizedLDA");，以及 #strong[#link("https://cran.r-project.org/web/packages/ade4/")[ade4];]; 中的 #raw("dudi.discr"); 和 #raw("dist.pcaiv");）。


这些软件包在学习策略、调优参数和评估标准的选择上既复杂又多样，容易让人感到困惑。你可能已经注意到 #raw("lda");、#raw("qda"); 和 #raw("glmnet"); 这几个函数在接口上的差异，比如它们期望输入数据以何种形式给出，以及返回什么结果。而所有其他软件包和函数之间的差异还要更大。与此同时，交叉验证、参数调优和性能评估等常见任务，无论使用哪种具体方法，都大同小异。正如你已经看到的，例如在我们的 #raw("estimate_mcl_loocv"); 函数中，其中涉及的循环和数据重排导致代码相当冗长。


那么，如果你想尝试和探索不同的学习算法，该怎么办呢？幸运的是，有几个项目为 R 中大量不同的机器学习接口提供了统一接口，并且力图为参数调优和性能评估等常见任务提供“最佳实践”式的实现。其中最著名的两个是 #strong[#link("https://cran.r-project.org/web/packages/caret/")[caret];]; 和 #strong[#link("https://cran.r-project.org/web/packages/mlr/")[mlr];]; 软件包。这里我们来看一下 #strong[#link("https://cran.r-project.org/web/packages/caret/")[caret];];。你可以通过它的 #raw("getModelInfo"); 函数获取所支持方法的列表。支持的方法相当多，这里我们只展示前 8 个。


```r
library("caret")
caretMethods = names(getModelInfo())
head(caretMethods, 8)
```


```
[1] "ada"         "AdaBag"      "AdaBoost.M1" "adaboost"    "amdai"      
[6] "ANFIS"       "avNNet"      "awnb"       
```


```r
length(caretMethods)
```


```
[1] 239
```


我们来试用一种神经网络方法，即同名软件包中的 #raw("nnet"); 函数。#raw("parameter"); 槽会告诉我们可用的调优参数#footnote[这些参数在 #raw("nnet"); 函数的手册中有描述。];。


```r
getModelInfo("nnet", regex = FALSE)[[1]]$parameters
```


```
  parameter   class         label
1      size numeric #Hidden Units
2     decay numeric  Weight Decay
```


我们来试一试。


```r
trnCtrl = trainControl(
  method = "repeatedcv",
  repeats = 3,
  classProbs = TRUE)
tuneGrid = expand.grid(
  size = c(2, 4, 8),
  decay = c(0, 1e-2, 1e-1))
nnfit = train(
  Embryonic.day ~ Fn1 + Timd2 + Gata4 + Sox7,
  data = embryoCells,
  method = "nnet",
  tuneGrid  = tuneGrid,
  trControl = trnCtrl,
  metric = "Accuracy")
```


这段代码看起来相当繁琐，但好处在于这种语法是标准化的，适用于许多不同的方法。你只需指定方法名称，并通过 #raw("tuneGrid"); 参数给出要探索的调优参数网格即可。


现在我们来看看输出结果（图 12.25）。


```r
nnfit
```


```
Neural Network 

66 samples
 4 predictor
 3 classes: 'E3.25', 'E3.5', 'E4.5' 

No pre-processing
Resampling: Cross-Validated (10 fold, repeated 3 times) 
Summary of sample sizes: 59, 59, 60, 60, 60, 60, ... 
Resampling results across tuning parameters:

  size  decay  Accuracy   Kappa    
  2     0.00   0.7153571  0.4763093
  2     0.01   0.7808333  0.6185837
  2     0.10   0.7623810  0.5804533
  4     0.00   0.7736905  0.6059126
  4     0.01   0.7877778  0.6282527
  4     0.10   0.7601984  0.5719479
  8     0.00   0.7469048  0.5700943
  8     0.01   0.7701190  0.5954734
  8     0.10   0.7457143  0.5471589

Accuracy was used to select the optimal model using the largest value.
The final values used for the model were size = 4 and decay = 0.01.
```


```r
plot(nnfit)
predict(nnfit) |> head(10)
```


```
 [1] E3.25 E3.25 E3.25 E3.25 E3.25 E3.25 E3.25 E3.25 E3.25 E3.25
Levels: E3.25 E3.5 E4.5
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch12/fig-ML-nnfit-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 12.25　通过交叉验证对神经网络进行参数调优。]]
]


#callout("warning", [问题 12.23])[
上面针对最优调优参数得到的准确率能否推广到新数据集上？你可以怎么做来解决这个问题？

]


#callout("note", [解答])[
不能，这个结果很可能过于乐观，因为我们选取的是最优值。要想对泛化后的预测性能得到一个更符合实际的估计，我们可以把所有的数据预处理选择以及上述参数调优过程都形式化（写成计算机代码），并将其嵌入另一个外层交叉验证循环中#raw("( Ambroise and McLachlan 2002 )");。不过，正如我们将在下一节讨论的，这很可能仍然不够。

]


=== 12.7.1　方法“黑客”技巧


在第 6 章中我们遇到过 #emph[p 值操纵];。统计学习中存在类似的现象：给定一个数据集，我们尝试各种不同的预处理方法（如归一化、离群点检测、变换、特征选择），试用不同的机器学习算法并调整其参数，直到对结果满意为止。此时测得的准确率很可能过于乐观，也就是说，无法推广到新的数据集上。把尽可能多的方法学选择纳入计算化的形式框架，并设置一个外层交叉验证循环（不要与用于参数调优的内层循环混淆），可以缓解这一问题，但由于并非所有选择都能被形式化，因此不太可能完全解决它。


金标准仍然是在真正未见过的数据上进行验证。此外，如果分类器不是一个黑箱，而是能够结合领域知识加以解释，那绝不是坏事。最后，不要只报告诸如错分率之类的汇总统计量，而应公开完整的计算工作流程，让任何人（包括未来的你自己）都能确信结果的稳健性，或者了解预处理、模型选择和调参等选择所带来的影响 #raw("( Holmes 2018 )");。


== 12.8　本章小结


我们看到了机器学习应用的一些例子；重点讨论了预测类别型变量（如糖尿病类型或细胞类别）。预测连续型结果也属于机器学习的范畴，只是本章未予讨论。#emph[机器学习];与#emph[统计回归];（我们在第 8 章学习过）之间有许多相似和重叠之处。可以把它们视为几乎同一件事的两个不同名称，尽管各有侧重：机器学习强调对结果变量的预测，而在回归中，我们往往同样关心协变量所起的作用——哪些协变量对结果有影响，这些影响的性质是什么？换言之，我们不仅想要预测，还想要理解预测。


我们学习了线性判别分析和二次判别分析，这是两种直观的方法，用线性或二次的分隔线（或超曲面）把二维数据平面（或 $p$ 维空间）划分为若干区域。我们还学习了逻辑回归，它采用略有不同的思路，但更适合在高维情形下使用，也更容易进行正则化。


我们遇到了机器学习的主要挑战：如何避免过拟合？我们探讨了在所谓“维度灾难”的背景下过拟合为何发生，并学习了如何利用正则化来克服它。


换句话说，如果我们拥有无限量的数据，能够代表性地覆盖所有可能的输入和输出空间，机器学习就会变得容易#footnote[那“只不过”会是一个艰巨的数据库／数据管理问题。];。真正的挑战在于如何充分利用有限的训练数据，并将其泛化到新的、未见过的输入上。训练数据的数量、分辨率和覆盖范围与模型的复杂度之间存在激烈的权衡。许多模型具有连续参数，使我们能够“调节”其复杂度或正则化的强度。交叉验证可以帮助我们进行这类调节，但它并非万能药，正如我们在 12.6.3 节中所看到的，需要注意一些限制条件。


== 12.9　延伸阅读


- #raw("James et al. ( 2013 )"); 提供了一本统计学习入门书，其中使用了大量具体的数据实例，几乎不涉及数学形式化。#raw("Hastie et al. ( 2008 )"); 的教科书是其扩展版本，包含更多的数学背景知识。
- #link("https://cran.r-project.org/web/views/MachineLearning.html")[CRAN 机器学习任务视图];概述了 R 中的机器学习软件。
- #link("https://tensorflow.rstudio.com/keras")[RStudio 为“深度学习”平台 Keras 和 TensorFlow 提供的 API]; 及其配套的教学材料和演示，是尝试该领域最新进展的好去处。


== 12.10　习题


#callout("important", [习题 12.1])[
将 #strong[#link("https://cran.r-project.org/web/packages/kernlab/")[kernlab];]; 包中提供的#emph[核支持向量机];应用于 #raw("zeller"); 微生物组数据。哪种核函数效果较好？

]


#callout("important", [习题 12.2])[
使用 #raw("glmnet"); 进行#emph[连续变量的预测];，即回归。使用 #raw("( Hastie et al. 2008 )"); 第 3 章的前列腺癌数据。该数据可在 CRAN 包 #strong[#link("https://cran.r-project.org/web/packages/ElemStatLearn/")[ElemStatLearn];]; 中获取。探索使用岭回归惩罚与 lasso 惩罚的不同效果。

]


#callout("important", [习题 12.3])[
将#emph[平滑视为一个回归与模型选择问题];（回顾图 12.1）。式 12.8 中惩罚参数 $lambda$ 的等价量是什么？你会如何选择它？

]


#callout("note", [解答])[
我们参考 #raw("( Hastie et al. 2008 )"); 的第 5 章

]


#callout("important", [练习 12.4])[
#emph[尺度不变性];。考虑对（广义）线性模型 12.7 中的某个特征进行重新缩放。例如，将 $x$ 的第 $nu$ 列记为 $x_(dot.op nu)$，并假设 $p gt.eq 2$，且我们用某个数 $s eq.not 0$ 对 $x_(dot.op nu) mapsto s thin x_(dot.op nu)$ 进行重新缩放。那么由式 12.8 得到的估计值 $hat(beta)$ 在 (a) 无惩罚情形（$lambda = 0$）和 (b) 有惩罚情形（$lambda > 0$）下会发生什么？

]


#callout("note", [解答])[
在无惩罚情形下，估计值会按 $1 \/ s$ 缩放，因此所得模型实际上是同一个。而在有惩罚的情形下，$beta$ 的第 $nu$ 个分量所产生的惩罚将有所不同。如果 $\| s \| > 1$，即特征的幅度增大，那么它在预测中要产生同样的效果所需的 $beta$ 分量就更小，因此该特征更有可能得到非零和/或更大的估计值，而这可能是以牺牲其他特征为代价的；$\| s \| < 1$ 时则相反。普通的线性回归具有尺度不变性，而带惩罚的回归则依赖于尺度。在解释带惩罚的模型拟合结果时，牢记这一点十分重要。

]


#callout("important", [练习 12.5])[
有人打趣说，所有分类方法都只是#emph[两种原型思想];的改进：判别分析和 $k$ 近邻。在什么意义上这可能是一种有用的分类？

]


#callout("note", [解答])[
在线性判别分析中，我们把研究对象视为 $bb(R)^p$ 中的元素，学习任务是在这个空间中定义若干区域，或区域之间的边界超平面，并用它们来预测新对象的类别归属。这是#emph[通过划分进行分类];的原型。线性判别分析的各种推广形式允许更一般的空间和更一般的边界形状。


在 $k$ 近邻方法中，不需要把对象嵌入到坐标空间，而是需要一种能在任意两个对象之间计算的距离（或不相似度）度量，对新对象的分类决策取决于它与各训练对象之间的距离以及这些训练对象的类别。这是#emph[基于核的];方法的原型。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ambroise, Christophe, and Geoffrey J. McLachlan. 2002. “Selection Bias in Gene Extraction on the Basis of Microarray Gene-Expression Data.” PNAS 99 (10): 6562–66. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bellman, Richard Ernest. 1961. Adaptive Control Processes: A Guided Tour. Princeton University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Clemmensen, Line, Trevor Hastie, Daniela Witten, and Bjarne Ersbøll. 2011. “Sparse Discriminant Analysis.” Technometrics 53: 406–13. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Friedman, Jerome H. 1997. “On Bias, Variance, 0/1—Loss, and the Curse-of-Dimensionality.” Data Mining and Knowledge Discovery 1: 55–77. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hastie, Trevor, Robert Tibshirani, and Jerome Friedman. 2008. The Elements of Statistical Learning. $2^(upright("nd"))$. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Holmes, Susan. 2018. “Statistical Proof? The Problem of Irreproducibility.” Bulletin of the AMS 55 (1): 31–55. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ James, Gareth, Daniela Witten, Trevor Hastie, and Robert Tibshirani. 2013. An Introduction to Statistical Learning. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Neumann, B., T. Walter, J. K. Heriche, et al. 2010. “Phenotypic profiling of the human genome by time-lapse microscopy reveals cell division genes.” Nature 464 (7289): 721–27. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ohnishi, Y., W. Huber, A. Tsumura, et al. 2014. “Cell-to-Cell Expression Variability Followed by Signal Reinforcement Progressively Segregates Early Mouse Lineages.” Nature Cell Biology 16 (1): 27–37. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Reaven, GM, and RG Miller. 1979. “An Attempt to Define the Nature of Chemical Diabetes Using a Multidimensional Analysis.” Diabetologia 16 (1): 17–24. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Witten, Daniela M, and Robert Tibshirani. 2011. “Penalized Classification Using Fisher’s Linear Discriminant.” JRSSB 73 (5): 753–72. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Zeller, Georg, Julien Tap, Anita Y Voigt, et al. 2014. “Potential of Fecal Microbiota for Early-Stage Detection of Colorectal Cancer.” Molecular Systems Biology 10 (11): 766. https:\/\/doi.org/10.15252/msb.20145645. ]]
]

