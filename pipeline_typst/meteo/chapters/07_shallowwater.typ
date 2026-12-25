#import "../template.typ": *

= 第 7 章　浅水方程

本章考虑描述重力波和惯性–重力波水平传播的方程。这些方程通常称为线性化浅水方程。我们将处理由两个或三个一阶偏微分方程组成的方程组，含两个或三个因变量（一两个速度以及气压/自由表面高度）。该方程组总是等价于单个微分方程，但阶数更高（可通过消去因变量从方程组得到）。

== 7.1 一维浅水方程

从平底浅水方程最简单的设定开始，即与重力波相关的情形：

#eqn("7.1a")[$ (partial u)/(partial t) = -g (partial h)/(partial x), $]
#eqn("7.1b")[$ (partial h)/(partial t) = -H (partial u)/(partial x), $]

其中 $g$ 是重力加速度，$h$ 是流体厚度，$H$ 是其未扰动值（即 $u = 0$ 时的值）。我们寻求如下形式的波解：

#eqn("7.2a")[$ u(x, t) = u_0 e^(i(k x - omega t)), $]
#eqn("7.2b")[$ h(x, t) = h_0 e^(i(k x - omega t)), $]

由此得到频率方程

$ omega^2 = g H k^2, $

从而相速度为

$ c = omega/k = plus.minus sqrt(g H). $

这表明重力波可以沿 $x$ 轴两个方向以速度 $sqrt(g H)$ 传播，该速度不是波数的函数，因此这些波是无频散的。

#figimg("7.1", [平底一维浅水方程示意图。], "figures/fig7.1.svg", width: 72%)

=== 7.1.1 仅空间离散、时间导数连续

如图 7.2 所示，这些浅水方程可能采用两类网格。我们可以把两个因变量放在相同的格点上：

#eqn("7.3a")[$ (partial u_j)/(partial t) = -g (h_(j+1) - h_(j-1))/(2 Delta x), $]
#eqn("7.3b")[$ (partial h_j)/(partial t) = -H (u_(j+1) - u_(j-1))/(2 Delta x). $]

这称为非交错网格。也可以把格点在空间上交错排列：

#eqn("7.4a")[$ (partial u_j)/(partial t) = -g (h_(j+1) - h_j)/(Delta x), $]
#eqn("7.4b")[$ (partial h_j)/(partial t) = -H (u_j - u_(j-1))/(Delta x). $]

这称为交错网格；在这个阶段我们已经能看到它的一个优点：对于给定的截断误差，它减少了格点数。

#figimg("7.2", [上：非交错网格，两个因变量都位于每个格点上。下：交错网格，两个因变量分别位于交替的格点上。], "figures/fig7.2.svg", width: 72%)

这两种格式对应的计算相速度和群速度，可以通过代入如下形式的波解得到：

$ u_j = u_0 e^(i(j k Delta x - omega_D t)), quad h_j = h_0 e^(i(j k Delta x - omega_D t)). $

由非交错网格方程（7.3）得到的计算相速度为

#eqn("7.6")[$ c_D = omega_D/k = plus.minus sqrt(g H) (sin(k Delta x))/(k Delta x) $]

群速度为

#eqn("7.7")[$ C_(D g) = (d(omega_D))/(d k) = (d(k C_D))/(d k) = plus.minus sqrt(g H) cos(k Delta x). $]

因此这些结果与上一章空间离散平流方程的结果相同。交错网格方程（7.4）的相应结果为

#eqn("7.8")[$ c_D = omega_D/k = plus.minus sqrt(g H) (sin((k Delta x)/2))/((k Delta x)/2) $]

以及

#eqn("7.9")[$ C_(D g) = (d(omega_D))/(d k) = (d(k C_D))/(d k) = plus.minus sqrt(g H) cos((k Delta x)/2). $]

#figimg("7.3", [一维浅水方程空间中心有限差分格式对应的计算相速度 $C_D$ 与解析相速度 $c$ 的比较：左图为归一化波数 $k Delta x \/ pi$ 的函数，右图为每个波长 $L$ 所含网格长度 $Delta x$ 数的函数。黑线表示连续方程的解，即无色散的解析情形，相速度与群速度相同（$c = c_g$）。蓝线是用 $c$ 归一化后的计算相速度。红线表示计算群速度 $C_(D g)$，在波长小于 4 个网格长度（$k Delta x < pi \/ 2$）时沿错误方向传播。绿线和橙线来自交错网格。], "figures/fig7.3.svg", width: 82%)

这些相速度和群速度在图 7.3 中给出并相互比较。注意当波数增大（即波长减小）时，计算相速度偏离解析相速度。相速度明显是频散的，因为不同波长的波以不同速度传播。除此之外，交错网格还具有减少格点数的优点；我们看到 $k Delta x > pi \/ 2$ 的波（即短于 4 个网格长度、相速度误差最大的那些波）被消除了。

=== 7.1.2 空间与时间离散

方程（7.4）和（7.3）还需要在时间上离散，才能进行数值求解。最直接的时间差分类型是三层蛙跃格式。

*非交错网格情形*

在非交错网格上，用时间和空间均为中心格式离散一维浅水方程，得到

#eqn("7.10a")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) = -g (h_(j+1)^n - h_(j-1)^n)/(2 Delta x), $]
#eqn("7.10b")[$ (h_j^(n+1) - h_j^(n-1))/(2 Delta t) = -H (u_(j+1)^n - u_(j-1)^n)/(2 Delta x). $]

我们寻求如下形式的解：

$ u_j^n = u_0 e^(i(j k Delta x - omega_D n Delta t)), quad h_j^n = h_0 e^(i(j k Delta x - omega_D n Delta t)), $

代入式（7.10）后得到计算相速度

#eqn("7.12")[$ C_D = omega_D/k = plus.minus 1/(k Delta t) arcsin[mu sin(k Delta x)], $]

其中 $mu equiv sqrt(g H) Delta t \/ Delta x$ 是库朗数。计算相速度与解析相速度之比理想情况下应尽可能接近 1，但实际为

#eqn("7.13")[$ C_D/c = plus.minus C_D/sqrt(g H) = plus.minus 1/(k mu Delta x) arcsin[mu sin(k Delta x)], $]

这与平流方程中得到的式（6.1）完全相同。计算群速度也与平流方程相同，计算群速度与解析群速度之比如下：

#eqn("7.14")[$ C_(D g)/sqrt(g H) = (cos(k Delta x))/(sqrt(1 - [mu sin(k Delta x)]^2)). $]

两个计算速度都是波数的函数，因此我们再次看到空间差分导致计算频散，即与中心格式平流方程所得结果相同。

*交错网格情形*

采用与上面相同的过程，但在交错网格上进行，得到

#eqn("7.15a")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) = -g (h_(j+1)^n - h_j^n)/(Delta x), $]
#eqn("7.15b")[$ (h_j^(n+1) - h_j^(n-1))/(2 Delta t) = -H (u_j^n - u_(j-1)^n)/(Delta x), $]

代入波解后得到计算相速度

#eqn("7.16")[$ C_D = omega_D/k = plus.minus 1/(k Delta t) arcsin[2 mu sin((k Delta x)/2)]. $]

计算相速度与解析相速度之比理想情况下应尽可能接近 1，但实际为

#eqn("7.17")[$ C_D/c = plus.minus C_D/sqrt(g H) = plus.minus 1/(k mu Delta x) arcsin[2 mu sin((k Delta x)/2)], $]

图 7.4 的下两幅图给出了该比值，上两幅图给出非交错网格情形的结果。

交错网格情形下计算群速度与解析群速度之比变为

#eqn("7.18")[$ C_(D g)/sqrt(g H) = (cos((k Delta x)/2))/(sqrt(1 - [2 mu sin((k Delta x)/2)]^2)), $]

它显然不同于非交错网格情形得到的结果。

#figimg("7.4", [时间上采用中心差分离散的一维浅水方程的计算相速度。上两幅图表示非交错网格情形，下两幅表示交错网格情形。曲线给出比值 $C_D \/ c$ 作为归一化波数 $k Delta x \/ pi$ 的函数（左）以及作为每个波长 $L$ 所含网格长度 $Delta x$ 数的函数（右）。不同曲线对应其上标明的库朗数 $mu$。], "figures/fig7.4.svg", width: 90%)

#figimg("7.5", [与图 7.4 相同，但表示由式（7.14）和（7.18）给出的群速度之比。上两幅图表示非交错网格情形，下面表示交错网格情形。曲线给出比值 $C_(D g) \/ c$ 作为归一化波数 $k Delta x \/ pi$ 的函数（左）以及作为每个波长 $L$ 所含网格长度 $Delta x$ 数的函数（右）。不同曲线对应其上标明的库朗数 $mu$。], "figures/fig7.5.svg", width: 88%)

*稳定性分析*

上述交错网格方程组的稳定性可通过冯·诺伊曼稳定性分析确定，得到

#eqn("7.19a")[$ (lambda - lambda^(-1))/(2 Delta t) u_0 = -g (e^(i k Delta x) - 1)/(Delta x) h_0, $]
#eqn("7.19b")[$ (lambda - lambda^(-1))/(2 Delta t) h_0 = -H (1 - e^(-i k Delta x))/(Delta x) u_0. $]

从这两个方程中消去 $u_0$ 和 $h_0$，得到

#eqn("7.20")[$ ((lambda - lambda^(-1))/(2 Delta t))^2 = (g H)/((Delta x)^2) (e^(i k Delta x) - 1)(1 - e^(-i k Delta x)), $]

它给出两个二次方程：

#eqn("7.21")[$ lambda^2 plus.minus 2 i alpha lambda - 1 = 0, $]

其中 $alpha equiv 2 Delta t sqrt(g H) \/ Delta x sin((k Delta x)/2)$。相应的四个根为：

#eqn("7.22")[$ lambda_(1,2,3,4) = plus.minus i alpha plus.minus sqrt(1 - alpha^2). $]

稳定性的要求是 $abs(lambda) <= 1$，当 $alpha < 1$ 时满足，即

#eqn("7.23")[$ (Delta t sqrt(g H))/(Delta x) sin((k Delta x)/2) <= 1/2. $]

为了对所有波长满足稳定性判据，我们要求库朗数 $mu$ 满足

#eqn("7.24")[$ mu = (sqrt(g H) Delta t)/(Delta x) <= 1/2. $]

#exhead[习题]

证明非交错网格情形的稳定性判据是库朗数必须满足 $mu <= 1$。

== 7.2 二维浅水方程

现在考虑大气或海洋运动方程中最简单的子集之一，即二维线性化浅水方程（常称为惯性–重力波方程）：

#eqn("7.25a")[$ (partial u)/(partial t) - f v = -g (partial h)/(partial x), $]
#eqn("7.25b")[$ (partial v)/(partial t) + f u = -g (partial h)/(partial y), $]
#eqn("7.25c")[$ (partial h)/(partial t) = -H ((partial u)/(partial x) + (partial v)/(partial y)). $]

这里 $f equiv 2 Omega sin phi$ 是科里奥利加速度，其中 $Omega$ 是地球自转角频率，$phi$ 是纬度。以下设 $f$ 为常数。与之前一样，我们寻求波型解：

#eqn("7.26")[$ (u, v, h) = (u_0, v_0, h_0) e^(i(k x + l y - omega t)). $]

代入式（7.25）得到如下频率结果：

#eqn("7.27")[$ omega^2 = f^2 + g H (k^2 + l^2), $]

它描述了庞加莱波（惯性–重力波）的频散关系。

== 7.3 采用中心空间差分的重力波

有若干网格称为“荒川网格”，通常用字母 A 到 E 标识（Mesinger and Arakawa, 1976）。最常用的三种如图 7.6 所示。

#figimg("7.6", [三种最常用的荒川网格：A、B 和 C。], "figures/fig7.6.svg", width: 44%)

对这三种网格，我们都对空间导数（必要时也对科里奥利项）采用尽可能简单的中心近似。不需要再研究时间差分，因为前面已经考察过，且此处保持不变。

*A 网格：*

#eqn("7.28a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) - h_(i-1,j))/(2 Delta x) + f v_(i,j), $]
#eqn("7.28b")[$ (partial v_(i,j))/(partial t) = -g (h_(i,j+1) - h_(i,j-1))/(2 Delta y) - f u_(i,j), $]
#eqn("7.28c")[$ (partial h_(i,j))/(partial t) = -H ((u_(i+1,j) - u_(i-1,j))/(2 Delta x) + (v_(i,j+1) - v_(i,j-1))/(2 Delta y)). $]

*B 网格：*

#eqn("7.29a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) + h_(i+1,j+1) - h_(i,j) - h_(i,j+1))/(2 Delta x) + f v_(i,j), $]
#eqn("7.29b")[$ (partial v_(i,j))/(partial t) = -g (h_(i,j+1) + h_(i+1,j+1) - h_(i,j) - h_(i+1,j))/(2 Delta y) - f u_(i,j), $]
#eqn("7.29c")[$ (partial h_(i,j))/(partial t) = -H ((u_(i,j) + u_(i,j-1) - u_(i-1,j) - u_(i-1,j-1))/(2 Delta x) + (v_(i,j) + v_(i-1,j) - v_(i,j-1) - v_(i-1,j-1))/(2 Delta y)). $]

*C 网格：*

#eqn("7.30a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) - h_(i,j))/(Delta x) + f/4 (v_(i,j) + v_(i+1,j) + v_(i+1,j-1) + v_(i,j-1)), $]
#eqn("7.30b")[$ (partial v_(i,j))/(partial t) = -g (h_(i,j+1) - h_(i,j))/(Delta y) - f/4 (u_(i,j) + u_(i,j+1) + u_(i-1,j+1) + u_(i-1,j)), $]
#eqn("7.30c")[$ (partial h_(i,j))/(partial t) = -H ((u_(i,j) - u_(i-1,j))/(Delta x) + (v_(i,j) - v_(i,j-1))/(Delta y)). $]

为简单起见，先研究 $u$、$v$ 和 $h$ 不依赖于 $y$ 的准一维情形，此时式（7.25）化为

#eqn("7.31a")[$ (partial u)/(partial t) - f v = -g (partial h)/(partial x), $]
#eqn("7.31b")[$ (partial v)/(partial t) + f u = 0, $]
#eqn("7.31c")[$ (partial h)/(partial t) + H (partial u)/(partial x) = 0. $]

把式（7.26）的波解代入式（7.31），得到频率方程

#eqn("7.32")[$ (omega/f)^2 = 1 + (g H)/(f^2) k^2. $]

现在来看这种情形下空间有限差分的影响。由于假定变量不依赖于 $y$，A 网格的式（7.28）化为

#eqn("7.33a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) - h_(i-1,j))/(2 Delta x) + f v_(i,j), $]
#eqn("7.33b")[$ (partial v_(i,j))/(partial t) = -f u_(i,j), $]
#eqn("7.33c")[$ (partial h_(i,j))/(partial t) = -H/(2 Delta x) (u_(i+1,j) - u_(i-1,j)), $]

B 网格的式（7.28）化为

#eqn("7.34a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) + h_(i+1,j+1) - h_(i,j) - h_(i,j+1))/(2 Delta x) + f v_(i,j), $]
#eqn("7.34b")[$ (partial v_(i,j))/(partial t) = -f u_(i,j), $]
#eqn("7.34c")[$ (partial h_(i,j))/(partial t) = -H/(2 Delta x) (u_(i,j) + u_(i,j-1) - u_(i-1,j) - u_(i-1,j-1)), $]

C 网格的式（7.28）化为

#eqn("7.35a")[$ (partial u_(i,j))/(partial t) = -g (h_(i+1,j) - h_(i,j))/(Delta x) + f/4 (v_(i,j) + v_(i+1,j) + v_(i+1,j-1) + v_(i,j-1)), $]
#eqn("7.35b")[$ (partial v_(i,j))/(partial t) = -f/4 (u_(i,j) + u_(i,j+1) + u_(i-1,j+1) + u_(i-1,j)), $]
#eqn("7.35c")[$ (partial h_(i,j))/(partial t) = -H/(Delta x) (u_(i,j) - u_(i-1,j)). $]

将不依赖于 $j$ 的波解

$ (u_i, v_i, h_i) = (u_0, v_0, h_0) e^(I(i k Delta x - omega_D t)) $

（其中虚数单位用 $I$ 表示，以区别于空间指标 $i$）代入式（7.33–7.35），得到三种网格的频率方程：

#eqn("7.36a")[$ "A 网格：" quad (omega_D/f)^2 = 1 + (g H)/(f^2) (sin^2(k Delta x))/((Delta x)^2), $]
#eqn("7.36b")[$ "B 网格：" quad (omega_D/f)^2 = 1 + (g H)/(f^2) (sin^2((k Delta x)/2))/((Delta x/2)^2), $]
#eqn("7.36c")[$ "C 网格：" quad (omega_D/f)^2 = cos^2((k Delta x)/2) + (g H)/(f^2) (sin^2((k Delta x)/2))/((Delta x/2)^2). $]

现在可以看到无量纲频率 $omega_D \/ f$ 依赖于两个参数 $k Delta x$ 和 $g H \/ f^2$（即罗斯贝半径 $R$ 的平方），图 7.7 画出了它们，并可与式（7.32）未离散解的结果对照验证。

#figimg("7.7", [式（7.32）中的函数 $omega \/ f$。左图 $g H \/ (f Delta x)^2 = 4$，即罗斯贝半径设为两个网格长度（$sqrt(g H) \/ f = 2 Delta x$）；右图 $g H \/ (f Delta x)^2 = 1 \/ 9$，即罗斯贝半径设为网格长度的三分之一（$sqrt(g H) \/ f = Delta x \/ 3$）。黑线对应解析解，蓝线对应 A 网格结果，红线对应 B 网格结果，绿线对应 C 网格结果。注意：当罗斯贝半径 $R$ 被很好分辨时，B 网格和 C 网格给出类似结果，但在网格分辨率较粗时 C 网格结果会退化。], "figures/fig7.7.svg", width: 82%)

三种网格的优缺点可总结如下：

- *A 网格*：频率在 $k Delta x = pi \/ 2$ 处达到最大，即波长为 4 个网格间隔。因此该波长的群速度为零。如果在计算区域内某点附近激发了大约为该波数的惯性–重力波（例如由非线性效应或通过加热或地形强迫产生），波能量将停留在该点附近。超过这个最大值后，在 $pi \/ 2 < k Delta x < pi$ 范围内，频率随波数增大而减小。因此对这些波而言群速度符号错误。最后，$k Delta x = pi$ 的两网格长度波表现为纯惯性振荡，其群速度又为零。
- *B 网格*：频率在 $0 < k Delta x < pi$ 范围内单调增大。然而它在区间末端有局部最大值，因此 $k Delta x = pi$ 的两网格长度波群速度为零。
- *C 网格*：若 $g H \/ (f Delta x)^2 > 1 \/ 4$，频率像 B 网格情形那样单调增大，即罗斯贝半径大于半个网格长度（$sqrt(g H) \/ f > Delta x \/ 2$）。然而，若罗斯贝半径恰好为半个网格长度（$sqrt(g H) \/ f = Delta x \/ 2$），群速度为零；对于更小的罗斯贝半径，频率会随波数在 $0 < k Delta x < pi$ 范围内增大而不真实地减小。C 网格的优点在于速度垂直于网格单元面，这使得连续性方程以及示踪物方程中标量输送的差分处理非常直接（参见 13.3 节）。

== 7.4 采用蛙跃格式的浅水方程

现在可以把线性化无黏浅水方程在 C 网格上写成时间和空间均采用中心有限差分的形式：

#eqn("7.37a")[$ (u_(i,j)^(n+1) - u_(i,j)^(n-1))/(2 Delta t) = -g (h_(i+1,j)^n - h_(i,j)^n)/(Delta x) + f/4 (v_(i,j)^n + v_(i+1,j)^n + v_(i+1,j-1)^n + v_(i,j-1)^n), $]
#eqn("7.37b")[$ (v_(i,j)^(n+1) - v_(i,j)^(n-1))/(2 Delta t) = -g (h_(i,j+1)^n - h_(i,j)^n)/(Delta y) - f/4 (u_(i,j)^n + u_(i,j+1)^n + u_(i-1,j+1)^n + u_(i-1,j)^n), $]
#eqn("7.37c")[$ (h_(i,j)^(n+1) - h_(i,j)^(n-1))/(2 Delta t) = -H ((u_(i,j)^n - u_(i-1,j)^n)/(Delta x) + (v_(i,j)^n - v_(i,j-1)^n)/(Delta y)). $]

可以对无旋转情形应用冯·诺伊曼稳定性分析，此时式（7.37）变为

#eqn("7.38a")[$ (lambda - lambda^(-1))/(2 Delta t) u_0 = -g (e^(I k Delta x) - 1)/(Delta x) h_0, $]
#eqn("7.38b")[$ (lambda - lambda^(-1))/(2 Delta t) v_0 = -g (e^(I l Delta y) - 1)/(Delta y) h_0, $]
#eqn("7.38c")[$ (lambda - lambda^(-1))/(2 Delta t) h_0 = -H ((1 - e^(-I k Delta x))/(Delta x) u_0 + (1 - e^(-I l Delta y))/(Delta y) v_0). $]

注意这里的虚数单位用大写“$I$”表示，以便与指标“$i$”区分。式（7.38a）和（7.38b）可改写为

#eqn("7.39a")[$ u_0 = -(2 g Delta t (e^(I k Delta x) - 1))/(Delta x (lambda - lambda^(-1))) h_0, $]
#eqn("7.39b")[$ v_0 = -(2 g Delta t (e^(I l Delta y) - 1))/(Delta y (lambda - lambda^(-1))) h_0, $]

将其代入式（7.38c），得到

#eqn("7.40")[$
  (lambda - lambda^(-1))^2 = 4 g H [((Delta t)/(Delta x))^2 (e^(I k Delta x) - 1)(1 - e^(-I k Delta x)) + ((Delta t)/(Delta y))^2 (e^(I l Delta y) - 1)(1 - e^(-I l Delta y))] \
  = 4 g H [((Delta t)/(Delta x))^2 (e^(I k Delta x \/ 2) - e^(-I k Delta x \/ 2))^2 + ((Delta t)/(Delta y))^2 (e^(I l Delta y \/ 2) - e^(-I l Delta y \/ 2))^2] \
  = -16 g H (Delta t)^2 [(sin^2(k Delta x \/ 2))/((Delta x)^2) + (sin^2(l Delta y \/ 2))/((Delta y)^2)] = -16 B^2,
$]

其中

$ B^2 equiv g H (Delta t)^2 [(sin^2(k Delta x \/ 2))/((Delta x)^2) + (sin^2(l Delta y \/ 2))/((Delta y)^2)]. $

对式（7.40）开平方得到

#eqn("7.41")[$ lambda - lambda^(-1) = plus.minus 4 I B, $]

将其化为二次方程，其解为

#eqn("7.42")[$ lambda = plus.minus 2 I B plus.minus sqrt(-4 B^2 + 1). $]

稳定性的要求是 $abs(lambda) <= 1$，当 $B <= 1 \/ 2$ 时满足。若假设 $Delta x = Delta y$，则为了对所有波长满足稳定性判据，要求

#eqn("7.43")[$ mu equiv (sqrt(g H) Delta t)/(Delta x) <= 1/sqrt(8) approx 0.35. $]

频散关系可通过考虑一维情形求得，即假设波沿 $x$ 轴传播（$l equiv 0$），并替换

$ lambda = e^(-I omega_D Delta t) $

代入式（7.40），于是

#eqn("7.44")[$ omega_D = 1/(Delta t) arcsin[(sqrt(g H) Delta t)/(Delta x \/ 2) sin((k Delta x)/2)]. $]

计算相速度再次为

#eqn("7.45")[$ C_D = omega_D/k = plus.minus 1/(k Delta t) arcsin[2 mu sin((k Delta x)/2)], $]

它与式（7.16）完全相同，后者是直接从交错网格上的一维无旋转浅水方程推出的计算相速度。

== 7.5 边界条件

边界条件有几种类型：闭合边界条件，施加在将海洋与陆地/海底、大气与固体地面分隔开的边界点上；开放边界条件，取在覆盖所研究区域的模式网格结束但真实海洋/大气仍在延续的地方。模式也可以有周期边界条件，如 4.2 节对平流方程所述。

=== 7.5.1 闭合边界条件

交错 B 网格很适合无滑移边界条件，因为速度点位于计算网格单元的角上。与 C 网格不同，在相邻陆块“角点”处施加动力学边界条件的方式没有歧义，如图 7.8 所示。然而其缺点是，对于海洋模式中的狭窄海峡，B 网格至少需要两个网格长度才能有非零速度点，如图 7.8 所示。不过，B 网格给出的频散关系比 C 网格更令人满意，因为它在较粗分辨率下能更好地分辨罗斯贝半径（Batteen and Han, 1981），这一特点使这种交错技术适用于粗分辨率模式。

#figimg("7.8", [用 B 网格（左上）和 C 网格（右上）分辨狭窄海峡的示意。陆地单元为黄色，海洋单元为白色，并标出相应颜色的 $u$、$v$ 和 $h$ 点。要使这个 B 网格海峡中存在速度点，唯一办法是把两个绿色单元“挖掉”，使海峡至少有两个网格长度宽，如下图所示。], "figures/fig7.8.svg", width: 82%)

=== 7.5.2 开放边界条件

开放边界条件有两个主要目的：它应允许波从模式区域传出而不被反射回来；还应能够用外部场（例如由观测或覆盖更大区域的模式提供）强迫内部解。开放边界条件还需要守恒质量，使海表面高度 $h$ 的平均值保持恒定；能量收支也应准确处理，使通过开放边界的正确能量通量与风速应力通过海表面的能量通量相平衡。

基于波动方程的复杂辐射开放边界条件有很多类型。这里我们只介绍最简单的，即“海绵”边界条件。在这种方法中，所有场变量首先用标准的内区蛙跃格式更新；然后用外部给定的值 $h_E$ 对海绵区内的场值进行松弛：

#eqn("7.46")[$ h^(n+1) = (1 - gamma) h_*^(n+1) + gamma h_E, $]

其中 $h_*^(n+1)$ 由模式方程（此处为浅水方程）得到。海绵区内 $h_E$ 的非均匀性通过让解在离开边界时衰减来考虑。这种衰减可以是指数衰减型，也可以具有如下余弦形松弛因子：

#eqn("7.47")[$ gamma = 0.5 [1 + cos((pi i)/(I S))] $]

适用于区间 $0 <= i <= I S$，其中 $I S$ 是海绵区内的格点数，通常为 10 到 30。

#figimg("7.9", [位于 $i = 0$ 和 $i = I S$ 的开放边界之间海绵区的示意图。], "figures/fig7.9.svg", width: 82%)

外部给定的值 $h_E$ 可以来自观测或另一个模式（其网格通常更粗）。区域气候模式以及大多数局地数值天气预报模式正是如此，它们的开放边界由覆盖整个地球的全球环流模式强迫。图 7.10 示意性地给出了这种嵌套网格，其中浅蓝色边界可视为较细内区网格的开放边界，由较粗网格模式得到的值驱动。因此嵌套是一种通过在该区域提高空间分辨率来“放大”特定区域的方法。嵌套可以是单向的，即只有内部值受外部较粗网格值影响；也可以是双向的，即较粗网格的值也受细网格数据影响。

#figimg("7.10", [网格尺寸之比为 3:1 的嵌套 C 网格。实线表示粗网格，虚线表示细网格。浅蓝色线表示细网格与粗网格之间的边界，可视为细网格的开放边界。], "figures/fig7.10.svg", width: 64%)

基于经典 Sommerfeld 条件（Sommerfeld, 1949）的辐射边界条件由 Orlanski（1976）改造用于海洋与大气模拟，随后又有不少研究者跟进，例如 Higdon（1987）和 Flather（1994）。这些开放边界条件的优点是让波无反射地离开区域，同时还能独立地施加开放边界值 $h_E$。不同辐射边界条件的检验可参见 Nycander and Döös（2003）。

== 7.6 质量、能量与拟能的守恒

模式的数值格式常常被构造成尊重控制方程的守恒性质，原因有几个。一个重要的实际考虑是，满足守恒性质有助于保证模式的计算稳定性。除此之外，守恒性质本身的物理真实性也可能是所希望的特征。例如，保证质量守恒能够防止大气模式长时间积分时地面气压漂移到不真实的值。满足适当动力学守恒性质的平流格式有助于保证模拟能谱的真实性。不过，除守恒之外还有其他考虑可能影响数值格式的选择。保形性（避免产生虚假的极大值或极小值）可视为平流格式的一个重要特性，而方法的计算经济性（特别是适应长时间步的能力）也可能是关键因素。事实上，最初没有正式守恒性质的半拉格朗日平流格式（参见第 11 章）正越来越多地被开发用于数值天气预报。

=== 7.6.1 含非线性平流项的浅水方程

下面按照 Sadourny（1975）给出含非线性平流项的浅水方程。此时动量方程的矢量形式可写为

#eqn("7.48")[$ (partial arrow(V))/(partial t) + arrow(V) dot nabla arrow(V) + f arrow(k) times arrow(V) = -g nabla h, $]

它也可写为

#eqn("7.49")[$ (partial arrow(V))/(partial t) + xi arrow(k) times (h arrow(V)) = -nabla (g h + 1/2 arrow(V) dot arrow(V)), $]

其中 $arrow(V)$ 是水平速度矢量，$f$ 是科里奥利参数，$arrow(k)$ 是垂直于区域 $S$ 的单位矢量，$xi equiv (f + partial v \/ partial x - partial u \/ partial y) \/ h$ 是位涡，$h$ 是总水柱或气柱高度。含非线性项的连续性方程为

#eqn("7.50")[$ (partial h)/(partial t) + nabla dot (h arrow(V)) = 0. $]

这些方程也可写成标量形式：

#eqn("7.51a")[$ (partial u)/(partial t) - xi h v = -(partial B)/(partial x), $]
#eqn("7.51b")[$ (partial v)/(partial t) + xi h u = -(partial B)/(partial y), $]
#eqn("7.51c")[$ (partial h)/(partial t) + (partial(h u))/(partial x) + (partial(h v))/(partial y) = 0, $]

其中伯努利函数为 $B equiv g h + 1/2 (u^2 + v^2) = g h + 1/2 arrow(V) dot arrow(V)$。

可以验证，这些方程保持以下各量守恒：

总质量：$M = integral_S h d S,$

总能量：$E = integral_S 1/2 (g h + arrow(V) dot arrow(V)) h d S,$

绝对位拟能：$Z = integral_S 1/2 xi^2 h d S.$

这里 $integral_S d S$ 表示在区域上的面积分。拟能是涡度平方的积分，可解释为与耗散动能直接相关的量。通过守恒拟能，模式往往能更好地模拟涡旋。

=== 7.6.2 离散化

C 网格上的离散化如图 7.11 所示。作用于 $u$、$v$ 和 $h$ 的空间差分算子 $delta_x$ 和 $delta_y$ 为

#eqn("7.52")[$ delta_x u = (u_(i,j) - u_(i-1,j))/(Delta x); quad delta_y v = (v_(i,j) - v_(i,j-1))/(Delta y), $]
#eqn("7.53")[$ delta_x h = (h_(i+1,j) - h_(i,j))/(Delta x); quad delta_y h = (h_(i,j+1) - h_(i,j))/(Delta y). $]

#figimg("7.11", [C 网格，标出纬向速度 $u$、经向速度 $v$、水柱或气柱高度 $h$ 以及涡度 $xi$ 的点。], "figures/fig7.11.svg", width: 78%)

注意所有这些差分都以不同的点为中心，从图 7.11 中可以最清楚地看出这一点。空间平均类似地有

#eqn("7.54")[$ overline(u)^x = 1/2 (u_(i,j) + u_(i-1,j)); quad overline(v)^y = 1/2 (v_(i,j) + v_(i,j-1)), $]
#eqn("7.55")[$ overline(h)^x = 1/2 (h_(i,j) + h_(i+1,j)); quad overline(h)^y = 1/2 (h_(i,j) + h_(i,j+1)). $]

使用这些差分和平均算子往往比采用指标记号更简单。我们将两种表示都给出，好让读者体验一下选择的痛苦。

质量通量 $U$ 和 $V$ 定义在与速度 $u$ 和 $v$ 相同的点上：

$ U_(i,j) equiv overline(h)^x u = u_(i,j) 1/2 (h_(i,j) + h_(i+1,j)), quad V_(i,j) equiv overline(h)^y v = v_(i,j) 1/2 (h_(i,j) + h_(i,j+1)). $

梯度算子将作用于在定义 $h$ 的位置上定义的伯努利函数 $B$：

$ B_(i,j) equiv g h + 1/2 (overline(u^2)^x + overline(v^2)^y) = g h_(i,j) + 1/2 [1/2 (u_(i,j)^2 + u_(i-1,j)^2) + 1/2 (v_(i,j)^2 + v_(i,j-1)^2)]. $

位涡在 C 网格的角点上重新定义：

$ xi_(i,j) = (f + delta_x v - delta_y u)/(overline(h)^(x y)) = (f + (v_(i+1,j) - v_(i,j)) \/ Delta x - (u_(i,j+1) - u_(i,j)) \/ Delta y)/((h_(i,j) + h_(i+1,j) + h_(i,j+1) + h_(i+1,j+1)) \/ 4). $

对于具有 $N X times N Y$ 个网格单元面的模式区域，选择简单的表达式。

总质量：$M = sum_(i=1)^(N X) sum_(j=1)^(N Y) h_(i,j) Delta x Delta y.$

总能量：$E = 1/2 sum (g h^2 + h overline(u^2)^x + h overline(v^2)^y) Delta x Delta y = 1/2 sum_(i=1)^(N X) sum_(j=1)^(N Y) {g h_(i,j)^2 + (h_(i,j))/2 [(u_(i,j)^2 + u_(i-1,j)^2) + (v_(i,j)^2 + v_(i,j-1)^2)]} Delta x Delta y.$

绝对位拟能：$Z = 1/2 sum xi^2 overline(h)^(x y) Delta x Delta y = 1/2 sum_(i=1)^(N X) sum_(j=1)^(N Y) xi_(i,j)^2 1/4 (h_(i,j) + h_(i+1,j) + h_(i,j+1) + h_(i+1,j+1)) Delta x Delta y.$

下文符号 $sum$ 表示对所有格点上同类量求和。注意由于对称性

$ sum overline(a b)^x = sum b overline(a)^x, $

而由于反对称性

$ sum a delta_x b = -sum b delta_x a. $

总能量的时间导数为

#eqn("7.56")[$ (d E)/(d t) = sum (U (partial u)/(partial t) + V (partial v)/(partial t) + B (partial h)/(partial t)). $]

一个简单的能量守恒模式可定义为

$ (partial u)/(partial t) - overline(xi V)^(x y) + delta_x B = 0,$
$ (partial v)/(partial t) + overline(xi U)^(y x) + delta_y B = 0,$
$ (partial h)/(partial t) + delta_x U + delta_y V = 0.$

这也可以用指标记号写得更详细：

#eqn("7.58a")[$ (partial u_(i,j))/(partial t) = 1/2 [xi_(i,j) 1/2 (V_(i,j) + V_(i+1,j)) + xi_(i,j-1) 1/2 (V_(i,j-1) + V_(i+1,j-1))] - (B_(i+1,j) - B_(i,j))/(Delta x), $]
#eqn("7.58b")[$ (partial v_(i,j))/(partial t) = 1/2 [xi_(i,j) 1/2 (U_(i,j) + U_(i,j+1)) + xi_(i-1,j) 1/2 (U_(i-1,j) + U_(i-1,j+1))] - (B_(i,j+1) - B_(i,j))/(Delta y), $]
#eqn("7.58c")[$ (partial h_(i,j))/(partial t) = -(U_(i,j) - U_(i-1,j))/(Delta x) - (V_(i,j) - V_(i,j-1))/(Delta y). $]

能量守恒可由式（7.56）得到：

$ (d E)/(d t) = sum (U overline(xi V)^(x y) - V overline(xi U)^(y x)) + sum (-U delta_x B - B delta_x U) + sum (-V delta_y B - B delta_y V) = 0, $

其中三个求和项都因算子的对称性或反对称性而相互抵消。

绝对位拟能模式可定义为

#eqn("7.59a")[$ (partial u)/(partial t) - overline(xi^y V)^(x y) + delta_x B = 0, $]
#eqn("7.59b")[$ (partial v)/(partial t) + overline(xi^x U)^(y x) + delta_y B = 0, $]
#eqn("7.59c")[$ (partial h)/(partial t) + delta_x U + delta_y V = 0. $]

在相应的涡度方程中，离散梯度消失，即 $delta_x delta_y = delta_y delta_x$，因此

$ (partial)/(partial t)(overline(xi h)^(x y)) + delta_x (overline(xi^x U)^(y x)) + delta_y (overline(xi^y V)^(x y)) = 0, $

与平均连续性方程

$ (partial)/(partial t)(overline(h)^(x y)) + delta_x (overline(U)^(y x)) + delta_y (overline(V)^(x y)) = 0 $

联立，便得到位拟能守恒方程：

$ (partial)/(partial t)(overline(xi^2 h)^(x y)) + delta_x (overline(xi^(2 x) U)^(y x)) + delta_y (overline(xi^(2 y) V)^(x y)) = 0. $

== 7.7 一个浅水模式

这里我们通过建立基于 C 网格上离散浅水方程的模式来总结上述结果。按计算机程序的编写方式来表述，因此将接近例如 Fortran 代码的结构。需要采取以下步骤：

+ 对整个模式网格指标 $i$ 和 $j$ 设置 $n = 0$ 的场初始条件，使 $u_(i,j)^(n=0)$、$v_(i,j)^(n=0)$、$h_(i,j)^(n=0)$ 已知。

+ 用欧拉前向格式积分浅水方程的第一个时间步，并对所有模式网格指标 $i$ 和 $j$ “循环”：
  $ u_(i,j)^1 = u_(i,j)^0 + Delta t [-g (h_(i+1,j)^0 - h_(i,j)^0)/(Delta x) + f/4 (v_(i,j)^0 + v_(i+1,j)^0 + v_(i+1,j-1)^0 + v_(i,j-1)^0)], $
  $ v_(i,j)^1 = v_(i,j)^0 + Delta t [-g (h_(i,j+1)^0 - h_(i,j)^0)/(Delta y) - f/4 (u_(i,j)^0 + u_(i,j+1)^0 + u_(i-1,j+1)^0 + u_(i-1,j)^0)], $
  $ h_(i,j)^1 = h_(i,j)^0 - Delta t H ((u_(i,j)^0 - u_(i-1,j)^0)/(Delta x) + (v_(i,j)^0 - v_(i,j-1)^0)/(Delta y)). $

+ 对模式从 $n = 1$ 积分到 $n = N t$，其中 $N t$ 是要计算的总时间步数，因此总时间积分为 $N t Delta t$。对 $i$ 和 $j$ 循环，以“蛙跃”方式推进时间步：
  $ u_(i,j)^(n+1) = u_(i,j)^(n-1) + 2 Delta t [-g (h_(i+1,j)^n - h_(i,j)^n)/(Delta x) + f/4 (v_(i,j)^n + v_(i+1,j)^n + v_(i+1,j-1)^n + v_(i,j-1)^n)], $
  $ v_(i,j)^(n+1) = v_(i,j)^(n-1) + 2 Delta t [-g (h_(i,j+1)^n - h_(i,j)^n)/(Delta y) - f/4 (u_(i,j)^n + u_(i,j+1)^n + u_(i-1,j+1)^n + u_(i-1,j)^n)], $
  $ h_(i,j)^(n+1) = h_(i,j)^(n-1) - 2 Delta t H ((u_(i,j)^n - u_(i-1,j)^n)/(Delta x) + (v_(i,j)^n - v_(i,j-1)^n)/(Delta y)). $

+ 施加 Robert–Asselin 滤波以抑制计算模态：
  $ u_(i,j)^n = u_(i,j)^n + gamma (u_(i,j)^(n-1) - 2 u_(i,j)^n + u_(i,j)^(n+1)), $
  $ v_(i,j)^n = v_(i,j)^n + gamma (v_(i,j)^(n-1) - 2 v_(i,j)^n + v_(i,j)^(n+1)), $
  $ h_(i,j)^n = h_(i,j)^n + gamma (h_(i,j)^(n-1) - 2 h_(i,j)^n + h_(i,j)^(n+1)). $

+ 按固定时间间隔存储所得场，并计算一些统计量，例如总体积 $V$、动能 $E_K$ 和有效位能 $E_P$：
  $ V = sum_(i=1)^(N X) sum_(j=1)^(N Y) h_(i,j)^n Delta x Delta y, $
  $ E_P = g/2 sum_(i=1)^(N X) sum_(j=1)^(N Y) (h_(i,j)^n)^2 Delta x Delta y, $
  $ E_K = H/2 sum_(i=1)^(N X) sum_(j=1)^(N Y) [(u_(i,j)^n)^2 + (v_(i,j)^n)^2] Delta x Delta y. $

+ 为节省磁盘空间，在返回时间循环开头之前切换时间步结果（因为我们只存储三个），使 $n -> n - 1$ 且 $n + 1 -> n$：
  $ u_(i,j)^(n-1) = u_(i,j)^n, quad v_(i,j)^(n-1) = v_(i,j)^n, quad h_(i,j)^(n-1) = h_(i,j)^n, $
  $ u_(i,j)^n = u_(i,j)^(n+1), quad v_(i,j)^n = v_(i,j)^(n+1), quad h_(i,j)^n = h_(i,j)^(n+1). $

+ 结束模式的时间循环以及整个模式代码。

这个浅水模式可以扩展加入表示非线性平流和摩擦/黏性的项，后者将在下一章介绍。
