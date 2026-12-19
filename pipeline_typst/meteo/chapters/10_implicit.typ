#import "../template.typ": *

= 第 10 章　隐式与半隐式格式

经济的显式格式所允许的时间步长（满足 CFL 判据的两倍）仍然明显短于准地转方程精确积分所需的时间步长，而准地转方程不允许快速振荡的波。因此这里考虑隐式格式，它有一个令人满意的性质：对任意时间步长都稳定。

== 10.1 隐式与显式格式：一个简单例子

对于隐式格式，空间项至少部分地在未知时间层上取值。让我们考察最简单的例子之一：一维扩散方程，也称为热传导方程（8.4）：

#eqn("10.1")[$ (partial u)/(partial t) = A (partial^2 u)/(partial x^2). $]

这个抛物型微分方程的形式求解需要一个初始条件以及两个边界条件；为了不无谓地复杂化问题，这里边界条件取为狄利克雷条件（参见 2.1 节）。

用空间中心有限差分离散该方程，并用欧拉前向格式在时间上积分。在传统的显式形式中，得到

#eqn("10.2")[$ u_i^(n+1) = u_i^n + A (Delta t)/((Delta x)^2) (u_(i-1)^n - 2 u_i^n + u_(i+1)^n), $]

它可以改写为

#eqn("10.3")[$ u_i^(n+1) = nu u_(i-1)^n + (1 - 2 nu) u_i^n + nu u_(i+1)^n, $]

其中 $nu equiv A Delta t \/ (Delta x)^2$ 与之前一样是冯·诺伊曼数。该方程关于 $u_i^(n+1)$ 是显式的，而 $u_i^(n+1)$ 是未知时间层 $n + 1$ 的值，因此可以求解。进行稳定性分析可知，它在 $nu <= 1 \/ 2$ 时条件稳定（$-1 <= lambda <= 1$）。要得到仅含正根（$0 <= lambda <= 1$）的无振荡解，更严格的条件是 $nu <= 1 \/ 4$。

类似的方法若把空间项取在未知时间层 $n + 1$，则得到全隐式离散

#eqn("10.4")[$ u_i^(n+1) = u_i^n + nu [u_(i-1)^(n+1) - 2 u_i^(n+1) + u_(i+1)^(n+1)], $]

它可以把所有时间步 $n + 1$ 的项放到左边，改写为

#eqn("10.5")[$ -nu u_(i-1)^(n+1) + (1 + 2 nu) u_i^(n+1) - nu u_(i+1)^(n+1) = u_i^n. $]

这种隐式离散是无条件稳定的。求解该方程需要考虑所有格点 $i$。在目前线性化热传导方程的情形中，问题可以表示成线性方程组 $A arrow(X) = arrow(B)$，其中 $A$ 是矩阵，$arrow(X)$ 是由时间 $n + 1$ 的未知 $u$ 值构成的向量，$arrow(B)$ 是由已知 $u$ 值构成的向量：

#eqn("10.6")[$
  mat(
    1 + 2 nu, -nu, 0, dots, 0;
    -nu, 1 + 2 nu, -nu, dots, 0;
    0, -nu, 1 + 2 nu, dots, 0;
    dots.v, dots.v, dots.v, dots.down, dots.v;
    0, 0, dots, -nu, 1 + 2 nu
  )
  mat(
    u_2^(n+1); u_3^(n+1); dots.v; u_i^(n+1); dots.v; u_(I-1)^(n+1)
  )
  =
  mat(
    u_2^n + nu u_1^(n+1); u_3^n; dots.v; u_i^n; dots.v; u_(I-1)^n + nu u_I^(n+1)
  ).
$]

为便于教学，我们取 $u_1^(n+1)$ 和 $u_I^(n+1)$ 由狄利克雷边界条件已知。诺伊曼条件和柯西条件同样可以应用，但实现起来稍复杂一些。时间层 $n + 1$ 的解通过求解该方程组确定。因此隐式方法比显式方法在计算上要昂贵得多，但由于它无条件稳定，可以使用更大的时间步长。在目前的情形中，矩阵是三对角的，这在计算上是有利的，因为该问题可以用例如高斯消元法的简化版本——Thomas 算法来求解。

== 10.2 半隐式格式

半隐式格式在时间层 $n$ 与 $n + 1$ 的平均处计算空间导数，而不是像全隐式情形那样只在 $n + 1$ 处计算。若 $F(x, y, t)$ 是给定标量 $T(x, y, t)$ 的空间导数项，则可考虑 $u_(i,j)$ 时间演化方程离散版本的一般表达式：

#eqn("10.7")[$ (d u)/(d t) = F(x, y) => (u_(i,j)^(n+1) - u_(i,j)^n)/(Delta t) = (1 - beta) F_(i,j)^n + beta F_(i,j)^(n+1), $]

其中 $beta = 0$ 给出显式格式，$beta = 1$ 给出全隐式格式，$0 < beta < 1$ 给出半隐式格式。

一种常用的半隐式方法是 Crank–Nicolson 格式，其中 $beta = 0.5$，时间导数用通常的欧拉前向格式表示。因此包含空间导数的项以时间层 $n + 1/2$ 为中心，这实际上使该格式在时间上成为梯形隐式格式。通过在 $(i, n + 1/2)$ 附近进行泰勒展开，可以验证该格式在时间上具有二阶精度，相对于欧拉前向显式格式的一阶精度是明显的改进。

=== 10.2.1 一维扩散方程

热传导方程（8.4）通常与空间中心差分联系在一起。采用半隐式时间格式时，它变为

#eqn("10.8")[$ (u_i^(n+1) - u_i^n)/(Delta t) = (1 - beta) A (u_(i+1)^n - 2 u_i^n + u_(i-1)^n)/((Delta x)^2) + beta A (u_(i+1)^(n+1) - 2 u_i^(n+1) + u_(i-1)^(n+1))/((Delta x)^2). $]

半隐式 Crank–Nicolson 格式（$beta = 0.5$）在时间和空间上都具有二阶数值精度，因此截断误差为 $O[(Delta t)^2, (Delta x)^2]$。

=== 10.2.2 二维纯重力波

现在在 C 网格上用 Crank–Nicolson 格式和欧拉前向时间积分离散二维浅水重力波方程，即去掉科里奥利项的式（7.25）：

#eqn("10.9a")[$ u_(i,j)^(n+1) = u_(i,j)^n - (g Delta t)/(2 Delta x) (h_(i+1,j)^(n+1) - h_(i,j)^(n+1) + h_(i+1,j)^n - h_(i,j)^n), $]
#eqn("10.9b")[$ v_(i,j)^(n+1) = v_(i,j)^n - (g Delta t)/(2 Delta y) (h_(i,j+1)^(n+1) - h_(i,j)^(n+1) + h_(i,j+1)^n - h_(i,j)^n), $]
#eqn("10.9c")[$ h_(i,j)^(n+1) = h_(i,j)^n - H Delta t ((u_(i,j)^(n+1) - u_(i-1,j)^(n+1) + u_(i,j)^n - u_(i-1,j)^n)/(2 Delta x) + (v_(i,j)^(n+1) - v_(i,j-1)^(n+1) + v_(i,j)^n - v_(i,j-1)^n)/(2 Delta y)). $]

把波解

#eqn("10.10")[$ (u^n, v^n, h^n) = (u_0, v_0, h_0) lambda^n e^(I(k i Delta x + l j Delta y)), $]

代入这些方程，可以进行稳定性分析，得到

#eqn("10.11a")[$ u_0 (1 - lambda) = (g Delta t)/(2 Delta x) (1 + lambda) (e^(I k Delta x) - 1) h_0, $]
#eqn("10.11b")[$ v_0 (1 - lambda) = (g Delta t)/(2 Delta y) (1 + lambda) (e^(I l Delta y) - 1) h_0, $]
#eqn("10.11c")[$ h_0 (1 - lambda) = H Delta t (1 + lambda) ((1 - e^(-I k Delta x))/(Delta x) u_0 + (1 - e^(-I l Delta y))/(Delta y) v_0). $]

消去 $u_0$、$v_0$ 和 $h_0$，得到关于 $lambda$ 的如下二次方程：

#eqn("10.12")[$ lambda^2 - 2 lambda (1 - B)/(1 + B) + 1 = 0, quad B equiv 2 g H Delta t^2 [(sin^2(k Delta x \/ 2))/(Delta x^2) + (sin^2(l Delta y \/ 2))/(Delta y^2)], $]

其两个根为

#eqn("10.13")[$ lambda_(1,2) = (1 - B)/(1 + B) plus.minus 2 i (sqrt(B))/(1 + B). $]

这两个放大因子的绝对值为

$ abs(lambda_(1,2))^2 = ((1 - B)/(1 + B))^2 + ((2 sqrt(B))/(1 + B))^2 = 1, $

因此该格式无条件稳定。该格式也称为“中性稳定”，因为 $abs(lambda) = 1$ 恰好处于稳定边缘。

这个 Crank–Nicolson 格式的应用例子展示了半隐式方法的威力：它们既把时间截断误差从 $O(Delta t)$ 减小到 $O[(Delta t)^2]$，又使格式无条件稳定。

为求解由式（10.9）构成的方程组（下一节将这样做），可以分别对第一式和第二式施加算子 $delta_x$ 和 $delta_y$，并把结果代入第三式，从而从第三式中消去 $delta_x u^(n+1)$ 和 $delta_y v^(n+1)$。这给出以线性矩阵方程组形式表示的高度 $h$ 方程组，其中涉及区域中的每个格点。该问题可以用例如类似于上一章讨论的迭代过程求解：

+ 先给出 $h^(n+1)$ 的一个初始猜测，通常取为 $h^n$。
+ 在每个格点处，$h^(n+1)$ 的值必须满足该方程。
+ 重复前一步，直到每个格点的变化都小于某个预先给定的小值为止。

== 10.3 Kwizak 与 Robert 的半隐式方法

在处理浅水方程时，Kwizak 和 Robert（1971）选择对时间层 $n + 1$ 的变量使用蛙跃格式和半隐式差分系统。控制方程可写成紧凑形式：

#eqn("10.14a")[$ (partial u)/(partial t) = -g (partial h)/(partial x) + A_u, $]
#eqn("10.14b")[$ (partial v)/(partial t) = -g (partial h)/(partial y) + A_v, $]
#eqn("10.14c")[$ (partial h)/(partial t) = -H ((partial u)/(partial x) + (partial v)/(partial y)) + A_h, $]

其中 $A_u$、$A_v$ 和 $A_h$ 表示式（7.25）中描述纯重力波传播时省略的项。这次我们对含空间导数的项在一个以时间 $n$ 为中心、长度为 $2 Delta t$ 的时间区间上应用隐式差分，取 $beta = 0.5$，时间步用 $n - 1$ 和 $n + 1$，而不是之前的 $n$ 和 $n + 1$。空间导数采用二阶中心格式，时间导数采用蛙跃格式，因此离散系统为

#eqn("10.15a")[$ u^(n+1) = u^(n-1) - g Delta t (delta_x h^(n-1) + delta_x h^(n+1)) + 2 Delta t A_u^n, $]
#eqn("10.15b")[$ v^(n+1) = v^(n-1) - g Delta t (delta_y h^(n-1) + delta_y h^(n+1)) + 2 Delta t A_v^n, $]
#eqn("10.15c")[$ h^(n+1) = h^(n-1) - H Delta t (delta_x u^(n-1) + delta_y v^(n-1) + delta_x u^(n+1) + delta_y v^(n+1)) + 2 Delta t A_h^n. $]

现在对第一式施加算子 $delta_x$，对第二式施加 $delta_y$，并把结果相加。引入记号

#eqn("10.16")[$ delta_(x x) h = delta_x (delta_x h) quad "和" quad delta_(y y) h = delta_y (delta_y h), $]

得到

$ (delta_x u + delta_y v)^(n+1) = (delta_x u + delta_y v)^(n-1) - g Delta t [(delta_(x x) + delta_(y y)) h^(n-1) + (delta_(x x) + delta_(y y)) h^(n+1)] + 2 Delta t (delta_x A_u + delta_y A_v)^n. $

将其右端代入式（10.15c），并定义有限差分拉普拉斯算子

#eqn("10.17")[$ nabla_*^2 equiv delta_(x x) + delta_(y y), $]

可得

#eqn("10.18")[$ h^(n+1) = h^(n-1) - 2 H Delta t (delta_x u + delta_y v)^(n-1) + g H Delta t^2 (nabla_*^2 h^(n-1) + nabla_*^2 h^(n+1)) + 2 Delta t [A_h - H Delta t (delta_x A_u + delta_y A_v)]^n. $]

此外再引入定义

#eqn("10.19")[$ F^(n-1) equiv h^(n-1) - 2 H Delta t (delta_x u + delta_y v)^(n-1) + g H Delta t^2 nabla_*^2 h^(n-1), $]
#eqn("10.20")[$ G^n equiv 2 Delta t [A_h - H Delta t (delta_x A_u + delta_y A_v)]^n, $]

该结果可表述为

#eqn("10.21")[$ h^(n+1) - g H Delta t^2 nabla_*^2 h^(n+1) = F^(n-1) + G^n, $]

这里各项的排列表明，在时间层 $n$，该方程右端在所有格点都已知。这是一个椭圆型偏微分方程，类似于亥姆霍兹方程

#eqn("10.22")[$ nabla^2 h + a h + b(x, y) = 0. $]

求解这个标准问题有多种方法。一旦解出 $h^(n+1)$，就可以直接从式（10.15）求得 $u^(n+1)$ 和 $v^(n+1)$。
