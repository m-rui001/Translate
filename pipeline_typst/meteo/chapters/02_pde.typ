#import "../template.typ": *

= 第 2 章　偏微分方程

在深入讨论数值方法的细节之前，我们先对气象学与海洋学中最常出现的偏微分方程（PDE）类型进行分类。偏微分方程在应用数学和工程中极为重要，因为许多实际物理过程都可以用它们来建模。模拟海洋与大气环流所需的二阶线性偏微分方程可以分为三类：椭圆型、抛物型和双曲型。二维情形下，这些偏微分方程是如下一般的二阶线性方程：

#eqn("2.1")[$ a (partial^2 u)/(partial x^2) + b (partial^2 u)/(partial x partial y) + c (partial^2 u)/(partial y^2) + d (partial u)/(partial x) + e (partial u)/(partial y) + f u + g = 0. $]

该方程有两个自变量（$x$ 和 $y$）、一个因变量（$u$）以及两个未指定的函数（$f$ 和 $g$）。下面我们将说明，通过把 $x$、$y$ 和 $u$ 变换为新变量，可以把式（2.1）应用于任意二阶线性偏微分方程并对其进行分类。

读者可能注意到，这个表达式与圆锥曲线方程有些相似：

#eqn("2.2")[$ a x^2 + b x y + c y^2 + d x + e y + f = 0, $]

其中 $a$、$b$、$c$、$d$、$e$ 和 $f$ 为常数。如图 2.1 所示，根据 $b^2 - 4 a c$ 分别为负、等于零或正，该代数方程分别表示椭圆、抛物线或双曲线。

#figimg("2.1", [圆锥曲线示意图，即椭圆、抛物线和双曲线。注意这些式（2.2）的几何表示并不是式（2.1）所给一般偏微分方程的解。], "figures/fig2.1.svg", width: 56%)

这表明我们可以类似地根据表 2.1 对偏微分方程进行分类。

#block(width: 100%, breakable: false)[
#tabcap("2.1", [三类偏微分方程及其不同类型边界条件的分类。狄利克雷边界条件给定区域边界上的函数值；诺伊曼边界条件给定区域边界上函数法向导数的值；柯西边界条件同时给定区域边界上函数及其法向导数的值。])
#align(center, table(
  columns: (auto, auto, auto, auto),
  stroke: none,
  align: (center + horizon, center + horizon, left + horizon, center + horizon),
  inset: (x: 6pt, y: 5pt),
  table.hline(stroke: 0.8pt),
  [*PDE*], [*$b^2 - 4 a c$*], [*边界条件与初始条件*], [*例子*],
  table.hline(stroke: 0.5pt),
  [椭圆型], [$b^2 - 4 a c < 0$], [狄利克雷/诺伊曼/柯西], [拉普拉斯方程],
  [抛物型], [$b^2 - 4 a c = 0$], [一个初始条件 + 两个边界条件], [扩散方程],
  [双曲型], [$b^2 - 4 a c > 0$], [两个初始条件 + 两个边界条件], [波动方程],
  table.hline(stroke: 0.8pt),
))
]

每一类系统都具有显著不同的特征行为，每类方程的求解格式也可能不同。这三类偏微分方程都出现在流体动力学中最常见的方程之中，并且需要给定不同类型的边界条件。下面我们给出这些方程的一些例子。

== 2.1 椭圆型方程

二维（2D）拉普拉斯方程和泊松方程是椭圆型方程的经典例子，它们例如表示流函数与涡度之间的关系，或平板中的定常温度分布：

#eqn("2.3")[$ (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0 quad ("或" g(u, x, y)). $]

对照式（2.1）可以认出 $a = 1$、$b = 0$、$c = 1$ 且 $d = e = f = 0$，从而 $b^2 - 4 a c = -4 < 0$，因此该偏微分方程必为椭圆型。

流体动力学中椭圆型方程的另一个例子来自大气与海洋中最简单的运动方程，即无摩擦的线性化浅水方程。这些方程既可以是双曲型的（如 2.3 节所示），也可以在定常状态下成为椭圆型，下面将说明这一点。

#eqn("2.4a")[$ (partial u)/(partial t) - f v = -g (partial eta)/(partial x), $]
#eqn("2.4b")[$ (partial v)/(partial t) + f u = -g (partial eta)/(partial y), $]
#eqn("2.4c")[$ (partial eta)/(partial t) + H ((partial u)/(partial x) + (partial v)/(partial y)) = 0. $]

这里 $u$ 和 $v$ 分别是 $x$ 和 $y$ 方向的速度分量，$eta$ 是相对于流体未扰动深度 $H$ 的自由表面高度扰动，$g$ 是重力加速度，$t$ 表示时间。上式中 $f equiv 2 Omega sin phi$ 是科里奥利加速度，其中 $Omega$ 是地球自转角频率，$phi$ 是纬度。以下把 $f$ 视为常数。

注意，式（2.1）中的变量 $x$ 和 $y$ 是任意命名的，与式（2.4）中的自变量 $x$ 和 $y$ 并无关系。由这些方程可以推得

#eqn("2.5")[$ partial/(partial t) [ (partial^2)/(partial t^2) + f^2 - g H ((partial^2)/(partial x^2) + (partial^2)/(partial y^2)) ] eta = 0. $]

若对该方程在时间上积分，得到

#eqn("2.6")[$ (partial^2 eta)/(partial t^2) + f^2 eta - g H ((partial^2)/(partial x^2) + (partial^2)/(partial y^2)) eta = xi(x, y), $]

其中 $xi(x, y)$ 是与 $t$ 无关的积分常数。当问题为定常时，得到地转关系：

#eqn("2.7")[$ f^2 eta - g H ((partial^2)/(partial x^2) + (partial^2)/(partial y^2)) eta = xi(x, y). $]

与式（2.1）类比，可得 $a = -g H$、$b = 0$、$c = -g H$，从而 $b^2 - 4 a c = -4 g^2 H^2 < 0$，因此该偏微分方程必为椭圆型。

这类偏微分方程可能的边界条件有三种类型：

- 在边界上给定 $u$（狄利克雷条件）；
- 在边界上给定 $partial u / partial arrow(n)$，其中 $arrow(n)$ 是法向量（诺伊曼条件）；
- 在边界上给定 $a u + partial u / partial arrow(n)$（柯西条件）。

== 2.2 抛物型方程

抛物型偏微分方程的一个例子是关于因变量 $T$（例如温度、盐度、湿度或任意被动示踪物）的扩散方程：

#eqn("2.8")[$ (partial T)/(partial t) = K (partial^2 T)/(partial x^2); quad K > 0. $]

对照式（2.1），有 $a = K$、$b = 0$、$c = 0$，从而 $b^2 - 4 a c = 0$，因此该偏微分方程为抛物型。

假设 $T(x, t)$ 是导热杆沿 $x$ 轴的温度分布随时间的变化。为在区间 $0 <= x <= L$ 上求解该方程，必须给定 $0 <= x <= L$ 上的初始条件 $T(x, 0)$；在所考虑的整个时间段内，还必须给定边界条件 $T(0, t)$ 和 $T(L, t)$。

== 2.3 双曲型方程

这类偏微分方程描述波动。典型例子是支配振动弦的方程，或海洋与大气中的重力波方程。在 2.1 节中我们发现浅水方程在定常形式下是椭圆型的；这里我们将说明它们在含时形式下可以是双曲型的。波动方程可以从浅水方程最简单的设定推出：

#eqn("2.9a")[$ (partial u)/(partial t) = -g (partial eta)/(partial x), $]
#eqn("2.9b")[$ (partial eta)/(partial t) = -H (partial u)/(partial x). $]

从这两个方程中消去 $u$，得到波动方程：

#eqn("2.10")[$ (partial^2 eta)/(partial t^2) = g H (partial^2 eta)/(partial x^2). $]

与式（2.1）类比可得 $b^2 - 4 a c = 4 g H > 0$，因此该方程为双曲型偏微分方程。

下面这个一阶偏微分方程称为平流方程，也可归类为双曲型，因为它的解满足波动方程：

#eqn("2.11")[$ (partial u)/(partial t) = -c_0 (partial u)/(partial x), $]

其中 $c_0 equiv sqrt(g H)$ 是重力波波速。先对平流方程关于 $t$ 求导，再关于 $x$ 求二次导，就可以从所得的两个方程中消去 $partial^2 u / partial t partial x$，从而得到波动方程。

为了在 $0 <= x <= L$ 上得到式（2.10）的唯一解，我们需要在空间区域两端 $x = 0$ 和 $x = L$ 处的边界条件，以及两个初始条件。可能的边界条件是在 $x = 0$ 和 $x = L$ 处给定 $u(0, t)$、$u(L, t)$、$partial u(0, t) / partial x$ 或 $partial u(L, t) / partial x$；必要的初始条件是在 $0 <= x <= L$ 上给定 $u(x, 0)$ 和 $partial u(x, 0) / partial t$。

== 2.4 概述

在介绍了这三类偏微分方程之后，必须强调：解的行为、适当的初始和（或）边界条件，以及可用于求数值解的方法，本质上都取决于所处理的偏微分方程类型。虽然一般的非线性多维偏微分方程不能归约成这些标准形式，我们仍需研究这些原型方程，以理解它们的性质，然后再把类似的方法应用于支配海洋与大气运动的更复杂方程。

#exhead[习题]

+ 用分离变量法求解下列方程：
  #eqn("2.12")[$ (partial u)/(partial t) = -c (partial u)/(partial x), $]
  初始条件为
  #eqn("2.13")[$ u(x, 0) = -A e^(i k x). $]

+ 证明平流方程
  #eqn("2.14")[$ (partial u)/(partial t) = -c (partial u)/(partial x) $]
  具有一般达朗贝尔解 $u = f(x - c t)$，其中 $f$ 是任意连续可微函数。在 $x t$ 平面上几何地解释该方程。并在如下初始条件下求解：$u(x, 0) = g(x)$。

+ 从浅水方程组
  #eqn("2.15a")[$ (partial arrow(V))/(partial t) = -g nabla eta, $]
  #eqn("2.15b")[$ (partial eta)/(partial t) = -H nabla dot arrow(V), $]
  推导波动方程，其中 $g$ 是重力加速度，$eta$ 是相对平衡深度 $H$ 的自由表面偏离，$arrow(V)$ 是水平速度矢量 $(u, v)$，$nabla equiv (partial / partial x, partial / partial y)$。
