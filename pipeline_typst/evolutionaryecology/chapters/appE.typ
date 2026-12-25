#import "../template.typ": *
#import "../figures.typ": *

#apphead("E", [隐函数])

#block(breakable: true)[
#set par(leading: 0.72em, spacing: 0.45em)

图 E.1 显示了 $w(x, y)$ 的等高线图，这是一个把适应度表示为两个变量 $x$ 和 $y$ 的假想函数。沿着每条等高线，$w(x, y)$ 是常数。想必我们有一个把适应度（$w$）表示为 $x$ 和 $y$ 的函数的表达式，但可能无法把 $y$ 显式写成 $x$ 的函数。我们只知道沿着给定等高线，$w(x, y)$ 等于某个常数 $k$。尽管如此，沿着这条线，$y$ 确实以可预测的方式响应 $x$ 的变化而变化。换句话说，方程 $w(x, y) = k$ 把 $y$ 定义为 $x$ 的隐函数。

在进化生态学中，我们常常关心隐函数的导数。但如果没有 $y(x)$ 的显式公式，怎样才能计算 $d y slash d x$？这类问题都可以用微积分中的隐函数定理回答。

假设两个变量都改变数值，一个从 $x$ 变为 $x + d x$，另一个从 $y$ 变为 $y + d y$。如果这些变化很小，由此产生的 $w$ 变化近似为（见附录 D）

$ d w = frac(partial w, partial x) d x + frac(partial w, partial y) d y $

如果这些变化使我们沿一条等高线移动，那么 $y$ 的变化不是任意的，而是大小为 $d y = (d y slash d x) d x$ 的补偿性变化。因此，$d w$ 可以改写为

$ d w = frac(partial w, partial x) d x + frac(partial w, partial y) frac(d y, d x) d x $

#fig("E.1", [适应度函数 $w(x, y)$ 的等高线图。虚线连接适应度相等的点。], fig-E-1())

现在沿着任一等高线，$w$ 是常数，所以 $d w = 0$。这意味着

#eqn("E.1", $ frac(d y, d x) = - frac(partial w slash partial x, partial w slash partial y) $)

*例子*　假设

$ w(x, y) = x^(1\/3) y^(2\/3) $

我们可以用方程 E.1 求沿任一等高线的 $d y slash d x$。

我们需要两个偏导数：

$ partial w slash partial x = (1\/3) x^(-2\/3) y^(2\/3) quad "和" quad partial w slash partial y = (2\/3) x^(1\/3) y^(-1\/3) $

把它们代入方程 E.1 得到

$ frac(d y, d x) = - frac((1\/3) x^(-2\/3) y^(2\/3), (2\/3) x^(1\/3) y^(-1\/3)) = -y slash (2x) $

下面是在 Maple 中进行的同样分析：

#maple[
```text
> w := x^(1/3) * y^(2/3);
(1/3)
(2/3)
w := x
y
> -diff(w, x)/diff(w,y);
y
- ---
2 x
```
]
]
