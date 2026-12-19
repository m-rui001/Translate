// 自动生成：ch11
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 第 11 章　逻辑回归

== 11.1 条件概率建模

到目前为止，我们要么考察连续变量条件期望的估计（如回归中那样），要么考察分布的估计。然而在很多情形下，我们关心的是输入—输出之间的关系，就像回归中那样，但输出变量是离散的而非连续的。特别是，很多情形下我们面对的是二元结果（匹兹堡某一天下雪或不下雪；这只松鼠携带鼠疫或不携带；这笔贷款会被偿还或不被偿还；这个人未来五年内会得心脏病或不会）。除了二元结果之外，我们还有一些输入变量，它们可能是连续的，也可能不是。我们该如何对这样的数据建模并加以分析呢？

我们可以尝试提出一种规则，从输入变量出发猜测二元输出。这称为分类，是统计学和机器学习中的一个重要主题。然而，仅仅猜测“是”或“否”是相当粗糙的——尤其是在不存在完美规则的情况下。（凭什么就该存在完美规则呢？）某种能把噪声考虑在内、而不只是给出二元答案的方法，往往更有用。简言之，我们想要的是概率——这意味着我们需要拟合一个随机模型。

实际上，理想的做法是得到响应变量$Y ,""$在给定输入变量下的条件分布，Pr ($Y |X"".$ 这能告诉我们预测应当精确到什么程度。如果模型说下雪的概率是 51% 而结果没下雪，这比模型说下雪概率是 99% 而没下雪要好（尽管 99% 的概率也并非板上钉钉）。在第 14 章中，我们将看到非参数地估计条件概率的一般方法，它们可以利用第 4 章中针对离散变量的核。虽然这种方法有很多优点，但它需要为输出$Y$与输入$X,""$的联合分布建立模型，这可能相当耗时。

我们任选其中一个类别记为“1”，另一个记为“0”。（哪个是哪个并无关系。）于是 $Y$ 就成为一个示性变量，你可以自己验证 Pr ($Y$ = 1) =$bb(E) [Y ].$类似地，Pr ($Y$ = 1$""|X$ =$x"" =bb(E) [Y |X]$ =$x"".$（一句话概括：“条件概率就是示性变量的条件期望”。）这之所以有用，是因为到这一步我们已经对估计条件期望了如指掌。此时对我们来说最直接的做法，就是挑出我们最喜欢的平滑器，估计示性变量的回归函数；这将是条件概率函数的一个估计。

有两个理由让我们不能贸然直接采用这个想法。其一，概率必须介于 0 和 1 之间，但我们的平滑器未必会满足这一点，即使它们得到的全部观测 $y_i$ 都取 0 或 1。其二，我们不妨更好地利用“我们正在估计的是概率”这一事实，对概率进行更明确的建模。

假设 Pr ($Y$ = 1$""|X$ =$x""$ = $p(x;theta),""$，其中 $p$ 是由 $theta,""$ 参数化的某个函数，#emph[并且]进一步假设各观测彼此独立。那么（以 $x""$ 为条件的）似然函数为

#deq("11.1")[$n n \ ∪ "Pr" (Y=y|X=x) =∪ p(x;theta)^(y i)(1 -p(x;theta))^(1-y i) \ i i i i \ i=1 i=1$]

回想一下，在伯努利试验序列 $y_1,... y_n,""$ 中，若成功概率为常数（“同质”的）$p,""$，则似然为

#deq("11.2")[$n \ ∪ p^(y i)(1 -p)^(1-y i) \ i=1$]

正如你在基础统计学中所学，当 $p$ = $p$ˆ = $n^(-1) product^n_(i=1) y_i.$ 时该似然取得最大值。如果每次试验都有各自的成功概率 $p_i,""$，则似然变为

#deq("11.3")[$n \ ∪ p^(y i)(1 -p)^(1-y i) \ i i \ i=1$]

若不加任何约束，用极大似然来估计“非同质伯努利”模型是行不通的；我们会得到：当 $y_i$ = 1 时 $p$ˆ$""_i$ = 1，当 $y_i$ = 0 时 $p$ˆ$""_i$ = 0，从而一无所获。反过来，如果我们假设这些 $p_i$ 并非任意的数字，而是彼此关联的，也就是说我们对概率进行建模，那么这些约束就能给出非平凡的参数估计，并使我们能够推广。在我们所讨论的这类模型中，约束 $p_i$ = $p(x_i;theta),""$ 告诉我们：只要 $x_i$ 相同，$p_i$ 就必须相同；而如果 $p$ 是连续函数，那么相近的 $x_i$ 值必然导致相近的 $p_i.$ 值。假设 $p$ 已知（至多差一些参数），似然就是 $theta,""$ 的函数，我们可以通过最大化似然来估计 $theta$。本章将讨论的就是这种方法。

== 11.2 逻辑回归

总结一下：我们有一个二元输出变量$Y ,""$，想要把条件概率 Pr ($Y$ = 1$""|X$ =$x""$ 建模为 $x;""$ 的函数，函数中的未知参数用极大似然来估计。到这时，你不会感到意外：统计学家处理这个问题的思路是问自己“我们如何用线性回归来解决这个问题？”1. 最显而易见的想法是让$p(x)$成为$x.$的线性函数。每增加一单位

$x$ 的某个分量变动这么多，就会使概率增加或减少这么多。这

被称为“线性概率模型”。这里的概念性问题是 $p$

必须介于 0 和 1 之间，而线性函数是无界的。此外，在

在许多情形下，我们凭经验会看到"收益递减"——将$p$改变

当$p$已经很大（或很小）时，同样的量需要$x$发生更大的变化

而当 $p$ 接近 1 时则不然$""/2.$ 线性模型做不到这一点。2. 次显而易见的想法是让 log$p(x)$ 成为 $x,""$ 的线性函数，这样

改变一个输入变量就会使概率乘以一个固定的倍数。

问题在于概率的对数只在一个方向上无界，

而线性函数并非如此。3. 最后，对 log$p$ 的最简单且值域无界的修改是

logistic 变换（或 logit），log#footnote[除非你学过热力学或物理化学，那样的话你会认出这就是 $·$ 一个两态系统的玻尔兹曼分布，两态的能量差为 $beta 0 +x beta.$ $n$ $i=1$]$""_(-)^p_p.$ 我们可以将其变为一个线性的

$x$ 的函数，而不必担心会得到毫无意义的结果。（当然，结果可能

碰巧是错的，但并不注定是错的。）最后这种方案就是逻辑回归。

形式上，逻辑回归模型即为

#deq("11.4")[$"log" frac(p(x), 1 -p(x)) =beta_0 +x · beta$]

对 $p,""$ 求解，得到

#deq("11.5")[$p(x;beta) = frac(e^(beta 0+"xdotbeta"), 1 +e^(beta 0+"xdotbeta")) = frac(1, 1 +e^(-(beta 0+"xdotbeta")))$]

注意，用变换后的概率来把握整个模型设定，要比用未变换的概率容易得多。

（接上句）

#deq(none)[$"">=""$]

为了使误分类率最小，当 $p$0$.5$ 时应预测 $Y$ = 1，

#deq(none)[$·$]

当$p< 0.$5 时预测 $Y$ = 0（习题 11.1）。这意味着只要$beta_0+x beta$非负就猜 1，否则猜 0。因此逻辑回归给了我们一个线性分类器。分隔两个预测类别的决策边界就是 $beta_0+x · beta$ = 0 的解：若$x$是一维的，它是一个点；若是二维的，则是一条直线；依此类推。可以证明（作为练习！）到决策边界的距离为 $beta_0/||beta||+x · beta/||beta||.$逻辑回归不仅指出了类别之间的边界在哪里，还（通过式 11.5）指出类别概率以某种特定方式依赖于到边界的距离，并且当 $""||beta||""$ 越大时，概率越快地趋近两个极端（0 和 1）。正是这些关于概率的论断使逻辑回归不仅仅是一个分类器。它给出更强、更细致的预测，并且可以用不同的方式拟合；但这些强预测也可能是错的。

用逻辑回归来预测类别概率是一种建模选择，正如用线性回归预测定量变量也是一种建模选择。在这两种情形下，模型的适用性都不是由神明、大自然

```r
x <- matrix(runif(n = 50 * 2, min = -1, max = 1), ncol = 2)
par(mfrow = c(2, 2))
plot.logistic.sim(x, beta.0 = -0.1, beta = c(-0.2, 0.2))
y.1 <- plot.logistic.sim(x, beta.0 = -0.5, beta = c(-1, 1))
plot.logistic.sim(x, beta.0 = -2.5, beta = c(-5, 5))
plot.logistic.sim(x, beta.0 = -250, beta = c(-500, 500))
```

#fig("11.1", [缩放逻辑回归参数的效果。各图中 $x_1$ 和 $x 2$ 的取值相同（两个坐标均为 $∼$Unif($-1, 1""$），但 $-$ 标签是由不同逻辑回归随机生成的：左上图中 $beta 0$ =0$.1,""$ $beta$ = ($-0.2, 0.2""$；右上图中 $beta_0$ =$-0.5, beta$ = ($-1, 1""$；左下图中 $beta 0$ =$-2.5, beta$ = ($-5, 5""$；右下图中 $beta 0$ = 2$.5 × 10^2,""$ $beta$ = ($-5 × 10^2, 5 × 10^2"".$ 注意，当各参数按恒定比例增大时，$Y$ 与 $x,""$ 之间的关系趋于确定性，且两类之间呈现线性边界。（我们保留了一组随机二元响应以备后用，命名为富有想象力的 `y.1`。）], image("figures/fig_11_1.png", width: 86%))

```r
sim.logistic <- function(x, beta.0, beta, bind = FALSE) {
   require(faraway)
   linear.parts <- beta.0 + (x %*% beta)
   y <- rbinom(nrow(x), size = 1, prob = ilogit(linear.parts))
   if (bind) {
       return(cbind(x, y))
   }
   else {
       return(y)
   }
}
plot.logistic.sim <- function(x, beta.0, beta, n.grid = 50, labcex = 0.3, col = "grey",
   ...) {
   grid.seq <- seq(from = -1, to = 1, length.out = n.grid)
   plot.grid <- as.matrix(expand.grid(grid.seq, grid.seq))
   require(faraway)
   p <- matrix(ilogit(beta.0 + (plot.grid %*% beta)), nrow = n.grid)
   contour(x = grid.seq, y = grid.seq, z = p, xlab = expression(x[1]), ylab = expression(x[2]),
       main = "", labcex = labcex, col = col)
   y <- sim.logistic(x, beta.0, beta, bind = FALSE)
   points(x[, 1], x[, 2], pch = ifelse(y == 1, "+", "-"), col = ifelse(y == 1, "blue",
       "red"))
   invisible(y)
}
```

代码示例 26：从逻辑回归模型模拟二元响应的代码，以及

#emph[绘制二维逻辑回归的概率等值线及模拟的二元取值。（你会如何] 

#emph[修改这段代码，使其从数据框中读取响应？]数学必然性等所保证的。我们首先设定模型，以便有东西可以着手分析；最后（如果我们清楚自己在做什么）则要检验模型是否真正与数据相符，还是存在系统性的缺陷。

逻辑回归是应用统计学和离散数据分析中最常用的工具之一。这基本上有四个原因。1. 传统。

#deq(none)[$-$]

2. 除了上述启发式的论证之外，量 log$p/(1)$$p""$ 在

列联表分析中扮演着重要角色（即“对数几率”）。分

类有点像拥有一张两列（类别）、

行数无穷多（$x"".$的取值）的列联表。对于有限列联表，我们可以

直接利用表中的计数，

经验地估计每一行的对数几率。而当行数无穷多时，就需要某种插值方案；

逻辑回归就是对数几率的线性插值。3. 它与“指数族”分布密切相关，后者的概率

某个向量 $v$ 的分布正比于 exp$(beta_0 +product^m_(j=1) f_j(v)beta_j).$ 如果

$v$ 的某个分量是二值的，且函数 $f_j$ 全都是恒等函数，

那么就得到一个逻辑回归。指数族出现在统计理论

（以及物理学！）的许多情境中，因此有很多问题都可以

转化为逻辑回归。4. 作为分类器，它的表现常常出奇地好。但是，许多简单的方法

作为分类器也常常表现得出奇地好，而这并不能真正证明

逻辑回归给出的概率是正确的。

=== 11.2.1 逻辑回归的似然函数

（待办: 此处似然函数的记号需与理论附录统一）

由于逻辑回归预测的是概率而不仅仅是类别，我们可以用似然来拟合它。对每个训练数据点，我们有一个特征向量 $x_i,""$ 和一个观测到的类别 $y_i.$ 该类别的概率要么是 $p,""$（当 $y_i$ = 1 时），要么是 1$-p,""$（当 $y_i$ = 0 时）。于是似然为

#deq("11.6")[$n \ L(beta,beta) =∪ p(x)^(y i)(1 -p(x))^(1-y i) \ 0 i i \ i=1$]

（我本可以把 $p,""$ 的实际表达式代入，但如果暂不代入，接下来的内容会更清楚。）对数似然把乘积化为和：

#deq("11.10")[$ℓ(beta_0,beta) = sum_(i=1)^(n) y_i "log" p(x_i) + (1 -y_i) "log" (1 -p(x_i)) \ = sum_(i=1)^(n) "log" (1 -p(x_i)) + sum_(i=1)^(n) y_i "log" frac(p(x_i), 1 -p(x_i)) \ = sum_(i=1)^(n) "log" (1 -p(x_i)) + sum_(i=1)^(n) y_i(beta_0 +x_i · beta) \ = sum_(i=1)^(n) -"log"(1 +e^(beta 0+"xidotbeta")) + sum_(i=1)^(n) y(beta x · beta) \ i 0 +i$]

其中在倒数第二步我们终于用到了式 11.4。

通常，为求极大似然估计，我们要对参数求对数似然的导数，令导数等于零并求解。作为开端，先对 $beta,""$ 的某个分量求导，比如 $beta_j.$

#deq("11.12")[$frac(∂ℓ, ∂beta_j) = - sum_(i=1)^(n) frac(1, 1 +e^(beta 0+"xidotbeta"))^(beta 0+"xidotbeta")x+ sum_(i=1)^(n) y x \ e^("ijiij") \ = sum (y_i -p(x_i;beta_0,beta))x_(i j)$]

我们无法令其为零并精确求解。（这是一个超越方程，没有闭式解。）不过我们可以用数值方法近似求解。

== 11.3 似然的数值优化

虽然我们的似然函数没有好到能给出最大值的显式表达式（不像 OLS 或 WLS 那样），但它是一个性质相当良好的函数，可以用许多常用的数值优化方法来处理。特别地，与大多数对数似然函数一样，它适合用牛顿法。简要说来（详见附录 D.2），牛顿法从对最优参数的一个初始猜测出发，然后计算对数似然关于这些参数的梯度，接着在参数上加上一个与梯度成正比的量，从而沿对数似然函数的曲面向上移动。沿梯度方向的步长由二阶导数决定——当二阶导数较小时（此时梯度能很好地反映函数的形状）步长较大，而当曲率较大时步长较小。

=== 11.3.1 迭代重加权最小二乘

非常巧妙的是，在逻辑回归的情形下，牛顿法的每一步最终看起来都像一个经典的老式线性回归问题。

从根本上说，这是因为逻辑回归是对概率的某个变换建立的线性模型。我们把这个变换记为 $g:$

#deq("11.13")[$g(p) ≡ "log" frac(p, 1 -p)$]

于是模型为

#deq("11.14")[$g(p) =beta_0 +x · beta$]

并且 $Y |X$ = $x ∼$Binom(1$"",g^(-1)(beta_0)$ +$x · beta"""".$ 看起来我们应当做的是取 $g(y)$，并将其对 $x.$ 做线性回归。当然，根据模型，$Y ,""$ 的方差会随$x$而变化——它将是 ($g^(-1)(beta_0 +"")$ $x · beta""""(1-g^(-1)(beta_0 +x · beta))$))——所以我们确实应该做加权线性回归，权重与该方差成反比。（我们在第10章学过加权线性回归。）由于书写$g^(-1)(beta_0 +x · beta)$越来越烦人，我们将其缩写为 $p(x)$ 或直接写作 $p,""$，并将该方差缩写为 $V (p).$

问题在于 $y$ 要么是 0 要么是 1，因此 $g(y)$ 要么是 $-∞$要么是 +$∞.$ 我们将借助一阶泰勒展开（附录 B）来绕开这个问题。

#deq("11.15")[$g(y) ≈ g(p) + (y -p)g^'(p) ≡ z$]

右端项 $z$ 将成为我们的有效响应变量，我们将把它对 $x.$ 做回归。要理解为什么这样能得到正确的系数，请在 $z,""$ 的定义中代入 $g(p)$

#deq("11.16")[$z=beta +x · beta + (y -p)g^'(p) \ 0$]

并注意到，如果系数取对了，就有 $bb(E) [Y |X]$ =$x""$ = $p,""$，因此 ($y -p""$ 应当是均值为零的噪声。换言之，当我们拥有正确的系数时，$z$ #emph[是] $x$ 的线性函数加上均值为零的噪声。（这就是我们丢弃泰勒展开其余部分的借口，尽管我们明知被丢弃的项是无穷大！）该噪声的方差不是常数，但我们可以把它算出来，

#deq("11.17")[$bb(V) [Z|X=x] =bb(V) [(Y-p)g^'(p)|X=x] = (g^'(p))^2 V (p),""$]

然后在加权最小二乘中使用该方差来恢复 $beta.$

注意，$z$ 和权重都通过 $p(x).$ 依赖于我们逻辑回归的参数。所以做完一次之后，我们其实应该用新得到的参数来更新 $z$ 和权重，然后再来一遍。最终我们会到达一个不动点，此时参数估计不再变化。这一循环——先对参数做一个猜测，用它计算 $z_i$ 及其权重，对$x_i$ 做回归得到新参数，然后重复——被称为迭代重加权最小二乘（iter#strong[ative reweighted least squares]，IRLS 或 IRWLS）、迭代加权最小二乘（iterative weighted least #strong[squares]，IWLS）等等。

上面的处理相当具有启发#footnote[也就是说，在数学上是不正确的。]性，但结果表明它等价于使用牛顿法，只是用对数似然的二阶导数的期望值代替其实际取值。证明这一点需要相当多的代数运算，所以我们略去（但参见习题 11.3）#footnote[两个关键点如下。第一，对数似然的梯度恰好是 $z i x i.$ 之和（参见式 11.12）。第二，考虑一次成功概率为 $p.$ 的伯努利观测。其对数似然为 $Y$ log$p + (1 -Y ) "log" 1 -p.$。它关于 $p$ 的一阶导数为 $Y/p -(1 -Y )/(1 -p),""$，二阶导数为 $-Y/p^2 -(1 -Y )/(1 -p)^2.$。对二阶导数取期望得 $-1/p -1/(1 -p) = -1/p(1 -p).$。换言之，$V (p) = -1/bb(E) [ℓ^('')].$。因此，使用与方差成反比的权重，结果上等价于除以二阶导数的期望。而梯度除以二阶导数正是牛顿法中所用的增量，证毕。]。由于在观测数目很大时，观测到的二阶导数应当接近其期望值，这只是一种很小的近似。

== 完美分类

用极大似然拟合逻辑回归时需要注意的一点是：当训练数据可以线性分离时，它看起来会表现得很糟糕。原因在于，要使似然较大，当 $y_i$ = 1 时 $p(x_i)$ 应当很大，而当 $y_i$ = 0 时 $p$ 应当很小。如果 $beta_0,beta_0$ 是一组能完美分类训练数据的参数，那么对任意 $c >$ 1，$"cbeta"_0,"cbeta"$ 也能做到；但在逻辑回归中，第二组参数会给出更极端的概率，因而似然更高。所以对于线性可分的数据，不存在使似然最大化的参数向量，因为只需让向量变大而保持方向不变，$ℓ$ 就总能继续增大。

当然，你得有这份好运才会遇到这个问题。

== 11.4 广义线性模型与广义可加模型

逻辑回归是更广的一类广义线性模型（GLM）的一部分。在广义线性模型中，响应变量的条件分布属于某个参数分布族，而分布的参数由线性预测变量确定。普通最小二乘回归是响应变量为高斯分布、均值等于线性预测变量且方差恒定的情形。逻辑回归则是响应变量为二项分布的情形，其中 $n$ 等于具有给定 $x$ 的数据点个数（通常但不总是 1），而 $p$ 由式 11.5 给出。改变参数与线性预测变量之间的关系称为改变联系函数。出于计算上的原因，联系函数实际上是你施加于响应变量均值以得到线性预测变量的函数，而不是反过来——即式 (11.4) 而非式 (11.5)。因此，除逻辑回归之外还有其他形式的二项回归。#footnote[根据我的经验，这些方法作为分类器往往给出相近的错误率，但对潜在概率的估计却相当不同。$n$ $i=1$ $i=1$] 此外还有泊松回归（适用于没有任何上限的计数数据）、伽马回归等；我们将在第 12 章进一步讨论这些内容。

在 R 中，任何标准的广义线性模型都可以用（基础包的）`glm` 函数来拟合，其语法与 `lm` 非常相似。主要的麻烦在于，当然，你需要通过 `family` 选项指定所使用的概率分布族——`family=binomial` 默认为逻辑回归。（关于如何做比如 probit 回归的细节，参见 `help(glm)`。）所有这些模型都是通过同一种数值似然最大化方法来拟合的。

=== 11.4.1 广义可加模型

广义线性模型之后一个自然的推广就是广义可加模#strong[型]（GAM），其中变换后的均值响应不再是输入的线性函数，而是输入的可加函数。这意味着要把拟合可加模型的函数与似然最大化结合起来。在 R 中这实际上是通过我们拟合可加模型时用过的同一个 `gam` 函数来实现的（函数名由此而来）。我们将在第 12 章中相当详细地考察其工作原理。目前来说，基本思想是 $§11.3.1$ 的迭代重加权最小二乘过程并不真正要求对数几率模型是线性的。当我们对 $z_i;""$ 拟合可加模型时就得到一个 GAM；我们甚至可以拟合任意的非参数模型，比如核回归，尽管这并不常做。

GAM 可以用来检验 GLM，其方式与用平滑器检验参数回归大体相同：对同一数据拟合一个 GAM 和一个 GLM，然后从 GLM 出发进行模拟，再把两个模型重新拟合到模拟数据上。重复多次之后，就得到一个分布，刻画了即使 GLM 为真时，GAM 看起来会比 GLM 拟合得好多少。然后你可以从这个分布中读出一个 $p-$ 值。下面的 $§11.6$ 对此做了说明。

== 11.5 模型检验

逻辑回归模型的有效性并不比线性回归模型的有效性更是数学或自然界的事实。二者有时都是方便的假设，但都不能保证正确，甚至也算不上某种普遍正确的默认选择。无论哪种情形，如果我们想使用这个模型，正确的科学（以及统计）做法就是检验建模假设的有效性。

=== 11.5.1 残差

在线性模型课程中，你学过许多基于模型残差的检验方法（见第 2 章）。其中很多想法可以推广到逻辑回归，但我们需要重新定义残差。有时人们使用“响应”残差，

#deq("11.18")[$y_i -p(x_i)$]

它应当具有零均值（为什么？），但即使模型为真也存在异方差（为什么？）。另一些人则使用标准化残差或 Pearson 残差，

#deq(none)[$y_i -p(x_i)$]

(11.19)

#deq(none)[$""""V (p(x_i))$]

此外逻辑模型还有其他一些残差的概念。不过，响应残差和 Pearson 残差都应当无法由协变量预测出来，而且后者应当具有恒定的方差。

=== 11.5.2 非参数替代方法

第 9 章讨论了如何用非参数回归模型来检验参数回归的设定是否恰当。同样的思路也适用于逻辑回归，只需稍作修改：不用均方误差之差，而应使用对数似然之差，或者（在相差一个因子 2 的意义下等价地）偏差之差。下面在 $§11.6$ 中展示了以广义可加模型（$§11.4.1""$ 作为备择模型类的用法。

=== 11.5.3 校准

由于逻辑回归预测的是真实的概率，我们可以用比普通回归更严格的方式来检验其预测——普通回归只告诉我们 $Y ,""$ 的均值，对其分布则不作任何说明。如果我们有一个模型，它说某类日子下雨的概率是 50%，那么这些日子里最好有一半真的下了雨，否则该模型对下雨概率的判断就是错的。更一般地，当

#deq("11.20")[$"Pr" (Y= 1|p ˆ(X) =p) =p$]

时，我们称模型是校准的（或校准良好的）。也就是说，实际概率应当与预测概率相吻合。如果样本很大，根据大数定律，观测到的相对频率会收敛于真实概率。因此，观测相对频率应当接近预测概率，否则模型就在犯系统性错误。

实践中，每个样本点往往都有各自不同的预测概率 $p,""$，因此我们无法真正积累许多具有相同 $p$ 的样本点并检验这些点中的相对频率。出现这种情况时，一种做法是考察所有预测概率落在某个小区间 \[$p,p +epsilon"";""$ 内的样本点，此时

#deq(none)[$§$]

观测到的相对频率最好也落在该区间内。下文的 11.7 节展示了其中一些相关计算。

第二种做法是使用所谓的恰当评分规则（proper scoring rule），它是结果变量与预测概率的函数，当且仅当预测是校准的时候才取得最小值。对于二元结果，一种恰当评分规则（也是历史上最早的）是 Brier 评分，

#deq("11.21")[$n^(-1) sum (y -p)^2 \ i i$]

另一种则是（归一化的）负对数似然，

#deq("11.22")[$""| \ -n^(-1) sum^(n) y "log" p + (1 -y) "log" (1 -p) \ i i i i$]

当然，恰当评分规则更适合在样本外评估，退而求其次也应通过交叉验证来评估，而不是在样本内评估。不过，即便是样本内评估也比什么都不做要好——而什么都不做的情况实在太常见了。

== 11.6 一个玩具示例

下面是一个完整的 R 示例，使用图 11.1 右上面板中的数据。50 $×$ 2 的矩阵 `x` 存放输入变量（各坐标独立且均匀分布于 \[$-1, 1"""",""$ 上），`y.1` 则存放对应的

#deq(none)[$-$]

……的类别标签，这些标签本身由一个逻辑回归生成，其中 $beta_0$ =0$.5,""$ $beta$ = ($-1, 1"".$

```r
df <- data.frame(y = y.1, x1 = x[, 1], x2 = x[, 2])
logr <- glm(y ~ x1 + x2, data = df, family = "binomial")
```

用极大似然拟合的模型的偏差（deviance），是其对数似然与饱和模型（即每个观测对应一个参数的模型）的最大对数似然之差的两倍。理想情况下，饱和模型能够完美拟合。#footnote[乘以因子 2 是为了让偏差服从 $chi^2$ 分布。具体来说，如果含 $p$ 个参数的模型是正确的，那么当 $n ->∞$时，偏差将趋近于自由度为 $n -p$ 的 $chi^2$ 分布。] 这里的饱和模型会给观测到的结果#footnote[当存在输入特征相同但类别不同的多个观测时，这是不可能做到的。]赋予概率 1，而 1 的对数为零，所以 $D$ = 2$ℓ(beta hat_0,hat(beta)).$ 零偏差（null deviance）是仅使用常数偏置 $beta_0$ 并把

其余的 $beta$ 设为 0 所能达到的效果。拟合后的模型显然比这有所改进。

如果我们关心估计模型的推断统计量，可以用 `summary` 来查看，就像 `lm` 那样：

```r
summary(logr, digits = 2, signif.stars = FALSE)
##
## Call:
## glm(formula = y ~ x1 + x2, family = "binomial", data = df)
##
## Deviance Residuals:
##     Min       1Q   Median       3Q      Max
## -2.34521  -0.82798   0.01499   0.83880   2.07197
##
## Coefficients:
##           Estimate Std. Error z value Pr(>|z|)
## (Intercept)  -0.5091    0.3793  -1.342  0.17957
## x1          -2.2365    0.7293  -3.067  0.00216 **
## x2          2.4894    0.8556   2.909  0.00362 **
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
##
## (Dispersion parameter for binomial family taken to be 1)
##
##    Null deviance: 69.315  on 49  degrees of freedom
## Residual deviance: 48.929  on 47  degrees of freedom
## AIC: 54.929
##
## Number of Fisher Scoring iterations: 5
```

```r
simulate.from.logr <- function(df, mdl) {
   probs <- predict(mdl, newdata = df, type = "response")
   df$y <- rbinom(n = nrow(df), size = 1, prob = probs)
   return(df)
}
```

代码示例 27：从估计的逻辑回归模型进行模拟的代码。默认情况下

#emph[(type="link")，对于逻辑回归，predict 返回对数几率的预测值；改变] 

#emph[将 type 设为 "response" 则返回概率。] 

逻辑回归的拟合值是类别概率；下面这行代码给出（样本内的）误分类率。

```r
mean(ifelse(fitted(logr) < 0.5, 0, 1) != df$y)
## [1] 0.16
```

16% 的错误率听起来可能很差，但从图 11.1 的等高线可以看出，许多概率都接近 0$.5,""$，这意味着这些类别本来就确实难以预测。

为了检验逻辑回归假设的成立程度，我们把它与广义可加模型（GAM）进行比较。我们将使用与第 8 章拟合可加模型时相同的估计 GAM 的包 `mgcv`。

```r
library(mgcv)
(gam.1 <- gam(y ~ s(x1) + s(x2), data = df, family = "binomial"))
##
## Family: binomial
## Link function: logit
##
## Formula:
## y ~ s(x1) + s(x2)
##
## Estimated degrees of freedom:
## 1.00 2.09  total = 4.09
##
## UBRE score: 0.03774858
```

这会对同一数据拟合一个 GAM，对两个输入变量都使用样条平滑。（图 11.2 展示了偏响应函数。）其（样本内的）偏差为

```r
signif(gam.1$deviance, 3)
## [1] 43.7
```

它低于逻辑回归的偏差，因此 GAM 赋予数据更高的似然。这是意料之中的；问题在于这一差异是否显著，还是仍在逻辑回归成立时我们应当预期的范围之内。为了检验这一点，我们需要从逻辑回归模型进行模拟。

现在我们从拟合好的模型中进行模拟，并重新拟合逻辑回归和 GAM。

```r
delta.deviance.sim <- function(df, mdl) {
   sim.df <- simulate.from.logr(df, mdl)
```

```r
plot(gam.1, residuals = TRUE, pages = 0)
```

#fig("11.2", [对由逻辑回归模拟的数据拟合广义可加模型（GAM）时估计出的偏响应函数。注意纵轴是对数几率（logit）尺度。], image("figures/fig_11_2.png", width: 86%))

```r
   GLM.dev <- glm(y ~ x1 + x2, data = sim.df, family = "binomial")$deviance
   GAM.dev <- gam(y ~ s(x1) + s(x2), data = sim.df, family = "binomial")$deviance
   return(GLM.dev - GAM.dev)
}
```

请注意，在这个模拟中，我们并没有生成新的$arrow(X)$值。逻辑回归和 GAM 都是对给定输入条件下的响应进行建模的模型，它们对输入如何分布并不作假设，甚至不关心讨论输入的分布是否有意义。

最后，我们重复模拟很多次，看看观测到的偏差之差落在抽样分布中的什么位置。

```r
(delta.dev.observed <- logr$deviance - gam.1$deviance)
## [1] 5.212441
delta.dev <- replicate(100, delta.deviance.sim(df, logr))
mean(delta.dev.observed <= delta.dev)
## [1] 0.41
```

换句话说，GAM 比逻辑回归更好地拟合数据的程度相当接近零分布的中心。由于示例数据确实来自逻辑回归，这让人松了一口气。

```r
hist(delta.dev, main = "", xlab = "Amount by which GAM fits better than logistic regression")
abline(v = delta.dev.observed, col = "grey", lwd = 4)
```

#fig("11.3", [在由逻辑回归生成的数据上，GAM 与逻辑回归之间偏差之差的抽样分布。灰色竖线标出了观测到的偏差之差。], image("figures/fig_11_3.png", width: 86%))

```r
snoqualmie <- scan("http://www.stat.washington.edu/peter/book.data/set1", skip = 1)
snoq <- data.frame(tomorrow = c(tail(snoqualmie, -1), NA), today = snoqualmie)
years <- 1948:1983
days.per.year <- rep(c(366, 365, 365, 365), length.out = length(years))
snoq$year <- rep(years, times = days.per.year)
snoq$day <- rep(c(1:366, 1:365, 1:365, 1:365), times = length(years)/4)
snoq <- snoq[-nrow(snoq), ]
```

代码示例 28：读入 Snoqualmie 数据集并重新整理其形状。Guttorp 教授，他曾

#emph[慷慨地提供了数据，并将其整理成每年各占一行，这相当] 

#emph[对 R 来说不太方便。] 

== 11.7 斯诺夸尔米瀑布的天气预报

在我们的实际数据示例中，我们将构建一个简单的天气预报器。数据由华盛顿州斯诺夸尔米瀑布从1948年初到1983年底的每日降水记录组成（图11.4）#footnote[我是从 Guttorp (1995) 那里得知这个数据集的；数据文件可通过用于读入数据以及将其整理成更适合 R 使用的形式的命令获取。]。数据文件的每一行代表不同年份；每一列记录一年中对应日期的当日降水量（雨或雪），以 1\/100 英寸为单位。由于闰日的存在，共有366列，其中最后一列在每四年中有三年为 NA 值。

我们要做的是根据今天的天气预测明天的天气。如果我们住在斯诺夸尔米瀑布，或者经营当地的一家水力发电厂，又或者是瀑布本身的旅游景点，这都会引起我们的兴趣。检查数据的分布（图11.5和11.6）表明，分布在零降水量处有一个很大的尖峰，并且无降水的日子可以跟在任何降水量的日子之后，但在强降水之后似乎不太常见。

```r
http://www.stat.washington.edu/peter/stoch.mod.data.html. See Code Example 28 for the
```

#fig("11.4", [华盛顿州斯诺夸尔米瀑布（Snoqualmie Falls），摄于一个低降水日。照片由 Jeannine Hall Gailey 提供，来自 `http://myblog.webbish6.com/2011/` `07/17-years-and-hoping-for-another-17.html`。], image("figures/fig_11_4.png", width: 86%))

```r
hist(snoqualmie, n = 50, probability = TRUE, xlab = "Precipitation (1/100 inch)")
rug(snoqualmie, col = "grey")
```

#fig("11.5", [Snoqualmie Falls 每日降水量的直方图], image("figures/fig_11_5.png", width: 86%))

```r
plot(tomorrow ~ today, data = snoq, xlab = "Precipitation today (1/100 inch)", ylab = "Precipitation
   cex = 0.1)
rug(snoq$today, side = 1, col = "grey")
rug(snoq$tomorrow, side = 2, col = "grey")
```

#fig("11.6", [散点图，展示相邻两天降水量之间的关系。注意，无降水的一天可以跟在降水量为任意数值的一天之后，但当起始日降水很少或没有降水时，无降水日似乎更为常见。], image("figures/fig_11_6.png", width: 86%))

这些事实表明，“无降水”是一类特殊事件，本身就值得预测（而不是仅仅把它当作降水量恰好为零的情形），因此我们将尝试用逻辑回归来做到这一点。具体而言，输入变量$X_i$将是第$i^(t h)$天的降水量，响应变量$Y_i$将是表示第$i + 1$天是否有任何降水的指示变量——也就是说，若$X_(i+1) >$ 0，则$Y_i$ = 1；而若$X_(i+1)$ = 0，则$Y_i$ = 0。根据图 11.6 以及常识，我们预计$X$的系数应为正。#footnote[这并不试图对明天是否会有降水以及降水量有多少进行建模。如果我们能把这一部分做对，就可以把那个单独做成一个模型。] 

估计很直接：

```r
snoq.logistic <- glm((tomorrow > 0) ~ today, data = snoq, family = binomial)
```

要查看拟合结果，请运行 `summary`：

```r
print(summary(snoq.logistic), digits = 3, signif.stars = FALSE)
##
## Call:
## glm(formula = (tomorrow > 0) ~ today, family = binomial, data = snoq)
##
## Deviance Residuals:
##   Min     1Q  Median     3Q    Max
## -4.525  -0.999   0.167   1.170   1.367
##
## Coefficients:
##           Estimate Std. Error z value Pr(>|z|)
## (Intercept) -0.43520   0.02163   -20.1   <2e-16
## today       0.04523   0.00131   34.6   <2e-16
##
## (Dispersion parameter for binomial family taken to be 1)
##
##    Null deviance: 18191  on 13147  degrees of freedom
## Residual deviance: 15896  on 13146  degrees of freedom
## AIC: 15900
##
## Number of Fisher Scoring iterations: 5
```

今日降水量的系数确实为正，并且（如果我们能信任 R 的假设）高度显著。还有一个截距项，略微为正。我们可以通过考虑无降水日的情况来理解截距项的含义。此时线性预测值就是截距 $-0.435,""$，预测的降水概率为 0$.393.$ 也就是说，即使今天没有降水，明天有降水的可能性也几乎与没有一样大。#footnote[对华盛顿州西部来说，这是合理的——但见下文。] 

我们可以通过绘制数据和预测值来更全面地了解模型的作用（图11.7）。这表明，随着今天降水量的增加，明天降水的概率稳步上升，但呈现出逻辑回归所特有的趋于平缓的特征。预测概率的（近似）95%置信限（仔细看）是不对称的。

```r
plot((tomorrow > 0) ~ today, data = snoq, xlab = "Precipitation today (1/100 inch)",
   ylab = "Positive precipitation tomorrow?")
rug(snoq$today, side = 1, col = "grey")
data.plot <- data.frame(today = (0:500))
pred.bands <- function(mdl, data, col = "black", mult = 1.96) {
   preds <- predict(mdl, newdata = data, se.fit = TRUE)
   lines(data[, 1], ilogit(preds$fit), col = col)
   lines(data[, 1], ilogit(preds$fit + mult * preds$se.fit), col = col, lty = "dashed")
   lines(data[, 1], ilogit(preds$fit - mult * preds$se.fit), col = col, lty = "dashed")
}
pred.bands(snoq.logistic, data.plot)
```

#fig("11.7", [数据（圆点），以及逻辑回归模型的预测概率（实线）和近似的 95% 置信区间（虚线）。注意，先在 logit 尺度上计算预测的标准误，再进行变换，比直接在概率尺度上求标准误的做法更好。], image("figures/fig_11_7.png", width: 86%))

效果如何？我们可以先把它与对数据的一种简单非参数平滑做比较，得到初步印象。记住，当 $Y$ 为二元变量时，Pr ($Y$ = 1$""|X$ =$x""$ = $bb(E) [Y |X]$ =$x"",""$，因此我们可以用平滑样条来估计 $bb(E) [Y |X]$ =$x""$（图 11.8）。作为模型这并不太好——它忽略了响应变量是二元事件而我们试图估计的是一个概率这一事实，也忽略了 $Y$ 的方差因此依赖于其均值等等——但至少有启发意义。

所得结果起初明显高于逻辑回归，随后趋于平缓，且上升得慢得多。尽管使用了交叉验证，它仍然带有不少看起来可疑的波动。

我们可以尝试拟合一个广义可加模型来做得更好。在只有一个预测变量的情形下，这意味着用非参数平滑来估计对数几率——我们仍然使用逻辑变换，但只要求对数几率随 $X,""$ 平滑变化，而不要求它是 $X.$ 的线性函数。结果（图 11.9）起初与样条相似，但波动更为夸张，并且带有置信区间。在 $X,""$ 取最大值处，置信区间几乎覆盖了从 0 到 1 的整个范围，考虑到那里数据的极度匮乏，这并不算不合理。

从图形上看，逻辑回归曲线几乎从不落在非参数预测的置信限之内。关于这两个模型之间的差异，我们能给出更定量的说法吗？

从数值上看，逻辑回归的偏差为 1$.59 × 10^4$，GAM 的偏差为 1$.51 × 10^4$。我们可以按照$§11.6.$中概述的检验流程进行：我们需要一个模拟器（它假定逻辑回归模型为真），并且需要在模拟数据上多次计算偏差之差。

```r
snoq.sim <- function(model = snoq.logistic) {
   fitted.probs = fitted(model)
   return(rbinom(n = length(fitted.probs), size = 1, prob = fitted.probs))
}
```

将模拟器与观测值做一个快速核对：

```r
summary(ifelse(snoq[, 1] > 0, 1, 0))
##   Min. 1st Qu.  Median   Mean 3rd Qu.   Max.
##  0.0000  0.0000  1.0000  0.5262  1.0000  1.0000
summary(snoq.sim())
##   Min. 1st Qu.  Median   Mean 3rd Qu.   Max.
##  0.0000  0.0000  1.0000  0.5241  1.0000  1.0000
```

这表明模拟器的行为还算正常。

接下来看偏差之差：

```r
diff.dev <- function(model = snoq.logistic, x = snoq[, "today"]) {
   y.new <- snoq.sim(model)
   GLM.dev <- glm(y.new ~ x, family = binomial)$deviance
   GAM.dev <- gam(y.new ~ s(x), family = binomial)$deviance
   return(GLM.dev - GAM.dev)
}
```

```r
plot((tomorrow > 0) ~ today, data = snoq, xlab = "Precipitation today (1/100 inch)",
   ylab = "Positive precipitation tomorrow?")
rug(snoq$today, side = 1, col = "grey")
data.plot <- data.frame(today = (0:500))
pred.bands(snoq.logistic, data.plot)
snoq.spline <- smooth.spline(x = snoq$today, y = (snoq$tomorrow > 0))
lines(snoq.spline, col = "red")
```

#fig("11.8", [同图 11.7，另加一条平滑样条（红色）。], image("figures/fig_11_8.png", width: 86%))

在我的计算机上运行一次大约需要 0$.6$ 秒。

最后，我们在原假设（即逻辑回归设定正确）下计算偏差之差的分布，以及相应的$p-$值：

```r
diff.dev.obs <- snoq.logistic$deviance - snoq.gam$deviance
null.dist.of.diff.dev <- replicate(100, diff.dev())
p.value <- (1 + sum(null.dist.of.diff.dev > diff.dev.obs))/(1 + length(null.dist.of.diff.dev))
```

使用一千次重复大约需要 67 秒，即一分多钟；它给出的 $p-$值为 $""<""$ $1""/101.$（一次未展示的 1000 次重复的更长运行给出的 $p-$值为 $""< 10^(-3).""$

在检测到逻辑模型存在问题之后，我们可以追问问题出在哪里。我们可以直接使用 GAM，但更有意思的做法是尝试诊断到底发生了什么。

就此而言，图 11.9 实际上有些误导性，因为它引导我们的目光去关注模型在较大$X,""$处的分歧，而实际上那里的数据点非常少，因此即使预测概率在那里差异很大，对总体似然差异的贡献也很小。真正更重要的是在 $X$ = 0 处发生的情况，那里包含数量极多的观测值（约占全部观测值的 47%），而且我们本来就有理由认为这是一个特殊取值。

我们试着在逻辑回归中为 $X$ = 0 引入一个虚拟变量，看看会发生什么。为数据框增加一个额外的列会比较方便：当 $X$ = 0 时记为 1，否则记为 0。

```r
snoq2 <- data.frame(snoq, dry = ifelse(snoq$today == 0, 1, 0))
snoq2.logistic <- glm((tomorrow > 0) ~ today + dry, data = snoq2, family = binomial)
snoq2.gam <- gam((tomorrow > 0) ~ s(today) + dry, data = snoq2, family = binomial)
```

注意，我也让 GAM 能够把零当作特殊取值来处理，方法是让它可以使用那个虚拟变量。原则上，只要有足够的数据，它自己就能判断这样做是否有用，但既然我们已经猜测它有用，我们

#deq(none)[$×^4$]

不妨直接把它包含进来。新的 GLM 的偏差为 1$.5$ 10，甚至低于之前的 GAM，而新的 GAM 的偏差为 1$.48 × 10^4.$重复设定检验就留作练习。图 11.10 展示了数据以及这两个新模型。在低降水量处二者极为接近，此后才逐渐分道扬镳。新的 GAM 是我们迄今见过的最平滑的模型，这表明之前的 GAM 是为了帮助捕捉零处的特殊取值而欠平滑了。

现在我们来看看校准。无降水日之后出现降水的实际比例为

```r
signif(mean(snoq$tomorrow[snoq$today == 0] > 0), 3)
## [1] 0.287
```

新的逻辑回归模型预测的是多少？

```r
signif(predict(snoq2.logistic, newdata = data.frame(today = 0, dry = 1), type = "response"),
   3)
##    1
## 0.287
```

这并不奇怪——我们为模型提供了一个专门的参数，就是为了让它把这个概率精确地拟合好！不过我们希望的是，这会改变模型对有降水日子的预测，使其变得更好。

观察拟合值的直方图（`hist(fitted(snoq2.logistic))`）可以看到，预测概率的分布在 0$.63,""$以下存在一个空隙，所以我们先来看预测概率介于 0$.63$和 0$.64.$之间的日子

```r
signif(mean(snoq$tomorrow[(fitted(snoq2.logistic) >= 0.63) & (fitted(snoq2.logistic) <
   0.64)] > 0), 3)
## [1] 0.526
```

还不错——但写起来有点麻烦。我们来写一个函数：

```r
frequency.vs.probability <- function(p.lower, p.upper = p.lower + 0.01, model = snoq2.logistic,
   events = (snoq$tomorrow > 0)) {
   fitted.probs <- fitted(model)
   indices <- (fitted.probs >= p.lower) & (fitted.probs < p.upper)
   ave.prob <- mean(fitted.probs[indices])
   frequency <- mean(events[indices])
   se <- sqrt(ave.prob * (1 - ave.prob)/sum(indices))
   return(c(frequency = frequency, ave.prob = ave.prob, se = se))
}
```

我增加了一个平均预测概率的计算，以及一个粗略的标准误估计——即当观测值确实是以这些预测概率#footnote[这一点可以通过对每个点的预测方差取平均来改进，但既然使用的概率区间宽度为 0$.01$，这样做几乎不值得费这个功夫。]为参数的二项分布时，我们应当预期的标准误。在贸然行动之前，先试用一下这个函数：

```r
frequency.vs.probability(0.63)
##  frequency   ave.prob        se
## 0.52603037 0.63414568 0.01586292
```

这与我们之前的计算结果一致。

现在我们可以对很多概率区间这样做：

```r
f.vs.p <- sapply(c(0.28, (63:100)/100), frequency.vs.probability)
```

这会带来一些不太理想的 R 杂物，可以这样清除：

```r
f.vs.p <- data.frame(frequency = f.vs.p["frequency", ], ave.prob = f.vs.p["ave.prob",
   ], se = f.vs.p["se", ])
```

然后就可以绘图了（图 11.11）。观测频率总体上相当接近预测概率。虽然我不想说这就是天气预报的终极答案#footnote[Guttorp (1995, ch. 2) 对这份数据有广泛的讨论，其中包括许多重要的改进，比如跨多天的相依性。]，但对于如此简单的模型来说，它的表现好得惊人。GAM 的校准检验我将留作另一道练习。

```r
library(mgcv)
plot((tomorrow > 0) ~ today, data = snoq, xlab = "Precipitation today (1/100 inch)",
   ylab = "Positive precipitation tomorrow?")
rug(snoq$today, side = 1, col = "grey")
pred.bands(snoq.logistic, data.plot)
lines(snoq.spline, col = "red")
snoq.gam <- gam((tomorrow > 0) ~ s(today), data = snoq, family = binomial)
pred.bands(snoq.gam, data.plot, "blue")
```

#fig("11.9", [同图 11.8，但增加了一条广义可加模型曲线（蓝线）及其置信限（蓝色虚线）。], image("figures/fig_11_9.png", width: 86%))

```r
plot((tomorrow > 0) ~ today, data = snoq, xlab = "Precipitation today (1/100 inch)",
   ylab = "Positive precipitation tomorrow?")
rug(snoq$today, side = 1, col = "grey")
data.plot = data.frame(data.plot, dry = ifelse(data.plot$today == 0, 1, 0))
lines(snoq.spline, col = "red")
pred.bands(snoq2.logistic, data.plot)
pred.bands(snoq2.gam, data.plot, "blue")
```

#fig("11.10", [同图 11.9，但允许两个模型使用一个指示今天完全无雨的哑变量（$X$ = 0）。], image("figures/fig_11_10.png", width: 86%))

```r
plot(frequency ~ ave.prob, data = f.vs.p, xlim = c(0, 1), ylim = c(0, 1), xlab = "Predicted probabil
   ylab = "Observed frequencies")
rug(fitted(snoq2.logistic), col = "grey")
abline(0, 1, col = "grey")
segments(x0 = f.vs.p$ave.prob, y0 = f.vs.p$ave.prob - 1.96 * f.vs.p$se, y1 = f.vs.p$ave.prob +
   1.96 * f.vs.p$se)
```

#fig("11.11", [修改后的逻辑回归模型 `snoq2.logistic` 的校准图。各点表示每个预测概率水平上降水的实际频率。竖线是在给定预测概率和观测数的情况下，该频率的（近似）95% 抽样区间。], image("figures/fig_11_11.png", width: 86%))

== 11.8 多于两类的逻辑回归

如果 $Y$ 可以取多于两个的值，比如共有 $k$ 个取值，我们仍然可以使用逻辑回归。此时不再只有一组参数 $beta_0,beta,""$，而是 0 : ( 中的每个类别 $c$ 都有自己的截距项 $beta_0^((c))$和向量 $beta^((c)),""$，预测的条件概率则为$k -1""$

#deq("11.23")[$"Pr"(Y=c|arrow(X)=x)= frac(e^(beta 0(c)+"xdotbeta"(c)), product_c e^(beta)0^((c)+"xdotbeta"(c)))$]

你可以验证，当只有两个类别（比如 0 和 1）时，方程 11.23 就退化为方程 11.5，其中 $beta_0$ =$beta_0^((1))-beta_0^((0))$且 $beta$ =$beta^((1)) -beta^((0)).$ 事实上，无论有多少个类别，我们总可以选定其中一个，比如$c = 0,""$，并将其参数固定为恰好为零，而不失一般性（练习 11.2）#footnote[由于我们可以任意选择将哪个类别的参数“置零”而不影响预测概率，严格来说，式 11.23 中的模型是不可识别的。也就是说，不同的参数设定会导致完全相同的结果，因此我们无法利用数据判断哪一组参数才是正确的。通常的应对办法是采用一个约定：我们决定将第一个类别的参数置零，然后估计其他类别的对比参数。]。

似然的计算仍照旧进行（只是簿记工作更多），极大似然估计也是如此。

至于 R 的实现，长期以来最简单的办法其实是使用用于神经网络的`nnet`包（Venables and Ripley, 2002）。最近，`mgcv`包中的 `multiclass` 函数也能完成同样的工作，而且其接口更接近你在 `glm` 中已经熟悉的形式

```r
and gam.
```

== 习题

11.1#emph[“我们通过预测最可能的类别来最小化误分类率”]：设$mu(x)$

#deq(none)[$b e "our" "predicted" "class","either" 0 o r 1. "Our" "error" "rate" i s "then" "Pr" (Y=mu). "Show" hat("that") \_("Pr" (Y=mu) =)bb(E)[""_((Y-mu)2)]_(. "Further" "show" "that")bb(E)[""_((Y-mu)2|X=x)]_(= "Pr" (hat(Y)= 1|X=x) (1-) \ 2 mu(x))hat(+)mu^2(x). hat("Conclude")b y "showing" "that" "if" "Pr" (Y hat(= 1)|X=x)>0.5,"the" "risk" o f "mis"- \ hat("classification")i s "minimized" b y "taking" mu=1,"that" "if" "Pr" (Y= 1|X=x)<0.5 "the" "risk" i s \ "minimized" b y "taking" hat(mu)=0,"and" "that" hat("when")"Pr" (Y= 1|X=x)=0.5 "both" "predictions" "are"$]

风险相同。

#deq(none)[$(c)(c)$]

11.2如式 11.23 所示的多类逻辑回归，对每个类别都有参数$beta_0$和$beta$

#deq(none)[$c. "Show" "that" w e "can" "always" "get" "the" "same" "predicted" "probabilities" b y "setting" beta^((c))= 0,beta^((c))= \ 0 \ 0 "for" "any" "one" "class" c,"and" "adjusting" "the" "parameters" "for" "the" "other" "classes" a p∝"riately".$]

11.3求只有一个自变量的逻辑回归对数似然的一阶和二阶导数

明确写出牛顿法迭代一步的公式。

解释这与重加权最小二乘的关系。

11.4#emph[用逻辑回归建立直觉] 

在一个分类问题中，我们得到如上图所示的数据，两个类别分

#deq(none)[$"dicated" b y "whether" a "point" i s "plotted" "with"+o r-. W e "decide" t o "use" a "logistic" "regression" \ "model". W e "estimate" beta^ˆ 0= 0,beta^ˆ 1= 1 "and" beta^ˆ 2= 1.$]

#deq(none)[$1. "Draw" "the" "line" "where" "the" "log"-"odds"= 0,"and" s o "where" p = 1/2. "Does" "this" "separate" "most" \ o f "the"+"points" "from" "the"-"points"?"Does" i t "separate" "all" o f "them"?$]

2. 解释为什么标记为 A 和 B 的点具有完全相同的概率

#deq(none)[$Y= 1,"and" "why" "that" "probability" "will" b e> 1/2. \ 3. "Explain" "why" "the" "point" "marked" C "will" "have" "nearly" "the" "same" "probability" "for" Y=1 a s$]

与 A 和 B 相同，而点 D 的概率要低得多，尽管 D 比 C 离 A 和 B 都

更近。

