// 自动生成：appJ
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 附录 J　编写 R 函数

阅读、理解、修改并编写简单代码的能力，是现代数据分析的一项基本技能。针对特定用途的高质量软件已经有很多，你可以而且应该使用它们，但统计学家需要理解这些软件是如何工作的，根据自身需要加以调整，重新组合已有的代码，并在必要时构建自己的工具。只会运行现成程序的人不是数据分析者，而只是一台自己并不理解的机器的人机接口。

幸运的是，编写代码其实并不难，在 R 中尤其如此。它所需要的只是逻辑思考的自律和反复练习的耐心。本附录试图从最基础开始说明其中涉及的内容。对许多学生来说这些内容是多余的，但应广大读者的要求仍收录于此。

== J.1 函数

R 中的编程是围绕函数组织起来的。大家都知道数学函数是什么，比如 log$x$、$phi(z)$ 或 sin$theta:$，它是一条规则，接受一些输入并给出确定的输出。R 中的函数和数学函数一样，接受零个或多个输入（也称为参数），并返回一个输出。输出是通过一系列基于输入的计算得到的，这些计算我们在函数体中指定。当计算机按照我们的指令行事时，它可能还会对系统做其他事情；这些称为副作用。（在 R 中，最常见的副作用大概是在屏幕上绘制或更新图形。）函数的基本声明或定义如下所示：

```r
my.function <- function(argument.1, argument.2, ...) {
  # clever manipulations of arguments
  return(the.return.value)
}
```

严格来说，我们通常并不需要 `return()` 命令；没有它，函数将返回它最后求值的结果。不过，显式写出通常更清楚，而且不会有坏处。

我们编写函数，是因为我们常常发现自己在命令行中重复同样的步骤序列，也许只有细微变化。把该序列绑定成一个完整的过程——函数——可以节省我们的脑力，这样我们就能把函数作为一个整体来思考，而不是逐个步骤思考。它还能减少错误，因为每次调用同一个函数时，我们不必担心漏掉某一步，也不必担心是否忘了修改第三步以与第二步保持一致，等等。

== J.2 第一个例子：Pareto 分位数

让我给出一个非常具体的例子。在第 6 章中，我提到了 Pareto #strong[分布]，其概率密度函数为

#deq("J.1")[$(""_(-alpha) \ f(x;alpha,x) = frac(alpha-1, x 0) frac(x, 0^(x 0)) x >=x_0 \ 0 \ x<x_0)$]

因此，CDF 为

#deq("J.2")[$""_(-alpha+1) \ F(x;alpha,x_0) = 1 - frac(x, x_0)$]

而分位数函数为

#deq("J.3")[$Q(p;alpha,x) =x(1 -p)^(-) frac(1, alpha-1) \ 0 0$]

假设我想求一个参数为 $alpha$ = 2$.33$ 和 $x_0$ = 6$× 10^8.$ 的帕累托分布的中位数，我可以在 R 中这样做：

```r
6e8 * (1-0.5)^(-1/(2.33-1))
## [1] 1010391288
```

如果我决定要同一分布的第 40 百分位数，可以这样做：

```r
6e8 * (1-0.4)^(-1/(2.33-1))
## [1] 880957225
```

#deq(none)[$×^6$]

如果我决定把指数提高到 2.5，把阈值降低到 1 10，并询问第 92 百分位数，我同样可以做到：

```r
1e6 * (1-0.92)^(-1/(2.5-1))
## [1] 5386087
```

但完全手工做这些相当烦人，而且总有一天我会出错，比如说，本想输入 `^` 却打成了别的。我会写一个函数替我完成这件事，这样我就只有一个地方可能犯错：

```r
# Calculate quantiles of the Pareto distribution
# Inputs: desired quantile (p)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: the pth quantile
qpareto.1 <- function(p, exponent, threshold) {
  q <- threshold*((1-p)^(-1/(exponent-1)))
  return(q)
}
```

函数的名字就是赋值语句 `<-` 左边的部分，而声明（以 `function` 开头）在右边。（我把它命名为 `qpareto.1`，以便与后面的修改版本区分开。）`function` 后面括号中的三个项就是 `qpareto` 的参数——即它需要处理的输入。函数体就像我们会在命令行中输入的某段 R 代码，只不过要先给参数赋值。最后一行明确地告诉函数它的输出（即返回值）应该是什么。当然，这里的函数体计算的是在我们指定的指数和阈值下 Pareto 分布的 p 分位数。

当我在命令行中输入上面定义 `qpareto.1` 的代码时，R 只是接受它而不输出任何内容。它把这看作是给名字 `qpareto.1` 赋了某个值，而赋值成功时并不产生输出，就像我输入 `alpha <- 2.5` 一样。

然而，成功创建一个函数只意味着我们没有在语法上犯大错。我们仍应检验它是否正确工作，方法是用那些我们已经通过其他途径知道输出应该是什么的参数值来调用这个函数。我刚才已经计算了三个 Pareto 分布的分位数，所以让我们看看能否复现它们。

```r
qpareto.1(p=0.5,exponent=2.33,threshold=6e8)
## [1] 1010391288
qpareto.1(p=0.4,exponent=2.33,threshold=6e8)
## [1] 880957225
qpareto.1(p=0.92,exponent=2.5,threshold=1e6)
## [1] 5386087
```

这样看来，我们的第一个函数似乎工作正常。

== J.3 调用其他函数的函数

如果我们考察其他分位数函数（例如 `qnorm`），会发现它们大多接受一个名为 `lower.tail` 的参数，用于控制 $p$ 是来自下尾还是上尾的概率。`qpareto.1` 隐含地假定它是下尾概率，但让我们加上改变这一设定的功能。

```r
# Calculate quantiles of the Pareto distribution
# Inputs: desired quantile (p)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
  # flag for whether to give lower or upper quantiles (lower.tail)
# Outputs: the pth quantile
qpareto.2 <- function(p, exponent, threshold, lower.tail=TRUE) {
  if(lower.tail==FALSE) {
   p <- 1-p
  }
  q <- threshold*((1-p)^(-1/(exponent-1)))
  return(q)
}
```

在函数声明中，如果一个参数后面跟着 `=` 和一个表达式，那么该表达式就设定了这个参数的默认值，即除非被显式覆盖，否则将使用的值。`lower.tail` 的默认值是 TRUE，因此除非被显式地设为 false，我们将假定 `p` 是从 $-∞$ 向上计数的概率。

`if` 命令是一种控制结构——如果括号中的条件为真，则执行后面花括号中的命令；否则不执行。由于下尾概率与上尾概率之和必为 1，所以如果我们得到的是上尾概率，只需先求出下尾概率，然后照旧进行即可。

让我们试一试：

```r
qpareto.2(p=0.5,exponent=2.33,threshold=6e8,lower.tail=TRUE)
## [1] 1010391288
qpareto.2(p=0.5,exponent=2.33,threshold=6e8)
## [1] 1010391288
qpareto.2(p=0.92,exponent=2.5,threshold=1e6)
## [1] 5386087
qpareto.2(p=0.5,exponent=2.33,threshold=6e8,lower.tail=FALSE)
## [1] 1010391288
qpareto.2(p=0.92,exponent=2.5,threshold=1e6,lower.tail=FALSE)
## [1] 1057162
```

第一：`qpareto.2` 在 `lower.tail` 被显式设为 true 时给出的答案，与我们之前从 `qpareto.1` 得到的结果一致。第二和第三：`lower.tail` 的默认值有效，并且在另外两个参数取不同值时都有效。第四和第五：把 `lower.tail` 设为 `FALSE` 也能正确工作（因为第 50 百分位数无论从上方还是下方算都相同，但第 92 百分位数则不同，且从上方算出的值比从下方算出的小）。

函数 `qpareto.2` 等价于：

```r
# Calculate quantiles of the Pareto distribution
# Inputs: desired quantile (p)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
  # flag for whether to give lower or upper quantiles (lower.tail)
# Outputs: the pth quantile
qpareto.3 <- function(p, exponent, threshold, lower.tail=TRUE) {
  if(lower.tail==FALSE) {
   p <- 1-p
  }
  q <- qpareto.1(p, exponent, threshold)
  return(q)
}
```

当 R 尝试执行这段代码时，它会在工作区中查找名为 `qpareto.1` 的函数。如果我们已经定义了这样一个函数，R 就会用我们提供的参数来执行它，而`q` 将成为 `qpareto.1` 所返回的任何结果。当我们把上面关于`qpareto.3` 的函数定义交给 R 时，它并不会检查 `qpareto.1` 是否存在——它只需在运行时存在即可。如果 `qpareto.1` 发生变化，`qpareto.3` 的行为也会随之改变，而#emph[我们无需重新定义] `qpareto.3`。

这极为有用。它意味着我们可以把编程问题高效地分解成更小的任务。如果我在编写 `qpareto.1` 时犯了错误，那么当我修正它时，`qpareto.3` 也会自动得到修正——任何其他调用 `qpareto.1`（或 `qpareto.3`）的函数同样如此。如果我发现了计算分位数更高效的方法并修改了 `qpareto.1`，这些改进同样会传递给所有其他部分。而当我编写 `qpareto.3` 时，我不必操心`qpareto.1` 是如何工作的，只需假定它能以某种方式满足我的需求即可。

=== J.3.1 参数的合理性检查

编写函数时，在执行可能冗长复杂的计算之前先检查参数是否合理，是一种良好的习惯，尽管并非严格必要。例如，对于 Pareto 分位数函数，$p$ 必须位于 \[0$"", 1"",""$ 指数 $alpha$ 必须至少为 1，阈值 $x_0$ 必须为正，否则该数学函数就根本没有意义。

下面是检查所有这些要求的方法：

```r
# Calculate quantiles of the Pareto distribution
# Inputs: desired quantile (p)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
  # flag for whether to give lower or upper quantiles (lower.tail)
# Outputs: the pth quantile
qpareto.4 <- function(p, exponent, threshold, lower.tail=TRUE) {
  stopifnot(p >= 0, p <= 1, exponent > 1, threshold > 0)
  q <- qpareto.3(p,exponent,threshold,lower.tail)
  return(q)
}
```

如果其所有参数并非都取值为 `TRUE`，函数`stopifnot` 就会带着一条错误信息中止代码的执行。但如果所有这些条件都得到满足，R 就会继续执行下一条命令，在这里恰好是运行 `qpareto.3`。当然，我也可以把对参数的检查直接写进后者之中。

让我们看看它的实际效果：

```r
qpareto.4(p=0.5,exponent=2.33,threshold=6e8,lower.tail=TRUE)
## [1] 1010391288
qpareto.4(p=0.92,exponent=2.5,threshold=1e6,lower.tail=FALSE)
## [1] 1057162
qpareto.4(p=1.92,exponent=2.5,threshold=1e6,lower.tail=FALSE)
## Error in qpareto.4(p = 1.92, exponent = 2.5, threshold = 1e+06, lower.tail = FALSE):
p <= 1 is not TRUE
qpareto.4(p=-0.02,exponent=2.5,threshold=1e6,lower.tail=FALSE)
## Error in qpareto.4(p = -0.02, exponent = 2.5, threshold = 1e+06, lower.tail = FALSE):
p >= 0 is not TRUE
```

```r
qpareto.4(p=0.92,exponent=0.5,threshold=1e6,lower.tail=FALSE)
## Error in qpareto.4(p = 0.92, exponent = 0.5, threshold = 1e+06, lower.tail = FALSE):
exponent > 1 is not TRUE
qpareto.4(p=0.92,exponent=2.5,threshold=-1,lower.tail=FALSE)
## Error in qpareto.4(p = 0.92, exponent = 2.5, threshold = -1, lower.tail = FALSE):
threshold > 0 is not TRUE
qpareto.4(p=-0.92,exponent=2.5,threshold=-1,lower.tail=FALSE)
## Error in qpareto.4(p = -0.92, exponent = 2.5, threshold = -1, lower.tail = FALSE):
p >= 0 is not TRUE
```

前两行给出的结果与我们之前的函数相同——这是应该的，因为所有参数都在有效范围内。第三、四、五、六行都表明，当 `stopifnot` 中的某个条件被违反时，`qpareto.4` 会带着错误信息停止运行。注意，错误信息会指出是哪个条件被违反了。第七行显示了这种方法的一个局限：参数违反了两个条件，但 `stopifnot` 的错误信息只会提到第一个。（另一个违反是什么？）

== J.4 函数的分层与调试

函数可以调用函数，被调用的函数又可以调用其他函数，如此可以无限进行下去。为了说明这一点，我将编写一个生成 Pareto 分布随机数的函数，使用来自 $§5.2.2.3.$ 的“分位数变换”方法。它首先在 \[0$"", 1"",""$ 上生成一个均匀随机数 $U$，然后返回 $Q(U),""$，其中 $Q$ 是目标分布的分位数函数。

#strong[第一个版本包含一个故意设置的错误]，我将演示如何追踪并修复它。

```r
# Generate random numbers from the Pareto distribution
# Inputs: number of random draws (n)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: vector of random numbers
rpareto <- function(n,exponent,threshold) {
  x <- vector(length=n)
  for (i in 1:n) {
   x[i] <- qpareto.4(p=rnorm(1),exponent=exponent,threshold=threshold)
  }
  return(x)
}
```

注意，这会调用`qpareto.4`，而`qpareto.4`会调用`qpareto.3`，`qpareto.3`又会调用`qpareto.1`。

它不起作用：

```r
rpareto(10)
## Error in qpareto.4(p = rnorm(1), exponent = exponent, threshold = threshold): p
>= 0 is not TRUE
```

这是一条令人费解的错误信息——表达式 `exponent` $"">$ 1 从未在 `rpareto` 中出现过！这个错误来自执行链的更深处。我们可以用 `traceback()` 函数来查看错误发生的位置，该函数会给出导致最近一次错误的函数调用链#footnote[对于 knitr\/R Markdown 用户：`traceback` 是若干交互性很强的命令之一，这些命令在 knitr 中无法正常工作。这算不上多大损失，因为它用于调试，而你不应该在报告中进行调试。]：

```r
<<wrapper=TRUE, eval=FALSE>>=
traceback()
## 3: stopifnot(p >= 0, p <= 1, exponent > 1, threshold > 0) at #2
## 2: qpareto.4(p = rnorm(1), exponent = exponent, threshold = threshold) at #4
## 1: rpareto(10)
@
```

`traceback()` 以相反顺序输出导致错误的函数调用序列，因此编号为 `1` 的最后一行才是我们在命令行中实际输入的内容。这告诉我们，当`qpareto.4`尝试检查 quantile 函数的参数时发生了错误。而发生这种情况的原因是，我们没有向`qpareto.4`提供`exponent`的任何值。而发生这种情况的原因在于，我们在调用`rpareto`时没有把`exponent`的任何值作为显式参数传给它，而且我们的定义也没有设置默认值。

让我们再试一次。

```r
rpareto(n=10,exponent=2.5,threshold=1)
## Error in qpareto.4(p = rnorm(1), exponent = exponent, threshold = threshold): p
>= 0 is not TRUE
<<wrapper=TRUE, eval=FALSE>>=
traceback()
## 3: stopifnot(p >= 0, p <= 1, exponent > 1, threshold > 0) at #2
## 2: qpareto.4(p = rnorm(1), exponent = exponent, threshold = threshold) at #4
## 1: rpareto(n = 10, exponent = 2.5, threshold = 1)
@
```

这是进步！`qpareto.4` 中的 `stopifnot` 至少能够对所有条件求值——只是其中一个条件恰好为假。那么问题在于，传给 `qpareto.4` 的 `p` 是负值。这说明问题出在 `rpareto.1` 中设置 `p` 的那部分。看看那里，

```r
p = rnorm(1)
```

罪魁祸首很明显：我愚蠢地写成了 `rnorm`，它生成高斯随机数，而我本意是写`runif`，它生成均匀随机数。#footnote[其实我在 2004 年第一次写这个函数时就犯过一模一样的错误。] 

显而易见的修正就是把 `rnorm` 替换为 `runif`：

```r
# Generate random numbers from the Pareto distribution
# Inputs: number of random draws (n)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: vector of random numbers
rpareto <- function(n,exponent,threshold) {
  x <- vector(length=n)
  for (i in 1:n) {
   x[i] <- qpareto.4(p=runif(1),exponent=exponent,threshold=threshold)
  }
  return(x)
}
```

我们来看看这些是否足以修正问题，或者我是否还有其他错误：

```r
rpareto(n=10,exponent=2.5,threshold=1)
##  [1] 1.065780 7.478095 1.098797 1.646324 2.183139 4.160393 1.778903 4.145061
##  [9] 2.166091 1.300081
```

这个函数至少能返回数值，而不是报错！但这些值对吗？

我们不能指望随机数生成器总是给出相同的结果，因此我无法像检查 `qpareto.1` 那样，把该函数与直接计算的结果相互核对。（实际上，检验随机数生成器的一种方法，就是确认它运行两次时不会给出完全相同的结果！）所有数值都大于 `threshold`，这至少令人鼓舞，但这算不上什么像样的检验。不过，既然这是一个随机数生成器，如果我用它生成大量随机数，输出的分位数应当接近理论分位数，而理论分位数我是知道如何计算的。

```r
r <- rpareto(n=1e4,exponent=2.5,threshold=1)
qpareto.4(p=0.5,exponent=2.5,threshold=1)
## [1] 1.587401
quantile(r,0.5)
##     50%
## 1.609456
qpareto.4(p=0.1,exponent=2.5,threshold=1)
## [1] 1.072766
quantile(r,0.1)
##     10%
## 1.074571
qpareto.4(p=0.9,exponent=2.5,threshold=1)
## [1] 4.641589
quantile(r,0.9)
##     90%
## 4.744159
```

这看起来相当不错。图 J.1 展示了将所有理论百分位数与模拟百分位数进行比较的图形，证实了我们上面选取特定百分位数并非只是碰巧而已。

```r
simulated.percentiles <- quantile(r,(0:99)/100)
theoretical.percentiles <- qpareto.4((0:99)/100,exponent=2.5,threshold=1)
plot(theoretical.percentiles,simulated.percentiles)
abline(0,1)
```

#fig("J.1", [$alpha = 2.5,""$ $x_0$ = 1 的 Pareto 分布的理论百分位数，以及用 `rpareto` 函数从该分布模拟得到的 104 个值组成的样本的经验百分位数。（实线是 $x =y$ 对角线，供视觉参照。）], image("figures/fig_J_1.png", width: 86%))

=== J.4.1 再谈调试

凡是自己写代码的人都要花大量时间调试。下面是一些让调试更容易、更少痛苦的指导原则。

== 刻画错误

当我们写的代码不能实现我们想要的功能时，就出现了错误（bug）。要修复它，确切地知道自己看到的是什么错误会大有帮助。第一步是让错误可复现。重新运行同样的代码和数值时，是否总能得到同样的错误？在一个干净的 R 环境中启动同样的代码，是否也会发生同样的事情？一旦能够复现错误，我们就要描绘它的边界。输入可以改动多大程度仍得到同样的错误？得到的是不同的错误吗？对于哪些输入（如果有的话）错误会消失？错误有多大？

== 定位错误

问题可能是一种弥漫性的、无处不在的错误，但通常它更加局部化，只涉及几行甚至一行代码；知道错误在哪里会很有帮助！我们在上面已经见过一些定位错误的工具：`traceback()` 和 `stopifnot()`。另一个非常有用的方法是添加 `print` 语句，让我们的函数在运行过程中输出关于计算进度、所选变量等信息的消息，

运行时随时报告；`warning` 命令也可以达到几乎相同的效果。

== 修复错误

一旦知道了哪里出了问题以及问题出在哪里，通常就不难发现错误所在——要么是语法错误（比如 `=` 与 `==` 之别），要么是逻辑错误。尝试一个修复方案，看看是否有所改善。之前引发错误的输入现在能正常运行了吗？你是否得到了不同的错误？

== J.5 自动化重复操作与传递参数

图 J.1 中理论分位数与模拟分位数吻合得很好，但并非完美。一方面，这可能表明存在某个不易察觉的错误。另一方面，也可能只是随机抽样噪声——毕竟，`rpareto` #emph[本来]就是随机数生成器。我们可以通过观察在不同次运行 `rpareto` 时，直线周围的偏差是否会有所不同，还是相反，它们全都偏向同一个方向，来检查这一点。我们完全可以像手工制作那张图那样，再手工制作许多张图，但既然我们几乎是在反复做完全相同的事情，那就写一个函数吧。

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: None
# Outputs: None
```

```r
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
pareto.sim.vs.theory <- function() {
  r <- rpareto(n=1e4,exponent=2.5,threshold=1)
  simulated.percentiles <- quantile(r,(0:99)/100)
  points(theoretical.percentiles,simulated.percentiles)
}
```

这个函数不返回任何内容。它所做的只是从与之前相同的帕累托分布中抽取一个新样本，重新计算模拟百分位数，并将它们添加到已有图形中——这是副作用的一个例子。还要注意，该函数假定 `theoretical.percentiles` 已经存在。（理论百分位数不需要随着每一次模拟抽样而变化，因此只计算一次是合理的。）

图 J.2 展示了我们如何用它生成多次模拟运行。我们可以看到，综观许多次模拟运行，分位数偏大的频率和幅度似乎与偏低的频率和幅度大致相当，这令人放心。

该图有一个不足之处：无法追踪同一次模拟中各点之间的联系。更一般地说，我们无法修改绘图属性，这多少有些恼人。这个问题很容易解决，只需修改函数使其能够传递参数即可：

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: Graphical arguments, passed to points()
# Outputs: None
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
pareto.sim.vs.theory <- function(...) {
  r <- rpareto(n=1e4,exponent=2.5,threshold=1)
  simulated.percentiles <- quantile(r,(0:99)/100)
  points(theoretical.percentiles,simulated.percentiles,...)
}
```

把省略号（`...`）放入参数列表，意味着我们可以给`pareto.sim.vs.theory.2`传入任意一组参数，但期望它将这些参数原样传给某个函数，而它会用`...`调用该函数——在这里，那就是`points`函数。图 J.3 展示了我们如何利用这一点：把图形参数传给`points`——特别是让它用线连接各点（`type="b"`）、改变点的形状（`pch=i`）以及线型（`lty=i`）。

这些图相当有说服力地表明，对于这些参数值，模拟没有出现严重问题。要检查其他参数设置，我同样可以手工重复所有这些步骤，也可以再写一个函数：

```r
# Check Pareto random number generator, by repeatedly generating random draws
  # and comparing them to theoretical quantiles
# Inputs: Number of random points to generate per replication (n)
  # exponent of distribution (exponent)
  # lower threshold of distribution (threshold)
  # number of replications to create (B)
# Outputs: None
```

```r
simulated.percentiles <- quantile(r,(0:99)/100)
theoretical.percentiles <- qpareto.4((0:99)/100,exponent=2.5,threshold=1)
plot(theoretical.percentiles,simulated.percentiles)
abline(0,1)
for (i in 1:10) { pareto.sim.vs.theory() }
```

#fig("J.2", [将多个模拟分位数值与理论分位数进行比较。], image("figures/fig_J_2.png", width: 86%))

```r
# Side-effects: Creates new plot, plots simulated points vs. theory
check.rpareto <- function(n=1e4, exponent=2.5, threshold=1, B=10) {
  # One set of percentiles for everything
  theoretical.percentiles <- qpareto.4((0:99)/100, exponent=exponent,
                                  threshold=threshold)
```

```r
simulated.percentiles <- quantile(r,(0:99)/100)
theoretical.percentiles <- qpareto.4((0:99)/100,exponent=2.5,threshold=1)
plot(theoretical.percentiles,simulated.percentiles)
abline(0,1)
for (i in 1:10) {
  pareto.sim.vs.theory(pch=i,type="b",lty=i)
}
```

#fig("J.3", [同图 J.2，但利用向子函数传递参数的功能来区分不同的模拟运行。], image("figures/fig_J_3.png", width: 86%))

```r
# Set up plotting window, but don't put anything in it:
plot(0,type="n", xlim=c(0, max(theoretical.percentiles)),
    # No more horizontal room than we need
```

```r
      ylim=c(0,1.1*max(theoretical.percentiles)),
      # Allow some extra vertical room for noise
      xlab="theoretical percentiles", ylab="simulated percentiles",
      main = paste("exponent = ", exponent, ", threshold = ", threshold))
  # Diagonal, for visual reference
  abline(0,1)
  for (i in 1:B) {
   pareto.sim.vs.theory(n=n, exponent=exponent, threshold=threshold,
                        pch=i, type="b", lty=i)
  }
}
```

R 会接受这个定义，但在我们重新定义之前，它不会正常运行

```r
pareto.sim.vs.theory to take the arguments n, exponent and threshold.5
```

看起来只要对旧定义做一处简单的修改就能解决问题：

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: Graphical arguments, passed to points()
# Outputs: None
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
pareto.sim.vs.theory <- function(n, exponent, threshold,...) {
  r <- rpareto(n=n, exponent=exponent, threshold=threshold)
  simulated.percentiles <- quantile(r, (0:99)/100)
  points(theoretical.percentiles, simulated.percentiles, ...)
}
```

定义好之后，这个检查函数似乎运行正常。下面的命令生成了图 J.4 中的图形，它看起来和手工绘制的图非常相似。（随机噪声意味着它不会完全相同。）显式地写出默认参数会得到相同的结果（未展示）。

```r
check.rpareto()
check.rpareto(n=1e4, exponent=2.5, threshold=1)
```

遗憾的是，改变参数后暴露出一个 bug（图 J.5）。注意，来自模拟的各点的纵坐标，其取值范围看起来与用于设置绘图窗口的理论分位数大致相同。但横坐标却几乎都一样（无论如何，其量级都在数百亿这一尺度上）。这是怎么回事？

所绘各点的横坐标在`pareto.sim.vs.theory.3`中设定：

```r
points(theoretical.percentiles, simulated.percentiles, ...)
```

这个函数是从哪里得到`theoretical.percentiles`的？由于该变量并未在函数内部赋值，R 会尝试根据上下文来确定它。因为`pareto.sim.vs.theory`是在命令行中定义的，R 用来解释它的上下文就是全局工作区——那里确实存在一个名为`theoretical.percentiles`的变量，是我在之前的绘图中手动设置的。所以

```r
5 Try running check.rpareto(), followed by warnings().
```

```r
check.rpareto()
```

#fig("J.4", [自动化检验`rpareto`。], image("figures/fig_J_4.png", width: 86%))

图 J.5 中#emph[所绘的]理论分位数全都太小了，因为它们对应的是阈值低得多的分布。

难道`check.rpareto`没有把它自己的值赋给`theoretical.percentiles`，并用它来设定绘图边界吗？是的，但那个赋值只在#emph[函数的上下文]中生效。函数内部的赋值作用域有限，不会影响更大范围上下文中的值。试试这个：

```r
x <- 7
x
```

```r
check.rpareto(n=1e4, exponent=2.33, threshold=9e8)
```

#fig("J.5", [`check.rpareto`中的一个缺陷。], image("figures/fig_J_5.png", width: 86%))

```r
## [1] 7
square <- function(y) { x <- y^2; return(x) }
square(7)
## [1] 49
x
## [1] 7
```

函数`square`将`x`赋为其参数的平方。这个赋值在函数作用域内有效，从返回值始终是参数的平方、而不是我们在全局命令行上下文中赋给`x`的值这一点就可以看出。然而，正如最后一行所示，这并不会覆盖那个全局值。#footnote[确实有一些技术可以让函数改变其作用域之外的赋值。它们既棘手又少见，除非你真正清楚自己在做什么，否则最好避免使用。（如果你觉得自己清楚，那你多半是错的。）] 

有两种方法可以解决这个问题。一种是重新定义`pareto.sim.vs.theory`来计算理论分位数：

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: Number of random points to generate (n)
  # exponent of distribution (exponent)
  # lower threshold of distribution (threshold)
  # graphical arguments, passed to points() (...)
# Outputs: None
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
pareto.sim.vs.theory <- function(n, exponent, threshold,...) {
  r <- rpareto(n=n, exponent=exponent, threshold=threshold)
  theoretical.percentiles <- qpareto.4((0:99)/100, exponent=exponent,
                                  threshold=threshold)
  simulated.percentiles <- quantile(r,(0:99)/100)
  points(theoretical.percentiles, simulated.percentiles, ...)
}
```

这样是可行的（现在试着运行`check.rpareto(1e4,2.33,9e8)`），但非常冗余——每次调用时，我们都在重新计算同样的百分位数，而这些百分位数我们已经在`check.rpareto`中计算过了。更简洁的解决方案是把理论百分位数向量作为`pareto.sim.vs.theory`的一个参数，并修改`check.rpareto`来提供它。

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: Graphical arguments, passed to points()
# Outputs: None
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
check.rpareto <- function(n=1e4,exponent=2.5,threshold=1,B=10) {
  # One set of percentiles for everything
  theoretical.percentiles <- qpareto.4((0:99)/100,exponent=exponent,
   threshold=threshold)
  # Set up plotting window, but don't put anything in it:
  plot(0,type="n", xlim=c(0,max(theoretical.percentiles)),
   # No more horizontal room than we need
   ylim=c(0,1.1*max(theoretical.percentiles)),
   # Allow some extra vertical room for noise
   xlab="theoretical percentiles", ylab="simulated percentiles",
   main = paste("exponent = ", exponent, ", threshold = ", threshold))
  # Diagonal, for visual reference
  abline(0,1)
  for (i in 1:B) {
   pareto.sim.vs.theory(n=n,exponent=exponent,threshold=threshold,
     theoretical.percentiles=theoretical.percentiles,
     pch=i,type="b",lty=i)
  }
}
```

```r
# Compare random draws from Pareto distribution to theoretical quantiles
# Inputs: Number of random points to generate (n)
  # exponent of distribution (exponent)
  # lower threshold of distribution (threshold)
  # vector of theoretical percentiles (theoretical.percentiles)
  # graphical arguments, passed to points()
# Outputs: None
# Side-effects: Adds points showing random draws vs. theoretical quantiles
  # to current plot
pareto.sim.vs.theory <- function(n,exponent,threshold,
  theoretical.percentiles,...) {
  r <- rpareto(n=n,exponent=exponent,threshold=threshold)
  simulated.percentiles <- quantile(r,(0:99)/100)
  points(theoretical.percentiles,simulated.percentiles,...)
}
```

图 J.6 表明这样做成功了。

```r
check.rpareto(1e4,2.33,9e8)
```

#fig("J.6", [使用修正后的模拟检验器。], image("figures/fig_J_6.png", width: 86%))

== J.6 避免迭代：操作对象

让我们回到`rpareto`的声明，为方便起见，这里原样重复一遍：

```r
# Generate random numbers from the Pareto distribution
# Inputs: number of random draws (n)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: vector of random numbers
rpareto <- function(n,exponent,threshold) {
  x <- vector(length=n)
  for (i in 1:n) {
   x[i] <- qpareto.4(p=runif(1),exponent=exponent,threshold=threshold)
  }
  return(x)
}
```

我们已经确认这样做是可行的，但它以`for`循环的形式涉及显式迭代。由于 R 执行迭代的方式#footnote[粗略地说，在迭代循环每执行一轮的过程中，所有被改动的东西最终都得创建并销毁一整份副本，这可能耗费大量的内存和时间。]，这种做法很慢，应尽可能避免。R 中的许多工具函数，比如 `replicate`，就是为了避免显式迭代而设计的。例如，我们可以用`replicate`重写`rpareto`：

```r
# Generate random numbers from the Pareto distribution
# Inputs: number of random draws (n)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: vector of random numbers
rpareto <- function(n,exponent,threshold) {
  x <- replicate(n,qpareto.4(p=runif(1),exponent=exponent,threshold=threshold))
  return(x)
}
```

（`replicate`最突出的用途是当我们想把同一个随机实验重复多次时——第 5 章和第 6 章的讲义中有这样的例子。）

还有一种更清晰的替代方案，利用了 R 对算术运算自动向量化的特性：

```r
# Generate random numbers from the Pareto distribution
# Inputs: number of random draws (n)
  # exponent of the distribution (exponent)
  # lower threshold of the distribution (threshold)
# Outputs: vector of random numbers
rpareto <- function(n,exponent,threshold) {
  x <- qpareto.4(p=runif(n),exponent=exponent,threshold=threshold)
  return(x)
}
```

这里向 `qpareto.4` 传入一个长度为 `n` 的分位数向量 `p`，它随后被传递给 `qpareto.1`，后者最终尝试求值

```r
threshold*((1-p)^(-1/(exponent-1)))
```

由于`p`是一个向量，R 期望`threshold`和`exponent`也是长度相同的向量，从而逐分量地求值这个算术表达式。如果 `exponent` 和 `threshold` 更短，R 会按顺序“循环使用”它们的值，直到得到与 `p` 等长的向量。特别地，如果 `exponent` 和 `threshold` 的长度为 1，R 会把二者各重复 `length(p)` 次，然后逐分量求值。（关于这条“循环使用规则”的更多内容，参见《R 入门》手册。）我们定义的分位数函数无需我们做任何额外工作，就自动继承了这种循环使用的能力。我们最终写出的 `rpareto` 版本不仅更快，而且更清晰、更易读。它把我们的注意力集中在正在做什么上，而不是如何做的具体机制上。

```r
J.6.1 ifelse and which
```

有时我们希望根据向量（或更大的结构）各部分的取值，对其不同部分做不同的处理。例如，在稳健回归中，人们常常

把平方误差损失替换为所谓的 Huber 损失，

#deq("J.4")[$x^2 "if"|x| <=1 \ psi(x) =2|x| -1 "if"|x|> 1$]

如图 J.7 所示，它对离群点不那么敏感。

我们可以这样编写代码：

```r
# Calculate Huber's loss function
# Input: vector of numbers x
# Return: x^2 for |x|<1, 2|x|-1 otherwise
huber <- function(x) {
  n <- length(x)
  y <- vector(n)
  for (i in 1:n) {
   if (abs(x) <= 1) {
     y[i] <- x[i]^2
   } else {
     y[i] <- 2*abs(x[i])-1
   }
  }
  return(y)
}
```

这段代码不太容易看懂。R 提供了一个非常有用的函数`ifelse`，它让我们可以对向量中的每个元素施加一个二元检验，然后从两种计算中选取其一。利用它，我们把 `huber` 重写如下：

```r
curve(x^2,col="grey",from=-5,to=5,ylab="")
curve(huber,add=TRUE)
```

#fig("J.7", [式 J.4 中的 Huber 损失函数 $psi$（黑色）与平方误差损失（灰色）的对比。], image("figures/fig_J_7.png", width: 86%))

```r
# Calculate Huber's loss function
# Input: vector of numbers x
# Return: x^2 for |x|<1, 2|x|-1 otherwise
huber <- function(x) {
  return(ifelse(abs(x) <= 1, x^2, 2*abs(x)-1))
}
```

第一个参数需要产生一个由 TRUE\/FALSE 值构成的向量；第二个参数给出 TRUE 位置上的输出，第三个参数给出 FALSE 位置上的输出。这里三者都是涉及同一个变量的表达式，但这并非必需。

另一个有用的工具是 `which` 函数，它的参数是一个由 TRUE\/FALSE 值组成的向量，返回参数为 TRUE 的位置索引所构成的向量，例如，

```r
incomplete.cases <- which(is.na(cholesterol))
```

就能给出向量 `cholesterol` 中取值为 NA 的位置。这等价于

```r
incomplete.cases <- c()
for (i in 1:length(cholesterol)) {
  if (is.na(cholesterol[i])) {
   incomplete.cases <- c(incomplete.cases,i)
  }
```

```r
}
```

J.6.2 `apply` 及其变体 尤其有助于避免迭代的用法来自函数`apply`，以及与之密切相关的`sapply`和`lapply`函数。（它在第 6 章中尤为突出`apply`。）

```r
x <- replicate(10,rpareto(100,2.5,1))
apply(x,2,quantile,probs=0.9)
```

在 `replicate` 内部每次调用 `rpareto` 都会创建一个长度为 100 的向量。replicate 随后把这些向量作为列堆叠成一个数组。`apply` 函数根据其第二个参数是 1（行）还是 2（列），对数组的每一行或每一列应用同一个函数。因此，这会求出 10 次随机数抽取中每一次的第 90 百分位数，并以向量的形式返回给我们。

`array` 只适用于数组、矩阵和数据框（并且通过将它们视为数组来对其操作）。如果想把同一个函数应用到向量或列表的每个元素上，我们使用 `lapply`。它返回给我们一个列表，这可能不太方便：

```r
y <- c(0.9,0.99,0.999,0.99999)
lapply(y,qpareto.4,exponent=2.5,threshold=1)
## [[1]]
## [1] 4.641589
##
## [[2]]
## [1] 21.54435
##
## [[3]]
## [1] 100
##
## [[4]]
## [1] 2154.435
```

函数 `sapply` 的作用与 `lapply` 类似，但会尝试把输出简化为向量或数组：

```r
sapply(y,qpareto.4,exponent=2.5,threshold=1)
## [1]   4.641589   21.544347  100.000000 2154.434690
```

最后一行只是做了等价于`qpareto.4(y,exponent=2.5,threshold=1)`的操作，但`sapply`可以接受复杂得多的函数：

```r
# Suppose we have models lm.1 and lm.2 hanging around
some.models <- list(model.1=lm.1, model.2=lm.2)
# Extract all the coefficients from all the models
sapply(some.models,coefficients)
```

`sapply`有一个`simplify`参数，其默认值为TRUE；将其设为`FALSE`会关闭简化。`replicate`有相同的参数。通常，简化`sapply`或`replicate`的输出是件好事，但当被重复的值本身很复杂时，这可能会导致奇怪的结果。

例如，让我们重新审视关于各国和各个时期经济增长与货币低估的数据集（习题集2），并尝试为每个五年期拟合不同的模型。

```r
uv <- read.csv("http://www.stat.cmu.edu/~cshalizi/uADA/16/hw/02/uv.csv")
uv.lm.fiveyear <- function(fiveyear) {
  lm(growth ~ log(gdp) + underval,data=uv[uv$year==fiveyear,])
}
# What are all the five-year periods in the data?
fiveyears <- sort(unique(uv$year))
fiveyear.models.1 <- sapply(fiveyears, uv.lm.fiveyear)
```

处理`fiveyear.models.1`会非常困难，因为它想成为一个数组，但又不完全是，而且总体上非常混乱。（试试看！）相反，这样做：

```r
fiveyear.models.2 <- sapply(fiveyears, uv.lm.fiveyear, simplify=FALSE)
```

`fiveyear.models.2`只是一个包含10个元素的列表，其中每个元素都是一个`lm`风格的模型。现在很容易提取关于其中任意一个特定模型的信息，或者

```r
use sapply:
sapply(fiveyear.models.2, coefficients)
##                 [,1]        [,2]        [,3]        [,4]        [,5]
## (Intercept) -0.04635778 -0.045134479 -0.040404844 -0.045820302 -0.022554554
## log(gdp)    0.00843245  0.008659137  0.008534740  0.009419719  0.005690720
## underval   -0.00738292  0.003926747 -0.007497302 -0.007846092  0.004461034
##                  [,6]        [,7]       [,8]        [,9]       [,10]
## (Intercept) -0.011886137 -0.028066634 -0.10547596 -0.038967138 -0.054008775
## log(gdp)    0.002667598  0.004361408  0.01358393  0.006042791  0.008512894
## underval    0.013164665  0.007724422  0.01808939 -0.011033117  0.019044209
```

== J.7 更复杂的返回值

到目前为止，我们编写的所有函数要么返回单个值，要么返回简单向量，要么什么都不返回。内置函数会返回复杂得多的东西，比如矩阵、数据框或列表，我们也可以做到。

为了说明这一点，让我们换个话题，不再讨论帕累托分布，而是转而考虑高斯分布。如你所知，如果我们有数据 $x_1,x_2,... x_n$，并希望通过最大化似然来为它们拟合一个高斯分布，那么最佳拟合的高斯分布的均值为

#deq("J.5")[$mu ˆ = frac(1, n) sum_(i=1)^(n) x_i$]

它就是样本均值，以及方差

#deq("J.6")[$sigma ˆ^2= frac(1, n) sum_(i=1)^(n) (x -mu ˆ)^2 \ i$]

它与通常定义样本方差的方式不同之处在于，分母中的因子是 $n$ 而不是 $n -$1。我们来写一个函数，它接受一个数据点向量，并返回高斯分布的极大似然参数估计。

```r
gaussian.mle <- function(x) {
  n <- length(x)
  mean.est <- mean(x)
  var.est <- var(x)*(n-1)/n
  est <- list(mean=mean.est, sd=sqrt(var.est))
  return(est)
}
```

该函数只有一个参数，即数据向量。谨慎起见，我本应检查它是否为数值向量，但为了表述清晰，这里略去这一步。第一行算出我们有多少个数据点。第二行求均值。第三行求方差的估计值——内置函数 `var`

的定义在分母中使用 $n-$1，所以我用适当的因子将其缩小。第四行创建一个名为 `est` 的列表，它有两个分量，分别命名为 `mean` 和 `sd`，因为 R 习惯用这些名称表示高斯分布的参数。第一个分量是我们估计的均值，第二个分量是与估计方差#footnote[若 $n$ 很大，则 $""^({n-})_n^1$=$""^(1 -""_n^1 ≈ 1 -)$21$""_n$（最后一步用了二项式定理）。对于规模合理的数据集，直接使用 `sd(x)` 的误差本来也很小——但既然如此，何必保留它呢？]相对应的标准差。最后，函数返回这个列表。

一如既往，最好在一个已知答案的情形上检验这个函数。

```r
x <- 1:10
mean(x)
## [1] 5.5
var(x) * (length(x)-1)/length(x)
## [1] 8.25
sqrt(var(x) * (length(x)-1)/length(x))
## [1] 2.872281
gaussian.mle(x)
## $mean
## [1] 5.5
##
## $sd
## [1] 2.872281
```

== J.8 重写你的代码：一个扩展示例

假设我们想求高斯分布中位数的一个标准误。我们通过某种途径知道，该高斯分布的均值为 3，标准差为 2，样本量为 100。如果我们执行

```r
x <- rnorm(n=100,mean=3,sd=2)
```

就会在 `x` 中得到该分布的一次抽样。如果我们执行

```r
x <- rnorm(n=100,mean=3,sd=2)
median(x)
## [1] 2.877468
```

就会对一次随机抽样计算中位数。按照蒙特卡洛的一般思想（$§5.4.1""$，我们可以在许多次随机抽样上重复这一计算，然后取标准差，从而近似中位数标准误。我们将通过显式迭代来实现，因此首先需要建立一个向量来存储中间结果。

```r
medians <- vector(length=100)
for (i in 1:100) {
  x <- rnorm(n=100,mean=3,sd=2)
  medians[i] <- median(x)
}
se.in.median <- sd(medians)
```

那么，我们怎么知道 100 次重复就足以得到良好的近似呢？我们需要把这段代码运行几次，手动输入或至少多次粘贴。另一种做法是写一个函数，为我们所做的一切赋予一个单一的名称。（我会在过程中逐步添加注释。）

```r
# Inputs: None (everything is hard-coded)
# Output: the standard error in the median
find.se.in.median <- function() {
  # Set up a vector to store the simulated medians
  medians <- vector(length=100)
  # Do the simulation 100 times
  for (i in 1:100) {
   x <- rnorm(n=100,mean=3,sd=2) # Simulate
   medians[i] <- median(x) # Calculate the median of the simulation
  }
  se.in.median <- sd(medians) # Take standard deviation
  return(se.in.median)
}
```

如果我们觉得 100 次重复不够、想要 1000 次，就需要修改这个函数。我们可以只把前两处“100”改成“1000”，但必须把所有该改的地方都找出来；还必须记住 `rnorm` 中的 100 是出于别的原因而存在的，不能改动；而且如果日后我们又觉得其实 500 次重复就够了，就得把这一切从头再来一遍。

稍微抽象一下，给函数增加一个参数来表示重复次数，这样更容易、更安全、更清晰，也更灵活。下面我会边写边加注释。

```r
# Inputs: Number of replicates (B)
# Output: the standard error in the median
find.se.in.median <- function(B) {
  # Set up a vector to store the simulated medians
  medians <- vector(length=B)
  # Do the simulation B times
  for (i in 1:B) {
   x <- rnorm(n=100,mean=3,sd=2) # Simulate
   medians[i] <- median(x) # Calculate median of the simulation
  }
  se.in.median <- sd(medians) # Take standard deviation
  return(se.in.median)
}
```

现在假设我们想求速率为 2、样本量为 37 的指数分布中位数的标准误。我们可以再写一个函数，

```r
find.se.in.median.exp <- function(B) {
  # Set up a vector to store the simulated medians
  medians <- vector(length=B)
  # Do the simulation B times
  for (i in 1:B) {
   x <- rexp(n=37,rate=2) # Simulate
   medians[i] <- median(x) # Calculate median of the simulation
  }
  se.in.median <- sd(medians) # Take standard deviation
  return(se.in.median)
}
```

但定义两个几乎做同样工作的函数是一种浪费。这不仅不优雅，还容易招致错误，也更难阅读（想象两周后回来看这段代码——当时把两个函数分开写有什么特别的理由吗？），而且更难改进。我们需要再多抽象一层。

我们可以加入某种开关，让它从这两个分布之一进行模拟，大概像这样：

```r
# Inputs: number of replicates (B)
  # flag for whether to use a normal or an exponential (use.norm)
# Output: The standard error in the median
find.se.in.median <- function(B,use.norm=TRUE) {
  medians <- vector(length=B)
  for (i in 1:B) {
   if (use.norm) {
     x <- rnorm(100,3,2)
   } else {
     x <- rexp(37,2)
   }
   medians[i] <- median(x)
  }
  se.in.median <- sd(medians)
  return(se.in.median)
```

```r
}
```

但为什么只限于这两个分布呢？如果我们想要任何其他分布，显然只需改变 `x` 的模拟方式即可。所以我们真正想要的，是能够把一个模拟器作为参数#emph[传给]求中位数的函数。

幸运的是，在 R 中可以把一个函数作为参数传给另一个函数，所以我们可以这样做。

```r
# Inputs: Number of replicates (B)
  # Simulator function (simulator)
# Presumes: simulator is a no-argument function which produce a vector of
  # numbers
# Output: The standard error in the media
find.se.in.median <- function(B,simulator) {
  median <- vector(length=B)
  for (i in 1:B) {
   x <- simulator()
   medians[i] <- median(x)
  }
  se.in.medians <- sd(medians)
  return(se.in.medians)
}
```

现在为了重复最初的计算，我们定义一个模拟器函数：

```r
# Inputs: None
# Output: ten draws from the mean 3, s.d. 2 Gaussian
simulator.1 <- function() {
  return(rnorm(100,3,2))
}
```

现在如果调用这个函数，那么每当 `find.se.in.median` 执行 `for` 循环时，它都会调用 `simulator.1`，而后者会生成正确的随机数。

```r
find.se.in.median(B=100,simulator=simulator.1)
## [1] 0.2649333
```

如果我们再定义

```r
# Inputs: None
# Output: 37 draws from the rate 2 exponential
simulator.2 <- function() {
  return(rexp(37,2))
}
```

那么要求这个分布中位数的标准误，只需调用

```r
find.se.in.median(B=100, simulator=simulator.2)
## [1] 0.09539154
```

同样的方法也适用于从复杂得多的分布中抽样的情况。如果我们对经济增长与货币低估的数据（习题集 2）拟合核回归，并想求预测增长率中位数的标准误，其中噪声来自对案例的重抽样，那么模拟器可以这样写

```r
# Perturb the currency-undervaluation data by re-sampling and fit a kernel
  # regression for growht on initial GDP and undervaluation
# Inputs: None
# Output: The fitted growth rates from a new kernel regression
simulator.3 <- function() {
  # Make sure the np library is loaded
  require(np)
  # If we haven't already loaded the data, load it
  if (!exists("uv")) {
   uv <- read.csv("http://www.stat.cmu.edu/~cshalizi/uADA/16/hw/02/uv.csv")
  }
  # How big is the data set?
  n <- nrow(uv)
  # Treat the data set like a population and draw a sample
  resampled.rows <- sample(1:n,size=n,replace=TRUE)
  uv.r <- uv[resampled.rows,]
  # See the chapter on smoothing for the following incantation
  fit <- npreg(growth~log(gdp)+underval, data=uv.r, tol=1e-2, ftol=1e-2)
  growth.rates <- fitted(fit)
  return(growth.rates)
}
```

然后这样求中位数的标准误：

```r
find.se.in.median(B=10, simulator=simulator.3)
## [1] 0.9299164
```

通过这种方式分解任务，当我们运行最后那条命令时如果遇到错误或其他问题，就更容易定位问题所在。我们可以用其他模拟器函数检验 `find.se.in.median` 是否工作正常。（例如，我们可以写一个以相等概率执行 `rep(10,1)` 或 `rep(10,-1)` 的“模拟器”，因为这样我们可以算出中位数标准误理论上应该是多少。）我们还可以检验 `simulator.3` 是否工作正常，最后再检查把两者结合起来时是否存在问题，比如模拟器的输出格式不太符合 `find.se.in.median` 的要求。如果我们只有一大团代码，那么阅读、理解、调试和改进都会困难得多。

回到最后这一点，R 做得不好的事情之一是用 `for` 循环进行显式迭代。正如 $§$J.6 中提到的，通常更好的做法是用“向量化”函数来替代这类循环，这些函数在 R 之外用快速的代码完成迭代。其中一个函数，尤其适合当前这种情况，就是 `replicate`。我们可以用它重写 `find.se.in.median`：

```r
# Inputs: number of replicates (B)
  # Simulator function (simulator)
# Presumes: simulator is a no-argument function which produces a vector of
  # numbers
# Outputs: Standard error in the median of the output of simulator
find.se.in.median <- function(B,simulator) {
  medians <- replicate(B, median(simulator()))
```

#margin-note[（待办: Increase number ofreplicatesfor production draft）]

```r
  se.in.median <- sd(medians)
  return(se.in.median)
}
```

再说一遍：更短、更快、也更容易理解（前提是你知道 `replicate` 是做什么的）。此外，由于我们在这里指定了要使用哪个模拟函数，而这些函数是单独编写的，所以我们不必改动任何模拟器。它们并不关心 `find.se.in.median` 是如何工作的。事实上，它们甚至不关心是否存在这样一个函数——它们可以作为许多其他函数的组件，那些函数同样能处理它们的输出。只要这些接口保持不变，各函数的内部实现彼此无关。

比如说，假设我们想要的不是中位数的标准误，而是中位数的四分位距——毕竟中位数是一种“稳健的”、能抵抗离群点的集中趋势度量，而 IQR 同样是一种稳健的离散程度度量。现在这很容易做到：

```r
# Inputs: number of replicates (B)
  # Simulator function (simulator)
# Presumes: simulator is a no-argument function which produces a vector of
  # numbers
# Outputs: Interquartile range of the median of the output of simulator
find.iqr.of.median <- function(B,simulator) {
  medians <- replicate(B,median(simulator()))
  iqr.of.median <- IQR(medians)
  return(iqr.of.median)
}
```

或者，照样可以得到老老实实的均值标准误：

```r
# Inputs: number of replicates (B)
  # Simulator function (simulator)
# Presumes: simulator is a no-argument function which produces a vector of
  # numbers
# Outputs: Standard error of the mean of the output of simulator
find.se.of.mean <- function(B,simulator) {
  means <- replicate(B,mean(simulator()))
  se.of.mean <- sd(means)
  return(se.of.mean)
}
```

最后这几个例子提示我们，还可以进一步抽象：把不同的估计量（如 `median` 和 `mean`）和不同的汇总函数（如 `se` 或 `IQR`）随意换入换出。

```r
# Inputs: number of replicates (B)
  # Simulator function (simulator)
  # Estimator function (estimator)
  # Sample summarizer function (summarizer)
# Presumes: simulator is a no-argument function which produces a vector of
  # numbers
  # estimator is a function that takes a vector of numbers and produces one
  # output
  # summarizer takes a vector of outputs from estimator
```

```r
# Outputs: Summary of the simulated distribution of estimates
summarize.sampling.dist.of.estimates <- function(B,simulator,estimator,
                                           summarizer) {
  estimates <- replicate(B,estimator(simulator()))
  return(summarizer(estimates))
}
```

当然，这个名字太长了，我们应该换成一个更简洁上口的（见第 6 章）：

```r
bootstrap <- function(B,simulator,estimator,summarizer) {
  estimates <- replicate(B,estimator(simulator()))
  return(summarizer(estimates))
}
```

本节最开头的那个例子等价于

```r
bootstrap(B=100,simulator=simulator.1, estimator=median, summarizer=sd)
## [1] 0.232511
```

`bootstrap` 只有两行：一行进行模拟并重新估计，另一行对重新估计的结果做汇总。这正是我们想要做的事情的本质所在，并且在逻辑上独立于具体模拟器、估计量和汇总函数的细节。

我们是从一个具体的特例出发，然后将其推广。另一条路径则是先从一个非常一般的框架入手——在这里就是写出 `bootstrap`——然后再弄清楚要让它在当前情形下运行需要哪些更低层的函数，必要时把它们写出来。（我们需要写一个模拟器，但 `median` 已经有人替我们写好了。）把第一阶段做对，需要对如何解决问题进行一番思考——这颇像做“证明题”时从想要的结论出发倒推回去。

每次想改变模拟中的设置都得新写一个函数，这仍然有些笨拙，不过这一节已经够长了。

== J.9 编程的一般性建议

编程是一种交流行为：当然是与计算机交流，但也是与你的同事交流，以及与未来的自己交流#footnote[而且，在课堂上，还包括与你的评分者交流。]。清晰而有效的交流本身就是一项宝贵的技能；它也往往能让工作更容易完成，让调试更容易。因此，本节给出一些一般性的建议

#deq(none)[$§$]

关于如何让你的程序更清晰、更有效，最后（在 J.9.7 中）回顾我在为第 24 章的时间序列模型编写基于模拟的估计代码时，是如何运用这些原则的。

=== J.9.1 为代码写注释

注释会加长你的文件，但能让其他人理解代码的难度大大降低。（“其他人”包括未来的你自己；很少有比隔了一段时间后回头再看一个程序、却想不起自己当初在想什么更令人沮丧的经历了。）注释应当说明代码的每一部分做什么，以及它是怎么做的。“做什么”更重要；“怎么做”会更频繁、更容易地被改动。

每个函数（或子程序等）都应在开头有注释，说明：

- 它做什么；

- 它的全部输入是什么（按顺序）；

- 它对输入和系统状态有什么要求（“假定”）；

- 它可能产生哪些副作用（例如，“绘制残差直方图”）；

- 它的全部输出是什么（按顺序）

列出该函数调用了哪些其他函数或例程（“依赖关系”）是可选的；这可能有用，但很容易过时。

你应当把“汝须为代码写注释”当作摩西从西奈山上带下的诫命，由炽热之手刻在石上。

=== J.9.2 使用有意义的名字

与某些较老的语言不同，R 允许你为变量和函数取几乎任意长度和形式的名称。所以要给它们起有意义的名字。写 `loglikelihood`，甚至 `loglike`，而不是 `L`，会让你的代码稍微长一点，但通常清晰得多，而且运行效果完全一样。

这条规则排在列表的后面，是因为存在一些例外和限定条件。如果你的代码与某篇数学论文紧密相关，或者与某个惯例上将特定符号绑定到特定变量的领域相关，你不妨沿用那些名称（例如，把二项分布中的成功概率称为 `p`）。不过，你应当在注释中说明这些符号的含义。事实上，由于你认为有意义的名称对别人（比如给你评分的人）来说可能晦涩难懂，无论如何都应该用注释来解释变量。最后，在循环中用单字母变量名作计数器是可以的（但关于迭代的建议见 $§$J.6）。

=== J.9.3 检查你的程序是否正确

程序能运行并给出一些输出是不够的——实际上这几乎说明不了什么——输出必须是正确的输出。因此你应当构造测试，即正确程序应该能够完成、而错误程序无法完成的事情。这意味着：

- 你需要能够检查输出是否正确；

- 你的测试应当足够严格，使错误的程序难以通过；

- 你的测试应当能帮你找出哪里出了问题；

- 你应当认真思考如何编写测试程序，使其能检查输出是否正确，并且可以按需轻松地重复测试。除了整个程序之外，还要尽量为各个组件函数编写测试，

这样你就能看出失败发生在哪里。此外，对问题的小部分确定正确答案，比对整个问题确定正确答案要容易得多。

尽量把测试写成非常小的函数，用受控的输入值调用被测试的组件。例如，我们测试 `qpareto` 的方法是，查看它对选定参数的返回值，并手工完成计算加以对照。对于统计程序，测试可以考察平均结果或分布性质——我们在检验 `rpareto` 时就见过这样一个例子。

当然，除非你非常聪明，或者问题非常简单，否则一个程序可能通过了你的所有测试却仍然是错的；但一个未通过你的测试的程序肯定是不对的。

（有些人确实会建议在编写任何实际函数之前先写好测试。他们有道理，但我认为对本课程来说这样做有些过头。）

=== J.9.4 避免重复编写同样的内容

许多数据分析任务需要把同一件事做多次，或者是迭代，或者是针对略有不同的数据，或者是调整某些参数，等等。要尽量避免为同一项工作写两段代码。如果你发现自己在程序中把同一段代码复制到了两个地方，那就考虑写 #emph[一个] 函数，然后调用它两次。

这样做意味着出错的地方只有一个，而不是很多。这也意味着当你修正错误时，只需要改一段代码，而不是很多段。（即使你没有出错，也总可以做出改进，而那时你只需要处理一段代码。）此外，这还能使代码更短、更易理解、更易调整。

=== J.9.5 从头开始，逐步分解

当你面对一个大问题时，先想一想你想让程序做什么。然后想出一组稍小一点的步骤，把它们合起来就能完成那个任务。接着把每个步骤再分解成更小的步骤。如此继续，直到剩下的部分小到你能看出每一步只需几行代码就能实现为止。然后为最小的部分编写代码并检查，一旦通过，就为稍大一级的部分编写代码，依此类推。

用口号来概括就是：

- 先思考，后动笔。

- 先明确做什么，再考虑怎么做。

- 自顶向下设计，自底向上编码。（并非人人都喜欢这样设计代码，这也不是刻在西奈山石板上

的金科玉律，但比起许多其他起步方式，这已经好得多了。）

=== J.9.6 把代码拆分成许多简短而有意义的函数

既然你已经把编程问题分解成了许多小部分，就尽量让每一部分成为一个简短的函数。（在其他语言中你可能会把它们写成子程序或方法，但在 R 中它们应该是函数。）

每个函数都应完成一个单一而连贯的任务——可以说，就是它的“职能”。代码到函数的划分应当与问题到子问题的划分相一致。更确切地说，你把代码拆分成函数的方式，就是你划分问题的方式。

每个函数都应该简短，通常不超过一页打印纸。函数应该只做一件有意义的事。（不要只是把计算随意切成三十行一段的块，然后把每块称作一个函数。）这些函数通常应当相互独立，而不是彼此嵌套。

使用函数有许多好处：

- 同一段代码可以多次重复使用，既可以在本程序的不同位置使用，也可以在其他程序中使用

- 代码的其余部分只需关心函数的输入和输出（即其接口），而不必关心将输入转化为输出的内部机制。这使得程序其余部分的设计更加容易，也意味着你可以在不必重新设计程序其余部分的情况下修改这一内部机制。

- 它使你的代码更易于测试（见下文）、调试和理解。

当然，每个函数都应如前文所述添加注释。

== §

=== J.9.7 示例：来自 24.1.3 的矩方法代码

#deq(none)[$§$]

本节以 24.1.3 中矩方法的代码为例，运用上述原则讲解如何在 R 中编写代码。

第一个函数 `ma.mm.est` 以两个数作为输入——分别代表协方差和方差——来估计参数。真正的工作由内置的`optim`函数#footnote[参见 $§D.4.$]完成，它本身接受两个主要参数。一个是`fn`，即待优化的函数；另一个是 `par`，即关于参数的初始猜测值，优化搜索将从该值开始。#footnote[这里的 `par` 是基于 `c` 和 `v` 的一个非常粗糙的猜测——当 `c`=0 时它实际上是对的，但在其他情况下就不太管用了。幸运的是，它并不需要很准！无论如何，让我们回到代码设计上来] 

`optim` 的 `fn` 参数必须是一个函数，这里是 `ma.mm.objective`。该函数的第一个参数必须是一个向量，包含所有待优化的参数。（否则，`optim` 会退出并报错。）该函数还可以有其他不参与优化的参数，`optim` 会将其传递过去，如你在此处所见。`optim` 还接受许多用于控制最优值搜索的可选参数——参见 `help(optim)`。

`ma.mm.objective` 所要做的只是计算目标函数。前两行从参数向量中提取出 $theta$ 和 $sigma^2$，只是为了提高可读性。接下来两行计算矩本应取的值。最后一行计算模型预测的矩与实际矩之间的距离，并将其返回。整个函数本可以写成一行，比如

```r
return(t(params-c(c,v)) %*% (params-c(c,v)))
```

或者甚至写得更晦涩难懂，但这通常是个坏主意。

注意，这两个函数在一定程度上可以彼此独立地编写。在编写 `ma.mm.est` 时，我知道自己会用到目标函数，但关于它我需要知道的只有它的名字，以及它会接收一个参数向量并返回一个实数这一承诺。而在编写 `ma.mm.objective` 时，关于另一个函数我需要记住的，也只是这个函数需要兑现的承诺。根据我的经验，任何有一定规模的编程工作，通常用这种“自顶向下”的方式来写最为省事#footnote[什么算“有一定规模的编程”，取决于你的经验有多少]。先从你想要实现的高层目标出发，把它分解成几个步骤，写一段把这些步骤组合起来的代码，并假定其他函数或程序能够完成这些步骤。然后再去编写实现各个步骤的函数。

模拟矩方法的代码与这些完全平行。因此，把它写成两对彼此独立的函数有些浪费。如果我在其中一对里发现错误，或者想到改进的办法，就必须记得在另一对中做相应的修改（而且不能引入新的错误）。从长远来看，当你发现自己反复编写平行的代码时，更好的做法是设法把共同的部分抽出来，只写一次。就本例而言，这意味着写成一对函数，其中内层函数带有一个参数，用来控制是通过模拟还是通过公式来计算预测矩。你可以试着动手写一写。

== J.10 延伸阅读

Matloff (2011) 是面向完全新手、使用 R 的编程入门好书。Braun and Murdoch (2008) 对统计计算及相关主题着墨更多，但也可以作为零基础读者的入门教材。Adler (2009) 则是为已有其他编程语言基础知识的读者编写的 R 入门。关于纯粹的数据操作，参见 Spector (2008)。对于任何想在 R 编程方面认真钻研的人来说，Chambers (2008) 和 Wickham (2015) 都是必读之作。

如果你要做大量计算工作，那么学习一些程序员所受的训练是值得的。“Software Carpentry” 网站（`http:` `//software-carpentry.org`）对 Unix shell、版本控制等关键工具提供了很好的入门介绍。了解常见的数据结构及其处理算法也是值得的，因为在这些方面做出正确的选择会带来巨大的差别；我喜欢 Cormen et al. (2001)，但也有许多同样优秀的替代读物。

