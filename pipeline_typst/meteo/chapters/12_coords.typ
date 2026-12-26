#import "../template.typ": *

= 第 12 章　模式坐标

为了在下一章介绍三维模拟，这里先说明海洋和大气环流模式中使用的各种垂直坐标。

== 12.1 海洋垂直坐标

图 12.1 给出了海洋环流模式中最常用的垂直坐标系。它们基本上有三类：$z$ 坐标（等深面）、地形跟随的 $sigma$ 坐标，以及按密度分层的等密坐标。第一个海洋环流模式由 Bryan 和 Cox（1967）开发，使用了带刚性盖的固定 $z$ 坐标，如图 12.1 右上图所示。刚性盖近似后来被 Killworth 等（1991）取代：他们把快速的正压模态单独处理，即引入自由表面。固定 $z$ 坐标的另一项改进由 Pacanowski 和 Gnanadesikan（1998）完成，他们调整最深层厚度以匹配总深度，如图 12.1 中左图所示。Adcroft 和 Campin（2004）在所谓的 $z^*$ 坐标中引入时间依赖性，其中所有层像手风琴一样随自由表面高度变化而调整（图 12.1 中右图）。Phillips（1957）为大气预报模式提出了地形跟随垂直坐标。

#figimg("12.1", [海洋模式不同的垂直坐标。], "figures/fig12.1.png", width: 48%)

=== 12.1.1 固定深度坐标

垂直离散的一个简单例子是连续性方程，它被用于许多海洋环流模式（OGCM）中，基于图 12.2 所示的带固定深度层的 B 网格。连续性方程

#eqn("12.1")[$ (partial u)/(partial x) + (partial v)/(partial y) + (partial w)/(partial z) = 0 $]

可以在 B 网格上离散为

#eqn("12.2")[$
  w_(i,j,k) = w_(i,j,k-1) - Delta z [((u_(i,j,k) + u_(i,j-1,k)) - (u_(i-1,j,k) + u_(i-1,j-1,k)))/(2 Delta x) \
  + ((v_(i,j,k) + v_(i-1,j,k)) - (v_(i,j-1,k) + v_(i-1,j-1,k)))/(2 Delta y)],
$]

或在 C 网格上离散为

#eqn("12.3")[$ w_(i,j,k) = w_(i,j,k-1) - Delta z ((u_(i,j,k) - u_(i-1,j,k))/(Delta x) + (v_(i,j,k) - v_(i,j-1,k))/(Delta y)). $]

#figimg("12.2", [带固定深度层坐标的 B 网格和 C 网格有限差分单元。], "figures/fig12.2.svg", width: 84%)

式（12.2）从底部向上积分，底部边界条件为 $w_(i,j,k=0) = 0$。该方程的含义是：所有流入或流出网格单元的体积通量之和为零。因此，推导垂直速度的另一种方法是考虑：由于不可压缩性，通过六个网格单元壁的体积输送之和必须为零。于是 C 网格单元的这个和为

#eqn("12.4")[$ (u_(i,j,k) - u_(i-1,j,k)) Delta y Delta z + (v_(i,j,k) - v_(i,j-1,k)) Delta x Delta z + (w_(i,j,k) - w_(i,j,k-1)) Delta x Delta y = 0, $]

经整理后即与式（12.3）相同。注意为简单起见，我们使用随深度减小的 $k$，以便 $k$ 增大时向上为正。然而在大多数海洋环流模式中，$k$ 随深度减小，表层计为 $k = 1$。

=== 12.1.2 变深度坐标

在今天大多数海洋环流模式中，层厚是空间和时间的函数，如图 12.1 所示。在 C 网格上，时间步 $n$ 时 $i, j, k$ 网格单元东面、北面和上面的质量输送分别为

#eqn("12.5")[$ U_(i,j,k)^n = rho_(i,j,k)^n u_(i,j,k)^n Delta y_(i,j) Delta z_(i,j,k)^n, $]
#eqn("12.6")[$ V_(i,j,k)^n = rho_(i,j,k)^n v_(i,j,k)^n Delta x_(i,j) Delta z_(i,j,k)^n, $]
#eqn("12.7")[$ W_(i,j,k)^n = rho_(i,j,k) w_(i,j,k)^n Delta x_(i,j) Delta y_(i,j), $]

单位为 $thin "kg"\/"s"$。表示质量守恒的连续性方程为

#eqn("12.8")[$ (partial rho)/(partial t) + (partial(rho u))/(partial x) + (partial(rho v))/(partial y) + (partial(rho w))/(partial z) = 0. $]

把式（12.8）在体积为 $Delta x Delta y Delta z$ 的有限网格单元上积分，得到

#eqn("12.9")[$ (partial M_(i,j,k))/(partial t) + U_(i,j,k) - U_(i-1,j,k) + V_(i,j,k) - V_(i,j-1,k) + W_(i,j,k) - W_(i,j,k-1) = 0, $]

其中 $M_(i,j,k)$ 是网格单元的质量。网格单元质量变化率 $partial M_(i,j,k) \/ partial t$ 可能来自可压缩环流模式中的压缩，也可能来自网格单元体积变化；在环流模式中，后者通常是由于垂直分辨率的时间依赖性，使得模式层厚度随时间变化。

网格单元的质量为

#eqn("12.10")[$ M_(i,j,k)^n = rho_(i,j,k)^n Delta x_(i,j) Delta y_(i,j) Delta z_(i,j,k)^n. $]

通过网格单元顶面的垂直质量输送，可由在两个存储时间层之间离散式（12.9）得到：

#eqn("12.11")[$
  W_(i,j,k)^n = W_(i,j,k-1)^n - (U_(i,j,k)^n - U_(i-1,j,k)^n + V_(i,j,k)^n - V_(i,j-1,k)^n \
  + (rho_(i,j,k)^(n+1) Delta z_(i,j,k)^(n+1) - rho_(i,j,k)^(n-1) Delta z_(i,j,k)^(n-1))/(2 Delta t) Delta x_(i,j) Delta y_(i,j)),
$]

它从底部向上积分计算，底部边界条件为 $W_(i,j,0) = 0$。然后可由式（12.7）推出垂直速度 $w$。

在许多海洋环流模式中，流体被视为不可压缩的，因此上式中密度取为常数。于是通过网格单元顶面的垂直体积输送变为

#eqn("12.12")[$ W_(i,j,k)^n = W_(i,j,k-1)^n - (U_(i,j,k)^n - U_(i-1,j,k)^n + V_(i,j,k)^n - V_(i,j-1,k)^n + (Delta z_(i,j,k)^(n+1) - Delta z_(i,j,k)^(n-1))/(2 Delta t) Delta x_(i,j) Delta y_(i,j)), $]

其中 $U$、$V$ 和 $W$ 是以 $thin "m"^3\/"s"$ 为单位的体积输送。

== 12.2 大气垂直坐标

在方程组中，除了用深度/高度作为垂直坐标外，还可以使用其他量。密度随纬度和高度/深度变化，这有时使方程不如采用其他量的替代系统好用，例如大气中使用气压、$sigma$ 或位温，海洋中使用密度或 $sigma$ 作为垂直坐标。这些坐标可能有助于求解完整的运动方程。

=== 12.2.1 广义垂直坐标

我们可以推导广义垂直坐标 $zeta$ 的方程组。假定 $zeta$ 与高度/深度通过单值单调函数相联系。变换垂直坐标时，变量 $u(x, y, z, t)$ 变为 $a(x, y, zeta(x, y, z, t), t)$，水平坐标保持不变。令 $s$ 表示 $x$、$y$ 或 $t$。从图 12.3 可以看出

#eqn("12.13")[$ (C - A)/(Delta s) = (B - A)/(Delta s) + (C - B)/(Delta z) (Delta z)/(Delta s), $]

因此

#eqn("12.14")[$ ((partial a)/(partial s))_zeta = ((partial a)/(partial s))_z + ((partial a)/(partial z))_s ((partial z)/(partial s))_zeta, $]

其中

#eqn("12.15")[$ (partial a)/(partial zeta) = (partial a)/(partial z) (partial z)/(partial zeta), $]

或

#eqn("12.16")[$ (partial a)/(partial z) = (partial a)/(partial zeta) (partial zeta)/(partial z). $]

把式（12.16）代入式（12.14），得到

#eqn("12.17")[$ ((partial a)/(partial s))_zeta = ((partial a)/(partial s))_z + (partial a)/(partial zeta) (partial zeta)/(partial z) ((partial z)/(partial s))_zeta. $]

由该关系可以求得标量 $a$ 在 $zeta$ 坐标中的水平梯度方程：

#eqn("12.18")[$ nabla_zeta a = nabla_z a + (partial a)/(partial zeta) (partial zeta)/(partial z) nabla_zeta z $]

以及矢量 $arrow(V)$ 的水平散度：

#eqn("12.19")[$ nabla_zeta dot arrow(V) = nabla_z dot arrow(V) + (partial arrow(V))/(partial zeta) dot (partial zeta)/(partial z) nabla_zeta z. $]

$a(x, y, zeta, t)$ 的全导数变为

#eqn("12.20")[$ (D a)/(D t) = ((partial a)/(partial t))_zeta + arrow(V) dot nabla_zeta a + dot(zeta) (partial a)/(partial zeta). $]

#figimg("12.3", [垂直坐标变换示意图。], "figures/fig12.3.svg", width: 54%)

现在考察大气模式的三种基本垂直坐标（气压、$sigma$ 和混合坐标），如图 12.4 所示。

#figimg("12.4", [包含地形的大气模式中气压、$sigma$ 和混合垂直坐标示意。右下图为三种坐标叠加在一起的情形。], "figures/fig12.4.svg", width: 82%)

=== 12.2.2 气压坐标

当采用静力近似（参见 13.1 节）时，大气中可以使用气压或等压坐标。在气压坐标中，$partial p \/ partial zeta equiv 1$，全导数式（12.20）为

#eqn("12.21")[$ (d a)/(d t) = (partial a)/(partial t) + arrow(V) dot nabla a + omega (partial a)/(partial p), $]

其中气压坐标中的垂直速度为 $omega equiv d p \/ d t$。连续性方程（12.1）现在可写为

#eqn("12.22")[$ nabla_p dot arrow(V) + (partial omega)/(partial p) = 0. $]

由该式可从大气顶部（$omega = 0$）向下对气压层 $k$ 积分来计算 $omega$，在 C 网格上得到

#eqn("12.23")[$ omega_(i,j,k) = omega_(i,j,k-1) - Delta p_k ((u_(i,j,k) - u_(i-1,j,k))/(Delta x) + (v_(i,j,k) - v_(i,j-1,k))/(Delta y)). $]

这称为计算大气垂直运动的“运动学方法”。它基本上与海洋模式中式（12.3）所用的方法相同，并具有质量守恒的明显优点。然而其缺点是，这种运动往往非常“嘈杂”，因为它依赖于风的散度，因而依赖于风微弱的非地转分量。特别地，当水平速度场基于观测时（数值天气预报即如此），这会成为问题。此时可以改用“绝热方法”，即利用基于热力学第一定律的热力学能量方程，参见例如 Holton and Hakim（2013）。在没有非绝热加热或冷却时，若把该定律写在等压坐标系中，则为

#eqn("12.24")[$ (partial T)/(partial t) + u (partial T)/(partial x) + v (partial T)/(partial y) + omega (partial T)/(partial p) - omega/(rho C_p) = 0. $]

把等压系统的静力稳定度参数定义为

#eqn("12.25")[$ sigma equiv 1/(rho C_p) - (partial T)/(partial p), $]

其中 $C_p$ 是定压比热，则可推得垂直运动的表达式：

#eqn("12.26")[$ omega_(i,j,k) = 1/sigma ((partial T)/(partial t) + u (partial T)/(partial x) + v (partial T)/(partial y)). $]

还有其他计算大气垂直运动的方法，如“涡度法”（Sawyer, 1949）；顾名思义，它基于涡度方程。不过，今天大多数大气环流模式使用下文介绍的地形跟随垂直坐标。

=== 12.2.3 大气 $sigma$ 坐标

$sigma$ 坐标系统把原点定义在模式的地面。$sigma$ 坐标系统中的面跟随模式地形，在地形本身倾斜强烈的区域，这些面也陡峭倾斜。$sigma$ 坐标系统把大气中的垂直位置定义为所论地点与区域顶部之间的气压差，与原点及区域顶部之间气压差之比。由于它基于气压并经过归一化，数学上很容易把大气的控制方程写成相对简单的形式。因此 $sigma$ 坐标为 $sigma = p \/ p_S$，其中 $p_S(x, y, z, t)$ 是地球表面的气压。于是边界值为：在大气顶部 $p = 0$ 处 $sigma = 0$，在地球表面 $sigma = 1$。图 12.4 右上图展示了气压坐标与 $sigma$ 坐标的差异。

#figimg("12.5", [欧洲中期天气预报中心（ECMWF）所用混合坐标模式的两种不同垂直分辨率。], "figures/fig12.5.png", width: 60%)

=== 12.2.4 混合坐标

混合坐标系统在大气低层具有 $sigma$ 坐标的性质，在平流层具有气压坐标的性质。按照 Simmons 和 Burridge（1981），把大气分成 $N_"lev"$ 层，由层间界面处的气压定义，这些气压为

#eqn("12.27")[$ p_(k+1/2) = a_(k+1/2) + b_(k+1/2) p_S $]

其中 $k = 0, 1, dots, N_"lev"$，$k = 0$ 在大气顶部，$k = N_"lev"$ 在地球表面。$a_(k+1/2)$ 和 $b_(k+1/2)$ 是常数，其取值实际上定义了垂直坐标，$p_S$ 是地面气压。图 12.6 给出了 60 层模式的 $a_k$ 和 $b_k$ 值。

#figimg("12.6", [图 12.5 所示 60 层的模式层，以及相应的 $a_k$ 和 $b_k$。每层的中间用红色表示，界面用黑色表示。], "figures/fig12.6.png", width: 62%)

因变量，即纬向风 $u$、经向风 $v$、温度 $T$ 和比湿 $q$，定义在层的中间，其气压定义为

#eqn("12.28")[$ p_k = 1/2 (p_(k-1/2) + p_(k+1/2)) $]

其中 $k = 1, 2, dots, N_"lev"$。垂直坐标为 $eta = eta(p, p_S)$，其边界值为大气顶部 $eta(0, p_S) = 0$，地球表面 $eta(p_S, p_S) = 1$。图 12.5 给出了混合坐标的两种不同垂直分辨率。

在静力大气环流模式中，层间的垂直质量输送可由式（12.11）推得：

#eqn("12.29")[$ W_(i,j,k)^n = W_(i,j,k-1)^n - (U_(i,j,k)^n - U_(i-1,j,k)^n + V_(i,j,k)^n - V_(i,j-1,k)^n + (Delta p_(i,j,k)^(n+1) - Delta p_(i,j,k)^(n-1))/(2 g Delta t) Delta x_(i,j) Delta y_(i,j)), $]

其中使用了静力近似。

=== 12.2.5 等熵坐标

等熵垂直坐标使用位温，其定义为

#eqn("12.30")[$ theta equiv T (p_0/p)^(R_g \/ C_p), $]

其中 $R_g$ 是比气体常数，$C_p$ 是定压比热，$p_0$ 是参考气压，在 $p_0$ 处 $theta = T$。

当运动为绝热时，等熵垂直坐标很方便，因为气块的位温 $theta$ 此时守恒。在没有非绝热过程和混合时，空气沿 $theta$ 面流动，这些面便充当“物质”面。拉格朗日或准拉格朗日垂直坐标是随流体运动的坐标，等熵坐标系统因此符合要求。这是它的主要优点：若流动为准绝热，则“垂直”运动非常微弱，从而减小锋面等区域的有限差分误差。然而等熵坐标有两个主要缺点：与 $sigma$ 坐标不同，等熵面会与地面相交；并且只允许静力稳定的解，因为垂直坐标必须随高度单调变化。

== 12.3 结构化与非结构化网格

本书主要讨论的有限差分格式应用在结构化网格上，如图 12.7 所示。笛卡尔网格的缺点是它在空间上不变化。海洋和大气环流模式除了某些用于教学目的的学术模式（如本书中的模式）外，并不使用笛卡尔网格。实际使用的典型网格至少会让 $Delta x$ 依赖于纬度，以考虑经度间距离随纬度增高而减小。这类网格称为曲线网格，但仍是正交的，即在网格每一点处两坐标之间保持直角。图 12.8 给出了一个例子。由一条曲线坐标的两个相邻线段与另一条曲线坐标的两个相邻线段围成的区域可变换为矩形。正交曲线坐标系统允许设计这样的网格系统：把坐标系统的“北极”移到陆地上的某个位置。图 12.8 展示了一个三极网格，其中两个“北极”分别移到西伯利亚和加拿大北部荒原。

与有限差分使用的结构化网格不同，非结构化网格不要求网格单元之间规则连接。因此分辨率可以在空间上变化，例如在沿海区域或狭窄海峡提高分辨率。下面简要介绍有限元方法和有限体积方法的一般原理，二者都采用非结构化网格。

#figimg("12.7", [结构化网格的三个例子。从左到右：三维笛卡尔网格、三维直线网格、二维曲线网格。注意曲线网格的“极点问题”。], "figures/fig12.7.svg", width: 92%)

#figimg("12.8", [NEMO 模式的正交曲线 ORCA12 海洋网格。它是三极的，有两个“北极”，以避免北极成为海洋点。色标表示以 km 为单位的网格尺寸。], "figures/fig12.8.png", width: 92%)

#figimg("12.9", [海洋环流模式的有限元。], "figures/fig12.9.png", width: 92%)

=== 12.3.1 有限元方法

有限元方法的主要优点是可以在局部提高水平分辨率，这对沿海区域特别重要（参见图 12.9）。然而其缺点是 CFL 判据将由最小的单元决定，从而对积分所用时间步施加严格限制。此外，非结构化网格上的资料分析起来可能有些麻烦。

通过考察在区间 $0 <= x <= L$ 上表示函数 $u(x, t)$ 的各种方式，可以理解有限元方法（FEM）的本质。在有限差分方法中，函数只定义在一组格点上，即对一组称为节点的 $x_j$ 定义 $u_j(t) equiv u(x_j, t)$，但没有关于函数在这些格点之间如何变化的显式信息。

在有限元方法中，函数用有限个分段线性基函数 $e_j(x)$ 来定义，如图 12.10 所示。假定变量 $u(x, t)$ 在节点之间按分段线性拟合线性变化。函数 $u(x, t)$ 于是表示为和式

#eqn("12.31")[$ u(x, t) = sum_(j=0)^N u_j(t) e_j(x), $]

其中网格定义为 $x_j = j Delta x$，$Delta x = L \/ N$。基函数 $e_j(x)$ 是局部的，即它们只在很小的子区间上非零。这里 $u_j$ 是基函数的系数，$u(x)$ 在所有地方都有定义。第 4 章用来展示有限差分的一维线性平流方程，这里用来描述 FEM 的基本思想：

#eqn("12.32")[$ (partial u)/(partial t) + c (partial u)/(partial x) = 0. $]

#figimg("12.10", [变量 $u$ 如何由分段线性基函数 $e_j$ 的组合构建的示意。], "figures/fig12.10.svg", width: 82%)

代入式（12.31）的分段线性表示，得到

#eqn("12.33")[$ sum_j (partial u_j)/(partial t) e_j + c sum_j u_j (partial e_j)/(partial x) = r, $]

其中 $r$ 是残差。点配点法，即令 $r = 0$，证明并不好用；但采用 Galerkin 技术，可以要求

#eqn("12.34")[$ integral_0^L r e_i d x = 0 $]

对 $i = 0, 1, 2, dots, N$ 成立。这里可用式（12.33）替换 $r$，得到

#eqn("12.35")[$ sum_j (partial u_j)/(partial t) integral_0^L e_i e_j d x + c sum_j u_j integral_0^L (partial e_j)/(partial x) e_i d x = 0. $]

关于基函数可导出如下结果：

#eqn("12.36a")[$ integral (e_(j+1) e_j) d x = (Delta x)/6; quad integral (e_(j plus.minus p) e_j) d x = 0; quad integral e_j^2 d x = (2 Delta x)/3; $]
#eqn("12.36b")[$ integral (d e_j)/(d x) e_j d x = 0; quad integral (d e_(j plus.minus 1))/(d x) e_j d x = plus.minus 1/2; quad integral (d e_(j plus.minus p))/(d x) e_j d x = 0, $]

其中 $p$ 是除 $-1, 0, 1$ 外的任意整数。现在可以用这些关系把式（12.35）改写为

#eqn("12.37")[$ 1/6 ((d u_(j+1))/(d t) + 4 (d u_j)/(d t) + (d u_(j-1))/(d t)) + c ((u_(j+1) - u_(j-1))/(2 Delta x)) = 0. $]

为方便起见，$u$ 在位置 $x_j$ 和时间 $t_n$ 的时间导数记为

#eqn("12.38")[$ G_j^n equiv (d u_j)/(d t), $]

代入式（12.37）后得到

#eqn("12.39")[$ 1/6 (G_(j+1)^n + 4 G_j^n + G_(j-1)^n) = -c ((u_(j+1) - u_(j-1))/(2 Delta x)). $]

该方程的右端已知，因此可以用第 10 章概述的方法求解这个关于所有 $G_j^n$ 的联立线性方程组。此后式（12.38）可以用例如蛙跃格式在时间上积分：

#eqn("12.40")[$ u_j^(n+1) = u_j^(n-1) + 2 Delta t G_j^n. $]

该格式的稳定性可以用与有限差分格式相同的方式、借助冯·诺伊曼方法进行分析。

海洋有限元模拟的全面综述可参见 Danilov et al.（2004），更基础的介绍见 Duben et al.（2012）。

=== 12.3.2 有限体积方法

自 20 世纪 80 年代以来，科学界对有限体积方法（FVM）的兴趣日益浓厚。这里不再处理特定格点上的变量（如有限差分那样），而是考虑变量在给定体积上的平均值。FVM 背后的思想是：对含散度项的偏微分方程作体积积分，利用高斯定理把散度项化为通量的面积分。有限体积方法既可用于结构化网格，也可用于非结构化网格。FVM 相对于 FEM 的一个优点是它在粗网格上能更好地守恒变量。

与 FEM 情形一样，我们用一维线性平流方程（这里改写为“通量形式”）来说明 FVM 背后的基本思想：

#eqn("12.41")[$ (partial u)/(partial t) + (partial(c u))/(partial x) = 0. $]

FVM 使用变量在给定单元上的平均值，而不是有限差分方法中特定格点上的值。单元 $V_i^(n+1/2)$ 描述 $x_(i-1/2)$ 与 $x_(i+1/2)$ 之间的空间区域以及 $t_n$ 与 $t_(n+1)$ 之间的时间区域（参见图 12.11）。$u$ 在该单元上 $x_(i-1/2)$ 到 $x_(i+1/2)$ 之间的空间平均值为

#eqn("12.42")[$ u_i^n = 1/(Delta x) integral_(x_(i-1/2))^(x_(i+1/2)) u(x, t_n) d x. $]

$c u$ 在该单元上 $t_n$ 到 $t_(n+1)$ 之间的时间平均值为

#eqn("12.43")[$ overline(c u)_i^(n+1/2) = 1/(Delta t) integral_(t_n)^(t_(n+1)) c u(x_i, t) d t. $]

#figcetz("12.11", [一维有限体积模式的时空网格。阴影单元 $V_i^(n+1/2)$ 是 $x_(i-1/2)$ 与 $x_(i+1/2)$ 之间的空间区域和 $t_n$ 与 $t_(n+1)$ 之间的时间区域。流入和流出该单元的“通量”用红色标出。], fig1211-fv(), width: 82%)

把式（12.41）在一个时空单元上积分并除以 $Delta x Delta t$，得到

#eqn("12.44")[$ 1/(Delta x Delta t) integral_(t_n)^(t_(n+1)) integral_(x_(i-1/2))^(x_(i+1/2)) (partial u)/(partial t) d x d t + 1/(Delta x Delta t) integral_(t_n)^(t_(n+1)) integral_(x_(i-1/2))^(x_(i+1/2)) (partial(c u))/(partial x) d x d t = 0. $]

积分后变为

#eqn("12.45")[$ 1/(Delta x Delta t) integral_(x_(i-1/2))^(x_(i+1/2)) (u^(n+1) - u^n) d x + 1/(Delta x Delta t) integral_(t_n)^(t_(n+1)) (c u_(i+1/2) - c u_(i-1/2)) d t = 0. $]

利用式（12.42）和（12.43）可改写为

#eqn("12.46")[$ (u_i^(n+1) - u_i^n)/(Delta t) + (overline(c u)_(i+1/2)^(n+1/2) - overline(c u)_(i-1/2)^(n+1/2))/(Delta x) = 0. $]

一旦用单元平均值的插值或外推算出一维边“通量”，该方程就可以向前积分：

#eqn("12.47")[$ u_i^(n+1) = u_i^n + (c Delta t)/(Delta x) (overline(u)_(i+1/2)^(n+1/2) - overline(u)_(i-1/2)^(n+1/2)). $]

虽然这个方程表面上与用有限差分得到的形式相似，但必须强调：当物理空间是多维时，单元可以是非结构化的，数值积分显然不同于应用有限差分方法时的做法。有限体积方法在气象学中的应用综述可参见 Machenhauer et al.（2009）。
