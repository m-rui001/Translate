#import "../template.typ": *

= 第 13 章　三维模拟

海洋环流模式称为 OGCM，大气环流模式称为 AGCM。二者相互耦合时常称为大气–海洋耦合环流模式（AOGCM）。今天的耦合气候模式不仅包括环流模式，还包括陆面、气溶胶、化学等其他分量，称为地球系统模式（ESM）。其核心仍然是海洋和大气环流模式，随着模式开发者不断改进，其复杂性也在增加。数值方面的改进可以是更高阶的数值格式、更先进的模式网格等；物理方面的改进可以是用非静力方程代替静力方程、改变未分辨尺度的混合参数化等。所有这些都是继续开展更真实模式积分所必需的。

== 13.1 近似

为了简化完整的纳维–斯托克斯方程，总是需要作一些近似和假设。

*球面地球近似*

假定重力等势面为球面，因此与局部垂线重合的重力为常数。该近似不采用更准确的扁球体——由于离心力，地球在极地“变扁”、在赤道“变宽”。所有环流模式都采用这一近似。

*薄层近似*

与地球半径相比，忽略大气或海洋的厚度。这也称为浅大气/浅海洋近似，但不应与导出“浅水方程”的近似相混淆。不作薄层近似的方程称为“深方程”或“非静力深方程”。

*垂直科里奥利近似*

这一近似有时会与薄层近似或静力近似混淆，但它本身确实是一种近似。纬向动量方程中的 $2 Omega w cos phi$ 项和垂直动量方程中的 $2 Omega u cos phi$ 项在静力模式中总被略去，但在非静力模式中可以保留；本章后面介绍的简单非静力模式也将如此。

*不可压缩近似*

不可压缩近似表述为 $D rho \/ D t = 0$。由连续性方程表示的质量守恒方程 $D rho \/ D t + rho nabla dot arrow(V) = 0$ 由此给出 $nabla dot arrow(V) = 0$。因此速度的三维散度被近似为零，体积也守恒。不过，若使用静力近似，在计算气压时仍可用状态方程计算密度的精确表达式。因此这种流体常称为伪不可压缩流体。该近似用于许多海洋环流模式，但从不用于大气环流模式，因为空气高度可压缩。

*Boussinesq 近似*

除在浮力中起作用外，忽略密度变化；这解释了水平动量方程（13.1a）和（13.1b）中用 $rho_0$ 代替 $rho$ 的原因。由于垂直动量方程中仍允许密度变化，这一近似有时更准确地称为“准非 Boussinesq 近似”。“准”是因为该方程滤除了声波。只有当密度的垂直变化相对于平均密度很小，且水平和时间变化相对于垂直变化很小时，Boussinesq 近似才成立。因此它对海洋是很好的近似，海洋中 $rho approx 1000 thin "kg"\/"m"^3$。

需要注意，这一近似和不可压缩近似都是密度变化远小于平均密度这一条件的推论。

*非 Boussinesq 近似*

Boussinesq 近似不能用于真实的大气模式，因为密度从海平面的 $1.2 thin "kg"\/"m"^3$ 减小到大气顶部的 $0 thin "kg"\/"m"^3$。可以改用其他近似，如滞弹性近似或伪不可压缩近似，以滤除声波。

滞弹性近似与 Boussinesq 近似类似，但允许平均密度的垂直变化，即 $rho = rho_0(z) + rho'(x, y, z, t)$，其中 $rho_0(z)$ 是满足静力平衡的密度，$rho'(x, y, z, t)$ 是围绕该平衡的小扰动。它假定流速远小于声速，从而消除声波，并允许密度随高度减小。然而滞弹性近似有一些重要局限，因为它会使罗斯贝模态变形。

更真实的近似是伪不可压缩近似，它考虑由状态方程产生的密度涨落，而忽略与气压场扰动相联系的密度涨落。当平均层结为绝热时，伪不可压缩方程与滞弹性连续性方程相同。不过当稳定度增大时，伪不可压缩近似给出更准确的结果；层结越强、空气越稳定，该近似越精确。伪不可压缩近似在质量守恒方程中包含了温度变化对密度的影响，而滞弹性近似没有包含这一点。

*静力近似*

垂直动量方程被约化为垂直气压梯度与浮力之间的平衡，从而从方程中去除了对流过程；对流改用增强的垂直扩散来参数化。该近似适用于海洋和大尺度大气环流。但当水平尺度较短或与深度尺度同量级时，它就不再准确。因此本章将给出一个简单的静力模式以及一个非静力模式。注意使用气压坐标需要静力近似，参见 12.2.2 节。

*湍流闭合假设*

湍流闭合假设是指：湍流通量（表示小尺度过程对大尺度过程的影响）用大尺度特征来表达。本书中最常用的是简单的拉普拉斯扩散和黏性，但也可以用其他方式参数化。这里需要理解的是，分辨率较高的模式对次网格参数化的“需要”不会像较低分辨率模式那样多，因为前者能更好地分辨尺度并“使用”流体动力学方程。

== 13.2 一个简单的静力模式

本节给出一个尽可能简单表述的三维环流模式，使用上述所有近似。因此采用笛卡尔网格；由于用深度作为垂直坐标，它适用于海洋，这与采用依赖气压的垂直坐标的大气模式不同。我们三维模式的数值核心将接近环流模式。不过这里应强调，我们并不建议完全照这些方程编写代码，因为它们的用途非常有限。这里对模式离散化只是出于教学目的。几乎所有的海洋环流模式都基于某种曲线坐标和随深度变化的层厚，这使离散方程不那么透明。因此，我们把方程离散到图 13.1、13.2 和 13.3 所示的矩形笛卡尔 C 网格上。

于是我们的简化三维模式位于一个平底的矩形海洋区域上，并进一步采用静力近似和 Boussinesq 近似。所用运动方程为

#figimg("13.1", [一个可能的矩形模式网格的水平视图（经度–纬度），陆地用黄色网格单元表示。只显示非零变量。$I$ 和 $J$ 分别是纬向和经向网格单元总数。], "figures/fig13.1.svg", width: 58%)

#eqn("13.1a")[$ (partial u)/(partial t) + u (partial u)/(partial x) + v (partial u)/(partial y) + w (partial u)/(partial z) - f v = -1/rho_0 (partial p)/(partial x) + A_H nabla_H^2 u + A_V (partial^2 u)/(partial z^2) + F^x, $]
#eqn("13.1b")[$ (partial v)/(partial t) + u (partial v)/(partial x) + v (partial v)/(partial y) + w (partial v)/(partial z) + f u = -1/rho_0 (partial p)/(partial y) + A_H nabla_H^2 v + A_V (partial^2 v)/(partial z^2) + F^y, $]
#eqn("13.1c")[$ 0 = -(partial p)/(partial z) + rho g, $]
#eqn("13.1d")[$ (partial u)/(partial x) + (partial v)/(partial y) + (partial w)/(partial z) = 0, $]
#eqn("13.1e")[$ (partial T)/(partial t) + u (partial T)/(partial x) + v (partial T)/(partial y) + w (partial T)/(partial z) = K_H nabla_H^2 T + K_V (partial^2 T)/(partial z^2) + Q, $]
#eqn("13.1f")[$ (partial S)/(partial t) + u (partial S)/(partial x) + v (partial S)/(partial y) + w (partial S)/(partial z) = K_H nabla_H^2 S + K_V (partial^2 S)/(partial z^2), $]
#eqn("13.1g")[$ rho = rho(S, T, p). $]

#figimg("13.2", [模式网格的纬向–垂直视图，陆地/海底用黄色网格单元表示。只显示非零变量。$K$ 是垂直深度层总数。注意垂直指标 $k$ 随深度增大，因此与 $z$ 坐标方向相反。], "figures/fig13.2.svg", width: 58%)

#figimg("13.3", [C 网格，标出纬向速度 $u$、经向速度 $v$、水柱或气柱高度 $h$ 以及涡度 $xi$ 的点。], "figures/fig13.3.svg", width: 52%)

这里 $A$ 和 $K$ 分别是黏性系数和扩散系数，下标 $H$ 和 $V$ 分别对应水平和垂直过程。$F^x$ 和 $F^y$ 表示风强迫，$Q$ 是海表面的热强迫。这七个海洋环流方程对应于 Bjerknes（1904）为大气建立的方程。主要区别在于：湿度方程被盐度方程取代，空气是可压缩的而水被视为不可压缩。为便于离散，把方程改写为

#eqn("13.2a")[$ (partial u)/(partial t) = xi v - w (partial u)/(partial z) - (partial E)/(partial x) + A_H nabla_H^2 u + A_V (partial^2 u)/(partial z^2) + F^x, $]
#eqn("13.2b")[$ (partial v)/(partial t) = -xi u - w (partial v)/(partial z) - (partial E)/(partial y) + A_H nabla_H^2 v + A_V (partial^2 v)/(partial z^2) + F^y, $]
#eqn("13.2c")[$ (partial p)/(partial z) = rho g, $]
#eqn("13.2d")[$ (partial w)/(partial z) = -(partial u)/(partial x) - (partial v)/(partial y), $]
#eqn("13.2e")[$ (partial T)/(partial t) = -(partial(u T))/(partial x) - (partial(v T))/(partial y) - (partial(w T))/(partial z) + K_H nabla_H^2 T + K_V (partial^2 T)/(partial z^2) + Q, $]
#eqn("13.2f")[$ (partial S)/(partial t) = -(partial(u S))/(partial x) - (partial(v S))/(partial y) - (partial(w S))/(partial z) + K_H nabla_H^2 S + K_V (partial^2 S)/(partial z^2), $]
#eqn("13.2g")[$ rho = rho(S, T, p), $]

其中绝对涡度定义为

#eqn("13.3")[$ xi equiv (partial v)/(partial x) - (partial u)/(partial y) + f $]

能量函数定义为

#eqn("13.4")[$ E equiv p/rho_0 + 1/2 (u^2 + v^2). $]

这些方程用中心有限差分的一种可能离散为

#eqn("13.5a")[$
  u_(i,j,k)^(n+1) = u_(i,j,k)^(n-1) + 2 Delta t { \
  1/4 [xi_(i,j,k)^n (v_(i,j,k)^n + v_(i+1,j,k)^n) + xi_(i,j-1,k)^n (v_(i,j-1,k)^n + v_(i+1,j-1,k)^n)] \
  - (w_(i,j,k)^n + w_(i+1,j,k)^n + w_(i,j,k-1)^n + w_(i+1,j,k-1)^n) (u_(i,j,k-1)^n - u_(i,j,k+1)^n)/(8 Delta z) \
  - (E_(i+1,j,k)^n - E_(i,j,k)^n)/(Delta x)}, \
$]
#eqn("13.5b")[$
  v_(i,j,k)^(n+1) = v_(i,j,k)^(n-1) + 2 Delta t { \
  -1/4 [xi_(i,j,k)^n (u_(i,j,k)^n + u_(i,j+1,k)^n) + xi_(i-1,j,k)^n (u_(i-1,j,k)^n + u_(i-1,j+1,k)^n)] \
  - (w_(i,j,k)^n + w_(i,j+1,k)^n + w_(i,j,k-1)^n + w_(i,j+1,k-1)^n) (v_(i,j,k-1)^n - v_(i,j,k+1)^n)/(8 Delta z) \
  - (E_(i,j+1,k)^n - E_(i,j,k)^n)/(Delta y)}, \
$]
#eqn("13.5c")[$ p_(i,j,k) = sum_(k'=1)^(k-1) g rho_(i,j,k') Delta z + g rho_(i,j,k) Delta z \/ 2 + g rho_(i,j,1) eta_(i,j), $]
#eqn("13.5d")[$ w_(i,j,k-1) = w_(i,j,k) - (U_(i,j) - U_(i-1,j))/(Delta x) - (V_(i,j) - V_(i,j-1))/(Delta y), $]

其中绝对涡度位于 T 单元角点之间，如图 13.1 和 13.3 所示：

#eqn("13.6")[$ xi_(i,j,k) equiv f + (v_(i+1,j,k) - v_(i,j,k))/(Delta x) - (u_(i,j+1,k) - u_(i,j,k))/(Delta y). $]

通量 $U$ 和 $V$ 定义在与速度分量 $u$ 和 $v$ 相同的点上：

#eqn("13.7")[$ U_(i,j,k) equiv u_(i,j,k) 1/2 (h_(i,j,k) + h_(i+1,j,k)), $]
#eqn("13.8")[$ V_(i,j,k) equiv v_(i,j,k) 1/2 (h_(i,j,k) + h_(i,j+1,k)). $]

除表层考虑海表面高度 $h$ 外，网格单元厚度在所有深度均为常数：

#eqn("13.9")[$ h_(i,j,k) = Delta z + eta_(i,j) quad "当" k = 1, $]
#eqn("13.10")[$ h_(i,j,k) = Delta z quad "当" k != 1. $]

梯度算子作用于在与 $h$ 相同位置定义的量 $E$：

#eqn("13.11")[$ E_(i,j,k) equiv p_(i,j,k)/rho_0 + 1/2 [1/2 (u_(i,j,k)^2 + u_(i-1,j,k)^2) + 1/2 (v_(i,j,k)^2 + v_(i,j-1,k)^2)]. $]

== 13.3 示踪物方程

示踪物方程描述示踪物的变化率，例如海洋中的位温或盐度、大气中的水汽，或在海洋或大气中被平流和扩散的任何示踪物。采用简单的扩散参数化，示踪物方程可表示为

#eqn("13.12")[$ (partial T)/(partial t) + arrow(V) dot nabla T = K_H nabla_H^2 T + K_V (partial^2 T)/(partial z^2) + Q, $]

其中 $K_H$ 和 $K_V$ 是水平和垂直扩散系数，$Q$ 是可能的源项，例如大气与海洋之间的热通量。在不可压缩情形下（如我们的海洋模式所假定），连续性方程为

#eqn("13.13")[$ nabla dot arrow(V) = (partial u)/(partial x) + (partial v)/(partial y) + (partial w)/(partial z) = 0. $]

现在结合连续性方程（13.13），可把示踪物方程（13.12）改写为

#eqn("13.14")[$ (partial T)/(partial t) + nabla dot (arrow(V) T) = K_H nabla_H^2 T + K_V (partial^2 T)/(partial z^2) + Q. $]

=== 13.3.1 笛卡尔网格上的离散化

现在在图 13.4 所示的 C 网格上离散该示踪物方程。先从式（13.14）中的 $nabla dot (arrow(V) T)$ 项开始，它表示示踪物通量的散度。该项的离散版本是流入和流出网格单元的所有示踪物输送之和除以网格单元体积。通过 $u_(i,j,k)$ 所在网格壁面的示踪物通量为

#eqn("13.15")[$
  U_(i,j,k)^n equiv u_(i,j,k)^n 1/2 (T_(i,j,k)^n + T_(i+1,j,k)^n) Delta y Delta z, \
  V_(i,j,k)^n equiv v_(i,j,k)^n 1/2 (T_(i,j,k)^n + T_(i,j+1,k)^n) Delta x Delta z, \
  W_(i,j,k)^n equiv w_(i,j,k)^n 1/2 (T_(i,j,k)^n + T_(i,j,k+1)^n) Delta x Delta y,
$]

由此得到

#eqn("13.16")[$ nabla dot (arrow(V) T) approx (U_(i,j,k) - U_(i-1,j,k) + V_(i,j,k) - V_(i,j-1,k) + W_(i,j,k-1) - W_(i,j,k))/(Delta x Delta y Delta z). $]

采用中心蛙跃时间格式，并如保证稳定性所要求的那样在时间步 $n - 1$ 计算扩散项，离散示踪物方程变为

#eqn("13.17")[$
  T_(i,j,k)^(n+1) = T_(i,j,k)^(n-1) + 2 Delta t [-(U_(i,j,k)^n - U_(i-1,j,k)^n + V_(i,j,k)^n - V_(i,j-1,k)^n + W_(i,j,k-1)^n - W_(i,j,k)^n)/(Delta x Delta y Delta z) \
  + K_H ((T_(i-1,j,k)^(n-1) - 2 T_(i,j,k)^(n-1) + T_(i+1,j,k)^(n-1))/((Delta x)^2) + (T_(i,j-1,k)^(n-1) - 2 T_(i,j,k)^(n-1) + T_(i,j+1,k)^(n-1))/((Delta y)^2)) \
  + K_V (T_(i,j,k-1)^(n-1) - 2 T_(i,j,k)^(n-1) + T_(i,j,k+1)^(n-1))/((Delta z)^2) + Q_(i,j,k)^n].
$]

#figimg("13.4", [在 C 网格上应用示踪物方程的水平（左）和垂直（右）视图。蓝色箭头表示示踪物通量 $U_(i,j,k) = u_(i,j,k) 1/2 (T_(i,j,k) + T_(i+1,j,k)) Delta y Delta z$ 和 $W_(i,j,k) equiv w_(i,j,k) 1/2 (T_(i,j,k) + T_(i,j,k+1)) Delta x Delta y$。], "figures/fig13.4.svg", width: 82%)

=== 13.3.2 正交曲线网格上的离散化

上述离散示踪物方程的一个缺点是它需要空间上不变的笛卡尔网格。海洋和大气环流模式除了某些数值方法课程中使用的学术模式外，并没有这种网格。

因此，更有利的做法是直接把有限差分应用于扩散示踪物通量。现在令 $U$、$V$、$W$ 改为平流通量与扩散通量之和：

#eqn("13.18")[$
  U_(i,j,k)^n equiv [u_(i,j,k)^n 1/2 (T_(i,j,k)^n + T_(i+1,j,k)^n) - K_H (T_(i+1,j,k)^(n-1) - T_(i,j,k)^(n-1))/(Delta x)] Delta y_(i,j) Delta z_k, \
  V_(i,j,k)^n equiv [v_(i,j,k)^n 1/2 (T_(i,j,k)^n + T_(i,j+1,k)^n) - K_H (T_(i,j+1,k)^(n-1) - T_(i,j,k)^(n-1))/(Delta y)] Delta x_(i,j) Delta z_k, \
  W_(i,j,k)^n equiv [w_(i,j,k+1)^n 1/2 (T_(i,j,k)^n + T_(i,j,k+1)^n) - K_(V k) (T_(i,j,k)^(n-1) - T_(i,j,k+1)^(n-1))/(Delta z_k)] Delta x_(i,j) Delta y_(i,j).
$]

注意这里把 $K_V$ 写成带附加下标 $k$ 的 $K_(V k)$，表示可以允许垂直扩散系数随深度变化。它可以取为常数，也可以是局部理查森数的函数：

#eqn("13.19")[$ R i equiv g/rho (partial rho)/(partial z) \/ ((partial u)/(partial z))^2 $]

或由使用 TKE 或 KPP 表述的湍流闭合模式计算得到。

离散示踪物方程现在变为

#eqn("13.20")[$ T_(i,j,k)^(n+1) = T_(i,j,k)^(n-1) - 2 Delta t ((U_(i,j,k)^n - U_(i-1,j,k)^n + V_(i,j,k)^n - V_(i,j-1,k)^n + W_(i,j,k-1)^n - W_(i,j,k)^n)/(Delta x_(i,j) Delta y_(i,j) Delta z_k) - Q_(i,j,k)). $]

注意网格长度 $Delta x_(i,j)$ 和 $Delta y_(i,j)$ 上增加了水平指标，以符合图 12.8 那样的曲线网格。而垂直网格厚度 $Delta z_k$ 只有单个垂直指标，因为它只在垂直方向变化，例外是底层网格单元可能为了贴合海洋的实际深度而在水平方向变化。

== 13.4 非静力模拟

与前面的简单静力模式类似，这里给出一个简单非静力模式的例子。它基于 $z$ 坐标下运动方程的不可压缩 Boussinesq 近似。我们仍有同样的七个变量 $(u, v, w, p, rho, S, T)$，用同一组七个方程计算，但不作静力近似，并保留垂直科里奥利项。

#eqn("13.21a")[$ (partial u)/(partial t) = -1/rho_0 (partial p)/(partial x) + G_x, $]
#eqn("13.21b")[$ (partial v)/(partial t) = -1/rho_0 (partial p)/(partial y) + G_y, $]
#eqn("13.21c")[$ (partial w)/(partial t) = -1/rho_0 (partial p)/(partial z) + G_z, $]
#eqn("13.21d")[$ (partial u)/(partial x) + (partial v)/(partial y) + (partial w)/(partial z) = 0, $]
#eqn("13.21e")[$ (partial T)/(partial t) = Q_T, $]
#eqn("13.21f")[$ (partial S)/(partial t) = Q_S, $]
#eqn("13.21g")[$ rho = rho(S, T, p), $]

其中

#eqn("13.22a")[$ G_x = -u (partial u)/(partial x) - v (partial u)/(partial y) - w (partial u)/(partial z) + 2 Omega (v sin phi - w cos phi) + F^x, $]
#eqn("13.22b")[$ G_y = -u (partial v)/(partial x) - v (partial v)/(partial y) - w (partial v)/(partial z) - 2 Omega u sin phi + F^y, $]
#eqn("13.22c")[$ G_z = -u (partial w)/(partial x) - v (partial w)/(partial y) - w (partial w)/(partial z) + 2 Omega u cos phi + (rho g)/(rho_0) + F^z, $]
#eqn("13.22d")[$ Q_T = -u (partial T)/(partial x) - v (partial T)/(partial y) - w (partial T)/(partial z) + K_H nabla_H^2 T + K_V (partial^2 T)/(partial z^2) + Q_A, $]
#eqn("13.22e")[$ Q_S = -u (partial S)/(partial x) - v (partial S)/(partial y) - w (partial S)/(partial z) + K_H nabla_H^2 S + K_V (partial^2 S)/(partial z^2). $]

取

#eqn("13.23")[$ partial/(partial x) "(13.21a)" + partial/(partial y) "(13.21b)" + partial/(partial z) "(13.21c)" $]

并利用连续性方程，得到

#eqn("13.24")[$ nabla^2 p = rho_0 nabla dot arrow(G), $]

其中 $arrow(G) equiv (G_x, G_y, G_z)$。这个关于气压的椭圆方程取代了静力方程（13.1c）的垂直积分。

在包含非静力项求解控制方程时的一个区别是：垂直速度直接由垂直动量方程求解，而不是对连续性方程作垂直积分；此外，气压由连续性方程与三个动量方程推出的方程得到。

这里给出的海洋非静力模式与大气非静力模式的基本区别在于：大气中不采用 Boussinesq 近似，且流体可压缩。因此声波被包含在内，因为它们在水平方向足够慢，可以显式分辨；而在垂直方向采用隐式处理就足以使解稳定。非静力大气模式在气压方面本质上是双曲型的，而海洋非静力模式则是椭圆型的。
