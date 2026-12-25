#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 5 章 核天体物理学 2025 年更新

== 5.1 热核反应率概率积分的显式求值

为便于查阅，这里重述基本材料。设 $x_1 > 0$ 和 $x_2 > 0$ 是两个实标量正变量，分别具有相应的函数 $f_1(x_1)$ 和 $f_2(x_2)$。令 $x_1$ 和 $x_2$ 的联合函数为乘积 $f_1(x_1) f_2(x_2)$。如果 $x_1 > 0$ 和 $x_2 > 0$ 是分别具有密度 $f_1(x_1)$ 和 $f_2(x_2)$ 的实标量随机变量，那么，当我们将联合密度取为乘积 $f_1(x_1) f_2(x_2)$ 时，就称 $x_1$ 和 $x_2$ 统计独立分布。令 $u = x_1 x_2$ 为它们的乘积。考虑变换 $u = x_1 x_2, v = x_2$。于是可见，微分的楔积满足关系
$upright(d)x_1 and upright(d)x_2 = (1)/(v) upright(d)u and upright(d)v$因此，$u$ 的边缘函数记作 $g(u)$，由下式给出：

#eqn("5.1")[$ g(u) = integral_0^infinity (1)/(v) f_1((u)/(v)) f_2(v) upright(d)v = integral_0^infinity (1)/(v) f_1(v) f_2((u)/(v)) upright(d)v $]

第二种积分形式是通过取变换 $u = x_1 x_2$ 和 $v = x_1$ 得到的。现在考虑下列积分，记为 $I_(a,b)$：

#eqn("5.2")[$ I_(a,b) = integral_0^infinity v^(gamma - 1) exp(-a v - b v^(-1/2)) upright(d)v. $]

式（5.2）是核反应率理论中的基本反应率概率积分（Mathai and Haubold 1988）。将实标量变量 $x$ 上实值标量函数 $f(x)$ 的梅林变换记为 $M_f(s)$，其中 $s$ 为梅林参数，即
$M_f(s) = integral_0^infinity x^(s - 1) f(x) upright(d)x$只要该积分收敛。为了利用式（5.1）求出式（5.2）中的积分，令我们取……
$f_1(x_1)=e^(-x_1^(1/2))$，$x_1>0$，因此 $M_(f_1)(s)=integral_0^infinity x_1^(s-1)e^(-x_1^(1/2)) upright(d)x_1=2 Gamma(2s)$，$Re(s)>0$，其中 $Re(dot)$ 表示 $dot$ 的实部。令

#eqn("5.3")[$ M_(f_2)(s) = integral_0^infinity x_2^(gamma+s-1)e^(-a x_2) upright(d)x_2 = Gamma(gamma+s)a^(-(gamma+s)), quad Re(s)>-Re(gamma). $]

注意，

$f_1(u/v)=e^(-(u/v)^(1/2))=e^(-b v^(-1/2))$，因此 $b=u^(1/2)$，或 $u=b^2$，

并且 $(1/v)f_2(v)=(1/v)v^gamma e^(-a v)=v^(gamma-1)e^(-a v)$。注意，对式（5.1）中的 $g$ 取梅林变换，可得 $M_g(s)=M_(f_1)(s)M_(f_2)(s)$，这也体现了乘积的梅林卷积性质。该性质很容易证明。

#eqn("5.4")[$ M_g(s) &= integral_0^infinity u^(s-1)g(u) upright(d)u = integral_(u=0)^infinity [integral_(v=0)^infinity (1/v)f_1(u/v)f_2(v) upright(d)v] upright(d)u \ &= integral_0^infinity integral_0^infinity x_1^(s-1)f_1(x_1)x_2^(s-1)f_2(x_2) upright(d)x_1 and upright(d)x_2 = M_(f_1)(s)M_(f_2)(s) $]

在上述推导的第二行中，我们再次使用了变换 $u=x_1x_2$，其对应的雅可比为 $upright(d)x_1 and upright(d)x_2=(1/v)upright(d)u and upright(d)v$。现在，由式（5.3）和式（5.4）可得

#eqn("5.5")[$ M_g(s)=M_(f_1)(s)M_(f_2)(s) quad Re(s)>0, quad Re(s)>-Re(gamma). $]

然后，对式（11.5）取逆梅林变换，得到 $g$，即

#eqn("5.6")[$ g(u)=(1/(2 pi i))integral_(c-i infinity)^(c+i infinity) (2/a^gamma)Gamma(2s)Gamma(gamma+s)(a u)^(-s)upright(d)s $]

其中 $i=sqrt((-1))$，轮廓上的 $c$ 是任意大于 $0$ 的实数。式（5.6）可以写成福克斯 H 函数，即

#eqn("5.7")[$ g(u)=(2/a^gamma)H_(0,2)^(2,0)[a u | (0,2),(gamma,1)], quad u>=0. $]

关于 H 函数的理论与应用，参见 Mathai 等（2010）。利用伽马函数的倍增公式（例如参见 Mathai，1993），可写成

#eqn("5.8")[$ 2 Gamma(2s)=pi^(-1/2)2^(2s)Gamma(s)Gamma(s+1/2). $]

现在，式（5.6）中的被积函数可以写为

$(1/(a^gamma pi^(1/2)))Gamma(s)Gamma(s+1/2)Gamma(gamma+s)(a u/4)^(-s)$
这使得我们可以将 H 函数写成梅耶尔 G 函数，即

#eqn("5.9")[$ g(u)=(1/(a^gamma pi^(1/2)))G_(0,3)^(3,0)[a u/4 | 0,1/2,gamma], quad u>=0. $]

关于 G 函数的理论与应用，例如参见 Mathai（1993）。注意，在伽马函数乘积 $Gamma(s)Gamma(s+1/2)Gamma(gamma+s)$ 中，只要 $gamma$ 不是整数或半整数，其极点就是单极点。在这种情况下，式（5.9）中的 G 函数表示可以写成简单的超几何级数。注意，$Gamma(s)$ 的极点为 $s=-nu$，$nu=0,1,dots.c$；$Gamma(1/2+s)$ 的极点为 $s=-1/2-nu$，$nu=0,1,dots.c$；而 $Gamma(gamma+s)$ 的极点为 $s=-gamma-nu$，$nu=0,1,dots.c$。因此，当 $gamma != nu/2$，$nu=0,1,dots.c$ 时，$Gamma(s)$ 的极点处的留数之和如下，记为 $S_1$：

#eqn("5.10")[$ S_1 &= sum_(nu=0)^infinity ((-1)^nu)/(nu!)Gamma(1/2-nu)Gamma(gamma-nu)(a u/4)^nu \ &= Gamma(1/2)Gamma(gamma) sum_(nu=0)^infinity 1/((1-gamma)_nu(1/2)_nu)(a u/4)^nu \ &= Gamma(1/2)Gamma(gamma) ""_0 F_2(;1-gamma,1/2;-a u/4), quad u=b^2, $]

例如，$(a)_m=a(a+1)dots.c(a+m-1)$，$a != 0$，$(a)_0=1$，称为波赫哈默符号。将式（5.10）写成超几何级数 $""_0 F_2$ 时，基本上用到了以下两个性质：

#eqn("5.11")[$ lim_(z arrow.r -nu) (z+nu) Gamma(z) &= lim_(z arrow.r -nu) (z+nu) ((z+nu-1) dots.c z)/((z+nu-1) dots.c z) Gamma(z) \
&= lim_(z arrow.r -nu) (Gamma(z+nu+1))/((z+nu-1) dots.c z) = ((-1)^nu)/(nu!) Gamma(1) = ((-1)^nu)/(nu!). $]

#eqn("5.12")[$ Gamma(z) &= (z-1)(z-2) dots.c (z-nu) Gamma(z-nu) arrow.r \
Gamma(z-nu) &= (Gamma(z))/((z-1)(z-2) dots.c (z-nu)) \
&= ((-1)^nu)/((1-z)(1-z+1) dots.c (1-z+nu-1)) = ((-1)^nu)/((1-z)_nu). $]

只要 $Gamma(z)$ 和 $Gamma(z-nu)$ 有定义，上述关系便成立。现在，计算 $Gamma(s+1/2)$ 的极点处的留数之和，即 $s=-1/2-nu$，$nu=0,1,dots$ 处的留数之和，记为 $S_2$：

#eqn("5.13")[$ S_2 &= sum_(nu=0)^infinity ((-1)^nu)/(nu!)(a u/4)^(1/2)Gamma(-1/2-nu)Gamma(gamma-1/2-nu)(a u/4)^nu \ &= (a u/4)^(1/2)Gamma(-1/2)Gamma(gamma-1/2) ""_0 F_2(;3/2,3/2-gamma;-a u/4), quad u=b^2. $]

利用与式（5.10）和式（5.13）中相同的步骤，计算 $Gamma(s+gamma)$ 的极点处，即 $s=-gamma-nu$，$nu=0,1,dots$ 处的留数之和，得到下式，记为 $S_3$：

#eqn("5.14")[$ S_3 &= sum_(nu=0)^infinity ((-1)^nu)/(nu!)(a u/4)^gamma Gamma(-gamma-nu)Gamma(1/2-gamma-nu)(a u/4)^nu \ &= Gamma(-gamma)Gamma(1/2-gamma)(a u/4)^gamma ""_0 F_2(;1+gamma,1/2+gamma;-a u/4). $]

由式（5.10）、式（5.13）和式（5.14），可得到 $I_(a,b)$ 的级数形式，陈述如下定理。

*定理 5.1* 对于 $a>0$、$b>0$、$Re(gamma)>0$，反应率概率积分

$ I_(a,b) &= integral_0^infinity x^(gamma-1)e^(-a x-b x^(-1/2))upright(d)x = (2/a^gamma)H_(0,2)^(2,0)[a b^2 | (0,2),(gamma,1)], quad u>=0 \ &= a^(-gamma)pi^(-1/2)G_(0,3)^(3,0)[a b^2/4 | 0,1/2,gamma], quad u>=0 quad "and for" quad gamma != nu/2, nu=0,1,dots \ I_(a,b) &= Gamma(1/2)Gamma(gamma) ""_0 F_2(;1-gamma,1/2;-a b^2/4) \ &quad + Gamma(-1/2)Gamma(gamma-1/2)(a b^2/4)^(1/2) ""_0 F_2(;3/2,3/2-gamma;-a b^2/4) \ &quad + Gamma(-gamma)Gamma(1/2-gamma)(a b^2/4)^gamma ""_0 F_2(;1+gamma,1/2+gamma;-a b^2/4), quad u>=0. $

*注 5.1* 定理 5.1 也可以通过统计方法得到。在这种情况下，考虑两个相互独立、服从统计分布的正实标量随机变量 $x_1>0$、$x_2>0$，其概率密度分别为 $f_1(x_1)$ 和 $f_2(x_2)$。由于二者相互独立，它们的联合密度为乘积 $f_1(x_1)f_2(x_2)$。令 $u=x_1x_2$。考虑 $u$ 的 $(s-1)$ 阶矩，即 $E[u^(s-1)]$，其中 $E[dot]$ 表示 $[dot]$ 的期望值。由独立性可得：
$E(u^(s-1)) = E(x_1^(s-1)) E(x_2^(s-1))$

$E(u^(s-1)) = integral_0^infinity u^(s-1) g(u) upright(d)u = M_g(s)$

$E(x_1^(s-1)) = integral_0^infinity x_1^(s-1) f_1(x_1) upright(d)x_1 = M_(f_1)(s)$

$E(x_2^(s-1)) = integral_0^infinity x_2^(s-1) f_2(x_2) upright(d)x_2 = M_(f_2)(s)$

$M_g(s) = M_(f_1)(s) M_(f_2)(s)$

其中，$g(u)$ 是待求的 $u$ 的密度。我们可以取与 5.1 节相同的函数 $f_1(x_1)$ 和 $f_2(x_2)$，但在此情形下，需分别乘以归一化常数，从而将 $f_1$ 和 $f_2$ 构造为密度。这些归一化常数会在等式 $M_g(s) = M_(f_1)(s) M_(f_2)(s)$ 中相互抵消，因此其逆变换，即 $g(u)$，与 5.1 节得到的结果完全相同。1984 年对反应率概率积分的最初推导通过统计分布理论完成，相关结果发表于 Mathai and Haubold（1988），具体方法如注 5.1 所述。当 $gamma$ 为整数或半整数时，某些极点的阶数可以为 1，其余极点的阶数为 2。在这种情况下，可以得到包含伽马函数、psi 函数和对数的可计算级数形式。有关详情，参见 Mathai（1993），其中介绍了从各种阶数的极点导出留数的方法。

== 5.2 反应率概率积分的推广

反应率概率积分 $I_(a,b)$ 的一个推广是下列积分：

#eqn("5.15")[$ I_(a,b)(delta, rho) = integral_0^infinity v^(gamma-1) e^(-a v^delta - b v^(-rho)) upright(d)v $]

其中，$a > 0$、$b > 0$、$delta > 0$、$rho > 0$、$Re(gamma) > 0$。对于积分（5.15）的求值，我们也可以完全按照 5.1 节中积分 $I_(a,b)$ 的方法进行。在求值之前，先考虑一些特殊情形。当 $delta = 1$、$rho = 1$ 时，（5.15）是基本的贝塞尔积分。当 $delta = 1$、$rho = 1$ 时，（5.15）的被积函数归一化后是逆高斯密度。当 $delta = 1$、$rho = 1/2$ 时，它是核反应率理论中的反应率概率积分。当 $delta = 1$ 且 $rho$ 为一般值时，它是克雷策尔积分，与之相关的是克雷策尔变换。Mathai（2012）基于（5.15）构造了一种统计密度，并研究了它的性质。我们可以将（5.15）称为广义贝塞尔积分。文献中也使用其他名称称呼（5.15），例如广义伽马积分、超伽马积分和超极伽马积分。从级数表示可以明显看出，（5.15）不属于伽马函数族，另见 Mathai（2016）。为求值（5.15），考虑

#eqn("5.16")[$ f_1(x_1) = e^(-x_1^rho) quad => quad M_(f_1)(s) = integral_0^infinity x_1^(s-1) e^(-x_1^rho) upright(d)x_1 = 1/rho Gamma(s/rho), quad Re(s) > 0, rho > 0 $]

#eqn("5.17")[$ f_2(x_2) &= x_2^gamma e^(-a x_2^delta) quad => quad M_(f_2)(s) = integral_0^infinity x_2^(gamma+s-1) e^(-a x_2^delta) upright(d)x_2 \ &= 1/delta Gamma((gamma+s)/delta) a^(-(gamma+s)/delta), quad Re(s) > -Re(gamma), delta > 0, a > 0, Re(gamma) > 0 $]

其中，$M_(f_1)(s)$ 和 $M_(f_2)(s)$ 分别是 $f_1$ 和 $f_2$ 的梅林变换，$s$ 为梅林参数。令 $u = x_1 x_2$、$v = x_2$，并考虑联合函数 $f_1(x_1) f_2(x_2)$，即乘积。令 $g(u)$ 为与 $u$ 相关的函数，则

#eqn("5.18")[$ g(u) = integral_0^infinity (1/v) f_1(u/v) f_2(v) upright(d)v = integral_0^infinity (1/v) f_1(v) f_2(u/v) upright(d)v $]

第二个积分通过在变换 $u = x_1 x_2$ 中令 $x_1 = v$ 得到。现在，当 $Re(s) > 0$、$Re(s) > -Re(gamma)$、$Re(gamma) > 0$ 时，有 $Re(s) > 0$，并且

#eqn("5.19")[$ M_g(s) = M_(f_1)(s) M_(f_2)(s) = 1/(rho delta a^(gamma/delta)) Gamma(s/rho) Gamma((gamma+s)/delta) a^(-s/delta) = 1/(rho delta a^(gamma/delta)) Gamma(s/rho) Gamma(gamma/delta+s/delta) a^(-s/delta) $]

因此，由逆梅林变换可得

#eqn("5.20")[$ g(u) = 1/(rho delta a^(gamma/delta)) 1/(2 pi i) integral_(c-i infinity)^(c+i infinity) Gamma(s/rho) Gamma(gamma/delta+s/delta) (a^(1/delta) u)^(-s) upright(d)s, quad u = b^(1/rho), i = sqrt(-1) $]

如 5.1 节所示，（5.20）可以写成福克斯 H 函数的形式，即

#eqn("5.21")[$ g(u) = 1/(rho delta a^(gamma/delta)) H_(0,2)^(2,0)(a^(1/delta) u |_( (0, 1/rho), (gamma/delta, 1/delta))), quad u = b^(1/rho) $]

其中，积分路径上的 $c$ 满足 $c > 0$、$delta > 0$、$rho > 0$、$Re(gamma) > 0$。考虑特殊情形 $rho = delta$。此时，可以将（5.21）中的 H 函数写成 G 函数。令 $s/delta$ 替换为 $s$，也就是将 $s$ 替换为 $delta s$，并将 $upright(d)s$ 替换为 $delta upright(d)s$，则有：

#eqn("5.22")[$ g(u) = 1/(delta a^(gamma/delta)) 1/(2 pi i) integral_(c_1-i infinity)^(c_1+i infinity) Gamma(s) Gamma(gamma/delta+s) (a u^delta)^(-s) upright(d)s, quad c_1 > 0 = 1/(delta a^(gamma/delta)) G_(0,2)^(2,0)(a u^delta |_(0, gamma/delta)), quad u >= 0, quad u = b^(1/delta), quad rho = delta $]

其中，$G(dot)$ 是 G 函数，相关说明见第 11 节或 Mathai（1993）。接着，当 $gamma/delta != nu$，其中 $nu = 0, 1, dots$ 时，（5.22）中被积函数的极点是单极点。按照 5.1 节的方法，可以得到以下结果：

*定理 5.2* 对于上述（vii）中定义的 $g(u)$，当 $gamma/delta != nu$、$nu = 0, 1, dots$ 时，其显式可计算级数形式如下：

#eqn("5.23")[$ g(u) = 1/(delta a^(gamma/delta)) [Gamma(gamma/delta) ""_0 F_1(; 1-gamma/delta; a u^delta) + Gamma(-gamma/delta) (a u^delta)^(gamma/delta) ""_0 F_1(; 1+gamma/delta; a u^delta)], quad u = b^(1/delta) $]

其中，$""_0 F_1$ 是经典的贝塞尔级数。由于推导过程与 5.1 节中的推导平行，故省略其细节。

== 5.3 通过 Mathai 路径思想进行推广

在一个物理系统中，所观测变量 $x$ 的理想行为可能由函数 $e^(-b x^(-rho))$ 控制，其中 $b > 0$、$rho > 0$。但在实际情形中，其行为可能是 $e^(-b x^(-rho))$，或处于这一理想行为附近。描述理想函数及其邻域的函数为

#eqn("5.24")[$ (1 + b(q-1)x^(-rho))^(-1/(q-1)) arrow.r e^(-b x^(-rho)) quad "当" q >= 1 $]

当 $q < 1$ 时，$q-1 = -(1-q)$，于是

#eqn("5.25")[$ (1-b(1-q)x^(-rho))^(1/(1-q)) arrow.r e^(-b x^(-rho)) quad "当" 1-b(1-q)x^(-rho) > 0 "且" q <= 1 $]

因此，对于 $-infinity < q < 1$，采用（5.25）中的二项式形式；对于 $1 < q < infinity$，采用（5.24）中的二项式形式；当 $q arrow.r 1$ 时，则得到指数形式 $e^(-b x^(-rho))$。这些形式都可以通过参数 $q$，从（5.24）或（5.25）中的二项式形式得到。基于这些观察，Mathai（2005）提出了一个矩形矩阵变量模型，称为 Mathai 路径模型。如果将路径模型用于实数正标量变量，则它要么是（5.24）中的模型，并可以转变为（5.25）中的模型；要么反之。考虑下列积分，记为 $I_(a,b)(delta, rho; q)$，其中包含了路径思想：

$I_(a,b)(delta, rho; q) = integral_0^infinity v^(gamma-1) e^(-a v^delta) [1+b(q-1)v^(-rho)]^(-1/(q-1)) upright(d)v$

$= integral_0^((b(1-q))^(1/rho)) v^(gamma-1) e^(-a v^delta) [1-b(1-q)v^(-rho)]^(1/(1-q)) upright(d)v, quad q < 1, quad 1-b(1-q)v^(-rho) > 0$

$= I_(a,b)(delta, rho; 1) = I_(a,b)(delta, rho) quad "当" q arrow.r 1$
再次利用乘积的梅林卷积性质计算积分 $I_(a,b)(delta,rho;q)$。首先考虑 $q>1$ 的情形。

*情形 5.1：$q>1$。*

令 $f_1(x_1) = [1 + (q - 1)x_1^rho]^(-1/(q - 1))$，且 $f_2(x_2) = x_2^gamma exp(-a x_2^delta)$。于是，

#eqn("5.26")[$ M_(f_1)(s) = integral_0^infinity x_1^(s - 1)[1 + (q - 1)x_1^rho]^(-1/(q - 1)) upright(d)x_1 = 1/rho (q - 1)^(-s/rho) (Gamma(s/rho) Gamma(1/(q - 1) - s/rho))/(Gamma(1/(q - 1))). $]

其中 $q>1$、$rho>0$、$upright(Re)(s)>0$ 且 $upright(Re)(s)<rho/(q - 1)$；该积分借助实标量型第二类贝塔积分求得。

#eqn("5.27")[$ M_(f_2)(s) = integral_0^infinity x_2^(gamma + s - 1) exp(-a x_2^delta) upright(d)x_2 = 1/delta a^(-(gamma + s)/delta) Gamma((gamma + s)/delta). $]

其中 $upright(Re)(s)>-upright(Re)(gamma)$、$upright(Re)(gamma)>0$、$a>0$ 且 $delta>0$。因此，根据乘积的梅林卷积性质，与 $u = x_1 x_2$ 对应的函数 $g$ 的梅林变换为

#eqn("5.28")[$ M_g(s) = (a^(1/delta)(q - 1)^(1/rho))^(-s)/(delta rho a^(gamma/delta) Gamma(1/(q - 1))) Gamma(s/rho) Gamma((gamma + s)/delta) Gamma(1/(q - 1) - s/rho). $]

其中 $delta>0$、$rho>0$、$a>0$、$q>1$、$0<upright(Re)(s)<rho/(q - 1)$，且 $b = u^rho$。因此，由梅林逆变换可得函数 $g(u)$，其中 $c^(-1) = rho delta a^(gamma/delta) Gamma(1/(q - 1))$：

#eqn("5.29")[$ g(u) &= c/(2 pi i) integral_(c - i infinity)^(c + i infinity) Gamma(s/rho) Gamma((gamma + s)/delta) Gamma(1/(q - 1) - s/rho) [a^(1/delta)(q - 1)^(1/rho)u]^(-s) upright(d)s \
&= c H_(1,2)^(2,1)[a^(1/delta)(q - 1)^(1/rho)u | _((0,1/rho),(gamma/delta,1/delta))^((1 - 1/(q - 1),1/rho))], quad u >= 0, quad u = b^(1/rho). $]

但是，当 $rho = delta$ 时，可以将 $s/delta$ 替换为 $s$，于是 $s$ 替换为 $delta s$，并将 $upright(d)s$ 替换为 $delta upright(d)s$。这样，式（5.29）中的 $g(u)$ 可以写成 G 函数的形式：

#eqn("5.30")[$ g(u) = 1/(delta a^(gamma/delta) Gamma(1/(q - 1))) G_(1,2)^(2,1)[a b(q - 1) | _(0,gamma/delta)^(1 - 1/(q - 1))], quad u >= 0, quad rho = delta, quad u = b^(1/rho), quad q > 1. $]

也就是说，式（5.30）中的 $g(u)$ 可写为下式，其中 $c_1^(-1) = delta a^(gamma/delta) Gamma(1/(q - 1))$，且 $q>1$：

#eqn("5.31")[$ g(u) = c_1/(2 pi i) integral_(c - i infinity)^(c + i infinity) Gamma(s) Gamma(gamma/delta + s) Gamma(1/(q - 1) - s) [a b(q - 1)]^(-s) upright(d)s. $]


其中，积分路径上的 $c$ 满足 $0<c<rho/(q - 1)$。式（5.31）中的 G 函数可以通过对 $Gamma(s)Gamma(gamma/delta + s)$ 的极点取留数求得。其延拓部分给出发散级数。当 $gamma/delta != nu$，$nu=0,1,...$ 时，$Gamma(s)Gamma(gamma/delta + s)$ 的极点为单极点。因此，在这一特殊情形下，我们将写出函数 $g(u)$ 的可计算级数形式。其步骤与 5.1 节和 5.2 节中的步骤平行，因此在此直接给出最终结果作为定理。

*定理 5.3* 当 $delta = rho$、$q>1$ 且 $gamma/delta != nu$（$nu=0,1,...$）时，上述式（5.31）中的 $g(u)$ 为下式，其中 $c_1$ 由上式（5.31）给出，且 $u=b^(1/rho)$、$rho=delta$、$q>1$：

#eqn("5.32")[$ g(u) &= c_1 [Gamma(1/(q - 1)) Gamma(gamma/delta) ""_1 F_1(1/(q - 1); 1 - gamma/delta; a b(q - 1)) \
&quad + Gamma(1/(q - 1) + gamma/delta) Gamma(-gamma/delta) (a b(q - 1))^(gamma/delta) ""_1 F_1(1/(q - 1) + gamma/delta; 1 + gamma/delta; a b(q - 1))]. $]

注意，对于所有 $a b(q - 1)$ 的取值，合流超几何级数 $""_1 F_1$ 都收敛。

*情形 5.2：$q<1$。*

令 $f_1(x_1) = [1 - (1 - q)x_1^rho]^(1/(1 - q))$，其中 $q<1$，且 $f_2(x_2) = x_2^gamma exp(-a x_2^delta)$。于是，它们的梅林变换如下。计算步骤与 $q>1$ 的情形平行，因此这里不再给出细节：

$ M_(f_1)(s) = 1/rho Gamma(s/rho)(1 - q)^(-s/rho) Gamma(1/(1 - q) + 1)/Gamma(1/(1 - q) + 1 + s/rho) $

其中 $upright(Re)(s)>0$、$rho>0$、$q<1$。

$ M_(f_2)(s) = 1/delta Gamma((gamma + s)/delta) a^(-(gamma + s)/delta) $

其中 $upright(Re)(s)>-upright(Re)(gamma)>0$、$upright(Re)(gamma)>0$、$a>0$、$delta>0$。因此，当联合函数为 $f_1(x_1)f_2(x_2)$ 时，对于 $u=x_1x_2$，其梅林变换为

$ M_g(s) = Gamma(1/(1 - q) + 1)/(rho delta a^(gamma/delta)) Gamma(s/rho) Gamma((gamma + s)/delta)/Gamma(1 + 1/(1 - q) + s/rho) (a^(1/delta)(1 - q)^(1/rho))^(-s) $

其中 $delta>0$、$rho>0$、$q<1$、$upright(Re)(gamma)>0$、$a>0$、$upright(Re)(s)>0$，且 $u^rho=b$。因此，由梅林逆变换可得当 $u^rho=b$ 时的函数 $g(u)$，其中 $c_2 = Gamma(1 + 1/(1 - q))/(delta rho a^(gamma/delta))$：

#eqn("5.33")[$ g(u) = c_2/(2 pi i) integral_(c - i infinity)^(c + i infinity) (Gamma(s/rho) Gamma((gamma + s)/delta))/Gamma(1 + 1/(1 - q) + s/rho) (a^(1/delta)(b(1 - q))^(1/rho))^(-s) upright(d)s = c_2 H_(0,2)^(2,0)[a^(1/delta)(b(1 - q))^(1/rho) | _((0,1/rho),(gamma/delta,1/delta))^((1 + 1/(1 - q),1/rho))], quad q<1. $]

其中 $a>0$、$delta>0$、$rho>0$、$upright(Re)(gamma)>0$、$b>0$、$q<1$。与 $q>1$ 的情形一样，对于 $rho=delta$，也可以将 $g(u)$ 表示为 G 函数。令 $rho=delta$。现在将 $s/delta$ 替换为 $s$，于是 $s$ 替换为 $delta s$，并将 $upright(d)s$ 替换为 $delta upright(d)s$。这样，式（5.33）中的 $c_2$ 变为 $c_2'$；由于来自 $delta upright(d)s$ 的 $delta$ 抵消了分母中的 $rho$，因此 $c_2'$ 等于分母中去掉 $rho$ 后的 $c_2$。也就是说，

#eqn("5.34")[$ g(u) = c_2'/(2 pi i) integral_(c - i infinity)^(c + i infinity) (Gamma(s) Gamma(gamma/delta + s))/Gamma(1 + 1/(1 - q) + s) [a b(1 - q)]^(-s) upright(d)s = c_2' G_(0,2)^(2,0)[a b(1 - q) | _(0,gamma/delta)^(1 + 1/(1 - q))], quad rho = delta, quad q<1. $]

其中积分路径上的 $c$ 为任意正实数。注意，当 $gamma/delta != nu$、$nu=0,1,...$ 时，式（5.34）中被积函数的极点为单极点。因此，在这种情形下，仿照 $q>1$ 的情形，可以得到可计算的级数形式，现将其作为定理给出。

*定理 5.4* 当 $q<1$、$rho=delta$ 且 $gamma/delta != nu$（$nu=0,1,...$）时，式（5.34）中的 $g(u)$ 可表示为以下级数形式：

#eqn("5.35")[$ g(u) &= Gamma(1 + 1/(1 - q))/(delta a^(gamma/delta)) [Gamma(gamma/delta)/Gamma(1 + 1/(1 - q)) ""_1 F_1(-1/(1 - q); 1 - gamma/delta; -a b(1 - q)) \
&quad + Gamma(-gamma/delta)/Gamma(1 + 1/(1 - q) - gamma/delta) [a b(1 - q)]^(gamma/delta) ""_1 F_1(gamma/delta - 1/(1 - q); 1 + gamma/delta; -a b(1 - q))]. $]

其中 $a>0$、$delta>0$、$b>0$、$q<1$、$upright(Re)(gamma)>0$，且 $u^rho=b$、$rho=delta$。

*注 5.2* 注意，

$ lim_(q_1 arrow.r 1) [1 + a(q_1 - 1)x_2^delta]^(-1/(q_1 - 1)) = exp(-a x_2^delta). $

因此，可以考虑如下扩展积分 $I_(a,b)(delta,rho)$，记为 $I_(a,b)(delta,rho;q_1,q_2)$，其中

$ I_(a,b)(delta,rho;q_1,q_2) = integral_0^infinity v^(gamma - 1)[1 + a(q_1 - 1)v^delta]^(-1/(q_1 - 1))[1 + b(q_2 - 1)v^(-rho)]^(-1/(q_2 - 1)) upright(d)v. $
对于 $q_1>1$、$q_1<1$ 或 $q_1 arrow.r 1$，并且独立地对于 $q_2>1$、$q_2<1$ 或 $q_2 arrow.r 1$，上述积分共有九种情形。这种被称为“多用途积分”的积分已由 Mathai 和 Haubold（2019）求得。上述多用途积分也可以使用 5.1、5.2 和 5.3 节中的步骤处理。因此，这里不再详细讨论。

== 5.4 路径扩展反应率概率积分

以下是在实标量正变量情形下，基本反应率概率积分的三种不同扩展形式：

#eqn("5.36")[$ I_(a,b)(q_1) = integral_0^infinity v^(gamma-1) [1+a(q_1-1)v]^(-1/(q_1-1)) exp(-b v^(-1/2)) upright(d)v, quad q_1>1 $]

#eqn("5.37")[$ I_(a,b)(q_2) = integral_0^infinity v^(gamma-1) exp(-a v) [1+b(q_2-1)v^(-1/2)]^(-1/(q_2-1)) upright(d)v, quad q_2>1 $]

#eqn("5.38")[$ I_(a,b)(q_1,q_2) = integral_0^infinity v^(gamma-1) [1+a(q_1-1)v]^(-1/(q_1-1)) [1+b(q_2-1)v^(-1/2)]^(-1/(q_2-1)) upright(d)v, quad q_j>1, j=1,2 $]

注意，在前两个积分（5.36）和（5.37）中，每个积分都有三种情形，即 $q_j>1$、$q_j<1$ 和 $q_j arrow.r 1$。在第三种情形（5.38）中共有九种情形；除原始的基本积分外，每一种情形都是反应率积分的一种扩展形式。5.1、5.2 和 5.3 节中所使用的技术，可以用来为（5.36）—（5.38）中每个积分左侧的表达式推导 $H$ 函数形式、$G$ 函数形式或级数形式。为说明这些技术，我们将求出上述积分中的一个。

=== 情形 5.3

=== 第一个积分的求值，$q_1>1$

待求积分为

$I_(a,b)(q_1)=integral_0^infinity v^(gamma-1)[1+a(q_1-1)v]^(-1/(q_1-1)) exp(-b v^(-1/2)) upright(d)v, q_1>1$
令 $f_1(x_1)=exp(-x_1^(1/2))$，且 $f_2(x_2)=x_2^gamma[1+a(q_1-1)x_2]^(-1/(q_1-1))$。于是，

$f_1(u/v)=exp(-(u/v)^(1/2))=exp(-b v^(-1/2))$
其中 $b=u^(1/2)$，从而 $u=b^2$。

#eqn("5.39")[$ M_(f_1)(s) = integral_0^infinity x_1^(s-1) exp(-x_1^(1/2)) upright(d)x_1 = 2 integral_0^infinity y^(2s-1) exp(-y) upright(d)y = 2 Gamma(2s) = pi^(-1/2) 2^(2s) Gamma(s) Gamma(s+1/2), $]

其中 $Re(s)>0$。注意，$Gamma(2s)$ 是利用伽马函数的倍增公式展开的；此前已经说明过该公式。

$M_(f_2)(s)=integral_0^infinity x_2^(gamma+s-1)[1+a(q_1-1)x_2]^(-1/(q_1-1)) upright(d)x_2$

$=[a(q_1-1)]^(-(gamma+s)) (Gamma(gamma+s) Gamma(1/(q_1-1)-(gamma+s)))/(Gamma(1/(q_1-1)))$
其中 $Re(s)>-Re(gamma)$、$Re(s)<1/(q_1-1)-Re(gamma)$、$q_1>1$、$a>0$ 且 $Re(gamma)>0$。于是，根据梅林卷积性质，$g$ 的梅林变换为

$M_g(s)=([a(q_1-1)]^(-s) 4^s)/([a(q_1-1)]^gamma pi^(1/2) Gamma(1/(q_1-1))) Gamma(s) Gamma(s+1/2) Gamma(gamma+s) Gamma(1/(q_1-1)-gamma-s)$
其中 $q_1>1$、$a>0$、$Re(gamma)>0$，并且 $0<Re(s)<1/(q_1-1)$。

然后，由逆梅林变换，待求的积分 $g(u)$ 为

#eqn("5.40")[$ g(u) &= c_1 (1/(2 pi i)) integral_(c-i infinity)^(c+i infinity) Gamma(s) Gamma(s+1/2) Gamma(gamma+s) Gamma(1/(q_1-1)-gamma-s) [a(q_1-1)u/4]^(-s) upright(d)s \
&= c_1 G_(1,3)^(3,1) [ a(q_1-1)u/4 |_(0,1/2,gamma)^(1+gamma-1/(q_1-1)) ] \
c_1^(-1) &= pi^(1/2) [a(q_1-1)]^gamma Gamma(1/(q_1-1)), quad q_1>1, a>0, u=b^2, b>0 $]

注意，可以将（5.40）求为 $Gamma(s)Gamma(s+1/2)Gamma(gamma+s)$ 在各极点处的留数之和，因为延拓部分是发散的。当 $gamma$ 不是整数或半整数时，这些极点是单极点。下面我们将得到这种情形的级数形式。所用方法与 5.1—5.3 节中的方法相同。因此，最终结果将写成定理。

== 定理 5.5

当 $gamma != nu/2$，$nu=0,1,...$ 时，对于 $u=b^2$、$a>0$、$b>0$ 和 $q_1>1$，式（5.40）中的 $g(u)$ 为：

#eqn("5.41")[$ g(u) &= integral_0^infinity v^(gamma-1) [1+a(q_1-1)v]^(-1/(q_1-1)) exp(-b v^(-1/2)) upright(d)v \
&= 1/(pi^(1/2) [a(q_1-1)]^gamma Gamma(1/(q_1-1))) [ Gamma(1/2) Gamma(gamma) Gamma(1/(q_1-1)-gamma) ""_1 F_2(1/(q_1-1)-gamma; 1/2, 1-gamma; -a(q_1-1)b^2/4) \
&quad + Gamma(-1/2) Gamma(gamma-1/2) Gamma(1/(q_1-1)-gamma+1/2) [a(q_1-1)b^2/4]^(1/2) ""_1 F_2(1/(q_1-1)-gamma+1/2; 3/2, 3/2-gamma; -a(q_1-1)b^2/4) \
&quad + Gamma(-gamma) Gamma(1/2-gamma) Gamma(1/(q_1-1)) [a(q_1-1)b^2/4]^gamma ""_1 F_2(1/(q_1-1); 1+gamma, 1/2+gamma; -a(q_1-1)b^2/4) ]. $]

=== 情形 5.4

=== 第一个积分，$q_1<1$

考虑

$I_(a,b)(q_1)=integral_0^(1/(a(1-q_1))) v^(gamma-1)[1-a(1-q_1)v]^(1/(1-q_1)) exp(-b v^(-1/2)) upright(d)v$
其中 $q_1<1$、$a>0$、$b>0$，且 $1-a(1-q_1)v>0$。我们采用与前面相同的技术。

这里，$f_1(x_1)$ 保持不变，其梅林变换为

$M_(f_1)(s)=pi^(-1/2) Gamma(s) Gamma(s+1/2) 4^s$
其中 $Re(s)>0$。但是，$f_2(x_2)$ 将有所不同：

$f_2(x_2)=x_2^gamma[1-a(1-q_1)x_2]^(1/(1-q_1))$
因此

$M_(f_2)(s)=[a(1-q_1)]^(-(gamma+s)) (Gamma(gamma+s) Gamma(1+1/(1-q_1)))/(Gamma(1+1/(1-q_1)+s))$
其中 $Re(s)>-Re(gamma)$，$Re(gamma)>0$。根据乘积的梅林卷积性质，$g(u)$ 的梅林变换为

$M_g(s)=(Gamma(1+1/(1-q_1))/(pi^(1/2)[a(1-q_1)]^gamma)) [a(1-q_1)/4]^(-s) (Gamma(s) Gamma(s+1/2) Gamma(gamma+s))/(Gamma(1+1/(1-q_1)+s))$当 $a > 0$、$q_1 < 1$、$Re(s) > 0$ 且 $Re(gamma) > 0$ 时，由梅林逆变换可得 $g(u)$ 如下：

#eqn("5.42")[$ g(u) &= c_1 ((1))/(( 2 pi i)) integral_(c - i infinity)^(c + i infinity) ((Gamma(s) Gamma(s + 1/2) Gamma(gamma + s)))/(( Gamma(1 + 1/(1-q_1) + s))) [a(1-q_1)b^2/4]^(-s) upright(d)s \ &= c_1 G_(1,3)^(3,0) [a(1-q_1)b^2/4 |_(0,1/2,gamma)^(1 + 1/(1-q_1))], u = b^2 \ c_1 &= ((Gamma(1 + 1/(1-q_1))))/(( pi^(1/2) [a(1-q_1)]^gamma)) $]

其中，轮廓中的 $c$ 是任意实数，且 $c > 0$；$a > 0$、$b > 0$、$Re(gamma) > 0$、$q_1 < 1$。注意，与前一种情形一样，当 $gamma != nu/2$，$nu = 0, 1, dots$ 时，可以从 $g(u)$ 得到一个级数；在这种情况下，$Gamma(s)$、$Gamma(s + 1/2)$ 和 $Gamma(gamma + s)$ 的极点都是单极点。结果表述如下定理。

*定理 5.6* 当 $gamma != nu/2$，$nu = 0, 1, dots$ 时，上述式（5.42）中情形（2）的 $g(u)$ 为下式，其中 $c_1$ 由式（5.42）给出：

#eqn("5.43")[$ g(u) &= c_1 [ ((Gamma(1/2) Gamma(gamma)))/(( Gamma(1 + 1/(1-q_1)))) ""_1 F_2(-1/(1-q_1); 1/2, 1-gamma; a(1-q_1)b^2/4) \ &quad + ((Gamma(-1/2) Gamma(gamma - 1/2)))/(( Gamma(1/2 + 1/(1-q_1)))) [a(1-q_1)b^2/4]^(1/2) \ &quad dot ""_1 F_2(1/2 - 1/(1-q_1); 3/2, 3/2-gamma; a(1-q_1)b^2/4) \ &quad + ((Gamma(-gamma) Gamma(1/2-gamma)))/(( Gamma(1 + 1/(1-q_1)-gamma))) [a(1-q_1)b^2/4]^gamma \ &quad dot ""_1 F_2(gamma - 1/(1-q_1); 1+gamma, 1/2+gamma; a(1-q_1)b^2/4) ], q_1 < 1 $]

*注 5.3* 如果将第 5.1--5.3 节中考虑的积分扩展到整个实轴，那么可以在积分中用 $abs(v)$ 替换 $v$，即用 $v$ 的绝对值替换它。例如，广义反应率积分将具有如下形式：

#eqn("5.44")[$ integral_(-infinity)^(infinity) abs(x)^(gamma-1) exp(-abs(x)^delta - b abs(x)^(-rho)) upright(d)x $]

其中 $a > 0$、$b > 0$、$delta > 0$、$rho > 0$ 且 $Re(gamma) > 0$。对于所有其他积分，例如 $I_(a,b)$、$I_(a,b)(q_1)$、$I_(a,b)(q_2)$ 和 $I_(a,b)(q_1,q_2)$，也可以作出相应的改变。麦克斯韦-玻尔兹曼密度和瑞利密度的乘积及其扩展形式在整个实轴上的梅林卷积，均包含在式（5.44）中。

== 5.5 实多元情形下的广义反应率概率积分

在本节将要讨论的内容中，可能尚不存在相应的物理学或反应率概率积分，也可能不存在相应的克莱策尔积分。这些结果或许能够激发人们今后发展相应的物理学、通信理论或工程问题。设 $X$ 是一个 $p times 1$ 实向量，其转置为 $X' = [x_1, dots, x_p]$，其中撇号表示转置，且各个 $x_j$ 是互不相同的（函数独立的）实标量变量，满足 $-infinity < x_j < infinity$，$j = 1, dots, p$。于是，$y = X'X = x_1^2 + dots + x_p^2$ 是一个各向同性量；所谓各向同性，是指在旋转坐标轴或进行正交变换时，$y$ 保持不变。也就是说，若 $Z = A X$，$A A' = I_p$，$A'A = I_p$，则 $Z'Z = X'X$。这类各向同性变量出现在不同学科中。在几何概率问题中，$X'X$ 与 $p$ 维欧几里得空间中的各向同性随机点有关，参见 Mathai（1999）。在统计分布理论及相关领域中，$X'X$ 还与球对称分布有关。考虑如下积分，并将其记为 $bold(I)_(a,b)(delta,rho)$，其中 $I$ 为粗体：

#eqn("5.45")[$ bold(I)_(a,b)(delta,rho) = integral_X (X'X)^gamma exp(-a(X'X)^delta - b(X'X)^(-rho)) upright(d)X $]

其中 $a > 0$、$b > 0$、$delta > 0$ 且 $rho > 0$。

以下一般记号将在本节及后续各节中使用。无论是数学变量还是随机变量，实标量变量均用小写字母表示，例如 $x, y$。向量变量（$p times 1$ 或 $1 times p$ 矩阵）或矩阵变量，无论是数学变量还是随机变量，均用大写字母表示，例如 $X, Y$。标量常数用 $a, b$ 等表示，向量或矩阵常数则用 $A, B$ 等表示。复数域中的变量用带波浪号的形式表示，例如 $tilde(x)$、$tilde(y)$、$tilde(X)$ 和 $tilde(Y)$。常数不加波浪号。$p times p$ 矩阵 $A$ 的行列式写作 $abs(A)$ 或 $det(A)$。当 $A$ 属于复数域时，$abs(A) = a + i b$，其中 $i = sqrt((-1))$，而 $a, b$ 是实标量。于是，行列式的绝对值写作 $abs(det(A)) = sqrt(a^2 + b^2)$。此外，$A^ast$ 表示共轭转置，其中共轭用 $A^c$ 表示，转置用 $A'$ 表示。

对于 $p times q$ 矩阵 $X = (x_(i j))$，其中元素 $x_(i j)$ 是互不相同的实标量变量，微分的外积记为

$ upright(d)X = and_(i=1)^p and_(j=1)^q upright(d)x_(i j) $
如果 $p times p$ 矩阵 $Y = (y_(i j)) = Y'$ 是实对称矩阵，则

$ upright(d)Y = and_(i >= j) upright(d)y_(i j) = and_(i <= j) upright(d)y_(i j) $
对于两个带有微分 $upright(d)x$ 和 $upright(d)y$ 的实标量变量 $x$ 和 $y$，微分的外积（$and$）定义为

$ upright(d)x and upright(d)y = - upright(d)y and upright(d)x arrow.r upright(d)x and upright(d)x = 0, upright(d)y and upright(d)y = 0 $
当 $p times q$ 矩阵 $tilde(X) = (tilde(x)_(j k))$ 属于复数域时，可以写成 $tilde(X) = X_1 + i X_2$，其中 $i = sqrt((-1))$，而 $X_1, X_2$ 是 $p times q$ 实矩阵。此时，$upright(d)tilde(X)$ 定义为

$ upright(d)tilde(X) = upright(d)X_1 and upright(d)X_2 $
在后续各节中，我们只考虑取实值的标量函数；其自变量可以是实数域或复数域中的标量、向量或矩阵。统计密度定义为关于 $X$ 的实值标量函数 $f(X)$，满足在 $X$ 的定义域内 $f(X) >= 0$，并且

$ integral_X f(X) upright(d)X = 1 $
其中 $X$ 可以是实数域或复数域中的标量、向量、矩阵或矩阵序列，但 $f(X)$ 必须是实值标量函数。

在下面的讨论中，将频繁使用矩阵变换的雅可比行列式结果。这里将其作为引理陈述而不加证明。证明及其他相关材料可参见 Mathai（1997）。

*引理 5.1* 设 $X = (x_(j k))$ 是实数域中秩为 $p$ 的 $p times q$ 矩阵，且 $p <= q$。令 $Y = X X'$。则 $Y > O$（实正定矩阵）。通过涉及具有正对角元素的下三角矩阵和唯一半正交矩阵的变换，并对与半正交矩阵相对应的微分元素进行积分，可以得到微分元素 $upright(d)X$ 和 $upright(d)Y$ 之间的如下关系：

$ upright(d)X = ((pi^(p q/2)))/(( Gamma_p(q/2))) abs(Y)^(q/2 - (p+1)/2) upright(d)Y $
其中，例如，$Gamma_p(alpha)$ 是如下定义的实矩阵值伽马函数：

$ Gamma_p(alpha) = pi^(p(p-1)/4) Gamma(alpha) Gamma(alpha - 1/2) dots.c Gamma(alpha - (p-1)/2), quad Re(alpha) > (p-1)/2 $

以及

$ Gamma_p(alpha) = integral_(Z > O) abs(Z)^(alpha - (p+1)/2) exp(-tr(Z)) upright(d)Z, quad Re(alpha) > (p-1)/2 $
其中，$tr(dot)$ 表示 $dot$ 的迹，而 $Z$ 是 $p times p$ 实正定矩阵。

设 $tilde(X)$ 是复数域中秩为 $p$ 的 $p times q$ 矩阵，$p <= q$，其元素为互不相同的复标量。令 $tilde(Y) = tilde(X) tilde(X)^ast > O$（厄米正定矩阵），其中 $tilde(X)^ast$ 是 $tilde(X)$ 的共轭转置。通过涉及具有实正对角元素的下三角矩阵和唯一半酉矩阵的变换，并对与半酉矩阵相对应的微分元素进行积分，可得如下关系：

$ upright(d)tilde(X) = ((pi^(p q)))/(( tilde(Gamma)_p(q))) abs(det(tilde(Y)))^(q-p) upright(d)tilde(Y) $
其中，例如，复矩阵值伽马函数定义为：

$ tilde(Gamma)_p(alpha) = pi^(p(p-1)/2) Gamma(alpha) Gamma(alpha - 1) dots.c Gamma(alpha - p + 1), quad Re(alpha) > p - 1 $

以及

$ tilde(Gamma)_p(alpha) = integral_(tilde(Z) > O) abs(det(tilde(Z)))^(alpha-p) exp(-tr(tilde(Z))) upright(d)tilde(Z) $
其中，$tilde(Z)$ 是 $p times p$ 厄米正定矩阵。
== 5.6 实矩阵变量情形

继续计算式（5.45）中的积分。对于一个 $1 times p$ 的矩阵，我们可以应用引理 5.1，将 $y=X'X$，并把 $X'X$ 看作该 $1 times p$ 矩阵。于是，

#eqn("5.46")[$ dif X = (pi^(p/2))/(Gamma(p/2)) y^(p/2-1) dif y $]

因此，

#eqn("5.47")[$ I_(a,b)(delta,rho) = (pi^(p/2))/(Gamma(p/2)) integral_0^infinity y^(gamma+p/2-1) exp(-a y^delta - b y^(-rho)) dif y $]

现在，与前面各节中的积分进行比较，唯一的变化是其中的 $gamma$ 被 $gamma+p/2$ 所替代。因此，可以直接利用前面各节的结果得到显式表达式，进一步讨论从略。

现在，对于实数域中的一个 $p times 1$ 向量 $X$，考虑下列扩展积分。当 $q_1>1$、$q_2>1$ 时，将它们分别记为 $I_1$、$I_2$ 和 $I_3$：

#eqn("5.48")[$ I_1 = integral_X [X'X]^gamma [1+a(q_1-1)(X'X)^delta]^(-1/(q_1-1)) exp(-b(X'X)^(-rho)) dif X $]

#eqn("5.49")[$ I_2 = integral_X [X'X]^gamma exp(-a(X'X)^delta) [1+b(q_2-1)(X'X)^(-rho)]^(-1/(q_2-1)) dif X $]

#eqn("5.50")[$ I_3 = integral_X [X'X]^gamma [1+a(q_1-1)(X'X)^delta]^(-1/(q_1-1)) [1+b(q_2-1)(X'X)^(-rho)]^(-1/(q_2-1)) dif X $]

再次令 $y=X'X$，则由上面的式（5.46）可得到微分元。因此，在式（5.48）–（5.50）中会出现乘法因子 $(pi^(p/2))/(Gamma(p/2))$，参数 $gamma$ 变为 $gamma+p/2-1$，而 $X'X$ 被 $y$ 所替代。于是，式（5.48）–（5.50）就变成了前面各节中相应的积分，进一步讨论从略。


令 $X=(x_(j k))$ 为实数域中一个秩为 $p$ 的 $p times q$ 矩阵，其中 $p<=q$，其元素 $x_(j k)$ 是 $p q$ 个互不相同的实标量变量。于是，

#eqn("5.51")[$ tr(X X') = sum_(j=1)^p sum_(k=1)^q x_(j k)^2 $]

这是因为对于任意实矩阵 $A=(a_(j k))$，都有 $tr(A A')=tr(A'A)$，即为 $A A'$ 中所有元素的平方和。现在，将式（5.46）看作来自一个 $1 times p q$ 向量 $U$，使得 $U U'$ 是式（5.46）中的平方和。因此，我们可以使用上一节关于实向量变量情形的结果。这里的变量数为 $p q$，而不是上一节中的 $p$ 个变量。于是，

#eqn("5.52")[$ dif X = (pi^(p q/2))/(Gamma(p q/2)) y^(p q/2-1) dif y, quad y=tr(X X') $]

对于实数域中一个秩为 $p$ 且 $p<=q$ 的 $p times q$ 矩阵，令

#eqn("5.53")[$ M_(a,b)(delta,rho) = integral_X [tr(X X')]^gamma exp(-a[tr(X X')]^delta-b[tr(X X')]^(-rho)) dif X $]

#eqn("5.54")[$ = (pi^(p q/2))/(Gamma(p q/2)) integral_0^infinity y^(gamma+p q/2-1) exp(-a y^delta-b y^(-rho)) dif y $]

其中 $y=tr(X X')$，$a>0$，$b>0$，$delta>0$，$rho>0$。式（5.54）中的积分可以由相应的实标量变量情形得到，只需将 $gamma$ 替换为 $gamma+p q/2$，因此进一步讨论从略。

如果存在含行列式的乘法因子，例如 $|X X'|^gamma$，以及迹因子 $[tr(X X')]^eta$，那么式（5.53）中的积分就变得相当一般。我们能否计算这种扩展的贝塞尔积分或反应率概率积分？下面将对此进行探讨。

== 5.7 最一般的实矩阵变量情形

再次考虑一个实数域中的 $p times q$ 矩阵，其中 $p<=q$，秩为 $p$，元素为 $p q$ 个互不相同的实标量变量。对于 $delta>0$、$rho>0$、$a>0$、$b>0$、$Re(gamma)>(p-1)/2$、$Re(eta)>0$，考虑积分

#eqn("5.55")[$ M_(a,b)(delta,rho;gamma,eta) = integral_X |X X'|^gamma [tr(X X')]^eta exp(-a[tr(X X')]^delta-b[tr(X X')]^(-rho)) dif X $]

注意，尽管 $X X'$ 的元素由 $p q$ 个实标量变量构成，但 $Y=X X'$ 是对称正定矩阵，其中只有 $p(p+1)/2$ 个互不相同的实标量变量。令 $k=p(p+1)/2$。通过从 $X$ 变换到 $Y=X X'$，再从 $Y$ 变换到 $T$，可以将微分元 $dif X$ 变换为微分元 $dif T$，其中 $T$ 是对角元为正的下三角矩阵。或者，也可以直接从 $X$ 变换到 $T$，利用 Mathai（1997）的另一个结果。下面陈述该结果，但不予证明。

*引理 5.2* 令 $X=(x_(j k))$ 为实数域中一个秩为 $p$ 且 $p<=q$ 的 $p times q$ 矩阵，其元素 $x_(j k)$ 为 $p q$ 个互不相同的实标量变量。令 $T$ 为对角元 $t_(j j)$ 均为正的下三角矩阵。令 $U$ 为满足 $U U'=I_p$ 的唯一半正交矩阵。令 $X=T U$。通过规定每一行中的第一个非零元素为正，可以唯一确定 $U$。于是，

#eqn("5.56")[$ X=T U,quad U U'=I_p quad arrow.r quad dif X = (pi^(p q/2))/(Gamma_p(q/2)) product_(j=1)^p t_(j j)^(q-j) dif T $]

在相应的复数情形中，$tilde(X)$ 是复数域中一个秩为 $p$ 且 $p<=q$ 的 $p times q$ 矩阵；$tilde(T)$ 是复数域中的下三角矩阵，其对角元 $t_(j j)$ 为实数且为正；$tilde(U)$ 是满足 $tilde(U) tilde(U)^ast = I_p$ 的唯一半酉矩阵。于是，

#eqn("5.57")[$ tilde(X)=tilde(T)tilde(U),quad tilde(U)tilde(U)^ast=I_p quad arrow.r quad dif tilde(X) = (pi^p q)/(tilde(Gamma)_p(q)) product_(j=1)^p t_(j j)^(2(q-j)+1) dif tilde(T) $]

现在继续计算式（5.55）中的积分。注意，在实数情形下，

$ |X X'| = product_(j=1)^p t_(j j)^2, quad tr(X X')=tr(T T')=sum_(j>=r) t_(j r)^2 $

而在复数情形下，$tilde(t)_(j r)=t_(j r 1)+i t_(j r 2)$，$i=sqrt(-1)$，其中 $t_(j r 1)$ 和 $t_(j r 2)$ 是实标量变量，于是

$ |tilde(t)_(j r)|^2=t_(j r 1)^2+t_(j r 2)^2 $

令 $t_(j r)$ 的总数为 $k$。那么，在实数情形下，$k=p(p+1)/2$；在复数情形下，$k=p^2$。通过一般的极坐标变换，可以将 $T$ 或 $tilde(T)$ 中所有实元素的平方和化为单个标量 $r^2$，其中 $r$ 是极半径。下面将以引理的形式陈述该变换及其相应的雅可比行列式，但不予证明。有关证明和其他细节，参见 Mathai（1997）。

*引理 5.3* 令 $x_1,dots,x_k$ 为实标量变量，满足 $-infinity<x_j<infinity$，$j=1,dots,k$。考虑将其变换为 $r$ 和 $theta_j$ 的下列变换：

$ x_1 = r sin theta_1 $

$ x_2 = r cos theta_1 sin theta_2 $

$ x_j = r cos theta_1 dots cos theta_(j-1) sin theta_j,quad j=1,dots,k-2,quad -pi/2<theta_j<=pi/2 $

$ x_(k-1) = r cos theta_1 dots cos theta_(k-1),quad -pi<theta_(k-1)<=pi $
然后，
$upright(d)x_1 and dots  upright(d)x_k=r^(k-1) product_(j=1)^(k-1) |cos theta_j|^(k-1-j)  upright(d)r and  upright(d)theta_1 and dots and  upright(d)theta_(k-1)$
现在，将引理 5.3 应用于式（5.56）中的 $t_(j k)$。于是，在实数情形下，
$|X X'|^gamma=|T T'|^gamma=product_(j=1)^k (t_(j j)^2)^gamma$引理 5.2 给出的雅可比部分为 $product_(j=1)^k t_(j j)^(q-j)$，因此
$|X X'|^gamma  upright(d)X=|T T'|^gamma  upright(d)T=product_(j=1)^k (t_(j j)^2)^(gamma+q/2-j/2)  upright(d)T$从而该乘积产生的 $r^2$ 为

#eqn("5.58")[$ product_(j=1)^p (r^2)^(gamma+q/2-j/2) = (r^2)^(p(gamma+q/2)-p(p+1)/4). $]

由 $t_(j k)$ 产生的 $r^2$ 总数为
$p(gamma+q/2)-p(p+1)/4+eta+p(p+1)/4-1/2=p(gamma+q/2)+eta-1/2$由含有 $|T T'|$ 的因子和雅可比部分产生的 $theta_j$ 乘积，已在 M a t h a i（2003）中积分求出，其结果记为 $I_theta$，如下：

#eqn("5.59")[$ I_theta = (2 Gamma_p(gamma+q/2))/(Gamma(p(gamma+q/2))), quad Re(gamma)>-q/2+(p-1)/2. $]

于是，式（5.55）中的积分（其中 $u=upright(tr)(X X')$）为：

#eqn("5.60")[$ M_(a,b)(delta,rho;gamma,eta) &= integral_X |X X'|^gamma u^eta exp(-a u^delta-b u^(-rho)) upright(d)X \ &= (2 Gamma_p(gamma+q/2))/(Gamma(p(gamma+q/2))) integral_(r=0)^infinity (r^2)^(p(gamma+q/2)+eta-1/2) \ &quad times exp(-a(r^2)^delta-b(r^2)^(-rho)) upright(d)r \ &= (Gamma_p(gamma+q/2))/(Gamma(p(gamma+q/2))) integral_(y=0)^infinity y^(p(gamma+q/2)+eta-1) \ &quad times exp(-a y^delta-b y^(-rho)) upright(d)y. $]

现在，只需利用上一节中的结果，对上式（5.60）中的 $y$ 积分进行计算，即可得到式（5.55）中的积分。

== 5.8 复多元情形下的广义反应率积分

现在，我们研究反应率积分和一般贝塞尔积分向复数域的推广。首先考虑向量情形，然后考虑矩阵变量情形。设 $tilde(X)$ 是复数域中的一个 $p times 1$ 向量，其元素为 $p$ 个互异的复标量变量 $tilde(x)_j$。于是，

$ tilde(X)^ast tilde(X) = |tilde(x)_1|^2 + dots + |tilde(x)_p|^2 = (x_(11)^2 + x_(12)^2) + dots + (x_(p 1)^2 + x_(p 2)^2) $

其中，$tilde(x)_j=x_(j 1)+i x_(j 2)$，$i=sqrt((-1))$，而 $x_(j 1)$ 和 $x_(j 2)$ 是实标量变量。考虑变换 $y=tilde(X)^ast tilde(X)$。注意，这里的 $y$ 也是实数，并且它包含 $2p$ 个实标量变量的平方和，而相应实数情形中只有 $p$ 个变量的平方和。对 $y$ 应用引理 5.1，可得

#eqn("5.61")[$ upright(d)tilde(X) = (pi^(2p/2))/(Gamma(2p/2)) y^(2p/2-1) upright(d)y = (pi^p)/(Gamma(p)) y^(p-1) upright(d)y。 $]

考虑如下积分。尽管该积分取实值，但为将其与相应的实数情形区分开来，我们使用波浪号表示：

#eqn("5.62")[$ tilde(I)_(a,b)(delta,rho) &= integral_(tilde(X)) [tilde(X)^ast tilde(X)]^gamma exp(-a[tilde(X)^ast tilde(X)]^delta -b[tilde(X)^ast tilde(X)]^(-rho)) upright(d)tilde(X) \ &= (pi^p)/(Gamma(p)) integral_(y=0)^infinity y^(gamma+p-1) exp(-a y^delta-b y^(-rho)) upright(d)y. $]

现在，可以利用第 5.1–5.3 节中的方法计算式（5.62）中的积分。与实数情形一样，我们也可以考虑路径扩展模型；这些模型都可以先作上述式（5.61）中的变换，然后利用第 5.1–5.3 节中的方法求解。因此，这里仅列出路径形式。为简便起见，令 $y=tilde(X)^ast tilde(X)$，并在 $q_1>1$、$q_2>1$ 时将它们分别记为 $tilde(I)_1$、$tilde(I)_2$ 和 $tilde(I)_3$：

#eqn("5.63")[$ tilde(I)_1 = integral_(tilde(X)) y^(gamma+p-1) [1+a(q_1-1)y^delta]^(-1/(q_1-1)) exp(-b y^(-rho)) upright(d)tilde(X) $]

#eqn("5.64")[$ tilde(I)_2 = integral_(tilde(X)) y^(gamma+p-1) exp(-a y^delta) [1+b(q_2-1)y^(-rho)]^(1/(q_2-1)) upright(d)tilde(X) $]

#eqn("5.65")[$ tilde(I)_3 = integral_(tilde(X)) y^(gamma+p-1) [1+a(q_1-1)y^delta]^(-1/(q_1-1)) [1+b(q_2-1)y^(-rho)]^(-1/(q_2-1)) upright(d)tilde(X). $]

注意，在式（5.63）和式（5.64）中各有三种情形，即 $q_1>1$、$q_1<1$、$q_1 arrow.r 1$，以及 $q_2>1$、$q_2<1$、$q_2 arrow.r 1$；而在式（5.65）中共有九种情形。

== 5.9 复矩阵变量情形

设 $tilde(X)$ 是复数域中一个秩为 $p$ 的 $p times q$ 矩阵，其中 $p<=q$，其元素为 $p q$ 个互异的复标量变量。则 $tilde(Y)=tilde(X)tilde(X)^ast$ 是厄米正定矩阵。注意，

#eqn("5.66")[$ tr(tilde(X) tilde(X)^ast) = sum_(j=1)^p sum_(k=1)^q |tilde(x)_(j k)|^2 = sum_(j=1)^p sum_(k=1)^q (x_(j k 1)^2+x_(j k 2)^2). $]

其中，$tilde(x)_(j k)=x_(j k 1)+i x_(j k 2)$，$i=sqrt((-1))$，而 $x_(j k 1)$ 和 $x_(j k 2)$ 是实标量变量。因此，在上式（5.66）中有 $2p q$ 个实标量变量的平方和，而相应的实数情形中只有 $p q$ 个。考虑变换 $y=tr(tilde(X) tilde(X)^ast)$。于是，可以对一个 $1 times 2p q$ 的实向量应用引理 5.1，从而得到：

#eqn("5.67")[$ y=tr(tilde(X) tilde(X)^ast) arrow.r upright(d)tilde(X) = (pi^(2p q/2))/(Gamma(2p q/2)) y^(2p q/2-1) upright(d)y = (pi^(p q))/(Gamma(p q)) y^(p q-1) upright(d)y。 $]

现在，对于复数域中秩为 $p$ 的 $p times q$ 矩阵（$p<=q$），考虑下列积分的计算：

#eqn("5.68")[$ tilde(bold(I))_1 &= integral_(tilde(X)) [tr(tilde(X) tilde(X)^ast)]^gamma exp(-a[tr(tilde(X) tilde(X)^ast)]^delta -b[tr(tilde(X) tilde(X)^ast)]^(-rho)) upright(d)tilde(X) \ &= (pi^(p q))/(Gamma(p q)) integral_(y=0)^infinity y^(gamma+p q-1) exp(-a y^delta-b y^(-rho)) upright(d)y. $]

现在，可以利用第 5.1–5.3 节中的方法计算式（5.68）中的积分。

== 5.10 复矩阵变量情形下的最一般形式

设 $tilde(X)=(tilde(x)_(j k))$ 是复数域中秩为 $p$ 的 $p times q$ 矩阵，其中 $p<=q$，其元素为 $p q$ 个互异的复标量变量。则
$tilde(X)tilde(X)^ast=tilde(Y)>O$（厄米正定矩阵）。考虑积分

#eqn("5.69")[$ tilde(M)_1 &= integral_(tilde(X)) |det(tilde(X) tilde(X)^ast)|^gamma [tr(tilde(X) tilde(X)^ast)]^eta \ &quad times exp(-a[tr(tilde(X) tilde(X)^ast)]^delta -b[tr(tilde(X) tilde(X)^ast)]^(-rho)) upright(d)tilde(X). $]

考虑变换 $tilde(X) = tilde(T) tilde(U)$，其中 $tilde(T)$ 是一个对角元素为实数且为正的 $p times p$ 下三角矩阵，$tilde(U)$ 是一个唯一的 $p times q$ 半酉矩阵，满足 $tilde(U) tilde(U)^ast = I_p$。对对应于 $tilde(U)$ 的微分元素积分后，可得以下结果，另见引理 5.2：

#eqn("5.70")[$ tilde(X) = tilde(T) tilde(U) arrow.r upright(d) tilde(X) = (pi^(p q))/(tilde(Gamma)_p(q)) (product_(j=1)^p t_(j j)^(2(q-j)+1)) upright(d) tilde(T) $]

注意，

#eqn("5.71")[$ tr(tilde(T) tilde(T)^ast) = sum_(j=1)^p t_(j j)^2 + sum_(j>k) |tilde(t)_(j k)|^2 $]

其中 $|tilde(t)_(j k)|^2 = t_(j k 1)^2 + t_(j k 2)^2$，$tilde(t)_(j k) = t_(j k 1) + i t_(j k 2)$，$i = sqrt((-1))$，而 $t_(j k 1)$ 和 $t_(j k 2)$ 是实标量变量。因此，$tr(tilde(T) tilde(T)^ast)$ 中实标量变量的平方项总数为 $p + 2 (p(p-1))/(2) = p^2$。按照引理 5.3 的记号，复数情形下 $k = p^2$，实数情形下 $k = p(p+1)/2$。于是，根据引理 5.3 中的一般极坐标变换，记复标量变量为 $tilde(x)_1, dots, tilde(x)_(p^2)$，有：

#eqn("5.72")[$ upright(d) tilde(x)_1 and dots and upright(d) tilde(x)_(p^2) = r^(p^2-1) (product_(j=1)^(p^2-1) |cos(theta_j)|^(p^2-j-1)) upright(d)r and upright(d)theta_1 and dots and upright(d)theta_(p^2-1) $]

并且

$tr(tilde(T) tilde(T)^ast) = r^2$
正弦和余弦项 $theta_j$ 来自行列式 $|det(tilde(T) tilde(T)^ast)|$；关于这些 $theta_j$ 的函数的积分，Mathai（2003）已分别对实数和复数情形求得。复数情形下的结果如下，记为 $tilde(I)_theta$：

#eqn("5.73")[$ tilde(I)_theta = (2 tilde(Gamma)_p(gamma+q))/(Gamma(p(gamma+q))), quad Re(gamma) > -q+p-1. $]

在复数情形下，合并所有 $r^2$ 的因子后，得到 $(r^2)^(p(gamma+q)+eta-1/2)$。于是，式（5.69）中的积分化为：

#eqn("5.74")[$ & integral_(tilde(X)) |det(tilde(X) tilde(X)^ast)|^gamma [tr(tilde(X) tilde(X))]^eta \ &quad times exp(-a (tr(tilde(X) tilde(X)^ast))^delta - b (tr(tilde(X) tilde(X)^ast))^(-rho)) upright(d) tilde(X) \ &= (2 tilde(Gamma)_p(gamma+q))/(Gamma(p(gamma+q))) integral_r (r^2)^(p(gamma+q)+eta-1/2) exp(-a (r^2)^delta - b (r^2)^(-rho)) upright(d)r \ &= (tilde(Gamma)_p(gamma+q))/(Gamma(p(gamma+q))) integral_(u=0)^infinity u^(p(gamma+q)+eta-1) exp(-a u^delta - b u^(-rho)) upright(d)u. $]

这是复数情形下该积分的最一般形式。关于 $u$ 的积分可使用 5.1–5.3 节中的方法求解。

== 5.11 通过优化 Mathai 熵得到的反应率概率积分

一个方案（由一组互斥且完备的事件及其相应概率构成）中不确定性的基本度量是香农熵，其定义如下：第一个表达式适用于离散分布，第二个适用于实标量随机变量 $x$ 的密度函数 $f(x)$，二者均记为 $S(f)$：

#eqn("5.75")[$ S(f) = -c sum_(j=1)^k p_j ln p_j, quad p_j > 0, j=1, dots, k, p_1 + dots + p_k = 1 \ S(f) = -c integral_x f(x) ln f(x) upright(d)x $]

其中 $c$ 是常数。这个基本的香农熵可沿多个方向推广。一种 $alpha$-广义熵是 Havrda-Charvat 熵，记为 $H_alpha(f)$，其定义为：

#eqn("5.76")[$ H_alpha(f) = (integral_x [f(x)]^alpha upright(d)x - 1)/(2^(1-alpha)-1), quad alpha != 1. $]

$H_alpha(f)$ 的一种变体是 Tsallis 熵 $T_alpha(f)$，定义为：

#eqn("5.77")[$ T_alpha(f) = (integral_x [f(x)]^alpha upright(d)x - 1)/(1-alpha), quad alpha != 1. $]

Mathai 熵也是 $H_alpha(f)$ 的一种变体，记为 $M_alpha(f)$，定义为：

#eqn("5.78")[$ M_alpha(f) = (integral_X [f(X)]^(1+(a-alpha)/eta) upright(d)X - 1)/(alpha-a), quad alpha != a, eta > 0. $]

其中，$a$ 是固定的锚定点，$alpha$ 是感兴趣的参数，$alpha$ 与 $a$ 之间的偏差以 $eta$ 为单位衡量。这里，$f(X)$ 是定义在 $X$ 上的实值标量函数，对定义域中的所有 $X$ 均满足 $f(X) >= 0$，且 $integral_X f(X) upright(d)X = 1$。它称为密度函数，其中 $X$ 可以是实数或复数域中的标量、向量、矩阵，或者矩阵序列。因此，式（5.78）是一个非常一般的概念。它也可以写成期望值形式，即

$M_alpha(f) = E[((f(X))^((a-alpha)/eta)-1)/(alpha-a)] = (E[(f(X))^((a-alpha)/eta)]-1)/(alpha-a), quad alpha != a, eta > 0.$

注意，当 $alpha arrow.r a$ 时，$M_alpha(f) arrow.r S(f)$，即香农熵。因此，$M_alpha(f)$ 是一种 $alpha$-广义香农熵。类似地，当 $alpha arrow.r 1$ 时，$H_alpha(f) arrow.r S(f)$ 且 $T_alpha(f) arrow.r S(f)$。因此，$H_alpha(f)$ 和 $T_alpha(f)$ 也都是 $alpha$-广义香农熵。现在考虑在以下两个矩型约束下优化 Mathai 熵 $M_alpha(f)$，并先取 $x$ 为实标量变量：

#eqn("5.79")[$ (i): quad E[x^gamma exp(-b_1 x^(-rho))]^((a-alpha)/eta) = "给定"; quad (i i): quad E[(x^gamma exp(-b_1 x^(-rho)))^((a-alpha)/eta) x^delta] = "给定". $]

其中 $b_1 > 0$、$rho > 0$、$delta > 0$、$Re(gamma) > 0$，$E[dot]$ 表示 $dot$ 的期望值。

若使用变分法在上述式（5.79）的约束下优化 $M_alpha(f)$，则欧拉方程如下，其中 $lambda_1$ 和 $lambda_2$ 是拉格朗日乘子：

$partial/(partial f) [f^(1+(a-alpha)/eta) - lambda_1 (x^gamma exp(-b_1 x^(-rho)))^((a-alpha)/eta) f - lambda_2 ((x^gamma exp(-b_1 x^(-rho)))^((a-alpha)/eta) x^delta f)] = 0 arrow.r \ f^((a-alpha)/eta) = lambda_3 [x^gamma exp(-b_1 x^(-rho))]^((a-alpha)/eta) [1 + lambda_4 x^delta] arrow.r \ f = lambda_5 x^gamma exp(-b_1 x^(-rho)) [1 + lambda_6 x^delta]^(eta/(a-alpha))$

其中 $lambda_3$ 至 $lambda_6$ 是一些常数。考虑 $alpha < a$ 的情形。由于 $eta > 0$，指数 $eta/(a-alpha) > 0$。若要使 $f$ 对所有可能的 $a$、$alpha$ 和 $eta$（满足 $alpha < a$、$eta > 0$）均保持为密度函数，则 $lambda_6$ 必须为负数。令 $lambda_6 = -b(a-alpha)$，其中 $b > 0$、$alpha < a$，并令 $c_1$ 为相应的归一化常数，将所得密度记为：

#eqn("5.80")[$ f_1(x) = c_1 x^gamma exp(-b_1 x^(-rho)) [1-b(a-alpha)x^delta]^(eta/(a-alpha)), quad alpha < a, b_1 > 0, b > 0, eta > 0. $]

其条件为 $1-b(a-alpha)x^delta > 0$、$delta > 0$、$rho > 0$、$Re(gamma) > 0$。当 $alpha > a$ 时，$a-alpha = -(alpha-a)$，于是 $f_1(x)$ 转化为函数

#eqn("5.81")[$ f_2(x) = c_2 x^gamma exp(-b_1 x^(-rho)) [1+b(alpha-a)x^delta]^(-eta/(alpha-a)), quad alpha > a. $]

其中 $b > 0$、$b_1 > 0$、$delta > 0$、$rho > 0$、$eta > 0$、$Re(gamma) > 0$。当 $alpha arrow.r a$ 时，$f_1(x)$ 和 $f_2(x)$ 都趋于

#eqn("5.82")[$ f_3(x) = c_3 x^gamma exp(-b_1 x^(-rho)) exp(-b eta x^delta). $]

其中 $b_1 > 0$、$b > 0$、$delta > 0$、$rho > 0$、$eta > 0$、$Re(gamma) > 0$；$c_1$、$c_2$、$c_3$ 分别是相应的归一化常数。
== 5.12 实数域和复数域中的多元密度

设 $X$ 是由实标量变量 $x_j$ 构成的 $p times 1$ 向量，$X^prime=[x_1, dots, x_p]$，于是 $u=X^prime X=x_1^2+dots+x_p^2$。若 $tilde(X)$ 是复数域中的 $p times 1$ 向量，且 $tilde(X)^prime=[tilde(x)_1,dots,tilde(x)_p]$，其中 $tilde(x)_j=x_(j 1)+i x_(j 2)$，$i=sqrt((-1))$，$x_(j 1),x_(j 2)$ 是实标量，则 $j=1,dots,k$。令 $tilde(u)=tilde(X)^ast tilde(X)$，其中 $tilde(X)^ast$ 是 $tilde(X)$ 的共轭转置。于是，当 $tilde(X)$ 属于复数域时，$tilde(u)=(x_(11)^2+x_(12)^2)+dots+(x_(p 1)^2+x_(p 2)^2)$，即 $2p$ 个实标量的平方和。

在 $M_alpha(f)$ 中，令 $X$ 为实数域中的 $p times 1$ 向量。将（5.79）的约束条件（i）和（ii）中的 $x$ 替换为 $u$ 后，（5.80）—（5.82）中的 $f_j(x)$ 便相应地变为关于 $X$ 的密度。例如，实标量情形下的 $f_1(x)$ 变为

#eqn("5.83")[$ f_1(X)=C_1 u^gamma upright(e)^(-b_1 u^(-rho))[1-b(a-alpha)u^delta]^(eta/(a-alpha)), quad alpha<a $]

其中 $1-b(a-alpha)u^delta>0$，$b>0$，$b_1>0$，$eta>0$，$delta>0$，$rho>0$，$Re(gamma)>0$，$alpha<a$，且 $u=X^prime X$。因此，上述（5.83）中的 $f_1(X)$ 是路径密度在 $alpha<a$ 情形下的实多元扩展。我们可以得到 $alpha>a$ 时的 $f_2(X)$，以及 $alpha arrow.r a$ 时的 $f_3(X)$。

现在，将（5.79）的约束条件（i）和（ii）中的 $x$ 替换为 $tilde(u)=tilde(X)^ast tilde(X)$，其中 $tilde(X)$ 是复数域中的 $p times 1$ 向量。这样便可得到与（5.80）—（5.82）相应的密度。例如，$alpha>a$ 情形下的密度记为 $f_2(tilde(X))$，其形式如下：

#eqn("5.84")[$ f_2(tilde(X))=tilde(C)_2 tilde(u)^gamma upright(e)^(-b_1 tilde(u)^(-rho))[1+b(alpha-a)tilde(u)^delta]^(-eta/(alpha-a)), quad alpha>a $]

其中 $delta>0$，$rho>0$，$b>0$，$b_1>0$，$Re(gamma)>0$，$eta>0$。

== 5.13 实数域和复数域中的矩阵变量密度

设 $X$ 是实数域中秩为 $p$ 的 $p times q$ 矩阵，且 $p<=q$。令 $u=tr(X X^prime)$。为方便起见，我们仍使用符号 $u$。注意，$X X^prime>O$（正定）。将（5.79）的约束条件（i）和（ii）中的 $x$ 替换为 $u=tr(X X^prime)$。对 Mathai 熵 $M_alpha(f)$ 进行优化后，便得到三个密度，记为 $f_j(X)$，$j=1,2,3$；此时 $X$ 是实数域中秩为 $p$ 的 $p times q$ 矩阵，且 $p<=q$。例如，此情形下的 $f_2(X)$ 如下，其中归一化常数仍记为 $C_2$：

#eqn("5.85")[$ f_2(X)=C_2 u^gamma upright(e)^(-b_1 u^(-rho))[1+b(alpha-a)u^delta]^(-eta/(alpha-a)), quad alpha>a $]

其中 $b > 0$、$b_1 > 0$、$delta > 0$、$rho > 0$、$eta > 0$、$Re(gamma) > 0$，且 $u = tr(X X')$。现在设 $tilde(X)$ 是复数域中秩为 $p$ 的 $p times q$ 矩阵，其中 $p <= q$。令 $tilde(u) = tr(tilde(X) tilde(X)^ast)$，其中 $tilde(X)^ast$ 是 $tilde(X)$ 的共轭转置。注意，这里的 $tilde(u)$ 同样是实数，为方便起见，我们仍用记号 $tilde(u)$ 表示它。现在，将（5.79）的约束条件（i）和（ii）中的 $x$ 替换为该 $tilde(u)$，然后对 Mathai 熵 $M_alpha(f)$ 进行优化。于是便得到与（5.80）—（5.82）相应的三个密度，例如，$f_3(tilde(X))$ 如下：

#eqn("5.86")[$ f_3(tilde(X))=tilde(C)_3 tilde(u)^gamma upright(e)^(-b_1 tilde(u)^(-rho)-b eta tilde(u)^delta). $]

其中 $delta > 0$、$rho > 0$、$b > 0$、$b_1 > 0$、$eta > 0$、$Re(gamma) > 0$，且 $tilde(u) = tr(tilde(X) tilde(X)^ast)$。这个 $f_3(tilde(X))$ 是复数域中与实标量情形下的（5.82）相对应的矩阵变量密度。类似地，可以对矩阵变量情形考虑各种约束，并通过优化 Mathai 熵得到 5.1—5.4 节中考虑的所有密度。为限制篇幅，我们在此停止关于通过熵优化构造密度的讨论。

== 5.14 涉及其他函数的梅林卷积

在 5.1—5.7 节中，我们讨论了反应率概率积分及其推广和扩展。这些积分也可以看作基本贝塞尔积分及其推广和路径扩展；还可以看作由伽马函数、广义伽马函数及广义伽马密度这些基本函数构成的乘积的梅林卷积。我们没有研究涉及广义伽马函数之比的梅林卷积，因为我们关注的是基本反应率概率积分的推广。本节将考察其中一个函数属于第一类 beta 函数的情形。用统计密度来表述，我们将考察一个乘积的梅林卷积，其中一个密度是第一类 beta 密度。

设 $x_1>0,x_2>0$ 是两个实标量变量，相应函数分别为 $f_1(x_1)$ 和 $f_2(x_2)$，其联合函数为乘积 $f_1(x_1)f_2(x_2)$。令

#eqn("5.87")[$ f_1(x_1)=c (1)/(Gamma(alpha)) x_1^gamma(1-x_1)^(alpha-1), quad 0<=x_1<=1 $]

其中 $Re(alpha)>0$，$Re(gamma)>-1$。当 $f_1(x_1)$ 是统计密度时，$c=Gamma(gamma+1+alpha)/Gamma(gamma+1)$。按照通常记号，该密度是参数为 $(gamma+1,alpha)$ 的实标量第一类 beta 密度。令第二个函数 $f_2(x_2)=f(x_2)$，它可以是任意函数；若考虑统计密度，则它可以是任意密度。令 $u=x_1x_2$，并以 $g(u)$ 表示与 $u$ 对应的函数。由乘积的梅林卷积性质可得

#eqn("5.88")[$ g(u)&=integral_v (1)/(v) f_1(u/v)f_2(v) upright(d)v = c (1)/(Gamma(alpha)) (u/v)^gamma (1-u/v)^(alpha-1) f(v) upright(d)v \ &= c u^gamma/(Gamma(alpha)) integral_(v>u>0) v^(-gamma-alpha)(v-u)^(alpha-1) f(v) upright(d)v = c K_(2,gamma,u)^(-alpha)(f) $]

其中 $K_(2,gamma,u)^(-alpha)(f)$ 是实标量情形下第二类埃尔德伊-科贝尔分数阶积分，其阶为 $alpha$，参数为 $gamma$。因此，只需将基本函数改为第一类 beta 形式，并令 $f_2(x_2)$ 为一般函数，就能得到第二类分数阶积分。Mathai（2009）指出，若将第一个函数 $f_1(x_1)$ 取为

$f_1(x_1)=phi(x_1)/(Gamma(alpha))(1-x_1)^(alpha-1)$，$Re(alpha)>0$

而将 $f_2(x_2)=f(x_2)$ 取为上述形式，则通过对 $phi(x_1)$ 作特定选择，可以得到各位作者在不同时期引入的实标量情形下的各种第二类分数阶积分定义。例如，若 $phi(x_1)=x_1^gamma$，便得到埃尔德伊-科贝尔分数阶积分；若 $phi(x_1)=x_1^(-alpha)$，则得到韦伊第二类分数阶积分。在此情形下，若 $v$ 有上界 $b$，即 $v<=b$，便得到黎曼-刘维尔第二类分数阶积分，等等。从（5.88）的推导可以看出，这种第二类分数阶积分也可以表示为一个常数乘以两个正实标量随机变量乘积的密度，其中一个密度是参数为 $(gamma+1,alpha)$ 的第一类 beta 密度，另一个是任意密度。

== 5.15 推广到实矩阵变量情形

设 $X_1>O$ 和 $X_2>O$ 是两个 $p times p$ 实正定矩阵，其元素各不相同，且均为实标量。相应的实值标量函数分别为 $f_1(X_1)$ 和 $f_2(X_2)$，联合函数为 $f_1(X_1)f_2(X_2)$。若 $X_1$ 和 $X_2$ 是矩阵变量实随机变量，相应密度为 $f_1(X_1)$ 和 $f_2(X_2)$，且联合函数是乘积 $f_1(X_1)f_2(X_2)$，则称 $X_1$ 和 $X_2$ 统计独立分布。考虑对称乘积 $U=X_2^(1/2)X_1X_2^(1/2)$，并令 $X_2=V$，其中 $X_2^(1/2)$ 是正定矩阵 $X_2>O$ 的对称正定平方根。根据 Mathai（1997），其雅可比为 $upright(d)X_1 and upright(d)X_2=|V|^(-(p+1)/2)upright(d)U and upright(d)V$。这涉及将对称矩阵变换为对称矩阵；为节省篇幅，我们没有将相应的雅可比列作引理。于是，与 $U$ 对应的函数仍记为 $g(U)$，其形式如下：

#eqn("5.89")[$ g(U)=integral_V |V|^(-(p+1)/2) f_1(V^(-1/2)U V^(-1/2))^gamma f_2(V) upright(d)V $]
令

#eqn("5.90")[$ f_1(X_1) = (1)/(Gamma_p(alpha)) |X_1|^gamma |I - X_1|^(alpha - (p+1)/2), quad O < X_1 < I, quad Re(alpha) > (p-1)/2 $]

并令 $f_2(X_2) = f(X_2)$，其中 $f$ 是任意函数。$O < X_1 < I$ 表示 $X_1 > O$、$I - X_1 > O$（二者均为正定矩阵），且在其他情况下 $f_1(X_1) = 0$。如实标量情形中所见，若乘以常数 $Gamma_p(gamma + (p+1)/2 + alpha) / Gamma_p(gamma + (p+1)/2)$，则 $f_1(X_1)$ 成为实矩阵变量的第一类贝塔密度。由式（5.89）和式（5.90）可得

#eqn("5.91")[$ g(U) = (1)/(Gamma_p(alpha)) integral_V |V|^(-(p+1)/2) |V^(-1/2) U V^(-1/2)|^gamma |I - V^(-1/2) U V^(-1/2)|^(alpha - (p+1)/2) f(V) upright(d)V \ = (|U|^gamma)/(Gamma_p(alpha)) integral_(V-U>O) |V|^(-alpha-gamma) |V-U|^(alpha-(p+1)/2) f(V) upright(d)V \ = K_(2,gamma,U)^(-alpha)(f) $]

其中 $K_(2,gamma,U)^(-alpha)(f)$ 是实矩阵变量情形下，阶数为 $alpha$、参数为 $gamma$ 的第二类埃尔德伊-科贝尔分数阶积分。由于当 $p=1$，即在实标量变量情形下，式（5.91）与第二类埃尔德伊-科贝尔分数阶积分相同，Mathai（2015）将式（5.91）定义为实矩阵变量情形下的第二类埃尔德伊-科贝尔分数阶积分。同样，在实矩阵变量情形下，若取
$f_1(X_1) = (1)/(Gamma_p(alpha)) phi(X_1) |I-X_1|^(alpha-(p+1)/2)$，其中 $O < X_1 < I$，则可以证明，通过选取特定的 $phi(X_1)$，能够得到若干作者为实标量变量情形引入的各种第二类分数阶积分定义的实矩阵变量版本。迄今尚无人定义这些矩阵变量版本。

== 5.16 复矩阵变量情形的推广

设 $tilde(X)_1 > O$ 和 $tilde(X)_2 > O$ 是复数域中两个 $p times p$ 的厄米正定矩阵，其相应函数分别为 $f_1(tilde(X)_1)$ 和 $f_2(tilde(X)_2$)，联合函数为 $f_1(tilde(X)_1) f_2(tilde(X)_2)$；其中 $f_1$ 和 $f_2$ 是定义在复数域矩阵自变量上的实值标量函数。令
$tilde(U) = tilde(X)_2^(1/2) tilde(X)_1 tilde(X)_2^(1/2)$，且 $tilde(V) = tilde(X)_2$，其中 $tilde(X)_2^(1/2)$ 是厄米正定矩阵 $tilde(X)_2$ 的厄米正定平方根。由 Mathai（1997）可得
$upright(d) tilde(X)_1 and upright(d) tilde(X)_2 = |det(tilde(V))|^(-p) upright(d) tilde(U) and upright(d) tilde(V)$。令

$f_1(tilde(X)_1) = (1)/(tilde(Gamma)_p(alpha)) |det(tilde(X)_1)|^gamma |det(I-tilde(X)_1)|^(alpha-p)$，其中 $O < tilde(X)_1 < I$，$Re(alpha) > p-1$，

并令其他情况下 $f_1(tilde(X)_1) = 0$，且令 $f_2(tilde(X)_2) = f(tilde(X)_2)$，其中 $f$ 是任意函数。于是，

#eqn("5.92")[$ & g(tilde(U)) = (1)/(tilde(Gamma)_p(alpha)) integral_(tilde(V)) |det(tilde(V))|^(-p) |det(tilde(V)^(-1/2) tilde(U) tilde(V)^(-1/2))|^gamma \ &quad times |det(I - tilde(V)^(-1/2) tilde(U) tilde(V)^(-1/2))|^(alpha-p) f(tilde(V)) upright(d)tilde(V) $]

#eqn("5.93")[$ = (|det(tilde(U))|^gamma)/(tilde(Gamma)_p(alpha)) integral_(tilde(V)-tilde(U)>O) |det(tilde(V))|^(-gamma-alpha) |det(tilde(V)-tilde(U))|^(alpha-p) f(tilde(V)) upright(d)tilde(V) $]

#eqn("5.94")[$ = tilde(K)_(2,gamma,tilde(U))^(-alpha)(f) $]

其中 $tilde(K)_(2,gamma,tilde(U))^(-alpha)(f)$ 是复矩阵变量情形下，阶数为 $alpha$、参数为 $gamma$ 的第二类埃尔德伊-科贝尔分数阶积分。Mathai（2013）在将分数阶微积分推广至复矩阵变量情形时，作了这样的定义。在实标量情形下，式（5.94）与第二类埃尔德伊-科贝尔分数阶积分一致。

== 5.17 比值的梅林卷积

先从实标量变量开始。设 $x_1 > 0$ 和 $x_2 > 0$ 是两个实标量正变量。乘积可以用两种不同方式定义：$u = x_1 x_2$、$v = x_2$，或 $v = x_1$。比值则有四种不同定义方式：$u_1 = x_1/x_2$ 且 $v = x_1$ 或 $v = x_2$，以及 $u_1 = x_2/x_1$ 且 $v = x_1$ 或 $v = x_2$。如下例所示，所有这些不同表示在不同学科中都可能对应不同的对象。令 $u_1 = x_2/x_1$ 且 $v = x_2$，于是 $x_2 = v$，$x_1 = v/u_1$，从而
$upright(d)x_1 and upright(d)x_2 = -v/u_1^2 upright(d)u_1 and upright(d)v$。将与 $u_1$ 对应的函数记为 $g_1(u_1)$，则

#eqn("5.95")[$ g_1(u_1) = integral_v (v)/(u_1^2) f_1(v/u_1) f_2(v) upright(d)v $]


令

$f_1(x_1) = (x_1^(gamma-1))/(Gamma(alpha)) (1-x_1)^(alpha-1)$，其中 $0 < x_1 < 1$、$Re(alpha) > 0$、$Re(gamma) > 0$，

并令 $f_2(x_2) = f(x_2)$，其中 $f$ 是任意函数。于是，

#eqn("5.96")[$ g_1(u_1) = (1)/(Gamma(alpha)) integral_v (v)/(u_1^2) (v/u_1)^(gamma-1) (1-v/u_1)^(alpha-1) f(v) upright(d)v \ = (u_1^(-alpha-gamma))/(Gamma(alpha)) integral_(0<v<u_1) v^gamma (u_1-v)^(alpha-1) f(v) upright(d)v \ = K_(1,gamma,u_1)^(-alpha)(f) $]

其中 $K_(1,gamma,u_1)^(-alpha)(f)$ 是实标量变量情形下，阶数为 $alpha$、参数为 $gamma$ 的第一类埃尔德伊-科贝尔分数阶积分。将 $f_1$ 乘以一个常数后，可得到实标量第一类贝塔密度；若 $f(x_2)$ 是任意密度，则式（ii）中的第一类分数阶积分是两个相互独立分布的实标量正随机变量之比的密度的常数倍。Mathai（2009）指出了这一联系。

== 5.18 实矩阵变量情形下比值的 M-卷积

设 $X_1 > O$ 和 $X_2 > O$ 是两个 $p times p$ 的实正定矩阵，其相应函数分别为 $f_1(X_1)$ 和 $f_2(X_2)$，联合函数为 $f_1(X_1) f_2(X_2)$。令 $U_1 = X_2^(1/2) X_1^(-1) X_2^(1/2)$，它是矩阵 $X_1$ 和 $X_2$ 的一个对称比值。令 $V = X_2$。由 Mathai（1997）可得
$upright(d)X_1 and upright(d)X_2 = |U_1|^(-(p+1)) |V|^((p+1)/2) upright(d)U_1 and upright(d)V$
令

$f_1(X_1) = (1)/(Gamma_p(alpha)) |X_1|^(gamma-(p+1)/2) |I-X_1|^(alpha-(p+1)/2)$，其中 $O < X_1 < I$，

且 $Re(alpha) > (p-1)/2$、$Re(gamma) > (p-1)/2$；

并令 $f_2(X_2) = f(X_2)$，其中 $f$ 是任意函数。于是，

#eqn("5.97")[$ g_1(U_1) = integral_V |U_1|^(-(p+1)) |V|^((p+1)/2) f_1(V^(1/2) U_1^(-1) V^(1/2)) f(V) upright(d)V \ = (1)/(Gamma_p(alpha)) integral_V |U_1|^(-(p+1)) |V|^((p+1)/2) |V^(1/2) U_1^(-1) V^(1/2)|^(gamma-(p+1)/2) \ |I - V^(1/2) U_1^(-1) V^(1/2)|^(alpha-(p+1)/2) f(V) upright(d)V \ = (|U_1|^(-gamma-alpha))/(Gamma_p(alpha)) integral_(U_1-V>O) |V|^gamma |U_1-V|^(alpha-(p+1)/2) f(V) upright(d)V \ = K_(1,gamma,U_1)^(-alpha)(f) $]
其中，$K_(1, gamma, U_1)^(-alpha)(f)$ 是实矩阵变量情形下，阶数为 $alpha$、参数为 $gamma$ 的第一类埃尔德伊-科贝尔分数阶积分。这一结果由 Mathai 在 2013—2016 年发表于《Linear Algebra and Its Applications》的一系列论文中确立，将分数阶微积分推广到了实域和复域中的矩阵变量情形。

== 5.19 复矩阵变量情形下的第一类分数阶积分

设 $tilde(X)_1 > O$ 和 $tilde(X)_2 > O$ 是复域中 $p times p$ 的厄米正定矩阵，分别具有相应的函数 $f_1(tilde(X)_1)$ 和 $f_2(tilde(X)_2)$，联合函数为 $f_1(tilde(X)_1) f_2(tilde(X)_2)$；其中，$f_1$ 和 $f_2$ 是复域中矩阵 $tilde(X)_1$ 和 $tilde(X)_2$ 的实值标量函数。考虑对称比值 $tilde(U)_1 = tilde(X)_2^(1/2) tilde(X)_1^(-1) tilde(X)_2^(1/2)$ 和 $tilde(V) = tilde(X)_2$，其中 $tilde(X)_2^(1/2)$ 是厄米正定矩阵 $tilde(X)_2 > O$ 的厄米正定平方根。根据 Mathai（1997），可得
$d tilde(X)_1 and d tilde(X)_2 = abs(det(tilde(U)_1))^(-2p) abs(det(tilde(V)))^p d tilde(U)_1 and d tilde(V)$
令

$f_1(tilde(X)_1) = 1/(tilde(Gamma)_p(alpha)) abs(det(tilde(X)_1))^(gamma-p) abs(det(I-tilde(X)_1))^(alpha-p), quad O < tilde(X)_1 < I$

其中 $Re(alpha) > p-1$、$Re(gamma) > p-1$；$O < tilde(X)_1 < I$ 表示 $tilde(X)_1 > O$ 且 $I-tilde(X)_1 > O$（二者均为厄米正定矩阵）。令 $f_2(tilde(X)_2) = f(tilde(X)_2)$，其中 $f$ 为任意函数。那么当 $Re(alpha) > p-1$ 时，与 $tilde(U)_1$ 对应的函数记为 $g_1(tilde(U)_1)$，其表达式如下：

#eqn("5.98")[$ g_1(tilde(U)_1) &= 1/(tilde(Gamma)_p(alpha)) integral_(tilde(V)) abs(det(tilde(V)))^p abs(det(tilde(U)_1))^(-2p) abs(det(tilde(V)^(1/2) tilde(U)_1^(-1) tilde(V)^(1/2)))^(gamma-p) \ &quad times abs(det(I-tilde(V)^(1/2) tilde(U)_1^(-1) tilde(V)^(1/2)))^(alpha-p) f(tilde(V)) upright(d)V \ &= abs(det(tilde(U)_1))^(-gamma-alpha)/(tilde(Gamma)_p(alpha)) integral_((tilde(U)_1-tilde(V))>O) abs(det(tilde(V)))^gamma abs(det(tilde(U)_1-tilde(V)))^(alpha-p) f(tilde(V)) upright(d)V \ &= tilde(K)_(1, gamma, tilde(U)_1)^(-alpha)(f) $]

其中，$tilde(K)_(1, gamma, tilde(U)_1)^(-alpha)(f)$ 是复域中阶数为 $alpha$、参数为 $gamma$ 的第一类埃尔德伊-科贝尔分数阶积分，定义见 Mathai（2013）。Mathai 和 Haubold（2018）的 Springer Brief 中简要概述了复域以及矩阵变量函数的分数阶微积分发展情况。因此，这里不再进一步讨论分数阶积分和分数阶导数。

== 参考文献

#reflist[
  #refitem(1)[Mathai, A.M.: A Handbook of Generalized Special Functions for Statistical and Physical Sciences. Oxford University Press, Oxford (1993)]
  #refitem(2)[Mathai, A.M.: Jacobians of Matrix Transformations and Functions of Matrix Argument. World Scientific Publishing, New York (1997)]
  #refitem(3)[Mathai, A.M.: An Introduction to Geometrical Probability: Distributional Aspects with Applications. Gordon and Breach, Amsterdam (1999)]
  #refitem(4)[Mathai, A.M.: A pathway to matrix-variate gamma and normal densities. Linear Algebr. Appl. 396, 317–328 (2005)]
  #refitem(5)[Mathai, A.M.: Fractional integrals in the matrix-variate case and connection to statistical distributions. Integr. Transform. Spec. Funct. 20(12), 871–882 (2009)]
  #refitem(6)[Mathai, A.M.: Generalized Krätzel integral and associated statistical distributions. Int. J. Math. Anal. 65(51), 2501–2510 (2012)]
  #refitem(7)[Mathai, A.M.: Fractional integral operators in the complex matrix-variate case. Linear Algebr. Appl. 439, 2901–2913 (2013). https://doi.org/10.1016/j.laa.2013.08.023]
  #refitem(8)[Mathai, A.M.: Fractional integral operators involving many matrix variables. Linear Algebr. Appl. 446, 196–215 (2014)]
  #refitem(9)[Mathai, A.M.: Fractional differential operators in the complex matrix-variate case. Linear Algebr. Appl. 478, 200–217 (2015)]
  #refitem(10)[Mathai, A.M.: Computational representation of the ultra gamma integral. J. Ramanujan Soc. Math. Math. Sci. 5(2), 39–46 (2016)]
  #refitem(11)[Mathai, A.M.: Mellin convolutions, statistical distributions and fractional calculus. Fract. Calc. Appl. Anal. 21(2), 376–398 (2018). https://doi.org/10.1515/fca-2018-0022]
  #refitem(12)[Mathai, A.M.: Some matrix-variate models applicable in different areas. Axioms 12, 931 (2023). https://doi.org/10.3390/axioms/12100.936]
  #refitem(13)[Mathai, A.M., Haubold, H.J.: Modern Problems in Nuclear and Neutrino Astrophysics. Akademie-Verlag, Berlin (1988)]
  #refitem(14)[Mathai, A.M., Haubold, H.J.: Erdélyi-Kober Fractional Integrals from a Statistical Perspective. Inspired by Neutrino Astrophysics, Springer Nature, Japan (2018)]
  #refitem(15)[Mathai, A.M., Haubold, H.J.: A versatile integral in astronomy and astrophysics. Axioms 618275, 8,122 (2019). https://doi.org/10.3390/axioms.8040/22]
  #refitem(16)[Mathai, A.M., Provost, S.B., Haubold, H.J.: Multivariate Statistical Analysis in the Real and Complex Domains. Springer Nature, Switzerland (2022)]
  #refitem(17)[Mathai, A.M., Saxena, R.K., Haubold, H.J.: The H-function: Theory and Applications. Springer, New York (2010)]
]
