#import "../template.typ": *
#import "../cetzfigs.typ": *

= 基因组学统计学
<sec-stats>
本章将总结计算基因组学中常用的统计学方法。由于这些领域在持续发展，这里介绍的技术并非面面俱到，而主要是那些经常使用且至今仍在使用的基石性方法。此外，我们着重结合该领域的相关实例，帮助读者对这些方法建立直观而实用的理解。如果你想在本章所述内容之外更深入地钻研统计学和数学，我们在每个主要章节之后都附有带注释的适当参考文献。

== 如何概括一组数据点：统计分布背后的思想
<how-to-summarize-collection-of-data-points-the-idea-behind-statistical-distributions>
在生物学和许多其他领域中，数据是通过实验收集的。实验本身的性质以及生物学中的自然变异，使得每次测量时都不可能得到完全相同的测量值。例如，假设你正在测量某个基因（比如 PAX6）的基因表达值，并假定你在用某种方法（微阵列、rt-qPCR 等）对每个样本和细胞测量表达量。即使你的样本是均质的，由于实验中的技术偏差或样本中的自然变异，你也不会得到相同的表达值。相反，我们希望用其他方式来描述这组数据，以反映数据的一般性质。#ref(<fig-pax6ReplicatesChp3>) 展示了来自 PAX6 基因的 20 个表达值组成的样本。

#figure(image("../figures/pax6ReplicatesChp3-1.png", width: 50.0%),
  caption: [     PAX6 基因在 20 次重复实验中的表达。   ]
)
<fig-pax6ReplicatesChp3>

=== 描述集中趋势：均值与中位数
<describing-the-central-tendency-mean-and-median>
如 #ref(<fig-pax6ReplicatesChp3>) 所示，该样本中的数据点围绕一个中心值分布，点图下方的直方图显示了每个区间中数据点的数量。另一个观察结果是，有些区间中的数据点比其他区间多。如果我们想概括所观察到的现象，可以尝试用一个典型的表达值来代表这组数据点，即一个能体现我们在点图和直方图上观察到的一般趋势的值。这个值有时被称为中心值或集中趋势，而计算这类值的方法有多种。在 #ref(<fig-pax6ReplicatesChp3>) 中，我们看到所有值都分布在 6.13（红线）附近，而这正是我们所说的这组表达值样本的均值。它可以用下面的公式 $overline(X) = sum_(i = 1)^n x_i \/ n$ 来计算，其中 $x_i$ 是某次实验的表达值，$n$ 是从这些实验中获得的表达值的个数。在 R 中，`mean()` 函数可以计算所给数值向量的均值。这被称为“样本均值”。实际上，可能的 PAX6 表达值远不止 20 个（前提是每个细胞都属于相同的细胞类型并处于相同的条件下）。如果我们有时间和经费去对所有细胞取样并测量 PAX6 的表达，我们将得到一组值，在统计学中这被称为“总体”。在我们的例子中，总体看起来就像 #ref(<fig-pax6MorereplicatesChp3>) 的左侧。我们用这 20 个数据点所做的，就是从这个总体中抽取了一个 PAX6 表达值样本，并计算了样本均值。

#figure(image("../figures/pax6MorereplicatesChp3-1.png", width: 75.0%),
  caption: [     在所有可用生物样本上测得的所有可能的 PAX6 基因表达值（左）。来自统计样本（即生物样本总体中的一个随机子集）的 PAX6 基因表达值（右）。   ]
)
<fig-pax6MorereplicatesChp3>

总体均值可以用同样的方式计算，但传统上使用希腊字母 $mu$ 来表示总体均值。通常情况下，我们无法获得总体本身，因此将使用样本均值以及由样本推导出的其他量来估计总体的性质。这就是统计推断的基本思想，我们在后面的章节中也会看到它的实际运用。我们用样本参数来估计总体参数，而这些估计值都带有一定的不确定性。我们将设法评估这些不确定性，并在存在这些不确定性的情况下做出决策。

关于集中趋势的度量，我们还没有讲完。还有其他描述方式，例如中位数。均值很容易受离群值的影响。如果某些值相对于样本主体而言非常高或非常低，就会把均值拉向这些离群值。然而，中位数不受离群值影响。它就是分布中的这样一个值：一半的值位于其上，另一半位于其下。在 R 中，`median()` 函数可以计算所给数值向量的中位数。下面我们用 R 生成一组随机数，并计算它们的均值和中位数。

```r
#create 10 random numbers from uniform distribution 
x=runif(10)
# calculate mean
mean(x)
```

```
## [1] 0.3738963
```

```r
# calculate median
median(x)
```

```
## [1] 0.3277896
```

=== 描述离散程度：变异性的度量
<describing-the-spread-measurements-of-variation>
另一种有用的汇总数据点集合的方法是度量数值的变异程度。你可以简单地描述数值的范围，例如最小值和最大值。在 R 中可以用 `range()` 函数轻松做到这一点。更常见的计算变异的方法是计算所谓的“标准差”或与之相关的“方差”。这是一个反映数值变异程度的量。数值接近零表明数据点的取值变异不大，而数值很高则表明取值变异很大。方差是数据点到均值的距离的平方。总体方差同样是我们通常无法获得的量，其计算公式如下 $sigma^2 = sum_(i = 1)^n frac(\( x_i - mu \)^2, n)$，其中 $mu$ 是总体均值，$x_i$ 是总体中第 $i$ 个数据点，$n$ 是总体大小。然而，当我们只能获得样本时，这个公式是有偏的，也就是说它会低估总体方差，因此在计算样本方差（记作 $s^2$）时我们要做一个小调整：

$ s^2 = sum_(i = 1)^n frac(\( x_i - overline(X) \)^2, n - 1) &  & upright(" 其中 ") x_i upright(" 是第 i 个数据点，
") overline(X) upright(" 是样本均值。") $

样本标准差就是样本方差的平方根，即 $s = sqrt(sum_(i = 1)^n frac(\( x_i - overline(X) \)^2, n - 1))$。标准差的好处在于它与均值具有相同的单位，因此更加直观。

在 R 中，我们可以用 `sd()` 和 `var()` 函数计算样本标准差和方差。这些函数以数值向量作为输入，并计算所需的量。下面我们在一个随机生成的数值向量上使用这些函数。

```r
x=rnorm(20,mean=6,sd=0.7)
var(x)
```

```
## [1] 0.2531495
```

```r
sd(x)
```

```
## [1] 0.5031397
```

方差的一个潜在问题是它可能受离群值影响。离均值太远的点即使数量很少，也会对方差产生很大影响。一种受离群值影响较小、度量变异的方法是观察分布的主体在哪里。如何定义“主体”呢？一种常用方法是查看第 75 百分位数与第 25 百分位数之差，这实际上去除了大量位于数值范围边缘的潜在离群值。这被称为四分位距（IQR），在 R 中可以用 `IQR()` 函数轻松计算，向量的分位数则用 `quantile()` 函数计算。

让我们为一个随机向量绘制箱线图，并用 R 计算 IQR。在箱线图（#ref(<fig-boxplot2Chp3>)）中，第 25 和第 75 百分位数是箱子的边缘，中位数则用一条穿过箱子的粗线标出。

```r
x=rnorm(20,mean=6,sd=0.7)
IQR(x)
```

```
## [1] 0.5010954
```

```r
quantile(x)
```

```
##       0%      25%      50%      75%     100% 
## 5.437119 5.742895 5.860302 6.243991 6.558112
```

```r
boxplot(x,horizontal = T)
```

#figure(image("../figures/boxplot2Chp3-1.png", width: 50.0%),
  caption: [     箱线图，显示从均值为 6、标准差为 0.7 的正态分布中抽取的一组点的第 25 百分位数、第 75 百分位数和中位数。   ]
)
<fig-boxplot2Chp3>

==== 常用的统计分布
<frequently-used-statistical-distributions>
分布具有概括其特征的参数（例如均值和方差），同时它们也是把统计实验的每种结果映射到其发生概率的函数。你会经常遇到的一种分布是正态分布或高斯分布。正态分布呈典型的“钟形曲线”，由均值和标准差刻画。服从正态分布的一组数据点大多靠近均值，但会围绕均值散布，散布程度由标准差参数控制。这意味着如果我们从正态分布中抽取数据点，更可能抽到靠近均值的数据点，偶尔抽到远离均值的数据点。事件离均值越近，其发生的概率就越高。正态分布各参数的影响可以在下图中观察到。

#figure(image("../figures/normDistChp3-1.png", width: 50.0%),
  caption: [     正态分布的不同参数及其对分布形状的影响   ]
)
<fig-normDistChp3>

正态分布通常记作 $cal(N) \( mu \, thin sigma^2 \)$。当随机变量 $X$ 服从均值为 $mu$、方差为 $sigma^2$ 的正态分布时，我们写作：

$ X med tilde.op med cal(N) \( mu \, thin sigma^2 \) $

均值为 $mu$、标准差为 $sigma$ 的正态分布的概率密度函数如下：

$ P \( x \) = frac(1, sigma sqrt(2 pi)) #h(0em) e^(- frac(\( x - mu \)^2, 2 sigma^2)) $

概率密度函数给出的是在由 $mu$ 和 $sigma$ 参数定义的正态分布上观察到某个值的概率。

很多时候，我们并不需要某个值的精确概率，而是需要观测到大于或小于某个临界值或参考点的值的概率。例如，对于均值为 $0$、标准差为 $2$ 的正态分布，我们可能想知道 $X$ 小于等于 -2 的概率：$P \( X < = - 2 #h(0em) \| #h(0em) mu = 0 \, sigma = 2 \)$。在这种情况下，我们想要的就是图中以深蓝色阴影标出的曲线下面积。要做到这一点，需要对概率密度函数进行积分，但通常我们会让软件来完成。传统上，人们会计算 Z 分数（Z-score），它就是 $\( X - mu \) \/ sigma = \( - 2 - 0 \) \/ 2 = - 1$，表示偏离均值多少个标准差。这也被称为“标准化”，相应的值服从“标准正态分布”，其中 $cal(N) \( 0 \, thin 1 \)$。计算出 Z 分数之后，我们可以查表得到 Z 分数左右两侧的曲线下面积，但同样，我们通常使用软件来完成。既然可以使用计算机，这些表格已经过时了。

在下方的 #ref(<fig-zscore>) 中，我们展示了针对 $P \( X < = - 2 #h(0em) \| #h(0em) mu = 0 \, sigma = 2 \)$ 由上述计算得到的 Z 分数及相关概率。

#block(breakable: false)[
#figure(image("../figures/zscore-1.png", width: 50.0%),
  caption: [     Z=-1 时的 Z 分数及相关概率   ]
)
<fig-zscore>
]

在 R 中，`*norm` 函数族（`rnorm`、`dnorm`、`qnorm` 和 `pnorm`）可用于处理正态分布，例如计算概率以及生成服从正态分布的随机数。下面我们展示其中的一些功能。

```r
# get the value of probability density function when X= -2,
# where mean=0 and sd=2
dnorm(-2, mean=0, sd=2)
```

```
## [1] 0.1209854
```

```r
# get the probability of P(X =< -2) where mean=0 and sd=2
pnorm(-2, mean=0, sd=2)
```

```
## [1] 0.1586553
```

```r
# get the probability of P(X > -2) where mean=0 and sd=2
pnorm(-2, mean=0, sd=2,lower.tail = FALSE)
```

```
## [1] 0.8413447
```

```r
# get 5 random numbers from normal dist with  mean=0 and sd=2
rnorm(5, mean=0 , sd=2)
```

```
## [1] -1.8109030 -1.9220710 -0.5146717  0.8216728 -0.7900804
```

```r
# get y value corresponding to P(X > y) = 0.15 with  mean=0 and sd=2
qnorm( 0.15, mean=0 , sd=2)
```

```
## [1] -2.072867
```

R 中还有许多其他分布函数可以按同样的方式使用。你需要根据所使用的函数族中的具体函数，输入该分布特有的参数以及临界值、分位数或随机数的个数。下面我们列出其中一些函数。

- `dbinom` 对应二项分布。该分布通常用于建模比例数据和二元数据，基因组学中的例子包括甲基化数据。

- `dpois` 用于泊松分布，`dnbinom` 用于负二项分布。这些分布用于建模计数数据，例如测序读段计数。

- `df`（F 分布）和 `dchisq`（卡方分布）与变异的分布相关。F 分布用于建模 \
  变异的比值，而卡方分布用于建模变异的分布。在线性模型和广义线性模型中你会经常遇到它们。

=== 估计的精度：置信区间
<precision-of-estimates-confidence-intervals>
当我们从总体中抽取一个随机样本并计算某个统计量（例如均值）时，我们实际上是在近似总体的均值。这个样本统计量对总体值的估计效果如何，始终是一个需要关注的问题。置信区间正是针对这一问题的，因为它给出了一个数值范围，该范围很可能包含我们感兴趣的总体参数。通常情况下，我们无法获得总体数据；如果能获得，我们也就不必去估计总体参数及其精度了。

当我们无法获得总体数据时，估计区间的一种方法是从原始样本中有放回地反复抽样，也就是说，我们从样本中取出一个数据点，放回后再取下一个数据点，直到样本量与原始样本相同。然后，我们计算感兴趣的参数（此处为均值），并将这一过程重复很多次，例如 1000 次。此时，我们就得到了一个重抽样均值的分布。接着，我们可以计算第 2.5 和第 97.5 百分位数，它们就是我们所说的 95% 置信区间。这种通过有放回重抽样来估计总体参数估计值精度的方法，被称为 #strong[bootstrap 重抽样]（bootstrap resampling）或 #strong[bootstrap 法]（bootstraping）。

让我们看看在实践中如何操作。我们模拟一个来自正态分布的样本（但假装我们不知道总体参数）。我们将使用 bootstrap 法构建置信区间来估计样本均值的精度，该过程得到的图如 #ref(<fig-bootstrapChp3>) 所示。

```r
library(mosaic)
set.seed(21)
sample1= rnorm(50,20,5) # simulate a sample

# do bootstrap resampling, sampling with replacement
boot.means=do(1000) * mean(resample(sample1))

# get percentiles from the bootstrap means
q=quantile(boot.means[,1],p=c(0.025,0.975))

# plot the histogram
hist(boot.means[,1],col="cornflowerblue",border="white",
                    xlab="sample means")
abline(v=c(q[1], q[2] ),col="red")
text(x=q[1],y=200,round(q[1],3),adj=c(1,0))
text(x=q[2],y=200,round(q[2],3),adj=c(0,0))
```

#figure(image("../figures/bootstrapChp3-1.png", width: 55.0%),
  caption: [     使用 1000 个 bootstrap 样本对样本均值进行精度估计。由 bootstrap 样本得到的置信区间用红色线条标出。   ]
)
<fig-bootstrapChp3>

如果我们有便捷的数学方法来计算置信区间，也可以不用重抽样方法。事实证明，如果我们从总体中反复抽取样本量为 $n$ 的样本，这些样本均值（$overline(X)$）的分布将近似服从均值为 $mu$、标准差为 $sigma \/ sqrt(n)$ 的正态分布。这也被称为 #strong[中心极限定理（Central Limit Theorem，CLT）]，是统计学中最重要的定理之一。这也意味着 $frac(overline(X) - mu, sigma sqrt(n))$ 服从标准正态分布，我们可以计算 Z 分数，进而得到与 Z 分数相关的百分位数。下面我们展示 $overline(X)$ 分布的 Z 分数计算，然后从“Z 介于 $- 1.96$ 和 $1.96$ 之间的概率为 $0.95$”这一事实出发推导置信区间。接着我们用代数方法证明，未知的 $mu$ 落在 $overline(X) - 1.96 sigma \/ sqrt(n)$ 和 $overline(X) + 1.96 sigma \/ sqrt(n)$ 之间的概率为 $0.95$，这就是通常所说的 95% 置信区间。

$ Z = frac(overline(X) - mu, sigma \/ sqrt(n))\
P \( - 1.96 < Z < 1.96 \) = 0.95\
P \( - 1.96 < frac(overline(X) - mu, sigma \/ sqrt(n)) < 1.96 \) = 0.95\
P \( mu - 1.96 sigma \/ sqrt(n) < overline(X) < mu + 1.96 sigma \/ sqrt(n) \) = 0.95\
P \( overline(X) - 1.96 sigma \/ sqrt(n) < mu < overline(X) + 1.96 sigma \/ sqrt(n) \) = 0.95\
c o n f i n t = \[ overline(X) - 1.96 sigma \/ sqrt(n) \, overline(X) + 1.96 sigma \/ sqrt(n) \] $

总体均值的 95% 置信区间是最常用的区间，它意味着我们预期 95% 的区间估计会包含总体参数（此处为均值）。不过，我们也可以选择其他数值，例如 99% 或 90%。我们可以将置信区间对 $100 \( 1 - alpha \)$ 推广如下：

$ overline(X) plus.minus Z_(alpha \/ 2) sigma \/ sqrt(n) $

在 R 中，我们可以使用 `qnorm()` 函数来获得与 $alpha \/ 2$ 和 $1 - alpha \/ 2$ 相关的 Z 分数。可以看到，我们用中心极限定理（CLT）计算出的置信区间与对同一样本用自助法得到的置信区间非常相似。自助法得到的是 $\[ 19.21 \, 21.989 \]$，而基于 CLT 的估计得到的是 $\[ 19.23638 \, 22.00819 \]$。

```r
alpha=0.05
sd=5
n=50
mean(sample1)+qnorm(c(alpha/2,1-alpha/2))*sd/sqrt(n)
```

```
## [1] 19.23638 22.00819
```

CLT 的好处在于，只要样本量足够大，无论总体分布如何，从该总体中抽取的样本均值的分布总是服从正态分布。在 #ref(<fig-sampleMeanschp3>) 中，我们从双峰分布、指数分布和均匀分布中分别以样本量 $n = 10$、$30$ 和 $100$ 重复抽样 1000 次，得到的样本均值分布都服从正态分布。

#figure(image("../figures/sampleMeanschp3-1.png", width: 55.0%),
  caption: [     无论样本抽取自何种总体分布，样本均值都服从正态分布。   ]
)
<fig-sampleMeanschp3>

然而，需要注意的是，我们利用标准正态分布构造置信区间的方法 $N \( 0 \, 1 \)$，只有在已知总体标准差时才适用。现实中，我们通常只能获得一个样本，并不知道总体标准差。如果是这种情况，我们就应该用样本标准差来估计标准差，并使用所谓的 #emph[t 分布] 而非标准正态分布 \
来进行区间计算。此时置信区间变为 $overline(X) plus.minus t_(alpha \/ 2) s \/ sqrt(n)$，其中 t 分布的参数为 $d . f = n - 1$，因为这时下面的量服从的是 t 分布 $frac(overline(X) - mu, s \/ sqrt(n))$，而不是标准正态分布。

t 分布与标准正态分布相似，均值同样为 $0$，但其离散程度比正态分布更大，尤其是当样本量较小时；它有一个表示自由度的参数 $v$，在本例中为 $n - 1$。自由度就是数据点个数减去被估计参数的个数。这里我们从数据中估计均值，因此自由度为 $n - 1$。所得分布如 #ref(<fig-tdistChp3>) 所示。

#figure(image("../figures/tdistChp3-1.png", width: 60.0%),
  caption: [     正态分布与具有不同自由度的 t 分布。随着自由度增大，t 分布越来越接近正态分布。   ]
)
<fig-tdistChp3>

== 如何检验样本之间的差异
<how-to-test-for-differences-between-samples>
我们经常需要比较样本集合。这类比较包括：野生型样本与突变体相比基因表达是否不同，或者健康样本与疾病样本在某些可测量的特征（血细胞计数、基因表达、特定位点的甲基化）上是否存在差异。由于测量本身存在变异，在比较样本集合时必须将其考虑在内。我们可以简单地将两个样本的均值相减，但考虑到抽样带来的变异，至少需要为均值差异设定一个截断值；微小的均值差异可以归因于抽样造成的随机偶然。这意味着我们需要将实际得到的差异与一个典型值进行比较——即如果两组均值之间的差异仅仅源于抽样，通常会得到多大的差异。如果你理解了上述逻辑，那么我们实际上已经引入了“假设检验”的两个核心思想。假设检验就是利用统计学来确定某个给定假设（例如：两个样本集合是否来自同一总体）为真的概率。正式地，这两个核心思想的完整表述如下：

+ 确定要检验的假设，通常称为“零假设”（$H_0$）。在本例中，该假设是样本集合之间没有差异。“备择假设”（$H_1$）则是样本之间存在差异。
+ 选定一个统计量来检验零假设的真伪。
+ 计算该统计量。
+ 将其与参考值进行比较以确定显著性，即 P 值。据此决定拒绝或不拒绝零假设 $H_0$。

=== 基于随机化的均值差异检验
<randomization-based-testing-for-difference-of-the-means>
有一种直观的方法可以解决这个问题。如果我们认为样本之间没有差异，那就意味着样本标签（实验组 vs.~对照组，或健康 vs.~疾病）没有任何意义。因此，如果我们随机地为样本分配标签并计算均值差异，这就为 $H_0$ 构造了一个零分布，我们可以将真实的差异与之比较，衡量在零假设的期望下得到这样一个值的可能性有多小。我们可以计算所有可能的排列组合来得到零分布。然而，有时这并不可行，等价的做法是通过随机打乱分组归属、抽取较少数量的随机样本来生成零分布。

下面我们在 R 中执行这一过程。首先从两个不同的分布中模拟出两个样本，这相当于在不同条件下获得的基因表达测量值。然后，我们计算均值差异，并执行随机化过程，在假设样本之间没有差异（$H_0$）的前提下得到零分布。接着，我们计算在 $H_0$ 为真的假设下，得到最初计算出的差异的频率。所得的零分布和原始值如 #ref(<fig-randomTestchp3>) 所示。

```r
set.seed(100)
gene1=rnorm(30,mean=4,sd=2)
gene2=rnorm(30,mean=2,sd=2)
org.diff=mean(gene1)-mean(gene2)
gene.df=data.frame(exp=c(gene1,gene2),
                  group=c( rep("test",30),rep("control",30) ) )


exp.null <- do(1000) * diff(mosaic::mean(exp ~ shuffle(group), data=gene.df))
hist(exp.null[,1],xlab="null distribution | no difference in samples",
     main=expression(paste(H[0]," :no difference in means") ),
     xlim=c(-2,2),col="cornflowerblue",border="white")
abline(v=quantile(exp.null[,1],0.95),col="red" )
abline(v=org.diff,col="blue" )
text(x=quantile(exp.null[,1],0.95),y=200,"0.05",adj=c(1,0),col="red")
text(x=org.diff,y=200,"org. diff.",adj=c(1,0),col="blue")
```

#figure(image("../figures/randomTestchp3-1.png", width: 60.0%),
  caption: [     通过随机化得到的均值差异的零分布。原始差异用蓝线标出。红线标出对应 P 值为 0.05 的值。   ]
)
<fig-randomTestchp3>

```r
p.val=sum(exp.null[,1]>org.diff)/length(exp.null[,1])
p.val
```

```
## [1] 0.001
```

在完成随机置换并获得零分布之后，我们可以为均值之差的分布计算置信区间。它就是零分布的 $2.5 t h$ 百分位数和 $97.5 t h$ 百分位数，与上面的 P 值计算直接相关。

=== 使用 t 检验检验两个样本均值之间的差异
<using-t-test-for-difference-of-the-means-between-two-samples>
我们也可以使用 t 检验来计算均值之间的差异。有时样本中的数据点太少，无法进行有意义的随机化检验，而且随机化也比 t 检验更耗时。t 检验是一种依赖于 t 分布的检验方法，其思路源自中心极限定理（CLT），我们可以证明均值之差服从 t 分布。针对这一目的，t 检验有若干种变体。如果我们假设总体方差相等，可以使用下面的版本

$ t = frac(macron(X)_1 - macron(X)_2, s_(X_1 X_2) dot.op sqrt(1 / n_1 + 1 / n_2)) $ 其中 $ s_(X_1 X_2) = sqrt(frac(\( n_1 - 1 \) s_(X_1)^2 + \( n_2 - 1 \) s_(X_2)^2, n_1 + n_2 - 2)) $ 在上面的第一个公式中，该量服从自由度为 $n_1 + n_2 - 2$ 的 t 分布。我们可以计算出这个量，然后用软件查找该值在 t 分布中的百分位数，也就是我们的 P 值。当我们无法假设方差相等时，就使用“Welch t 检验”（Welch's t-test），它是 R 中的默认 t 检验，并且当方差和样本量相同时也能很好地适用。对于这种检验，我们计算下面的量：

$ t = frac(overline(X)_1 - overline(X)_2, s_(overline(X)_1 - overline(X)_2)) $ where $ s_(overline(X)_1 - overline(X)_2) = sqrt(s_1^2 / n_1 + s_2^2 / n_2) $

而自由度则等于

$ upright(d . f .) = frac(\( s_1^2 \/ n_1 + s_2^2 \/ n_2 \)^2, \( s_1^2 \/ n_1 \)^2 \/ \( n_1 - 1 \) + \( s_2^2 \/ n_2 \)^2 \/ \( n_2 - 1 \)) $

所幸，R 会替我们完成所有这些计算。下面我们将展示 `t.test()` 函数在 R 中的用法，并将其用于上文模拟的样本。

```r
# Welch's t-test
stats::t.test(gene1,gene2)
```

```
## 
##  Welch Two Sample t-test
## 
## data:  gene1 and gene2
## t = 3.7653, df = 47.552, p-value = 0.0004575
## alternative hypothesis: true difference in means is not equal to 0
## 95 percent confidence interval:
##  0.872397 2.872761
## sample estimates:
## mean of x mean of y 
##  4.057728  2.185149
```

```r
# t-test with equal variance assumption
stats::t.test(gene1,gene2,var.equal=TRUE)
```

```
## 
##  Two Sample t-test
## 
## data:  gene1 and gene2
## t = 3.7653, df = 58, p-value = 0.0003905
## alternative hypothesis: true difference in means is not equal to 0
## 95 percent confidence interval:
##  0.8770753 2.8680832
## sample estimates:
## mean of x mean of y 
##  4.057728  2.185149
```

关于 t 检验的最后一点说明：t 检验通常假设样本来自的总体服从正态分布，然而已有研究表明，t 检验可以容忍对正态性的偏离，尤其是当两个分布在同一方向上呈现中等程度的偏态时。这要归功于中心极限定理，该定理指出，只要样本量足够大，无论总体分布如何，样本均值都将服从正态分布。

=== 多重检验校正
<multiple-testing-correction>
我们应当把假设检验看作一种并非万无一失的决策方法。有时我们会宣称某个结果显著并接受 $H_1$，但实际上我们是错的。这类决策也被称为“假阳性”（false positives）或“假发现”（false discoveries），也称为“I 类错误”（type I errors）。类似地，当我们实际上应当拒绝某个假设时，却可能未能拒绝。这类情况被称为“假阴性”（false negatives），也称为“II 类错误”（type II errors）。

真阴性数与真阴性和假阳性总数之和的比值（$frac(T N, F P + T N)$）称为特异度（specificity）。我们通常希望减少 FP，从而获得更高的特异度。真阳性数与真阳性和假阴性总数之和的比值（$frac(T P, T P + F N)$）称为灵敏度（sensitivity）。同样，我们通常希望减少 FN，从而获得更高的灵敏度。在假设检验的语境下，灵敏度也被称为“检验效能”（power of a test）。效能更高的检验具有很高的灵敏度，且 II 类错误更少。对于 t 检验而言，检验效能与样本量和效应量呈正相关。样本量越大，标准误就越小；同样，寻找更大的效应量也会提高检验效能。

下表汇总了这些不同决策组合的总体情况。

#figure(
  align(center)[#table(
    columns: (19.05%, 25%, 25%, 30.95%),
    align: (auto,center,center,auto,),
    table.header([], [$H_0$ 为 TRUE，\[基因不发生差异表达\]], [$H_1$ 为 TRUE，\[基因发生差异表达\]], [],),
    table.hline(),
    [接受 $H_0$（宣称该基因不发生差异表达）], [真阴性（TN）], [假阴性（FN），II 类错误], [$m_0$：真实零假设的数目],
    [拒绝 $H_0$（宣称该基因发生差异表达）], [假阳性（FP），即 I 型错误], [真阳性（TP）], [$m - m_0$：真正的备择假设数量],
  )]
  , kind: table
  )

随着检验次数的增加，我们预期会犯更多的 I 型错误，也就是说我们会错误地拒绝零假设。例如，如果我们在 5% 的显著性水平上进行一次检验，那么当零假设为真时，错误拒绝零假设的概率是 5%。然而，如果我们进行 1000 次检验，且每个零假设都为真，那么错误拒绝的平均次数就是 50 次。而根据概率法则，我们几乎有 100% 的把握至少会出现一次错误拒绝。有多种统计技术可以防止这种情况发生。这些技术通常会把由多重检验得到的 P 值推向更高的数值；只有当单个 P 值足够低时，它才能在这一过程中“存活”下来。最简单的方法就是把单个 P 值（$p_i$）乘以检验次数（$m$），即 $m dot.op p_i$。这被称为“Bonferroni 校正”。然而，当你有数千次检验时，这种方法就过于严苛了。为此人们发展了其他方法来弥补这一缺陷。这些方法依赖于对 P 值进行排序，并用 $m dot.op p_i$ 除以秩次，即 $i$：$frac(m dot.op p_i, i)$，它源自 Benjamini--Hochberg 程序。该程序旨在控制“错误发现率（FDR）”，即在所有显著检验中假阳性所占的比例。在实际应用中，我们通过上述程序得到“FDR 校正后的 P 值”。它给出了某次检验中错误发现比例的估计。具体来说，p 值为 0.05 意味着所有检验中有 5% 会是假阳性；而 FDR 校正后的 p 值为 0.05 则意味着显著检验中有 5% 会是假阳性。FDR 校正后的 P 值会带来更少的假阳性。

另一种同样流行的方法是“q 值”方法，它与上述方法相关。该程序依赖于从原始 p 值的分布中估计真零假设所占的比例，并利用这一量来计算所谓的“q 值”，它同样是一种 FDR 校正后的 P 值 \(Storey and Tibshirani 2003)。它可以被实际定义为“显著特征中最终被证明是假线索的比例”。q 值为 0.01 意味着在该水平上被判为显著的检验中，平均有 1% 实际上是真零假设。在基因组学领域，q 值与 FDR 校正后的 P 值是同义词，尽管它们的计算方式可能不同。

在 R 中，基础函数 `p.adjust()` 实现了上述大多数 p 值校正方法。对于 q 值，我们可以使用 Bioconductor 中的 `qvalue` 包。下面我们在一组模拟的 p 值上演示如何使用它们。#ref(<fig-multtest>) 中的图表明 Bonferroni 校正的效果很差。FDR（BH）和 q 值方法更好一些，但 q 值方法比 FDR（BH）更为宽松。

```r
library(qvalue)
data(hedenfalk)

qvalues <- qvalue(hedenfalk$p)$q
bonf.pval=p.adjust(hedenfalk$p,method ="bonferroni")
fdr.adj.pval=p.adjust(hedenfalk$p,method ="fdr")

plot(hedenfalk$p,qvalues,pch=19,ylim=c(0,1),
     xlab="raw P-values",ylab="adjusted P-values")
points(hedenfalk$p,bonf.pval,pch=19,col="red")
points(hedenfalk$p,fdr.adj.pval,pch=19,col="blue")
legend("bottomright",legend=c("q-value","FDR (BH)","Bonferroni"),
       fill=c("black","blue","red"))
```

#figure(image("../figures/multtest-1.png", width: 60.0%),
  caption: [     通过不同方法得到的校正后 P 值及其与原始 P 值的关系   ]
)
<fig-multtest>

=== moderated t 检验：利用多重比较的信息
<moderated-t-tests-using-information-from-multiple-comparisons>
在基因组学中，如前所述，我们通常不是只做一次检验，而是做很多次。这意味着我们或许可以利用从所有比较中获得的参数信息来影响单个参数。例如，如果你针对数千个基因在样本间计算出了许多方差，你可以迫使单个方差估计值向方差分布的均值或中位数收缩。这通常能改善单个方差估计的表现，从而提升依赖于方差估计的显著性检验的效果。数值向共同值收缩的程度取决于所使用的具体方法。这类检验一般被称为 moderated t 检验或收缩 t 检验。由 Limma 软件推广的一种方法是使用所谓的“经验贝叶斯方法”。这些方法的主要表述形式是 $hat(V_g) = a V_0 + b V_g$，其中 $V_0$ 是背景变异，$V_g$ 是个体变异。然后，这些方法以各种方式估计 $a$ 和 $b$，从而得到变异的“收缩”版本 $hat(V_g)$。贝叶斯推断可以利用先验知识对数据的性质进行推断。在贝叶斯观点下，先验知识——在这里是其他基因的变异——可以用来计算单个基因的变异。在我们的情形中，$V_0$ 就是我们关于基因变异的先验知识，我们利用这些知识来影响对单个基因的估计。

下面我们模拟一个包含 1000 个基因、3 个实验组和 3 个对照组的基因表达矩阵。每一行是一个基因，在正常情况下我们希望找出差异表达的基因。在本例中，我们从同一分布中模拟数据，因此实际上不应存在任何差异。随后，我们以经验贝叶斯的精神（但方式非常粗糙）使用校正后的标准误估计。我们只是将基因水平的标准误估计值以相等的 $a$ 和 $b$ 权重向中位数收缩。也就是说，我们把单个估计值与所有基因标准误分布的中位数相加，再除以 2。因此，将其代入上面的公式，我们所做的就是：

$ hat(V_g) = \( V_0 + V_g \) \/ 2 $

在下面的代码中，我们通过向量化运算避免了 for 循环或 apply 系列函数。下面的代码从一个假设的分布中抽取基因表达值。由于所有值都来自同一分布，我们不应期望组间存在差异。然后我们计算 moderated 和非 moderated 的 t 检验统计量，并绘制检验的 P 值分布。结果如 #ref(<fig-modTtestChp3>) 所示。

```r
set.seed(100)

#sample data matrix from normal distribution

gset=rnorm(3000,mean=200,sd=70)
data=matrix(gset,ncol=6)

# set groups
group1=1:3
group2=4:6
n1=3
n2=3
dx=rowMeans(data[,group1])-rowMeans(data[,group2])
  
require(matrixStats)

# get the esimate of pooled variance 
stderr = sqrt( (rowVars(data[,group1])*(n1-1) + 
       rowVars(data[,group2])*(n2-1)) / (n1+n2-2) * ( 1/n1 + 1/n2 ))

# do the shrinking towards median
mod.stderr = (stderr + median(stderr)) / 2 # moderation in variation

# esimate t statistic with moderated variance
t.mod <- dx / mod.stderr

# calculate P-value of rejecting null 
p.mod = 2*pt( -abs(t.mod), n1+n2-2 )

# esimate t statistic without moderated variance
t = dx / stderr

# calculate P-value of rejecting null 
p = 2*pt( -abs(t), n1+n2-2 )

par(mfrow=c(1,2))
hist(p,col="cornflowerblue",border="white",main="",xlab="P-values t-test")
mtext(paste("signifcant tests:",sum(p<0.05))  )
hist(p.mod,col="cornflowerblue",border="white",main="",
     xlab="P-values mod. t-test")
mtext(paste("signifcant tests:",sum(p.mod<0.05))  )
```

#figure(image("../figures/modTtestChp3-1.png", width: 60.0%),
  caption: [     由 t 检验和 moderated t 检验得到的 P 值分布   ]
)
<fig-modTtestChp3>

#callout[
#strong[想了解更多吗？]

- 基础统计概念
  - 《Cartoon guide to statistics》，作者 Gonick & Smith \(Gonick and Smith 2005)。该书以漫画形式呈现核心概念，风格幽默，但清晰而准确。
  - 《OpenIntro Statistics》\(Diez et al. 2015)（免费电子书 http:\/\/openintro.org）。该书以清晰易懂的方式介绍基础统计概念，并包含 R 代码。
- R 统计实战指南
  - 《The R book》\(Crawley 2012)。对于任何对统计概念及其在 R 中的应用感兴趣的读者来说，这都是一本核心的 R 参考书。由于本书主要关注在 R 中的应用，因此需要一定的统计学背景。
- 调节检验
  - 差异表达调节检验方法的比较 \(De Hertogh et al. 2010) http:\/\/bmcbioinformatics.biomedcentral.com/articles/10.1186/1471-2105-11-17
  - 使用调节检验检测基因间差异表达的 Limma 方法 \(Smyth Gordon 2004) http:\/\/www.statsci.org/smyth/pubs/ebayes.pdf

]
== 变量之间的关系：线性模型与相关
<relationship-between-variables-linear-models-and-correlation>
在基因组学中，我们经常需要测量或建模变量之间的关系。我们可能想知道肝脏中某个特定基因的表达与患者所接受药物剂量之间的关系。或者，我们可能想知道基因组中特定位点的 DNA 甲基化与样本提供者年龄之间的关系。又或者，我们可能对组蛋白修饰与基因表达之间的关系感兴趣。它们之间是否存在线性关系，即组蛋白修饰越多，基因表达就越高？

在上述情形以及更多类似场景中，线性回归或线性模型可用于对“因变量”或“响应变量”（在上面的例子中是基因表达或甲基化）与一个或多个“自变量”或“解释变量”（在上面的例子中是年龄、药物剂量或组蛋白修饰）之间的关系进行建模。我们的简单线性模型包含以下几个组成部分。

$ Y = beta_0 + beta_1 X + epsilon.alt $

在上式中，$Y$ 是响应变量，$X$ 是解释变量。$epsilon.alt$ 是均值为零的误差项。由于拟合出的直线无法精确预测 $Y$ 的值，因此当我们把每个预测值与原始的 $Y$ 值进行比较时，每个预测都会带有一定的误差。这一误差由 $epsilon.alt$ 项来体现。我们也可以将模型写成如下形式，以强调模型是对 $Y$ 的近似；注意此时我们省去了 $epsilon.alt$ 项：$Y tilde.op beta_0 + beta_1 X$。

下面 #ref(<fig-histoneLmChp3>) 中的图展示了组蛋白修饰（组蛋白 H3 第 4 位赖氨酸的三甲基化形式，即 H3K4me3）与 100 个基因的基因表达之间的关系。蓝色直线是带有估计系数的模型（$hat(y) = hat(beta)_0 + hat(beta)_1 X$，其中 $hat(beta)_0$ 和 $hat(beta)_1$ 分别是 $beta_0$ 和 $beta_1$ 的估计值，$hat(y)$ 表示预测值）。红色线段表示每个数据点各自的误差，对应于上式中的 $epsilon.alt$。

#figure(image("../figures/histoneLmChp3-1.png", width: 60.0%),
  caption: [     组蛋白修饰得分与基因表达之间的关系。组蛋白修饰 H3K4me3 的升高似乎与基因表达的增加相关。每个点代表一个基因   ]
)
<fig-histoneLmChp3>

解释变量可能不止一个。此时我们只需在模型中添加更多的 $X$ 和 $beta$ 即可。如果有两个解释变量，模型将如下所示：

$ Y = beta_0 + beta_1 X_1 + beta_2 X_2 + epsilon.alt $

在这种情况下，我们将拟合一个平面而不是一条直线。不过，我们将在后面几节中描述的拟合过程用于我们的基因表达问题时并不会改变。我们可以再引入一种组蛋白修饰 H3K27me3。这样我们就得到一个含 2 个解释变量的线性模型，拟合出的平面将如 #ref(<fig-histoneLm2chp3>) 所示。基因表达值以位于拟合平面上方和下方的点来表示。线性回归及其利用其他分布的扩展形式（广义线性模型）是计算基因组学中统计检验的核心。我们将在 #ref(<sec-rnaseqanalysis>) 和 #ref(<sec-bsseq>) 中进一步了解回归如何用于计算基因组学的统计假设检验。

#figure(image("../figures/histoneLm2chp3-1.png", width: 65.0%),
  caption: [     基因表达与 H3K4me3 和 H3K27me3 组蛋白修饰的关联。   ]
)
<fig-histoneLm2chp3>

==== 线性模型的矩阵表示
<matrix-notation-for-linear-models>
我们自然可以拥有不止两个解释变量。下面的公式含有 $n$ 个解释变量。

$ Y = beta_0 + beta_1 X_1 + beta_2 X_2 + beta_3 X_3 + . . + beta_n X_n + epsilon.alt $

如果变量很多，用矩阵记号来书写模型会更方便。含两个解释变量的线性模型的矩阵形式如下所示。第一个矩阵就是我们的数据矩阵，其中包含解释变量和一列 1。第二项是一个由 $beta$ 个值构成的列向量。我们还在矩阵乘法中加入了误差项向量 $epsilon.alt$。

$ upright(bold(Y)) = mat(delim: "[", 1, X_(1 \, 1), X_(1 \, 2); 1, X_(2 \, 1), X_(2 \, 2); 1, X_(3 \, 1), X_(3 \, 2); 1, X_(4 \, 1), X_(4 \, 2)) mat(delim: "[", beta_0; beta_1; beta_2) + mat(delim: "[", epsilon.alt_1; epsilon.alt_2; epsilon.alt_3; epsilon.alt_0) $

数据矩阵与 $beta$ 向量的乘积再加上误差项，对每个数据点而言就等价于下面这组方程：

$ Y_1 = beta_0 + beta_1 X_(1 \, 1) + beta_2 X_(1 \, 2) + epsilon.alt_1\
Y_2 = beta_0 + beta_1 X_(2 \, 1) + beta_2 X_(2 \, 2) + epsilon.alt_2\
Y_3 = beta_0 + beta_1 X_(3 \, 1) + beta_2 X_(3 \, 2) + epsilon.alt_3\
Y_4 = beta_0 + beta_1 X_(4 \, 1) + beta_2 X_(4 \, 2) + epsilon.alt_4 $

这个涉及数据矩阵、$beta$ 向量和误差项向量（$epsilon.alt$）相乘的表达式，可以简单地写成如下形式。

$ Y = X beta + epsilon.alt $

在上面的方程中，$Y$ 是响应变量向量，$X$ 是数据矩阵，$beta$ 是系数向量。这种记号更为简洁，在科学论文中经常使用。不过，这也意味着你需要具备一定的线性代数知识，才能读懂这类文献中的数学推导。

=== 如何拟合一条直线
<how-to-fit-a-line>
此时还有一个重要问题尚未解答：我们是如何拟合这条直线的？本质上，我们需要以结构化的方式确定 $beta$ 的值。理解这一点有多种途径，它们最终都殊途同归。下面我们逐一介绍。

==== 代价函数或损失函数方法
<the-cost-or-loss-function-approach>
这是第一种方法，在我看来也最容易理解。我们尝试优化一个函数，通常称之为“代价函数”或“损失函数”。代价函数是模型预测的 $hat(Y)$ 值与原始 $Y$ 值之间差的平方和。优化过程试图找到使预测值与真实值之间的差异最小化的 $beta$ 值。

$ m i n sum \( y_i - \( beta_0 + beta_1 x_i \) \)^2 $

注意，这与我们前面提到的误差项 $epsilon.alt$ 有关。我们实际上是在尝试最小化每个数据点的 $epsilon.alt_i$ 的平方和。我们可以借助一点微积分来完成这个最小化。大致算法如下：

+ 随机选取一个起点，即随机的 $beta$ 值。
+ 对代价函数求偏导数，以确定在代价函数中应该朝哪个方向前进。
+ 朝使代价函数最小化的方向迈出一步。
  - 步长是一个需要选择的参数，存在许多变体。
+ 重复步骤 2、3，直至收敛。

这就是“梯度下降”算法的基础。借助偏导数，我们在代价函数上定义出一个“梯度”，并沿着该梯度进行多次迭代，直至收敛——也就是说，直到结果在设定的幅度标准内不再改善为止。该算法通常会收敛到最优的 $beta$ 值。在 #ref(<fig-3dcostfunc>) 中，我们展示了组蛋白修饰与基因表达数据集在不同 $beta_0$ 和 $beta_1$ 取值下的代价函数。算法会在该图上选取一个点，依据导数逐步移动，并收敛到代价函数“井”的底部。这类优化方法是我们稍后将在 #ref(<sec-unsupervisedLearning>) 和 #ref(<sec-supervisedLearning>) 中介绍的机器学习方法的核心。

#figure(image("../figures/3dcostfunc-1.png", width: 55.0%),
  caption: [     beta 值变化下线性回归的代价函数曲面。优化过程通过实施一种朝曲面最低点方向更新 beta 值的策略，试图找到该曲面中的最低点。   ]
)
<fig-3dcostfunc>

==== 不是代价函数，而是最大似然函数
<not-cost-function-but-maximum-likelihood-function>
我们也可以从更偏统计学的角度来思考这个问题。本质上，我们是在为模型寻找最优的统计参数（在本例中即 $beta$ 值），使得在给定解释变量的条件下，模型最有可能产生这样的数据点散布。这就是所谓的“最大似然”方法。该方法假定给定的响应变量 $y_i$ 服从均值为 $beta_0 + beta_1 x_i$、方差为 $s^2$ 的正态分布。因此，观测到任意给定 $y_i$ 值的概率取决于 $beta_0$ 和 $beta_1$ 的取值。由于解释变量 $x_i$ 在我们的数据集中是固定的，我们可以通过改变 $beta_0$ 和 $beta_1$ 的取值来最大化观测到任意给定 $y_i$ 的概率。关键在于找到这样一组 $beta_0$ 和 $beta_1$ 值：在给定解释变量的条件下，它们能使观测到数据集中所有响应变量的概率最大化。在上述假设下，观测到某个响应变量 $y_i$ 的概率如下所示。注意，这里假定方差是恒定的，且 $s^2 = frac(sum epsilon.alt_i, n - 2)$ 是总体方差 $sigma^2$ 的无偏估计。

$ P \( y_i \) = frac(1, s sqrt(2 pi)) e^(- 1 / 2 (frac(y_i - \( beta_0 + beta_1 x_i \), s))^2) $

顺着上面的概率方程，线性回归的似然函数（如下面的 $L$ 所示）就是所有数据点的 $P \( y_i \)$ 的乘积。

$ L = P \( y_1 \) P \( y_2 \) P \( y_3 \) . . P \( y_n \) = product_(i = 1)^n P_i $

通过一些代数变形、正态分布假设以及取对数（因为相加比相乘更容易），可以将其简化为下面的方程。

$ l n \( L \) = - n l n \( s sqrt(2 pi) \) - frac(1, 2 s^2) sum_(i = 1)^n \( y_i - \( beta_0 + beta_1 x_i \) \)^2 $

可以看到，该函数的右半部分正是上文定义的代价函数的负值。如果我们想优化这个函数，就需要对它关于 $beta$ 参数求导。这意味着我们可以忽略第一部分，因为其中不含 $beta$ 项。这样一来，问题就简化为代价函数的负值。因此，这种方法得到的结果与代价函数方法完全相同。区别在于，我们是在统计学的范畴内定义这个问题的。这个函数仍然有待优化，而这可以通过一些微积分运算来完成，无需借助迭代方法。

最大似然方法还为回归开辟了其他可能性。在上面的例子中，我们假定均值附近的点服从正态分布。然而，在其他一些情形下，这一假设可能并不成立。例如，对于计数数据，均值与方差之间的关系并非恒定：均值计数越高，方差越大。在这些情况下，基于最大似然估计的回归框架仍然可以使用。我们只需改变关于分布的基本假设，用新的分布来计算似然，并针对该似然最大化相应参数。这就引出了“广义线性模型”方法，其中响应变量的误差可以服从正态分布以外的其他分布。我们将在 #ref(<sec-rnaseqanalysis>) 和 #ref(<sec-bsseq>) 中看到这些广义线性模型的例子。

==== 线性代数与线性回归的闭式解
<linear-algebra-and-closed-form-solution-to-linear-regression>
我们要描述的最后一种方法是利用线性代数进行最小化的过程。如果你觉得这个概念有难度，可以放心跳过这部分内容，但科学论文和其他书籍经常使用矩阵记号和线性代数来定义并求解回归问题。在这种情况下，我们不采用迭代方法，而是通过对各个 $beta$ 显式地求导并令导数为零来最小化代价函数。这可以借助线性代数和矩阵微积分来实现。这种方法也称为“普通最小二乘法”。我们在此不展示完整的推导过程，但下面的表达式就是我们要以矩阵记号最小化的对象，它基本上就是上文定义的同一个最小化问题的另一种记法。请记住 $epsilon.alt_i = Y_i - \( beta_0 + beta_1 x_i \)$

$ sum epsilon.alt_i^2 = epsilon.alt^T epsilon.alt = \( Y - beta X \)^T \( Y - beta X \)\
= Y^T Y - 2 beta^T Y + beta^T X^T X beta $ 重新整理各项后，我们对 $epsilon.alt^T epsilon.alt$ 关于 $beta$ 求导，并令其等于零。由此得到 $beta$ 的估计值 $hat(beta)$：

$ hat(beta) = \( X^T X \)^(- 1) X^T Y $

这需要计算 $X^T X$ 项的逆矩阵，对于大型矩阵来说可能很慢。对于规模更大的问题，对代价函数的导数采用迭代方法会更快。这种线性代数记法是你在论文或其他资料中经常见到的。如果输入数据矩阵 X 并求解 $\( X^T X \)^(- 1)$，对于简单回归，你会得到如下所示的 $beta_0$ 和 $beta_1$ 的值。不过，需要指出的是，这个简单线性回归的情形完全可以不用矩阵运算、直接用代数方法求解：只需对 $sum \( y_i - \( beta_0 + beta_1 x_i \) \)^2$ 关于 $beta_1$ 求导，重新整理各项并令导数等于零即可。

$ hat(beta_1) = frac(sum \( x_i - overline(X) \) \( y_i - overline(Y) \), sum \( x_i - overline(X) \)^2) $ $ hat(beta_0) = overline(Y) - hat(beta_1) overline(X) $

==== 在 R 中拟合直线
<fitting-lines-in-r>
了解了这么多理论之后，你会惊讶于在 R 中拟合直线竟如此简单。只需使用 `lm()` 函数即可，该函数名代表线性模型（linear models）。下面我们在一个模拟数据集上演示，并绘制拟合结果。第一步是模拟数据。我们先确定 $beta_0$ 和 $beta_1$ 的值，然后确定用于模拟误差项 $epsilon.alt$ 的方差参数 $sigma$。我们先利用线性方程 $Y = beta 0 + beta_1 X$，针对一组 $X$ 值计算出 $Y$ 的值，然后再加上误差项，得到我们的模拟值。

```r
# set random number seed, so that the random numbers from the text
# is the same when you run the code.
set.seed(32)

# get 50 X values between 1 and 100
x = runif(50,1,100)

# set b0,b1 and variance (sigma)
b0 = 10
b1 = 2
sigma = 20
# simulate error terms from normal distribution
eps = rnorm(50,0,sigma)
# get y values from the linear equation and addition of error terms
y = b0 + b1*x+ eps
```

现在我们用 `lm()` 函数来拟合一条直线。该函数需要一个公式，还可以选择性地传入一个数据框。我们需要在 `lm()` 函数中传入如下表达式 `y~x`，其中 `y` 是模拟得到的 $Y$ 值，`x` 是解释变量 $X$。然后我们使用 `abline()` 函数绘制拟合直线。结果如图 #ref(<fig-geneExpLinearModel>) 所示。

```r
mod1=lm(y~x)

# plot the data points
plot(x,y,pch=20,
     ylab="Gene Expression",xlab="Histone modification score")
# plot the linear fit
abline(mod1,col="blue")
```

#figure(image("../figures/geneExpLinearModel-1.png", width: 60.0%),
  caption: [     用线性回归建模基因表达与组蛋白修饰得分。   ]
)
<fig-geneExpLinearModel>

=== 如何估计系数的误差
<how-to-estimate-the-error-of-the-coefficients>
由于我们是用样本来估计系数的，因此这些系数并不精确；每抽取一个随机样本，它们都会有所变化。在 #ref(<fig-regCoeffRandomSamples>) 中，我们从总体中抽取多个样本并对每个样本拟合直线；每换一个样本，直线都会略有变化。我们将每个样本的数据点和拟合直线叠加绘制在一起。当我们抽取 200 个样本并对每个样本拟合直线时，各条拟合直线是可变的。而且，我们会得到 $beta$ 值的近似正态分布，它具有确定的均值和标准差，这个标准差被称为系数的标准误。

#figure(image("../figures/regCoeffRandomSamples-1.png", width: 55.0%),
  caption: [     回归系数随每个随机样本而变化。该图展示了使用数据点样本进行回归时回归系数的变异性。直方图描绘了 $b_0$ 和 $b_1$ 系数的这种变异性。   ]
)
<fig-regCoeffRandomSamples>

通常情况下，我们无法接触到总体，因此无法进行重复抽样、模型拟合以及系数标准误的估计。但有统计理论可以帮助我们从样本推断总体的性质。当我们假设误差项具有恒定方差且均值为零时，就可以对回归系数 $beta$ 的不确定性进行建模。简单回归中 $beta$ 的标准误估计如下（此处直接给出，不作推导）。

$ s = R S E = sqrt(frac(sum \( y_i - \( beta_0 + beta_1 x_i \) \)^2, n - 2)) = sqrt(frac(sum epsilon.alt^2, n - 2))\
S E \( hat(beta_1) \) = s / sqrt(sum \( x_i - overline(X) \)^2)\
S E \( hat(beta_0) \) = s sqrt(1 / n + frac(overline(X)^2, sum \( x_i - overline(X) \)^2)) $

注意，$S E \( beta_1 \)$ 取决于残差方差的估计值，即 $s$，也称为 #strong[残差标准误（Residual Standard Error，RSE）]。还要注意，标准误取决于 $X$ 的离散程度。如果 $X$ 值的变异更大，标准误就会更低。这在直觉上是合理的：如果 $X$ 的离散程度较低，那么与拟合到相同数量但覆盖 X 轴更大范围的点所得的回归线相比，回归线能够“摆动”的幅度会更大。

标准误的估计值还可以用来计算置信区间和进行假设检验，因为下面这个被称为 t 分数（t-score）的量近似服从自由度为 $n - p$ 的 t 分布，其中 $n$ 是数据点的个数，$p$ 是估计的系数个数。

$ frac(hat(beta_i) - beta_t e s t, S E \( hat(beta_i) \)) $

我们常常想检验某个系数是否等于零这一原假设。对于简单回归而言，这可能意味着检验解释变量与响应变量之间是否存在关系。我们按如下方式计算 t 分数 $frac(hat(beta_i) - 0, S E \( hat(beta_i) \))$，并将其与自由度为 $d . f . = n - p$ 的 t 分布进行比较，从而得到 p 值。

我们还可以利用置信区间来计算回归系数的不确定性，置信区间是可能包含 $beta_i$ 的数值范围。$hat(beta_i)$ 的 95% 置信区间为 $hat(beta_i)$ ± $t_0.975 S E \( hat(beta_i) \)$。$t_0.975$ 是自由度为 $d . f . = n dash.en p$ 的 t 分布的 97.5% 分位数。

在 R 中，`summary()` 函数会对所有系数检验原假设 $beta_i = 0$。该函数接受由 `lm()` 函数得到的模型输出。为了演示这一点，我们先来获取一些数据。下面的过程模拟了将在回归场景中使用的数据，这有助于我们考察线性模型期望以怎样的方式对数据进行建模。

有了数据之后，我们就可以构建模型并调用 `summary` 函数。然后，我们将使用 `confint()` 函数来获取系数的置信区间，并使用 `coef()` 函数从模型中提取估计的系数。

```r
mod1=lm(y~x)
summary(mod1)
```

```
## 
## Call:
## lm(formula = y ~ x)
## 
## Residuals:
##    Min     1Q Median     3Q    Max 
## -77.11 -18.44   0.33  16.06  57.23 
## 
## Coefficients:
##             Estimate Std. Error t value Pr(>|t|)    
## (Intercept) 13.24538    6.28869   2.106   0.0377 *  
## x            0.49954    0.05131   9.736 4.54e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Residual standard error: 28.77 on 98 degrees of freedom
## Multiple R-squared:  0.4917, Adjusted R-squared:  0.4865 
## F-statistic: 94.78 on 1 and 98 DF,  p-value: 4.537e-16
```

```r
# get confidence intervals 
confint(mod1)
```

```
##                 2.5 %     97.5 %
## (Intercept) 0.7656777 25.7250883
## x           0.3977129  0.6013594
```

```r
# pull out coefficients from the model
coef(mod1)
```

```
## (Intercept)           x 
##  13.2453830   0.4995361
```

`summary()` 函数会打印出一份非常详尽的数值列表。其中 "Coefficients"（系数）部分给出了估计值、相应的标准误、t 分数，以及来自假设检验 $H_0 : beta_i = 0$ 的 p 值。正如你所见，我们得到的系数估计值及其标准误，与通过反复抽样并得到系数分布所得的结果十分接近。这就是统计推断在发挥作用——仅凭一个样本，我们就能在一定误差范围内估计总体的性质。

=== 模型的准确性
<accuracy-of-the-model>
如果你观察过 `summary()` 函数的表格输出，想必已经注意到其中还有一些其他输出项，例如 "Residual standard error"（残差标准误）、"Multiple R-squared"（多重 R 方）和 "F-statistic"（F 统计量）。这些都是评估模型准确性时非常有用的指标，我们将逐一加以解释。

#strong[RSE] 就是误差项的平方和除以自由度后再取平方根，即 $n - p$。在简单线性回归的情形下，自由度为 $n - 2$。误差项的平方和也称为 #strong["残差平方和"]，即 RSS。因此，RSE 的计算方式如下：

$ s = R S E = sqrt(frac(sum \( y_i - hat(Y_i) \)^2, n - p)) = sqrt(frac(R S S, n - p)) $

RSE 是评估模型拟合优度的一种方式。RSE 越大，模型越差。然而，这是一个以 $Y$ 为单位的绝对度量，我们没有可与之比较的参照。一个想法是，为了便于比较，我们将其除以某个更简单模型的 RSS。在这里，这个更简单的模型就是只含截距的模型 $beta_0$。一个非常糟糕的模型，其解释变量的系数会接近于零，此时该模型的 RSS 将接近于只含截距的模型的 RSS。在这样的模型中，截距将等于 $overline(Y)$。事实证明，只含截距的模型的 RSS 被称为 #emph["总平方和"或 TSS]。好的模型会有较低的 $R S S \/ T S S$。指标 $R^2$ 利用这些量计算出一个介于 0 和 1 之间的分数，越接近 1，模型越好。其计算方式如下：

$ R^2 = 1 - frac(R S S, T S S) = frac(T S S - R S S, T S S) = 1 - frac(R S S, T S S) $

公式中的 $T S S - R S S$ 部分通常被称为模型中的“解释变异”（explained variability）。分母部分则对应“总变异”（total variability）。按照这种解释，“解释变异”越高，模型就越好。对于只有一个解释变量的简单线性回归，$R^2$ 的平方根是一个被称为相关系数绝对值的量，它可以针对任意一对变量进行计算，而不仅限于响应变量和解释变量。#emph[相关]（correlation）是两个变量之间线性关系的一般性度量。最常用的相关度量之一是 Pearson 相关系数。严格来说，它是 X 与 Y 的 #emph[协方差]（covariance）除以 X 与 Y 标准差的乘积。在 R 中，可以用 `cor()` 函数来计算它。

$ r_(x y) = frac(c o v \( X \, Y \), sigma_x sigma_y) = frac(sum_(i = 1)^n \( x_i - macron(x) \) \( y_i - macron(y) \), sqrt(sum_(i = 1)^n \( x_i - macron(x) \)^2 sum_(i = 1)^n \( y_i - macron(y) \)^2)) $ 在上式中，$c o v$ 是协方差；与相关系数类似，它同样是衡量两个变量共同变化程度的量。如果两个变量表现出相似的行为，它们的协方差通常为正值；如果行为相反，协方差则为负值。然而，这些取值是没有界限的。一种对协方差进行归一化的方式是将协方差除以 X 与 Y 的标准误的乘积。这样便将取值限定在 -1 和 1 之间，如前所述，这就是 Pearson 相关系数。以相似方式变化的变量对会得到正的系数，以相反方式变化的变量对会得到负的系数，而不具有线性关系的变量对的相关系数将为 $0$ 或接近 $0$。在 #ref(<fig-CorCovar>) 中，我们针对不同的散点图展示了 $R^2$、相关系数和协方差。

#figure(image("../figures/CorCovar-1.png", width: 100.0%),
  caption: [     不同散点图的相关系数与协方差。   ]
)
<fig-CorCovar>

对于简单线性回归，相关系数可用于评估模型。然而，当像多元线性回归那样存在不止一个解释变量时，它作为总体精度的度量就不再适用了。在这种情况下，$R^2$ 才是衡量模型精度的指标。有趣的是，在多元线性回归中，预测值与原始响应变量之间相关系数的平方（$\( c o r \( Y \, hat(Y) \) \)^2$）等于 $R^2$。

我们要介绍的最后一个精度度量——或者说是模型拟合的总体度量——是 #emph[F 统计量]（F-statistic）。这个量同样依赖于 RSS 和 TSS。它还能回答一个其他指标难以轻易回答的重要问题：是否存在具有预测价值的解释变量，换句话说，是否所有解释变量的系数都为零。我们可以把零假设写成如下形式：

$ H_0 : beta_1 = beta_2 = beta_3 = . . . = beta_p = 0 $

备择假设则为：

$ H_1 : upright("at least one ") beta_i eq.not 0 $

请记住，$T S S - R S S$ 类似于“解释变异”，而 RSS 类似于“未解释变异”。对于 F 统计量，我们用解释方差除以未解释方差。解释方差就是 $T S S - R S S$ 除以自由度，而未解释方差就是 RSE。该比值将服从含两个参数的 F 分布，这两个参数分别是解释方差的自由度和未解释方差的自由度。线性模型的 F 统计量按如下方式计算。

$ F = frac(\( T S S - R S S \) \/ \( p - 1 \), R S S \/ \( n - p \)) = frac(\( T S S - R S S \) \/ \( p - 1 \), R S E) tilde.op F \( p - 1 \, n - p \) $

如果两个方差相同，比值将为 1；而当 $H_0$ 为真时，可以证明 $\( T S S - R S S \) \/ \( p - 1 \)$ 的期望值为 $sigma^2$，而后者正是由 RSE 估计的。因此，如果两个方差差异显著，该比值就必须显著大于 1。如果比值足够大，我们就可以拒绝零假设。为了对此进行判断，我们需要使用软件，或者根据计算得到的参数查询 F 统计量表。在 R 中，函数 `qf()` 可用于计算该比值的临界值。与逐一考察各系数的显著性相比，F 检验的优势在于能够规避多重检验问题。如果解释变量很多，那么至少有 5% 的时候（假设我们以 0.05 作为 p 值显著性阈值），由系数 t 检验得到的 p 值会是错误的。总而言之，在检验解释变量与响应变量之间是否存在任何关联时，F 检验是更好的选择。

=== 含分类变量的回归
<regression-with-categorical-variables>
线性回归的一个重要特性是可以将分类变量用作解释变量，这一特性在基因组学中非常有用，因为解释变量往往就是分类变量。结合具体情境来说，在我们的组蛋白修饰例子中，还可以把启动子是否含有 CpG 岛作为一个变量纳入。此外，在差异表达分析中，我们通常检验不同条件之间的差异，而这些条件可以在线性回归中编码为分类变量。如果只有 2 个条件，我们当然也可以用 t 检验；但如果条件更多，并且还有其他需要控制的变量（例如样本的年龄或性别），我们就必须在统计中把这些因素考虑进去，而单靠 t 检验无法处理这样的复杂性。另外，当模型中包含分类变量时，也可以同时包含数值变量，模型中并不只能包含一种类型的变量。

最简单的含分类变量的模型只包含两个水平，可以用 0 和 1 来编码。下面我们展示带分类变量的线性回归，然后绘制拟合直线。该图如 #ref(<fig-LMcategorical>) 所示。

```r
set.seed(100)
gene1=rnorm(30,mean=4,sd=2)
gene2=rnorm(30,mean=2,sd=2)
gene.df=data.frame(exp=c(gene1,gene2),
                  group=c( rep(1,30),rep(0,30) ) )

mod2=lm(exp~group,data=gene.df)
summary(mod2)
```

```
## 
## Call:
## lm(formula = exp ~ group, data = gene.df)
## 
## Residuals:
##     Min      1Q  Median      3Q     Max 
## -4.7290 -1.0664  0.0122  1.3840  4.5629 
## 
## Coefficients:
##             Estimate Std. Error t value Pr(>|t|)    
## (Intercept)   2.1851     0.3517   6.214 6.04e-08 ***
## group         1.8726     0.4973   3.765 0.000391 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Residual standard error: 1.926 on 58 degrees of freedom
## Multiple R-squared:  0.1964, Adjusted R-squared:  0.1826 
## F-statistic: 14.18 on 1 and 58 DF,  p-value: 0.0003905
```

```r
require(mosaic)
plotModel(mod2)
```

#figure(image("../figures/LMcategorical-1.png", width: 50.0%),
  caption: [     以 0 和 1 编码的分类变量的线性模型。   ]
)
<fig-LMcategorical>

我们甚至可以比较多于两个的水平，而且无需自己编码，直接把分类变量传给 `lm()` 函数即可。

```r
gene.df=data.frame(exp=c(gene1,gene2,gene2),
                  group=c( rep("A",30),rep("B",30),rep("C",30) ) 
                  )

mod3=lm(exp~group,data=gene.df)
summary(mod3)
```

```
## 
## Call:
## lm(formula = exp ~ group, data = gene.df)
## 
## Residuals:
##     Min      1Q  Median      3Q     Max 
## -4.7290 -1.0793 -0.0976  1.4844  4.5629 
## 
## Coefficients:
##             Estimate Std. Error t value Pr(>|t|)    
## (Intercept)   4.0577     0.3781  10.731  < 2e-16 ***
## groupB       -1.8726     0.5348  -3.502 0.000732 ***
## groupC       -1.8726     0.5348  -3.502 0.000732 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Residual standard error: 2.071 on 87 degrees of freedom
## Multiple R-squared:  0.1582, Adjusted R-squared:  0.1388 
## F-statistic: 8.174 on 2 and 87 DF,  p-value: 0.0005582
```

=== 回归的陷阱
<regression-pitfalls>
在大多数情况下，应当查看误差项（残差）与拟合值的图。如果该图中出现任何结构，就表明存在问题，例如非线性、误差项相关、方差非恒定，或某些异常值主导了拟合。下面我们简要说明线性回归中可能出现的这些问题。

===== 非线性
<non-linearity>
如果真实的关系远非线性，预测精度会下降，其他所有结论也都值得怀疑。在某些情况下，用 $l o g X$、$sqrt(X)$ 和 $X^2$ 对数据进行变换可以解决这个问题。

===== 解释变量之间的相关
<correlation-of-explanatory-variables>
如果解释变量之间存在相关，可能导致一种 \
称为多重共线性的现象。一旦发生，系数的标准误（SE）估计值会过大。这种情况通常在时间序列数据中观察到。

===== 误差项的相关
<correlation-of-error-terms>
该假设要求响应变量的误差彼此不相关。如果误差相关，系数的置信区间可能会过窄。

===== 误差项方差不恒定
<non-constant-variance-of-error-terms>
这意味着无论预测变量取值如何，不同响应变量的误差都具有相同的方差。如果误差方差不恒定（例如：误差随 X 值增大而增大），由于模型假设方差恒定，这将导致标准误的估计不可靠。在某些情况下，对数据进行变换（如 $l o g X$ 和 $sqrt(X)$）会有所帮助。

===== 离群点与高杠杆点
<outliers-and-high-leverage-points>
离群点是 Y 的极端值，高杠杆点是异常的 X 值。这两类极端值都能影响拟合直线和标准误。在某些情况下（例如存在测量误差时），可以将它们从数据中剔除，以获得更好的拟合。

#callout[
#strong[想了解更多吗？]

- 线性模型与包含矩阵记号的方程推导
  - Kutner、Nachtsheim 等人所著的 #emph[Applied Linear Statistical Models] \(Kutner et al. 2003)
  - Hastie 和 Tibshirani 所著的 #emph[Elements of Statistical Learning] \(Friedman et al. 2001)
  - James、Witten 等人所著的 #emph[An Introduction to Statistical Learning] \(James et al. 2013)

]
== 习题
<exercises>
=== 如何汇总一组数据点：统计分布背后的思想
<how-to-summarize-collection-of-data-points-the-idea-behind-statistical-distributions-1>
+ 计算下面这组模拟数据各行的均值和方差，并使用 `hist()` 和 `boxplot()` 函数绘制均值和方差的分布图。\[难度：#strong[初级/中级]\]

```r
set.seed(100)

#sample data matrix from normal distribution
gset=rnorm(600,mean=200,sd=70)
data=matrix(gset,ncol=6)
```

#callout[
#set enum(numbering: "1.", start: 2)
+ 使用上面生成的数据，用 `sd()` 函数计算均值分布的标准差。请记住总体参数为 $sigma = 70$ 和 $n = 6$，将其与由中心极限定理得到的标准误进行比较。如果我们用 `data=matrix(rnorm(6000,mean=200,sd=70),ncol=6) keeping the number of samples per dataset constant, as n=6` 模拟更多数据，从随机样本得到的估计会如何变化？\[难度：#strong[初级/中级]\]

+ 使用 `rpois()` 函数模拟 30 个随机变量。重复此过程 1000 次并计算每个样本的均值。用直方图绘制均值的抽样分布。求该分布的第 2.5 和第 97.5 百分位数。\[难度：#strong[初级/中级]\]

+ 使用 `t.test()` 函数计算下面由 `rpois()` 函数模拟生成的第一个随机样本 `pois1` 的均值置信区间。\[难度：#strong[中级]\]
]

```r
#HINT
set.seed(100)

#sample 30 values from poisson dist with lamda paramater =30
pois1=rpois(30,lambda=5)
```

#callout[
#set enum(numbering: "1.", start: 5)
+ 对 `pois1` 使用自助法计算均值的置信区间。\[难度：#strong[中级/高级]\]
+ 比较 `t.test` 得到的均值理论置信区间与自助法置信区间。它们相似吗？\[难度：#strong[中级/高级]\] \
+ 尝试重新绘制下面这幅展示中心极限定理（CLT）概念的图。\[难度：#strong[高级]\]
]

=== 如何检验样本间的差异
<how-to-test-for-differences-in-samples>
+ 使用随机化方法、`t-test()` 函数和 `wilcox.test()` 函数检验以下模拟基因的均值差异。用直方图和箱线图绘制分布。\[难度：#strong[中级/高级]\]

```r
set.seed(101)
gene1=rnorm(30,mean=4,sd=3)
gene2=rnorm(30,mean=3,sd=3)
```

#callout[
#set enum(numbering: "1.", start: 2)
+ 使用随机化方法、`t-test()` 函数和 `wilcox.test()` 函数检验以下模拟基因的均值差异。用直方图和箱线图绘制分布。\[难度：#strong[中级/高级]\]
]

```r
set.seed(100)
gene1=rnorm(30,mean=4,sd=2)
gene2=rnorm(30,mean=2,sd=2)
```

#callout[
#set enum(numbering: "1.", start: 3)
+ 本练习需要一个额外的数据集。按如下方式读入基因表达数据集：`gexpFile=system.file("extdata","geneExpMat.rds",package="compGenomRData") data=readRDS(gexpFile)`。该数据包含 100 个差异表达基因。前 3 列是测试样本，后 3 列是对照样本。对每个基因做一次 t 检验（每一行是一个基因），并记录 p 值。然后，按照本章“Moderated t-tests（修正 t 检验）”一节所示的方法做修正 t 检验，并记录 p 值。绘制 p 值直方图，并以 $0.05$ 为阈值比较两种方法在显著检验数量上的差异。对 p 值分别使用 FDR（BH）、Bonferroni 和 q-value 校正方法。计算每种方法下有多少校正后的 p 值低于 0.05。\[难度：#strong[中级/高级]\]
]

=== 变量之间的关系：线性模型与相关性
<relationship-between-variables-linear-models-and-correlation-1>
下面我们将模拟后续练习所需的 X 和 Y 值。

```r
# set random number seed, so that the random numbers from the text
# is the same when you run the code.
set.seed(32)

# get 50 X values between 1 and 100
x = runif(50,1,100)

# set b0,b1 and variance (sigma)
b0 = 10
b1 = 2
sigma = 20
# simulate error terms from normal distribution
eps = rnorm(50,0,sigma)
# get y values from the linear equation and addition of error terms
y = b0 + b1*x+ eps
```

+ 运行代码，然后拟合一条基于 X 预测 Y 的直线。 \[难度：#strong[中级]\]

+ 绘制散点图和拟合直线。 \[难度：#strong[中级]\]

+ 计算相关系数和 R^2。 \[难度：#strong[中级]\]

+ 运行 `summary()` 函数，并尝试从 `summary` 返回的对象中提取模型的 P 值。参见 `?summary.lm`。\[难度：#strong[中级/高级]\]

+ 绘制残差与拟合值的关系图，方法是以 `which=1` 作为第二个参数调用 `plot()` 函数。第一个参数是 `lm()` 返回的模型。 \[难度：#strong[高级]\]

+ 在接下来的练习中，请读取组蛋白修饰数据集。使用以下代码获取文件路径：

```
hmodFile=system.file("extdata",
                    "HistoneModeVSgeneExp.rds",
                     package="compGenomRData")`
```

数据集中有 3 列，分别是每个基因的 H3K4me3、H3K27me3 测量水平和基因表达水平。读入数据后，绘制 H3K4me3 与基因表达的散点图。 \[难度：#strong[初级]\]

#callout[
#set enum(numbering: "1.", start: 7)
+ 绘制 H3K27me3 与基因表达的散点图。 \[难度：#strong[初级]\]

+ 拟合用于预测基因表达数据的模型：1) 仅以 H3K4me3 作为解释变量；2) 仅以 H3K27me3 作为解释变量；3) 同时以 H3K4me3 和 H3K27me3 作为解释变量。检查每种情况下 `summary()` 函数的输出，哪些项是显著的。 \[难度：#strong[初级/中级]\]

+ 同时使用 H3K4me3 和 H3K27me3 的模型是否优于仅使用 H3K4me3 的模型？ \[难度：#strong[中级]\]

+ 绘制 H3k4me3 与 H3k27me3 的散点图。观察那些不遵循线性趋势的点，它们是否聚集在图的某些区段？附加题：这些点是否存在生物学或技术上的解释？ \[难度：#strong[中级/高级]\]
]
