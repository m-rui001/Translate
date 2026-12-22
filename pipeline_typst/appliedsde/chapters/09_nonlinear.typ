#import "../template.typ": *
#chap("9", "非线性 SDE 的近似")

本章讨论非线性 SDE 的近似，目标在于计算 SDE 的统计量以及构造转移密度的近似。不过其中许多方法也可用于 SDE 的数值仿真。这些近似在滤波与平滑理论以及后续章节考虑的 SDE 参数估计中也会很有用。本章从高斯近似开始——它们在滤波与平滑应用（如目标跟踪）中特别常见，包括各种线性化、泰勒级数与 sigma 点近似。然后讨论矩的时间泰勒级数近似、转移密度的埃尔米特展开、福克–普朗克–柯尔莫哥洛夫方程的离散化近似，最后是布朗运动的逐路径级数展开，它与 Wong–Zakai 定理及维纳混沌展开相关。

== 高斯假定密度近似

第 5.5 节已看到，SDE
#eqn("9.1", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta) $)
的解的均值与协方差微分方程为
#eqn("9.2", $ (dif bold(m))/(dif t) = E[bold(f)(bold(x), t)], $)
#eqn("9.3", $ (dif bold(P))/(dif t) = E[bold(f)(bold(x), t)(bold(x) - bold(m))^T] + E[(bold(x) - bold(m)) bold(f)^T (bold(x), t)] + E[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]. $)
把期望积分显式写出，这两式具有形式
#eqn("9.4", $ (dif bold(m))/(dif t) = integral bold(f)(bold(x), t) p(bold(x), t) dif bold(x), $)
#eqn("9.5", $ (dif bold(P))/(dif t) = integral bold(f)(bold(x), t)(bold(x) - bold(m))^T p dif bold(x) + integral (bold(x) - bold(m)) bold(f)^T (bold(x), t) p dif bold(x) + integral bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) p dif bold(x). $)
由于 $p(bold(x), t)$ 是 FPK 方程 (5.11) 的解，这些方程通常在实践中无法求解。不过，通过用高斯近似
#eqn("9.6", $ p(bold(x), t) approx cal(N)(bold(x) | bold(m)(t), bold(P)(t)) $)
替换 FPK 解，可得到一类非常有用的近似，其中 $bold(m)(t)$、$bold(P)(t)$ 分别是状态的均值与协方差。该近似称为高斯假定密度近似（Kushner，1967；Särkkä 和 Sarmavuori，2013），因为我们是在假定状态分布确实为高斯的条件下进行计算。它也与 SDE 的高斯过程近似相关（Archambeau 和 Opper，2011；Ala-Luhtala 等，2015）。该近似方法（按 Särkkä 和 Sarmavuori，2013 的表述）可写成如下算法。

#algo("9.1", "高斯假定密度近似 I", [
从初始条件 $bold(m)(t_0) = E[bold(x)(t_0)]$、$bold(P)(t_0) = "Cov"[bold(x)(t_0)]$ 积分如下微分方程到目标时刻 $t$，即可得到 SDE (9.1) 的高斯过程近似：
#eqx[$(dif bold(m))/(dif t) = integral bold(f)(bold(x), t) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x),$]
#eqx[$(dif bold(P))/(dif t) = integral bold(f)(bold(x), t)(bold(x) - bold(m))^T cal(N) dif bold(x) + integral (bold(x) - bold(m)) bold(f)^T (bold(x), t) cal(N) dif bold(x) + integral bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) cal(N) dif bold(x).$]
])

若把高斯期望记为
#eqn("9.8", $ E_N [bold(g)(bold(x))] = integral bold(g)(bold(x)) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x), $)
则方程也可写成
#eqn("9.9", $ (dif bold(m))/(dif t) = E_N [bold(f)(bold(x), t)], quad (dif bold(P))/(dif t) = E_N [(bold(x) - bold(m)) bold(f)^T (bold(x), t)] + E_N [bold(f)(bold(x), t)(bold(x) - bold(m))^T] + E_N [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]. $)
若函数 $bold(x) |-> bold(f)(bold(x), t)$ 可微，协方差微分方程可利用如下著名的高斯随机变量性质（亦称 Stein 引理）简化。

#defblock("定理 9.2", [$bold(f)(bold(x), t)$ 关于 $bold(x)$ 可微，且 $bold(x) tilde cal(N)(bold(m), bold(P))$。则如下恒等式成立（参见例如 Papoulis，1984；Särkkä 和 Sarmavuori，2013）：
#eqx[$integral bold(f)(bold(x), t)(bold(x) - bold(m))^T cal(N)(bold(x) | bold(m), bold(P)) dif bold(x) = (integral bold(F)_x (bold(x), t) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x)) bold(P),$]
其中 $bold(F)_x (bold(x), t)$ 是 $bold(f)(bold(x), t)$ 关于 $bold(x)$ 的雅可比矩阵。])

利用该定理，均值与协方差方程 (9.9) 可等价地写为：

#algo("9.3", "高斯假定密度近似 II", [
从 $bold(m)(t_0) = E[bold(x)(t_0)]$、$bold(P)(t_0) = "Cov"[bold(x)(t_0)]$ 积分如下微分方程到目标时刻 $t$，得到 SDE (9.1) 的高斯过程近似：
#eqx[$(dif bold(m))/(dif t) = E_N [bold(f)(bold(x), t)], quad (dif bold(P))/(dif t) = bold(P) E_N [bold(F)_x (bold(x), t)^T] + E_N [bold(F)_x (bold(x), t)] bold(P) + E_N [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)],$]
其中 $E_N$ 表示关于 $bold(x) tilde cal(N)(bold(m), bold(P))$ 的期望。
])

本节近似在形式上等价于所谓的统计线性化近似（Gelb，1974；Socha，2008），也与 Archambeau 和 Opper（2011）的变分近似密切相关。

虽然上述算法提供了 SDE 的一般高斯假定密度近似框架，但要实现这些方法，需要计算如下 $n$ 维高斯积分：
#eqn("9.12", $ E_N [bold(g)(bold(x), t)] = integral bold(g)(bold(x), t) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x). $)
滤波理论中非常经典的做法（Jazwinski，1970；Maybeck，1982a）是在均值 $bold(m)$ 附近把漂移 $bold(f)(bold(x), t)$ 泰勒线性化：
#eqn("9.13", $ bold(f)(bold(x), t) approx bold(f)(bold(m), t) + bold(F)_x (bold(m), t)(bold(x) - bold(m)), $)
并把扩散部分期望近似为
#eqn("9.14", $ bold(L)(bold(x), t) approx bold(L)(bold(m), t). $)
这引出如下近似，常用在扩展卡尔曼滤波（EKF）中。

#algo("9.4", "SDE 的线性化近似", [
从 $bold(m)(t_0) = E[bold(x)(t_0)]$、$bold(P)(t_0) = "Cov"[bold(x)(t_0)]$ 积分如下方程到目标时刻 $t$：
#eqx[$(dif bold(m))/(dif t) = bold(f)(bold(m), t), quad (dif bold(P))/(dif t) = bold(P) bold(F)_x^T (bold(m), t) + bold(F)_x (bold(m), t) bold(P) + bold(L)(bold(m), t) bold(Q) bold(L)^T (bold(m), t).$]
])

另一类一般近似是 Gauss–Hermite 求积型近似，其中积分近似为加权和
#eqn("9.16", $ integral bold(f)(bold(x), t) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x) approx sum_i W^((i)) bold(f)(bold(x)^((i)), t), $)
其中 $bold(x)^((i))$ 与 $W^((i))$ 是 sigma 点（横坐标）及其伴随权重，由特定于方法的确定性规则选取。这类规则如今常用于滤波理论（参见 Särkkä 和 Sarmavuori，2013；Särkkä，2013）。在 $n$ 维 Gauss–Hermite 积分、无迹变换与 cubature 积分中，sigma 点选取如下：
#eqn("9.17", $ bold(x)^((i)) = bold(m) + sqrt(bold(P)) bold(xi)_(i), $)
其中矩阵平方根定义为 $bold(P) = sqrt(bold(P)) sqrt(bold(P))^T$（通常为 Cholesky 分解），点 $bold(xi)_(i)$ 与权重 $W^((i))$ 如下选取：
- *Gauss–Hermite 积分*：这种基于乘积规则的方法使用一组 $m^n$ 个向量 $bold(xi)_(i)$，由 $m$ 阶埃尔米特多项式的零点笛卡尔积构成；权重 $W^((i))$ 为相应一维 Gauss–Hermite 积分权重的乘积（详见 Ito 和 Xiong，2000；Wu 等，2006）。
- *无迹变换*：使用零向量（原点）及 $2n$ 个单位坐标向量 $bold(e)_i$ 如下（也可略微推广）：
  #eqn("9.18", $ bold(xi)_0 = bold(0), quad bold(xi)_i = sqrt(lambda + n) bold(e)_i, quad bold(xi)_(n+i) = -sqrt(lambda + n) bold(e)_i, $)
  权重定义为
  #eqn("9.19", $ W^((0)) = lambda/(n + lambda), quad W^((i)) = 1/(2(n + lambda)), quad i = 1, 2, dots.c, 2n, $)
  其中 $lambda$ 与参数是方法的参数，$n$ 是 $bold(x)$ 的维数（参见例如 Julier 等，1995；Wan 和 van der Merwe，2001；Julier 和 Uhlmann，2004；Särkkä，2013）。该规则是可构造到任意阶的更一般对称积分规则的特例（McNamee 和 Stenger，1967）。
- *Cubature 方法*：这种球面三阶方法只使用 $2n$ 个向量：
  #eqn("9.20", $ bold(xi)_i = sqrt(n) bold(e)_i, quad bold(xi)_(n+i) = -sqrt(n) bold(e)_i, quad i = 1, 2, dots.c, n, $)
  权重为 $W^((i)) = 1\/(2n)$（$i = 1, 2, dots.c, 2n$）。该规则实际上是前一规则的特例，但在滤波理论中很有用（Arasaratnam 和 Haykin，2009；Arasaratnam 等，2010；Särkkä 和 Solin，2012；Särkkä，2013）。

Sigma 点方法引出均值和协方差微分方程的如下近似。

#algo("9.5", "SDE 的 sigma 点近似", [
从 $bold(m)(t_0) = E[bold(x)(t_0)]$、$bold(P)(t_0) = "Cov"[bold(x)(t_0)]$ 积分如下方程到目标时刻 $t$：
#eqx[$(dif bold(m))/(dif t) = sum_i W^((i)) bold(f)(bold(m) + sqrt(bold(P)) bold(xi)_i, t),$]
#eqx[$(dif bold(P))/(dif t) = sum_i W^((i)) bold(f)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) bold(xi)_i^T sqrt(bold(P))^T + sum_i W^((i)) sqrt(bold(P)) bold(xi)_i bold(f)^T (bold(m) + sqrt(bold(P)) bold(xi)_i, t) + sum_i W^((i)) bold(L)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) bold(Q) bold(L)^T (bold(m) + sqrt(bold(P)) bold(xi)_i, t).$]
])

选定高斯积分近似后，所得常微分方程的解可用例如四阶龙格–库塔法或类似数值 ODE 方法计算。也可以用滤波理论中的各种其他方法近似这些积分（参见例如 Jazwinski，1970；Wu 等，2006；Särkkä 和 Sarmavuori，2013）。

#example("9.6", "线性化与 Gauss–Hermite 近似", [
Beneš SDE
#eqn("9.22", $ dif x = tanh(x) dif t + dif beta, quad x(0) = x_0, $)
（其中 $beta(t)$ 是标准布朗运动，例 7.10 已考虑过）的线性化近似与 sigma 点近似如下：
- 线性化近似为
  #eqn("9.23", $ (dif m)/(dif t) = tanh(m), quad (dif P)/(dif t) = 2(1 - tanh^2 (m)) P + 1. $)
- 一般 sigma 点近似为
  #eqn("9.24", $ (dif m)/(dif t) = sum_i W^((i)) tanh(m + sqrt(P) xi_i), quad (dif P)/(dif t) = 1 + 2 sum_i W^((i)) sqrt(P) xi_i tanh(m + sqrt(P) xi_i). $)
这些近似与精确解的比较见图 9.1。图中把近似与精确密度以及与精确密度矩匹配得到的精确高斯拟合比较。起点为 $x(0) = 1\/2$，在时刻 $t = 5$ 计算解。Sigma 点方法为 10 点 Gauss–Hermite 求积近似。由图可见，sigma 点方法比线性化近似更准确地匹配矩匹配高斯；但显然高斯近似对真实多峰分布近似得很差。
])

#fig("9.1", [例 9.6 中高斯近似与精确密度及精确高斯拟合的比较。], width: 78%)

#example("9.7", "非线性三角 SDE 的高斯近似", [
考虑例 8.6 已讨论的非线性伊藤 SDE 模型：
#eqn("9.25", $ dif x = -1/10^2 sin(x) cos^3 (x) dif t + 1/10 cos^2 (x) dif beta, quad x(0) = x_0, $)
其中 $beta(t)$ 是标准布朗运动。该 SDE 有解 $x(t) = arctan(1\/10 beta(t) + tan(x_0))$。本例取 $x_0 = 1$，目标是用精确解的高斯近似 $p(x(t)) approx cal(N)(x(t) | m(t), P(t))$ 来刻画 $t = 10$ 时的解。模型中漂移 $f(x) = -(1\/10)^2 sin(x) cos^3 (x)$，扩散系数 $L(x) = 1\/10 cos^2 (x)$。应用 cubature 积分 sigma 点格式（$xi = plus.minus 1$，$W^((i)) = 1\/2$，$i = 1, 2$），得到均值与协方差微分方程
#eqn("9.26", $ (dif m)/(dif t) = 1/2 f(m - sqrt(P)) + 1/2 f(m + sqrt(P)), $)
#eqn("9.27", $ (dif P)/(dif t) = sqrt(P) f(m - sqrt(P)) - sqrt(P) f(m + sqrt(P)) + 1/2 [L(m - sqrt(P))]^2 + 1/2 [L(m + sqrt(P))]^2, $)
其中 $m(0) = x_0$、$P(0) = 0$。用四阶龙格–库塔格式、步长 $Delta t = 2^(-6)$ 求解 $m(10)$、$P(10)$。图 9.2 展示 $x(10)$ 的精确解，实线为对其矩匹配的高斯拟合；基于 ODE 的近似解 $cal(N)(x(10) | m(10), P(10))$ 用虚线表示，与高斯拟合吻合良好。
])

#fig("9.2", [例 9.7 中非线性 SDE 的 sigma 点高斯近似示例。色块为 $t = 10$ 的精确解，实线为对其的高斯拟合，虚线为近似结果。], width: 78%)

值得注意的是，本节讨论的所有高斯假定密度近似（包括线性化与 sigma 点方法，算法 9.1–9.5）也给出了转移密度的高斯近似。

#algo("9.8", "高斯假定密度转移密度近似", [
对 $t > s$ 的转移密度 $p(bold(x)(t) | bold(x)(s))$，可在算法 9.1–9.5 中任一个里取初始条件 $bold(m)(s) = bold(x)(s)$、$bold(P)(s) = bold(0)$ 并在时刻 $t$ 求解方程，从而构造高斯假定密度近似。若所得均值与协方差分别记为 $bold(m)(t | s)$、$bold(P)(t | s)$，则转移密度近似为
#eqx[$p(bold(x)(t) | bold(x)(s)) approx cal(N)(bold(x)(t) | bold(m)(t | s), bold(P)(t | s)).$]
])

由于所有高斯假定密度近似都给出转移密度的局部近似，它们也可用作 SDE 仿真方法。基本思想是固定小步长 $Delta t$，依次使用转移密度近似仿真跨越 $Delta t$ 区间的转移。这可写成如下算法。

#algo("9.9", "用高斯假定密度近似仿真 SDE", [
在区间 $[t_0, t]$ 上基于高斯假定密度近似的 SDE 解数值仿真可如下进行：
+ 把区间分为 $M$ 个长度为 $Delta t$ 的子区间（必要时长度也可变化）。
+ 从 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$ 出发，依次在 $M$ 个子区间 $k$ 上从近似转移密度抽取：
  #eqx[$hat(bold(x))(t_(k+1)) tilde cal(N)(bold(m)(t_(k+1) | t_k), bold(P)(t_(k+1) | t_k)),$]
  其中右端的转移密度近似以 $hat(bold(x))(t_k)$ 为起点按算法 9.8 计算。
])

算法 9.9 的性质是：与例如欧拉–丸山方法不同，它对线性系统是精确的。其收敛性质尚待研究，但预期与 Ozaki（1992，1993）以及 Shoji 和 Ozaki（1998）的方法类似。例 9.14 给出了基于高斯假定密度近似的仿真方法与局部线性化的数值比较。

高斯假定密度近似可通过考虑 SDE 在指数密度流形上的投影推广到指数分布族（Brigo 等，1999）。线性化近似也可沿标称轨迹而非近似均值轨迹构造（Maybeck，1982a）；另一种可能是使用标称轨迹方法的 sigma 点版本（García-Fernández 等，2015，2017）。

== 线性化离散化

用高斯分布近似 SDE 解的一种方式是：先用伊藤–泰勒级数展开或随机龙格–库塔方法等构造 SDE 的离散时间近似，再用高斯假定密度近似处理它。即若原 SDE 为
#eqn("9.30", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), $)
则构造近似
#eqn("9.31", $ bold(x)(t_(k+1)) = bold(f)_(Delta t, k)(bold(x)(t_k), bold(e)_k), $)
其中 $bold(f)_(Delta t, k)$ 由离散化方法定义，$bold(e)_k$ 是与离散化相关的噪声过程。然后依次跨越 $t_1, t_2, dots.c$，总是假定前一状态 $bold(x)(t_k)$ 为高斯（具有为其算出的均值与协方差），计算下一状态 $bold(x)(t_(k+1))$ 的均值与协方差。

由于假定高斯性，对 $k = 1, 2, dots.c$ 递推计算的积分为
#eqn("9.32", $ bold(m)_(k+1) = integral.double bold(f)_(Delta t, k)(bold(x)(t_k), bold(e)_k) cal(N)(bold(x)(t_k) | bold(m)_k, bold(P)_k) p(bold(e)_k) dif bold(x)(t_k) dif bold(e)_k, $)
#eqn("9.33", $ bold(P)_(k+1) = integral.double (bold(f)_(Delta t, k)(bold(x)(t_k), bold(e)_k) - bold(m)_(k+1))(bold(f)_(Delta t, k)(bold(x)(t_k), bold(e)_k) - bold(m)_(k+1))^T cal(N)(bold(x)(t_k) | bold(m)_k, bold(P)_k) p(bold(e)_k) dif bold(x)(t_k) dif bold(e)_k. $)
若噪声 $bold(e)_k$ 也是高斯的，则 $(bold(x)(t_k), bold(e)_k)$ 的联合分布是高斯的，可使用上节概述的数值积分方法，因为积分具有高斯形式 (9.12)。由于 $bold(e)_k$ 与 $bold(x)(t_k)$ 独立，通常还可闭式积掉噪声。

#example("9.10", "近似伊藤–泰勒方法", [
在算法 8.4 的伊藤–泰勒方法中，
#eqn("9.34", $ bold(f)_(Delta t, k)(bold(x)(t_k), bold(e)_k) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L) bold(beta)_k + bold(a)_k (hat(bold(x))(t_k)) (Delta t^2)/2 + sum_j bold(b)_(k, j)(hat(bold(x))(t_k)) bold(xi)_k, $)
其中 $bold(a)_k$、$bold(b)_(k, j)$ 由式 (8.48) 给出，$bold(beta)_k$、$bold(xi)_k$ 按式 (8.46) 联合高斯。若令 $bold(e)_k = (bold(beta)_k, bold(xi)_k)$，则均值与协方差递推可写成形式 (9.33)，其中积分可用例如上节讨论的 cubature 型近似计算。
])

上述近似已在滤波语境中使用，例如 Särkkä 和 Solin（2012），作者还将其与上节所述近似进行了比较。

== Ozaki 与 Shoji 的局部线性化方法

Ozaki（1992，1993）以及 Shoji 和 Ozaki（1998）的局部线性化方法（另见 Rao，1999；Iacus，2008）可看作线性化方法的实例，其中线性化以特定方式选取。Ozaki（1993）方法的基本思想如下。目标是近似如下标量 SDE 的解：
#eqn("9.35", $ dif x = f(x) dif t + dif beta. $)
思路是在区间 $[t, t + Delta t]$ 上、以 $x(t)$ 为条件，把解近似为线性 SDE
#eqn("9.36", $ dif x = F x dif t + dif beta. $)
这样做的原因是线性方程的离散化可直接由式 (6.24)、(6.25) 给出：
#eqn("9.37", $ A(Delta t) = exp(F Delta t), quad Sigma(Delta t) = integral_0^(Delta t) exp(2 F(tau - Delta t)) q dif tau = q/(2 F) [exp(2 F Delta t) - 1], $)
从而得到高斯近似
#eqn("9.38", $ p(x(t + Delta t) | x(t)) approx cal(N)(x(t + Delta t) | A(Delta t) x(t), Sigma(Delta t)). $)
为推导该方法，考虑无噪声方程
#eqn("9.39", $ (dif theta(t))/(dif t) = f(theta), quad theta(t) = x(t). $)
求导一次得
#eqn("9.40", $ (dif^2 theta)/(dif t^2) = f'(theta) (dif theta)/(dif t), $)
其中 $f'$ 是 $f$ 的导数。现在假定该导数保持常值 $f'(x(t))$，则解微分方程 (9.40) 得
#eqn("9.41", $ (dif theta)/(dif t)(t + Delta t) = exp(f'(x(t)) Delta t) (dif theta)/(dif t)(t) = exp(f'(x(t)) Delta t) f(x(t)). $)
从 0 到 $Delta t$ 积分得
#eqn("9.42", $ theta(t + Delta t) = x(t) + 1/(f'(x(t))) [exp(f'(x(t)) Delta t) - 1] f(x(t)) = (1 + (f(x(t)))/(x(t) f'(x(t))) [exp(f'(x(t)) Delta t) - 1]) x(t). $)
最后希望确定 $F$，使 $exp(F Delta t)$ 与前式中 $x(t)$ 的系数匹配，即
#eqn("9.43", $ exp(F Delta t) = 1 + (f(x(t)))/(x(t) f'(x(t))) [exp(f'(x(t)) Delta t) - 1], $)
从而
#eqn("9.44", $ F = 1/(Delta t) log(1 + (f(x(t)))/(x(t) f'(x(t))) [exp(f'(x(t)) Delta t) - 1]). $)
该方法可推广到多维 SDE，但会更复杂且用处减小。标量情形下得到如下算法。

#algo("9.11", "Ozaki 局部线性化", [
给定标量 SDE
#eqx[$dif x = f(x) dif t + dif beta,$]
在区间 $[t, t + Delta t]$ 上用线性时不变 SDE
#eqx[$dif x = F x dif t + dif beta$]
近似其解，其中
#eqx[$F = 1/(Delta t) log(1 + (f(x(t)))/(x(t) f'(x(t))) [exp(f'(x(t)) Delta t) - 1]).$]
])

Shoji 和 Ozaki（1998）的方法是对 Ozaki（1992，1993）局部线性化方法的修改，更容易推广到多维情形。目标是如下标量 SDE 的解：
#eqn("9.48", $ dif x = f(x, t) dif t + dif beta $)
用线性 SDE
#eqn("9.49", $ dif x = G x dif t + a t dif t + b dif t + dif beta $)
近似。回忆对 $f$ 应用伊藤公式得
#eqn("9.50", $ dif f(x, t) = ((partial f(x, t))/(partial t) + q/2 (partial^2 f(x, t))/(partial x^2)) dif t + (partial f(x, t))/(partial x) dif x. $)
现在假定 $partial f \/ partial x$、$partial^2 f \/ partial x^2$ 与 $partial f \/ partial t$ 为常数，则在区间 $[t, u]$ 上有
#eqn("9.51", $ f(x(u), u) - f(x(t), t) = ((partial f(x, t))/(partial t) + q/2 (partial^2 f(x, t))/(partial x^2))(u - t) + (partial f(x, t))/(partial x)(x(u) - x(t)). $)
于是得到近似
#eqn("9.52", $ f(x(u), u) = G(t) x(u) + a(t) u + b(t), $)
其中
#eqn("9.53", $ G(t) = (partial f(x, t))/(partial x), quad a(t) = (partial f(x, t))/(partial t) + q/2 (partial^2 f(x, t))/(partial x^2), quad b(t) = f(x(t), t) - (partial f(x, t))/(partial x) x(t) - ((partial f(x, t))/(partial t) + q/2 (partial^2 f(x, t))/(partial x^2)) t. $)
由此可选取近似系数。算法形式如下。

#algo("9.12", "Shoji 和 Ozaki 的局部线性化", [
给定标量 SDE
#eqx[$dif x = f(x, t) dif t + dif beta,$]
在 $[t, t + Delta t]$ 上把它近似为线性 SDE
#eqx[$dif x = G x dif t + a t dif t + b dif t + dif beta,$]
其中
#eqx[$G = (partial f(x(t), t))/(partial x), quad a = (partial f(x(t), t))/(partial t) + q/2 (partial^2 f(x(t), t))/(partial x^2),$]
#eqx[$b = f(x(t), t) - (partial f(x(t), t))/(partial x) x(t) - ((partial f(x(t), t))/(partial t) + q/2 (partial^2 f(x(t), t))/(partial x^2)) t.$]
])

由于线性化系数中出现 $x(t)$，局部线性化方法不像高斯假定密度近似那样适合构造 SDE 的高斯（过程）近似。不过它们最初是为 SDE 的数值仿真以及参数估计中的一步近似而发展的。用局部线性化进行数值仿真可类似算法 9.9：在长度为 $Delta t$ 的每个小子区间上，从局部线性化近似而非真实转移密度抽取。算法形式如下。

#algo("9.13", "用局部线性化仿真 SDE", [
局部线性化方法可如下用于仿真 SDE 轨迹：
+ 把仿真区间 $[t_0, t]$ 分为 $M$ 个长度为 $Delta t$ 的子区间。
+ 在每个子区间上，依次从局部线性化近似对应的线性 SDE 中抽取新样本。
])

下例给出局部线性化方法与第 9.1 节高斯假定密度近似方法的比较。

#example("9.14", "局部线性化与高斯近似比较", [
考虑 Beneš SDE
#eqn("9.57", $ dif x = tanh(x) dif t + dif beta, quad x(0) = x_0. $)
算法 9.11 中的第一种局部线性化给出：
#eqn("9.58", $ dif x = F x dif t + dif beta, $)
其中
#eqn("9.59", $ F = 1/(Delta t) log(1 + (tanh(x_0))/(x_0 [1 - tanh^2 (x_0)]) [exp([1 - tanh^2 (x_0)] Delta t) - 1]). $)
第二种线性化的系数为
#eqn("9.60", $ G = 1 - tanh^2 (x_0), quad a = q tanh(x_0)(tanh^2 (x_0) - 1), quad b = tanh(x_0) - x_0(tanh^2 (x_0) - 1). $)
同时回忆相应的（经典）线性化与 sigma 点近似由式 (9.23)、(9.24) 给出，初始条件 $m(0) = x_0$、$P(0) = 0$。

图 9.3 给出了局部线性化方法、sigma 点仿真方法（参见例 9.6）以及强 1.5 阶伊藤–泰勒方法的仿真结果。为检验方法差异，取初值 $x(0) = 1\/2$、在时刻 $t = 5$ 计算仿真结果直方图，且每种方法使用较大步长 $Delta t = 1$。Sigma 点方法是 10 点 Gauss–Hermite 方法。由图可见，此时 sigma 点方法产生的直方图比局部线性化方法更准确。
])

#fig("9.3", [例 9.14 中局部线性化方法、基于 Gauss–Hermite 的仿真方法与强 1.5 阶伊藤–泰勒方法的 SDE 数值仿真比较。实线密度为真值参考。], width: 88%)

== 矩方程的泰勒级数展开

在区间 $[t, t + Delta t]$ 上近似 SDE 矩的一种方法，是对函数（Kessler，1997；Aït-Sahalia，2002，2008）
#eqn("9.61", $ t |-> E[phi(bold(x)(t + Delta t)) | bold(x)(t)] $)
作泰勒级数展开。以 $t = 0$ 为中心的泰勒级数展开为
#eqn("9.62", $ E[phi(bold(x)(t + Delta t))] = sum_(k=0)^oo 1/(k!) (dif^k E[phi(bold(x)(t))])/(dif t^k) Delta t^k, $)
为此需要 $E[phi(bold(x)(t))]$ 的时间导数。幸运的是，这类期望的时间导数由式 (5.13) 给出：
#eqn("9.63", $ (dif E[phi(bold(x)(t))])/(dif t) = E[cal(A) phi(bold(x)(t))], $)
其中 $cal(A)$ 是扩散的生成元。再对 $cal(A) phi$ 的时间导数应用式 (9.63)，得 $d E[cal(A) phi] \/ dif t = E[cal(A)^2 phi]$，并利用左边 $E[cal(A) phi] = dif E[phi] \/ dif t$，得
#eqn("9.65", $ (dif^2 E[phi(bold(x)(t))])/(dif t^2) = E[cal(A)^2 phi(bold(x)(t))]. $)
继续对 $cal(A)^2 phi$、$cal(A)^3 phi$、dots.c 应用，得一般公式
#eqn("9.66", $ (dif^n E[phi(bold(x)(t))])/(dif t^n) = E[cal(A)^n phi(bold(x)(t))]. $)
据此可构造 $E[phi]$ 的泰勒级数展开：
#eqn("9.67", $ E[phi(bold(x)(t + Delta t))] = sum_(k=0)^oo 1/(k!) E[cal(A)^k phi(bold(x)(t))] Delta t^k. $)
若以 $bold(x)(t)$ 为条件，级数中的期望消失，得到如下算法。

#algo("9.15", "矩的泰勒级数展开", [
给定 SDE
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta),$]
函数 $phi(bold(x))$ 在区间 $[t, t + Delta t]$ 上的条件期望可通过截断泰勒级数展开近似：
#eqx[$E[phi(bold(x)(t + Delta t)) | bold(x)(t)] approx sum_(k=0)^oo 1/(k!) cal(A)^k phi(bold(x)(t)) Delta t^k,$]
其中 $cal(A)$ 是定义 5.2 中的扩散生成元。
])

泰勒级数近似可按第 9.2 节相同方式构造高斯近似。泰勒级数给出均值与协方差的渐近精确表达式，因此可替代式 (9.33) 中基于离散化的近似。这类方法已由例如 Kessler（1997）、Rao（1999）与 Iacus（2008）提出。

下例说明矩的计算，其中级数展开是有限的，因而可从泰勒级数精确计算矩。

#example("9.16", "Beneš SDE 的矩", [
设 $dif x = tanh(x) dif t + dif beta$，其中 $beta(t)$ 是标准布朗运动。此时 $cal(A) = tanh(x) partial\/(partial x) + 1\/2 partial^2\/(partial x^2)$。将其用于 $phi(x) = x$，得
#eqn("9.72", $ cal(A)^0 phi(x) = x, quad cal(A)^1 phi(x) = tanh(x), quad cal(A)^n phi(x) = 0 quad (n >= 2); $)
用于 $phi(x) = x^2$：
#eqn("9.73", $ cal(A)^0 phi(x) = x^2, quad cal(A)^1 phi(x) = 2 x tanh(x) + 1, quad cal(A)^2 phi(x) = 2, quad cal(A)^n phi(x) = 0 quad (n >= 3); $)
用于 $phi(x) = x^3$：
#eqn("9.74", $ cal(A)^0 phi = x^3, quad cal(A)^1 phi = 3 x + 3 x^2 tanh(x), quad cal(A)^2 phi = 6 x + 6 tanh(x), quad cal(A)^3 phi = 6 tanh(x), quad cal(A)^n phi = 0 (n >= 4). $)
于是该 SDE 在区间 $[t, t + Delta t]$ 上、以 $x(t)$ 为条件的前三阶非中心矩的泰勒展开为
#eqn("9.75", $ E[x(t + Delta t) | x(t)] &= x(t) + tanh(x(t)) Delta t, \
E[x^2 (t + Delta t) | x(t)] &= x^2 (t) + 2 x(t) tanh(x(t)) Delta t + Delta t + Delta t^2, \
E[x^3 (t + Delta t) | x(t)] &= x^3 (t) + 3 x(t) Delta t + 3 x^2 (t) tanh(x(t)) Delta t + 3 x(t) Delta t^2 + 3 tanh(x(t)) Delta t^2 + tanh(x(t)) Delta t^3, $)
它们确实是精确的。若用前两阶矩构造如例 9.6 的高斯近似，就会恢复图 9.1 中的精确高斯拟合。不过，用更高阶矩构造非高斯密度近似还可改进该近似。

与第 9.1 节高斯假定密度近似及第 9.3 节局部线性化方法类似，泰勒级数展开隐含的局部转移密度近似也可用于构造 SDE 仿真方法（参见算法 9.9 与 9.13）。
])

== 转移密度的埃尔米特展开

只要 SDE 的转移密度接近正态分布，就可以用傅里叶–埃尔米特级数近似它。该思想由 Aït-Sahalia（2002，2008）提出，也可在 Rao（1999）和 Iacus（2008）中找到。

考虑如下 SDE：
#eqn("9.76", $ dif bold(x) = bold(f)(bold(x)) dif t + bold(L) dif bold(beta), $)
其中 $bold(beta)$ 是扩散矩阵为 $bold(Q)$ 的布朗运动向量，还需假设 $bold(L) bold(Q) bold(L)^T$ 可逆。Aït-Sahalia（2002，2008）的文章假定方程已通过兰佩尔蒂变换化为单位扩散，但这里直接把方法用于具有非单位扩散的前述 SDE。

目标是构造转移密度 $p_x (bold(x)(t + Delta t) | bold(x)(t))$（$Delta t > 0$）的近似。定义“伪归一化”增量
#eqn("9.78", $ bold(z) = [(bold(L) bold(Q) bold(L)^T Delta t)^(1\/2)]^(-1) [bold(x)(t + Delta t) - bold(x)(t)], $)
它应相当接近 $cal(N)(bold(0), bold(I))$ 随机变量。若把给定 $bold(x)(t)$ 时 $bold(z)$ 的概率密度记为 $q(bold(z) | bold(x)(t))$，则原过程的转移密度可改写为
#eqn("9.79", $ p(bold(x)(t + Delta t) | bold(x)(t)) = abs(bold(L) bold(Q) bold(L)^T Delta t)^(-1\/2) q([bold(L) bold(Q) bold(L)^T Delta t]^(-1\/2) [bold(x)(t + Delta t) - bold(x)(t)] | bold(x)(t)). $)
设 $H_alpha (bold(z))$ 为多指标 $alpha = (alpha_1, dots.c, alpha_n)$ 的多维概率论埃尔米特多项式：
#eqn("9.80", $ H_alpha (bold(z)) = H_(alpha_1)(z_1) H_(alpha_2)(z_2) dots.c H_(alpha_n)(z_n), $)
其中 $H_j$ 是单变量埃尔米特多项式：
#eqn("9.81", $ H_j (z) = (-1)^j exp(z^2\/2) (dif^j)/(dif z^j) exp(-z^2\/2). $)
于是 $q \/ N$ 的 $J$ 阶傅里叶–埃尔米特级数展开为
#eqn("9.82", $ (q(bold(z) | bold(x)(t)))/(cal(N)(bold(z) | bold(0), bold(I))) approx sum_(abs(alpha) <= J) (c_alpha)/(alpha!) H_alpha (bold(z)), $)
其中
#eqn("9.83", $ c_alpha = integral H_alpha (bold(z)) q(bold(z) | bold(x)(t)) dif bold(z) = E[H_alpha ([bold(L) bold(Q) bold(L)^T Delta t]^(-1\/2) [bold(x)(t + Delta t) - bold(x)(t)]) | bold(x)(t)]. $)
只要 $q(bold(z) | bold(x)(t))$ 的尾部足够“薄”，该级数收敛（数学细节见 Aït-Sahalia，2002，2008）。由式 (9.79) 可恢复转移密度近似：
#eqn("9.84", $ p(bold(x)(t + Delta t) | bold(x)(t)) approx (cal(N)(bold(z) | bold(0), bold(I)))/(abs(bold(L) bold(Q) bold(L)^T Delta t)^(1\/2)) sum_(abs(alpha) <= J) (c_alpha)/(alpha!) H_alpha (bold(z)). $)
为实现该方法，还需计算式 (9.83) 中的期望。Aït-Sahalia（2002，2008）建议使用第 9.4 节讨论的矩泰勒级数展开。适当选择泰勒级数与埃尔米特级数的阶数，可控制近似精度。所得展开是“闭式”的，因为可以制表展开，只需代入漂移的导数。对标量 SDE，三阶泰勒级数与六阶埃尔米特多项式的展开已在 Aït-Sahalia（2002）中制表。

算法如下。

#algo("9.17", "转移密度的埃尔米特展开", [
SDE $dif bold(x) = bold(f)(bold(x)) dif t + bold(L) dif bold(beta)$ 的转移密度埃尔米特展开近似可如下构造：
+ 使用第 9.4 节引入的截断矩泰勒级数展开计算式 (9.83) 中的系数 $c_alpha$。
+ 使用式 (9.84) 中的截断埃尔米特展开近似 SDE 的转移密度。
])

下例说明该展开。

#example("9.18", "Beneš SDE 的埃尔米特展开", [
使用 Aït-Sahalia（2002）中制表的系数，近似 Beneš SDE
#eqn("9.86", $ dif x = tanh(x) dif t + dif beta, quad x(0) = x_0 $)
的解。图 9.4 给出 $x_0 = 1\/2$ 时在 $t = 2$ 与 $t = 5$ 的近似。$t = 2$ 时近似仍相当准确，但 $t = 5$ 时已相当不准确。
])

#fig("9.4", [例 9.18 中 Beneš SDE 的埃尔米特展开近似：(a) $t = 2$；(b) $t = 5$。], width: 86%)

== FPK 方程的离散化

也可用偏微分方程（PDE）近似来获得 FPK PDE 或其转移密度的近似解。埃尔米特展开近似与高斯近似实际上都可看作这一类方法；这里考虑有限差分与基函数型（Galerkin）方法，它们可看作离散化 FPK 方程（即把它近似为有限维方程）的方法。PDE 方法的更多细节参见例如 Kreyszig（1993）以及 Brenner 和 Scott（2002）。

回忆 FPK 方程具有形式
#eqn("9.87", $ (partial p(bold(x), t))/(partial t) = cal(A)^* p(bold(x), t), $)
其中 $cal(A)^*$ 是式 (5.36) 定义的算子。事实证明可以把该方程近似为有限维系统，即一个易数值求解的齐次线性系统。关键问题是怎样得到该有限维系统，这里考察两种方法：有限差分与基函数近似。

练习 5.3 已看到可用有限差分近似该 PDE。为此需把状态空间离散为有限网格 ${bold(x)_i | i = 1, 2, dots.c, N}$，再用有限差分近似导数。图 7.3 中的参考结果也用了类似的有限差分近似。一维情形下，近似可取为
#eqn("9.88", $ (partial p(x, t))/(partial x) approx (p(x + h, t) - p(x - h, t))/(2h), quad (partial^2 p(x, t))/(partial x^2) approx (p(x + h, t) - 2p(x, t) + p(x - h, t))/(h^2), $)
多维情形类似。把网格点取值 $p(bold(x)_i, t)$ 收集为向量 $bold(p)(t)$ 后，这种近似对应 $bold(p)(t)$ 的某个矩阵乘法。于是整个 FPK 可改写为线性系统
#eqn("9.89", $ (dif bold(p))/(dif t) = bold(F)_"fd" (t) bold(p), $)
其中 $bold(F)_"fd" (t)$ 是算子 $cal(A)^*$ 的有限差分近似矩阵。有限差分近似的优点是矩阵 $bold(F)_"fd" (t)$ 往往非常稀疏，因此可用稀疏矩阵例程加速计算。

给定收集为向量 $bold(p)(t_0)$ 的初始条件网格取值 $p(bold(x)_i, t_0)$，该方程可解为
#eqn("9.90", $ bold(p)(t) = bold(Psi)_"fd" (t, t_0) bold(p)(t_0), $)
其中 $bold(Psi)_"fd"$ 是对应于 $bold(F)_"fd" (t)$ 的转移矩阵。时不变情形下简单有
#eqn("9.91", $ bold(p)(t) = exp((t - t_0) bold(F)_"fd") bold(p)(t_0). $)
然而实践中常用后向欧拉或龙格–库塔等做时间积分，因为计算转移矩阵或矩阵指数可能计算量很大甚至不可行。尤其矩阵指数往往变为稠密矩阵，即使 $bold(F)_"fd"$ 稀疏，这也会失去稀疏例程的加速。也可联合离散时间方向，得到全空时解的单一方程。

求解 FPK 的另一有用方法是固定一组基函数 ${phi_i (bold(x)) | i = 1, 2, dots.c}$，把 PDE 解近似为
#eqn("9.92", $ p(bold(x), t) approx sum_(i=1)^N p_i (t) phi_i (bold(x)), $)
其中系数 $p_i (t)$ 的时间演化待定——注意这些系数通常与有限差分近似中的不同，尽管有限差分近似是这类展开的特例。

事实证明，可用作用于系数的矩阵 $bold(F)_"bf" (t)$ 近似基函数 ${phi_i}$ 上的算子 $cal(A)^*$。算子 $cal(A)^* p$ 对应把展开 (9.92) 的系数与该矩阵相乘：
#eqn("9.93", $ cal(A)^* p approx bold(F)_"bf" (t) bold(p), $)
其中 $bold(p) = (p_1, p_2, dots.c)$ 是由级数展开系数构成的向量。由于基函数 $phi_i$ 与时间无关，还有对应关系
#eqn("9.94", $ (partial p)/(partial t) approx (dif bold(p))/(dif t). $)
因此可在基 ${phi_i}$ 上把 FPK PDE 表示为
#eqn("9.95", $ (dif bold(p))/(dif t) = bold(F)_"bf" (t) bold(p). $)
注意该方程与式 (9.89) 形式相同，可用矩阵指数（时不变情形）或对应于 $bold(F)_"bf" (t)$ 的转移矩阵把解表示为
#eqn("9.96", $ bold(p)(t) = bold(Psi)_"bf" (t, t_0) bold(p)(t_0), $)
其中 $bold(p)(t_0)$ 是 $p(bold(x), t_0)$ 的投影系数向量。

那么如何得到矩阵 $bold(F)_"bf" (t)$？令
#eqn("9.97", $ g(bold(x)) = sum_(i=1)^N g_i phi_i (bold(x)), quad f(bold(x)) = sum_(i=1)^N f_i phi_i (bold(x)), $)
并考虑变换 $g = cal(A)^* f$，即
#eqn("9.98", $ sum_(i=1)^N g_i phi_i (bold(x)) = sum_(i=1)^N f_i cal(A)^* phi_i (bold(x)). $)
假定已知 ${f_i}$ 而要确定 ${g_i}$，相应向量记为 $bold(f)$ 与 $bold(g)$。有几种确定所需矩阵的方法：
- *点配置法*：在状态空间选取 $N$ 个点 ${bold(x)_j}$，要求方程在每个点上成立：
  #eqn("9.99", $ sum_(i=1)^N g_i phi_i (bold(x)_1) = sum_(i=1)^N f_i cal(A)^* phi_i (bold(x)_1), quad dots.c, quad sum_(i=1)^N g_i phi_i (bold(x)_N) = sum_(i=1)^N f_i cal(A)^* phi_i (bold(x)_N). $)
  定义矩阵 $bold(Phi)$ 与 $bold(A)$ 使 $Phi_(i j) = phi_j (bold(x)_i)$、$A_(i j) = cal(A)^* phi_j (bold(x)_i)$，则方程成为 $bold(Phi) bold(g) = bold(A) bold(f)$，给出 $bold(g) = bold(Phi)^(-1) bold(A) bold(f)$，从而矩阵为 $bold(F)_"bf" (t) = bold(Phi)^(-1) bold(A)$。
- *Ritz–Galerkin 方法*：固定内积 $⟨ ⋅, ⋅ ⟩$ 并选取另一组 $N$ 个函数 ${psi_i}$。把式 (9.98) 分别与这些函数作内积，得
  #eqn("9.101", $ sum_(i=1)^N g_i ⟨ phi_i, psi_1 ⟩ = sum_(i=1)^N f_i ⟨ cal(A)^* phi_i, psi_1 ⟩, quad dots.c, quad sum_(i=1)^N g_i ⟨ phi_i, psi_N ⟩ = sum_(i=1)^N f_i ⟨ cal(A)^* phi_i, psi_N ⟩. $)
  定义 $Phi_(i j) = ⟨ phi_j, psi_i ⟩$、$A_(i j) = ⟨ cal(A)^* phi_j, psi_i ⟩$，同样得到 $bold(F)_"bf" (t) = bold(Phi)^(-1) bold(A)$。
- *其他基函数方法*：还可把若干其他方法看作 Ritz–Galerkin 的特例：
  + 非常常见的选择是取 $psi_i = phi_i$ 且基函数正交归一 $⟨ phi_i, phi_j ⟩ = delta_(i j)$。这类方法常称为谱方法，例如由正弦与余弦构成的标准傅里叶基。由于正交归一，$bold(F)_"bf" (t)$ 的元素直接为 $⟨ cal(A)^* phi_j, phi_i ⟩$。
  + 使用有限支撑的基函数或“单元”得到有限元方法（FEM），在工程应用中很流行。为允许更简单的（通常分片线性）基函数，需要对 $⟨ cal(A)^* phi_j, psi_i ⟩$ 分部积分，使 $phi_j$ 与 $psi_i$ 都只出现一阶导数，这会使方程稍复杂，详见 Brenner 和 Scott（2002）。FEM 的优点是适合稀疏矩阵例程，因为单元的有限支撑导致矩阵稀疏。
  + 点配置法对应在 $L^2$ 内积下取 $psi_i (bold(x)) = delta(bold(x) - bold(x)_i)$。

现在可给出如下通用算法。

#algo("9.19", "FPK 方程的离散化近似", [
如下是 FPK 方程离散化近似的一般算法，用于在给定 $p(bold(x), t_0)$ 时求解 $p(bold(x), t)$（$t > t_0$）：
+ 构造有限维向量 $bold(p)(t_0) = (p_1 (t_0), dots.c, p_N (t_0))$，使初始 $p(bold(x), t_0)$ 可近似表示为级数展开 $p(bold(x), t_0) approx sum_(i=1)^N p_i (t_0) phi_i (bold(x))$。基函数可取分片常数（如有限差分）、傅里叶基函数或前面讨论的其他 Galerkin / 有限元型基函数。
+ 使用上述投影或其他方法把算子近似到基上，构造离散化矩阵 $bold(F)(t)$。
+ 用后向欧拉、龙格–库塔，或在时不变系统（且非稀疏性不成问题）时计算矩阵指数，求解线性系统 $(dif bold(p))/(dif t) = bold(F)(t) bold(p)$，$bold(p)(t_0) = "给定"$ 到时刻 $t$。
+ 近似时刻 $t$ 的概率密度为 $p(bold(x), t) approx sum_(i=1)^N p_i (t) phi_i (bold(x))$。
])

若关心转移密度，初始系数 $bold(p)(t_0)$ 应选得近似狄拉克 delta 函数。下例给出使用正交归一基的 FPK 近似。

#example("9.20", "Beneš SDE 的离散化 FPK", [
考虑模型
#eqn("9.106", $ dif x = tanh(x) dif t + dif beta, $)
其 FPK 方程为
#eqn("9.107", $ (partial p(x, t))/(partial t) = -(partial)/(partial x)[tanh(x) p(x, t)] + 1/2 (partial^2 p(x, t))/(partial x^2). $)
选取基
#eqn("9.108", $ phi_i (x) = 1/sqrt(L) sin(omega_i (x + L)), $)
其中 $omega_i = i pi \/ (2L)$，它也是算子 $partial^2 \/ partial x^2$ 在 $x = -L$ 与 $x = L$ 处狄利克雷边界条件下的特征基。若定义 $⟨ f, g ⟩ = integral_(-L)^L f(x) g(x) dif x$，则 $⟨ phi_i, phi_j ⟩ = delta_(i j)$，矩阵元素为
#eqn("9.110", $ [bold(F)_"bf"]_(i j) &= integral_(-L)^L [-(partial)/(partial x)(tanh(x) phi_j (x)) + 1/2 (partial^2 phi_j (x))/(partial x^2)] phi_i (x) dif x \
&= integral_(-L)^L [(tanh^2 (x) - 1) phi_j (x) - tanh(x) (partial phi_j (x))/(partial x)] phi_i (x) dif x - 1/2 omega_i^2 delta_(i j) \
&= 1/L integral_(-L)^L [(tanh^2 (x) - 1) sin(omega_j (x + L)) - tanh(x) omega_j cos(omega_j (x + L))] sin(omega_i (x + L)) dif x - 1/2 omega_i^2 delta_(i j), $)
其中使用了 $⟨ partial^2 phi_j \/ partial x^2, phi_i ⟩ = -omega_i^2 delta_(i j)$，其余积分可用数值积分计算。取 20 项的级数展开近似如图 9.5 所示。离散化所得线性系统用矩阵指数求解。由图可见近似已非常接近精确密度；不过有一个缺点：近似在某些点会变为负值，因此直接把它解释为概率密度近似可能较困难。
])

#fig("9.5", [例 9.20 中 Beneš SDE 的 FPK 方程级数展开近似。], width: 78%)

== 仿真似然方法

仿真似然方法（Pedersen，1995；Brandt 和 Santa-Clara，2002；Iacus，2008）的基本思想是用简单仿真近似转移密度 $p(bold(x)(t) | bold(x)(t_0))$。首先把区间 $[t_0, t]$ 分为 $M$ 个长度 $(t - t_0)\/M$ 的步，然后在每个子区间上使用欧拉–丸山近似。与其在所有区间上运行欧拉–丸山，我们在第 $m = M - 1$ 步停止，然后计算欧拉–丸山诱导的转移密度近似在最后一个子区间上的期望。即把欧拉–丸山近似中的最后一步替换为欧拉近似隐含的转移密度。这一简单技巧使我们得到转移密度的连续近似，并可证明它收敛到真实密度（Pedersen，1995）。算法如下。

#algo("9.21", "仿真似然方法", [
仿真似然方法中的转移密度近似如下构造：
+ 把区间 $[t_0, t]$ 分为 $M$ 个长度 $Delta t$ 的子区间。
+ 运行欧拉–丸山 $M - 1$ 步，即到倒数第二步 $t_(M-1) = t - Delta t$。
+ 把上述仿真重复 $N$ 次，得到倒数第二步的样本 $hat(bold(x))^((n))(t_(M-1))$（$n = 1, dots.c, N$）。
+ 转移密度近似为
  #eqx[$p(bold(x)(t) | bold(x)(t_0)) approx 1/N sum_(n=1)^N cal(N)(bold(x)(t) | hat(bold(x))^((n))(t_(M-1)) + bold(f)(hat(bold(x))^((n))(t_(M-1)), t_(M-1)) Delta t, bold(L)(hat(bold(x))^((n))(t_(M-1)), t_(M-1)) bold(Q) bold(L)^T (hat(bold(x))^((n))(t_(M-1)), t_(M-1)) Delta t).$]
])

除了欧拉–丸山，也可使用第 8 章中其他允许闭式转移密度近似的 SDE 离散化方法。该方法也可看作核密度估计，可以用其他核替换基于转移密度的核，而近似仍收敛。

== 逐路径级数展开与 Wong–Zakai 定理

如第 7.2 节所述，固定时间区间 $[0, T]$ 时，标准布朗运动在该区间上具有形式如下的级数展开（参见例如 Luo，2006 与第 7.2 节）：
#eqn("9.112", $ beta(t) = sum_(n=1)^oo z_n integral_0^t phi_n (tau) dif tau, $)
其中 $z_n tilde cal(N)(0, 1)$（$n = 1, 2, dots.c$）是独立高斯随机变量，${phi_n (t)}$ 是一组适当的基函数。一种可能是取式 (7.29) 中对应于 Karhunen–Loève 展开的函数集。该级数展开可解释为标准布朗运动微分的如下表示：
#eqn("9.113", $ dif beta(t) = sum_(n=1)^oo z_n phi_n (t) dif t. $)
现在可考虑在标量 SDE
#eqn("9.114", $ dif x = f(x, t) dif t + L(x, t) dif beta $)
中，用前式和的有限 $N$ 项代替 $dif beta(t)$ 来近似。在 $N -> oo$ 的极限下，我们可能期望得到精确解。然而 Wong 和 Zakai（1965）证明，该近似实际上收敛到 Stratonovich SDE
#eqn("9.115", $ dif x = f(x, t) dif t + L(x, t) dif_tilde(beta). $)
即可以用如下方程近似前述 Stratonovich SDE：
#eqn("9.116", $ dif x = f(x, t) dif t + L(x, t) sum_(n=1)^N z_n phi_n (t) dif t, $)
它实际上只是常微分方程
#eqn("9.117", $ (dif x)/(dif t) = f(x, t) + L(x, t) sum_(n=1)^N z_n phi_n (t), $)
当 $N -> oo$ 时其解收敛到精确解。Itô SDE 的解可先转化为相应 Stratonovich 方程，再近似所得方程。

现在显然可以推广到多维情形。由于任何多维布朗运动都可表示为独立标准布朗运动的线性组合，可构造类似的多维近似。遗憾的是，多维情形下近似一般不收敛到 Stratonovich 解；存在使收敛成立的基函数（如 Haar 小波），但一般不保证收敛。无论如何，得到如下算法（参见 Lyons 等，2012，2014）。

#algo("9.22", "SDE 的逐路径级数展开", [
通过布朗运动的级数展开近似 Stratonovich SDE $dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif_tilde(bold(beta))$ 可如下构造：
+ 用如下级数展开近似布朗运动向量：
  #eqx[$bold(beta)(t) approx sqrt(bold(Q)) sum_(n=1)^N bold(z)_n integral_0^t phi_n (tau) dif tau,$]
  其中 $bold(z)_n tilde cal(N)(bold(0), bold(I))$ 是独立高斯随机变量。例如可取 $phi_n (t)$ 为式 (7.29) 中的傅里叶余弦基。
+ 相应的 SDE 近似由常微分方程
  #eqx[$(dif bold(x))/(dif t) = bold(f)(bold(x), t) + bold(L)(bold(x), t) sqrt(bold(Q)) sum_(n=1)^N bold(z)_n phi_n (t)$]
  给出。
])

不过，上述算法在 $N -> oo$ 时的收敛性需逐情形仔细研究（Lyons 等，2014）。还回忆在加性噪声情形下 Itô 与 Stratonovich SDE 等价，因此若近似收敛，则收敛到相应的 Itô SDE。

级数展开近似既可用于构造 SDE 解的参数近似，也可用于从 SDE 仿真轨迹。

另一类级数展开是所谓的维纳混沌展开（参见例如 Cameron 和 Martin，1947；Luo，2006）。假设确实能够对任意给定的可数无限多个值 ${z_1, z_2, dots.c}$ 求解方程 (9.120)，则可将解视为如下形式的函数（或泛函）：
#eqn("9.121", $ bold(x)(t) = bold(U)(t; z_1, z_2, dots.c). $)
维纳混沌展开就是右端的多元傅里叶–埃尔米特级数，即把布朗运动的一般泛函按高斯随机变量作多项式展开，因此该展开也称为多项式混沌。

#example("9.23", "Beneš SDE 的逐路径级数展开", [
Beneš SDE $dif x = tanh(x) dif t + dif beta$、$x(0) = x_0$（$x_0 = 1\/2$）在 $t = 5$ 时的级数展开近似如图 9.6 所示。级数展开采用式 (7.29) 中 $T = 5$ 的余弦级数，对应近似
#eqn("9.123", $ (dif x)/(dif t) = tanh(x) + sum_(n=1)^N z_n (2/T)^(1/2) cos(((2n - 1) pi)/(2 T) t), $)
其中 $z_n tilde cal(N)(0, 1)$。由图可见，取 $N = 10$ 个基函数时 SDE 的分布已被很好地近似，尽管轨迹本身比实际布朗路径光滑得多。
])

#fig("9.6", [子图 (a)、(b) 分别为例 9.23 中 Beneš SDE 取 $N = 10$ 与 $N = 100$ 项级数展开的概率密度近似；(c) 为相应的轨迹近似；(d) 展示了均值与标准差（STD）经验近似的误差，说明近似精度。], width: 90%)

== 习题

#exer("9.1", [SDE 的高斯近似：\
(a) 对式 (8.134) 的 SDE 在区间 $t in [0, 5]$ 上构造高斯假定密度近似并与精确解比较。在均匀网格上数值计算高斯积分。\
(b) 对式 (8.133) 构造高斯假定密度近似并与习题 8.1 得到的直方图数值比较。])

#exer("9.2", [为正弦扩散模型
#eqn("9.124", $ dif x = sin(x) dif t + dif beta, $)
推导类似例 9.16 的矩级数，其中 $beta(t)$ 是标准布朗运动，并与欧拉–丸山方法计算的矩比较。])

#exer("9.3", [对式 (9.124) 的模型推导局部线性化，并与基于 cubature 的 sigma 点近似数值比较。])

#exer("9.4", [对式 (9.124) 的模型用有限差分近似 FPK 方程：\
(a) 选取与例 9.20 相同的基，写出演化方程。\
(b) 数值求解并选取适当初始条件画出概率密度的演化，与欧拉–丸山方法比较。])

#exer("9.5", [用与例 9.23 相同的基对模型 (9.124) 实现逐路径级数近似。])
