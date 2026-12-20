#import "../template.typ": *
#import "../figures.typ": *

#apphead("C", [均值、期望、方差与协方差])

#sec("C.1", [求和与 sigma 记号])

如果你已经理解 sigma 记号，请跳过本节。

正如我们在小学学到的，10、12、10 和 8 的和是

$ 10 + 12 + 10 + 8 = 40 $

为推广这个计算，假设我们有 4 个任意数 $x_1, x_2, x_3$ 和 $x_4$。它们的和是

$ x_1 + x_2 + x_3 + x_4 $

这个和也可以用“sigma 记号”写成

$ sum_(i=1)^4 x_i $

“$sum$”符号是希腊字母 sigma，表示求和。下标“$i = 1$”表示求和从 $x_1$ 开始，上标“4”表示求和到 $x_4$ 结束。

更一般地，如果数的个数是未知量 $N$，那么它们的和是

$ sum_(i=1)^N x_i = x_1 + x_2 + dots.c + x_N $

有时求和会不写上下限，如

$ sum_i x_i $

这表示对所有项求和，无论有多少项。

当求和写在段落正文中时，上下限看起来像下标和上标，如 $sum_(i=1)^N x_i$。

#sec("C.2", [均值])

$N$ 个数 $x_1, x_2, dots, x_N$ 的均值为

$ overline(x) = frac(1, N) sum_(i=1)^N x_i $

用具有特定值的元素计数来表示均值往往更方便。例如，假设我们处理的数据由 2、1 和 1 三个数组成。用这些数据，$N = 3$，$overline(x) = (2 + 1 + 1) slash 3 = 4 slash 3$。

为重新表达这个计算，令 $n_x$ 表示值 $x$ 在数据中出现的次数。这些数据中有一个 2，所以 $n_2 = 1$；有两个 1，所以 $n_1 = 2$。用这个记号，数据集的大小为

$ N = sum_x n_x = 3 $

并且

#eqn("C.1", $ overline(x) = frac(1, N) sum_x x n_x = 4 slash 3 $)

#exerline("C–1", [用我们的三值数据集和方程 C.1，代入 $N$、$x$ 和 $n_x$ 的值，验证 $overline(x) = 4 slash 3$。])

#sec("C.3", [相对频率])

方程 C.1 可以更紧凑地写成

#eqn("C.2", $ overline(x) = sum_x x p_x $)

其中 $p_x = n_x slash N$ 是数据中值为 $x$ 的元素的相对频率。

#exerline("C–2", [给定由 2、1 和 1 三个数组成的数据，$p_0$、$p_1$ 和 $p_2$ 分别是多少？])
#exerline("C–3", [假设 $p_0 = 1 slash 10$、$p_1 = 2 slash 10$、$p_3 = 1 slash 10$、$p_4 = 4 slash 10$，其他所有 $p_i$ 都为零。均值是多少？])

#sec("C.4", [期望])

同样的公式也出现在概率论中。假设某个变量 $X$ 取无法精确预测的值，但这些值以指定的概率 $p_1, p_2, dots$ 出现。那么 $X$ 称为“随机变量”，其期望 $EE[x]$ 定义为

$ EE[X] = sum_x x p_x $

这与方程 C.2 完全相同，只是 $p_x$ 是概率而不是相对频率。（这不是巧合，因为概率就是相对频率。）期望是一种平均，其中的权重是概率而不是相对频率。

最后，假设 $X$ 是连续变量，比如身高，在从 $a$ 到 $b$ 的范围内取值。那么你无法枚举 $X$ 的可能值。其期望写为

$ EE[X] = integral_a^b x f(x) d x $

其中 $f(x) d x$ 可以看成 $X$ 取值落在从 $x$ 到 $x + d x$ 的（非常小）区间内的概率，因此类似于离散表述中的 $p_x$。“$integral$”符号表示“积分”，通常在微积分第二门课程中讲授。如果你没学过那门课，就把积分看作求和即可。

#subhead("C.4.1", [期望的性质])

如果 $a$ 和 $b$ 是常数，$X$ 和 $Y$ 是随机变量，那么

#eqn("C.3", $ EE[a] = a $)

#eqn("C.4", $ EE[a X] = a EE[X] $)

#eqn("C.5", $ EE[X + Y] = EE[X] + EE[Y] $)

这里我不证明这些性质，而是用平均值来说明它们。它们对平均值也成立，因为期望只是一种特殊的平均。

*常数的平均*　4、4 和 4 的平均是 4。这就是为什么当 $a$ 是常数时 $EE[a] = a$。

*$a X$ 的平均*　从数 1、3、5 开始。这些数的和是 9，平均是 3。现在把每个数乘以常数 $a$，所得数之和为

$ a + 3a + 5a = a times (1 + 3 + 5) = 9a $

平均为 $9a slash 3 = 3a$，即原平均的 $a$ 倍。这就是为什么当 $a$ 是常数时 $EE[a X] = a EE[X]$。

*$X + Y$ 的平均*　考虑下表：

#grid(
  columns: (auto, auto, auto), column-gutter: 2em, row-gutter: 0.3em,
  align: center,
  stroke: (x, y) => if y == 0 or y == 3 { (bottom: 0.5pt) } else { none },
  [$X$], [$Y$], [$X + Y$],
  [0], [2], [2],
  [2], [3], [5],
  [7], [7], [14],
  [和], [9], [12], [21],
)

$X$ 的平均是 3，$Y$ 的平均是 4，$X + Y$ 的平均是 7。这说明

$ EE[X + Y] = EE[X] + EE[Y] $

#exerline("C–4", [$EE[3]$ 是多少？])
#exerline("C–5", [如果 $EE[X] = 5$，那么 $EE[2X]$ 是多少？])
#exerline("C–6", [如果 $EE[X] = 5$ 且 $EE[Y] = 6$，那么 $EE[2X + 3Y]$ 是多少？])
#exerline("C–7", [如果 $a$、$EE[X]$ 和 $EE[Y^2]$ 的值未知，那么 $EE[a X + b Y^2]$ 是多少？])

#sec("C.5", [方差])

度量变异的方法有很多，其中最常用的是方差。方差是与均值之差的平方的平均。例如，假设我们处理由 10、12、10 和 8 组成的数据。均值是 10，所以方差为

$ V = ((10 - 10)^2 + (12 - 10)^2 + (10 - 10)^2 + (8 - 10)^2) slash 4 = 2 $

表示方差的方式多种多样，包括

#eqn("C.6", $ V = N^(-1) sum_i (x_i - overline(x))^2 = sum_x (x - overline(x))^2 p_x = sum_x x^2 p_x - overline(x)^2 $)

#exerline("C–8", [验证方程 C.6 中的公式彼此等价。])
#exerline("C–9", [数 3、9、15 和 8 的均值和方差是多少？])

如果 $X$ 是随机变量（而不是数据），其方差为

#eqn("C.7", $ V[X] = EE[(X - EE[X])^2] $)

注意这个表达式与方程 C.6 的相似之处。方差也可以写成下列两种方式之一：

#eqn("C.8", $ V[X] = EE[X^2] - EE[X]^2 $)

#eqn("C.9", $ V[X] = EE[X(X - EE[X])] $)

无论随机变量是连续的还是离散的，这些表达式都成立。

#exerline("C–10", [证明：如果 $a$ 是常数、$X$ 是随机变量，那么 $V[a X] = a^2 V[X]$。])

#sec("C.6", [协方差])

两组数 $x_1, dots, x_N$ 与 $y_1, dots, y_N$ 的协方差为

$ Cov(x, y) = frac(1, N) sum_(i=1)^N (x_i - overline(x))(y_i - overline(y)) $

其中 $overline(x)$ 和 $overline(y)$ 是两组数的均值。协方差的其他表达式包括

#eqn("C.10", $ Cov(x, y) = sum_(x y) (x - overline(x))(y - overline(y)) p_(x, y) $)

#eqn("C.11", $ Cov(x, y) = sum_(x y) x(y - overline(y)) p_(x, y) $)

#eqn("C.12", $ Cov(x, y) = sum_(x y) x y p_(x, y) - overline(x) overline(y) $)

这里 $p_(x, y)$ 是值为 $(x, y)$ 的数对的相对频率，求和遍及所有可能的数对。记号 $sum_(x y)$ 与 $sum_x sum_y$ 含义相同。

如果 $X$ 和 $Y$ 是随机变量（而不是数据），它们的协方差为

#eqn("C.13", $ Cov(X, Y) = EE[(X - EE[X])(Y - EE[Y])] $)

注意这个表达式与方程 C.12 的相似之处。协方差也可以写成下列两种方式之一：

#eqn("C.14", $ Cov(X, Y) = EE[X(Y - EE[Y])] $)

#eqn("C.15", $ Cov(X, Y) = EE[X Y] - EE[X] EE[Y] $)

#exerline("C–11", [用下面的数据计算 $x$ 与 $y$ 的协方差：])

#grid(
  columns: (auto, auto), column-gutter: 2em, row-gutter: 0.3em,
  align: center,
  stroke: (x, y) => if y == 0 { (bottom: 0.5pt) } else { none },
  [$x$], [$y$],
  [2], [3],
  [1], [2],
  [1], [1],
)
