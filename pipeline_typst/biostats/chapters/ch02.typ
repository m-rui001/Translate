#import "../template.typ": *

= 第 2 章　统计建模


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/StatDiagram.png", width: 45%))
]


在上一章中，生成模型及其参数值都是已知的，这为我们提供了可用于决策的概率——例如判断我们是否真的找到了一个表位。而在许多实际情形中，生成模型和参数都是未知的，我们需要利用已收集的数据来估计它们。统计建模是从数据#emph[向上];推导出一个#emph[可能];合理地解释这些数据的模型#footnote[即使我们找到了一个能完美解释当前所有数据的模型，现实也可能更为复杂。一组新数据可能让我们得出需要另一个模型的结论，而该模型可能把当前模型作为特例或近似包含在内。];。这种向上推理的步骤称为统计#strong[推断];。本章将介绍一些作为推断基石的分布和估计机制。虽然本章的例子都是参数化的（即统计模型只含少量未知参数），但我们讨论的原理具有普遍适用性。


== 2.1　本章目标


在本章中，我们将：


- 认识到两个经常被混淆的主题之间的区别：“概率”与“统计”。
- 使用直方图及其他可视化技巧，将数据拟合到概率分布。
- 通过一个模拟实验，初步接触一种被称为#strong[最大似然];的估计方法。
- 在拥有先验信息的情况下从数据进行推断。为此我们将使用贝叶斯范式，这会涉及一些具有特殊定制性质的新分布。我们将通过模拟来观察贝叶斯估计与单纯应用最大似然有何不同。
- 利用统计模型和估计方法来评估二项分布与多项分布中的依赖关系。
- 分析一些整理成表格的、具有历史意义的基因组数据。
- 为#strong[相互依赖的];数据建立马尔可夫链模型。
- 完成几个具体的应用：在全基因组中计数基序（motif），并操作专门用于基因组数据的特殊 Bioconductor 类。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/Parameters.png", width: 45%))
]


#aside-note[#strong[参数示例];：单个参数 $lambda$ 定义了泊松分布。字母 $mu$ 常用来表示正态分布的均值。更一般地，我们用希腊字母 $theta$ 来指代确定一个概率模型所需的参数元组。例如，在二项分布的情形下，$theta = ( n \, p )$ 由两个数组成：一个正整数和一个介于 0 与 1 之间的实数。]


==== 参数是关键。


在第 1 章中我们看到，在表位示例中，只要知道所有参数的取值，我们就能使用概率模型，并基于手头的数据对原假设进行检验。我们将通过一些真实例子和计算机模拟来了解统计建模的不同方法，但首先让我们根据可获得信息的多少，区分两种不同的情况。


== 2.2　统计模型与概率模型的区别


当我们知道一个能够刻画数据随机性的良好生成模型，#emph[并且];知道其参数的真实取值时，就可以进行概率分析。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/ProbaDiagram.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.1　我们在第 1 章得到的概率模型。数据以绿色表示为 $x$。如果我们知道 $theta$ 的真实取值，那么对于 $x$ 的所有可能取值，我们都能计算出观测到 $x$ 的概率，尤其是对于我们实际观测到的某个 $x$。]]
]


在表位示例中，已知每个位置上的假阳性按 Bernoulli(0.01) 发生，再加上受检的患者样本数和蛋白质的长度，这意味着#emph[没有任何未知参数];。


在这种情况下，我们可以像图 2.1 所示的那样，用数学#strong[演绎];来计算某个事件的概率。在表位示例中，我们使用给定参数 $lambda = 0.5$ 的泊松概率作为#strong[零模型];。通过数学演绎我们得以得出结论：看到最大值为 7 或更大的机会约为 $10^(- 4)$，因此在该模型（即“原假设”）下，实际观测到的数据是极不可能出现的。


现在假设我们知道患者人数和蛋白质的长度（这些由实验设计给定），但不知道分布本身以及假阳性率。一旦观测到数据，我们就需要#emph[自下而上];地从数据出发，既要估计出一个概率模型 $F$（泊松分布、正态分布、二项分布），还要最终估计出该模型缺失的参数。这就是我们将在本章中讲解的统计#strong[推断];。


== 2.3　统计建模的一个简单例子


==== 从数据开始


建模过程包含两个部分。首先，我们需要一个合理的概率#emph[分布];来刻画数据生成过程。正如第 1 章所述，离散计数数据可以用简单的概率分布来建模，例如二项分布、多项分布或泊松分布。正态分布（即钟形曲线）通常是连续型测量的良好模型。分布也可以是这些基本分布的更复杂的混合（详见第 4 章）。


让我们重新审视上一章的表位示例，先不考虑那个棘手的离群值。


```r
load("../data/e100.RData")
e99 = e100[-which.max(e100)]
```


==== 拟合优度：可视化评估


我们的第一步是从候选分布中寻找一个拟合；这需要借助图形和定量的拟合优度图。对于离散数据，我们可以像图 2.2 那样绘制频率条形图（对于连续数据，则看直方图）。


```r
barplot(table(e99), space = 0.8, col = "chartreuse4")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-twopoisson-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.2　不含离群值的表位数据的观测分布。]]
]


然而，如果不进行比较，很难判断哪个理论分布对数据的拟合最好。一种可视化的#strong[拟合优度];图称为 #strong[rootogram（根图）];#raw("( Cleveland 1988 )");；它将观测计数的条形悬挂在理论值（红色点）的下方。如果计数与其理论值完全一致，矩形框的底部就会与水平轴精确对齐。


```r
library("vcd")
gf1 = goodfit( e99, "poisson")
rootogram(gf1, xlab = "", rect_gp = gpar(fill = "chartreuse4"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-stat-rooto-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.3　根图：红色圆点表示理论值的平方根，下垂的矩形表示观测频率的平方根。（我们稍后会看到 #raw("goodfit"); 函数是如何决定使用哪个 $lambda$ 的。）]]
]


#callout("warning", [问题 2.1])[
为了校准已知泊松变量时这类图形的样子，请用 #raw("rpois"); 以 $lambda$ = 0.05 生成 100 个泊松分布的随机数，并绘制它们的根图。

]


#callout("note", [解答])[
```r
simp = rpois(100, lambda = 0.05)
gf2 = goodfit(simp, "poisson")
rootogram(gf2, xlab = "")
```

]


可以看到，#raw("e99"); 的根图与泊松模型拟合得相当好。但请记住，这是在我们去除了离群值之后才实现的。泊松分布完全由一个参数决定，该参数通常称为泊松均值 $lambda$。在大多数我们能猜测数据服从泊松分布的情形中，都需要从数据中估计这个泊松参数。


估计 $lambda$ 最常用的方法是选取使观测数据出现可能性最大的值 $hat(lambda)$。这称为#strong[最大似然估计];#raw("( Rice 2006, chap. 8 , Section 5)");，常缩写为 #strong[MLE];。我们将在下一节中阐释这个看似矛盾的想法。


虽然我们在猜测概率分布之前先剔除了那个极端观测值，但在后续分析中，我们仍将把它放回数据中。实际上，我们并不知道是否存在离群值，也不知道是哪个（哪些）数据点。把它留在数据中的效果是使我们对均值的估计偏高，这反过来会使我们在原模型下观察到 7 这个值的可能性更大，从而导致更大的 p 值。因此，如果即使包含离群值，得到的 p 值仍然很小，我们就可以确信我们的分析确实发现了某种真实的东西。我们把这种策略称为#strong[保守];：我们宁可谨慎行事，宁可漏检而不误检。


==== 估计泊松分布的参数


泊松均值取什么值会使数据出现的概率最大？第一步，我们先对各种结果进行计数。


```r
table(e100)
```


```
e100
 0  1  2  7 
58 34  7  1 
```


接下来，我们将尝试不同的泊松均值取值，看看哪一个与我们的数据拟合得最好。如果泊松分布的均值 $lambda$ 是 3，计数大概会是这样：


```r
table(rpois(100, 3))
```


```

 0  1  2  3  4  5  6  7 
 5 17 26 27 10 10  2  3 
```


其中 2 和 3 出现的次数远多于我们数据中实际看到的。由此可见，$lambda = 3$ 不太可能产生我们的数据，因为计数对不上。


#callout("warning", [问题 2.2])[
用不同的 $lambda$ 值重复这一模拟。你能仅凭反复试错找到一个使计数接近观测值的取值吗？

]


我们当然可以尝试许多可能的取值，用蛮力的方式继续下去。不过，我们要采用更优雅的做法，用一点数学来找出哪个值能使观测到我们数据的概率最大。我们来计算当泊松参数取值为 $m$ 时看到这份数据的概率。由于我们假设数据来自独立的抽取，这个概率就是各个概率的乘积：


$
P ( 58 times 0 \, 34 times 1 \, 7 times 2 \, upright("一个 ") 7 #h(0em) \| #h(0em) upright("数据服从泊松分布") ( m ) ) = P ( 0 )^58 times P ( 1 )^34 times P ( 2 )^7 times P ( 7 )^1 .
$



对于 $m = 3$，我们可以计算出这个概率#footnote[注意这里我们利用了 R 的向量化：调用 #raw("dpois"); 返回四个值，对应四个不同的数字。然后我们用 #raw("^"); 运算符分别将它们取 58、34、7 和 1 次幂，同样得到四个值。最后，我们用 #raw("prod"); 函数把它们合并成一个数，即乘积。];。


```r
prod(dpois(c(0, 1, 2, 7), lambda = 3) ^ (c(58, 34, 7, 1)))
```


```
[1] 1.392143e-110
```


#callout("warning", [问题 2.3])[
按照上面的方法计算 $m = 0 \, 1 \, 2$ 时的概率。$m$ 必须是整数吗？试着计算一下 $m = 0.4$ 时的概率。

]


#callout("note", [解答])[
```r
prod(dpois(c(0, 1, 2, 7), lambda = 0.4) ^ (c(58, 34, 7, 1)))
```


```
[1] 8.5483e-46
```

]


这个概率就是在给定数据的条件下 $lambda$ 的#strong[似然函数];，我们把它写作


#aside-note[这里 $L$ 表示似然，$f ( k ) = e^(- lambda) thin lambda^k thin \/ thin k !$ 则是我们前面见过的泊松概率。]


$
L (lambda \, thin x = ( k_1 \, k_2 \, k_3 \, . . . )) = product_(i = 1)^100 f ( k_i )
$



与其处理一百个小数字的连乘，更方便的做法#footnote[无论是纸笔推导还是计算机计算，通常都是如此。];是取对数。由于对数函数是严格递增的，如果对数在某个区间内的某一点取得最大值，那么该点同样是概率取得最大值的点。


我们先从一个计算示例入手。我们针对泊松参数的许多不同取值来计算似然。为此，我们需要编写一个小函数，针对不同的取值#footnote[这里我们再次使用了 R 的向量化语法，使我们无需对数据点编写显式循环即可完成计算。与上面的代码相比，这里我们对全部 100 个数据点逐个调用 #raw("dpois");，而不是先用 #raw("table"); 函数对 #raw("data"); 做频数列表，再只对其中不重复的取值调用 #raw("dpois");。这是一个简单的例子，说明几种不同的解法可以得到等价的结果，但在代码的可读性或执行时间的长短上可能有所差别。];计算数据的概率。


```r
loglikelihood  =  function(lambda, data = e100) {
  sum(log(dpois(data, lambda)))
}
```


现在我们就可以对从 0.05 到 0.95 的一系列 #raw("lambda"); 取值计算似然（图 2.4）。


```r
lambdas = seq(0.05, 0.95, length.out = 100)
loglik = vapply(lambdas, loglikelihood, numeric(1))
plot(lambdas, loglik, type = "l", col = "red", ylab = "", lwd = 2,
     xlab = expression(lambda))
m0 = mean(e100)
abline(v = m0, col = "blue", lwd = 2)
abline(h = loglikelihood(m0), col = "purple", lwd = 2)
m0
```


```
[1] 0.55
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-poislikel-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.4　红色曲线是对数似然函数。竖线标出了 #raw("m");（均值）的取值，横线则标出了 #raw("m"); 对应的对数似然值。看起来 #raw("m"); 使似然达到最大。]]
]


#callout("warning", [问题 2.4])[
在上面的代码中，#raw("vapply"); 函数起什么作用？提示：请查阅它的帮助手册。

]


#callout("note", [解答])[
#raw("vapply"); 接受它的第一个参数（此处即向量 #raw("lambdas");），并对向量的每个元素迭代地应用函数 #raw("loglikelihood");（即它的第二个参数），最终返回一个由所有结果组成的向量。该函数还需要第三个参数（此处为 #raw("numeric(1)");），用于指定对 #raw("loglikelihood"); 的每次单独调用应当返回什么类型的值：这里是单个数值。（一般而言，函数有时也可能返回别的东西，比如一个字符串，或者两个数值；那样的话就无法把所有结果组装成一个完整的向量，#raw("vapply"); 就会报错。）

]


实际上还有一条捷径：#raw("goodfit"); 函数。


```r
gf  =  goodfit(e100, "poisson")
names(gf)
```


```
[1] "observed" "count"    "fitted"   "type"     "method"   "df"       "par"     
```


```r
gf$par
```


```
$lambda
[1] 0.55
```


#raw("goodfit"); 的输出是一个称为列表（list）的复合对象。它的一个组件名为 #raw("par");，包含所研究分布的拟合参数值。在本例中它只是一个数字，即 $lambda$ 的估计值。


#callout("warning", [问题 2.5])[
#raw("goodfit"); 函数的输出中还有哪些其他成分？

]


#callout("tip", [任务])[
将 #raw("m"); 的值与我们之前使用的 $lambda$ 值 0.5 进行比较。用 #raw("m"); 代替 0.5，重做我们在第 1 章中做过的建模。

]


=== 2.3.1　经典数据的经典统计


下面是对我们通过计算得出的“样本均值使（对数）似然最大化”这一结论的正式证明。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
log L ( lambda \, x ) & = sum_(i = 1)^100 - lambda + k_i log lambda - log ( k_i ! )\

 & = - 100 lambda + log lambda (sum_(i = 1)^100 k_i) + upright("const.")
$, text(size: 9pt)[(2.1)])]



对于不依赖于 $lambda$ 的项（尽管它们依赖于 $x$，即依赖于 $k_i$），我们用一个笼统的记号“const.”来表示。为了找到使该式最大化的 $lambda$，我们对 $lambda$ 求导并令导数为零。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
frac(d, d lambda) log L & = - 100 + 1 / lambda sum_(i = 1)^100 k_i =^(?) 0\

lambda & = 1 / 100 sum_(i = 1)^100 k_i = macron(k)
$, text(size: 9pt)[(2.2)])]



你刚刚见证了#emph[统计方法];的第一步：\`从零开始’（从数据出发）推断模型参数，这就是从数据出发对参数进行统计#emph[估计];。另一个重要环节是选择用哪一分布族来为数据建模；这一步通过评估#emph[拟合优度];来完成，我们稍后会遇到。


在经典的#emph[假设检验];框架中，我们针对数据只考虑一个模型，称之为#emph[原模型];（null model）。原模型表述了一个“无趣的”基线，例如所有观测都来自同一个随机分布，而与其所属的分组或处理无关。然后，我们通过计算数据与该模型相容的概率，来检验是否存在更有趣的现象。通常，这已是我们所能做到的最好程度，因为我们并不足够清楚地知道那个“有趣的”、非原假设的或备择的模型究竟应该是什么样。而在另一些情形中，我们有两个相互竞争的模型可以比较，稍后会看到。


#callout("warning", [问题 2.6])[
用已知分布建模有什么价值？例如，知道某个变量服从泊松分布，为什么是有意义的？

]


#callout("note", [解答])[
模型是对数据生成过程简洁而富有表现力的表示。以泊松分布为例，只需知道一个数字，我们就能了解该分布的一切，包括（如前所述）极端或罕见事件发生的概率。

]


另一个有用的方向是#strong[回归];。我们可能想知道基于计数的响应变量（例如，测序读段计数的结果）如何依赖于一个连续型协变量，比如温度或营养物浓度。你可能已经接触过线性回归：模型假设响应变量 $y$ 通过方程 $y = a x + b + e$ 依赖于协变量 $x$，其中参数 $a$ 和 $b$（需要我们估计），残差 $e$ 的概率模型是正态分布（其方差通常也需要估计）。对于计数数据，同样可以建立这类回归模型，只是残差的概率分布需要采用非正态分布。这时我们就要用到#strong[广义线性模型];框架。在第 8 章研究 RNA-Seq 时，以及在第 9 章研究另一类下一代测序数据——16S rRNA 数据时，我们都会看到相关例子。


知道我们的概率模型涉及泊松分布、二项分布、多项分布或其他参数分布族，将使我们能够快速回答有关模型参数的问题，并计算诸如 p 值和置信区间之类的量。


== 2.4　二项分布与最大似然


二项分布有两个参数：试验次数 $n$（通常是已知的），以及一次试验中出现 1 的概率 $p$。这个概率往往是未知的。


=== 2.4.1　一个例子


假设我们抽取 $n = 120$ 名男性作为样本，对他们进行红绿色盲检测。我们可以将数据编码为：受试者不是色盲则记为 0，是色盲则记为 1。我们用下表来汇总这些数据：


```r
table(cb)
```


```
cb
  0   1 
110  10 
```


#callout("warning", [问题 2.7])[
给定这些数据，$p$ 取哪个值最有可能？

]


#callout("note", [解答])[
$hat(p) = 1 / 12$.


```r
mean(cb)
```


```
[1] 0.08333333
```

]


在这个特殊情形下，你的直觉可能会给出估计值 $hat(p) = 1 / 12$，而这恰好就是最大似然估计。我们在字母上方加一个“帽子”符号，以提醒自己这并不（一定）是潜在的真实值，而是我们根据数据做出的估计。


与前面泊松分布的情形一样，如果我们对许多可能的 $p$ 值计算似然，就可以把它绘制出来，看看最大值落在哪里（图 2.5）。


```r
probs  =  seq(0, 0.3, by = 0.005)
likelihood = dbinom(sum(cb), prob = probs, size = length(cb))
plot(probs, likelihood, pch = 16, xlab = "probability of success",
       ylab = "likelihood", cex=0.6)
probs[which.max(likelihood)]
```


```
[1] 0.085
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-likely1-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.5　似然作为概率的函数的图形。似然是定义在 $[ 0 \, 1 ]$ 上的函数。这里我们放大到了 $[ 0 \, 0.3 ]$ 的范围，因为当 $p$ 取更大的值时，似然几乎为零。]]
]


注意：0.085 并不完全是我们期望的值 $( 1 / 12 )$，这是因为我们尝试的取值集合（在 #raw("probs"); 中）没有包含 $1 / 12 tilde.eq 0.0833$ 的精确值，因此我们得到的是次优值。我们可以使用数值优化方法来解决这个问题。


=== 2.4.2　二项分布的似然


似然与概率是同一个数学函数，只是解释方式不同——在前一种情况下，该函数告诉我们，在给定参数的条件下，看到某组特定数据取值的可能性有多大；在后一种情况下，我们把数据视为给定的，去寻找最有可能生成这些数据的参数值。假设 $n = 300$，并且我们观察到 $y = 40$ 次成功。那么，对于二项分布：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f ( p thin \| thin n \, y ) = f ( y thin \| thin n \, p ) = binom(n, y) thin p^y thin ( 1 - p )^(( n - y )) .
$, text(size: 9pt)[(2.3)])]



同样，直接处理似然的对数会更方便，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
log f ( p \| y ) = log binom(n, y) + y log ( p ) + ( n - y ) log ( 1 - p ) .
$, text(size: 9pt)[(2.4)])]



下面是我们可以用来计算它的一个函数#footnote[在实际操作中，我们会尽量避免显式地计算 #raw("choose(n, y)");，因为它可能是一个非常巨大的数，会逼近计算机浮点运算的极限（对于 #raw("n=300"); 和 #raw("y=40");，它约为 9.8e+49）。我们可以用斯特林公式来近似这一项，甚至可以干脆忽略它，因为它只是一个与 $p$ 无关的加性偏移量，不会影响最大化过程。];，


```r
loglikelihood = function(p, n = 300, y = 40) {
  log(choose(n, y)) + y * log(p) + (n - y) * log(1 - p)
}
```


我们把它在 $p$ 从 0 到 1 的范围内绘制出来（图 2.6）。


```r
p_seq = seq(0, 1, by = 0.001)
plot(p_seq, loglikelihood(p_seq), xlab = "p", ylab = "log f(p|y)", type = "l")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-loglikelihood-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.6　$n = 300$ 和 $y = 40$ 的对数似然函数图。]]
]


最大值位于 40/300 = 0.1333…，与直觉相符，但我们可以看到，其他 $p$ 取值的可能性也几乎一样大，因为该函数在最大值附近相当平坦。我们将在后面的章节中看到，贝叶斯方法如何使我们能够处理 $p$ 的一系列取值，而不是只挑选一个单独的最大值。


== 2.5　更多方框：多项分布数据


=== 2.5.1　DNA 计数建模：碱基对


DNA 有四种基本分子：A——腺嘌呤、C——胞嘧啶、G——鸟嘌呤、T——胸腺嘧啶。核苷酸可分为两大类：嘌呤（A 和 G）与嘧啶（C 和 T）。二项分布可以作为嘌呤/嘧啶这种二分类的模型，但如果我们想使用 A、C、G、T 四种碱基，它就不适用了；这时我们需要第 1.4 节介绍的多项分布模型。下面我们来看看这些频率中出现的显著模式。


=== 2.5.2　核苷酸偏好


本节通过一个真实例子，将估计与基于模拟的假设检验结合起来。金黄色葡萄球菌（#emph[Staphylococcus aureus];）一条 DNA 链上各基因的数据保存在一个 #emph[fasta]; 文件 #raw("staphsequence.ffn.txt"); 中，我们可以用 Bioconductor 包 #strong[#link("https://bioconductor.org/packages/Biostrings/")[Biostrings];]; 中的函数来读取它。


```r
library("Biostrings")
staph = readDNAStringSet("../data/staphsequence.ffn.txt", "fasta")
```


我们来看看第一个基因：


```r
staph[1]
```


```
DNAStringSet object of length 1:
    width seq                                               names               
[1]  1362 ATGTCGGAAAAAGAAATTTGGGA...AAAAAGAAATAAGAAATGTATAA lcl|NC_002952.2_c...
```


```r
letterFrequency(staph[[1]], letters = "ACGT", OR = 0)
```


```
  A   C   G   T 
522 219 229 392 
```


#callout("warning", [问题 2.8])[
为什么我们在第二行中使用了双方括号？

]


#callout("note", [解答])[
双重方括号 #raw("[[i]]"); 会把第 #raw("i"); 个基因的序列提取为一个 #emph[DNAString];；与之相对，单层方括号 #raw("[i]"); 返回的是一个 #emph[DNAStringSet];，其中只包含一个 #emph[DNAString];。如果查看 #raw("staph[1]"); 的长度，会发现它是 1，而 #raw("staph[[1]]"); 的长度则是 1362。

]


#callout("warning", [问题 2.9])[
按照与练习 1.8 类似的步骤，检验第一个基因中的核苷酸在四种核苷酸上是否均匀分布。

]


由于物理性质各不相同，进化选择可以作用于核苷酸频率。因此我们可以问，比如说，这些数据中的前十个基因是否来自同一个多项分布。我们并没有先验的参考标准，只是想判断核苷酸在前 10 个基因中是否以相同的比例出现。如果不是，这将为我们提供这十个基因所受选择压力有所不同的证据。


```r
letterFrq = vapply(staph, letterFrequency, FUN.VALUE = numeric(4),
         letters = "ACGT", OR = 0)
colnames(letterFrq) = paste0("gene", seq_along(staph))
tab10 = letterFrq[, 1:10]
computeProportions = function(x) { x/sum(x) }
prop10 = apply(tab10, 2, computeProportions)
round(prop10, digits = 2)
```


```
  gene1 gene2 gene3 gene4 gene5 gene6 gene7 gene8 gene9 gene10
A  0.38  0.36  0.35  0.37  0.35  0.33  0.33  0.34  0.38   0.27
C  0.16  0.16  0.13  0.15  0.15  0.15  0.16  0.16  0.14   0.16
G  0.17  0.17  0.23  0.19  0.22  0.22  0.20  0.21  0.20   0.20
T  0.29  0.31  0.30  0.29  0.27  0.30  0.30  0.29  0.28   0.36
```


```r
p0 = rowMeans(prop10)
p0
```


```
        A         C         G         T 
0.3470531 0.1518313 0.2011442 0.2999714 
```


因此，不妨假设 #raw("p0"); 是所有十个基因共有的多项分布概率向量，然后用蒙特卡罗模拟来检验：在此假设下，观测到的字母频率与期望值之间的偏离是否处于合理范围之内。


我们把概率向量 p0 与 10 列中各列核苷酸计数之和 #raw("cs"); 作 #raw("outer"); 乘积，从而计算出期望计数。


```r
cs = colSums(tab10)
cs
```


```
 gene1  gene2  gene3  gene4  gene5  gene6  gene7  gene8  gene9 gene10 
  1362   1134    246   1113   1932   2661    831   1515   1287    696 
```


```r
expectedtab10 = outer(p0, cs, FUN = "*")
round(expectedtab10)
```


```
  gene1 gene2 gene3 gene4 gene5 gene6 gene7 gene8 gene9 gene10
A   473   394    85   386   671   924   288   526   447    242
C   207   172    37   169   293   404   126   230   195    106
G   274   228    49   224   389   535   167   305   259    140
T   409   340    74   334   580   798   249   454   386    209
```


现在我们可以用 #raw("rmultinom"); 函数创建一个列和正确的随机表。该表是在原假设（真实比例由 #raw("p0"); 给出）下生成的。


```r
randomtab10 = sapply(cs, function(s) { rmultinom(1, s, p0) } )
all(colSums(randomtab10) == cs)
```


```
[1] TRUE
```


接下来我们把这一过程重复 B = 1000 次。对每个表，我们用第 1 章 1.4.1 节中的检验统计量（即函数 #raw("stat");）进行计算，并将结果存入向量 #raw("simulstat");。这些值合在一起构成了我们的零分布，因为它们都是在 #raw("p0"); 为这 10 个基因各自的多项分布比例这一原假设下生成的。


```r
stat = function(obsvd, exptd) {
   sum((obsvd - exptd)^2 / exptd)
}
B = 1000
simulstat = replicate(B, {
  randomtab10 = sapply(cs, function(s) { rmultinom(1, s, p0) })
  stat(randomtab10, expectedtab10)
})
S1 = stat(tab10, expectedtab10)
sum(simulstat >= S1)
```


```
[1] 0
```


```r
hist(simulstat, col = "lavender", breaks = seq(0, 75, length.out=50))
abline(v = S1, col = "red")
abline(v = quantile(simulstat, probs = c(0.95, 0.99)),
       col = c("darkgreen", "blue"), lty = 2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-quant12-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.7　#raw("simulstat"); 的直方图。#raw("S1"); 的值用竖直红线标出，0.95 和 0.99 分位数（见下一节）用虚线标出。]]
]


直方图见图 2.7。可以看到，在#emph[零模型];下，出现像 #raw("S1");=70.1 这样大的值的概率非常小。在 1000 次模拟中，出现 #raw("S1"); 这么大的值的情况一次也没有发生。因此，这十个基因看起来并不来自同一个多项模型。


== 2.6　$chi^2$ 分布


事实上，我们本可以不运行这些模拟，而是利用统计理论得出同样的结论。#raw("simulstat"); 统计量的理论分布称为自由参数为 30 的 $chi^2$（卡方）分布#footnote[严格来说，#raw("simulstat"); 的分布近似服从 $chi^2$ 分布；当表中的计数较大时，这种近似尤其好。];（$= 10 times ( 4 - 1 )$）。我们可以用它来计算得到一个不小于 #raw("S1"); $=$ 70.1 的值的概率。正如我们刚才看到的，用蒙特卡洛方法计算小概率是很困难的：计算的粒度是 $1 \/ B$，因此我们无法估计任何比它更小的概率，而且实际上估计的不确定性也更大。所以只要理论适用，往往就很有用。我们可以用另一种直观的拟合优度工具——#strong[分位数-分位数];图（#strong[QQ]; 图）来检验理论与模拟在我们这个例子中吻合得如何。在比较两个分布时，无论是来自两个不同的样本，还是一个样本与一个理论模型之间的比较，仅看直方图提供的信息是不够的。我们要使用一种基于各分布分位数的方法。


=== 2.6.1　插曲：分位数与分位数-分位数图


在上一章中，我们对 100 个样本值 $x_(( 1 )) \, x_(( 2 )) \, . . . \, x_(( 100 ))$ 进行了排序。假设我们想要第 22 百分位数。我们可以取第 22 个值与第 23 个值之间的任意一个值，也就是说，任何满足 $x_(( 22 )) lt.eq c_0.22 < x_(( 23 ))$ 的值都可以作为 0.22 #strong[分位数];（$c_0.22$）。换言之，$c_0.22$ 由下式定义：


$
frac(\# x'_i s lt.eq c_0.22, n) = 0.22 .
$



在第 3.6.7 节中，我们将介绍#strong[经验累积分布];函数（#strong[ECDF];）$hat(F)$，并且会看到我们对 $c_0.22$ 的定义也可以写成 $hat(F)_n ( c_0.22 ) = 0.22$。在图 2.7（即 #raw("simulstat"); 分布的直方图）中，也标出了分位数 $c_0.95$ 和 $c_0.99$。


#callout("warning", [问题 2.10])[
+ 将 #raw("simulstat"); 值与 1000 个随机生成的 $chi_30^2$ 随机数进行比较，用各含 50 个分箱的直方图展示它们。
+ 计算 #raw("simulstat"); 值的分位数，并将它们与 $chi_30^2$ 分布的分位数进行比较。提示：


```r
qs = ppoints(100)
quantile(simulstat, qs)
quantile(qchisq(qs, df = 30), qs)
```

]


#callout("warning", [问题 2.11])[
你知道 0.5 分位数的另一个名称吗？

]


#callout("note", [解答])[
中位数。

]


#callout("warning", [问题 2.12])[
在上面的定义中，我们对分位数的一般定义（即不仅仅针对 0.22）说得有些含糊。对于 0 到 1 之间的任意数（包括不是 $1 \/ n$ 整数倍的数），分位数是如何计算的？

]


#callout("note", [解答])[
请查看 #raw("quantile"); 函数的手册页及其名为 #raw("type"); 的参数。

]


既然我们已经了解了什么是分位数，就可以绘制分位数-分位数图了。我们把在原假设下模拟得到的 #raw("simulstat"); 值的分位数，与理论零分布 $chi_30^2$ 的分位数作图对比（图 2.8）：


```r
qqplot(qchisq(ppoints(B), df = 30), simulstat, main = "",
  xlab = expression(chi[nu==30]^2), asp = 1, cex = 0.5, pch = 16)
abline(a = 0, b = 1, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-qqplot3-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.8　用分位数-分位数（QQ）图将我们模拟统计量的分布与 $chi_30^2$ 进行比较：横轴为 $chi_30^2$ 分布的理论#strong[分位数];，纵轴为抽样得到的分位数。]]
]


在确认 #raw("simulstat"); 能很好地用 $chi_30^2$ 分布来描述之后，我们就可以据此计算 p 值，即在原假设下（计数服从概率分别为 $p_(upright("A")) = 0.35$、$p_(upright("C")) = 0.15$、$p_(upright("G")) = 0.2$、$p_(upright("T")) = 0.3$ 的多项分布），观察到不低于 #raw("S1");=70.1 的值的概率：


```r
1 - pchisq(S1, df = 30)
```


```
[1] 4.74342e-05
```


p 值如此之小，说明原假设看来不太可能成立。注意，这一计算不需要那 1000 次模拟，速度也更快。


== 2.7　查加夫法则


核苷酸频率中最重要的规律是由 Chargaff 发现的#raw("( Elson and Chargaff 1952 )");。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/ChargaffColdSpring_web.jpg", width: 45%))
]


早在 DNA 测序技术出现之前，他就利用分子的重量，探究各种核苷酸是否以相同的频率出现。他称之为四核苷酸假说。用我们的语言来说，就是检验 $p_(upright("A")) = p_(upright("C")) = p_(upright("G")) = p_(upright("T"))$ 是否成立。


遗憾的是，Chargaff 只发表了不同生物体中各核苷酸所占质量的#emph[百分比];，而非原始测量数据。


```r
load("../data/ChargaffTable.RData")
ChargaffTable
```


```
                  A    T    C    G
Human-Thymus   30.9 29.4 19.9 19.8
Mycobac.Tuber  15.1 14.6 34.9 35.4
Chicken-Eryth. 28.8 29.2 20.5 21.5
Sheep-liver    29.3 29.3 20.5 20.7
Sea Urchin     32.8 32.1 17.7 17.3
Wheat          27.3 27.1 22.7 22.8
Yeast          31.3 32.9 18.7 17.1
E.coli         24.7 23.6 26.0 25.7
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-ChargaffBars-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.9　#raw("ChargaffTable"); 中不同行的条形图。你能看出其中的规律吗？]]
]


#callout("warning", [问题 2.13])[
- 这些数据看起来是否来自等可能的多项分布类别？
- 你能提出另一种规律吗？puted from simulations u
- 你能否对这一模式做定量分析？或许可以从上面的模拟中获得启发。

]


#callout("note", [解答])[
Chargaff #emph[看到了];这个问题的答案，并提出了一种称为#emph[碱基配对];的模式：生物体 DNA 中腺嘌呤（A）的含量与胸腺嘧啶（T）的含量完全相等；同样，无论鸟嘌呤（G）的含量是多少，胞嘧啶（C）的含量都与之相同。这就是如今所称的 Chargaff 法则。另一方面，一个生物体中 C/G 的含量可能与 A/T 的含量相差很大，而且在不同生物之间没有明显的规律。基于 Chargaff 法则，我们可以定义一个统计量


$
( p_(upright("C")) - p_(upright("G")) )^2 + ( p_(upright("A")) - p_(upright("T")) )^2 \,
$



对表的所有行求和。接下来，我们将比较实际数据与“可交换”核苷酸情形下的结果：所谓“可交换”，是指每一行中观测到的概率没有任何特定顺序，因此 A 与 T 的比例之间、C 与 G 的比例之间都不存在特殊关系。


```r
statChf = function(x){
  sum((x[, "C"] - x[, "G"])^2 + (x[, "A"] - x[, "T"])^2)
}
chfstat = statChf(ChargaffTable)
permstat = replicate(100000, {
     permuted = t(apply(ChargaffTable, 1, sample))
     colnames(permuted) = colnames(ChargaffTable)
     statChf(permuted)
})
pChf = mean(permstat <= chfstat)
pChf
```


```
[1] 0.00019
```


```r
hist(permstat, breaks = 100, main = "", col = "lavender")
abline(v = chfstat, lwd = 2, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-permstatChf-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.10　对表的各列按行进行置换后，由模拟计算得到的统计量 #raw("statChf"); 的直方图。红线标出了它在观测数据上得到的值。]]
]


图 2.10 的直方图表明，出现像观测值 11.1 这样小的值（即红线所在位置）是相当罕见的。观测到这么小或更小的值的概率为 #raw("pChf"); $= 1.9^(-4)$。因此，数据有力地支持了 Chargaff 的洞见。

]


#callout("warning", [问题 2.14])[
在计算 #raw("pChf"); 时，我们只考察了原假设分布中小于观测值的那些值。为什么这里要采用单侧的方式？

]


=== 2.7.1　两个分类变量


到目前为止，我们讨论的都是数据来自可归入不同“盒子”的样本的情形：对于是/否这类二元盒子用二项分布，对于 A、C、G、T 这样的分类变量或 aa、aA、AA 等不同基因型则用多项分布。然而，我们也可能在一组研究对象上测量两个（或更多）分类变量，例如眼睛颜色和头发颜色。此时我们可以对每种眼睛颜色与头发颜色的组合进行交叉计数，得到一个计数表，称为#strong[列联表];。这一概念对许多类型的生物数据都非常有用。


```r
HairEyeColor[,, "Female"]
```


```
       Eye
Hair    Brown Blue Hazel Green
  Black    36    9     5     2
  Brown    66   34    29    14
  Red      16    7     7     7
  Blond     4   64     5     8
```


#callout("warning", [问题 2.15])[
在 R 中探索 #raw("HairEyeColor"); 对象。它是什么数据类型、什么形状、有哪些维度？

]


#callout("note", [解答])[
它是一个具有三个维度的数值型数组：


```r
str(HairEyeColor)
```


```
 'table' num [1:4, 1:4, 1:2] 32 53 10 3 11 50 10 30 10 25 ...
 - attr(*, "dimnames")=List of 3
  ..$ Hair: chr [1:4] "Black" "Brown" "Red" "Blond"
  ..$ Eye : chr [1:4] "Brown" "Blue" "Hazel" "Green"
  ..$ Sex : chr [1:2] "Male" "Female"
```


```r
## ?HairEyeColor
```

]


==== 色盲与性别


绿色盲（deuteranopia）是红绿色盲的一种，其成因是缺少对中等波长敏感的视锥细胞（绿色）。绿色盲患者只能分辨 2 到 3 种不同的色调，而视力正常的人可以分辨 7 种不同的色调。一项针对人群中此类色盲的调查产生了一个交叉统计色盲与性别的双向表。


```r
load("../data/Deuteranopia.RData")
Deuteranopia
```


```
          Men Women
Deute      19     2
NonDeute 1981  1998
```


我们如何检验性别与色盲的发生之间是否存在关联？我们设定一个原模型，其中包含两个独立的二项分布：一个对应性别，一个对应色盲。在该模型下，我们可以估计所有单元格的多项分布概率，并将观测计数与期望计数进行比较。这可以通过 R 中的 #raw("chisq.test"); 函数来完成。


```r
chisq.test(Deuteranopia)
```


```

    Pearson's Chi-squared test with Yates' continuity correction

data:  Deuteranopia
X-squared = 12.255, df = 1, p-value = 0.0004641
```


这个很小的 p 值告诉我们，在原模型下——也就是说，如果女性和男性中绿色盲的比例相同——出现这样一张表的概率只有非常小。


我们将在 10.3.2 节中看到针对这类数据的另一种检验，称为 Fisher 精确检验（也称为超几何检验）。该检验被广泛用于检验显著表达基因列表中某些类型基因的过度代表情况。


=== 2.7.2　一种特殊的多项分布：哈迪-温伯格平衡


这里我们重点介绍由两个等位基因 M 和 N 组合而成的、具有三个可能水平的多项分布。假设等位基因 M 在群体中的总体频率为 $p$，那么 N 的频率为 $q = 1 - p$。哈迪-温伯格模型考察的是 $p$ 与 $q$ 之间的关系，前提是基因型中两个等位基因的频率相互独立，即所谓的#strong[哈迪-温伯格平衡];（HWE）。如果在一个两性间等位基因分布均等的大群体中存在随机交配，就会出现这种情况。此时三种基因型的概率如下：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
p_(upright("MM")) = p^2 \, quad p_(upright("NN")) = q^2 \, quad p_(upright("MN")) = 2 p q
$, text(size: 9pt)[(2.5)])]



我们只能观测到基因型 MM、MN、NN 的频率 $( n_(upright("MM")) \, thin n_(upright("MN")) \, thin n_(upright("NN")) )$ 以及总数 $S = n_(upright("MM")) + n_(upright("MN")) + n_(upright("NN"))$。当各类别的概率由式 2.5 给出时，我们可以用多项分布公式写出似然，即观测到这些数据的概率


$
P ( n_(upright("MM")) \, thin n_(upright("MN")) \, thin n_(upright("NN")) #h(0em) \| #h(0em) p ) = binom(S, n_(upright("MM")) \, n_(upright("MN")) \, n_(upright("NN"))) ( p^2 )^(n_(upright("MM"))) thin times thin ( 2 p q )^(n_(upright("MN"))) thin times thin ( q^2 )^(n_(upright("NN"))) \,
$



以及在 HWE 下的对数似然


$
L ( p ) = n_(upright("MM")) log ( p^2 ) + n_(upright("MN")) log ( 2 p q ) + n_(upright("NN")) log ( q^2 ) .
$



使对数似然最大化的 $p$ 值为


$
p = frac(n_(upright("MM")) + n_(upright("MN")) \/ 2, S) .
$



证明见 #raw("( Rice 2006, chap. 8 , Section 5)");。给定数据 $( n_(upright("MM")) \, thin n_(upright("MN")) \, thin n_(upright("NN")) )$，对数似然 $L$ 只是单一参数 $p$ 的函数。图 2.11 展示了 Mourant 数据#footnote[这是来自 #raw("Mourant et al. ( 1976 )"); 的血型等位基因基因型频率数据，可通过 R 包 #strong[#link("https://cran.r-project.org/web/packages/HardyWeinberg/")[HardyWeinberg];]; 获取。];第 216 行在不同 $p$ 值下的对数似然函数，由以下代码计算得到。


```r
library("HardyWeinberg")
data("Mourant")
Mourant[214:216,]
```


```
    Population    Country Total  MM  MN  NN
214    Oceania Micronesia   962 228 436 298
215    Oceania Micronesia   678  36 229 413
216    Oceania     Tahiti   580 188 296  96
```


```r
nMM = Mourant$MM[216]
nMN = Mourant$MN[216]
nNN = Mourant$NN[216]
loglik = function(p, q = 1 - p) {
  2 * nMM * log(p) + nMN * log(2*p*q) + 2 * nNN * log(q)
}
xv = seq(0.01, 0.99, by = 0.01)
yv = loglik(xv)
plot(x = xv, y = yv, type = "l", lwd = 2,
     xlab = "p", ylab = "log-likelihood")
imax = which.max(yv)
abline(v = xv[imax], h = yv[imax], lwd = 1.5, col = "blue")
abline(h = yv[imax], lwd = 1.5, col = "purple")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-HardyWeinberg-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.11　塔希提（Tahiti）数据的对数似然图。]]
]


多项分布中各概率的最大似然估计同样可以像二项分布那样用观测频率得到，但估计时必须考虑三个概率之间的约束关系。我们可以使用 #strong[#link("https://cran.r-project.org/web/packages/HardyWeinberg/")[HardyWeinberg];]; 包中的 #raw("af"); 函数来计算 $hat(p)_(upright("MM"))$、$hat(p)_(upright("MN"))$ 和 $hat(p)_(upright("NN"))$。


```r
phat  =  af(c(nMM, nMN, nNN))
phat
```


```
        A 
0.5793103 
```


```r
pMM   =  phat^2
qhat  =  1 - phat
```


哈迪-温伯格平衡下的期望值则为


```r
pHW = c(MM = phat^2, MN = 2*phat*qhat, NN = qhat^2)
sum(c(nMM, nMN, nNN)) * pHW
```


```
    MM.A     MN.A     NN.A 
194.6483 282.7034 102.6483 
```


我们可以将其与上面的观测值进行比较。可以看到，它们与观测值相当接近。我们还可以进一步检验观测值是否足以让我们拒绝哈迪-温伯格模型，方法可以是模拟，也可以像上面那样做 $chi^2$ 检验。de Finetti #raw("( Finetti 1926 ; Cannings and Edwards 1968 )"); 设计了一种对哈迪-温伯格拟合优度的可视化评估方法：它把每个样本放在一个点上，该点的坐标由各等位基因的比例给出。


==== 与哈迪-温伯格平衡的可视化比较


我们使用 #raw("HWTernaryPlot"); 函数来展示数据，并以图形方式将其与哈迪-温伯格平衡进行比较。


```r
pops = c(1, 69, 128, 148, 192)
genotypeFrequencies = as.matrix(Mourant[, c("MM", "MN", "NN")])
HWTernaryPlot(genotypeFrequencies[pops, ],
        markerlab = Mourant$Country[pops],
        alpha = 0.0001, curvecols = c("red", rep("purple", 4)),
        mcex = 0.75, vertex.cex = 1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-HWtern-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.12　这幅 #strong[de Finetti 图];把每个点表示为三种基因型的重心，以频率作为三角形各顶点上的权重。哈迪-温伯格模型是红色曲线，接受区域位于两条紫色线之间。可以看到，美国（US）离哈迪-温伯格平衡最远。]]
]


#callout("warning", [问题 2.16])[
按照上面的代码绘制三元图，然后把其他数据点也添加到图上，你注意到了什么？你可以使用 #raw("HWChisq"); 函数来支持你的讨论。

]


#callout("note", [解答])[
```r
HWTernaryPlot(genotypeFrequencies[-pops, ], 
              newframe = FALSE, alpha = 0.0001, cex = 0.5)
```

]


#callout("warning", [问题 2.17])[
将所有总频率除以 50，保持各基因型比例不变，然后重新绘制三元图。


- 这些点会发生什么变化？
- 置信区域会发生什么变化？为什么？

]


#callout("note", [解答])[
```r
newgf = round(genotypeFrequencies / 50)
HWTernaryPlot(newgf[pops, ],
              markerlab = Mourant$Country[pops],
              curvecols = c("red", rep("purple", 4)),
              alpha = 0.0001, mcex = 0.75, vertex.cex = 1)
```

]


=== 2.7.3　串联多个多项分布：序列基序与序列标识图


#link("http://www.sciencegateway.org/resources/kozak.htm")[Kozak 基序];是出现在编码区起始密码子 #strong[ATG]; 附近的一段序列。起始密码子本身的拼写是固定的，但在其左侧 5 个位置上存在一种核苷酸模式，其中各字母出现的概率远非均等。


我们用#strong[位置权重矩阵];（PWM）或#strong[位置特异性打分矩阵];（PSSM）来概括这一点，它给出每个位置上的多项分布概率。这种信息可以用#strong[序列标识图];（图 2.13）以图形方式编码表示。


```r
library("seqLogo")
load("../data/kozak.RData")
kozak
```


```
  [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9]
A 0.33 0.25  0.4 0.15 0.20    1    0    0 0.05
C 0.12 0.25  0.1 0.40 0.40    0    0    0 0.05
G 0.33 0.25  0.4 0.20 0.25    0    0    1 0.90
T 0.22 0.25  0.1 0.25 0.15    0    1    0 0.00
```


```r
pwm = makePWM(kozak)
seqLogo(pwm, ic.scale = FALSE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-seqlogo-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.13　下面是一幅称为序列标识图的图，用于对 Kozak 基序建模的位置依赖多项分布。它以对数尺度刻画了每个位置上变异的大小。字母较大的位置表示该处出现哪种核苷酸没有不确定性。]]
]


在前几节中，我们已经看到，所遇到的多项分布中各个“格子”的概率很少相等。换句话说，参数 $p_1 \, p_2 \, . . .$ 往往各不相同，取决于所建模的对象。频率不均等的多项分布的例子包括二十种不同的氨基酸、血型和发色。


如果存在多个分类变量，我们已经看到它们很少相互独立（性别与色盲、发色与眼睛颜色，等等）。我们将在第 9 章看到，可以借助列联表的多元分解来探索这些依赖关系中的模式。这里，我们将考察分类变量之间依赖关系的一个重要特例：沿着分类变量序列（或“链”）出现的依赖关系，例如随时间变化或沿生物大分子分布的依赖。


== 2.8　对序列依赖关系建模：马尔可夫链


如果我们想预测明天的天气，一个相当合理的猜测是它很可能与今天的天气相同；此外，我们还可以给出各种可能变化类型的概率。（同样的推理也可以反向应用：我们可以根据今天的天气“预测”昨天的天气。这种天气预报方法是马尔可夫假设的一个例子：对明天的预测只依赖于今天的状态，而不依赖于昨天或三周前（所有我们可能利用的信息都已包含在今天的天气中）。天气这个例子也表明，这样的假设不一定严格成立，但应当是一个足够好的假设。将这一假设扩展到对前 $k$ 天的依赖也相当直接，其中 $k$ 是一个有限的、并且希望不太大的数。马尔可夫假设的实质是：该过程具有有限的“记忆”，因此预测只需回看有限长的时间。）


除了时间序列，我们还可以把这一方法应用于生物序列。在 DNA 中，我们可能看到特定模式的先后出现，使得成对的核苷酸（称为二联字，例如 \[CG, CA, CC\] 和 \[CT\]）出现的频率并不相同。例如，在基因组的部分区域，\[CA\] 出现的频率高于独立性假设下的预期：


$
P ( mono(C A) ) eq.not P ( mono(C) ) thin P ( mono(A) ) .
$



我们将序列中的这种依赖关系建模为#strong[马尔可夫链];：


$
P ( mono(C A) ) = P ( mono(N C A) ) = P ( mono(N N C A) ) = P ( . . . mono(C A) ) = P ( mono(C) ) thin P ( mono(A \| C) ) \,
$



其中 N 代表任意核苷酸，$P ( mono(A \| C) )$ 代表“在前一个碱基为 $mono(C)$ 的条件下出现 $mono(A)$ 的概率”。图 2.14 以图的形式示意了这类转移。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-statsfourstateMC-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.14　四状态马尔可夫链的可视化。每个可能的二元组（例如 CA）的概率由相应节点之间边的权重给出。例如，CA 的概率由边 C→A 给出。我们将在第 11 章学习如何使用 R 包绘制这类网络图。]]
]


== 2.9　贝叶斯思维


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/turtlesalltheway.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.15　一环套一环，无穷无尽。对分布参数的不确定性进行贝叶斯建模时，我们使用一个随机变量，其分布可能依赖于另一些参数，而这些参数的不确定性又可以被建模为随机变量；这样的模型称为分层模型。]]
]


到目前为止，我们采用的是经典方法：模型参数及其所使用的分布（即各种可能结果的概率）代表长期频率。参数——至少在概念上——是确定的、可知的、固定的。我们可能并不知道它们，因此需要根据手头的数据来估计。然而，这种方法没有考虑我们可能已经掌握的信息，而这些信息或许能提示参数的取值，或者使某些参数值或参数组合比其他的更可能出现——甚至在我们看到当前这批数据#emph[之前];就已如此。为此，我们需要一种不同的方法：用概率模型（即分布）来表达我们关于参数的先验知识#footnote[有人喜欢说“我们的信念”。];，并利用当前数据来#emph[更新];这些知识，例如使这些分布发生偏移或变得更窄。贝叶斯范式（图 2.15）正是提供了这样一种方法。


贝叶斯范式是一种实用的方法，它用#emph[先验];分布和#emph[后验];分布来刻画我们在收集数据并做出观测#emph[之前];和#emph[之后];的知识状态。这一过程可以无限迭代下去：一轮数据生成之后得到的后验分布，可以作为下一轮的先验分布。因此，它对于整合或组合来自不同来源的信息也特别有用。


同样的思想也可以应用于假设检验：我们想利用数据来判断是否相信某个陈述——我们可以称之为假设 $H$——是成立的。在这里，我们的“参数”就是 $H$ 为真的概率，我们可以把已有的知识形式化为一个#strong[先验];概率，记作 $P ( H )$#footnote[而对于所谓的频率学派学者来说，这样的概率并不存在。他们的观点是：虽然真相未知，但假设在现实中要么为真、要么为假，说它“70% 为真”是毫无意义的。];。看到数据之后，我们就得到#strong[后验];概率，记作 $P ( H thin \| thin D )$，即在观察到 $D$ 的条件下 $H$ 成立的概率。它可能高于也可能低于 $P ( H )$，取决于数据 $D$ 是什么。


=== 2.9.1　示例：单倍型频率


为了把数学形式化降到最低，我们从一个法医学的例子入手，使用 Y 染色体上的组合特征（单倍型）。


#emph[单倍型];是一组等位基因（DNA 序列变异），它们在染色体上位置相邻，通常一起遗传（重组往往不会将它们拆开），因此在遗传上是连锁的。这里我们关注的是 Y 染色体上的连锁变异。


我们先来看单倍型频率分析的动机，然后重新审视似然的概念。之后，我们将说明如何把未知参数本身看作随机数，并用先验分布来刻画其不确定性。接着我们会看到如何把新观测到的数据融入概率分布，并计算关于参数的后验置信性结论。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/STRDefinition.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.16　DNA 中的短串联重复（STR）是指由两个或更多核苷酸组成的模式被重复，且重复序列彼此直接相邻。STR 也被称为微卫星。这种模式的长度可以从 2 到 13 个核苷酸不等，重复次数在个体之间差异很大。STR 的重复次数可以用作遗传特征标识。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/YSTRPositions.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.17　人类 Y 染色体上短串联重复（STR）的位置。来源：#link("https://strbase.nist.gov/ystrpos1.htm")[https:\/\/strbase.nist.gov/ystrpos1.htm];]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/USY-STR.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.18　从 FBI 所用数据库中查询 Y 染色体 STR 单倍型。]]
]


我们关注的是由一组不同短串联重复（STR）构成的特定 Y 染色体单倍型的频率。用于 DNA 法医学鉴定的特定位置上的 STR 重复次数组合，以各特定位点的重复次数来标记。下面是这类 STR 单倍型表的一个简短摘录：


```r
haplo6 = read.table("../data/haplotype6.txt", header = TRUE)
haplo6
```


```
  Individual DYS19 DXYS156Y DYS389m DYS389n DYS389p
1         H1    14       12       4      12       3
2         H3    15       13       4      13       3
3         H4    15       11       5      11       3
4         H5    17       13       4      11       3
5         H7    13       12       5      12       3
6         H8    16       11       5      12       3
```


该表表明，单倍型 H1 在位置 #raw("DYS19"); 上有 14 次重复，在位置 #raw("DXYS156Y"); 上有 12 次重复，等等。假设我们想通过检测 $n = 300$ 名男性，来找出某一特定单倍型在目标群体中的潜在比例 $p$；并假设我们在其中 $y = 40$ 人中发现了 H1。我们将用二项分布 $B ( n \, p )$ 来建模，其中 $p$ 未知。


#aside-note[通过这些 Y-STR 图谱构建的单倍型在属于同一父系世系的男性之间是共享的。因此，两个不同的男性有可能拥有相同的图谱。]


=== 2.9.2　二项分布贝叶斯范式的模拟研究


与其假设参数 $p$ 只有一个单一取值（例如最大似然估计 40/300），贝叶斯方法允许我们把它看作从某个统计分布中抽取的一个值。该分布表达了我们对参数 $p$ 可能取值的信念。原则上，我们可以使用任何取值范围对 $p$ 而言合理的分布。由于这里我们关注的是一个表示比例或概率的参数，其取值介于 0 和 1 之间，因此使用 #emph[Beta 分布];会很方便。它的密度公式写作


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f_(alpha \, beta) ( x ) = frac(x^(alpha - 1) thin ( 1 - x )^(beta - 1), upright("B") ( alpha \, beta )) quad upright("其中") quad upright("B") ( alpha \, beta ) = frac(Gamma ( alpha ) Gamma ( beta ), Gamma ( alpha + beta )) .
$, text(size: 9pt)[(2.6)])]



在图 2.19 中我们可以看到，这个函数依赖于两个参数 $alpha$ 和 $beta$，这使它成为一个非常灵活的分布族（可以“拟合”很多不同的情形）。而且它有一个很好的数学性质：如果我们对 $p$ 的先验信念是 Beta 形状的，观察到一个包含 $n$ 次二项试验的数据集，然后更新我们的信念，那么 $p$ 的后验分布也将是一个 Beta 分布，只是参数有所更新。这是一个数学事实，我们在此不打算证明它，而是通过模拟来演示。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-histobeta2-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.19　参数为 $alpha = 10 \, 20 \, 50$ 和 $beta = 30 \, 60 \, 150$ 的 Beta 分布。我们可以把它们用作二项试验中成功概率的#strong[先验];。这三个分布具有相同的均值（$frac(alpha, alpha + beta)$），但在均值附近的集中程度不同。]]
]


=== 2.9.3　$Y$ 的分布


对于给定的 $p$，根据式 2.3，我们知道 $Y$ 的分布是什么。但如果 $p$ 本身也按照某个分布变化，$Y$ 的分布又是什么呢？我们称之为 $Y$ 的#strong[边际分布];。让我们来模拟一下。首先，我们生成一个包含 100000 个 $p$ 的随机样本 #raw("rp");。然后，对其中每一个值，我们生成一个 $Y$ 的随机样本，如图 2.20 所示。在下面的代码中，为了便于演示，我们使用 50 和 350 作为先验参数。这样的先验已经相当有信息量（“尖峰状”），例如可以反映我们基于以往研究形成的信念。在问题 2.20 中，你将有机会尝试一个“更柔和”（信息量更少）的先验。我们再次使用 #raw("vapply"); 对 #raw("rp"); 的所有元素应用一个函数——即 #raw("x"); 的匿名函数——从而得到另一个长度相同的向量 #raw("y"); 作为结果。


```r
rp = rbeta(100000, 50, 350)
y = vapply(rp, 
           function(x) rbinom(1, prob = x, size = 300), 
           integer(1))
hist(y, breaks = 50, col = "orange", main = "", xlab = "")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-histmarginal-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.20　$Y$ 的边际分布。]]
]


#callout("warning", [问题 2.18])[
验证一下，利用 R 的向量化能力，写出 #raw("rbinom(length(rp), rp, size = 300)");，我们本可以得到与上面代码块相同的结果。

]


#callout("note", [解答])[
```r
set.seed(0xbebe)
y1 = vapply(rp, 
            function(x) rbinom(1, prob = x, size = 300), 
            integer(1))
set.seed(0xbebe)
y2 = rbinom(length(rp), rp, size = 300)
stopifnot(identical(y1, y2))
```

]


=== 2.9.4　所有满足 $Y = 40$ 的 $p$ 的直方图：后验分布


现在，让我们以 $Y$ 为 40 的那些结果为条件，计算 $p$ 的后验分布。我们将其与理论后验 #raw("densPostTheory"); 进行比较，后者将在下文详细讨论。结果如图 2.21 所示。


```r
pPostEmp = rp[ y == 40 ]
hist(pPostEmp, breaks = 40, col = "chartreuse4", main = "",
  probability = TRUE, xlab = "posterior p")

p_seq = seq(0, 1, by = 0.001)
densPostTheory = dbeta(p_seq, 50 + 40, 350 + 260)
lines(p_seq, densPostTheory, type = "l", lwd = 3)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-densityposterior-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.21　只选取分布中满足 $Y = 40$ 的那些值，就得到 $p$ 的后验分布。直方图（绿色）显示了后验分布的模拟值，曲线则是具有理论参数的 Beta 分布的密度。]]
]


我们还可以检验上面计算出的两个分布的均值，可以看到它们在前 4 位有效数字上是一致的。


```r
mean(pPostEmp)
```


```
[1] 0.1285018
```


```r
dp = p_seq[2] - p_seq[1]
sum(p_seq * densPostTheory * dp)
```


```
[1] 0.1285714
```


为了近似理论密度 #raw("densPostTheory"); 的均值，我们在上面实际上已经计算了积分


$
integral_0^1 p thin f ( p ) thin d p
$



通过数值积分，即对积分式使用 #raw("sum");。这并不总是方便（或可行），尤其是当我们的模型不只涉及单个标量参数 $p$，而是有许多参数时，我们要处理的就是高维参数向量和高维积分。如果积分无法解析地计算，我们可以使用#strong[蒙特卡洛积分];（Monte Carlo integration）。你在上面的代码中已经见过一个非常简单的蒙特卡洛积分实例：我们用 #raw("pPostEmp"); 对后验进行抽样，并调用 R 的 #raw("mean"); 函数通过积分计算后验均值。在这个例子中，另一种蒙特卡洛算法是直接用 #raw("rbeta"); 函数以正确的参数生成后验样本。


```r
pPostMC = rbeta(n = 100000, 90, 610)
mean(pPostMC)
```


```
[1] 0.1286675
```


我们可以用#strong[分位数-分位数图];（#strong[QQ 图];，图 2.22）来检验以略微不同方式生成的蒙特卡洛样本 #raw("pPostMC"); 与 #raw("pPostEmp"); 之间的一致性。


```r
qqplot(pPostMC, pPostEmp, type = "l", asp = 1)
abline(a = 0, b = 1, col = "blue")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-qqplotbeta-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.22　我们的蒙特卡洛样本 #raw("pPostMC");（来自理论分布）与模拟样本 #raw("pPostEmp"); 的分位数-分位数（QQ）图。我们也可以用类似的方法，把这两个分布中的任何一个与理论分布函数 #raw("pbeta(., 90, 610)"); 进行比较。如果曲线落在直线 $y = x$ 上，就表明二者吻合良好。在尾部存在一些随机差异。]]
]


#callout("warning", [问题 2.19])[
得到 #raw("pPostEmp"); 的模拟与得到 #raw("pPostMC"); 的蒙特卡洛模拟之间有什么区别？

]


=== 2.9.5　后验分布同样是一个 Beta 分布


现在我们已经看到，后验分布同样是一个 Beta 分布。在本例中，其参数 $alpha = 90$ 和 $beta = 610$ 是通过将先验参数 $alpha = 50$、$beta = 350$ 分别与观测到的成功次数 $y = 40$ 和失败次数 $n - y = 260$ 相加而得到的，从而得到后验分布


$
upright("Beta") ( 90 \, thin 610 ) = upright("Beta") ( alpha + y \, beta + ( n - y ) ) .
$



我们可以用它来给出对 $p$ 尽可能好的估计#footnote[我们可以取使后验分布最大化的值作为最佳估计，这称为 #strong[MAP]; 估计，在本例中它为 $frac(alpha - 1, alpha + beta - 2) = 89 / 698 ≐ 0.1275$。];，其不确定性由后验分布给出。


=== 2.9.6　假设我们有第二组数据


看完我们之前的数据后，现在有了一个新的先验 $upright("Beta") ( 90 \, 610 )$。假设我们收集了一组新数据，包含 $n = 150$ 次观测和 $y = 25$ 次成功，即 125 次失败。那么现在我们对 $p$ 的最佳猜测应该是什么？


按照与之前相同的推理，新的后验将是 $upright("Beta") ( 90 + 25 = 115 \, thin 610 + 125 = 735 )$。该分布的均值为 $frac(115, 115 + 735) = 115 / 850 tilde.eq 0.135$，因此 $p$ 的一个估计值是 0.135。#strong[最大后验];（MAP）估计则是 $upright("Beta") ( 115 \, 735 )$ 的众数，即 $114 / 848 tilde.eq 0.134$。让我们用数值验证一下。


```r
densPost2 = dbeta(p_seq, 115, 735)
mcPost2   = rbeta(1e6, 115, 735)
sum(p_seq * densPost2 * dp)   # mean, by numeric integration
```


```
[1] 0.1352941
```


```r
mean(mcPost2)                 # mean by MC
```


```
[1] 0.1352843
```


```r
p_seq[which.max(densPost2)]   # MAP estimate
```


```
[1] 0.134
```


#callout("warning", [问题 2.20])[
把原来的先验换成一个更平缓的先验（峰更不明显），也就是使用更少的先验信息，重新做所有计算。例如，尝试 Beta(1,1)，即均匀分布。这会在多大程度上改变最终结果？

]


一般而言，除非先验非常尖锐（峰值突出），否则它很少会实质性改变后验分布。如果一开始我们就对预期结果相当有把握，就会出现先验非常尖锐的情况。另一种先验会产生影响的情形是数据非常少的时候。


最理想的情况是有足够多的数据来“淹没”先验，使其选择对最终结果没有太大影响。


=== 2.9.7　比例参数的置信性陈述


现在是时候根据数据对比例 $p$ 的实际取值下结论了。一种总结方式是后验可信区间，它是置信区间的贝叶斯对应物。我们可以取后验分布的 2.5 和 97.5 分位数：$P ( q_(2.5 %) lt.eq p lt.eq q_(97.5 %) ) = 0.95$。


```r
quantile(mcPost2, c(0.025, 0.975))
```


```
     2.5%     97.5% 
0.1131120 0.1590224 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/DESeq2-Prediction-Interval.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.23　#raw("Love et al. ( 2014 )"); 中的一个例子展示了绿色基因和紫红色基因的似然（实线，已缩放使其积分为 1）与后验（虚线），以及先验（黑色实线）：由于紫红色基因的离散程度更高，其似然更宽、峰更平缓（表明信息量更少），因此先验对其后验的影响比绿色基因更大。绿色基因后验在最大值处曲率更强，这意味着其 MAP 对数倍数变化（LFC）估计所报告的标准误更小（水平误差条）。]]
]


== 2.10　示例：基因组中核苷酸模式的出现


到目前为止我们看到的例子都集中在离散计数和分类数据的分布上。下面来看一个距离分布的例子，距离是准连续的。这个关于基因组序列中特定基序各次出现之间距离分布的案例研究，还能让我们探索 Bioconductor 中针对基因组序列的具体操作。


#strong[#link("https://bioconductor.org/packages/Biostrings/")[Biostrings];]; 包提供了处理序列数据的工具。其核心数据结构，也就是 R 中所谓的#emph[类];（class），是 #emph[DNAString]; 和 #emph[DNAStringSet];。借助它们，我们可以高效地处理一条或多条 DNA 序列。


#aside-note[#strong[#link("https://bioconductor.org/packages/Biostrings/")[Biostrings];]; 包还包含用于表示氨基酸序列以及更一般的、受生物学启发的序列的其他类。]


```r
library("Biostrings")
```


#callout("warning", [问题 2.21])[
通过浏览教程 vignette，探索 Biostrings 包提供的一些有用的数据和函数。

]


#callout("note", [解答])[
第一行打印遗传密码信息，第二行返回 IUPAC 核苷酸简并码。第三行列出 #strong[#link("https://bioconductor.org/packages/Biostrings/")[Biostrings];]; 包中所有可用的 vignette，第四行显示其中某个特定的 vignette。


```r
GENETIC_CODE
IUPAC_CODE_MAP
vignette(package = "Biostrings")
vignette("BiostringsQuickOverview", package = "Biostrings")
```

]


最后这条命令会在你的浏览器窗口中打开一个列表，通过它可以访问相关文档#footnote[Vignettes 是软件包的使用手册，其中包含完整的示例和案例研究。];。#strong[#link("https://bioconductor.org/packages/BSgenome/")[BSgenome];]; 包提供了对许多基因组的访问，你可以通过输入以下命令查看包含全基因组序列的数据包的名称


```r
library("BSgenome")
ag = available.genomes()
length(ag)
```


```
[1] 113
```


```r
ag[1:2]
```


```
[1] "BSgenome.Alyrata.JGI.v1"              
[2] "BSgenome.Amellifera.BeeBase.assembly4"
```


我们将探究 #raw("AGGAGGT"); 基序#footnote[这是 #link("https://en.wikipedia.org/wiki/Shine-Dalgarno_sequence")[Shine-Dalgarno]; 基序，它在细菌中帮助启动蛋白质合成。];在大肠杆菌基因组中的出现情况。我们使用其中一个特定菌株——#strong[Escherichia coli]; str. K12 substr.DH10B#footnote[它素有实验室“主力军”之称，常用于各种实验中。];——的基因组序列，其 NCBI 登录号为 NC\_010473。


```r
library("BSgenome.Ecoli.NCBI.20080805")
Ecoli
shineDalgarno = "AGGAGGT"
ecoli = Ecoli$NC_010473
```


我们可以使用 #raw("countPattern"); 函数统计该模式在宽度为 50000 的窗口中的出现次数。


```r
window = 50000
starts = seq(1, length(ecoli) - window, by = window)
ends   = starts + window - 1
numMatches = vapply(seq_along(starts), function(i) {
  countPattern(shineDalgarno, ecoli[starts[i]:ends[i]],
               max.mismatch = 0)
  }, numeric(1))
table(numMatches)
```


```
numMatches
 0  1  2  3  4 
48 32  8  3  2 
```


#callout("warning", [问题 2.22])[
这张表可能符合哪种分布？

]


#callout("note", [解答])[
泊松分布是一个很好的候选；正如对这些数据所做的定量和图形评估（见图 2.24）所示。


```r
library("vcd")
gf = goodfit(numMatches, "poisson")
summary(gf)
```


```

     Goodness-of-fit test for poisson distribution

                      X^2 df  P(> X^2)
Likelihood Ratio 4.134932  3 0.2472577
```


```r
distplot(numMatches, type = "poisson")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-poissonness-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.24　对序列 #raw("Ecoli$NC_010473"); 上基序计数的泊松模型的评估。]]
]

]


我们可以用 #raw("matchPattern"); 函数来查看这些匹配结果。


```r
sdMatches = matchPattern(shineDalgarno, ecoli, max.mismatch = 0)
```


你可以在 R 命令行中输入 #raw("sdMatches"); 来查看该对象的摘要。它包含全部 65 个模式匹配的位置，表示为原始序列上的一组所谓#emph[视图（views）];。那么它们之间的距离是多少呢？


```r
betweenmotifs = gaps(sdMatches)
```


所以这些实际上是那 66 个互补区域。现在我们来为基序之间间隔大小的分布建立一个模型。如果基序出现在随机位置上，我们预期间隔长度服从指数分布#footnote[我们凭什么猜测指数分布在这里是合适的拟合呢？只要序列上存在独立的、随机的伯努利事件，间隔长度就服从指数分布。你可能熟悉放射性衰变，其中两次发射之间的等待时间也服从指数分布。如果你对这个分布不熟悉，建议到 #link("http://en.wikipedia.org/wiki/Exponential_distribution")[Wikipedia]; 上查阅更多细节。];。下面的代码（其输出见图 2.25）检验了这一假设。如果指数分布拟合良好，各点应大致落在一条直线上。指数分布只有一个参数，即速率，图中还画出了斜率对应于由数据估计值的直线。


```r
library("Renext")
expplot(width(betweenmotifs), rate = 1/mean(width(betweenmotifs)),
        labels = "fit")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-expplotdata-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.25　基序间隔对指数分布（黑线）拟合情况的评估。]]
]


#callout("warning", [问题 2.23])[
在图 2.25 中，分布的右尾（即最大值处）似乎与拟合直线略有偏离。可能的原因是什么？

]


=== 2.10.1　存在依赖关系时的建模


正如我们在 2.8 节中看到的，核苷酸序列往往存在依赖性：在给定位置看到某个特定核苷酸的概率往往取决于其周围的序列。这里我们将使用#strong[马尔可夫链];来实践依赖性建模。我们将考察人类基因组 8 号染色体上的一些区域，尝试发现被称为 CpG#footnote[CpG 代表 5’-C-磷酸-G-3’，意思是沿一条链，C 通过磷酸与 G 相连（这与 2.7 节中的 C-G 碱基配对无关）。CpG 二核苷酸中的胞嘧啶可以被甲基化，从而改变基因表达的水平。这种基因调控方式属于#strong[表观遗传学];的范畴。更多信息可参见 Wikipedia：#link("https://en.wikipedia.org/wiki/CpG_site")[CpG site]; 和 #link("https://en.wikipedia.org/wiki/Epigenetics")[epigenetics];。]; 岛的区域与其余区域之间的差异。


我们使用的数据（由 #raw("Irizarry et al. ( 2009 )"); 生成）告诉我们这些岛在基因组中的起点和终点，并考察核苷酸以及二联体 ‘CG’、‘CT’、‘CA’、‘CC’ 的频率。由此我们可以提出这样的问题：核苷酸的出现之间是否存在依赖关系？如果存在，又该如何建模？


```r
library("BSgenome.Hsapiens.UCSC.hg19")
chr8  =  Hsapiens$chr8
CpGtab = read.table("../data/model-based-cpg-islands-hg19.txt",
                    header = TRUE)
nrow(CpGtab)
```


```
[1] 65699
```


```r
head(CpGtab)
```


```
    chr  start    end length CpGcount GCcontent pctGC obsExp
1 chr10  93098  93818    721       32       403 0.559  0.572
2 chr10  94002  94165    164       12        97 0.591  0.841
3 chr10  94527  95302    776       65       538 0.693  0.702
4 chr10 119652 120193    542       53       369 0.681  0.866
5 chr10 122133 122621    489       51       339 0.693  0.880
6 chr10 180265 180720    456       32       256 0.561  0.893
```


```r
irCpG = with(dplyr::filter(CpGtab, chr == "chr8"),
         IRanges(start = start, end = end))
```


在上面一行代码中，我们用 #raw("filter"); 对数据框 #raw("CpGtab"); 取子集，只保留 8 号染色体，然后创建一个 #emph[IRanges]; 对象，其起始和终止位置由数据框中同名的列定义。在 #raw("IRanges"); 函数调用（它根据参数构建对象）中，第一个 #raw("start"); 是该函数的参数名，第二个 #raw("start"); 则指作为 #raw("filter"); 输出结果的数据框中的列；#raw("end"); 亦然。#emph[IRanges]; 是数学区间的一个通用容器。我们在下一行创建生物学背景#footnote[#emph[IRanges]; 中的“I”代表“interval”（区间）；#emph[GRanges]; 中的“G”则代表“genomic”（基因组）。];。


```r
grCpG = GRanges(ranges = irCpG, seqnames = "chr8", strand = "+")
genome(grCpG) = "hg19"
```


现在让我们进行可视化；输出结果见图 2.26。


```r
library("Gviz")
ideo = IdeogramTrack(genome = "hg19", chromosome = "chr8")
```


```
In chunk 'fig-freqandbayes-ideo': Warning in getMethods(coerce, table = TRUE): 'getMethods' is deprecated.Use 'getMethodsForDispatch(f, TRUE)' instead.See help("Deprecated")
```


```r
plotTracks(
  list(GenomeAxisTrack(),
    AnnotationTrack(grCpG, name = "CpG"), ideo),
    from = 2200000, to = 5800000,
    shape = "box", fill = "#006400", stacking = "dense")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-freqandbayes-ideo-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.26　用 #strong[#link("https://bioconductor.org/packages/Gviz/")[Gviz];]; 绘制的 8 号染色体选定区域内 CpG 位置图。]]
]


现在我们在染色体序列上定义所谓的视图（view），分别对应 CpG 岛 #raw("irCpG"); 以及两者之间的区域（#raw("gaps(irCpG)");）。得到的对象 #raw("CGIview"); 和 #raw("NonCGIview"); 只包含坐标，而不包含序列本身（序列仍保留在大的对象 #raw("Hsapiens$chr8"); 中），因此在存储方面相当轻量。


```r
CGIview    = Views(unmasked(Hsapiens$chr8), irCpG)
NonCGIview = Views(unmasked(Hsapiens$chr8), gaps(irCpG))
```


我们利用数据计算 CpG 岛内和非岛区的转移计数。


```r
seqCGI      = as(CGIview, "DNAStringSet")
seqNonCGI   = as(NonCGIview, "DNAStringSet")
dinucCpG    = sapply(seqCGI, dinucleotideFrequency)
dinucNonCpG = sapply(seqNonCGI, dinucleotideFrequency)
dinucNonCpG[, 1]
```


```
 AA  AC  AG  AT  CA  CC  CG  CT  GA  GC  GG  GT  TA  TC  TG  TT 
389 351 400 436 498 560 112 603 359 336 403 336 330 527 519 485 
```


```r
NonICounts = rowSums(dinucNonCpG)
IslCounts  = rowSums(dinucCpG)
```


对于我们使用的四状态马尔可夫链，我们把转移矩阵定义为一个矩阵，其行是 #raw("from"); 状态，列是 #raw("to"); 状态。


```r
TI  = matrix( IslCounts, ncol = 4, byrow = TRUE)
TnI = matrix(NonICounts, ncol = 4, byrow = TRUE)
dimnames(TI) = dimnames(TnI) =
  list(c("A", "C", "G", "T"), c("A", "C", "G", "T"))
```


我们用每种类型转移的计数来计算频率，并把它们放入两个矩阵中。


```r
MI = TI /rowSums(TI)
MI
```


```
           A         C         G         T
A 0.20457773 0.2652333 0.3897678 0.1404212
C 0.20128250 0.3442381 0.2371595 0.2173200
G 0.18657245 0.3145299 0.3450223 0.1538754
T 0.09802105 0.3352314 0.3598984 0.2068492
```


```r
MN = TnI / rowSums(TnI)
MN
```


```
          A         C          G         T
A 0.3351380 0.1680007 0.23080886 0.2660524
C 0.3641054 0.2464366 0.04177094 0.3476871
G 0.2976696 0.2029017 0.24655406 0.2528746
T 0.2265813 0.1972407 0.24117528 0.3350027
```


#callout("warning", [问题 2.24])[
不同行之间的转移是否不同？这意味着，例如，$P ( mono(A) thin \| thin mono(C) ) eq.not P ( mono(A) thin \| thin mono(T) )$。

]


#callout("note", [解答])[
转移确实不同。例如，在岛内（MI）转移矩阵中，从 C 到 A 以及从 T 到 A 的转移看起来差别很大（0.201 对 0.098）。

]


#callout("warning", [问题 2.25])[
与其他区域相比，CpG 岛中不同核苷酸的相对频率是否不同？

]


#callout("note", [解答])[
```r
freqIsl = alphabetFrequency(seqCGI, baseOnly = TRUE, collapse = TRUE)[1:4]
freqIsl / sum(freqIsl)
```


```
        A         C         G         T 
0.1781693 0.3201109 0.3206298 0.1810901 
```


```r
freqNon = alphabetFrequency(seqNonCGI, baseOnly = TRUE, collapse = TRUE)[1:4]
freqNon / sum(freqNon)
```


```
        A         C         G         T 
0.3008292 0.1993832 0.1993737 0.3004139 
```


这里呈现出一种相反的模式：在 CpG 岛中，C 和 G 的频率约为 0.32；而在非 CpG 岛区域，A 和 T 的频率约为 0.30。

]


#callout("warning", [问题 2.26])[
我们如何利用这些差异来判断一段给定的序列是否来自 CpG 岛？

]


#callout("note", [解答])[
使用 $chi^2$ 统计量来比较观测频率与 #raw("freqIsl"); 和 #raw("freqNon"); 频率之间的差异。对于较短的序列，这可能不够灵敏，下文会给出一种更灵敏的方法。

]


给定一段序列，如果我们不知道它是否属于 CpG 岛，可以问：与其他位置相比，它属于 CpG 岛的概率是多少。我们基于所谓的几率比（odds ratio）来计算一个分数。来看一个例子：假设我们的序列 $x$ 是 #raw("ACGTTATACTACG");，我们想判断它是否来自一个 CpG 岛。


如果我们将该序列建模为一阶马尔可夫链，并假设它来自一个 CpG 岛，则可以写出：


$
P_(upright("i")) ( x = mono(A C G T T A T A C T A C G) ) = #h(0em) & P_(upright("i")) ( mono(A) ) thin P_(upright("i")) ( mono(A C) ) thin P_(upright("i")) ( mono(C G) ) thin P_(upright("i")) ( mono(G T) ) thin P_(upright("i")) ( mono(T T) ) times\

 & P_(upright("i")) ( mono(T A) ) thin P_(upright("i")) ( mono(A T) ) thin P_(upright("i")) ( mono(T A) ) thin P_(upright("i")) ( mono(A C) ) thin P_(upright("i")) ( mono(C G) ) .
$



我们将把这个概率与非 CpG 岛的概率进行比较。如上所述，这些概率往往差别很大。我们将取两者的比值，看它是大于还是小于 1。这些概率是许多小项的乘积，会变得非常小。我们可以通过取对数来解决这个问题。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
log & frac(P ( x thin \| thin upright("CpG 岛") ), P ( x thin \| thin upright("非 CpG 岛") )) =\

log & (frac(P_(upright("i")) ( mono(A) ) thin P_(upright("i")) ( mono(A) arrow.r mono(C) ) thin P_(upright("i")) ( mono(C) arrow.r mono(G) ) thin P_(upright("i")) ( mono(G) arrow.r mono(T) ) thin P_(upright("i")) ( mono(T) arrow.r mono(T) ) thin P_(upright("i")) ( mono(T) arrow.r mono(A) ), P_(upright("n")) ( mono(A) ) thin P_(upright("n")) ( mono(A) arrow.r mono(C) ) thin P_(upright("n")) ( mono(C) arrow.r mono(G) ) thin P_(upright("n")) ( mono(G) arrow.r mono(T) ) thin P_(upright("n")) ( mono(T) arrow.r mono(T) ) thin P_(upright("n")) ( mono(T) arrow.r mono(A) )) times\

 & frac(P_(upright("i")) ( mono(A) arrow.r mono(T) ) thin P_(upright("i")) ( mono(T) arrow.r mono(A) ) thin P_(upright("i")) ( mono(A) arrow.r mono(C) ) thin P_(upright("i")) ( mono(C) arrow.r mono(G) ), P_(upright("n")) ( mono(A) arrow.r mono(T) ) thin P_(upright("n")) ( mono(T) arrow.r mono(A) ) thin P_(upright("n")) ( mono(A) arrow.r mono(C) ) thin P_(upright("n")) ( mono(C) arrow.r mono(G) )))
$, text(size: 9pt)[(2.7)])]



这就是#strong[对数似然比];分数。为了加快计算，我们一次性算出对数比值 $log ( P_(upright("i")) ( mono(A) ) \/ P_(upright("n")) ( mono(A) ) ) \, . . . \, log ( P_(upright("i")) ( mono(T) arrow.r mono(A) ) \/ P_(upright("n")) ( mono(T) arrow.r mono(A) ) )$，然后把相关的项加总，得到我们的分数。


```r
alpha = log((freqIsl/sum(freqIsl)) / (freqNon/sum(freqNon)))
beta  = log(MI / MN)
```


```r
x = "ACGTTATACTACG"
scorefun = function(x) {
  s = unlist(strsplit(x, ""))
  score = alpha[s[1]]
  if (length(s) >= 2)
    for (j in 2:length(s))
      score = score + beta[s[j-1], s[j]]
  score
}
scorefun(x)
```


```
         A 
-0.2824623 
```


在下面的代码中，我们从 #raw("seqCGI"); 对象的 2855 条序列中选取长度为 #raw("len = 100"); 的序列，再从 #raw("seqNonCGI"); 对象的 2854 条序列中选取（每一条都是一个 #emph[DNAStringSet];）。在 #raw("generateRandomScores"); 函数的前三行中，我们剔除含有 A、C、T、G 以外字母的序列，例如“.”（用于表示未定义核苷酸的字符）。在剩余的序列中，我们按与“长度减去 #raw("len");”成正比的概率进行抽样，然后从中截取长度为 #raw("len"); 的子序列。子序列的起点按均匀分布抽样，约束条件是子序列必须完整落在原序列之内。


```r
generateRandomScores = function(s, len = 100, B = 1000) {
  alphFreq = alphabetFrequency(s)
  isGoodSeq = rowSums(alphFreq[, 5:ncol(alphFreq)]) == 0
  s = s[isGoodSeq]
  slen = sapply(s, length)
  prob = pmax(slen - len, 0)
  prob = prob / sum(prob)
  idx  = sample(length(s), B, replace = TRUE, prob = prob)
  ssmp = s[idx]
  start = sapply(ssmp, function(x) sample(length(x) - len, 1))
  scores = sapply(seq_len(B), function(i)
    scorefun(as.character(ssmp[[i]][start[i]+(1:len)]))
  )
  scores / len
}
scoresCGI    = generateRandomScores(seqCGI)
scoresNonCGI = generateRandomScores(seqNonCGI)
```


```r
rgs = range(c(scoresCGI, scoresNonCGI))
br = seq(rgs[1], rgs[2], length.out = 50)
h1 = hist(scoresCGI,    breaks = br, plot = FALSE)
h2 = hist(scoresNonCGI, breaks = br, plot = FALSE)
plot(h1, col = rgb(0, 0, 1, 1/4), xlim = c(-0.5, 0.5), ylim=c(0,120))
plot(h2, col = rgb(1, 0, 0, 1/4), add = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-ScoreMixture-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.27　由函数 #raw("generateRandomScores"); 生成的 CpG 岛与非 CpG 岛分数。这是我们遇到的第一个#strong[混合];的例子。我们将在第 4 章中重新讨论混合模型。]]
]


我们可以把这些数据视为#strong[训练数据];：利用已知类型的数据，我们可以检验我们的分数是否有助于区分类别——见图 2.27。


== 2.11　本章小结


在本章中，我们体验了统计学的基本“瑜伽”：如何从数据回溯到可能的生成分布，以及如何估计定义这些分布的参数。


#strong[统计模型]; 我们展示了几种针对类别型结果实验的具体统计模型（二项分布和多项分布）。


#strong[拟合优度]; 我们使用了不同的数据可视化方法，并展示了如何运行模拟实验，以检验我们的数据是否可以用一个公平的四盒多项分布模型来拟合。我们接触了卡方统计量，并了解了如何利用 qq 图来比较模拟结果与理论结果。


#strong[估计]; 我们讲解了最大似然估计和贝叶斯估计方法，并通过涉及核苷酸模式发现和单倍型估计的例子加以说明。


#strong[先验分布与后验分布]; 当分析的数据类型此前已有研究（例如单倍型）时，计算数据的后验分布可能是有益的。这使我们能够通过简单的计算，把不确定性纳入决策过程。只要数据足够充分，先验的选择对结果的影响很小。


#strong[CpG 岛与马尔可夫链]; 我们了解了如何用马尔可夫链的转移来建模 DNA 序列上的依赖关系。我们据此构建了基于似然比的得分，用以判断较长的 DNA 序列是否来自 CpG 岛。在绘制得分的直方图时，我们在图 2.27 中看到了一个显著特征：它似乎由两部分构成。这种#strong[双峰性];是我们与混合模型的初次相遇，它们是第 4 章的主题。


这是在训练数据上构建模型的第一个例子：我们已知这些序列位于 CpG 岛中，之后可以用它们来对新数据进行分类。我们将在第 12 章中发展一种更为完整的方法。


== 2.12　延伸阅读


现有最好的统计学入门书籍之一是 #raw("Freedman et al. ( 1997 )");。它使用盒模型来解释重要概念。如果你从未上过统计学课程，或者觉得自己需要温故知新，我们强烈推荐这本书。许多统计学入门课程并未深入讲解离散数据的统计方法，而这一主题是生物学应用所需知识的重要组成部分。关于这类分析的整本书篇幅的入门介绍可参见 #raw("( Agresti 2007 )");。


这里我们给出的是简单的无结构多项分布的例子。然而，有时多项分布的类别（或“盒子”）具有特定的结构。例如，64 种可能的密码子编码 20 种氨基酸和终止密码子（61+3）。因此我们可以把氨基酸本身看作一个具有 20 个自由度的多项分布。每种氨基酸内部又存在类别数不同的多项分布（脯氨酸有四个：#raw("CCA, CCG, CCC, CCT");，见练习 2.3）。一些多元分析方法是专门为分解不同丰度氨基酸之间密码子使用变异而设计的 #raw("( Grantham et al. 1981 ; Perrière and Thioulouse 2002 )");，这使得发现潜在的基因水平转移和翻译选择成为可能。当我们第 9 章深入探讨分类数据的多元探索时，会介绍这些论文中所用的具体方法。


贝叶斯范式在量化不确定性方面有许多成功应用的例子。近年来，后验分布的计算被特殊类型的蒙特卡洛方法彻底改变，这些方法利用马尔可夫链、随机游走或哈密顿动力学。这些方法提供的近似在经过相当多次迭代后会收敛到正确的后验分布。更多例子和详细内容参见 #raw("( Robert and Casella 2009 ; Marin and Robert 2007 ; McElreath 2015 )");。


== 2.13　习题


#callout("important", [习题 2.1])[
生成 1,000 个随机的 0/1 变量，用来模拟沿一条长度为 1,000 的基因序列发生的突变。这些突变以每次 $10^(- 4)$ 的概率独立发生。然后对这 1,000 个位置求和，统计长度为 1,000 的序列中发生了多少个突变。


用拟合优度检验找出这些突变计数的正确分布，并作图以直观展示拟合的好坏。

]


#callout("important", [习题 2.2])[
编写一个函数，生成 $n$ 个介于 $0$ 和 $7$ 之间的随机均匀分布数，并返回其中的最大值。以 $n = 25$ 执行该函数。将此过程重复 $B = 100$ 次。绘出这些最大值的分布。#linebreak(); 对于一个样本量为 25 的样本，其最大值的最大似然估计是多少（记为 $hat(theta)$）？#linebreak(); 你能找到理论依据并求出真实的最大值 $theta$ 吗？

]


#callout("important", [习题 2.3])[
基因编码区中的三个核苷酸序列（一个#strong[密码子];）可以被翻译成 20 种可能的氨基酸之一。可能的密码子序列共有 $4^3 = 64$ 种，但氨基酸只有 20 种。我们说#strong[遗传密码];是冗余的：每种氨基酸有若干种不同的#emph[拼写];方式。


这种多重性（编码同一氨基酸的密码子数目）在 2 到 6 之间变化。每种氨基酸的不同密码子拼写出现的概率并不相等。我们来看看标准实验室结核菌株（H37Rv）的数据：


```r
mtb = read.table("../data/M_tuberculosis.txt", header = TRUE)
head(mtb, n = 4)
```


```
  AmAcid Codon Number PerThous
1    Gly   GGG  25874    19.25
2    Gly   GGA  13306     9.90
3    Gly   GGT  25320    18.84
4    Gly   GGC  68310    50.82
```


脯氨酸的密码子形如 $C C *$，它们在结核分枝杆菌中出现的频率如下：


```r
pro  =  mtb[ mtb$AmAcid == "Pro", "Number"]
pro/sum(pro)
```


```
[1] 0.54302025 0.10532985 0.05859765 0.29305225
```


+ 使用 #raw("table"); 对 #raw("AmAcid"); 和 #raw("Codon"); 变量进行列表汇总，以探索数据 #raw("mtb");。
+ 变量 #raw("PerThous"); 是如何创建的？
+ 编写一个 R 函数，将其应用于该表，找出哪种氨基酸表现出最强的#strong[密码子偏性];，即在其可能的拼写方式中与均匀分布偏离最大的那种。

]


#aside-note[$*$ 代表 4 种字母中的任意一种，这里使用的是计算机正则表达式的记法。]


#callout("important", [练习 2.4])[
用滑动窗口展示 #emph[Staphylococcus Aureus]; 序列沿序列的 GC 含量。从文件中读入一条 #emph[fasta]; 格式的序列。


```r
staph = readDNAStringSet("../data/staphsequence.ffn.txt", "fasta")
```


+ 查看完整的 #raw("staph"); 对象，然后显示该集合中的前三个序列。
+ 以宽度为 100 的滑动窗口计算序列各位置的 GC 含量。
+ 显示 b) 的结果。
+ 我们如何将这些比例沿序列的总体趋势可视化？

]


#callout("note", [解答])[
+ 数据可用如下代码显示：


```r
staph[1:3, ]
```


```
DNAStringSet object of length 3:
    width seq                                               names               
[1]  1362 ATGTCGGAAAAAGAAATTTGGGA...AAAAAGAAATAAGAAATGTATAA lcl|NC_002952.2_c...
[2]  1134 ATGATGGAATTCACTATTAAAAG...TTTTACCAATCAGAACTTACTAA lcl|NC_002952.2_c...
[3]   246 GTGATTATTTTGGTTCAAGAAGT...TCATTCATCAAGGTGAACAATGA lcl|NC_002952.2_c...
```


```r
staph
```


```
DNAStringSet object of length 2650:
       width seq                                            names               
   [1]  1362 ATGTCGGAAAAAGAAATTTGGG...AAAGAAATAAGAAATGTATAA lcl|NC_002952.2_c...
   [2]  1134 ATGATGGAATTCACTATTAAAA...TTACCAATCAGAACTTACTAA lcl|NC_002952.2_c...
   [3]   246 GTGATTATTTTGGTTCAAGAAG...ATTCATCAAGGTGAACAATGA lcl|NC_002952.2_c...
   [4]  1113 ATGAAGTTAAATACACTCCAAT...CAAGGTGAAATTATAAAGTAA lcl|NC_002952.2_c...
   [5]  1932 GTGACTGCATTGTCAGATGTAA...TATGCAAACTTAGACTTCTAA lcl|NC_002952.2_c...
   ...   ... ...
[2646]   720 ATGACTGTAGAATGGTTAGCAG...ACTCCTTTACTTGAAAAATAA lcl|NC_002952.2_c...
[2647]  1878 GTGGTTCAAGAATATGATGTAA...CTCCAAAGGGTGAGTGACTAA lcl|NC_002952.2_c...
[2648]  1380 ATGGATTTAGATACAATTACGA...CAATTCTGCTTAGGTAAATAG lcl|NC_002952.2_c...
[2649]   348 TTGGAAAAAGCTTACCGAATTA...TTTAATAAAAAGATTAAGTAA lcl|NC_002952.2_c...
[2650]   138 ATGGTAAAACGTACTTATCAAC...CGTAAAGTTTTATCTGCATAA lcl|NC_002952.2_c...
```


+ 我们可以使用函数 letterFrequency（字母频率） .


```r
letterFrequency(staph[[1]], letters = "ACGT", OR = 0)
```


```
  A   C   G   T 
522 219 229 392 
```


```r
GCstaph = data.frame(
  ID = names(staph),
  GC = rowSums(alphabetFrequency(staph)[, 2:3] / width(staph)) * 100
)
```


+ 绘图可以按如下方式进行，这里以序列 364 为例（ 图 2.28 ):


```r
window = 100
gc = rowSums( letterFrequencyInSlidingView(staph[[364]], window,
      c("G","C")))/window
plot(x = seq_along(gc), y = gc, type = "l")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-SlidingGC-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.28　#emph[Staphylococcus Aureus]; 基因组序列 364 沿序列的 GC 含量。]]
]


+ 我们可以使用函数 lowess（局部加权回归） 沿窗口对数据进行平滑，从而观察总体趋势。


```r
plot(x = seq_along(gc), y = gc, type = "l")
lines(lowess(x = seq_along(gc), y = gc, f = 0.2), col = 2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-SmoothSlidingGC-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.29　与图 2.28 类似，但做了平滑处理。]]
]


稍后我们会看到一种判断某个窗口的 GC 含量是否异常偏高的合适方法，其思路是：当我们沿着序列移动时，始终处于若干可能#strong[状态];之一。然而，我们并不能直接观察到状态，只能观察到序列本身。这类模型被称为#strong[隐（状态）马尔可夫模型];，简称 HMM（参见 #link("http://en.wikipedia.org/wiki/Hidden_Markov_model")[Wikipedia];）。这些模型名称中的 #emph[Markov];（马尔可夫）指的是它们对相邻位置之间依赖关系的建模方式，而 #emph[hidden];（隐）则表明状态是无法直接观察到的，即隐藏的。

]


#callout("important", [练习 2.5])[
重新绘制一幅与图 2.19 类似的图，但加入另外两个分布：均匀分布（即 Beta(1,1)）和 Beta($1 / 2 \, 1 / 2$)。你注意到了什么？

]


#callout("note", [解答])[
```r
dfbetas = data.frame(
  p = rep(p_seq, 5),
  dbeta = c(dbeta(p_seq, 0.5, 0.5), 
            dbeta(p_seq,   1,   1), 
            dbeta(p_seq,  10,  30),
            dbeta(p_seq,  20,  60), 
            dbeta(p_seq,  50, 150)),
  pars = rep(c("Beta(0.5,0.5)", "U(0,1)=Beta(1,1)", 
               "Beta(10,30)", "Beta(20,60)", 
               "Beta(50,150)"), each = length(p_seq)))
ggplot(dfbetas) +
  geom_line(aes(x = p, y = dbeta, colour = pars)) +
  theme(legend.title = element_blank()) +
  geom_vline(aes(xintercept = 0.25), colour = "#990000", linetype = "dashed")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch02/fig-histobeta4-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 2.30　不同参数取值下的 Beta 密度曲线。]]
]


参数大于 1 的 Beta 分布是单峰的，而 Beta(0.5,0.5) 分布是双峰的，Beta(1,1) 则是平坦的，没有众数。

]


#callout("important", [练习 2.6])[
为 Beta 分布的参数自行选择一个先验。你可以在这里通过绘图来设定：#link("https://jhubiostatistics.shinyapps.io/drawyourprior")[https:\/\/jhubiostatistics.shinyapps.io/drawyourprior];。设定好先验之后，重新分析 2.9.1 节中的数据，在该节中我们观察到 $Y = 40$ 次试验中有 $n = 300$ 次成功。用 QQ 图将你的后验分布与我们在该节中得到的后验分布进行比较。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Agresti, Alan. 2007. An Introduction to Categorical Data Analysis. John Wiley. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cannings, Chris, and Anthony WF Edwards. 1968. “Natural Selection and the de Finetti Diagram.” Annals of Human Genetics 31 (4): 421–28. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cleveland, William S. 1988. The Collected Works of John w. Tukey: Graphics 1965-1985. Vol. 5. CRC Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Durbin, Richard, Sean Eddy, Anders Krogh, and Graeme Mitchison. 1998. Biological Sequence Analysis. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Elson, D, and E Chargaff. 1952. “On the Desoxyribonucleic Acid Content of Sea Urchin Gametes.” Experientia 8 (4): 143–45. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Finetti, Bruno de. 1926. “Considerazioni Matematiche Sull’ereditarieta Mendeliana.” Metron 6: 3–41. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Freedman, David, Robert Pisani, and Roger Purves. 1997. Statistics. WW Norton. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Grantham, Richard, Christian Gautier, Manolo Gouy, M Jacobzone, and R Mercier. 1981. “Codon Catalog Usage Is a Genome Strategy Modulated for Gene Expressivity.” Nucleic Acids Research 9 (1): 213–13. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Irizarry, Rafael A, Hao Wu, and Andrew P Feinberg. 2009. “A Species-Generalized Probabilistic Model-Based Definition of CpG Islands.” Mammalian Genome 20 (9-10): 674–80. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Love, Michael I, Wolfgang Huber, and Simon Anders. 2014. “Moderated Estimation of Fold Change and Dispersion for RNA-seq Data with DESeq2.” Gnome Biology 15 (12): 1–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Marin, Jean-Michel, and Christian Robert. 2007. Bayesian Core: A Practical Approach to Computational Bayesian Statistics. Springer Science & Business Media. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McElreath, Richard. 2015. Statistical Rethinking: A Bayesian Course with Examples in R and Stan. Chapman; Hall/CRC. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mourant, AE, Ada Kopec, and K Domaniewska-Sobczak. 1976. The Distribution of the Human Blood Groups 2nd Edition. Oxford University Press London. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Perrière, Guy, and Jean Thioulouse. 2002. “Use and Misuse of Correspondence Analysis in Codon Usage Studies.” Nucleic Acids Research 30 (20): 4548–55. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rice, John. 2006. Mathematical Statistics and Data Analysis. Cengage Learning. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Robert, Christian, and George Casella. 2009. Introducing Monte Carlo Methods with R. Springer Science & Business Media. ]]
]

