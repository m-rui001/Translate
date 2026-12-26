#import "../template.typ": *

= 第 5 章　频散

#align(center)[#text(size: 9.5pt, fill: luma(90))[Mark F. Hamilton、Yurii A. Il’inskii、Evgenia A. Zabolotskaya] ]

== 5.1 引言

相速对频率的依赖关系称为频散。与光波在大多数光学介质中的强频散相比，无界均匀声学介质中的频散是一种微弱效应，通常可以忽略。例如，虽然频散伴随着由黏性和热传导引起的声衰减[频散与衰减通过 Kramers–Kronig 关系相联系；例如参见 Temkin (1990)]，但这种频散可以忽略，通常不予考虑。于是，热黏性流体中有限振幅声的传播可以由 Burgers 方程准确描述。然而，空气和海水中由分子弛豫引起的频散会改变波形并推迟激波的形成，但其效应足够微弱，可以用与 Burgers 方程类似的模型加以考虑。

5.2 节讨论弱频散，其分析方法与第 4 章中描述的无频散介质中有限振幅声的方法类似。这里考虑两种弱频散机制的例子：无界介质中的弛豫和管道中的边界层。5.3 节聚焦于两种强频散声学介质的例子——波导和含泡液体，对它们的分析需要特殊的方法。喇叭中的传播在接近截止频率时是强频散的，在高频时是弱频散的，本章不予讨论。关于频散介质中非线性波的更一般性讨论，读者可参考 Whitham (1974) 的教科书。

== 5.2 弱频散

当频散足够微弱，使得相速随频率的变化只是对某一参考声速（比如 $c_0$）的一个很小的百分比修正时，波形随距离的变化在波长的尺度上是缓慢的。于是，在延迟时间坐标系 $tau = t - x/c_0$ 中考虑由频散和非线性共同引起的波形演化是合适的。当用 Burgers 方程[式（3.54）]考虑吸收与非线性的联合效应时，也采用同样的方法。因此，我们从如下平面波的广义 Burgers 方程开始（Blackstock, 1985）：

#eqn("5.1")[$ (partial p)/(partial x) + cal(L)_tau (p) = (beta p)/(rho_0 c_0^3) (partial p)/(partial tau) $]

其中 $p(x, tau)$ 是声压，$rho_0$ 是环境密度，$c_0$ 是某一参考状态下的小信号声速，$beta$ 是非线性系数[式（2.26）]。线性延迟时间算符 $cal(L)_tau (p)$ 描述介质的衰减与频散特性。对于若干情形，例如由弛豫介质中的传播或由管道中边界层效应引起的衰减与频散，$cal(L)_tau$ 的解析表达式是已知的。这两种例子分别在 5.2.1 节和 5.2.2 节中讨论。由球面或柱面扩展引起的几何效应，或由指向性波束中的衍射引起的效应，可以通过在式（5.1）中加入相应的线性项来考虑（3.8 节和 3.9 节；另见 Cleveland et al., 1996）。本节只关注平面波的传播。

在频域中表达算符 $cal(L)_tau (p)$ 往往是方便的。首先将压强展开为傅里叶级数

#eqn("5.2")[$ p(x, tau) = 1/2 sum_(n=1)^infinity p_n (x) e^(j omega_n tau) + "c.c." $]

其中 $omega_n = n omega_0$，$omega_0$ 是参考频率，"c.c." 表示前面各项的复共轭。由于 $cal(L)_tau$ 是延迟时间算符，它在式（5.2）中的作用是在求和中引入复的乘性常数。我们把这些常数记为 $tilde(alpha)_n$，并通过如下运算来定义（Blackstock, 1985）：

#eqn("5.3")[$ cal(L)_tau (e^(j omega_n tau)) = tilde(alpha)_n e^(j omega_n tau) $]

将式（5.2）代入式（5.1），便得到复谱幅值 $p_n$ 的如下耦合方程组（例如参见 Korpel, 1980；另见 11.2.1 节）：

#eqn("5.4")[$ (dif p_n)/(dif x) + tilde(alpha)_n p_n = (j omega_n beta)/(4 rho_0 c_0^3) [sum_(m=1)^(n-1) p_m p_(n-m) + 2 sum_(m=n+1)^infinity p_m p_(m-n)^"*"] $]

其中 $p_n^"*"$ 是 $p_n$ 的复共轭。复系数 $tilde(alpha)_n$ 的实部与衰减相联系，虚部与相速的变化相联系：

#eqn("5.5")[$ tilde(alpha)_n = alpha_n + j omega_n (c_n^(-1) - c_0^(-1)) $]

其中 $alpha_n$ 是衰减系数，$c_n$ 是频率 $omega_n$ 处的相速。这一解释源于认识到式（5.2）和式（5.4）给出形如 $exp(-tilde(alpha)_n x + j omega_n tau) = exp[-alpha_n x + j omega_n (t - x/c_n)]$ 的线性解。

式（5.4）中的第一个求和对应和频的产生，第二个对应差频的产生。这组耦合方程既可以用逐次近似或微扰方法解析求解（例如研究二次谐波的产生；见 10.2 节），也可以用有限差分方法数值求解（例如研究波形畸变和激波形成；见 11.2.1 节）。对于具有有限个谐波（$1 <= n <= N$）的数值积分，在式（5.2）和式（5.4）中把 $infinity$ 换成 $N$。

=== 5.2.1 弛豫

弛豫是指介质在状态变量中的一个或多个发生变化后，建立新的热力学平衡态所需的有限时间（Landau and Lifshitz, 1987）。若干内部过程可能对建立平衡所需的时间有贡献——例如化学反应、相变和分子振动。在空气中主要是氧分子和氮分子的振动，在海水中则是硼酸和硫酸镁分子的解离。弛豫伴随着能量耗散，并且由于某一给定内部过程的行为取决于其弛豫时间与声扰动频率之间的关系，弛豫也引入频散。

具有多个独立弛豫机制的热黏性流体中衰减与频散的算符，由 Pierce (1989) 的式（11-6.3b）和式（11-6.5）组合得到：

#eqn("5.6")[$ L_tau(p) = -delta/(2 c_0^3) (partial^2 p)/(partial tau^2) - sum_i c_i/c_0^2 integral_(-infinity)^tau (partial^2 p)/(partial tau'^2) e^(-(tau - tau')/t_i) dif tau' $]

其中 $delta$ 是热黏性流体的声扩散率［式（3.42）］，$t_i$ 是第 $i$ 个弛豫过程的弛豫时间（$1/(2 pi t_i)$ 为弛豫频率），$c_i$ 是相应频率从零变到无穷大时相速度的净增量。式（5.6）在扩散率 $delta$ 与相速度增量 $c_i$ 的最低阶成立。

把式（5.3）与（5.6）结合，最能揭示 $L_tau$ 的含义：

#eqn("5.7")[$ tilde(alpha)_n = (delta omega_n^2)/(2 c_0^3) + (omega_n^2)/(c_0^2) sum_i (c_i t_i)/(1 + j omega_n t_i) $]

将式（5.7）代入式（5.5），在 $c_i$ 的一阶近似下得

#eqn("5.8")[$ alpha_n = (delta omega_n^2)/(2 c_0^3) + (omega_n)/(c_0^2) sum_i (c_i omega_n t_i)/(1 + (omega_n t_i)^2), quad c_n = c_0 + sum_i (c_i (omega_n t_i)^2)/(1 + (omega_n t_i)^2) $]

相速度 $c_n$ 随频率单调增加，从 $omega_n = 0$ 处的平衡声速 $c_0$ 增至 $omega_n = infinity$ 处的冻结声速 $c_infinity = c_0 + sum_i c_i$。当声频率远低于各弛豫频率（对所有 $i$ 有 $omega_n^2 << 1/t_i^2$）时，衰减系数化为 $alpha_n = (delta + 2 c_0 sum_i c_i t_i) omega_n^2/(2 c_0^3)$，表现为扩散率增大了 $delta' = 2 c_0 sum_i c_i t_i$ 的热黏性衰减。在高频下，黏性与热传导是主导耗散机制，当 $omega_n -> infinity$ 时衰减系数趋于经典热黏性衰减系数 $alpha_n^("tv") = delta omega_n^2/(2 c_0^3)$。

为研究弛豫与非线性的联合效应，宜忽略热黏性耗散并只考虑一个弛豫过程 $i = r$。于是令 $delta = 0$，$t_i = t_r$，$c_i = c' = c_infinity - c_0$。通常用参数 $m = (c_infinity^2 - c_0^2)/c_0^2$ 表征单弛豫流体的频散，在 $c'$ 的最低阶有 $m = 2 c' / c_0$。对这些量作上述简化后，式（5.7）与（5.8）给出

#eqn("5.9")[$ tilde(alpha)_n = (m omega_n^2 t_r)/(2 c_0 (1 + j omega_n t_r)), quad alpha_n = (m omega_n^2 t_r)/(2 c_0 (1 + omega_n^2 t_r^2)), quad c_n = c_0 + (m c_0 omega_n^2 t_r^2)/(2(1 + omega_n^2 t_r^2)) $]

$alpha_1$ 与 $c_1$ 的频率依赖关系如图 5.1 所示。

从单弛豫流体中更常见的演化方程形式出发（而非式（5.1）与（5.6）），我们来推导定常波的解（Polyakova 等，1962；另见 Rudenko 与 Soluyan，1977）。把式（5.9）中的 $tilde(alpha)_n$ 代入式（5.4），

#fig("5.1")[单弛豫流体中（a）衰减系数与（b）相速度的频率依赖关系。]

两边乘以 $(1 + j omega_n t_r)$，再变换回时域，即得另一形式：

#eqn("5.10")[$ (1 + t_r (partial)/(partial tau)) [(partial p)/(partial x) - (beta p)/(rho_0 c_0^3) (partial p)/(partial tau)] = (m t_r)/(2 c_0) (partial^2 p)/(partial tau^2) $]

定常波是满足在延迟时间坐标 $tau$ 中 $partial p / partial x = 0$ 的波，即波形传播而不改变形状。令 $partial p / partial x = 0$，并对 $tau$ 积分一次，式（5.10）变为

#eqn("5.11")[$ p + (m rho_0 c_0^2)/(2 beta) (dif p)/(dif tau) + p^2/(2 t_r) = "const" $]

求积分常数需要关于波形的附加信息。考虑总压跳变为 $2 p_0$，即波前为 $-p_0$、波后为 $p_0$。若流体在波前远处与波后远处都静止，则边界条件为：在 $tau = -infinity$ 处 $p = -p_0$、$dif p/dif tau = 0$；在 $tau = infinity$ 处 $p = p_0$、$dif p/dif tau = 0$。这些条件给出积分常数为 $p_0^2/(2 t_r)$。把它们代入式（5.11），分离变量并积分（剩余积分常数由 $p(0)=0$ 确定），得

#eqn("5.12")[$ tau = t_r ln[((1 + p/p_0)^(D-1))/((1 - p/p_0)^(D+1))] $]

其中 $D = m rho_0 c_0^2/(2 beta p_0)$ 衡量弛豫效应与非线性效应之比。在弱非线性极限下，式（5.12）可以反解，得到压强对时间的显式依赖：

#eqn("5.13")[$ p = p_0 tanh(tau/(2 D t_r)), quad D >> 1 $]

在该极限下，压强跳变的特征上升时间为 $2 D t_r = m rho_0 c_0^2 t_r/(beta p_0)$，这与把相应热黏性流体定常波解［式（4.247）］中的扩散率 $delta$ 替换为 $delta' = m c_0^2 t_r$ 所得结果相同。但一般而言，式（5.12）不能解析反解。

式（5.12）描述的是当 $D < 1$ 时的多值波形，需要用弱激波理论修正该解（4.4.1 节）。紧邻激波前后的小信号声速是冻结声速 $c_infinity = (1 + m/2) c_0$；因此激波必须以速度 $dif x_(s h)/dif t = (1 + m/2) c_0 + beta(p_(s h) - p_0)/(2 rho_0 c_0)$ 传播，其中 $x_(s h)(t)$ 是激波位置，$p_(s h)$ 是激波峰值压强（即激波后 $p$ 的值），$-p_0$ 是扰动前的值。为使波形在延迟时间坐标 $tau = t - x/c_0$ 中定常，还必须满足 $dif x_(s h)/dif t = c_0$。令两个激波速度表达式相等，得（Pierce，1989）

#eqn("5.14")[$ p_(s h) = (1 - 2 D) p_0, quad 0 <= D <= 1 $]

为求激波的延迟到达时间 $tau_(s h)$，在式（5.12）中令 $p = p_(s h)$：

#eqn("5.15")[$ tau_(s h) = -t_r ln[4^D (1 - D)^(1 - D)] $]

于是，对 $0 <= D <= 1$，波形可这样构造：当 $tau <= tau_(s h)$ 时取 $p = -p_0$；在 $p_(s h) <= p <= p_0$ 时由式（5.12）给出 $tau(p)$。取三个 $D$ 值计算所得波形如图 5.2 所示。对于 $D = 2$，波形中无激波，基于式（5.12）给出的解类似于

#fig("5.2")[单弛豫流体中定常波的预言波形。]

#fig("5.3")[在单一弛豫热黏性流体（实线）中于不同距离处计算的初始正弦波形，与纯热黏性流体（无弛豫，虚线）中的波形之比较。]

趋近于式（5.13）给出的渐近结果。对于 $D = 1$（激波阈值），解由式（5.14）–（5.17）得到，波形在 $tau_"sh"/t_r = -ln 4$ 处有斜率间断，但幅值无间断（$p_"sh"/p_0 = -1$）。式（5.12）对 $D = 0.5$ 预言了多值波形（虚线）；基于式（5.14）–（5.17）的修正解由实线给出（$tau_"sh" = p_"sh" = 0$）。

初始正弦波形 $p = p_0 sin omega_0 t$（在 $x = 0$ 处）的演化可用式（5.4）数值计算（见 11.2.1 节）。图 5.3 给出了在单一弛豫热黏性流体中不同距离处的结果，其中 $D = 0.5$、$omega_0 t_r = 1$、$alpha_1^"tv" overline(x) = 10^(-3)$，这里 $overline(x) = rho_0 c_0^3 / beta omega_0 p_0$ 是理想流体中的平面波激波形成距离。当激波形成发生时，为使数值计算稳定，需要热黏性吸收。作为比较，$D = 0$（无弛豫）的结果以虚线示出。$x = overline(x)$ 处的波形表明，弛豫推迟了激波的形成，引入了不对称性和衰减，并使波形以快于相速 $c_0$ 的速度传播。在 $x = 2 overline(x)$ 处波形中存在激波，且不对称性更为显著。$x = 2 overline(x)$ 和 $x = 3 overline(x)$ 处紧跟激波之后的圆滑波形是弛豫效应的特征。

我们的分析以多弛豫流体中高频（对所有 $i$ 有 $omega_0 t_i << 1$）传播的渐近模型作结，该模型推广了 Soluyan 和 Khokhlov（1962）对单一弛豫流体所得的结果（另见 Rudenko 和 Soluyan, 1977）。为构造此情形的演化方程，将 $tilde(alpha)_n$ 按 $(omega_n t_i)^(-1)$ 的小量展开，在 $delta = 0$ 时取首阶得

#eqn("5.18")[$ tilde(alpha)_n approx (omega_n^2)/(2 c_0^2) sum_i (c_i t_i) - j omega_n sum_i c_i, quad omega_0 t_i << 1 $]

代入式（5.4）并变换回时域，得

#eqn("5.19")[$ (partial p)/(partial x) + p sum_i (c_i)/(c_0^2) sum_i (c_i)/(t_i) - (sum_i c_i)/(c_0^2) (partial p)/(partial tau) = (beta p)/(rho_0 c_0^3) (partial p)/(partial tau) $]

左端第三项解释了相速从 $c_0$ 到 $c_infinity$ 的增加。通过引入新的推迟时间 $tau = t - x/c_infinity$ 可消去这一项，在 $c_i$ 的最低阶下该式变为 $tau = tau + (sum_i c_i) x/c_0^2$。其次，引入量 $q = p exp(x/l_r)$ 和 $z = l_r [1 - exp(-x/l_r)]$，其中 $l_r = c_0^2 (sum_i c_i t_i^(-1))^(-1)$ 是弛豫长度尺度，则式（5.19）可改写为

#eqn("5.20")[$ (partial q)/(partial z) = (beta q)/(rho_0 c_0^3) (partial q)/(partial tau) $]

式（5.20）具有理想流体中有限振幅声传播所熟悉的熟悉形式[回顾式（5.1）]，并可用第 4 章所述方法求解。对于 $x << l_r$，有 $q approx p$ 和 $z approx x$，此时弛豫效应可忽略。

注意当 $x arrow infinity$ 时 $z arrow l_r$，因此波形畸变被冻结在理想流体中距离 $x = l_r$ 处声波畸变所对应的阶段。于是，源处幅值为 $p_0$、角频率为 $omega_0$ 的波的激波形成距离为 $x = overline(x)_r$，其中 $z(x equiv overline(x)_r) = overline(x)$：

#eqn("5.21")[$ overline(x)_r = l_r ln 1/(1 - R) $]

这里 $R = overline(x)/l_r = (rho_0 c_0 / beta p_0 omega_0) sum_i c_i t_i^(-1)$ 度量弛豫效应与非线性效应之比；对单一弛豫流体，$l_r = 2 c_0 t_r / m$，我们有 $R = D/omega_0 t_r$。只有当 $R < 1$ 时才发生激波形成，而当 $R << 1$ 时式（5.21）化为 $overline(x)_r = (1 + R/2) overline(x)$。

=== 5.2.2 边界层

在刚性壁管道中传播的平面波会因管壁上的热黏性边界层而经历频散和衰减。只要边界层相对于管道横向尺寸是薄的，频散算符即为（Blackstock, 1985）

#eqn("5.22")[$ cal(L)_tau (p) = -(delta)/(2 c_0^3) (partial^2 p)/(partial tau^2) + (b sqrt(pi))/(2) integral_0^infinity (partial p(x, tau - tau'))/(partial tau) (d tau')/(sqrt(tau')) $]

其中第一项解释了自由流热黏性损耗，边界层参数为 $b = (C/4A) sqrt(2 nu / c_0^2) [1 + (gamma - 1)/sqrt("Pr")]$，$C$ 是管道周长，$A$ 是其横截面积，$nu$ 是运动黏度，$gamma$ 是比热比，$"Pr"$ 是普朗特数。联立式（5.3）、（5.5）和（5.22）得

#eqn("5.23")[$ tilde(alpha)_n = (delta omega_n^2)/(2 c_0^3) + (1 + j) b sqrt(omega_n), quad alpha_n = (delta omega_n^2)/(2 c_0^3) + b sqrt(omega_n), quad c_n = c_0 - (b c_0^2)/(sqrt(omega_n)) $]

边界层为薄这一限制对应于频率限制 $sqrt(omega_n) << b c_0$，上述相速关系正是在此条件下得到的。注意，与弛豫频散相反，管壁频散产生的相速低于自由空间相速 $c_0$。然而，对管壁频散和弛豫频散两者而言，相速都随频率增加，且在高频下恢复经典热黏性衰减系数 $alpha_n^"tv" = delta omega_n^2 / 2 c_0^3$。

式（5.1）在 $cal(L)_tau$ 由式（5.22）给出时的解析解，即使不计自由流损耗，也无法得到。因此我们只能求助于式（5.4）的数值解（11.2.1 节）。将式（5.23）中的参数 $tilde(alpha)_n$ 代入式（5.4），取 $(b sqrt(omega_0)) overline(x) = 0.5$ 和 $alpha_1^"tv" overline(x) = 10^(-3)$，得到图 5.4 中的波形（距离与图 5.3 相同），源条件为 $p = p_0 sin omega_0 t$（在 $x = 0$ 处）。与弛豫情形一样，为使数值计算稳定需要热黏性吸收。边界层频散导致波形正半周的圆滑化和负半周的尖角化（Coppens, 1971）。图 5.4 中的波形与文献中报道的管道内高强度声实验所得波形相一致（Webster 和 Blackstock, 1977）。

#fig("5.4")[在含热黏性流体的管道中于不同距离处计算的初始正弦波形（实线），与无边界层效应时的波形（虚线）之比较。]

当频散相对于非线性较强时，相速度的显著变化会阻碍相互作用的谐波分量之间有效传递能量。激波难以形成，大部分能量倾向于保留在源所辐射的频率分量中。在波导与含气泡液体中，频散往往很强，这分别是 5.3.1 节与 5.3.2 节的主题。

=== 5.3.1 波导

波导可以多种方式形成。声学中最常见的也许是刚性壁充气管道，实验室中常用此类管道。天然波导由具有不同声学性质的流体层状介质构成（例如上界为空气、下界为沉积物的浅水声道）。非均匀介质性质的连续变化也会形成波导（例如局部声速极小值所造成的水下声道）。

我们从无耗散均匀流体的如下二阶波动方程出发［式（3.41），取 $delta = 0$］：

#eqn("5.24")[$ nabla^2 p - 1/c_0^2 (partial^2 p)/(partial t^2) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) - (nabla^2 + 1/c_0^2 (partial^2)/(partial t^2)) L $]

其中 $L = rho_0 u^2/2 - p^2/(2 rho_0 c_0^2)$ 是拉格朗日密度，$u$ 是质点速度。式（5.24）本身并未计入频散；频散关系通过求解正则模的本征值问题建立，如下文所述。

每个波导模态都可分解为沿不同方向传播的平面波的角谱。因此，理解两个这样的平面波非共线相互作用产生的谐波，便有助于洞察波导频散对谐波产生的影响（Naze Tjøtta 与 Tjøtta，1987；Hamilton 与 Blackstock，1988）。考虑如下基波声场：

#eqn("5.25")[$ p_1 = p_a sin(omega_a t - bold(k)_a dot bold(r)) + p_b sin(omega_b t - bold(k)_b dot bold(r)) $]

其中 $bold(k)_a$ 与 $bold(k)_b$ 分别是频率 $omega_a$ 与 $omega_b$ 的平面波波矢，$bold(r) = (x, y, z)$。传播方向之间的夹角 $theta$ 由 $cos theta = (bold(k)_a dot bold(k)_b)/(k_a k_b)$ 定义，其中 $k_i = |bold(k)_i| = omega_i/c_0$（$i = a, b$）。把式（5.25）代入式（5.24）右端，并利用一阶关系化简二阶项，得到和频或差频声压 $p_plus.minus$ 的非齐次波动方程：

#eqn("5.26")[$ nabla^2 p_plus.minus - 1/c_0^2 (partial^2 p_plus.minus)/(partial t^2) = minus.plus (beta_plus.minus(theta) omega_plus.minus^2 p_a p_b)/(rho_0 c_0^4) cos[omega_plus.minus t - (bold(k)_a plus.minus bold(k)_b) dot bold(r)] $]

其中 $beta_plus.minus(theta) = beta - 2 sin^2(theta/2) plus.minus 4(omega_a omega_b/omega_plus.minus^2) sin^4(theta/2)$ 是依赖于相互作用角 $theta$ 的修正非线性系数，$beta = 1 + B/(2A)$，$B/A$ 是状态方程系数之比（第 2 章），$omega_plus.minus = omega_a plus.minus omega_b$（设 $omega_a > omega_b$）。当 $omega_a >> omega_b$ 时，非线性系数化为 $beta_plus.minus(theta) = cos theta + B/(2A)$，这一形式便于作简单物理解释：$B/(2A)$ 项是由压强–密度关系非线性引起的标量效应，而 $cos theta$ 项是描述一列基波被另一列基波对流的矢量效应。

通过两点观察，解 $p_plus.minus$ 的一般行为就变得清楚。第一，对于 $theta != 0$，式（5.26）的特解（受迫波）正比于右端项。受迫波沿 $bold(k)_a plus.minus bold(k)_b$ 方向以相速度 $frac(omega_plus.minus, |bold(k)_a plus.minus bold(k)_b|)$ 传播，其中 $|bold(k)_a plus.minus bold(k)_b| = [k_plus.minus^2 minus.plus 4 k_a k_b sin^2(theta/2)]^(1/2)$，$k_plus.minus = k_a plus.minus k_b$。为满足源条件，还须在特解上加一个齐次解（自由波）。对于 $p_plus.minus = 0$ 的平面源，自由波沿与受迫波相同的方向传播，但波数为 $k_plus.minus$，因而相速度为 $omega_plus.minus/k_plus.minus$。当 $theta != 0$ 时，两波传播速度不同，导致 $p_plus.minus$ 的幅值以空间周期 $frac(2 pi, ||bold(k)_a plus.minus bold(k)_b| - k_plus.minus|)$ 发生拍频。这一现象的力学类比是质量–弹簧振子的响应：当驱动频率与其固有频率不一致时，响应随时间拍频。增大相互作用角 $theta$ 会减小空间周期，组合频率产生效率降低。对于共线相互作用（$theta = 0$，因而 $|bold(k)_a plus.minus bold(k)_b| = k_plus.minus$），受迫波与自由波同步，和频与差频声的幅值随距源距离线性增长。受迫波与自由波的拍频是波导中频散非线性相互作用的标志。

第二点观察是，$p_plus.minus$ 的幅值还按 $beta_plus.minus(theta)$ 的比例依赖于相互作用角。然而 $beta_plus.minus(theta)$ 与 $beta$ 的差异仅在 $theta$ 较大时才显著，而此时由于上述相位失配，相互作用效率很低。若忽略式（5.24）中含 $L$ 的项，则式（5.26）的对应形式完全相同，只是把 $beta_plus.minus(theta)$ 换成 $beta$。因此，若波导的模态结构使显著的谐波相互作用发生在小角度，则主要非线性效应可由 Westervelt 方程充分刻画［式（3.46），取 $delta = 0$］：

#eqn("5.27")[$ nabla^2 p - 1/c_0^2 (partial^2 p)/(partial t^2) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) $]

式（5.27）成立的一个充分条件是：源所激发的各模式均在远高于截止频率的频率上辐射。式（5.27）是以下分析的出发点。

我们开始分析波导中的非线性相互作用，首先简要回顾式（5.27）的线性解，即令右端为零 [线性波导理论的详尽讨论见 Morse and Ingard (1986)]。以单一模式传播的频率为 $omega$ 的波，其线性解可写为

#eqn("5.28")[$ p = 1/2 p_m phi_m(y, z, omega) e^(j(omega t - k_m x)) + "c.c.", $]

其中 $p_m$ 为相应的压力幅值，$m$ 为模式数，$x$ 为沿波导轴的距离。本征函数 $phi_m(y, z, omega)$ 满足

#eqn("5.29")[$ (partial^2/(partial y^2) + partial^2/(partial z^2) + omega^2/c_0^2) phi_m = k_m^2 phi_m, $]

其中轴向波数 $k_m$ 是由波导壁边界条件确定的本征值。我们假设壁面为局部反应，于是沿波导周界的边界条件可表示为

#eqn("5.30")[$ -j omega rho_0 phi_m / (partial phi_m / partial n) = R_n(omega) + j X_n(omega), $]

其中 $R_n$ 为比声阻抗的实部，$X_n$ 为其虚部，$n$ 为指向壁内的法向坐标。当 $R_n > 0$ 时，壁面引入损耗，波数 $k_m$ 为复数。相速 $c_m(omega)$ 与衰减系数 $alpha_m(omega)$ 分别由轴向波数的实部和虚部得到：$k_m = omega/c_m - j alpha_m$。当 $R_n = 0$ 时，$k_m^2$ 为实数且随 $m$ 增大而减小；在由 $k_m = 0$ 定义的截止频率以上，波传播是无损的，而在截止频率以下则无波传播。满足式（5.29）和（5.30）的本征函数是正交的：

#eqn("5.31")[$ integral_S phi_m(y, z, omega) phi_n(y, z, omega) dif y dif z = delta_(m n) N_m(omega), $]

其中 $N_m$ 为归一化因子，$delta_(m n)$ 为 Kronecker $delta$。

用简正模解来考察非线性产生的谐波分量是方便的（Ostrovskii and Papilova, 1973; Zabolotskaya and Shvartsburg, 1988）。我们首先考虑一双频初级波场：

#eqn("5.32")[$ p_1 = 1/2 [p_a phi_a(y, z, omega_a) e^(j(omega_a t - k_a x)) + p_b phi_b(y, z, omega_b) e^(j(omega_b t - k_b x))] + "c.c.", $]

其中 $p_a$ 和 $p_b$ 分别为模式 $a$ 和 $b$ 中各波的实压力幅值。将式（5.32）代入式（5.27）的右端，得到关于和频与差频声压的如下非齐次波动方程：

#eqn("5.33")[$ (nabla^2 + omega_ plus.minus ^2/c_0^2) p_ plus.minus  = (beta p_a p_b omega_ plus.minus ^2)/(2 rho_0 c_0^4) phi_a(y, z, omega_a) phi_b^(*)(y, z, omega_b) e^(j[omega_ plus.minus  t - (k_a  plus.minus  k_b^(*)) x]) + "c.c.", $]

其中记号 $(*)$ 表示仅在对差频分量进行计算时才取复共轭。利用本征函数的正交性，可将乘积 $phi_a phi_b^(*)$ 展开为和频与差频处的简正模：

#eqn("5.34")[$ phi_a(y, z, omega_a) phi_b^(*)(y, z, omega_b) = sum_m a_m phi_m(y, z, omega_ plus.minus ), $]

其中

#eqn("5.35")[$ a_m = 1/(N_m(omega_ plus.minus )) integral_S phi_a(y, z, omega_a) phi_b^(*)(y, z, omega_b) phi_m(y, z, omega_ plus.minus ) dif y dif z. $]

将式（5.34）代入式（5.33），得到特解

#eqn("5.36")[$ (p_ plus.minus )_p = (beta p_a p_b omega_ plus.minus ^2)/(2 rho_0 c_0^4) sum_m (a_m phi_m(y, z, omega_ plus.minus ))/(k_m^2 - (k_a  plus.minus  k_b^(*))^2) e^(j[omega_ plus.minus  t - (k_a  plus.minus  k_b^(*)) x]) + "c.c.", $]

其中 $k_m$ 在 $omega = omega_ plus.minus $ 处取值。式（5.36）是受迫波的解，其相速为 $omega_ plus.minus /"Re"(k_a  plus.minus  k_b)$。

完全解为 $p_ plus.minus  = (p_ plus.minus )_p + (p_ plus.minus )_h$，其中 $(p_ plus.minus )_h$ 是为满足源条件所需的自由波齐次解。设源位于 $x = 0$，并假设源不直接辐射和频或差频声。相应的边界条件为在 $x = 0$ 处 $(p_ plus.minus )_h = -(p_ plus.minus )_p$，因此 $(p_ plus.minus )_h$ 等于式（5.36）的负值，只是把指数中的 $k_a  plus.minus  k_b^(*)$ 换成 $k_m$。于是各自由波以不同的模式、不同的相速 $omega_ plus.minus /"Re" k_m$ 传播。完全解为

#eqn("5.37")[$ p_ plus.minus  = 1/2 sum_m P_m(x) phi_m(y, z, omega_ plus.minus ) e^(j omega_ plus.minus  t) + "c.c.", $]

其中

#eqn("5.38")[$ P_m(x) = (j beta p_a p_b omega_ plus.minus ^2 a_m)/(2 rho_0 c_0^4 (k_m + kappa_m)) sin((kappa_m x)/2) e^(-j(k_m + kappa_m/2) x), $]

且 $m = (k_a plus.minus k_b^(*)) - k_m$ 除以 2，即 $m = (k_a plus.minus k_b^(*))/2$，它是一个复参数，在既无衰减又无频散时为零。

我们注意到，二阶声压 $p^plus.minus$ 的简正模解是用仅满足壁面边界条件一阶关系（式（5.30））的本征函数构造的。对于由两个平行平面（一个刚性、另一个压力释放）构成的波导中的二次谐波产生情形，已经证明：除源频率非常接近截止频率外，对线性压力释放边界条件的二阶修正可以忽略（Hamilton and Zabolotskaya, 1991）。因此，使用一阶边界条件与使用式（5.27）是一致的，即适用于源在远高于截止频率处辐射的情形。

上面结合两列平面波的非共线相互作用所讨论的拍频现象，通过 $P_m$ 对 $sin(m pi x)$ 的依赖关系清晰地显现出来。具体而言，沿波导轴相邻两个局部极小值之间的距离是频散长度 $frac(pi, |Re m|)$。能否有效地产生和频或差频声，取决于对任一被激发的模态是否得到 $Re m approx 0$，即是否存在以接近受迫波相速传播的自由波。因此，当关系 $k_m = k_a plus.minus k_b$ 的实部得到满足时便发生共振，此时该模态中不存在拍频，且当衰减可忽略时 $|P_m|$ 随 $x$ 线性增长。

例如，考虑刚性壁矩形管道中和频与差频声的产生。若横截面尺寸为 $a times b$，则本征函数可写为 $phi_m = cos(m_1 pi y/a) cos(m_2 pi z/b)$，其中 $m$ 对应于模态指标对 $(m_1, m_2)$，而轴向波数定义为 $k_m^2 = (omega/c_0)^2 - (m_1 pi/a)^2 - (m_2 pi/b)^2$。演示拍频现象的最简单情形是取 $phi_a = cos(pi y/a)$ 和 $phi_b = 1$（后者就是平面波模态）。此时式（5.37）中的求和化为单项 $(m_1, m_2) = (1, 0)$，和频与差频声完全在模态 $phi_(1,0) = cos(pi y/a)$ 中产生，其中 $a_(1,0) = 1$，$k_(1,0)^2 = (omega^plus.minus/c_0)^2 - (pi/a)^2$。在充空气管道中对应于该情形的实验测量结果示于图 5.5（Hamilton and TenCate, 1987）。虚线是基于式（5.38）的预测，实线是保留拉格朗日密度 $L$ 的贡献时所得的结果[回顾式（5.27）之前的讨论]。由于基波声场结构简单，该实验可以定义单一的相互作用角：$theta = arcsin(pi c_0/a omega_a) = 58 d e g r e e$。增大 $omega_a$ 会使 $theta$ 减小，图 5.5 中的虚线和实线彼此靠近。

二次谐波产生是上述分析的一个特例。为得到频率 $2 omega_a$ 的二次谐波分量的解，需将 $omega^plus.minus$ 换成 $2 omega_a$，将 $p_a p_b$ 换成 $p_a^2/2$，将 $phi_a phi_b^(* )$ 换成 $phi_a^2$，将 $k_a plus.minus k_b^(* )$ 换成 $2 k_a$，并在 $omega = 2 omega_a$ 处计算 $k_m$，代入 $p^plus.minus$ 的所有结果。式（5.38）变为

#fig("5.5")[在尺寸为 $a = 7$ cm、$b = 3.8$ cm 的充空气矩形管道中产生的 (a) 和频声与 (b) 差频声的测量结果。源级在 $f_a = 2900$ Hz 时为 120 dB（相对 20 $mu$ Pa），在 $f_b = 165$ Hz 时为 130 dB（$f_1 equiv f_a$，$f_2 equiv f_b$）。理论预测（虚线和实线）在正文中描述（Hamilton and TenCate, 1987）。]

#eqn("5.39")[$ P_m(x) = (j beta p_a^2 omega_a^2 a_m)/(rho_0 c_0^4 (k_a + k_m/2)) (sin[(k_a - k_m/2)x])/(k_a - k_m/2) e^(-j(k_a + k_m/2)x) $]

对刚性壁矩形管道中二次谐波产生的考察表明，任意模态 $(m_1, m_2)$ 中的基波会与其在模态 $(2m_1, 2m_2)$ 中产生的二次谐波分量发生共振相互作用。更一般地，在模态 $(n m_1, n m_2)$ 中产生的第 $n$ 次谐波分量（频率 $n omega_a$）的相速对任意 $n$ 都相同。虽然非共振相互作用也会发生，但在刚性壁矩形管道中，整个谐波分量族因此保持同步，激波的形成可以发生（Hamilton and TenCate, 1988）。然而，这种简并是一种特例。例如，把其中一个壁换成压力释放面就会破坏同步性（Hamilton and Zabolotskaya, 1991），尽管源频率和管道尺寸的某些特殊选择允许参量放大。

选定谱分量（Ostrovskii and Papilova, 1973）。在刚性圆形管道中，共振仅出现在平面波模式中。

上述简正模分析可以以直接的方式加以推广，以同时考虑高阶谱相互作用以及激发任意数目模式的声源。可以推导出一个类似于式（5.4）的耦合一阶方程组，其中右端附加的求和项用于描述声场的模态分解（Van Doren, 1993）。

该分析还可以推广到由非均匀介质构成的波导。例如，式（5.27）的如下修正形式可用于模拟有限振幅声波在环境性质沿 $z$ 方向变化的分层介质中的传播：

#eqn("5.40")[$ nabla^2 p - (1)/(c^2 (z)) (partial^2 p)/(partial t^2) = -(beta)/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) . $]

式（5.40）的线性形式是声波在海洋中传播的常用模型。式（5.40）基于如下假设：介质的非均匀性是弱的（即环境性质——声速、密度和非线性系数——的最大变化只是相对于某一参考状态的小扰动），并且空间变化相对于特征波长 $lambda$ 是缓变的（即 $lambda/L_z << 1$，其中 $L_z$ 表征与非均匀性相关的长度尺度）。在这些条件下，非均匀性仅通过左端的声速显式地体现出来，声速可写为 $c(z) = c_0 + c_1 (z)$，其中 $frac(|c_1|, c_0) << 1$。$rho_0$、$c_0$ 和 $beta$ 的取值在流体的参考状态下计算。对于沿垂直于 $z$ 轴方向传播的波，由式（5.28）至（5.39）所概述的分析在形式上保持不变。

最后，简正模理论可用于推导描述窄带脉冲在无耗散（$R_n = 0$）条件下传播的非线性薛定谔方程（Zabolotskaya and Shvartsburg, 1988）。非线性薛定谔方程为

#eqn("5.41")[$ j (partial A)/(partial x) + (k_m)/(2) (partial^2 A)/(partial tau^2) + chi |A|^2 A = 0 , $]

其中 $A(x, tau)$ 是以模式 $m$、频率 $omega$ 传播的载波的缓变振幅调制，$tau = t - x/c_g$ 是基于群速度 $c_g = d omega/d k_m$ 的延迟时间，而 $chi = d^2 k_m/d omega^2$。非线性系数 $chi$ 取决于对载波及其二次谐波所在模式的积分。对于某些振幅调制，色散效应[由式（5.41）中的第二项考虑]与非线性达到平衡，脉冲包络在传播中形状不变。这类脉冲称为包络孤子，它们是式（5.41）著名的定态波解（Whitham, 1974; Ablowitz and Segur, 1981）。

=== 5.3.2 含泡液体

声学中常见的含泡液体包括海洋近表层液体以及管道中的流动。近年来受到关注的是声致发光，即声场中气泡坍缩时发出的光辐射。液体中即使存在很小浓度的气泡，也会显著增大压缩率从而降低声速，而气泡的共振振荡会引起色散。此外，由气泡引起的非线性可以比仅由液体引起的非线性高出若干个数量级。含泡液体中有限振幅声波的分析相当复杂，该领域已提出多种理论模型。本节采用 Zabolotskaya and Soluyan (1973) 发展的方法，该方法基于气泡是非线性主要来源这一假设。非线性通过不可压缩液体中单个气泡的 Rayleigh–Plesset 方程来考虑。

我们首先推导声波在含泡液体中传播的线性波动方程。设液体中含有空间均匀分布的、相对于波长很小的相同气泡。定义 $rho = rho_0 + rho'$ 为混合物的密度，$rho_l = rho_(l_0) + rho_l '$ 为液体的密度，$rho_g = rho_(g_0) + rho_g '$ 为气体的密度，$V = V_0 + v$ 为气泡体积，其中下标 0 表示平衡值。若 $N$ 是平衡状态下单位体积内的气泡数，则气泡排开的液体相应的体积分数为 $N V_0$，因此

#eqn("5.42")[$ rho_0 = N V_0 rho_(g_0) + (1 - N V_0) rho_(l_0) . $]

偏离平衡时，混合物的密度由下式给出：

#eqn("5.43")[$ rho_0 / rho = N V + (1 - N V_0) rho_(l_0) / rho_l . $]

当气体所占体积分数很小（$N V << 1$）时，有 $rho_0 approx rho_(l_0) >> rho_(g_0)$，这使得式（5.43）的线性近似可写为

#eqn("5.44")[$ (rho')/(rho_0) = (p)/(rho_0 c_0^2) - N v , $]

其中 $p$ 是声压，$c_0$ 是液体中的小信号声速（即当 $N = 0$ 时 $p = c_0^2 rho_l '$）。将式（5.44）与环境密度为 $rho_0$ 的流体的线性化连续性方程和动量方程相结合，即可直接得到非齐次波动方程

#eqn("5.45")[$ nabla^2 p - (1)/(c_0^2) (partial^2 p)/(partial t^2) = -rho_0 N (partial^2 v)/(partial t^2) . $]

求解式（5.45）需要补充一个声压与气泡体积之间的关系。虽然式（5.45）在推导时只保留了 $p$ 和 $v$ 的线性项，但以下假设有限振幅效应对声传播的主要贡献来自支配气泡动力学的关系 $v = v(p)$ 中的非线性。为简化分析，我们假设气泡为球形，其运动互不影响（即彼此相距足够远），它们以其最低阶（即径向对称）模式脉动，且被不可压缩液体包围（即它们自身不辐射声波）。于是每个气泡的脉动由 Rayleigh–Plesset 方程（Young, 1989）描述：

#eqn("5.46")[$ R d d o t(R) + (3)/(2) dot(R)^2 + 4nu (dot(R))/(R) = (P_g - P)/(rho_0) $]

其中 $R$ 为气泡半径，点号表示对时间求导，$nu$ 为运动黏度，$P_g$ 为气泡内的气体压强，$P$ 为混合物中的总压强。利用绝热气体定律 $P_g/P_0 = (V_0/V)^gamma$，其中 $gamma$ 为比热比，$P_0$ 为混合物中的环境压强（$P = P_0 + p$），连同关系式 $V = (4pi/3)R^3$，可将式（5.46）展开至 $v$ 的二次阶（损耗项保留至一阶），得到：

#eqn("5.47")[$ d d o t(v) + delta omega_0 dot(v) + omega_0^2 v + eta p = a v^2 + b(2v d d o t(v) + dot(v)^2) $]

其中 $delta = 4nu/omega_0 R_0^2$ 为黏性阻尼系数，$omega_0^2 = 3gamma P_0/rho_0 R_0^2$，$R_0$ 为平衡体积 $V_0 = (4pi/3)R_0^3$ 下的气泡半径，$eta = 4pi R_0/rho_0$，$a = (gamma + 1)omega_0^2/2V_0$，$b = 1/6V_0$。

第一个非线性项 $a v^2$ 与绝热气体定律有关，第二项 $b(2v d d o t(v) + dot(v)^2)$ 与气泡的动力学响应有关。无非线性时，式（5.47）描述了无阻尼固有频率为 $omega_0$ 的谐振子的受迫响应。气泡共振的品质因子为 $Q = 1/delta$。若要计入气泡因声辐射引起的阻尼，则必须考虑液体的可压缩性（Prosperetti, 1987），这将在式（5.47）左端引入附加损耗因子 $-R_0 d d o t(v)/c_0$（Il'inskii and Zabolotskaya, 1992）。

联立求解式（5.45）与式（5.47）以求得混合物中的声压。完成这一任务最直接的方法是逐次近似法。我们以二次谐波生成问题（Zabolotskaya, 1976）为例说明这一方法。于是，令

#eqn("5.48")[$ p = (1)/(2)(p_1 e^(j omega t) + p_2 e^(j 2 omega t)) + "c.c.", quad v = (1)/(2)(v_1 e^(j omega t) + v_2 e^(j 2 omega t)) + "c.c.", $]

其中 $p_n$ 和 $v_n$ 以声马赫数计为 $epsilon^n$ 阶。在 $epsilon$ 阶上，将式（5.48）代入式（5.45）和式（5.47）得

#eqn("5.49")[$ (nabla^2 + (omega^2)/(c_0^2)) p_1 = rho_0 N omega^2 v_1, $]

#eqn("5.50")[$ (omega_0^2 - omega^2 + j delta omega_0 omega) v_1 = -eta p_1. $]

将这两式合并以消去 $v_1$，得

#eqn("5.51")[$ (nabla^2 + (omega^2)/(tilde(c)_1^2)) p_1 = 0, $]

其中 $tilde(c)_n$ 由下式在 $n = 1$ 时定义：

#eqn("5.52")[$ (c_0^2)/(tilde(c)_n^2) = 1 + (mu C)/(1 - n^2 omega^2/omega_0^2 + j delta n omega/omega_0). $]

这里 $mu = N V_0$ 为平衡态下的体积含气率，$C = rho_0 c_0^2/gamma P_0$ 为绝热气体的压缩性（$1/gamma P_0$）与液体的压缩性（$1/rho_0 c_0^2$）之比。对于大气压下水中气泡，该比值为 $C = 1.54 times 10^4$。

注意到式（5.51）的平面波解为 $exp[-j(omega/tilde(c)_1)x]$，我们可由式（5.52）得到相速度 $c_n$ 和衰减系数 $alpha_n$：

#eqn("5.53")[$ c_n(omega) = 1/ "Re" tilde(c)_n^(-1), quad alpha_n(omega) = -n omega\ "Im" tilde(c)_n^(-1). $]

图 5.6 给出了（无量纲）相速度 $c_1$ 和衰减系数 $alpha_1$ 随频率的变化曲线，取 $mu C = 1$，分别对应有阻尼（$delta = 0.1$，实线）和无阻尼（$delta = 0$，虚线）的情形。在远低于气泡共振频率处（$omega^2 << omega_0^2$），相速度化为 $c_1 = c_0/sqrt(1 + mu C)$，与频率无关。该低频相速度对应于液体中因存在与压强同相脉动的气泡而使压缩性增大后的声速。在高频极限（$arrow.r infinity$）下，气泡的响应时间远长于声振荡的周期。气泡运动实际上被“冻结”，相速度趋于液体单独的小信号声速（$c_1 arrow.r c_0$）。

相速度变化剧烈的区域位于气泡共振频率附近，其特征是高衰减。在无黏性阻尼的情况下，该模型预言在频率范围 $1 < omega/omega_0 < sqrt(1 + mu C)$ 内只存在倏逝波（无传播），在此范围之外 $alpha_1 = 0$。

对于平衡气泡半径存在分布的情形，设单位体积内半径介于 $R_0$ 与 $R_0 + d R_0$ 之间的气泡数为 $N(R_0) d R_0$，则含气率 $mu$ 由 $(4pi/3)N(R_0)R_0^3 d R_0$ 代替，积分后代替式（5.52）得

#eqn("5.54")[$ (c_0^2)/(tilde(c)_n^2) = 1 + (4pi)/(3) C integral_0^infinity (N(R_0)R_0^3 d R_0)/(1 - n^2 omega^2 kappa^2 R_0^2 + j delta n omega kappa R_0), $]

其中 $kappa = (C/3)^(1/2)/c_0$。气泡尺寸的分布使图 5.6 中的共振展宽（见 Commander and Prosperetti, 1989）。

下面我们推导二次谐波生成的方程。将式（5.48）代入式（5.45）和式（5.47），在 $epsilon^2$ 阶上得

#eqn("5.55")[$ (nabla^2 + (4 omega^2)/(c_0^2)) p_2 = 4 rho_0 N omega^2 v_2, $]

#eqn("5.56")[$ (omega_0^2 - 4 omega^2 + j 2 delta omega_0 omega) v_2 = -eta p_2 + (1)/(2)(a - 3b omega^2) v_1^2. $]

利用式（5.50）将 $v_1^2$ 用 $p_1^2$ 表示，之后可将式（5.55）和式（5.56）合并为关于二次谐波压强的单个非齐次波动方程：

#eqn("5.57")[$ (nabla^2 + (4 omega^2)/(tilde(c)_2^2)) p_2 = beta_2(omega) (2 omega^2)/(rho_0 c_0^4) p_1^2, $]

其中 $tilde(c)_2$ 由式（5.52）取 $n = 2$ 给出。引入记号 $beta_2(omega)$ 的目的在于为与无气泡液体中的二次谐波生成进行比较提供基础。在无气泡且计入运动方程和状态方程中的非线性时，二次谐波生成（在准线性近似下）由式（5.57）支配，其中 $beta_2 equiv 1 + B/2A$（且 $tilde(c)_2 equiv c_0$）。而此处我们忽略了液体中的非线性，只考虑了气泡脉动引起的非线性。

二次谐波生成的非线性系数由下式给出：

#eqn("5.58")[$ beta_2(omega) = (mu C^2 (gamma + 1 - omega^2/omega_0^2))/(2(1 - 4 omega^2/omega_0^2 + j 2 delta omega_0 omega)(1 - omega^2/omega_0^2 + j delta omega_0 omega)^2), $]

#fig("5.6")[含气泡液体中声波的 (a) 相速度与 (b) 衰减系数，实线为有黏性阻尼（$delta = 0.1$）的情形，虚线为无黏性阻尼（$delta = 0$）的情形。]

#fig("5.7")[水中气泡混合物的二次谐波非线性系数，考虑（$delta = 0.1$，实线）与不考虑（$delta = 0$，虚线）黏性阻尼的情形。]

其中 $omega$ 是基波频率。式（5.58）的幅值随频率的变化如图 5.7 所示（取 $gamma = 1.4$），图中同时给出了考虑与不考虑黏性阻尼两种情形。与二次谐波产生相联系的有两个共振点和一个反共振点。在较高的共振点（$omega/omega_0 = 1$）处，基波频率与气泡共振频率一致；在较低的共振点（$omega/omega_0 = 0.5$）处，二次谐波频率与气泡共振频率重合。位于 $omega/omega_0 = sqrt(gamma + 1)$ 处的反共振点出现在 Rayleigh-Plesset 方程中的非线性与绝热气体定律中的非线性相互抵消之时。注意，低频极限 $beta_2 (0) = (gamma + 1) mu C^2 / 2$ 本身可以非常大。例如，孔隙率仅为 0.001%（$mu = 10^(-5)$）时，水中空气泡的 $beta_2 (0) tilde 2.8 times 10^3$，比纯水的非线性系数（即 $beta = 3.5$）高出若干个数量级。然而，在本例中，当 $sqrt(gamma + 1) < omega/omega_0 < 3$ 时，$|beta_2|$ 与 $beta$ 相当。对于气泡尺寸存在分布的情形，式（5.58）的右端变为一个积分，其中 $mu$ 被替换为 $(4 pi / 3) N(R_0) R_0^3 dif R_0$，与式（5.54）相同。

为完成二次谐波产生的分析，必须对式（5.51）和式（5.57）施加边界条件。我们假设平面波沿 $+x$ 方向传播，并要求在 $x = 0$ 处 $p_1 = p_0$、$p_2 = 0$。为简单起见，我们还忽略黏性阻尼（$delta = 0$），并假设基波与二次波均非倏逝波。式（5.51）给出 $p_1 = p_0 e^(-j k_1 x)$（$k_n = n omega / c_n$，$n = 1, 2$），代入式（5.57）得到二次谐波解

#eqn("5.59")[$ p_2 = j (p_0^2 [(gamma + 1) omega_0^2 / omega^2 - 1])/(6 gamma P_0 (1 - omega^2 / omega_0^2)) sin[(k_2 - 2 k_1) x / 2] e^(-j (k_2 + 2 k_1) x / 2) $]

尽管 $beta_2$ 正比于孔隙率 $mu$［见式（5.58）］，$p_2$ 的最大幅值却并非如此。原因在于非线性的效应被色散所抵消。为说明这一点，我们考虑小 $mu$ 情形下波数失配展开式的首项：

#eqn("5.60")[$ k_2 - 2 k_1 = (3 mu C omega^3)/(c_0 omega_0^2 (1 - 4 omega^2 / omega_0^2)(1 - omega^2 / omega_0^2)) + O(mu^2) $]

在远短于色散长度 $frac(2 pi, |k_2 - 2 k_1|)$ 的距离上，且当 $mu$ 足够小时，式（5.59）给出 $|p_2| = |beta_2| p_0^2 omega x / 2 rho_0 c_0^3$，这对应于取 $tilde(c)_1 = tilde(c)_2 = c_0$（即无色散）时式（5.57）的解。因此，虽然二次谐波产生的初始速率随 $mu$ 增大，但色散长度随之缩短，增长区域被终止在离声源越来越近的地方。必须记住，式（5.59）仅在 $|p_2 / p_1| << 1$ 的关系在整个非线性相互作用区域内成立时才有效。当该条件被破坏时，不仅必须计及更高阶的谱相互作用，还应考虑在式（5.45）和式（5.47）中保留更高阶的项。

除二次谐波产生外，人们还基于式（5.45）和式（5.47）研究了多种在非线性光学中有对应物的现象，如参量放大、相位共轭、受激拉曼散射以及主动光谱学（Bunkin et al., 1986）。

最后，我们来推导低频波的演化方程，其主导频率分量满足关系 $omega^2 << omega_0^2$。注意到式（5.47）中的第一个非线性项在低频时支配第二项，我们可写出

#eqn("5.61")[$ v = -eta/(omega_0^2) p - delta/(omega_0) dot(v) - 1/(omega_0^2) d d o t(v) + a/(omega_0^2) v^2, quad omega^2 << omega_0^2 $]

在低频时，式（5.61）右端的第二项和第三项与第一项相比是小量［例如见式（5.50）］，因此可将近似关系 $v = -eta p / omega_0^2$ 代入第二至第四项（它们相对第一项都是小量），得到

#eqn("5.62")[$ v = -eta/(omega_0^2) p + (delta eta)/(omega_0^3) dot(p) + eta/(omega_0^4) d d o t(p) + (a eta^2)/(omega_0^6) p^2 $]

将式（5.62）代入式（5.45）得

#eqn("5.63")[$ nabla^2 p - 1/(c_(00)^2) (partial^2 p)/(partial t^2) = -(mu eta rho_0 V_0)/(omega_0^4) (a eta/(omega_0^2) (partial^2 p^2)/(partial t^2) + delta omega_0 (partial^3 p)/(partial t^3) + (partial^4 p)/(partial t^4)) $]

其中 $c_(00)^2 = c_0^2 / (1 + mu C)$ 可识别为式（5.52）的低频极限。最后，对于行进平面波，我们可在式（5.63）中引入慢变尺度（3.7 节）$tau = t - x / c_(00)$ 和 $x_1 = epsilon x$，在首阶得到

#eqn("5.64")[$ (partial p)/(partial x) = (beta_0 p)/(rho_0 c_(00)^3) (partial p)/(partial tau) + a (partial^3 p)/(partial tau^3) + b (partial^2 p)/(partial tau^2) $]

其中 $beta_0 = (gamma + 1) mu C^2 / 2(1 + mu C)^2$，$a = mu C^2 R_0^2 / 6 c_(00)^3 (1 + mu C)^2$，$b = 4 nu a / R_0^2$。右端第二项描述色散，第三项

#fig("5.8")[水中气泡混合物的 $B/A$：仅计及气泡非线性（虚线），以及同时计入液体与气体非线性（实线）。]

描述衰减。式（5.64）具有式（5.1）的形式，被称为 Korteweg–de Vries–Burgers 方程。

人们已从形如式（5.64）的方程导出了定常激波解，其预言已在含泡液体中得到实验验证（Kuznetsov et al., 1978）。无衰减（$b = 0$）时，式（5.64）退化为 KdV（Korteweg–de Vries）方程，该方程容许孤子解（Ablowitz and Segur, 1981）。反之，无色散（$a = 0$）时，式（5.64）退化为 Burgers 方程。进一步的讨论见 van Wijngaarden (1972)。

最后，通过比较式（5.1）与式（5.64），我们把 $beta_0$ 识别为低频非线性系数。如上所述，我们模型中的非线性完全来自混合物的压强—密度关系，即式（5.44），其中非线性通过式（5.47）进入。因此可写 $beta_0 = B / 2A$，因为对平面波而言，表达式 $beta = 1 + B / 2A$ 中的“1”来自连续性方程中的非线性（Hamilton and Blackstock, 1988），而我们已将其忽略。于是我们把

#eqn("5.65")[$ B/A = ((gamma + 1) mu C^2)/((1 + mu C)^2) $]

识别为有效非线性参数，它在 $mu C = 1$ 处取得最大值 $(gamma + 1) C / 4$，且当 $mu C << 1$ 时 $B/A prop mu$，当 $mu C >> 1$ 时 $B/A prop mu^(-1)$。图 5.8 中的虚线是对水中空气泡取值后绘出的式（5.65）。

式（5.65）在 $mu = 0$（纯液体，水的 $B/A = 5.0$）和 $mu = 1$（纯气体，空气的 $B/A = 0.4$）时不能给出正确的极限值，因为我们没有计入液体自身的非线性，且假定气体体积分数很小。这些附加的非线性可以利用式（2.24）计入，得到

#eqn("5.66")[$ B/A = ((gamma + 1) mu C^2 + (1 - mu)[2 + (B/A)_l])/[1 + mu (C - 1)]^2 - 2 $]

其中 $(B/A)_l$ 是液体的非线性参数。式（5.66）绘为图 5.8 中的实线（另见 Everbach, 1989），它在 $mu = 0$ 时退化为 $(B/A)_l$，在 $mu = 1$ 时退化为 $(gamma - 1)$［式（2.11）］，正如所要求的那样。将

图 5.8 中两条曲线表明，近似式（5.65）在 $10^(-7) <= mu <= 10^(-1)$ 范围内有效。对于 $(B/A)_l = 0$、$C' = 1$ 且 $mu << 1$ 的一般情形，式（5.65）均可恢复。

最后指出，对于 $mu << 1$，本节分析可以推广到包含混合液液相中传播所伴随的一切二次非线性效应：只需把式（5.24）的右端加到式（5.45）的右端即可。

== 参考文献

- Ablowitz, M. J., and Segur, H. (1981). Solitons and the Inverse Scattering Transform (SIAM, Philadelphia).
- Blackstock, D. T. (1985). Generalized Burgers equation for plane waves. J. Acoust. Soc. Am. 77, 2050–2053.
- Bunkin, F. V., Kravtsov, Yu. A., and Lyakhov, G. A. (1986). Acoustic analogues of nonlinear-optics phenomena. Sov. Phys. Usp. 29, 607–619.
- Cleveland, R. O., Hamilton, M. F., and Blackstock, D. T. (1996). Time-domain modeling of finite-amplitude sound in relaxing fluids. J. Acoust. Soc. Am. 99, 3312–3318.
- Commander, K. W., and Prosperetti, A. (1989). Linear pressure waves in bubbly liquids: Comparison between theory and experiments. J. Acoust. Soc. Am. 85, 732–746.
- Coppens, A. B. (1971). Theoretical study of finite-amplitude traveling waves in rigid-walled ducts: Behavior for strengths precluding shock formation. J. Acoust. Soc. Am. 49, 306–318.
- Everbach, E. C. (1989). Tissue composition determination via measurement of the acoustic nonlinearity parameter. Ph.D. thesis, Yale University, Chap. 3.
- Hamilton, M. F., and Blackstock, D. T. (1988). On the coefficient of nonlinearity β in nonlinear acoustics. J. Acoust. Soc. Am. 83, 74–77.
- Hamilton, M. F., and TenCate, J. A. (1987). Sum and difference frequency generation due to noncollinear wave interaction in a rectangular duct. J. Acoust. Soc. Am. 81, 1703–1712.
- Hamilton, M. F., and TenCate, J. A. (1988). Finite amplitude sound near cutoff in higher-order modes of a rectangular duct. J. Acoust. Soc. Am. 84, 327–334.
- Hamilton, M. F., and Zabolotskaya, E. A. (1991). Nonlinear propagation of sound in a liquid layer between a rigid and a free surface. J. Acoust. Soc. Am. 90, 1048–1055.
- Il’inskii, Yu. A., and Zabolotskaya, E. A. (1992). Cooperative radiation and scattering of acoustic waves by gas bubbles in liquids. J. Acoust. Soc. Am. 92, 2837–2841.
- Korpel, A. (1980). Frequency approach to nonlinear dispersive waves. J. Acoust. Soc. Am. 67, 1954–1958.
- Kuznetsov, V. V., Nakoryakov, V. E., Pokusaev, B. G., and Shreiber, I. R. (1978). Propagation of perturbations in a gas-liquid mixture. J. Fluid Mech. 85, 85–96.
- Landau, L. D., and Lifshitz, E. M. (1987). Fluid Mechanics, 2nd ed. (Pergamon, New York).
- Morse, P. M., and Ingard, K. U. (1986). Theoretical Acoustics (Princeton University Press, Princeton, N.J.), Chap. 9.
- Naze Tjøtta, J., and Tjøtta, S. (1987). Interaction of sound waves. Part I: Basic equations and plane waves. J. Acoust. Soc. Am. 82, 1425–1428.
- Ostrovskii, L. A., and Papilova, I. A. (1973). Nonlinear mode interaction and parametric amplification in acoustic waveguides. Sov. Phys. Acoust. 19, 45–50.
- Pierce, A. D. (1989). Acoustics: An Introduction to Its Physical Principles and Applications (Acoustical Society of America, New York).
- Polyakova, A. L., Soluyan, S. I., and Khokhlov, R. V. (1962). Propagation of finite disturbances in a relaxing medium. Sov. Phys. Acoust. 8, 78–82.
- Prosperetti, A. (1987). The equation of bubble dynamics in a compressible liquid. Phys. Fluids 30, 3626–3628.
- Rudenko, O. V., and Soluyan, S. I. (1977). Theoretical Foundations of Nonlinear Acoustics (Plenum, New York).
- Soluyan, S. I., and Khokhlov, R. V. (1962). Finite amplitude acoustic waves in a relaxing medium. Sov. Phys. Acoust. 8, 170–175.
- Temkin, S. (1990). Attenuation and dispersion of sound in bubbly fluids via the Kramers–Kronig relations. J. Fluid Mech. 211, 61–72.
- Van Doren, T. W. (1993). Propagation of finite amplitude sound in multiple waveguide modes. Ph.D. dissertation, The University of Texas at Austin, Sec. 3–1.
- van Wijngaarden, L. (1972). One-dimensional flow in liquids containing small gas bubbles. Ann. Rev. Fluid Mech. 4, 369–396.
- Webster, D. A., and Blackstock, D. T. (1977). Finite-amplitude saturation of plane sound waves in air. J. Acoust. Soc. Am. 62, 518–523.
- Whitham, G. B. (1974). Linear and Nonlinear Waves (Wiley, New York).
- Young, F. R. (1989). Cavitation (McGraw-Hill, New York), Chap. 2.
- Zabolotskaya, E. A. (1976). Acoustic second-harmonic generation in a liquid containing uniformly distributed air bubbles. Sov. Phys. Acoust. 21, 569–571.
- Zabolotskaya, E. A., and Shvartsburg, A. B. (1988). Propagation of finite amplitude waves in a waveguide. Sov. Phys. Acoust. 34, 493–495.
- Zabolotskaya, E. A., and Soluyan, S. I. (1973). Emission of harmonic and combination-frequency waves by air bubbles. Sov. Phys. Acoust. 18, 396–398.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
