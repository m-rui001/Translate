#import "../template.typ": *

= 第 14 章　谱方法

在一些大气环流模式（AGCM）中，标量动力场和热力场的水平空间表示基于球谐函数的截断级数。其底层二维水平物理网格（也称为变换网格）的性质，与球谐展开本身的参数紧密耦合。

到目前为止讨论的数值积分方法都基于数据在覆盖预测变量所在空间的点集网格上的离散表示。待预测量的局地时间导数，通过把水平和垂直平流项、源项等写成有限差分形式来确定。最后，时间外推用许多可能算法中的一种（例如蛙跃格式）实现。有限差分技术伴随着许多问题，如截断误差以及线性与非线性不稳定性。尽管有这些困难，有限差分方法仍然是从动力学方程数值生成预报的最实用方法。如上所述，还有一种方法称为谱方法，它避免了前面提到的一些困难，特别是非线性不稳定性；不过该方法通用性较差，所需计算也相对耗时。

一般而言，数据的表示方式取决于数据的性质以及需要表示的区域形状。除在离散点网格上描绘外，另一种选择是用正交函数级数表示。这需要确定这些函数的展开系数，称为谱表示或波数空间中的级数展开。使用这类函数时，空间导数可以解析计算，从而不需要用有限差分近似。

许多大气环流模式对水平离散采用谱技术。该方法已成为在半球或全球区域上积分控制方程最广泛使用的方法。不过谱方法也用于某些区域数值天气预报模式，如 HARMONIE-AROME（Bengtsson et al., 2017）。

谱技术的主要优点之一是与半隐式方法相结合。格点模式必须用昂贵的方法求解半隐式模式每个时间步所需的椭圆平衡方程；而在谱模式中，这既便宜又准确。此外，半拉格朗日技术避免了纯谱模式中计算非线性平流项的昂贵开销。谱变换模式计算平流项更便宜。最后，水汽等正定量的表示在谱模式中是一个问题。

*缔合勒让德多项式*

缔合勒让德多项式是一般勒让德方程的标准解：

#eqn("14.1")[$ d/(d x) [(1 - x^2) d/(d x) P_n^m(x)] = -n(n + 1) P_n^m, $]

其中指标 $n$ 和 $m$ 分别称为缔合勒让德多项式的阶（degree）和次数（order）。自变量可以用角度重新参数化，令 $x = cos theta$，其中 $theta = pi \/ 2 - phi$ 是余纬。低阶 $n$ 和低次 $m$ 的这些多项式见表 14.1 和图 14.1。

== 14.1 球谐函数

作为基函数，全球大气模式使用球谐函数（Tallqvist, 1905），它们是球面上拉普拉斯方程的本征函数：

#eqn("14.2")[$ nabla^2 Y_n^m = 1/a^2 [1/(cos^2 phi) (partial^2 Y_n^m)/(partial lambda^2) + 1/(cos phi) partial/(partial phi) (cos phi (partial Y_n^m)/(partial phi))] = -(n(n + 1))/a^2 Y_n^m. $]

#block(width: 100%, breakable: false)[
#tabcap("14.1", [缔合勒让德多项式 $P_n^m$，其中 $x = cos theta$，$theta = pi \/ 2 - phi$ 是余纬。])
#align(center, table(
  columns: (auto, auto, auto, auto, auto),
  stroke: none,
  align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  inset: (x: 5pt, y: 5pt),
  table.hline(stroke: 0.8pt),
  [], [*$m = 0$*], [*$m = 1$*], [*$m = 2$*], [*$m = 3$*],
  table.hline(stroke: 0.5pt),
  [$n = 0$], [$1$], [], [], [],
  [$n = 1$], [$cos theta$], [$-sin theta$], [], [],
  [$n = 2$], [$1/2 (3 cos^2 theta - 1)$], [$-3 cos theta sin theta$], [$-3 sin^2 theta$], [],
  [$n = 3$], [$1/2 (5 cos^3 theta - 3 cos theta)$], [$-3/2 (5 cos^2 theta - 1) sin theta$], [$15 cos theta sin^2 theta$], [$-15 sin^3 theta$],
  [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$],
  table.hline(stroke: 0.8pt),
))
]

球谐函数是经度 $lambda$ 方向傅里叶级数与纬度 $phi$ 方向缔合勒让德多项式的乘积：

#eqn("14.3")[$ Y_n^m(lambda, phi) = P_n^m(mu) e^(i m lambda), $]

其中 $mu = sin phi$，$m$ 是纬向波数，$n$ 是球坐标中的“总”波数（如拉普拉斯方程所示）。

在该方法的通常应用中，基本预报变量是涡度、散度、温度、湿度变量以及地面气压的对数。它们的水平表示采用球谐函数的截断级数，其变化在东西方向用正弦和余弦描述，在南北方向用缔合勒让德多项式描述。因此变量 $U$ 的水平变化为

#eqn("14.4")[$ U(lambda, phi, t) = sum_(n=0)^N sum_(m=-n)^n U_n^m(t) Y_n^m(lambda, phi), $]

其中空间分辨率在球面上是均匀的。与基于经纬度网格的有限差分相比，这是一个主要优点：在极地，经线汇聚，有限差分要求非常小的时间步。虽然有限差分也有解决这一“极点问题”的方案，但对全球模式而言，解决极点问题的自然方法是使用球谐函数。

越来越普遍的做法是使用该展开的所谓“三角”截断（图 14.2）。它由 $M = N = "常数"$ 定义，给出球面上的均匀分辨率。符号“TN”是定义这种截断分辨率的常用方式；$N$ 是展开中保留的最小“总”波数。给定地球半径 $a$，任一方向上可分辨的最小半波长为 $pi a \/ N$（T63 为 320 km，T106 为 190 km），不过相应的侧向变化尺度更大。

谱表示的变量 $U$ 的导数可解析给出：

$ (partial U)/(partial lambda) = sum_(n=0)^N sum_(m=-n)^n i m U_n^m Y_n^m quad "和" quad (partial U)/(partial phi) = sum_(n=0)^N sum_(m=-n)^n U_n^m (partial P_n^m)/(partial phi) e^(i m lambda). $

#figimg("14.1", [前 15 个缔合勒让德多项式 $P_n^m$。曲线上第一个数字表示多项式的次数，第二个数字表示阶数。上图给出 $n = 1, 2, 3, 4$ 时 $m = 1, 2$ 的多项式；下图给出 $n = 1, 2, 3, 4$ 时 $m = 1, 2, 3, 4$ 的多项式。每种颜色对应多项式 $P_n^m$ 的一个次数 $m$。], "figures/fig14.1.png", width: 46%)

== 14.2 谱变换方法

在谱模式中，变量 $xi(lambda, phi)$ 由球谐函数的截断级数表示。这可表达为

#eqn("14.5")[$ xi_n^m = sum_(j=1)^J xi^m(phi_j) P_n^m(phi_j), $]

其中 $j$ 是纬度指标，$P_n^m(phi_j)$ 是缔合勒让德多项式，展开系数 $xi^m(phi_j)$ 由 $xi(lambda, phi)$ 的傅里叶变换得到。

格点值通过逆变换得到：

#eqn("14.6")[$ xi^m(phi) = sum_(n=abs(m))^(N(m)) xi_n^m P_n^m(phi), $]

随后再作逆傅里叶变换得到 $xi(lambda, phi)$。

在谱模式中，显式时间步和水平梯度的计算都在谱空间中进行。不过方程的趋势项是在格点空间中计算的。用谱空间表示变量的一个好处是水平导数以连续方式表示，即计算梯度不需要有限差分。然而球谐变换所用的方法超出本书范围，因此建议使用已有的库来执行谱变换。

#figimg("14.2", [$(m, n)$ 波数空间中的三角截断界定了一个由蓝点表示的球谐模态三角形区域。三角形外的模态用红点表示。], "figures/fig14.2.png", width: 62%)

== 14.3 球面上的浅水方程

描述旋转、均匀、不可压缩且静力流体运动的动量方程和质量连续性方程，可以写成矢量形式：

#eqn("14.7")[$ (d arrow(V))/(d t) = -f arrow(k) times arrow(V) - nabla Phi + nu nabla^2 arrow(V), $]
#eqn("14.8")[$ (d Phi)/(d t) = -Phi nabla dot arrow(V), $]

其中 $arrow(V) = (u, v)$ 是水平速度矢量，$Phi$ 是位势高度，$f$ 是科里奥利参数，$nu$ 是水平扩散系数。此外，

#eqn("14.9")[$ d/(d t) = partial/(partial t) + arrow(V) dot nabla, $]

而 $nabla$ 算子在球坐标中定义为

#eqn("14.10")[$ nabla = 1/(a cos phi) partial/(partial lambda) + 1/a partial/(partial phi), $]

其中 $a$ 是地球半径，$lambda$ 是经度坐标，$phi$ 是纬度坐标。

上述方程描述了 $u, v, Phi$ 系统中的浅水方程。在模式中我们使用这些方程的另一种形式。引入相对涡度 $zeta$ 和水平散度 $delta$，方程可以变换到 $zeta, delta, Phi$ 系统。这里不推导这些方程，因为过程相对直接。

引入

#eqn("14.11")[$ xi = arrow(k) dot (nabla times arrow(V)), $]

和

#eqn("14.12")[$ delta = nabla dot arrow(V), $]

可得如下方程组（其中 $mu = sin phi$）：

#eqn("14.13")[$ (partial eta)/(partial t) = -1/(a(1 - mu^2)) partial/(partial lambda) U eta + 1/a partial/(partial mu) V eta, $]
#eqn("14.14")[$ (partial delta)/(partial t) = 1/(a(1 - mu^2)) partial/(partial lambda) U eta - 1/a partial/(partial mu) V eta + nabla^2 (Phi + (U^2 + V^2)/(2(1 - mu^2))), $]
#eqn("14.15")[$ (partial Phi)/(partial t) = -1/(a(1 - mu^2)) partial/(partial lambda) U Phi + 1/a partial/(partial mu) V Phi, $]

其中 $eta = xi + f$ 是绝对涡度（包含地球自转），且 $(U, V) = (u, v) cos phi$。
