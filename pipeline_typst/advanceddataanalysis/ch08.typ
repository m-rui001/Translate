// 自动生成：ch08
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 第 8 章　可加模型

== 8.1 可加模型

回归的可加模型是指，条件期望函数是若干偏响应函数之和，每个预测变量对应一个。形式化地说，当预测变量向量$arrow(X)$具有 $p$ 个维度时，$x_1,... x_p,""$该模型表示

#deq("8.1")[$bb(E)[Y |arrow(X)=arrow(x)]=alpha + sum_(j=1)^(p) f(x) \ j j$]

线性模型是它的一个特例，即 $f_j(x_j)$ = $beta_j x_j,""$，但它显然更具一般性，因为各个 $f_j$ 可以是任意的非线性函数。其思想仍然是：每个输入特征对响应变量做出各自独立的贡献，这些贡献只是简单相加（因此称为“偏响应函数”），但这些贡献不必严格与输入成正比。为了使模型可识别，我们确实需要附加一个限制条件；不失一般性，设 $bb(E) [Y ] =alpha$ 且 $bb(E) [f_j(X_j)] = 0.^1$

可加模型保留了线性模型的许多优良性质，同时更加灵活。线性模型的一个优点是解释起来相当直接：如果你想知道改变 $x_j,""$ 时预测如何变化，只需知道 $beta_j.$偏响应函数 $f_j$ 在可加模型中扮演同样的角色：当然，改变 $x_j$ 所引起的预测变化一般会依赖于扰动前 $x_j$ 所处的水平，但由于现实本身也是如此，这实际上是特性而非缺陷。诚然，为各个 $f_j$ 画一组图比一张 $beta_j$ 的表格占用更多篇幅，但看起来更赏心悦目，传达的信息也更多，并且对数据施加的系统性扭曲更少。

当然，如果我们无法实际估计这些模型，这一切就毫无用处了；但我们确实可以，方法是借助一个巧妙且本身就值得了解的计算技巧。线性模型也使用同样的技巧，所以我们先从线性模型讲起。

== 8.2 偏残差与回代拟合

=== 8.2.1 线性模型的回代拟合

线性回归模型的一般形式为

#deq("8.2")[$bb(E)[Y |arrow(X)=arrow(x)]=beta +arrow(beta) · arrow(x) = sum_(j=0)^(p) beta x \ 0 j j$]

其中 $x_0$ 恒为常数 1。（引入这个虚拟的常数变量，使我们能像处理其他回归系数一样处理截距。）

假设我们不是以整个$arrow(X)$为条件，而只以其中的一个分量，比如 $X_k.$ 为条件。那么 $Y$ 的条件期望是什么？

#deq("8.5")[$bb(E) [Y |X_k=x_k] =bb(E) [bb(E) [Y |X_1,X_2,... X_k,... X_p] |X_k=x_k] \ || \ =bb(E) sum_(j=0)^(p) beta_j X_j|X_k=x_k \ |sum| \ =beta_k x_k +bb(E) beta_j X_j|X_k=x_k \ j=k$]

其中第一行使用了全期望定律#footnote[正如你在初等概率论中学到的，这就是 $bb(E) [Y |X] =bb(E) [bb(E) [Y |X,Z] |X]$ 这一事实——我们总是可以以更多的变量为条件，只要最后再对这些额外的变量取平均即可。]，第二行使用了式 8.2。反过来写，

#deq("8.7")[$""|sum| \ beta_k x_k=bb(E) [Y |X_k=x_k] -bb(E) beta_j X_j|X_k=x_k \ j=k \ | sum_(j=k) || \ =bb(E) Y-beta_j X_j|X_k=x_k$]

期望中的表达式就是 $k^(t h)$ #strong[偏残差]——（总）残差是 $Y$ 与其期望之差，而偏残差是 $Y$ 与我们在忽略 $X_k.$ 的贡献时对它的期望之差。我们为它引入一个符号，比如 $Y$（$""^(k)"".$

#deq("8.8")[$beta x=bb(E)[Y^((k))|X=x] \ k k k k$]

用文字来说，如果整体模型是线性的，那么偏残差就是线性的。并且注意，这里出现的唯一输入特征是 $X_k$——如果我们能设法得到偏残差，那么只需做一次简单回归（而非多元回归）就能求出 $beta_k$。当然，要得到偏残差，我们需要知道所有其他的 $beta_j$……

这提示了如下针对线性模型的估计方案，即 Gauss-Seidel 算法，或者更常见、更直白地称为回代拟合（back#strong[fitting]）；伪代码见示例 17。

这是一种迭代近似算法。一开始，我们考察每个

#margin-note[“你说‘恶性循环’，我说‘迭代改进’]

给定：$n × (p + 1)$ 输入 x（第 0 列全为 1）

$n × 1$ 响应变量 y

小容差 $delta > 0$ 将 y 和 x 的每一列中心化 $hat(beta)_j <-$0 for $j ∈$1 :$p$ `until`（所有 $""|hat(beta)_j -gamma_j| <=delta"" ""$

#deq(none)[$"for" k ∈ 1 :p{ \ y^((k))=y - product beta x \ i i j=k hat(j)i j}$]

$gamma_k <-$$y^((k))$ 对 $x_("dotk")$ 的回归系数

#deq(none)[$beta_(hat(k))<-gamma_k \ ""$]

$""""$ $hat(beta)_0 <-$($n^(-1) product^n_(i=1) y_i"" -product^p_(j=1)hat(beta)_j n^(-1) product^n_(i=1) x_(i j)$ 返回：($beta_0,beta_1,... beta_p""$

代码示例 17：线性模型回代拟合的伪代码。假设我们至少执行一次

#emph[until 循环。回忆第 1 章，对数据做中心化不会改变] 

$beta j s;""$ #emph[这样截距只需在最后计算一次。（ATTN: Fix horizontal] 

#emph[横线）]数据点偏离全局均值的程度，并对这些偏差关于第一个输入变量做简单回归。这能让我们更好地了解回归曲面究竟是什么样子，然后我们用相对该曲面的偏差对下一个变量做简单回归；这应当能捕捉到 $Y$ 与 $X_2$ 之间那些仅对 $X_1.$ 回归时尚未捕捉到的关系。接着依次处理下一个变量。在每一步中，每个系数都被调整以与我们对其余系数已有的猜测相协调——这正是“回代拟合”得名的原因。它是否会收敛并不显然#footnote[除非——我猜——你是高斯。]，但它（通常）确实会收敛，且收敛到的不动点就是 $beta.$ 常规的最小二乘估计。

如今回代拟合很少用于拟合线性模型，因为借助现代

#deq(none)[$T-1 T$]

计算机和数值线性代数，直接计算 (x#strong[x])#strong[x]#strong[y] 反而更快。但回代拟合的妙处在于，它实际上并不依赖于线性。给定：$n × p$ 输入 x

$n × 1$ 响应变量 y

小容差 $delta > 0$

一维平滑器 $S$ $alpha <-n^(-1) product^n_(i=1) y_i$ $hat(f)_j <-$0 for $j ∈$1 :$p$ `until` (all $""|hat(f)_j -g_j| <=delta"" ""$

#deq(none)[$"for" k ∈ 1 :p{ \ y^((k))=y - product_"""" f(x) \ i i j=k hat(j)i j \ g<-S(y^((k)∼ x) \ k \ g<-g -n^(-1) product^(· k)^n g(x) \ k k i=1 k i k \ f_(hat(k))<-g_k \ )}$]

$""""$ Return: ($alpha,hat(f)_1,... hat(f)_p""$

代码示例 18：回代拟合可加模型的伪代码。注意与线性模型的回代拟合相比多出的那一步，

#emph[它使每个偏响应函数保持居中。] 

=== 8.2.2 回代拟合可加模型

仿照线性情形定义偏残差，即

#deq("8.9")[$""| \ Y^((k))=Y-alpha + sum_(j=k) f(x) \ j j$]

沿着 $§8.2.1$ 的思路做一点代数推导，可以证明

#deq("8.10")[$bb(E)[Y^((k))|X=x]=f(x) \ k k k k$]

如果我们知道如何估计任意的一维回归，现在就可以用回代拟合来估计可加模型了。而我们恰恰已经花了大量时间学习如何用平滑器来拟合一维回归！我们可以使用最近邻、样条、核方法、局部线性回归，或者任何我们想在这里代入的方法。

例 18 中给出了我们新的、改进的回代拟合算法。同样，虽然它是否收敛并不显然，但它确实收敛。此外，回代拟合过程还能很好地处理可加模型的一些复杂化或精细化情形。如果我们知道某个 $f_j,""$ 的函数形式，就可以在循环中适当的位置用参数方法（而不是用平滑器）来拟合它。（这样就成为一个 #strong[半参数]模型。）如果我们认为 $x_j$ 与 $x_k,""$ 之间存在交互作用，而不是各自对每个变量做出独立的可加贡献，我们可以对它们一起进行平滑；等等。

=== 8.2.3 R 实现

实际上，R 中有两个拟合可加模型的标准程序包：`gam` 和 `mgcv`。两者都有一个名为 `gam` 的命令，用于拟合广义可加模型——所谓“广义”，是指把可加模型用于诸如分类响应变量的概率之类的东西，而不是直接用于响应变量本身。如果现在听起来有些晦涩，不用担心——我们稍后会回到这个话题，

#deq(none)[$§$]

在考察了广义线性模型之后，将在第 11–12 章中详细讨论。下文的 8.4 节演示了如何使用其中一个程序包来拟合可加模型。

== 8.3 维数灾难

在演示可加模型在实践中的工作方式之前，我们先来谈谈为什么要使用它们。到目前为止，我们考察了回归模型的两个极端；可加模型则介于两者之间。

一方面，我们学过线性回归，它是一种参数方法（含 $p+1$ 个参数）。它的弱点在于，真实的回归函数$mu$ 几乎从来都不是线性的，因此即使拥有无限多的数据，线性回归在预测中也总会犯系统性错误——总存在某种近似偏差，其大小取决于 $mu$ 的非线性程度。线性回归的优点则是，随着数据增多，它收敛得非常快。一般而言，

#deq("8.11")[$"MSE"=sigma^2+a +O(n^(-1)) \ "linear" "linear"$]

其中第一项是真实回归函数周围固有的噪声，第二项是（平方后的）近似偏差，最后一项是估计方差。注意，估计方差收缩的速度

并不依赖于 $p$——诸如此类的因素都被吸收进了大常数 $O.$ 中。其他参数模型通常也以同样的速度收敛。

在另一个极端，我们已经见过许多完全非参数的回归方法，例如核回归、局部多项式、$k-$ 近邻法等。在这里，极限近似偏差实际上为零，至少对任何合理的回归函数 $mu.$ 而言是如此。问题在于它们收敛得更慢，因为我们需要用数据不仅去确定参数模型的系数，还要去确定回归函数的整体形状。我们在第 4 章中看到，一维情形下核回归的均方误差为$sigma^2+O(n^(-4/5)).$ 样条、$k-$ 近邻法（其中 $k"",""$ 不断增大）等，都能达到同样的速度。但在 $p$ 维情形下，这就变成了（Wasserman, 2006, $§5.12""$

#deq("8.12")[$"MSE" -sigma^2=O(n^(-4/(p+4))) \ "nonpara"$]

这里没有最终的近似偏差项。为什么收敛速度依赖于 $p$ 呢？粗略地打个比方，可以想想核平滑，其中$mu(arrow(x))$ 是一个平均值

#deq(none)[$""_p$]

在 $y_i$ 上，对于靠近 $arrow(x).$ 的 $arrow(x)_i$，在 $p$ 维空间中，距 $arrow(x)$ 不超过 $epsilon$ 的体积为 $O(epsilon)$），因此训练点 $arrow(x)_i$ 落入 $arrow(x)$ 周围平均区域的概率随着 $p$ 增大而呈指数级减小。反过来，要使每个 $arrow(x),""$ 拥有相同数量的训练点，我们需要指数级更大的样本量。4 的出现稍微更神秘一些，但可以通过我们在第 4 章#footnote[记住，在一维中，带宽为 $h$ 的核平滑器的偏差为 $O(h^2),""$，方差为 $O(1/n h),""$，因为只有落在某个宽度约为 $h$ 的区间内的样本才会对任一点的预测有贡献，而且当 $h$ 很小时，这类样本的数量与 $n h.$ 成正比。将偏差平方与方差相加得到误差 $O(h^4) +O((n h)^(-1)),""$；解出最佳带宽得 $h "opt"$ =$O(n^(-1/5)),""$，此时总误差为 $O(n^(-4/5)).$。暂且假设在 $p$ 维中，我们在每个维度上使用相同的带宽。（如果让每个维度有各自的带宽，我们会经过更多计算得到相同的最终结果 2。）偏差仍然是 $O(h)$)，因为 $p$ 泰勒展开仍然成立。但现在只有落入 $x$ 周围体积为 $O(h)$) 的区域中的样本才会对 $x,""$ 处的预测有贡献，因此方差为 $O((n h^p)^(-1)).$。现在最佳带宽为 $h "opt"$ =$O(n^(-1/(p+4))),""$，得到的误差为 $O(n^(-4/(p+4)))$，正如先前所说。]中对核回归所做的那种误差分析来理解。这种缓慢的速率不只是核平滑器的弱点，事实证明它是任何非参数估计器所能达到的最佳速率。

当 $p$ = 1 时，非参数速率为 $O(n^(-4/5)),""$，当然比 $O(n^(-1)),""$ 慢，但也没慢那么多，而且偏差的改善通常足以弥补这一点。但随着 $p$ 增大，非参数速率越来越慢，完全非参数估计也越来越不精确，从而产生臭名昭著的

#deq(none)[$-1/26$]

#strong[维数灾难]。比如当 $p$ = 100 时，我们得到的收敛速率为 $O(n)$），这就相当糟糕了。（见图 8.1。）换个说法，要达到同样的

#deq(none)[$(4+p)/5$]

用 $p$ 个输入达到一个输入下 $n$ 个数据点所给出的精度，需要 $n$ 个数据点。当 $p$ = 100 时，这个数为 $n^(20.8),""$，这告诉我们，要匹配 $n = 100$ 个一维观测的误差，需要 $O(4 × 10^(41))$ 个百维观测。

因此，完全无结构的非参数回归在高维情况下效果不会很好，至少在没有相当数据量时是这样。问题在于可能的高维函数实在太多，即使观察到函数的一万亿个点，也完全无法很好地确定其形状。

这就是可加模型发挥作用的地方。并非每个回归函数都是可加的，因此即使渐近地，它们也有一些近似偏差。但我们可以估计

#deq(none)[$-4/5$]

每个 $f_j$ 通过简单的一维平滑来估计，其收敛速度为 $O(n)$)，几乎与参数速率一样好。因此总体

#deq("8.13")[$"MSE" -sigma^2=a +O(n^(-4/5)) \ "additive" "additive" \ <=""$]

由于线性模型是可加模型的一个子类，$a_("additive")$$a_(l m).$ 从纯预测的角度看，只有当 $n$ 小到使 $O(n^(-4/5)) -O(n^(-1))$ 超过这一差异，也就是

近似偏差上的差异时，才应优先选择线性模型而不是可加模型；最终，可加模型会更准确。

#margin-note[（注意：是否在附录中给出更详细的数学解释？）]

```r
curve(x^(-1),from=1,to=1e4,log="x",xlab="n",ylab="Excess MSE")
curve(x^(-4/5),add=TRUE,lty="dashed")
curve(x^(-1/26),add=TRUE,lty="dotted")
legend("topright",legend=c(expression(n^{-1}),
  expression(n^{-4/5}),expression(n^{-1/26})),
  lty=c("solid","dashed","dotted"))
```

#fig("8.1", [参数模型（$O(n^(-1))"",""$ 一维非参数回归或可加模型（$O(n^(-4/5))"",""$ 和 100 维非参数回归（$O(n^(-1/26))"".$）的均方误差收敛速率示意图。注意横轴而不是纵轴采用对数刻度。], image("figures/fig_8_1.png", width: 86%))

== 8.4 示例：再访加州房价

作为例子，我们将查看来自 $§10.$ 中数据分析作业的按人口普查区划分的房价中位数数据。这份数据同时包含加利福尼亚州和宾夕法尼亚州，但同时看两个州很难直观看出模式；我将做加利福尼亚州，让你们在宾夕法尼亚州以及甚至合并数据上复现。

首先获取数据：

```r
housing <- read.csv("http://www.stat.cmu.edu/~cshalizi/ADAfaEPoV/data/calif_penn_2011.csv")
housing <- na.omit(housing)
calif <- housing[housing$STATEFP == 6, ]
```

（我怎么知道 `STATEFP` 的代码 6 对应加利福尼亚州？）

我们将对对数价格拟合一个线性模型，考虑到使房屋价值升高或降低的因素相乘而非简单相加，这样才讲得通。

```r
calif.lm <- lm(log(Median_house_value) ~ Median_household_income + Mean_household_income +
   POPULATION + Total_units + Vacant_units + Owners + Median_rooms + Mean_household_size_owners +
   Mean_household_size_renters + LATITUDE + LONGITUDE, data = calif)
```

这非常快——在我的笔记本电脑上大约只需五分之一秒。

以下是汇总统计量#footnote[我省略了“显著”回归系数上通常的星号，因为正如相应章节所讨论的，那些并不是真正最重要的变量；我也抑制了 R 倾向于使用过多小数位的毛病。]：

```r
print(summary(calif.lm), signif.stars = FALSE, digits = 3)
##
## Call:
## lm(formula = log(Median_house_value) ~ Median_household_income +
##    Mean_household_income + POPULATION + Total_units + Vacant_units +
##    Owners + Median_rooms + Mean_household_size_owners + Mean_household_size_renters +
##    LATITUDE + LONGITUDE, data = calif)
##
## Residuals:
##   Min    1Q Median    3Q   Max
## -3.855 -0.153  0.034  0.189  1.214
##
## Coefficients:
##                          Estimate Std. Error t value Pr(>|t|)
## (Intercept)               -5.74e+00   5.28e-01  -10.86  < 2e-16
## Median_household_income     1.34e-06   4.63e-07   2.90   0.0038
## Mean_household_income       1.07e-05   3.88e-07   27.71  < 2e-16
## POPULATION                -4.15e-05   5.03e-06   -8.27  < 2e-16
## Total_units                8.37e-05   1.55e-05   5.41  6.4e-08
## Vacant_units               8.37e-07   2.37e-05   0.04   0.9719
## Owners                   -3.98e-03   3.21e-04  -12.41  < 2e-16
## Median_rooms              -1.62e-02   8.37e-03   -1.94   0.0525
## Mean_household_size_owners   5.60e-02   7.16e-03   7.83  5.8e-15
## Mean_household_size_renters -7.47e-02   6.38e-03  -11.71  < 2e-16
## LATITUDE                 -2.14e-01   5.66e-03  -37.76  < 2e-16
## LONGITUDE                 -2.15e-01   5.94e-03  -36.15  < 2e-16
##
## Residual standard error: 0.317 on 7469 degrees of freedom
```

```r
predlims <- function(preds, sigma) {
   prediction.sd <- sqrt(preds$se.fit^2 + sigma^2)
   upper <- preds$fit + 2 * prediction.sd
   lower <- preds$fit - 2 * prediction.sd
   lims <- cbind(lower = lower, upper = upper)
   return(lims)
}
```

代码示例 19：从预测对象快速粗略地计算预测限

#emph[(preds)，其中包含拟合值及其标准误，外加噪声水平的一个估计。] 

#emph[由于这是两个（假定互不相关的）噪声来源，我们通过“平方和开方”的方式合并标准] 

#emph[差。] 

```r
## Multiple R-squared:  0.639,Adjusted R-squared:  0.638
## F-statistic: 1.2e+03 on 11 and 7469 DF,  p-value: <2e-16
```

图 8.2 绘出了预测价格及其 $± 2$ 标准误与实际价格的对比。预测并不十分准确——对数尺度上的 RMS 残差为 0$.317$（即原始尺度上的 37%），但覆盖率相当合理：

大约 96% 的实际价格落在预测界限之内。另一方面，预测相当精确，所计算出的标准误的中位数在对数尺度上为 0.011（即以美元计为 1.1%）。这个线性模型自认为很清楚事情的来龙去脉。

接下来，我们用 `mgcv` 包中的 `gam` 函数拟合一个可加模型；该函数利用一种称为广义交叉验证（GCV）的留一法交叉验证的快速近似，自动确定所需的平滑程度（$§3.4.3"".$

```r
system.time(calif.gam <- gam(log(Median_house_value) ~ s(Median_household_income) +
   s(Mean_household_income) + s(POPULATION) + s(Total_units) + s(Vacant_units) +
   s(Owners) + s(Median_rooms) + s(Mean_household_size_owners) + s(Mean_household_size_renters) +
   s(LATITUDE) + s(LONGITUDE), data = calif))
##   user  system elapsed
##   3.296   0.188   3.527
```

（也就是说，运行这个总共只花了大约五秒钟。）`gam` 公式中的 `s()` 项指明哪些项需要平滑——如果我们希望某些变量采用特定的参数形式，也完全可以做到。（遗憾的是，我们不能只写 `MedianHouseValue` $∼$`s(.)`，而必须在等号右边列出所有变量。#footnote[另外，我们也可以使用 Kevin Gilbert 的 `formulaTools` 函数——参见]）这里的平滑是用样条实现的（因此函数名为 `s()`），如果你清楚自己在做什么，还有许多选项可用于控制样条，或用其他平滑器替代它们。

图 8.3 将预测响应与实际响应进行了比较。RMS 误差有所改善（对数尺度上为 0$.27$，即 130%，96% 的观测值落在其拟合值的 $± 2$ 个标准误之内），而所声称的精度只付出了相当有限的代价（预测标准误的中位数为 0$.02,""$，即 2$.$1%）。图 8.4 展示了偏响应函数。

让纬度和经度分别作出独立的可加贡

献在这里意义不大；它们很可能是相互作用的。我们可以直接把它们放在一起平滑：

```r
calif.gam2 <- gam(log(Median_house_value) ~ s(Median_household_income) + s(Mean_household_income) +
   s(POPULATION) + s(Total_units) + s(Vacant_units) + s(Owners) + s(Median_rooms) +
   s(Mean_household_size_owners) + s(Mean_household_size_renters) + s(LONGITUDE,
   LATITUDE), data = calif)
```

这样得到的 RMS 误差为 $± 0.$25（对数尺度），覆盖率为 96%，标准误中位数为 0$.021,""$，因此准确度在提高（至少在样本内如此），而精度几乎没有损失。

图 8.6 和图 8.7 展示了对经度和纬度进行联合平滑的两种不同视角。在透视图（perspective plot）中，可以很清楚地看到房价 specifically 朝海岸方向上升，更确切地说，是朝沿海大城市方向上升。在等高线图中，可以更清楚地看到一条负值（但负得不算太厉害）的等高线（位于经度 -122 到 -120 之间）向内凸出，将 Napa、Sacramento 及一些相关区域囊括在内；这些区域比加州中部其他地区更为发达、房价更高，因此比仅根据它们与海岸和 San Francisco 的距离所预期的价格要贵。

如果你做过习题集 10，就会记得线性模型的一个大问题在于其误差（残差）具有高度的结构性，远非随机。从本质上说，它完全忽略了城市的存在，也忽略了城市中房价更高（因为那里的土地更贵）这一事实。因此，一个好办法是绘制一些地图，先展示实际取值，再作为对比展示各模型的残差。与其一遍又一遍地手工绘图，不如写一个函数（代码示例 20）。

图 8.8 和图 8.9 表明，允许纬度与经度之间存在交互作用（即图 8.6–8.7 中绘出的平滑项）会使残差的聚集变得更加#emph[随机]、更少系统性。这本身就值得称道，即便它对降低平均预测误差帮助不大。本质上，这个平滑项所起的作用是识别出加利福尼亚州城市区域的存在，并将其与农村背景区分开来。考察该交

```r
https://gist.github.com/kgilbert-cmu.
help(gam.models).
```

```r
graymapper <- function(z, x = calif$LONGITUDE, y = calif$LATITUDE, n.levels = 10,
   breaks = NULL, break.by = "length", legend.loc = "topright", digits = 3, ...) {
   my.greys = grey(((n.levels - 1):0)/n.levels)
   if (!is.null(breaks)) {
       stopifnot(length(breaks) == (n.levels + 1))
   }
   else {
       if (identical(break.by, "length")) {
          breaks = seq(from = min(z), to = max(z), length.out = n.levels + 1)
       }
       else {
          breaks = quantile(z, probs = seq(0, 1, length.out = n.levels + 1))
       }
   }
   z = cut(z, breaks, include.lowest = TRUE)
   colors = my.greys[z]
   plot(x, y, col = colors, bg = colors, ...)
   if (!is.null(legend.loc)) {
       breaks.printable <- signif(breaks[1:n.levels], digits)
       legend(legend.loc, legend = breaks.printable, fill = my.greys)
   }
   invisible(breaks)
}
```

代码示例 20：绘图（地图）代码。其基本用法是接受坐标向量$x "and" y$ #emph[coordinates，] 

#emph[并绘制灰度点，其颜色取决于第三个向量] $z,""$ #emph[其中颜色更深的点表示] 

#emph[更高的取值。] $z.$ #emph[选项可用于控制灰度级的数量、自动设置各灰度级之间的分界点] 

#emph[以及使用图例。返回分界点使得在多幅地图中更容易] 

#emph[多幅地图使用同一比例尺。带注释的代码见在线资源。]互项的图形，应当会让你意识到，在线性模型中仅仅加入一个 `LONGITUDE`$×$`LATITUDE` 项是何等不足。

在空间问题中纳入纬度与经度之间的交互作用是显而易见的做法。这里还有一些其他潜在的交互作用可能也很重要——例如，两种收入度量之间，或者可用住房单元总数与空置单元数之间。当然，我们也可以直接使用完全不加限制的非参数回归——即走向与线性模型相反的另一个极端。然而，除了可能存在的维数灾难问题之外，要让类似 `npreg` 这样的方法在 7000 个数据点和 11 个预测变量的规模上运行，需要极大的耐心。其他一些技术，比如最近邻回归（$§1.5.1""$）或回归树（第 13 章），运行速度可能更快，但即便如此，交叉验证的计算量也可能相当可观。

```r
plot(calif$Median_house_value, exp(preds.lm$fit), type = "n", xlab = "Actual price ($)",
   ylab = "Predicted ($)", main = "Linear model", ylim = c(0, exp(max(predlims.lm))))
segments(calif$Median_house_value, exp(predlims.lm[, "lower"]), calif$Median_house_value,
   exp(predlims.lm[, "upper"]), col = "grey")
abline(a = 0, b = 1, lty = "dashed")
points(calif$Median_house_value, exp(preds.lm$fit), pch = 16, cex = 0.1)
```

#fig("8.2", [实际的房价中位数（横轴）与线性模型的预测值（黑点）的对比，外加正负两个预测标准误（灰色竖条）。虚线表示实际价格与预测价格相等的位置。这里 `predict` 同时给出每个点的拟合值以及该预测的标准误。（若不提供 `newdata` 参数，`predict` 默认使用估计 `calif.lm` 时所用的数据，而这正是我们想要的。）预测值经过指数化处理，以便与原始数值可比（也因为用美元比用对数美元更容易理解）。], image("figures/fig_8_2.png", width: 86%))

```r
plot(calif$Median_house_value, exp(preds.gam$fit), type = "n", xlab = "Actual price ($)",
   ylab = "Predicted ($)", main = "First additive model", ylim = c(0, exp(max(predlims.gam))))
segments(calif$Median_house_value, exp(predlims.gam[, "lower"]), calif$Median_house_value,
   exp(predlims.gam[, "upper"]), col = "grey")
abline(a = 0, b = 1, lty = "dashed")
points(calif$Median_house_value, exp(preds.gam$fit), pch = 16, cex = 0.1)
```

#fig("8.3", [可加模型下实际价格与预测价格的对比，同图 8.2。注意，`gam()` 返回的模型的 `sig2` 属性是回归曲面周围噪声方差的估计（$sigma^2"".$], image("figures/fig_8_3.png", width: 86%))

#fig("8.4", [可加模型估计出的偏响应函数，阴影区域表示 $± 2$ 个标准误。横轴上的刻度线标出了输入变量的观测值（即 #strong[地毯图]）；注意，观测值较少的地方误差条更宽。若设置 `pages=0`（默认值），则会生成八幅独立的图，并提示用户逐幅查看。设置 `scale=0` 则让每幅图拥有各自的纵轴刻度；默认做法是强制它们共用同一刻度。最后请注意，这里的纵轴是对数刻度。], image("figures/fig_8_4.png", width: 86%))

```r
plot(calif.gam2, scale = 0, se = 2, shade = TRUE, resid = TRUE, pages = 1)
```

#fig("8.5", [`addfit2` 的偏响应函数与偏残差，同图 8.4。经度与纬度的联合平滑结果见后续各图，此处它是一团无法辨认的乱麻。此处使用的绘图选项见 `help(plot.gam)`。], image("figures/fig_8_5.png", width: 86%))

```r
plot(calif.gam2, select = 10, phi = 60, pers = TRUE, ticktype = "detailed", cex.axis = 0.5)
```

#fig("8.6", [经度与纬度联合平滑的结果。], image("figures/fig_8_6.png", width: 86%))

```r
plot(calif.gam2, select = 10, se = FALSE)
```

#fig("8.7", [经度与纬度联合平滑的结果。设置 `se=TRUE`（默认值）会以多种颜色为等高线添加标准误。再次注意，这些数值是对数单位。], image("figures/fig_8_7.png", width: 86%))

```r
par(mfrow = c(2, 2))
calif.breaks <- graymapper(calif$Median_house_value, pch = 16, xlab = "Longitude",
   ylab = "Latitude", main = "Data", break.by = "quantiles")
graymapper(exp(preds.lm$fit), breaks = calif.breaks, pch = 16, xlab = "Longitude",
   ylab = "Latitude", legend.loc = NULL, main = "Linear model")
graymapper(exp(preds.gam$fit), breaks = calif.breaks, legend.loc = NULL, pch = 16,
   xlab = "Longitude", ylab = "Latitude", main = "First additive model")
graymapper(exp(preds.gam2$fit), breaks = calif.breaks, legend.loc = NULL, pch = 16,
   xlab = "Longitude", ylab = "Latitude", main = "Second additive model")
par(mfrow = c(1, 1))
```

#fig("8.8", [实际价格（左上），以及线性模型（右上）、纯可加模型（左下）和含经纬度交互作用的可加模型（右下）所预测价格的地图。分类依据是实际价格的十分位数。], image("figures/fig_8_8.png", width: 86%))

#fig("8.9", [实际住房价值（左上），以及三个模型的残差。（所有残差均采用相同的颜色编码绘制。）注意，线性模型和不含空间交互作用的可加模型都会系统性地错误估计城市地区的房价。含空间交互作用的模型在使误差呈随机散布方面表现好得多，但也远非完美。——你会如何绘制回归误差大小的地图？], image("figures/fig_8_9.png", width: 86%))

== 8.5 交互作用项与展开

思考可加模型以及（可能）纳入交互作用项的一种方式，是设想对真实回归函数做某种泰勒级数或幂级数展开。零阶展开就是一个常数：

#deq("8.14")[$mu(x) ≈ alpha$]

此处应使用的最佳常数就是 $bb(E) [Y ].$（如往常一样，这里的“最佳”是在均方意义下而言的。）纯可加模型则对应于一阶展开：

#deq("8.15")[$mu(x) ≈ alpha + sum_(j=1)^(p) f_j(x_j)$]

当我们进行二阶展开时，双向交互作用便出现了：

#deq("8.16")[$mu(x) ≈ alpha + sum_(j=1)^(p) f_j(x_j) + sum_(j=1)^(p) sum_(k=j+1)^(p) f_(j k)(x_j,x_k)$]

（为什么我把 $k$ 限制为从 $j$ + 1 取到 $p$，而不是从 1 取到 $p$？）当然，我们会要求对所有 $j,k.$ 都有 $bb(E) [f_(j k)(X_j,X_k)]$ = 0。如果想在 R 中估计这些项，使用 `mgcv`，我们可以用语法 `s(xj, xk)` 或 `te(xj, xk)`。前者在 ($x_j,x_k""$ 平面上拟合薄板样条，适用于这些变量以相近的尺度测量、从而各方向上的曲率具有可比性的情形。后者使用沿各坐标方向的平滑样条的张量积，更适用于测量尺度差异很大的情形#footnote[关于薄板样条与张量积样条的区别，见 $§7.4.$。如果我们想让连续变量 $x j$ 与分类变量 $x k,""$ 交互，`mgcv` 的语法是 `s(xj, by=xk)` 或 `te(xj, by=xk)`。$-4/(4+q)$]。

这里存在一个重要的不确定性：对于任一$j,""$及其可加的部分响应函数 $f_j,""$，我可以取它的任意一个交互作用项，令 $f_(j k)^'$($x_j,x_k""$ = $f_(j k)(x_j,x_k) +""$ $f_j(x_j)$ 且 $f_j^'(x_j)$ = 0，从而在所有情形下都得到完全相同的预测。这与一阶函数可以加减常数、只要对截距项做相应改动即可的情形是平行的。因此，我们需要以类似的方式固定双向交互作用函数。

一种自然的做法是要求二阶 $f_(j k)$ 函数与一阶函数 $f_j$ 和 $f_k;""$ 不相关（即“正交”），这类似于要求所有一阶函数的期望都为零。这样，$f_(j k)$ 就表示对响应变量的纯交互作用贡献，这是可加项所无法刻画的。如果这正是我们想要的，那么在 `mgcv` 中最合适的语法是 `ti`，它专门将一阶项与更高阶项分离开来，例如 `ti(xj) + ti(xk) + ti(xj, xk)` 会估计三个函数，分别对应可加贡献及其交互作用。

另一种做法是直接选定某个特定的$f_(j k),""$，并把$f_j$吸收进去。此时模型形如

#deq("8.17")[$mu(x) ≈ alpha + sum_(j=1)^(p) sum_(k=j+1)^(p) f_(j k)(x_j,x_k)$]

如果我们明确不希望对某些预测变量设置可加项或交互项，还可以将这两种方法混合使用。我在前面就是这么做的：对纬度和经度估计了一个单一的二阶平滑项，而两者都没有可加成分。

当然，双向交互作用并没有什么特殊之处。如果你好奇三项交互项会是什么样子，而且幸运地拥有适合拟合它的数据，你完全可以尝试

#deq("8.18")[$mu ≈ alpha + sum_(j=1)^(p) f_j(x_j) + sum_(j=1)^(p) sum_(k=j+1)^(p) f_(j k)(x_j,x_k) + sum_(j,k,l) f_("jkl")(x_j,x_k,x_l)$]

（最后一项的下标应该怎么排？）更大胆的组合当然也是可能的，只是它们往往会变成一团代数与下标的乱麻。

几何解释 把回归函数想象成 living 在一个巨大的（无穷维）函数向量空间中，往往是很方便的。在这个空间里，常函数构成一个线性子空间#footnote[因为若 $f$ 和 $g$ 是两个常函数，则对任意实数 $a$ 和 $b.$，$a f$ +$b g$ 也是常函数]，于是我们可以问：真实回归

函数到该子空间上的投影是什么；这将是把 $mu$ 作为常数的最佳近似。这当然就是期望值。所有 $p$ 个变量的可加函数同样构成一个线性子空间#footnote[推理方式与上一条脚注平行同理。]，因此式 8.15 的右端就是 $mu$ 到该空间上的投影，依此类推。当我们坚持要求高阶交互函数与可加函数不相关时，我们实际上是在取 $mu$ 到所有与可加函数 #emph[正交] 的函数空间上的投影。

交互作用项的选择 交互作用项存在两个问题。首先，维数灾难卷土重来：$q$ 阶交互作用项将以 $O(n)$) 的速度收敛，因此它们可能主导整体的不确定性。其次，可能的交互作用非常多（实际上有 $(""^p_q),""$ 个），要把它们全部拟合出来在时间和数据上都非常苛刻，而且难以解释。因此，正如在线性模型中那样，根据领域知识或对可加模型残差的考察来有选择地纳入交互作用，往往是很有意义的。

变系数模型 在某些情形下，人们喜欢使用如下形式的模型

#deq("8.19")[$mu(x) =alpha + sum_(j=1)^(p) x_j f_j(x_(-j))$]

其中 $f_j$ 是非 $j$ 预测变量（或其某个子集）的函数。这些变系数函数显然是通常那类可加模型的一个子集，但在某些场合它们具有一定的科学依据#footnote[在放弃使用纯线性模型时，它们还可以充当一种“过渡性对象”。]。在 `mgcv` 中可以通过 `by` 选项方便地估计它们，例如 `s(xk, by=xj)` 将估计形如 $x_j f(x_k).^(16)$ 的项

== 8.6 结束语：建模建议

凭借现代的计算能力，真正适合做线性回归而非拟合可加模型的情形已经寥寥无几。事实上，偏好线性模型似乎只有两个充分的理由。1. 我们的数据分析由一个可信的科学理论所指导，该理论断言我们所测量的变量之间存在线性关系（而非其他变量，我们的观测量只是那些变量的不完美代理）。

（承上）我们所测量的变量之间存在线性关系（而非其他变量，我们的

观测量只是那些变量的不完美代理）。2. 我们的数据集规模庞大，以至于拟合和存储可加模型（而非线性模型）所需的额外处理时间或额外

计算机内存

高得令人望而却步。即便第一种理由成立，我们有充分的理由相信某个线性理论，真正科学的做法也应该是检验线性性，即拟合一个灵活的非线性模型，看它是否接近线性。（我们将在第 9 章看到基于这一想法的正式检验。）即便第二种理由成立，我们也想知道使用线性预测变量会引入多大的偏差，这可以通过随机抽取一个规模小到我们能够处理的数据子集并拟合可加模型来实现。

在统计软件用户拟合线性模型的绝大多数情形中，这两种理由都不成立：理论并未告诉我们应当期待线性关系，机器也没有迫使我们使用它。此时使用线性回归的唯一理由，不过是用户知道如何输入 `lm` 而不知道如何输入 `gam`。如今你已经知道得更多了，可以把这个道理传播出去。

== 8.7 延伸阅读

编写了 `mgcv` 软件包的 Simon Wood 有一本关于可加模型及其推广的佳作，即 Wood (2006)；就本书这个层次而言，它是你获取进一步信息的最佳资料。Buja et al. (1989) 则更深入地探讨了若干理论问题。

$§8.5$ 的这种展开有时被称为“函数方差分析”或“函数 ANOVA”。要把这些想法严格化，需要探究无穷维函数空间（“希尔伯特空间”）的某些几何性质。关于这一统计主题的处理，参见 Wahba (1990)；关于希尔伯特空间的经典入门，参见 Halmos (1957)。

历史注记 Ezekiel (1924) 似乎是最早提倡将可加模型作为一种一般方法发表的文献，他称之为“曲线多元相关”。他的论文完整地包含了在模拟数据（答案已知）和真实数据（来自经济学）上的算例#footnote[“这些曲线中的每一条都阐明并印证了理论经济分析所得出的结论。同样重要的是，它们对这些关系给出了明确的定量表述。这种……曲线多元相关方法使我们能够在分析实际发生的事情时，就像在复杂的理论推理中一样，运用经济学家最钟爱的工具——#emph[caeteris paribus]（其他条件不变）”（第 453 页）。（另见习题 8.4。）]。他明确指出，任何合理的平滑或回归技术都可以用来求出我们所说的偏响应函数。他还给出了一个估计整体模型的逐次逼近算法：先对所有偏响应给出一个初始猜测；画出所有偏残差；同时修正各偏响应；然后重复。这与回代拟合的不同之处在于，偏响应函数是在每一轮循环中并行更新的，而不是依次进行。这是一个细微的差别，Ezekiel 的方法通常也能奏效，但在预测变量相关时可能遇到麻烦，而回代拟合则不会。

Gauss-Seidel 或后向拟合算法由 Gauss 在19世纪初研究线性模型的最小二乘估计时发明；他在给学生们的信中提到了它，把它描述为可以“在半睡半醒时”做的事情，但从未发表。Seidel 于1874年给出了首个公开发表的版本。（关于这段历史，见 Benzi 2009。）我不确定加性统计模型与后向拟合之间的联系是何时建立的。

== 习题

8.1 用宾夕法尼亚州房价数据重复对加州房价所做的分析。哪些

偏响应函数可以合理地期望保持不变？它们确实如此吗？

#deq(none)[$("How" "can" "you" t ℓ?)$]

8.2#emph[可加性？] 对一般的 $p,""$，令 $""||arrow(x)||""$ 为向量$arrow(x).$ 的（普通欧几里得）长度。是否

#deq(none)[$"this" a n "additive" "function" o f "the"("ordinary","Cartesian")"coordinates"?I s||arrow(x)||""^2 a n "additive" \ "function"?||arrow(x) -arrow(x)||"for" a "fixed" arrow(x)?||arrow(x) -arrow(x)||""^2? \ 0 0 0$]

8.3#emph[可加性与平行性] 

#deq(none)[$1. "Take" "any" "additive" "function" f o f p "arguments" x 1,x 2,... x p. "Fix" a "coordinate" "index" i "and" \ a "real" "number" c. "Prove" "that" f(x 1,x 2,... x_i,... x p)-f(x 1,x 2,... x_(i +)c,... x p) "depends" \ "only" o n x_i "and" c,"and" "not" o n "the" "other" "coordinates". \ 2. "Suppose" p=2,"and" "continue" t o "assume" f i s "additive". "Consider" "the" "curve" "formed" b y \ "plotting" f(x 1,x 2)"against" x 1 "for" a "fixed" "value" o f x 2, "and" "the" "curved" "formed" b y "plotting"$]

#deq(none)[$f(x,x)"against" x "with" x "fixed" a t a ∂"erent" "value","say" x^'. "Prove" "that" "the" "curves" \ 1 2 1 2 2$]

相互平行，即二者之间的竖直距离为常数。

#deq(none)[$3. "For" "general" p "and" "additive" f,"consider" "the" "surfaces" "formed" b y "the" f b y "varying" "all" "but"$]

其中一个坐标。证明这些曲面总是彼此平行。

4. 逆命题成立吗？也就是说，回归曲面相互平行是否蕴含可加模型？

8.4#emph[可加性与偏导数] 

#deq(none)[$1. "Suppose" "that" "the" "true" "regression" "function" mu i s "additive", "with" "partial" "response" "functions" \ f_j. "Show" "that" frac(∂mu, ∂x j) = frac(d, d x) f_j(x_j),s o "that" "each" "partial" "derivative" i s a "function" o f "that"$]

仅该坐标的函数。

#deq(none)[$2.("Much" "harder")"Suppose" "that","for" "each" "coordinate" x_j,"there" i s "some" "function" g_j o f x_j \ "alone" "such" "that" frac(∂mu, ∂x j) =g_j(x_j). I s mu "necessarily" "additive"?$]

8.5 假设可加模型成立，即 $""_Y$ =$""_(alpha +)product_(p j=1)_(f j(X j) +epsilon,)$，其中 $""_(alpha =)E E_([Y ],)$

#deq(none)[$bb(E)[f_j(X_j)]= 0 "for" "each" j,"and" bb(E) [epsilon|X=x] = 0 "for" "all" x. \_(1. "Foreachj","letmuj"(x j) =)bb(E)[""_(Y |X j=x j)]_(. "that") \ mu_j(x_j) =alpha +f_j(x_j) + sum_(k=j)^("Show") bb(E)[""_(f k(X k)|X j=x j)] \ 2. "Show" "that" "if" X_k i s "statistically" "independent" o f X_j,"for" "all" k=j,"then" mu_j(x_j) -alpha= \ f j(x j). \ 3. "Does" "the" "conclusion" o f "Exercise" 22 "still" "hold" "if" "one" o r "more" o f "the" X_k s i s "statistically" \ "dependent" o n X j?"Explain" "why" "this" "should" b e "the" "case",o r "give" a "counter"-"example" t o$]

证明它并不成立。提示：所有线性模型都是可加模型，所以如果该命题对所有可加模型成立，

那么它对所有线性模型也成立。它对所有线性模型都成立吗？

