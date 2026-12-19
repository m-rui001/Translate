#import "../template.typ": *

= 第 15 章　理论习题

这里的目的是应用本书所给的理论，从而更好地理解基本数值方法。

== 15.1 正文中给出的习题

这些习题主要位于各相关章节的末尾。

=== 15.1.1 有限差分

确定平流格式如下中心离散的精度阶：

#eqn("15.1")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $]

*解答：*

在 $x_0$ 处无穷可微的函数 $f(x)$ 的泰勒级数是幂级数：

$ f(x) = f(x_0) + (x - x_0) (partial f)/(partial x)|_(x=x_0) + 1/2 (x - x_0)^2 (partial^2 f)/(partial x^2)|_(x=x_0) + O[(x - x_0)^3]. $

令 $u(x_0, t_0) equiv u_j^n$，得到如下泰勒级数：

#eqn("15.2")[$ u_(j plus.minus 1)^n equiv u(x_0 plus.minus Delta x, t_0) = u(x_0, t_0) plus.minus Delta x (partial u)/(partial x)|_(x_0) + 1/2 (Delta x)^2 (partial^2 u)/(partial x^2)|_(x_0) plus.minus 1/6 (Delta x)^3 (partial^3 u)/(partial x^3)|_(x_0) + O[(Delta x)^4] $]

以及类似地

#eqn("15.3")[$
  u_j^(n plus.minus 1) equiv u(x_0, t_0 plus.minus Delta t) = u(x_0, t_0) plus.minus Delta t (partial u)/(partial t)|_(t_0) + 1/2 (Delta t)^2 (partial^2 u)/(partial t^2)|_(t_0) plus.minus 1/6 (Delta t)^3 (partial^3 u)/(partial t^3)|_(t_0) + O[(Delta t)^4].
$]

时间导数为

$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) = 1/(2 Delta t) [2 Delta t (partial u)/(partial t)|_(t_0) + 2/6 (Delta t)^3 (partial^3 u)/(partial t^3)|_(t_0) + O[(Delta t)^4]] = (partial u)/(partial t)|_(t_0) + O[(Delta t)^2], $

空间导数为

$ c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = c 1/(2 Delta x) [2 Delta x (partial u)/(partial x)|_(x_0) + 2/6 (Delta x)^3 (partial^3 u)/(partial x^3)|_(x_0) + O[(Delta x)^4]] = c ((partial u)/(partial x)|_(x_0) + O[(Delta x)^2]). $

将这两个表达式相加，就还原为离散平流方程：

$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = (partial u)/(partial t)|_(t_0) + c (partial u)/(partial x)|_(x_0) + O[(Delta x)^2, (Delta t)^2]. $

由解析解可知 $partial u \/ partial t + c partial u \/ partial x = 0$。因此，应用于平流方程的时间和空间均中心格式具有 $O[(Delta x)^2, (Delta t)^2]$ 的精度。

=== 15.1.2 稳定性分析

+ 考虑平流方程的蛙跃格式：
  #eqn("15.4")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $]
  利用
  #eqn("15.5")[$ u_j^n = lambda^n e^(i k j Delta x) u_0, $]
  证明放大因子为
  #eqn("15.6")[$ lambda = -i (c Delta t)/(Delta x) sin(k Delta x) plus.minus sqrt(1 - [(c Delta t)/(Delta x) sin(k Delta x)]^2). $]

+ 证明在上题中，当 $mu > 1$ 时，微分方程的其中一个解会“爆炸”，至少对某些波长如此。

*解答：*

把波解代入离散平流方程（15.4），得到如下表达式：

#eqn("15.7")[$ ((lambda - lambda^(-1))/(2 Delta t) + c (e^(i k Delta x) - e^(-i k Delta x))/(2 Delta x)) u_j^n = 0. $]

整理各项并寻找非平凡解 $u_j^n != 0$，可得

$ lambda^2 + 2 i c (Delta t)/(Delta x) sin(k Delta x) lambda - 1 = 0 arrow lambda = -i mu sin(k Delta x) plus.minus sqrt(1 - (mu sin(k Delta x))^2), $

其中 $mu equiv c Delta t \/ Delta x$ 是库朗数。

我们将计算 $lambda$ 的模；根据 $mu$ 的大小有两种情形：

若 $abs(mu) <= 1$，则 $abs(lambda)^2 = lambda lambda^* = (-i a plus.minus sqrt(1 - a^2)) dot (i a plus.minus sqrt(1 - a^2)) = 1$；

若 $abs(mu) > 1$，则 $lambda$ 为纯虚数。因此，

#eqn("15.8")[$ abs(lambda)^2 = 2 mu^2 sin^2(k Delta x) - 1 minus.plus 2 mu sin(k Delta x) sqrt((mu sin(k Delta x))^2 - 1). $]

在“最坏”情形 $k Delta x = pi \/ 2$ 下，$abs(lambda)^2 = 2 mu^2 - 1 minus.plus 2 mu sqrt(mu^2 - 1)$；由于 $abs(mu) > 1$，其中一个根大于 1，解将爆炸。

+ 在时间和空间上都用欧拉前向格式离散平流方程。证明当 $c > 0$（后向格式）时，解的振幅随时间增长（因而不稳定）；而当 $c < 0$（前向格式）时，振幅随时间减小，即解稳定。

*解答：*

在时间和空间上都用欧拉前向格式离散的平流方程为：

#eqn("15.9")[$ (u_j^(n+1) - u_j^n)/(Delta t) + c (u_(j+1)^n - u_j^n)/(Delta x) = 0. $]

把波解代入离散方程，得到

#eqn("15.10")[$ ((lambda - 1)/(Delta t) + c (e^(i k Delta x) - 1)/(Delta x)) u_j^n = 0. $]

整理各项，得到 $lambda$ 的表达式：

#eqn("15.11")[$ lambda = 1 - c (Delta t)/(Delta x) (e^(i k Delta x) - 1). $]

为分析格式的稳定性，计算 $lambda$ 的模平方：

$
  abs(lambda)^2 = [1 - c (Delta t)/(Delta x) (e^(i k Delta x) - 1)] dot [1 - c (Delta t)/(Delta x) (e^(-i k Delta x) - 1)] \
  = 1 - mu (e^(i k Delta x) - 1) - mu (e^(-i k Delta x) - 1) + mu^2 (1 + 1 - e^(i k Delta x) - e^(-i k Delta x)) \
  = 1 - mu [2 cos(k Delta x) - 2] + mu^2 [2 - 2 cos(k Delta x)] = 1 - [2 cos(k Delta x) - 2] (mu + mu^2) \
  = 1 + 4 sin^2((k Delta x)/2) (mu + mu^2) = abs(lambda)^2.
$

格式的稳定性部分取决于库朗数 $mu$ 的符号：

- 若 $mu > 0$，则 $abs(lambda)^2 > 1$，解不稳定；
- 若 $mu < 0$，则有两种不同情形。若 $mu >= -1$，解稳定；但若 $mu < -1$，格式变得不稳定。此时稳定性判据为
  #eqn("15.12")[$ -1 <= c (Delta t)/(Delta x) <= 0. $]

+ 对平流方程的如下离散格式进行稳定性分析：
  #eqn("15.13")[$ (u_j^(n+1) - 1/2 (u_(j+1)^n + u_(j-1)^n))/(Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $]

*解答：*

把波解代入离散平流方程，得到

#eqn("15.14")[$ [(lambda - 1/2 (e^(i k Delta x) + e^(-i k Delta x)))/(Delta t) + c (e^(i k Delta x) - e^(-i k Delta x))/(2 Delta x)] u_j^n = 0. $]

整理各项并寻找非平凡解 $u_j^n != 0$，可得

#eqn("15.15")[$ lambda = cos(k Delta x) - i (c Delta t)/(Delta x) sin(k Delta x). $]

=== 15.1.3 数值相速度的精度

推导数值相速度

#eqn("15.16")[$ C_D = 1/(k Delta t) arcsin[(c Delta t)/(Delta x) sin(k Delta x)]. $]

*解答：*

首先考虑在时间和空间上都用中心格式的平流方程：

#eqn("15.17")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) + c (u_(j+1)^n - u_(j-1)^n)/(2 Delta x) = 0. $]

把形如 $u_j^n = u_0 e^(i k (j Delta x - C_D n Delta t))$ 的波解代入式（15.17）。

采用以下关系：

$ u_j^(n+1) = u_0 e^(i k (j Delta x - C_D (n+1) Delta t)) = u_0 e^(-i k C_D Delta t) e^(i k (j Delta x - C_D n Delta t)) = e^(-i k C_D Delta t) u_j^n, $

$ u_j^(n-1) = u_0 e^(i k (j Delta x - C_D (n-1) Delta t)) = u_0 e^(i k C_D Delta t) e^(i k (j Delta x - C_D n Delta t)) = e^(i k C_D Delta t) u_j^n, $

$ u_(j+1)^n = u_0 e^(i k ((j+1) Delta x - C_D n Delta t)) = u_0 e^(i k Delta x) e^(i k (j Delta x - C_D n Delta t)) = e^(i k Delta x) u_j^n, $

$ u_(j-1)^n = u_0 e^(i k ((j-1) Delta x - C_D n Delta t)) = u_0 e^(-i k Delta x) e^(i k (j Delta x - C_D n Delta t)) = e^(-i k Delta x) u_j^n. $

得到如下表达式：

#eqn("15.18")[$ ((e^(-i k C_D Delta t) - e^(i k C_D Delta t))/(2 Delta t) + c (e^(i k Delta x) - e^(-i k Delta x))/(2 Delta x)) u_j^n = 0. $]

考虑非平凡解。应用三角恒等式 $e^(i a) - e^(-i a) = 2 i sin(a)$，得到

#eqn("15.19")[$ -(2 i sin(k C_D Delta t))/(2 Delta t) + c (2 i sin(k Delta x))/(2 Delta x) = 0. $]

整理各项，

#eqn("15.20")[$ sin(k C_D Delta t) = (c Delta t)/(Delta x) sin(k Delta x), $]

对等式两边应用反正弦函数，得到最终解：

#eqn("15.21")[$ k C_D Delta t = arcsin[(c Delta t)/(Delta x) sin(k Delta x)]. $]

=== 15.1.4 扩散与摩擦项

+ 对瑞利摩擦方程的有限差分版本进行稳定性分析，右端取式（8.3）在时间步 $n$ 的值。
+ 同上，但右端取在时间步 $n-1$。
+ 同上，但右端取在时间步 $n+1$。

*解答：*

考虑如下方程：

#eqn("15.22")[$ (u_j^(n+1) - u_j^(n-1))/(2 Delta t) = -gamma u_j^(n+a), $]

其中 $a$ 可以是 $0$、$-1$ 或 $1$。代入波解得到

#eqn("15.23")[$ (lambda - lambda^(-1))/(2 Delta t) + gamma lambda^a = 0. $]

考虑非平凡解并整理各项，可得

#eqn("15.24")[$ lambda^2 + 2 Delta t gamma lambda^(a+1) - 1 = 0. $]

考虑三种情形：

*情形 1：$a = 0$*

#eqn("15.25")[$ lambda^2 + 2 Delta t gamma lambda - 1 = 0, $]

其根为

#eqn("15.26")[$ lambda_(1,2) = -Delta t gamma plus.minus sqrt((Delta t gamma)^2 + 1). $]

其中一个根满足 $abs(lambda) > 1$。因此格式无条件不稳定。

*情形 2：$a = -1$*

#eqn("15.27")[$ lambda^2 + 2 Delta t gamma - 1 = 0, $]

其根为

#eqn("15.28")[$ lambda_(1,2) = plus.minus sqrt(1 - 2 Delta t gamma). $]

格式在 $0 <= Delta t gamma <= 1$ 时稳定。不过，当 $1/2 <= Delta t gamma <= 1$ 时根变为纯虚数，解将振荡，这是非物理的。因此格式条件稳定。

*情形 3：$a = 1$*

#eqn("15.29")[$ lambda^2 + 2 Delta t gamma lambda^2 - 1 = 0, $]

其根满足

#eqn("15.30")[$ lambda^2 = 1/(1 + 2 Delta t gamma). $]

$Delta t$ 和 $gamma$ 均为正，因此 $0 <= lambda^2 <= 1$，格式无条件稳定。

+ 计算如下方程的稳定性判据：
  #eqn("15.31")[$ (partial u)/(partial t) = A (partial^2 u)/(partial x^2), $]
  采用如下有限差分格式：
  #eqn("15.32")[$ (u_j^(n+1) - u_j^n)/(Delta t) = A (u_(j+1)^n - 2 u_j^n + u_(j-1)^n)/((Delta x)^2). $]
  估计下列情形下 $Delta t$ 的上限：
  $A = 10^6 thin "m"^2\/"s"$，$Delta x = 400 thin "km"$（大尺度水平扩散）；
  $A = 1 thin "m"^2\/"s"$，$Delta x = 10 thin "m"$（边界层中的垂直扩散）。

*解答：*

把波解代入式（15.32），得到

#eqn("15.33")[$ [(lambda - 1)/(Delta t) - A (e^(i k Delta x) - 2 + e^(-i k Delta x))/((Delta x)^2)] u_j^n = 0. $]

考虑非平凡解。应用三角恒等式 $e^(i a) + e^(-i a) = 2 cos(a)$，得到

#eqn("15.34")[$ lambda = 1 + A (Delta t)/((Delta x)^2) [2 cos(k Delta x) - 2] = 1 - 4 A (Delta t)/((Delta x)^2) sin^2((k Delta x)/2). $]

在“最坏”情形 $sin^2(k Delta x \/ 2) = 1$ 下，稳定无振荡解由如下条件给出：

#eqn("15.35")[$ 0 <= Delta t <= ((Delta x)^2)/(4 A). $]

两种情形结果为：

$A = 10^6 thin "m"^2\/"s"$，$Delta x = 400 thin "km"$ $arrow$ $Delta t_(max) = 11 thin "h"$。

$A = 1 thin "m"^2\/"s"$，$Delta x = 10 thin "m"$ $arrow$ $Delta t_(max) = 25 thin "s"$。

+ 扩散方程可以用 Crank–Nicolson 格式积分：
  $ (T_j^(n+1) - T_j^n)/(Delta t) = A/2 [(T_(j+1)^n - 2 T_j^n + T_(j-1)^n)/((Delta x)^2) + (T_(j+1)^(n+1) - 2 T_j^(n+1) + T_(j-1)^(n+1))/((Delta x)^2)]. $
  检验该格式的稳定性！

*解答：*

把波解代入方程（15.36），得到

$ {lambda - 1)/(Delta t) - A/2 [(e^(i k Delta x) - 2 + e^(-i k Delta x))/((Delta x)^2) + lambda (e^(i k Delta x) - 2 + e^(-i k Delta x))/((Delta x)^2)]} T_j^n = 0. $

考虑非平凡解，应用三角恒等式 $e^(i a) + e^(-i a) = 2 cos(a)$，可得

#eqn("15.36")[$ lambda [1 + 2 Delta t A sin^2((k Delta x)/2)] = 1 - 2 Delta t A sin^2((k Delta x)/2). $]

简化为：

#eqn("15.37")[$ lambda = (1 - 2 Delta t A sin^2(k Delta x \/ 2))/(1 + 2 Delta t A sin^2(k Delta x \/ 2)) <= 1. $]

即使在“最坏”情形 $sin^2(k Delta x \/ 2) = 1$ 下，$lambda$ 也总小于 1。因此格式无条件稳定。不过，该格式是隐式的。

== 15.2 补充理论习题

与前面的习题不同，学生需要自行求解以下习题。

=== 15.2.1 蛙跃格式

研究平流方程的蛙跃格式：

+ 应用蛙跃格式（空间和时间均具有二阶精度的中心格式）。
+ 推导稳定性判据。
+ 讨论计算模态以及如何避免它。

=== 15.2.2 迎风格式

考察平流方程的迎风格式：

+ 应用迎风格式（空间和时间均为一阶精度的非中心格式）。
+ 推导稳定性条件。

=== 15.2.3 欧拉前向格式

考察扩散方程的欧拉前向格式：

+ 推导应用于扩散方程的欧拉前向格式的稳定性判据：
  $ (u_j^(n+1) - u_j^n)/(Delta t) = A (u_(j+1)^n - 2 u_j^n + u_(j-1)^n)/((Delta x)^2). $
+ 讨论应如何选择时间步。为什么选择比稳定性判据给定值更小的时间步是有益的？提示：研究放大因子如何依赖于波长，特别是最高波数的波长。
+ 该格式可能出现的振荡是否代表一种数值模态？

=== 15.2.4 交错网格与非交错网格

以下代码行取自一个较大的 Fortran 程序，它在给定位置（由实型伪指标 `xu` 描述）插值温度。原代码适用于荒川 C 网格。为简单起见，我们考虑一维情形，此时该荒川网格退化为一维交错网格。`xu` 以 $u$ 点为参考定义，而温度定义在 $h$ 点。包围虚线的方括号应填入相应语句！

```fortran
SUBROUTINE interp(xu,T)
! computes temperature at the position
! given by xu by interpolation
IMPLICIT NONE
INTEGER :: ip, im
REAL :: xu, ax, Tint
REAL, DIMENSION(:), INTENT(IN) :: T
[ --- ]
ip = NINT(xu) + 1
im = NINT(xu)
ax = REAL(ip) - xu
Tint = T(im)*ax + T(ip)*(1-ax)
[ --- ]
RETURN
END SUBROUTINE
```

考虑 `xu = 10.4` 以及温度值：`T(9) = 5`、`T(10) = 10`、`T(11) = 20`。

+ 用上面代码计算 `xu` 处的插值温度 `Tint`。
+ 得到的插值温度 `Tint` 结果是错误的，为什么？“修正”代码（解释所做更改）并重新计算 `Tint`。
+ 如果改用非交错网格，原插值格式是否能对任意 `xu` 值正确工作？

=== 15.2.5 精度阶

考虑一维浅水方程的连续性方程：

#eqn("15.38")[$ (partial h)/(partial t) = -H (partial u)/(partial x). $]

+ 在非交错网格上用中心有限差分离散该方程。
+ 推导这两种有限差分格式的精度阶。
+ 改用交错网格重复上述任务。

=== 15.2.6 无旋转二维浅水方程

考虑无旋转二维浅水方程。

+ 在荒川 B 网格上离散这些方程，并在时间上应用蛙跃格式。
+ 计算这些离散的稳定性判据。为简单起见，考虑 $Delta x = Delta y$ 的情形。
+ 对荒川 C 网格重复第 1、2 步。

=== 15.2.7 拉普拉斯方程

考虑拉普拉斯方程 $nabla^2 Phi = 0$：

+ 在空间上离散该方程。
+ 令 $Delta x = Delta y$，写出最简单的迭代格式（雅可比迭代）。
+ 建立 $4 times 4$ 网格，边界处 $Phi = 1$，从 $Phi = 0$ 的初始状态迭代 3 次。
+ 用更快的高斯–赛德尔格式重复该练习。
+ 用更快的 SOR 格式重复该练习。

=== 15.2.8 半隐式格式

考虑无旋转且与 $y$ 无关的浅水方程：

#eqn("15.39")[$ (partial u)/(partial t) = -g (partial h)/(partial x), $]
#eqn("15.40")[$ (partial v)/(partial t) = 0, $]
#eqn("15.41")[$ (partial h)/(partial t) = -H (partial u)/(partial x). $]

+ 在 C 网格上用半隐式格式离散这些方程，该格式以时间层 $n$ 为中心。含空间偏导数的项必须取时间层 $(n - 1)$ 与 $(n + 1)$ 的平均。
+ 对这些离散方程进行稳定性分析。
