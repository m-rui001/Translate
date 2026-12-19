#import "../template.typ": *

= 第 4 章　混合模型


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/t_distribution.png", width: 45%))
]


生物数据分析的主要挑战之一是处理异质性。我们感兴趣的量往往不呈现简单的、单峰的“教科书式分布”。例如，在第 2 章末尾我们看到，图 2.27 中序列得分的直方图有两个分离的峰，一个对应 CpG 岛，另一个对应非岛区。我们可以把这样的数据看作由少数（此处为两个）成分构成的简单混合，我们称之为#emph[有限混合];。另一些混合的成分数目几乎与观测数一样多，我们称之为#emph[无限混合];#footnote[我们将会看到——正如许多建模选择一样——混合的合理复杂度取决于观察者的判断，并且往往取决于数据量以及我们想要达到的分辨率和平滑程度。];。


在第 1 章中我们看到，一个基于泊松分布的简单生成模型如何帮助我们在表位检测中做出有用的推断。遗憾的是，用如此简单的模型往往难以令人满意地拟合真实数据。不过，正态分布或泊松分布这类简单模型可以作为构建更现实模型的基石，而所用到的正是本章要介绍的混合框架。混合模型自然地出现在流式细胞术数据、生物特征测量、RNA-Seq、ChIP-Seq、微生物组以及许多其他用现代生物技术采集的数据中。在本章中，我们将通过简单的例子学习如何利用混合来构建更符合实际的分布模型。


== 4.1　本章目标


在本章中，我们将：


- 从由两个正态总体构成的分布中生成我们自己的混合模型数据。
- 了解期望最大化（EM）算法如何使我们能够对数据中的潜在混合成分进行“逆向工程”。
- 使用一种称为零膨胀的特殊混合模型来处理诸如 ChIP-Seq 数据这类含有大量额外零值的数据。
- 认识经验累积分布：一种可以由观测数据构建的特殊混合模型。这将使我们看到如何利用自助法来模拟估计量的变异性。
- 构建拉普拉斯分布，将其视为具有众多成分的无限混合模型的一个实例。我们将用它来建模启动子长度和微阵列信号强度。
- 初次接触伽马-泊松分布，这是一种对 RNA-Seq 数据很有用的分层模型。我们将看到，它很自然地源于对不同泊松分布来源的混合。
- 了解混合模型如何帮助我们选择数据变换方法。


== 4.2　有限混合


=== 4.2.1　简单示例与计算机实验


下面是第一个由两个等大小成分构成的混合模型示例。其生成过程分为两步：


#strong[抛一枚均匀的硬币。];


如果正面朝上：从均值为 1、方差为 0.25 的正态分布中生成一个随机数。


如果掷出反面：从均值为 3、方差为 0.25 的正态分布中生成一个随机数。图 4.1 所示的直方图就是用下面的代码将上述两个步骤重复 10000 次得到的。


```r
coinflips = (runif(10000) > 0.5)
table(coinflips)
```


```
coinflips
FALSE  TRUE 
 5009  4991 
```


```r
oneFlip = function(fl, mean1 = 1, mean2 = 3, sd1 = 0.5, sd2 = 0.5) {
  if (fl) {
   rnorm(1, mean1, sd1)
  } else {
   rnorm(1, mean2, sd2)
  }
}
fairmix = vapply(coinflips, oneFlip, numeric(1))
library("ggplot2")
library("dplyr")
ggplot(tibble(value = fairmix), aes(x = value)) +
     geom_histogram(fill = "purple", binwidth = 0.1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-twocoins-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.1　从两个正态分布的等概率混合中抽取 10000 个随机数所得的直方图。直方图左侧部分主要由来自 (A) 的数构成，右侧部分则来自 (B)。]]
]


#callout("warning", [问题 4.1])[
如何利用 R 的向量化语法去掉 #raw("vapply"); 循环，从而更高效地生成 #raw("fairmix"); 向量？

]


#callout("note", [解答])[
```r
means = c(1, 3)
sds   = c(0.5, 0.5)
values = rnorm(length(coinflips),
               mean = ifelse(coinflips, means[1], means[2]),
               sd   = ifelse(coinflips, sds[1],   sds[2]))
```

]


#callout("warning", [问题 4.2])[
使用你改进后的代码，投掷一百万次硬币，并绘制一个包含 200 个分箱的直方图。你注意到了什么？

]


#callout("note", [解答])[
```r
fair = tibble(
  coinflips = (runif(1e6) > 0.5),
  values = rnorm(length(coinflips),
                 mean = ifelse(coinflips, means[1], means[2]),
                 sd   = ifelse(coinflips, sds[1],   sds[2])))
ggplot(fair, aes(x = values)) +
     geom_histogram(fill = "purple", bins = 200)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-limitinghistogram-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.2　与图 4.1 类似，但观测次数为一百万。]]
]


图 4.2 表明，随着分箱数量和每个分箱中观测次数的增加，直方图逐渐趋近于一条平滑曲线。这条平滑的极限曲线称为随机变量 #raw("fair$values"); 的#strong[密度];函数。

]


正态 $N ( mu \, sigma )$ 随机变量的密度函数可以显式地写出来。我们通常把它记作


$
phi.alt ( x ) = frac(1, sigma sqrt(2 pi)) e^(- 1 / 2 ( frac(x - mu, sigma) )^2) .
$



#callout("warning", [问题 4.3])[
+ 对 fair\$values 中满足 coinflips 为 TRUE 。提示：在调用 y = ..density.. 时使用 aes （这意味着纵轴显示计数的比例），并将 binwidth 设为 0.01。
+ 叠加对应于 $phi.alt ( z )$ .

]


#callout("note", [解答])[
```r
ggplot(dplyr::filter(fair, coinflips), aes(x = values)) +
  geom_histogram(aes(y = after_stat(density)), fill = "purple", binwidth = 0.01) +
  stat_function(fun = dnorm, color = "red",
                args = list(mean = means[1], sd = sds[1]))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-overlaydensity-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.3　来自正态分布 $N ( mu = 1 \, sigma^2 = 0.5^2 )$ 的五十万个抽样值的直方图。曲线是用函数 #raw("dnorm"); 计算得到的理论密度 $phi.alt ( x )$。]]
]

]


事实上，我们可以为整个 #raw("fair$values"); 的密度（即直方图趋于呈现的那条极限曲线）写出数学公式，它是两个密度之和。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f ( x ) = 1 / 2 phi.alt_1 ( x ) + 1 / 2 phi.alt_2 ( x ) \,
$, text(size: 9pt)[(4.1)])]



其中 $phi.alt_1$ 是正态分布 $N ( mu_1 = 1 \, sigma^2 = 0.25 )$ 的密度函数，$phi.alt_2$ 是正态分布 $N ( mu_2 = 3 \, sigma^2 = 0.25 )$ 的密度函数。图 4.4 由以下代码生成。


```r
fairtheory = tibble(
  x = seq(-1, 5, length.out = 1000),
  f = 0.5 * dnorm(x, mean = means[1], sd = sds[1]) +
      0.5 * dnorm(x, mean = means[2], sd = sds[2]))
ggplot(fairtheory, aes(x = x, y = f)) +
  geom_line(color = "red", linewidth = 1.5) + ylab("mixture density")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-twodensity-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.4　混合分布的理论密度。]]
]


在这个例子中，混合模型非常直观，因为两个成分分布几乎没有重叠。图 4.4 显示出两个明显的峰：我们称之为#strong[双峰];分布。在实际中，许多情况下混合成分之间的分离并不那么明显——但仍然是有意义的。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-histmystery-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.5　一个较难识别的两个正态分布的混合。]]
]


#callout("warning", [问题 4.4])[
图 4.5 是由两个方差相同的正态分布按等比例混合而成的直方图。你能猜出这两个成分分布的#emph[均值];参数吗？提示：你可以用试错法，模拟各种混合分布，看看能否得到与之匹配的直方图。查看本章的 R 代码可以确切地看到数据是如何生成的。

]


#callout("note", [解答])[
下面的代码把由#emph[正面];抛硬币结果生成的点标为红色，由#emph[反面];生成的点标为蓝色。其输出结果如图 4.6 所示，展示了两个潜在的分布。


```r
head(mystery, 3)
```


```
# A tibble: 3 × 2
  coinflips values
  <lgl>      <dbl>
1 TRUE       2.25 
2 FALSE      1.38 
3 TRUE       0.274
```


```r
br = with(mystery, seq(min(values), max(values), length.out = 30))
ggplot(mystery, aes(x = values)) +
  geom_histogram(data = dplyr::filter(mystery, coinflips),
     fill = "red", alpha = 0.2, breaks = br) +
  geom_histogram(data = dplyr::filter(mystery, !coinflips),
     fill = "darkblue", alpha = 0.2, breaks = br)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-betterhistogram-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.6　图 4.5 中的混合分布，但两个成分分别用红色和蓝色标出。]]
]

]


在图 4.6 中，两个成分分布的条形是相互叠加绘制的。另一种展示各成分的方式见图 4.7，由下面的代码生成。


```r
ggplot(mystery, aes(x = values, fill = coinflips)) +
  geom_histogram(data = dplyr::filter(mystery, coinflips),
     fill = "red", alpha = 0.2, breaks = br) +
  geom_histogram(data = dplyr::filter(mystery, !coinflips),
     fill = "darkblue", alpha = 0.2, breaks = br) +
  geom_histogram(fill = "purple", breaks = br, alpha = 0.2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-comparecomponents-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.7　与图 4.6 相同，但两个混合成分的条形采用堆叠方式。]]
]


#callout("warning", [问题 4.5])[
为什么图 4.7 中的条形与图 4.5 中的高度相同，而图 4.6 中的却不同？

]


#callout("note", [解答])[
在图 4.7 和图 4.5 中，每个计数在同一个箱（bin）内占据不同的纵向空间。而在图 4.6 中，在重叠（颜色更深）的区域里，落在同一箱内的一些计数被叠加绘制在一起。

]


在图 4.6 和图 4.7 中，我们可以利用数据中的 #raw("coinflips"); 列来区分各个成分。但在真实数据中，这一信息是缺失的。


=== 4.2.2　发现隐藏的类别标签


我们使用一种称为#emph[期望最大化（EM）算法];的方法来推断隐藏分组标签的取值。EM 算法是一种常用的迭代方法，它在两种假设之间交替进行：先假设我们已知解的一部分来计算另一部分，再假设另一部分已知来计算前一部分，如此往复，直至收敛。更具体地说，它在以下两步之间交替：


- 假设我们已知每个观测属于各混合成分的概率，并据此估计各成分的参数；以及
- 假设我们已知各混合成分的参数，并据此估计每个观测属于各成分的概率。


我们来看一个简单的例子。我们测量了一系列对象的变量 $x$，并认为它们来自两个组，但不知道组标签。我们首先用未观测到的（潜在的）组标签对数据进行#emph[增广];#footnote[增加一个未被测量的变量，称为隐藏变量或#strong[潜在变量];。];，将其记为 $U$。


我们感兴趣的是求出 $U$ 的值以及各组潜在分布的未知参数 $theta$。我们将使用第 2 章介绍的最大似然方法来估计能使数据 $x$ 最有可能出现的参数。我们可以把概率密度写成


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
p ( x \, u thin \| thin theta ) = p ( x thin \| thin u \, theta ) thin p ( u thin \| thin theta ) .
$, text(size: 9pt)[(4.2)])]



==== 正态分布的混合


例如，我们可以把之前由两个正态分布构成的混合模型（式 4.1）加以推广，允许混合比例不相等，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f ( x ) = lambda phi.alt_1 ( x ) + ( 1 - lambda ) phi.alt_2 ( x ) \,
$, text(size: 9pt)[(4.3)])]



其中 $lambda in [ 0 \, 1 ]$。与上文类似，$phi.alt_k$ 分别是正态分布 $N ( mu_k \, sigma_k^2 )$（对应 $k = 1$ 和 $k = 2$）的密度。于是，参数向量 $theta$ 是一个五元组，包含两个均值、两个标准差以及混合参数 $lambda$。换句话说，$theta = ( mu_1 \, mu_2 \, sigma_1 \, sigma_2 \, lambda )$。下面是一个按此类模型生成的数据示例。标签用 $u$ 表示。


```r
mus = c(-0.5, 1.5)
lambda = 0.5
u = sample(2, size = 100, replace = TRUE, prob = c(lambda, 1-lambda))
x = rnorm(length(u), mean = mus[u])
dux = tibble(u, x)
head(dux)
```


```
# A tibble: 6 × 2
      u       x
  <int>   <dbl>
1     1 -0.0153
2     1 -0.176 
3     2  2.70  
4     2  2.16  
5     1  0.566 
6     2  0.859 
```


如果我们知道标签 $u$，就可以对每个组分别使用最大似然估计（MLE）来估计参数。总似然为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
p ( x \, u thin \| thin theta ) = (product_({ i : thin u_i = 1 }) phi.alt_1 ( x_i )) times (product_({ i : thin u_i = 2 }) phi.alt_2 ( x_i )) .
$, text(size: 9pt)[(4.4)])]



其最大化可以拆分为三个独立的部分：通过最大化式 4.4 右边第一个括号内的表达式来求 $mu_1$ 和 $sigma_1$，通过最大化第二个来求 $mu_2$ 和 $sigma_2$，而 $lambda$ 则由标签的经验频率得到：


```r
group_by(dux, u) |> summarize(mu = mean(x), sigma = sd(x))
```


```
# A tibble: 2 × 3
      u     mu sigma
  <int>  <dbl> <dbl>
1     1 -0.671  1.01
2     2  1.62   1.05
```


```r
table(dux$u) / nrow(dux)
```


```

   1    2 
0.49 0.51 
```


#callout("warning", [问题 4.6])[
假设我们已知混合比例 $lambda = 1 / 2$，但不知道 $u_i$，此时密度为 $1 / 2 phi.alt_1 ( x ) + 1 / 2 phi.alt_2 ( x )$。请尝试写出（对数）似然。是什么阻碍了我们在这里显式地求出最大似然估计？

]


#callout("note", [解答])[
关于有限个正态分布混合的似然的计算，可参见例如 #raw("Shalizi ( 2017 )"); 中《混合模型》一章。“如果我们试图估计这个混合模型，那么我们实际上是在做加权最大似然，权重由后验标签概率给出。需要再次强调的是，这些权重又依赖于我们正试图估计的参数，因此似乎陷入了一个恶性循环。”

]


在许多情况下，我们既不知道 $u$ 标签，也不知道混合比例。我们能做的是先对标签做一个初始猜测并假装已知，然后像上面那样估计参数，接着进入一个迭代循环：每一步都更新我们对标签和参数的当前最优猜测，直到估计值不再发生实质性变化（即看似已经收敛），且似然达到最优。


实际上，我们可以做得更精细一些：把每个观测的“硬”标签 $u$（它要么属于第 1 组，要么属于第 2 组）替换为加起来等于 1 的归属权重。混合模型 4.3 提示我们将


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
w ( x \, 1 ) = frac(lambda phi.alt_1 ( x ), lambda phi.alt_1 ( x ) + ( 1 - lambda ) phi.alt_2 ( x ))
$, text(size: 9pt)[(4.5)])]



解释为取值为 $x$ 的观测由第一个混合成分生成的概率，$w ( x \, 2 ) = 1 - w ( x \, 1 )$ 则类似地对应第二个成分。换言之，$lambda$ 是一个尚未观测到的观测来自混合成分 1 的先验概率，而 $w ( x \, 1 )$ 则是在观测到其取值 $x$ 之后相应的后验概率。由此可以得出如下迭代算法：


#strong[E 步];：假设 $theta$（即各均值、标准差和 $lambda$）已知，计算归属权重 4.5。


#strong[M 步];：给定每个观测的归属权重 $x_i$，求出 $theta$ 的一个新的、改进的最大似然估计。


迭代直至 $theta$ 和似然收敛。此时，请查看练习 4.1，其中给出了带代码的完整演示。事实上，这一算法远比我们这里的特定应用示例更具一般性。#raw("( Bishop 2006 )"); 给出了一篇非常易读的阐述，以下是其中的一些要点：


我们的目标是最大化一个概率模型的边际似然，该模型涉及一个观测变量 $x$、一个未观测变量 $u$ 以及某个参数 $theta$。在我们这个简单的例子中，$u$ 是一个只有两种可能取值的分类变量，而 $x$ 是一个实数。一般而言，$x$ 和 $u$ 都可以是由多个个体变量组成的元组（即可以是多元的），且变量类型不限。边际似然是通过对 $u$ 的所有可能取值取期望（即加权平均）来计算的：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
L_(upright("marg")) ( theta \; x ) = integral_U p ( x \, u thin \| thin theta ) thin upright("d") U .
$, text(size: 9pt)[(4.6)])]



在我们的具体例子中，这一积分相当于（在概率意义上）对所有可能的归属配置求平均，也就是考虑归属权重后的加权和，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
L_(upright("marg")) ( theta \; x ) = product_(i = 1)^n sum_(u = 1)^2 p ( x_i \, u thin \| thin theta ) thin w ( x_i \, u thin \| thin theta ) .
$, text(size: 9pt)[(4.7)])]



直接最大化这个量是难以做到的。


在给定数据和当前参数估计 $theta_t$ 的条件下，我们能够把握的是潜变量的条件分布 $p ( u thin \| thin x \, theta_t )$。我们可以利用它来求完全数据对数似然 $log p ( x \, u thin \| thin theta )$ 在某个一般参数值 $theta$ 处取值的期望。这个期望通常记作


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
Q ( theta \, theta_t ) = integral_U log p ( x \, u thin \| thin theta ) thin p ( u thin \| thin x \, theta_t ) thin upright("d") U .
$, text(size: 9pt)[(4.8)])]



在 M 步中，我们通过最大化这个函数来确定修正后的参数估计 $theta_(t + 1)$：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
theta_(t + 1) = arg max_theta thin Q ( theta \, theta_t ) .
$, text(size: 9pt)[(4.9)])]



E 步则是计算 $p ( u thin \| thin x \, theta_t )$，它是 $Q$ 的核心要素。


这两步（E 步和 M 步）不断迭代，直到改进量变得很小；这在数值上表明我们已经接近似然函数的平坦区域，达到了一个最大值。迭代的轨迹（但愿不是最终到达的点）会依赖于起点。这就像登山远足：可以从不同的地点出发，走不同的路线，但只要山顶只有一个而不是多个，最终总会到达峰顶。因此，作为预防措施，好的做法是从不同的起点重复这一过程若干次，确保每次都得到相同的结果。


#callout("warning", [问题 4.7])[
有多个 R 包提供了 EM 算法的实现，包括 #strong[#link("https://cran.r-project.org/web/packages/mclust/")[mclust];];、#strong[#link("https://cran.r-project.org/web/packages/EMcluster/")[EMcluster];]; 和 #strong[#link("https://cran.r-project.org/web/packages/EMMIXskew/")[EMMIXskew];];。请选择其中一个，用不同的初始值多次运行其 EM 函数。然后使用 #strong[#link("https://cran.r-project.org/web/packages/mixtools/")[mixtools];]; 包中的 #raw("normalmixEM"); 函数来比较各次运行的输出。

]


#callout("note", [解答])[
这里我们展示 #strong[#link("https://cran.r-project.org/web/packages/mixtools/")[mixtools];]; 的输出结果。


```r
library("mixtools")
y = c(rnorm(100, mean = -0.2, sd = 0.5),
      rnorm( 50, mean =  0.5, sd =   1))
gm = normalmixEM(y, k = 2,
                    lambda = c(0.5, 0.5),
                    mu = c(-0.01, 0.01),
                    sigma = c(3, 3))
```


```
number of iterations= 201 
```


```r
with(gm, c(lambda, mu, sigma, loglik))
```


```
[1]    0.870    0.130   -0.238    1.473    0.510    0.697 -159.766
```

]


EM 算法给我们带来了许多有益的启示：


+ 我们看到了第一个#emph[软];平均的例子：我们并不判定某个观测属于这一组还是那一组，而是利用归属概率作为权重，让它同时参与多个组，从而得到更细致的估计 #raw("( Slonim et al. 2005 )");。
+ 它向我们展示了如何通过在求解较简单的问题之间交替进行，来攻克未知量过多的难题。
+ 我们能够处理一个含有隐变量的数据生成模型，并仍然估计出它的参数。而且即使不明确给出隐变量的取值，我们也能做到这一点：在式 4.8 的期望（E）步中，我们对隐变量取了（加权）平均，这一平均由归属概率来体现。这一基本思想威力巨大，是机器学习中许多更高级算法的出发点 #raw("( Bishop 2006 )");。
+ 它还可以推广到更一般的模型平均情形 #raw("( Hoeting et al. 1999 )");。当我们不确定哪个模型适用于我们的数据时，同时考虑多个模型有时是有益的。我们可以把它们组合成一个加权模型，权重由各模型的似然给出。


=== 4.2.3　零膨胀数据的模型


生态学和分子数据通常以计数的形式出现。例如，这可能是若干物种在若干地点各自出现的个体数量。这类数据往往可以看作两种情形的混合：如果某物种不存在，计数必然为零；但#emph[如果];该物种存在，我们观察到的个体数量则会按某种随机抽样分布而变化，且该分布也可能包含零。我们将其建模为一个混合模型：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f_(upright("zi")) ( x ) = lambda thin delta ( x ) + ( 1 - lambda ) thin f_(upright("count")) ( x ) \,
$, text(size: 9pt)[(4.10)])]



其中 $delta$ 是狄拉克 δ 函数，表示全部概率质量集中在 0 处的概率分布。来自第一个混合成分的零被称为“结构性零”：在我们的例子中，它们的出现是因为某些物种并不栖息于某些生境。第二个成分 $f_(upright("count"))$ 也可能包含零和其他小数值，这仅仅是随机抽样的结果。R 包 #strong[#link("https://cran.r-project.org/web/packages/pscl/")[pscl];]; #raw("( Zeileis et al. 2008 )"); 和 #strong[#link("https://cran.r-project.org/web/packages/zicounts/")[zicounts];]; 提供了许多处理#strong[零膨胀];计数的示例和函数。


==== 示例：ChIP-Seq 数据


我们来看 ChIP-Seq 数据的例子。这类数据是通过染色质免疫沉淀（ChIP）获得的 DNA 片段序列。该技术能够对转录因子、核小体、组蛋白修饰、染色质重塑酶、分子伴侣、聚合酶及其他蛋白质在基因组 DNA 上的位置进行定位作图。它是 DNA 元件百科全书（ENCODE）计划所使用的主要技术。这里我们使用来自 #strong[#link("https://bioconductor.org/packages/mosaicsExample/")[mosaicsExample];]; 包的一个例子 #raw("( Kuan et al. 2011 )");，其中展示的数据来自对 GM12878 细胞系施加 STAT1 蛋白抗体和 H3K4me3 组蛋白修饰抗体的 ChIP-Seq 实验，测量的是 22 号染色体。这里我们不展示构建 #raw("binTFBS"); 对象的代码；相关代码见本章的源代码文件，其做法遵循 #strong[#link("https://bioconductor.org/packages/mosaics/")[mosaics];]; 包的 vignette。


```r
binTFBS
```


```
Summary: bin-level data (class: BinData)
----------------------------------------
- # of chromosomes in the data: 1
- total effective tag counts: 462479
  (sum of ChIP tag counts of all bins)
- control sample is incorporated
- mappability score is NOT incorporated
- GC content score is NOT incorporated
- uni-reads are assumed
----------------------------------------
```


基于该对象，我们可以绘制每个区间的计数的直方图。


```r
bincts = print(binTFBS)
ggplot(bincts, aes(x = tagCount)) +
  geom_histogram(binwidth = 1, fill = "forestgreen")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-chipseqzeros-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.8　在某个 ChIP-Seq 数据集中，沿 22 号染色体以 200 个核苷酸的窗口统计得到的结合位点数量。]]
]


从图 4.8 中可以看到存在大量的零，不过仅凭这张图，我们并不能立刻判断零的数量是否真的异乎寻常——考虑到其他小数值出现的频率（$1 \, 2 \, . . .$）。


#callout("warning", [问题 4.8])[
+ 以 10 为底的对数刻度重新绘制计数的直方图， $y$ 轴采用该刻度。
+ 估计 $pi_0$ ，即计数为零的分箱所占的比例。

]


#callout("note", [解答])[
```r
ggplot(bincts, aes(x = tagCount)) + scale_y_log10() +
   geom_histogram(binwidth = 1, fill = "forestgreen")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-ChipseqHistlogY-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.9　与图 4.8 相同，但在 $y$ 轴上使用以 10 为底的对数刻度。与 1、2、……相比，零所占的比例似乎偏高。]]
]

]


=== 4.2.4　两个以上的成分


到目前为止，我们讨论的都是由两个成分构成的混合。我们可以把上述描述推广到成分多于两个的情形。例如，在称量从脱氧核糖核苷酸单磷酸混合物中得到的 N=7,000 个核苷酸时（每种类型的重量各不相同，测量的标准差均为 sd=3），我们可能会观察到由以下代码生成的直方图（如图 4.10 所示）。


```r
masses = c(A =  331, C =  307, G =  347, T =  322)
probs  = c(A = 0.12, C = 0.38, G = 0.36, T = 0.14)
N  = 7000
sd = 3
nuclt   = sample(length(probs), N, replace = TRUE, prob = probs)
quadwts = rnorm(length(nuclt),
                mean = masses[nuclt],
                sd   = sd)
ggplot(tibble(quadwts = quadwts), aes(x = quadwts)) +
  geom_histogram(bins = 100, fill = "purple")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-nucleotideweights-1-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.10　对 7,000 次核苷酸质量测量的模拟。]]
]


#callout("warning", [问题 4.9])[
用 $N = 1000$ 个核苷酸测量值重复这个模拟实验。你在直方图中注意到了什么？

]


#callout("warning", [问题 4.10])[
当 $N = 7000$ 但标准差为 10 时会发生什么？

]


#callout("warning", [问题 4.11])[
为图 4.10 中模拟的分布绘制理论密度曲线。

]


在这个例子中，由于我们拥有足够多的测量值且精度足够高，因此能够区分四种核苷酸，并对图 4.10 所示的分布进行分解。如果数据更少和/或测量噪声更大，四个峰以及分布的各个成分可能就不那么清晰了。


== 4.3　经验分布与非参数自助法


在本节中，我们将考虑混合模型的一种极端情形：把由 $n$ 个数据点组成的样本建模为 $n$ 个点质量的混合。这里几乎可以使用任何数据集；为了具体起见，我们使用达尔文的 #emph[Zea Mays];（玉米）数据#footnote[这些数据由达尔文收集，他请其表兄 Francis Galton 对数据进行分析。R.A. Fisher 后来用配对 t 检验重新分析了同一数据#raw("( Bulmer 2003 )");。我们将在第 13 章再回到这个例子。];，其中他比较了 15 对玉米植株的高度（15 株自交植株与 15 株杂交植株）。这些数据可在 #strong[#link("https://cran.r-project.org/web/packages/HistData/")[HistData];]; 包中获取，我们绘制这 15 个高度差值的分布：


```r
library("HistData")
ZeaMays$diff
```


```
 [1]  6.125 -8.375  1.000  2.000  0.750  2.875  3.500  5.125  1.750  3.625
[11]  7.000  3.000  9.375  7.500 -6.000
```


```r
ggplot(ZeaMays, aes(x = diff, ymax = 1/15, ymin = 0)) +
  geom_linerange(linewidth = 1, col = "forestgreen") + ylim(0, 0.1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-ecdfZea-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.11　观测到的样本可以看作是位于各个取值处的点质量的混合（真正的点质量应是完全没有宽度的竖条）。]]
]


在 3.6.7 节中我们看到，样本量为 $n$ 的经验累积分布函数（ECDF）为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(F)_n ( x ) = 1 / n sum_(i = 1)^n bb(1)_(x lt.eq x_i) \,
$, text(size: 9pt)[(4.11)])]



并且我们在图 3.24 中见过 ECDF 图。我们也可以把样本的#emph[密度];写成


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
hat(f)_n ( x ) = 1 / n sum_(i = 1)^n delta_(x_i) ( x )
$, text(size: 9pt)[(4.12)])]



一般而言，概率分布的密度是分布函数的导数（如果存在的话）。我们在这里应用了这一原理：由式 4.11 定义的分布，其密度就是式 4.12。之所以可以这样做，是因为可以把函数 $delta_a$ 看作阶梯函数 $bb(1)_(x lt.eq a)$ 的“导数”：它在几乎处处完全平坦，只在发生跳跃的那一点 $a$ 处取值为“无穷大”。式 4.12 表明，我们的数据样本可以看作在观测值 $x_1 \, x_2 \, . . . \, x_n$ 处的 $n$ 个#strong[点质量];的混合，如图 4.11 所示。


#aside-note[要让这一切在数学上严格成立，需要一点超出标准微积分范围的高级数学知识，不过这超出了本书讨论的范围。]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/BootstrapPrincipleNew.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.12　统计量 $tau$ 的值是从由某个潜在分布 $F$ 生成的数据（灰色矩阵）中估计出来的。来自 $F$ 的不同样本会产生不同的数据，从而得到不同的估计值 $hat(tau)$：这称为#strong[抽样变异性];。所有 $hat(tau)$ 的分布就是#strong[抽样分布];。]]
]


样本的统计量，比如均值、最小值或中位数，现在都可以写成 ECDF 的函数，例如 $macron(x) = integral delta_(x_i) ( x ) thin upright("d") x$。再举一例，若 $n$ 是奇数，则中位数为 $x_(( frac(n + 1, 2) ))$，即排好序的列表正中间的那个值。


统计量 $hat(tau)$ 的真实#strong[抽样分布];往往难以得知，因为它需要许多不同的数据样本来计算该统计量；如图 4.12 所示。


#strong[自助法];（bootstrap）的原理是：通过从由原始样本构建的经验分布中抽取新样本，来近似 $hat(tau)$ 的真实抽样分布（图 4.13）。我们#emph[复用];数据（把它看作 $delta$ 的混合分布），通过抽样创建新的“数据集”，并考察在这些数据集上计算的统计量 $hat(tau)^(*)$ 的抽样分布。这就是#strong[非参数自助法];重抽样方法，完整参考文献见 #raw("Efron and Tibshirani ( 1994 )");。这是一种非常通用而强大的方法，基本上可以应用于任何统计量，无论其多么复杂。我们将在第 5 章中看到该方法的应用实例，尤其是在聚类方面。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/BootstrapPrinciple2New.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.13　自助法通过不从潜在的真实分布 $F$ 抽样（如图 4.12 那样），而是从经验分布函数 $hat(F)_n$ 抽样，来模拟抽样变异性。]]
]


利用这些思想，我们来尝试估计图 4.11 中看到的玉米（Zea Mays）差值的中位数的抽样分布。我们采用与前几节类似的模拟方法：从这 15 个值中抽取 $B = 1000$ 个样本量为 15 的样本（每个值都是这个 15 分量混合分布中的一个分量）。然后计算这 1000 个样本（每个含 15 个值）各自的中位数，并考察它们的分布：这就是中位数的自助法抽样分布。


```r
B = 1000
meds = replicate(B, {
  i = sample(15, 15, replace = TRUE)
  median(ZeaMays$diff[i])
})
ggplot(tibble(medians = meds), aes(x = medians)) +
  geom_histogram(bins = 30, fill = "purple")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-bootmedian-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.14　玉米高度差值中位数的自助法抽样分布。]]
]


#callout("warning", [问题 4.12])[
基于这些模拟结果估计中位数的 99% 置信区间。观察该区间与 0 的重叠情况，你能得出什么结论？

]


#callout("warning", [问题 4.13])[
使用 #strong[#link("https://cran.r-project.org/web/packages/bootstrap/")[bootstrap];]; 包，用函数 #raw("bootstrap"); 对 #raw("median"); 和 #raw("mean"); 重新进行同样的分析。你注意到均值的抽样分布与中位数的抽样分布之间有哪些差异？

]


#callout("note", [解答])[
```r
library("bootstrap")
bootstrap(ZeaMays$diff, B, mean)
bootstrap(ZeaMays$diff, B, median)
```

]


==== 为什么用非参数方法？


在理论统计学中，非参数方法是指自由度或未知参数的数目为无穷多的方法。


在实践中，我们并不真的等到无穷；当参数的数目达到甚至超过可用数据量时，我们就称该方法为非参数方法。自助法使用了一个含 $n$ 个成分的混合模型，因此当样本量为 $n$ 时，它就符合非参数方法的定义。


#aside-note[尽管名为“非参数”，这类方法并非不使用参数的方法：所有统计方法都要估计未知的量。]


#callout("warning", [问题 4.14])[
如果样本由 $n = 3$ 个不同的值组成，那么可能有多少种不同的自助法重抽样？再用 $n = 15$ 回答同样的问题。

]


#callout("note", [解答])[
所有自助法重抽样组成的集合，等价于所有各分量之和为 $n$ 的 $n$ 维整数向量组成的集合。用 $upright(bold(k)) = ( k_1 \, k_2 \, . . . \, k_n )$ 表示观测值 $x_1 \, x_2 \, . . . \, x_n$ 在一个自助法样本中出现的次数。我们可以把每个 $k_i$ 看作一个盒子（就像多项分布中那样），共有 $n$ 个盒子，用来放入 $n$ 个球。我们可以通过计算把 $n$ 个球分入各个盒子的方式数来统计配置的数目，也就是写下 $n$ 个 #raw("o");（代表球），并在它们之间写下 $n - 1$ 个分隔符 #raw("|");。于是共有 $2 n - 1$ 个位置需要填充，每个位置必须选择 #raw("o");（一个球）或 #raw("|");（一个分隔符）。对于 $n = 3$，一种可能的摆放是 #raw("oo||o");，它对应于 $upright(bold(k)) = ( 2 \, 0 \, 1 )$。一般地，这个数目为 $binom(2 n - 1, n - 1)$，因此 $n = 3$ 和 $15$ 对应的答案分别为：


```r
c(N3 = choose(5, 3), N15 = choose(29, 15))
```


```
      N3      N15 
      10 77558760 
```

]


#callout("warning", [问题 4.15])[
使用 #strong[#link("https://cran.r-project.org/web/packages/bootstrap/")[bootstrap];]; 包中实现的自助法时，可能出现的两类错误是什么？可以修改哪个参数来改善其中一类错误？

]


#callout("note", [解答])[
通过对数据子集进行随机重抽样的蒙特卡洛模拟，可以近似穷举自助法#raw("( Diaconis and Holmes 1994 )");。增大 #raw("bootstrap"); 函数中 #raw("nboot"); 参数的取值可以减小蒙特卡洛误差，但即便如此，穷举自助法仍然不是精确的：我们使用的仍是近似的分布函数，即数据的分布函数，而非真实的分布。如果样本量较小，或者原始样本有偏，那么无论把 #raw("nboot"); 设得多大，近似效果仍可能相当差。

]


== 4.4　无限混合


有时，即使我们并不打算给每个观测分配一个标签——换句话说，即使我们允许“标签”的数量与观测数量一样多——混合模型仍然很有用。如果混合成分的数量等于（或大于）观测的数量，我们就称之为#strong[无限混合];。下面来看几个例子。


=== 4.4.1　正态分布的无限混合


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/LaplacePortrait_web.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.15　Laplace 早已知道，概率密度 $f_X ( y ) = frac(1, 2 phi.alt) exp (- frac(\| y - theta \|, phi.alt)) \, #h(2em) phi.alt > 0$ 以中位数作为其位置参数 $theta$，以中位数绝对偏差（MAD）作为其尺度参数 $phi.alt$。]]
]


考虑以下两层数据生成机制：


#strong[第一层]; 从指数分布中生成一个由 #raw("W"); 组成的样本。


```r
w = rexp(10000, rate = 1)
```


#strong[第二层]; 这些 $w$ 作为均值为 $mu$ 的正态变量的方差，用 #raw("rnorm"); 生成。


```r
mu  = 0.3
lps = rnorm(length(w), mean = mu, sd = sqrt(w))
ggplot(data.frame(lps), aes(x = lps)) +
  geom_histogram(fill = "purple", binwidth = 0.1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-Laplacedistribution-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.16　从拉普拉斯分布中抽取的数据。]]
]


事实证明，这是一个相当有用的分布。它的性质已被充分理解，并以拉普拉斯（Laplace）命名——拉普拉斯证明了中位数是其位置参数 $theta$ 的良好估计量，而中位数绝对偏差则可用于估计其尺度参数 $phi.alt$。从图 4.15 图注中的公式可以看到，$L_1$ 距离（差值的绝对值）在拉普拉斯密度中所处的地位，与 $L_2$（差值的平方）在正态密度中的地位类似。


反过来，在贝叶斯回归#footnote[如果你对此不熟悉也不必担心，这种情况下直接跳过这句话即可。];中，若以拉普拉斯分布作为系数的先验，就相当于施加 $L_1$ 惩罚，称为 #emph[lasso]; #raw("( Tibshirani 1996 )");；而以正态分布作为先验则会得到 $L_2$ 惩罚，称为岭回归。


#callout("warning", [问题 4.16])[
试将一个服从对称拉普拉斯分布的随机变量写成正态随机变量与指数随机变量的函数。

]


#callout("note", [解答])[
我们可以把方差生成为指数变量 $W$ 的分层模型写作：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
X = sqrt(W) dot.op Z \, #h(2em) W tilde.op E x p ( 1 ) \, #h(2em) Z tilde.op N ( 0 \, 1 ) .
$, text(size: 9pt)[(4.13)])]


]


==== 非对称拉普拉斯


在拉普拉斯分布中，各正态成分的方差依赖于 $W$，而均值不受影响。一个有用的扩展是再引入另一个参数 $theta$，用于控制各成分的位置或中心。我们从 $W$ 为指数变量的分层模型生成数据 #raw("alps");；图 4.17 所示的输出是正态 $N ( theta + w mu \, sigma w )$ 随机数的直方图，其中 $w$ 本身是从均值为 $1$ 的指数分布中随机生成的，如代码所示：


```r
mu = 0.3; sigma = 0.4; theta = -1
w  = rexp(10000, 1)
alps = rnorm(length(w), theta + mu * w, sigma * sqrt(w))
ggplot(tibble(alps), aes(x = alps)) +
  geom_histogram(fill = "purple", binwidth = 0.1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-ALaplacedistribution-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.17　由非对称拉普拉斯分布生成的数据的直方图——它是众多均值与方差相互依赖的正态分布的一个尺度混合。我们记作 $X tilde.op A L ( theta \, mu \, sigma )$。]]
]


这类分层混合分布中，数据的每个实例都有自己的均值和方差，它们在许多生物学场景中都是有用的模型。图 4.18 展示了一些例子。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch04/LaplaceMixturePromoterLengths.png", height: 6cm),
    image("../figures/ch04/tcellhist.png", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.18　#raw("Kristiansson et al. ( 2009 )"); 所研究的酿酒酵母（Saccharomyces cerevisiae）中长度短于 2000bp 的启动子。]]
]


#callout("warning", [问题 4.17])[
观察微阵列基因表达值的对数比值，会得到如图 4.18 右侧所示的分布。如何解释数据具有这种形式的直方图？

]


Laplace 分布就是一个例子，它说明考察数据的生成过程可以揭示方差与均值之间的联系。非对称 Laplace 分布 $A L ( theta \, mu \, sigma )$ 的期望值和方差为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
E ( X ) = theta + mu quad quad upright("且") quad quad upright("var") ( X ) = sigma^2 + mu^2 .
$, text(size: 9pt)[(4.14)])]



注意，方差依赖于均值，除非 $mu = 0$（即对称 Laplace 分布的情形）。这正是该分布有用的特性所在。均值—方差依赖关系在物理测量中非常常见，无论是微阵列荧光强度、质谱仪的峰高，还是高通量测序的读段计数，我们将在下一节中看到这一点。


=== 4.4.2　泊松变量的无穷混合。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/three-worlds_web.jpg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.19　如何数出湖里有多少条鱼？MC Escher。]]
]


在为真实世界的计数数据建模时，通常也需要类似的二级分层模型。在较低层次上，简单的泊松分布和二项分布充当基本构件，但它们的参数可能依赖于某种潜在的（隐含的）过程。例如在生态学中，我们可能关注某一地区所有湖泊中鱼类物种的变化情况。我们对每个湖泊中的鱼类物种进行抽样，以估计其真实丰度，这可以用泊松分布来建模。但真实丰度会因湖泊而异。如果我们想弄清楚，比如说，气候或海拔的变化是否起了作用，就需要把这类系统性效应与湖泊之间的随机变异区分开来。不同的泊松速率参数 $lambda$ 可以被建模为来自某个速率的分布。这样的分层模型还使我们能够在层次结构中添加更多环节，例如我们可以关注许多不同类型的鱼，分别对海拔和其他环境因素建模，等等。


适合用泊松变量的混合模型来刻画的抽样方案还包括高通量测序的应用，例如 RNA-Seq（我们将在第 8 章详细介绍），以及微生物生态学中使用的 16S rRNA-Seq 数据。


=== 4.4.3　Gamma 分布：两个参数（形状参数和尺度参数）


现在我们来认识一种之前从未见过的新分布。伽马分布是（单参数）指数分布的扩展，但它有两个参数，因此更加灵活。它常常可以作为分层模型上层的构建模块。伽马分布取正值且是连续分布。指数分布的密度在零处达到最大值，然后随着取值趋于无穷而单调递减至 0，而伽马分布的密度则在某个有限值处达到最大。下面我们通过模拟示例来探索它。图 4.20 中的直方图由以下几行代码生成：


```r
ggplot(tibble(x = rgamma(10000, shape = 2, rate = 1/3)),
   aes(x = x)) + geom_histogram(bins = 100, fill= "purple")
ggplot(tibble(x = rgamma(10000, shape = 10, rate = 3/2)),
   aes(x = x)) + geom_histogram(bins = 100, fill= "purple")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch04/fig-gammahist1-1.png", width: 100%),
    image("../figures/ch04/fig-gammahist1-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.20　伽马分布随机样本的直方图。伽马分布是一种灵活的双参数分布：#link("http://en.wikipedia.org/wiki/Gamma_distribution")[参见维基百科];。]]
]


==== 伽马–泊松混合：一个分层模型


+ 生成一组参数：从 gamma 分布中抽取 $lambda_1 \, lambda_2 \, . . .$。
+ 用这些值生成一组 Poisson($lambda_i$) 随机变量，每个 $lambda_1$ 对应一个。


```r
lambda = rgamma(10000, shape = 10, rate = 3/2)
gp = rpois(length(lambda), lambda = lambda)
ggplot(tibble(x = gp), aes(x = x)) +
  geom_histogram(bins = 100, fill= "purple")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-generatepoissongamma-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.21　通过 gamma-Poisson 分层模型生成的 #raw("gp"); 的直方图。]]
]


由此得到的值称为来自伽马–泊松混合。图 4.21 展示了 #raw("gp"); 的直方图。


#callout("warning", [问题 4.18])[
+ 由这种 gamma–Poisson 混合模型生成的值是连续的还是离散的？
+ 这种分布的另一个名称是什么？提示：尝试使用 goodfit 函数来自 #link("https://cran.r-project.org/web/packages/vcd/")[vcd]; 包。

]


#callout("note", [解答])[
```r
library("vcd")
ofit = goodfit(gp, "nbinomial")
plot(ofit, xlab = "")
ofit$par
```


```
$size
[1] 10.09542

$prob
[1] 0.6028334
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-goofy-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.22　拟合优度图。#strong[rootogram（根图）];用红点表示 gamma-泊松分布（又称负二项分布）的理论概率，用矩形条的高度表示观测频率的平方根。所有矩形条都终止于接近水平轴的位置，这表明与负二项分布拟合良好。]]
]

]


在 R 中以及其他一些场合，gamma-泊松分布以#strong[负二项分布];这个别名出现。这两个名称是同义词；第二个名称源于这样一个事实：式 4.15 与二项分布的概率在形式上有某些相似之处。第一个名称——gamma-泊松分布——更能体现其生成机制，因此本书其余部分将使用这一名称。它是一个离散分布，也就是说它只在自然数上取值（与之相对，gamma 分布覆盖整个正实数轴）。它的概率分布为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("P") ( K = k ) = vec(k + a - 1, k) thin p^a thin ( 1 - p )^k \,
$, text(size: 9pt)[(4.15)])]



它依赖于两个参数 $a in bb(R)^(+)$ 和 $p in [ 0 \, 1 ]$。等价地，这两个参数也可以用均值 $mu = p a \/ ( 1 - p )$ 和一个称为#strong[离散度];（dispersion）的参数 $alpha = 1 \/ a$ 来表示。该分布的方差依赖于这些参数，为 $mu + alpha mu^2$。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-mixtures-dgammapois-1.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.23　生成 gamma-泊松分布的分层模型的可视化。上面板显示均值为 50（黑色竖线）、方差为 30 的 gamma 分布的密度。假设在某一次特定的实验重复中，实现的值为 60，这就是我们的潜变量。可观测的结果服从以该值为速率参数的泊松分布，如中间面板所示。在某一次特定的实验中，结果可能是 55，用绿色虚线标出。总体而言，如果我们多次重复这两个相继的随机过程，结果将如下面板所示那样分布——即 gamma-泊松分布。]]
]


#callout("warning", [问题 4.19])[
如果你对解析推导比示例模拟更感兴趣，可以尝试写出 gamma-泊松概率分布的数学推导过程。

]


#callout("note", [解答])[
回顾一下，最终的分布是一个两步过程的结果：


+ 从密度函数 $upright("gamma") ( a \, b )$ 中生成一个服从该分布的数，记作 $x$ ，其密度为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f_Gamma ( x \, a \, b ) = frac(b^a, Gamma ( a )) thin x^(a - 1) thin e^(- b x) \,
$, text(size: 9pt)[(4.16)])]



其中 $Gamma$ 是所谓的 $Gamma$ 函数，$Gamma ( a ) = integral_0^oo x^(a - 1) thin e^(- x) thin upright("d") x$（尽管存在这种偶然的联系，但不要把它与 gamma 分布混淆）。


+ 从速率为 $k$ 的泊松分布中生成一个数 $x$ 。其概率分布为


$
f_(upright("Pois")) ( k \, lambda = x ) = frac(x^k e^(- x), k !)
$



如果 $x$ 只取有限个值，我们只需对所有可能的情形求和即可求解，每一项按 $f_Gamma$ 给出的概率加权。但 $x$ 是连续的，所以我们必须把求和写成积分，而不是离散求和。我们把 $K$ 的分布称为边际分布。其概率质量函数为


$
P ( K = k ) & =  integral_(x = 0)^oo thin f_(upright("Pois")) ( k \, lambda = x ) #h(0em) f_Gamma ( x \, a \, b ) #h(0em) d x\

 & =  integral_(x = 0)^oo frac(x^k e^(- x), k !) #h(0em) frac(b^a, Gamma ( a )) x^(a - 1) e^(- b x) #h(0em) d x
$



合并同类项，并将与 $x$ 无关的项移到积分之外


$
P ( K = k ) = frac(b^a, Gamma ( a ) thin k !) integral_(x = 0)^oo x^(k + a - 1) e^(- ( b + 1 ) x) d x
$



因为我们知道 gamma 密度求和为一：$integral_0^oo x^(k + a - 1) e^(- ( b + 1 ) x) d x = frac(Gamma ( k + a ), ( b + 1 )^(k + a))$


$
P ( K = k ) & =  frac(Gamma ( k + a ), Gamma ( a ) Gamma ( k + 1 )) frac(b^a, ( b + 1 )^a ( b + 1 )^k) = binom(k + a - 1, k) (frac(b, b + 1))^a (1 - frac(b, b + 1))^k
$



其中最后一行我们用到了 $Gamma ( v + 1 ) = v !$。这与式 (4.15) 相同，即尺寸参数为 $a$、概率参数为 $p = frac(b, b + 1)$ 的伽马–泊松分布。

]


=== 4.4.4　方差稳定化变换


在分析实验数据时，我们需要控制的一个关键问题是：对同一个潜在真实值的重复测量（即重复样本）之间存在多大的变异。这将决定我们能否看到、以及能以多好的效果看到真实存在的差异，即不同条件之间的差异。通过本章所研究的这类层次模型产生的数据，往往具有非常异质的方差，这可能是一个挑战。我们将看到在这种情况下，#strong[方差稳定化变换];#raw("( Anscombe 1948 )");能提供怎样的帮助。先来看一组速率从 10 到 100 的泊松变量：


#aside-note[注意我们是如何构建数据框（更准确地说，是 #emph[tibble];）#raw("simdat"); 的：#raw("lapply"); 循环的输出是一个由 #emph[tibble]; 组成的列表，每个 #raw("lam"); 值对应一个。通过管道操作符 #raw("|>");，我们将其传给函数 #raw("bind_rows");（来自 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包）。其结果是一个数据框，其中所有列表元素被整齐地上下堆叠在一起。]


```r
simdat = lapply(seq(10, 100, by = 10), function(lam)
    tibble(n = rpois(200, lambda = lam),
           `sqrt(n)` = sqrt(n),
       lambda = lam)) |>
  bind_rows() |>
  tidyr::pivot_longer(cols = !lambda)
ggplot(simdat, aes(x = factor(lambda), y = value)) + xlab(expression(lambda)) +
  geom_violin() + facet_grid(rows = vars(name), scales = "free")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-seriesofpoisson-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.24　泊松分布的测量数据，对应均值 #raw("lambda"); 的八种不同取值。上图中 $y$ 轴与数据成正比；下图中则采用平方根刻度。请注意分布宽度在第一种情况下如何变化，而在第二种情况下变化较小。]]
]


图 4.24 上图中所展示的数据就是所谓的#strong[异方差性];（heteroscedasticity）的一个例子：我们数据的标准差（等价地，方差）在数据空间的不同区域各不相同。具体来说，它沿着 $x$ 轴随均值增大而增大。对于泊松分布，我们确实知道标准差等于均值的平方根；而对于其他类型的数据，则可能存在其他形式的依赖关系。如果我们想应用后续的分析技术（例如回归或统计检验），而这些技术建立在方差相同的假设之上，那么异方差性就可能成为一个问题。在图 4.24 中，每个 lambda 取值对应的重复数相当多，但在实际中情况并非总是如此。此外，数据通常不会像我们的模拟那样按已知的均值显式分层，因此即使异方差性确实存在，也可能更难察觉。不过，正如我们在图 4.24 下图中所看到的，只要简单地应用平方根变换，变换后的变量就会具有大致相同的方差。即使我们不知道每个观测背后的真实均值，这种方法也依然有效，因为平方根变换并不需要这一信息。我们可以更定量地验证这一点，如下面的代码所示，它展示了在不同 #raw("lambda"); 取值下抽样值 #raw("n"); 和 #raw("sqrt(n)"); 的标准差。


#aside-note[平方根变换后数值的标准差始终在 0.5 左右，因此我们会使用变换 #raw("2*sqrt(n)"); 来获得单位方差。]


```r
summarise(group_by(simdat, name, lambda), sd(value)) |> tidyr::pivot_wider(values_from = `sd(value)`)
```


```
# A tibble: 10 × 3
   lambda     n `sqrt(n)`
    <dbl> <dbl>     <dbl>
 1     10  3.10     0.510
 2     20  4.20     0.470
 3     30  5.34     0.493
 4     40  6.35     0.503
 5     50  6.57     0.459
 6     60  7.59     0.495
 7     70  7.88     0.475
 8     80  8.86     0.502
 9     90  9.29     0.490
10    100  9.38     0.472
```


另一个例子如图 4.25 所示，这次使用的是 gamma-Poisson 分布。我们生成 gamma-Poisson 随机变量 #raw("u");#footnote[为了覆盖均值 #raw("mu"); 更大范围的取值，同时又不使序列过于密集，我们采用几何级数：$mu_(i + 1) = 2 mu_i$。];，并在均值周围绘制 95% 置信区间。


```r
muvalues = 2^seq(0, 10, by = 1)
simgp = lapply(muvalues, function(mu) {
  u = rnbinom(n = 1e4, mu = mu, size = 4)
  tibble(mean = mean(u), sd = sd(u),
         lower = quantile(u, 0.025),
         upper = quantile(u, 0.975),
         mu = mu)
  } ) |> bind_rows()
head(as.data.frame(simgp), 2)
```


```
    mean       sd lower upper mu
1 0.9887 1.112698     0     4  1
2 2.0001 1.755451     0     6  2
```


```r
ggplot(simgp, aes(x = mu, y = mean, ymin = lower, ymax = upper)) +
  geom_point() + geom_errorbar()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-seriesofnb-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.25　gamma-Poisson 分布的测量数据，$mu$ 的取值范围为 1 到 1024。]]
]


#callout("warning", [问题 4.20])[
对于这些数据，我们如何找到一个能稳定方差的变换，就像对泊松分布数据使用平方根函数那样？

]


#callout("note", [解答])[
如果我们将对应于 #raw("mu[1]"); 的值（它们围绕 #raw("simgp$mean[1]"); 中心分布）除以其标准差 #raw("simgp$sd[1]");，将对应于 #raw("mu[2]"); 的值（它们围绕 #raw("simgp$mean[2]"); 中心分布）除以其标准差 #raw("simgp$sd[2]");，依此类推，那么所得的值在构造上就具有为 1 的标准差（因而方差也为 1）。而且，与其定义 11 个各自独立的变换，我们可以通过定义一个分段线性#emph[且];连续的函数来达到目的，该函数在相应的取值处具有适当的斜率。

]


```r
simgp = mutate(simgp,
  slopes = 1 / sd,
  trsf   = cumsum(slopes * mean))
ggplot(simgp, aes(x = mean, y = trsf)) +
  geom_point() + geom_line() + xlab("")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-pcwlin-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.26　使图 4.25 中数据方差稳定的分段线性函数。]]
]


从图 4.26 可以看出，这个函数与平方根函数有几分相似，尤其是在其低端。而在高端，它看起来更接近对数函数。具备较多数学背景的读者会发现，这些数值计算可以通过一个名为#strong[delta 方法];的简单微积分技巧得到优雅的推广，具体如下。


设我们的变换函数为 $g$，并假设它可微（这并不是一个很强的假设：我们在此认为合理的函数几乎都是可微的）。再设我们的随机变量为 $X_i$，其均值为 $mu_i$，方差为 $v_i$，并假设 $v_i$ 与 $mu_i$ 之间存在函数关系 $v_i = v ( mu_i )$。那么，对于均值 $mu_i$ 附近的 $X_i$ 值，有


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
g ( X_i ) = g ( mu_i ) + g' ( mu_i ) ( X_i - mu_i ) + . . .
$, text(size: 9pt)[(4.17)])]



其中的省略号表示可以忽略的高阶项。于是，变换后值的方差为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("Var") ( g ( X_i ) ) & tilde.eq g' ( mu_i )^2\

upright("Var") ( X_i ) & = g' ( mu_i )^2 thin v ( mu_i ) \,
$, text(size: 9pt)[(4.18)])]



其中我们用到了 $c$ 为常数时成立的规则 $upright("Var") ( X - c ) = upright("Var") ( X )$ 和 $upright("Var") ( c X ) = c^2 thin upright("Var") ( X )$。要求该方差为常数，就得到微分方程


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
g' ( x ) = 1 / sqrt(v ( x )) .
$, text(size: 9pt)[(4.19)])]



对于给定的均值-方差关系 $v ( mu )$，我们可以由此解出函数 $g$。让我们用几个简单的情形来验证：


- 若 $v ( mu ) = mu$（泊松分布），我们就重新得到 $g ( x ) = sqrt(x)$，即平方根变换。
- 若 $v ( mu ) = alpha thin mu^2$，求解微分方程 4.19 可得 $g ( x ) = log ( x )$。这解释了对数变换为何在许多数据分析应用中如此流行：只要数据具有恒定的变异系数（即标准差与均值成正比），它就可以充当方差稳定化变换。


#callout("warning", [问题 4.21])[
与 $v ( mu ) = mu + alpha thin mu^2$ 相对应的方差稳定化变换是什么？

]


#callout("note", [解答])[
要用这个函数 $v ( dot.op )$ 求解微分方程 4.19，我们需要计算积分


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
integral frac(d x, sqrt(x + alpha x^2)) .
$, text(size: 9pt)[(4.20)])]



闭式表达式可以在诸如 #raw("( Bronštein and Semendjajew 1979 )"); 的参考表中查到。这些作者给出了一般解


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
integral frac(d x, sqrt(a x^2 + b x + c)) = 1 / sqrt(a) ln (2 sqrt(a ( a x^2 + b x + c )) + 2 a x + b) + upright("const.") \,
$, text(size: 9pt)[(4.21)])]



将我们的特殊情形 $a = alpha$、$b = 1$、$c = 0$ 代入其中，即可得到方差稳定化变换


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
g_alpha ( x ) & = frac(1, 2 sqrt(alpha)) ln (2 sqrt(alpha x ( alpha x + 1 )) + 2 alpha x + 1)\

 & = frac(1, 2 sqrt(alpha)) "arcosh" ( 2 alpha x + 1 ) .\
$, text(size: 9pt)[(4.22)])]



对于式 4.22 的第二行，我们使用了恒等式 $"arcosh" ( z ) = ln (z + sqrt(z^2 - 1))$。在 $alpha arrow.r 0$ 的极限下，我们可以利用线性近似 $ln ( 1 + epsilon ) = epsilon + O ( epsilon^2 )$ 看出 $g_0 ( x ) = sqrt(x)$。注意，如果 $g_alpha$ 是一个方差稳定化变换，那么对任意两个数 $u$ 和 $v$，$u g_alpha + v$ 也是方差稳定化变换；我们利用了这一自由度插入了一个额外的因子 $1 / 2$，其原因在下文中会变得显而易见。你可以通过计算其导数来验证式 4.22 中的函数 $g_alpha$ 满足条件 4.19，这只是初等的运算。我们可以把它画出来：


```r
f = function(x, a)
  ifelse (a==0,
    sqrt(x),
    log(2*sqrt(a) * sqrt(x*(a*x+1)) + 2*a*x+1) / (2*sqrt(a)))
x  = seq(0, 24, by = 0.1)
df = lapply(c(0, 0.05*2^(0:5)), function(a)
  tibble(x = x, a = a, y = f(x, a))) %>% bind_rows()
ggplot(df, aes(x = x, y = y, col = factor(a))) +
  geom_line() + labs(col = expression(alpha))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-plotvstgammapoisson-1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.27　式 4.22 的函数在不同 $alpha$ 取值下的图像。]]
]


并从经验上验证式 4.22 中两项的等价性：


```r
f2 = function(x, a) ifelse (a==0, sqrt(x), acosh(2*a*x + 1) / (2*sqrt(a)))
with(df, max(abs(f2(x,a) - y)))
```


```
[1] 8.881784e-16
```


如图 4.27 所示，当 $x$ 取较小值时，$g_alpha ( x ) approx sqrt(x)$（与 $alpha$ 无关）；而当取值较大（$x arrow.r oo$）且 $alpha > 0$ 时，它的表现类似于对数：


$
& frac(1, 2 sqrt(alpha)) ln (2 sqrt(alpha (alpha x^2 + x)) + 2 alpha x + 1)\

approx & frac(1, 2 sqrt(alpha)) ln (2 sqrt(alpha^2 x^2) + 2 alpha x)\

= & frac(1, 2 sqrt(alpha)) ln (4 alpha x)\

= & frac(1, 2 sqrt(alpha)) ln x + upright("const.")
$



我们可以用例如下面的方式从经验上验证这一点：


```r
  a = c(0.2, 0.5, 1)
  f(1e6, a)
```


```
[1] 15.196731 10.259171  7.600903
```


```r
  1/(2*sqrt(a)) * (log(1e6) + log(4*a))
```


```
[1] 15.196728 10.259170  7.600902
```

]


== 4.5　本章小结


我们给出了使用混合模型对生物学数据进行建模的启发性示例和方法。我们看到，EM 算法是一个有趣的例子：它通过在若干较简单的部分问题之间迭代，把一个难以估计的概率模型拟合到数据上。


==== 有限混合模型


我们已经了解了如何对由两个或更多具有不同均值和方差的正态分布构成的混合分布进行建模，也了解了如何利用 EM 算法对来自这种混合分布的给定数据样本进行分解，即使不知道潜变量也没有问题。EM 方法要求我们知道分布的参数形式以及成分的个数。在第 5 章中，我们将看到即使不依赖这类信息，也能在数据中找到分组——这就称为聚类。请记住，聚类与混合建模之间存在着密切的概念联系。


==== 常见的无限混合模型


无限混合模型非常适合用更基础的分布（如二项分布、正态分布、泊松分布）来构造新的分布（如 gamma-泊松分布或拉普拉斯分布）。常见的例子有：


- 正态分布的混合（通常对均值和方差采用分层模型）；
- beta-二项混合——其中二项分布中的概率 $p$ 由 $upright("beta") ( a \, b )$ 分布生成；
- 用于读段计数的 gamma-泊松分布（见第 8 章）；
- 用于 PCR 的 gamma-指数分布。


==== 应用


只要实验中存在多层变异性，混合模型就很有用。例如，在最底层，我们的测量精度可能受限于基本的物理检测极限；在基于计数的检测中，这可以用泊松分布来建模，而在连续型测量中则可用正态分布来建模。在此之上，还可能存在一层（或多层）仪器间差异、试剂差异、操作者差异等。


混合模型反映出数据中的变异量（方差）往往是异质的。在这种情况下，在进行后续的数据可视化或分析之前，需要对数据做适当的变换，即方差稳定化变换。我们将在第 8 章深入研究一个 RNA-Seq 的例子；在微生物生态学中对新一代测序读段进行标准化时，这也被证明是有用的 #raw("( McMurdie and Holmes 2014 )");。


混合建模的另一个重要应用是多重检验中的两成分模型——我们将在第 6 章再回到这个话题。


==== ECDF 与自助法


我们已经看到，把观测到的样本当作一个混合分布，就可以生成许多模拟样本，从而了解某个估计量的抽样分布。这种方法称为自助法（bootstrap），我们还会多次回到它，因为它提供了一种评估估计量的途径，即使不存在闭式表达式时也能使用（我们称其为非参数方法）。


== 4.6　延伸阅读


关于有限混合模型的一本有用的专著是 #raw("McLachlan and Peel ( 2004 )"); 的著作；关于 EM 算法，还可参见 #raw("McLachlan and Krishnan ( 2007 )"); 的书。#raw("Lange ( 2016 )"); 最近出版的一本书在 Majorize-Minimization（MM，主化-最小化）框架下介绍了所有 EM 类型的算法。


事实上，从数学上讲，许多自然现象之所以可以被视为混合，是有其原因的：当观察到的事件是可交换的（即事件发生的顺序无关紧要）时，就会出现这种情况。其背后的理论相当数学化，一个不错的入门方式是查阅维基百科的相关条目以及 #raw("Diaconis and Freedman ( 1980 )"); 的论文。


特别地，我们在高通量数据中会用到混合模型。你将在第 8 章和第 11 章中看到相关示例。


自助法可用于许多场合，是一个非常值得了解的有用工具，#raw("( Efron and Tibshirani 1993 )"); 中给出了一个友好的介绍。


一篇具有历史意义的论文是 #raw("Anscombe ( 1948 )"); 关于方差稳定化的原始文献，他们为泊松和伽马-泊松随机变量提出了构造方差稳定变换的方法。在许多理论统计学的标准教科书中，方差稳定化都是用 delta 方法来解释的，例如 #raw("Rice ( 2006, chap. 6 )"); 和 #raw("Kéry and Royle ( 2015, 35 )"); 的著作。


#raw("Kéry and Royle ( 2015 )"); 对如何使用 R 构建分层模型以估计生态位生态学和空间生态学中的物种丰度进行了精彩的探讨。


== 4.7　习题


#callout("important", [习题 4.1])[
#strong[逐步理解 EM 算法。];作为示例数据集，我们使用文件 #raw("Myst.rds"); 中的数值。与往常一样，最好先对数据进行可视化。直方图如图 4.28 所示。我们将把这些数据建模为两个正态分布的混合，其均值、标准差以及混合比例均未知。我们把这两个成分称为 A 和 B。


```r
mx = readRDS("../data/Myst.rds")$yvar
str(mx)
```


```
 num [1:1800] 0.3038 0.0596 -0.0204 0.1849 0.2842 ...
```


```r
ggplot(tibble(mx), aes(x = mx)) + geom_histogram(binwidth = 0.025)
```


我们首先为 #raw("mx"); 中的每个数值随机分配其属于各成分的隶属权重


```r
wA = runif(length(mx))
wB = 1 - wA
```


我们还需要设置一些辅助变量：#raw("iter"); 对 EM 算法的迭代次数进行计数；#raw("loglik"); 存储当前的对数似然；#raw("delta"); 存储从上一次迭代到当前迭代的对数似然变化量。我们还定义了算法的参数 #raw("tolerance");、#raw("miniter"); 和 #raw("maxiter");。


```r
iter      = 0
loglik    = -Inf
delta     = +Inf
tolerance = 1e-12
miniter   = 50
maxiter   = 1000
```


请研究下面的代码并回答以下问题：


+ 哪些行对应 E 步，哪些对应 M 步？
+ #raw("tolerance");、#raw("miniter"); 和 #raw("maxiter"); 的作用是什么？
+ 把我们这里得到的结果与 #strong[#link("https://cran.r-project.org/web/packages/mixtools/")[mixtools];]; 包中 #raw("normalmixEM"); 函数的输出进行比较。


```r
while((delta > tolerance) && (iter <= maxiter) || (iter < miniter)) {
  lambda = mean(wA)
  muA = weighted.mean(mx, wA)
  muB = weighted.mean(mx, wB)
  sdA = sqrt(weighted.mean((mx - muA)^2, wA))
  sdB = sqrt(weighted.mean((mx - muB)^2, wB))

  pA   =    lambda    * dnorm(mx, mean = muA, sd = sdA)
  pB   = (1 - lambda) * dnorm(mx, mean = muB, sd = sdB)
  ptot = pA + pB
  wA   = pA / ptot
  wB   = pB / ptot

  loglikOld = loglik
  loglik = sum(log(pA + pB))
  delta = abs(loglikOld - loglik)
  iter = iter + 1
}
iter
```


```
[1] 496
```


```r
c(lambda, muA, muB, sdA, sdB)
```


```
[1]  0.4756 -0.1694  0.1473  0.0983  0.1498
```

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-EMillustrate-1-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.28　#raw("mx"); 的直方图，即我们用于 EM 算法的示例数据。]]
]


#callout("note", [解答])[
#raw("while"); 循环中的前五行实现的是#emph[最大化步骤（M 步）];。给定 #raw("wA"); 和 #raw("wB"); 的当前值，我们使用最大似然估计量来估计混合模型的参数：混合比例 #raw("lambda"); 用 #raw("wA"); 的均值来估计，两个正态分布分量的参数（#raw("muA");、#raw("sdA");）和（#raw("muB");、#raw("sdB");）则用样本均值和样本标准差来估计。为了考虑隶属度权重，我们使用加权均值（函数 #raw("weighted.mean");）和加权标准差。


接下来是#emph[期望步骤（E 步）];。对于数据向量 #raw("mx"); 中的每个元素，我们使用正态密度函数 #raw("dnorm"); 分别计算生成分布模型 A 和 B 的概率密度 #raw("pA"); 和 #raw("pB");，并分别以混合比例 #raw("lambda"); 和 #raw("(1-lambda)"); 加权。在此基础上，根据式 4.5 计算更新后的隶属度权重 #raw("wA"); 和 #raw("wB");。


给定隶属度权重和参数后，对数似然 #raw("loglik"); 很容易计算，#raw("while"); 循环不断迭代这些步骤。


循环的终止判据基于 #raw("delta");，即似然的变化量。当它小于 #raw("tolerance"); 时，循环即可结束。这是检验算法是否收敛的一种简单方法。对 #raw("iter"); 的附加条件则确保至少运行 #raw("miniter"); 次迭代，并且循环在 #raw("maxiter"); 次迭代后必定停止。后者的目的是保证无论发生什么，循环都能在有限时间内终止。（此类迭代算法的“专业”实现通常会在判断最佳停止时机上做得更精细一些。）


最后，我们把估计结果与 #strong[#link("https://cran.r-project.org/web/packages/mixtools/")[mixtools];]; 包中 #raw("normalmixEM"); 函数的结果进行比较。


```r
gm = mixtools::normalmixEM(mx, k = 2)
```


```
number of iterations= 289 
```


```r
with(gm, c(lambda[1], mu, sigma))
```


```
[1]  0.4756 -0.1694  0.1473  0.0983  0.1498
```

]


#callout("important", [练习 4.2])[
为什么我们常常考虑似然的对数而不是似然本身？例如，在上面的 EM 代码中，为什么我们在对数尺度上处理概率？

]


#callout("note", [解答])[
似然常常（只要数据点是独立采样的）具有乘积的形式。例如，式 4.4 就是这种情况。在优化似然时计算导数，就需要用到乘积法则。而在对数尺度上，乘积变成了求和，和的导数就是各个加项导数之和。


另一个原因来自计算机实现算术运算的方式。计算机通常用有限位数的浮点表示法来存储数字。例如，IEEE 754-2008 标准用 64 位表示一个#emph[双精度];数：1 位表示符号，52 位表示尾数（也称有效数字），11 位表示指数。这类数相乘意味着指数相加，但指数的取值范围只有 $0$ 到 $2^11 - 1 = 2047$。即使只涉及几百个数据点的似然，也可能导致算术溢出或其他精度问题。而在对数尺度上，乘积变成了求和，计算负担在尾数与指数之间的分布往往更加均衡，即使有数百万个数据点，对数似然也能以合理的精度进行处理。


另可参见 Gregory Gundersen 关于#link("https://gregorygundersen.com/blog/2020/02/09/log-sum-exp/")[用于归一化对数概率向量的 Log-Sum-Exp 技巧];的博文。

]


#callout("important", [练习 4.3])[
使用 QQ 图，将 4.4.3 节中由 #raw("ofit$par"); 的估计值给出的参数所对应的 gamma-Poisson 分布的理论值，与用于估计的数据进行比较。

]


#callout("important", [练习 4.4])[
#strong[回归的混合建模示例];。#strong[#link("https://cran.r-project.org/web/packages/flexmix/")[flexmix];]; 包 #raw("( Grün et al. 2012 )"); 使我们能够同时对数据进行聚类并拟合回归。 #strong[#link("https://cran.r-project.org/web/packages/flexmix/")[flexmix];]; 的标准 M 步骤 #raw("FLXMRglm"); 是 R 的广义线性建模功能（#raw("glm"); 函数）的一个接口。请加载该包和一个示例数据集。


```r
library("flexmix")
data("NPreg")
```


+ 首先，绘制数据，并尝试猜测这些点是如何生成的。
+ 使用以下命令拟合一个两成分混合模型：


```r
m1 = flexmix(yn ~ x + I(x^2), data = NPreg, k = 2)
```


+ 查看各混合成分的估计参数，并制作一个交叉表，对真实类别与聚类归属进行交叉分类。对象 #raw("m1"); 的摘要向我们展示了什么？
+ 再次绘制数据，这次按照每个点的估计类别为其着色。

]


#callout("note", [解答])[
```r
ggplot(NPreg, aes(x = x, y = yn)) + geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-npreg-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.29　这些点似乎来自两个不同的生成过程：一个是线性的，另一个是二次的。]]
]


各成分如下：


```r
modeltools::parameters(m1, component = 1)
```


```
                      Comp.1
coef.(Intercept) -0.20974764
coef.x            4.81797268
coef.I(x^2)       0.03613872
sigma             3.47671614
```


```r
modeltools::parameters(m1, component = 2)
```


```
                     Comp.2
coef.(Intercept) 14.7170500
coef.x            9.8467622
coef.I(x^2)      -0.9683671
sigma             3.4794859
```


两个成分的参数估计值都接近真实值。真实类别与聚类归属的交叉表可以通过以下方式获得：


```r
table(NPreg$class, modeltools::clusters(m1))
```


```
   
     1  2
  1 95  5
  2  5 95
```


对于我们的示例数据，两个成分的比值都约为 0.7，这表明在直线与抛物线的交点处两个类别存在重叠。


```r
summary(m1)
```


摘要显示了估计的先验概率 $hat(pi)_k$、被分配到两个聚类的观测数、$p_(n k) > delta$ 的观测数（默认值为 $delta = 10^(- 4)$），以及后两个数的比值。对于分离良好的成分，后验非零 $p_(n k)$ 的观测中应有很大比例被分配到其所属的聚类，从而得到接近 1 的比值。


```r
NPreg = mutate(NPreg, gr = factor(class))
ggplot(NPreg, aes(x = x, y = yn, group = gr)) +
   geom_point(aes(colour = gr, shape = gr)) +
   scale_colour_hue(l = 40, c = 180)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch04/fig-npregC-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 4.30　使用 #raw("flexmix"); 的回归示例，各点按其估计的类别着色。可以看到，在交点处存在一个“可辨识性”问题：我们无法区分属于直线的点与属于抛物线的点。]]
]

]


#callout("important", [练习 4.5])[
#strong[其他层次化噪声模型：];#linebreak(); 找出两篇探讨使用其他无限混合模型来刻画分子生物学技术变异的论文。

]


#callout("note", [解答])[
#raw("Chen et al. ( 2011 )"); 的论文探讨了用指数-泊松模型来刻画 bead array 中的背景噪声。#raw("Wills et al. ( 2013 )"); 比较了若干泊松混合模型。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Anscombe, Francis J. 1948. “The Transformation of Poisson, Binomial and Negative-Binomial Data.” Biometrika, 246–54. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bishop, Christopher M. 2006. Pattern Recognition and Machine Learning. Springer. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bronštein, Il’ja N., and Konstantin A Semendjajew. 1979. Taschenbuch Der Mathematik. B. G. Teubner Verlagsgesellschaft, Leipzig; Verlag Nauka, Moscow. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Bulmer, Michael George. 2003. Francis Galton: Pioneer of Heredity and Biometry. JHU Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Chen, Min, Yang Xie, and Michael Story. 2011. “An Exponential-Gamma Convolution Model for Background Correction of Illumina BeadArray Data.” Communications in Statistics-Theory and Methods 40 (17): 3055–69. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diaconis, Persi, and David Freedman. 1980. “Finite Exchangeable Sequences.” The Annals of Probability, 745–64. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Diaconis, Persi, and Susan Holmes. 1994. “Gray Codes for Randomization Procedures.” Statistics and Computing 4 (4): 287–302. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Efron, Bradley, and Robert J Tibshirani. 1994. An Introduction to the Bootstrap. CRC press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Efron, B., and R. Tibshirani. 1993. An Introduction to the Bootstrap. Chapman & Hall/CRC. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Grün, Bettina, Theresa Scharl, and Friedrich Leisch. 2012. “Modelling Time Course Gene Expression Data with Finite Mixtures of Linear Additive Models.” Bioinformatics 28 (2): 222–28. https:\/\/doi.org/10.1093/bioinformatics/btr653. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Hoeting, Jennifer A, David Madigan, Adrian E Raftery, and Chris T Volinsky. 1999. “Bayesian Model Averaging: A Tutorial.” Statistical Science, 382–401. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kéry, Marc, and J Andrew Royle. 2015. Applied Hierarchical Modeling in Ecology: Analysis of Distribution, Abundance and Species Richness in r and BUGS: Volume 1: Prelude and Static Models. Academic Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kristiansson, Erik, Michael Thorsen, Markus J Tamás, and Olle Nerman. 2009. “Evolutionary Forces Act on Promoter Length: Identification of Enriched Cis-Regulatory Elements.” Molecular Biology and Evolution 26 (6): 1299–307. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Kuan, Pei Fen, Dongjun Chung, Guangjin Pan, James A Thomson, Ron Stewart, and Sündüz Keleş. 2011. “A Statistical Framework for the Analysis of ChIP-Seq Data.” Journal of the American Statistical Association 106 (495): 891–903. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Lange, Kenneth. 2016. MM Optimization Algorithms. SIAM. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McLachlan, Geoffrey, and Thriyambakam Krishnan. 2007. The EM Algorithm and Extensions. Vol. 382. John Wiley & Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McLachlan, Geoffrey, and David Peel. 2004. Finite Mixture Models. John Wiley & Sons. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McMurdie, Paul J, and Susan Holmes. 2014. “Waste Not, Want Not: Why Rarefying Microbiome Data Is Inadmissible.” PLoS Computational Biology 10 (4): e1003531. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Purdom, Elizabeth, and Susan P Holmes. 2005. “Error Distribution for Gene Expression Data.” Statistical Applications in Genetics and Molecular Biology 4 (1). ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rice, John. 2006. Mathematical Statistics and Data Analysis. Cengage Learning. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Shalizi, Cosma. 2017. Advanced Data Analysis from an Elementary Point of View. Cambridge University Press. https:\/\/www.stat.cmu.edu/\~cshalizi/ADAfaEPoV/ADAfaEPoV.pdf. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Slonim, Noam, Gurinder Singh Atwal, Gašper Tkačik, and William Bialek. 2005. “Information-Based Clustering.” PNAS 102 (51): 18297–302. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tibshirani, Robert. 1996. “Regression Shrinkage and Selection via the Lasso.” Journal of the Royal Statistical Society. Series B (Methodological), 267–88. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wills, Quin F, Kenneth J Livak, Alex J Tipping, et al. 2013. “Single-Cell Gene Expression Analysis Reveals Genetic Associations Masked in Whole-Tissue Experiments.” Nature Biotechnology 31 (8): 748–52. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Zeileis, Achim, Christian Kleiber, and Simon Jackman. 2008. “Regression Models for Count Data in R.” Journal of Statistical Software 27 (8). http:\/\/www.jstatsoft.org/v27/i08/. ]]
]

