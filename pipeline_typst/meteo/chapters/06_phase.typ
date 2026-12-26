#import "../template.typ": *

= 第 6 章　计算相速度

现在我们来研究在空间和时间上采用离散化时计算相速度的精度。

== 6.1 空间离散引起的频散

首先考察空间上采用中心格式的平流方程：

$ (partial u)/(partial t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $

代入波解

$ u_j(t) = u_0 e^(i k (j Delta x - C_D t)), $

可得

$ C_D = c (sin(k Delta x))/(k Delta x), $

其中 $C_D$ 是计算相速度，$c$ 是给定的解析相速度。理想情况下二者之比应尽可能接近 1，但实际为

$ C_D/c = (sin(k Delta x))/(k Delta x). $

计算群速度为

$ C_(D g) = (d omega_D)/(d k) = (d(k C_D))/(d k) = c cos(k Delta x), $

它依赖于波数 $k$，因而是频散的，参见图 6.1。

#figimg("6.1", [空间中心有限差分对应的计算相速度与解析相速度的比较。黑线表示连续方程的解，属于无色散的解析情形，即相速度与群速度相同（$c = c_g$）。蓝线是用 $c$ 归一化后的计算相速度。注意当波数增大（即波长减小）时，计算相速度偏离解析相速度。相速度明显是频散的，因为不同波长的波以不同速度传播。红线表示类似归一化的计算群速度 $C_(D g)$，在波长小于 4 个网格间距（$k Delta x < pi \/ 2$）时其方向与 $c_g$ 相反。], "figures/fig6.1.png", width: 82%)

== 6.2 时间离散引起的频散

时间中心格式的影响将按照与空间中心格式影响相同的方式来分析：

$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (partial u)/(partial x) = 0. $

代入波解

$ u^n(x) = u_0 e^(i k (x - C_D n Delta t)), $

得到

$ C_D = (arcsin(omega Delta t))/(k Delta t), $

其中 $C_D$ 是计算相速度，$c$ 是解析相速度。理想情况下二者之比应尽可能接近 1，但实际为

$ C_D/c = (arcsin(omega Delta t))/(omega Delta t). $

计算群速度与解析群速度也不同，因而

$ C_(D g)/c_g = (d omega_D)/(c_g d k) = (d(k C_D))/(c_g d k) = 1/(sqrt(-(omega Delta t)^2 + 1)). $

计算相速度与群速度（二者均用 $c$ 归一化）在图 6.2 中给出，画成 $omega Delta t$ 的函数。

#figimg("6.2", [时间中心有限差分对应的计算相速度与解析相速度的比较。黑线表示连续方程的解，即无色散的解析情形，此时相速度与群速度相同，$c = c_g$。蓝线是用 $c$ 归一化后的计算相速度。注意当时间步相对于波频率 $omega$ 增大时，计算相速度增大并偏离解析相速度。红线表示计算群速度 $C_(D g)$。], "figures/fig6.2.png", width: 82%)

== 6.3 空间与时间分辨率引起的频散

现在利用时间和空间均采用中心格式的平流方程，研究蛙跃格式对相速度和群速度的影响：

$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $

代入波解

$ u_j^n = u_0 e^(i k (j Delta x - C_D n Delta t)), $

可得

$ C_D = 1/(k Delta t) arcsin[(c Delta t)/(Delta x) sin(k Delta x)], $

其中 $C_D$ 是计算相速度，$c$ 是解析相速度。理想情况下二者之比应尽可能接近 1，但实际为

#eqn("6.1")[$ C_D/c = 1/(mu k Delta x) arcsin[mu sin(k Delta x)], $]

其中库朗数如前定义，$mu equiv c Delta t \/ Delta x$。

这个计算相速度 $C_D$ 是波数 $k$ 和分辨率 $Delta x$ 的函数。因此，空间有限差分会导致计算频散。随着 $k Delta x$ 增大，$C_D$ 从 $c$ 减小到零，并在 $k Delta x = pi$ 时为零，这对应于波长为两个网格单元（$lambda = 2 Delta x$）的可能最短波。因此，所有波的传播速度都慢于解析相速度 $c$，且波长越短这种减速效应越强。两格点波是静止的。注意，若 $mu = 1$（这是平流方程稳定性的库朗数极限），计算相速度与解析相速度相同，即 $C_D = c$。

观察图 6.3 所示的波，两格点波静止的原因就很明显了。对于这个波，所有格点都有 $u_(j+1) = u_(j-1)$，对应于平流方程中的 $partial u_j \/ partial t = 0$。

#figimg("6.3", [波长为 $lambda = 2, 4, 6$ 和 $8 Delta x$ 的 2、4、6、8 个网格间隔波。], "figures/fig6.3.png", width: 78%)

这里的计算群速度为

#eqn("6.2")[$ C_(D g) = (d omega_D)/(d k) = (d(k C_D))/(d k) = d/(d k) {1/(Delta t) arcsin[mu sin(k Delta x)]}. $]

注意到反正弦函数的导数为

#eqn("6.3")[$ d/(d x) arcsin[f(x)] = 1/(sqrt(1 - f^2)) (d f)/(d x), $]

我们得到

#eqn("6.4")[$ C_(D g) = 1/(Delta t) (1/(sqrt(1 - [mu sin(k Delta x)]^2))) d/(d k)[mu sin(k Delta x)] = (c cos(k Delta x))/(sqrt(1 - [mu sin(k Delta x)]^2)). $]

两个计算速度都是波数的函数，因此我们再次看到空间差分导致计算频散。由于解析群速度为 $c_g = c$，研究解析群速度与计算群速度之比是有意义的：

#eqn("6.5")[$ C_(D g)/c_g = (cos(k Delta x))/(sqrt(1 - [mu sin(k Delta x)]^2)). $]

该比值如图 6.5 所示。

#figimg("6.4", [蛙跃格式的计算频散。曲线左图给出 $C_D \/ c$ 作为归一化波数 $k Delta x \/ pi$ 的函数，右图给出其作为每个波长 $L$ 所含网格长度 $Delta x$ 数目的函数。不同曲线对应其上标明的库朗数（$mu equiv c Delta t \/ Delta x$）。理想解（黑线）为 $C_D \/ c = 1$。注意当波数增大（即波长减小）时，计算相速度偏离解析相速度。相速度明显是频散的，因为不同波长的波以不同速度传播。], "figures/fig6.4.png", width: 94%)

本章我们遇到了两种效应。我们发现计算相速度比解析相速度慢，并随波数变化，因此波是频散的；计算群速度也同样如此。

#figimg("6.5", [与图 6.4 相同，但针对群速度。], "figures/fig6.5.png", width: 94%)

#exhead[习题]

推导计算相速度

$ C_D = 1/(k Delta t) arcsin[(c Delta t)/(Delta x) sin(k Delta x)]. $
