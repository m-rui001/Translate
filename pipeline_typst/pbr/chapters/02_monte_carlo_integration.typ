// 2 Monte Carlo Integration
#import "../cetz_figs.typ": *
= 第 2 章 蒙特卡洛积分

渲染中充满了积分问题。除了光传输方程（1.1）之外，我们还将在后续章节中看到，积分方程也描述了与光有关的各种其他量，包括相机中的传感器响应、参与介质中光的衰减与散射，以及皮肤等材料的散射。这些积分方程通常没有解析解，因此我们必须借助数值方法。虽然梯形积分或高斯求积等标准数值积分技术能有效求解低维的光滑积分，但对于渲染中常见的高维和不连续积分，它们的收敛速度很差。蒙特卡洛积分技术为这一问题提供了一种解决方案。它们使用随机采样来计算积分，其收敛速率与被积函数的维数无关。

蒙特卡洛积分#footnote[为简洁起见，我们将把蒙特卡洛积分简称为“蒙特卡洛”。]有一个很有用的性质：为了估计积分$integral f (x) upright(d) x$的值，它只要求能够在定义域中的任意点计算被积函数$f (x)$。这一性质不仅使蒙特卡洛方法易于实现，也使其适用于种类繁多的被积函数。它可以自然地扩展到多维函数；在第 13 章中，我们将看到，#raw("RandomWalkIntegrator")中实现的光传输算法可以被理解为是在估计一个无限维积分的值。

对随机性的巧妙运用彻底改变了算法设计领域。随机化算法大致分为两类：#emph[拉斯维加斯]算法和#emph[蒙特卡洛]算法。拉斯维加斯算法会使用随机性，但最终总是给出相同的结果（例如，在快速排序中随机选择一个数组元素作为枢轴）。相比之下，蒙特卡洛算法会根据过程中所使用的具体随机数给出不同的结果，但#emph[平均而言]会给出正确答案。因此，通过对蒙特卡洛算法在同一输入上多次运行的结果取平均值，就有可能得到一个在统计意义上极有可能接近真实答案的结果。

下面几节将讨论蒙特卡洛积分的基本原理，重点介绍那些在#raw("pbrt")中得到广泛应用的内容。另请参阅附录 A，其中实现了系统中使用较少的一些其他蒙特卡洛采样函数。

== 2.1 蒙特卡洛：基础

由于蒙特卡洛积分以随机化为基础，本章首先简要回顾概率论与统计学中为该方法提供基础的一些思想。这样做不仅能让我们介绍基本的蒙特卡洛算法，也能引入用于评估其误差的数学工具。

=== 2.1.1 背景知识与概率回顾

我们首先定义一些术语，并回顾概率论的基本思想。这里假定读者已经熟悉基本的概率概念；需要更完整地了解这一主题的读者，可以参考 Sheldon Ross 的 #emph[Introduction to Probability Models]（2002）等教材。

#emph[随机变量]$X$是由某个随机过程选出的值。我们通常用大写字母表示随机变量，但少数表示特殊随机变量的希腊字母除外。随机变量总是从某个定义域中抽取，该定义域既可以是离散的（例如，一个固定的有限可能值集合），也可以是连续的（例如，实数集$bold(R)$）。将函数$f$应用于随机变量$X$，会得到一个新的随机变量$Y = f (X)$。

例如，掷骰子的结果是一个从事件集合$X_(i) ∈ {1 , 2 , 3 , 4 , 5 , 6}$中采样得到的离散随机变量。每个事件都有一个概率$p_(i) = frac(1, 6)$，而这些概率之和$sum p_(i)$必然为 1。像这样所有可能取值都具有相同概率的随机变量称为#emph[均匀]随机变量。给出离散随机变量概率的函数$p (X)$称为#emph[概率质量函数]（PMF），因此在这个例子中，我们也可以等价地写成$p (X) = frac(1, 6)$。

如果一个随机变量的概率不会影响另一个随机变量的概率，那么这两个随机变量就是#emph[独立]的。在这种情况下，两个随机变量的#emph[联合概率]$p (X , Y)$由它们各自概率的乘积给出：

#align(center)[$ p (X , Y) = p (X) p (Y) . $]

例如，表示对骰子六个面进行随机采样的两个随机变量是相互独立的。

对于#emph[相关]随机变量，其中一个的概率会影响另一个的概率。考虑一个袋子，里面装有一定数量的黑球和一定数量的白球。如果我们从袋中随机取出两个球，那么第二个球为白球的概率会受到第一个球颜色的影响，因为取出第一个球会改变袋中某一种球的剩余数量。我们称第二个球的概率以第一个球的选择为#emph[条件]。在这种情况下，取出两个球$X$和$Y$的联合概率由下式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (X , Y) = p (X) p (Y | X) , $, text(size: 8.5pt)[( 2.1 )])

其中，$p (Y | X)$是在给定$X$的某个值时，$Y$的#emph[条件概率]。

在下文中，随机变量的概率往往会以许多值为条件；例如，在选择用于采样光照的光源时，第 12.6.3 节中的#raw("BVHLightSampler")会考虑接收点的三维位置及其表面法线，因此光源的选择以它们为条件。不过，当条件变量很多，逐一列出会使符号变得晦涩时，我们通常会省略随机变量所依赖的条件变量。

一个特别重要的随机变量是#emph[标准均匀随机变量]，我们将其记为$xi$。该变量在其定义域$[0 , 1)$中独立且以均匀概率取所有值。这个特殊变量之所以重要，有两个原因。第一，在软件中很容易生成具有这种分布的变量——大多数运行时库都有恰好能完成这一任务的伪随机数生成器。#footnote[尽管蒙特卡洛理论建立在使用真正随机数的基础上，但在实践中，一个编写良好的伪随机数生成器（PRNG）就足够了。#raw("pbrt")使用了一个质量特别高的 PRNG，它返回的伪随机值序列在效果上与真随机数一样“随机”。对于那些无法接受 PRNG 的人，可以通过测量原子衰变或大气噪声等随机现象来获得真随机数，这类随机数可从 #emph[www.random.org] 等来源获取。]第二，我们可以取标准均匀随机变量$xi$，并将其映射到一个离散随机变量；如果满足以下条件，则选择$X_(i)$

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ sum_(j = 1)^(i - 1) p_(j) ≤ xi < sum_(j = 1)^(i) p_(j) . $, text(size: 8.5pt)[( 2.2 )])

对于光照应用，我们可能希望根据场景中每个光源的功率$upright(Phi)_(i)$相对于所有光源总功率的比例，来定义从该光源采样光照的概率：

#align(center)[$ p_(i) = frac(upright(Phi)_(i), sum_(j) upright(Phi)_(j)) . $]

注意，这些$p_(i)$值之和同样为 1。给定这样的逐光源概率后，可以使用$xi$来选择用于采样光照的光源。

随机变量的#emph[累积分布函数]（CDF）$P (x)$是指从该变量的分布中取得的一个值小于或等于某个值$x$的概率：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ P (x) = "probability" {X ≤ x} . $, text(size: 8.5pt)[( 2.3 )])

对于掷骰子的例子，$P (2) = frac(1, 3)$，因为六种可能性中有两种小于或等于 2。

#emph[连续随机变量]会在连续定义域的范围内取值，例如实数、单位球面上的方向，或场景中物体表面的点。除了$xi$之外，连续随机变量的另一个例子是在 0 到 2 之间的实数范围内取值的随机变量，其取任意特定值$x$的概率与该值$2 - x$成正比：该随机变量取 0 附近的值的可能性是取 1 附近的值的两倍，依此类推。

#emph[概率密度函数]（PDF）将这一思想形式化：它描述了随机变量取某个特定值的相对概率，是 PMF 在连续情形下的对应物。PDF $p (x)$ 是随机变量 CDF 的导数，

#align(center)[$ p (x) = frac(upright(d) P (x), upright(d) x) . $]

对于均匀随机变量，$p (x)$ 是一个常数；这是均匀性的直接结果。对于 $xi$，我们有

#align(center)[$ p (x) = cases(1 & x ∈ [0 , 1), 0 & "否则" .) $]

PDF 必然非负，并且在其定义域上的积分总为 1。但要注意，它在某一点 $x$ 处的值并#emph[不]一定小于 1。

给定定义域中的一个区间 $[a , b]$，对 PDF 积分即可得到随机变量落在该区间内的概率：

#align(center)[$ "probability" {x ∈ [a , b]} = integral_(a)^(b) p (x) upright(d) x = P (b) - P (a) . $]

这可以直接由微积分第一基本定理和 PDF 的定义得出。

=== 2.1.2 期望值

函数 $f$ 的#emph[期望值] $E_(p) [f (x)]$ 定义为该函数在其定义域 $D$ 上按某个值的分布 $p (x)$ 所得的平均值。其定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ E_(p) [f (x)] = integral_(D) f (x) p (x) upright(d) x . $, text(size: 8.5pt)[( 2.4 )])

举个例子，考虑求余弦函数在 $0$ 到 $pi$ 之间的期望值，其中 $p$ 服从均匀分布。由于 PDF $p (x)$ 在定义域上的积分必须为 1，故 $p (x) = 1 / pi$，因此#footnote[在用均匀分布计算期望值时，我们会省略 Ep 中的下标 p。]

#align(center)[$ E [cos x] = integral_(0)^(pi) frac(cos x, pi) upright(d) x = frac(1, pi) (sin pi - sin 0) = 0 , $]

这正是预期的结果。（观察 $cos x$ 在 $[0 , pi]$ 上的图像即可明白原因。）

期望值具有若干由其定义直接得出的有用性质：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, E [a f (x)], = a E [f (x)]; E [sum_(i = 1)^(n) f (X_(i))], = sum_(i = 1)^(n) E [f (X_(i))] .) $, text(size: 8.5pt)[( 2.5 )])

在接下来的几节的推导中，我们会反复使用这些性质。

=== 2.1.3 蒙特卡洛估计量

现在我们可以定义蒙特卡洛估计量了，它用于近似任意积分的值。假设我们想计算一个一维积分 $integral_(a)^(b) f (x) upright(d) x$。给定一组独立的均匀随机变量 $X_(i) ∈ [a , b]$，蒙特卡洛估计量断言：该估计量的期望值

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ F_(n) = frac(b - a, n) sum_(i = 1)^(n) f (X_(i)) , $, text(size: 8.5pt)[( 2.6 )])

$E [F_(n)]$ 等于该积分。这一事实只需几步即可证明。首先，注意随机变量 $X_(i)$ 对应的 PDF $p (x)$ 必须等于 $1 / (b - a)$，因为 $p$ 不仅必须是常数，还必须在定义域 $[a , b]$ 上积分为 1。然后利用式 (2.4) 和式 (2.5) 的性质进行代数推导，可得

#align(center)[$ mat(delim: #none, align: #left, E [F_(n)], = E [frac(b - a, n) sum_(i = 1)^(n) f (X_(i))]; , = frac(b - a, n) sum_(i = 1)^(n) E [f (X_(i))]; , = frac(b - a, n) sum_(i = 1)^(n) integral_(a)^(b) f (x) p (x) upright(d) x; , = frac(1, n) sum_(i = 1)^(n) integral_(a)^(b) f (x) upright(d) x; , = integral_(a)^(b) f (x) upright(d) x .) $]

将这一估计量扩展到多维或复杂的积分定义域非常直接：从均匀的多维 PDF 中取 $n$ 个独立样本 $X_(i)$，然后以相同的方式应用该估计量。例如，考虑如下三维积分

#align(center)[$ integral_(z_(0))^(z_(1)) integral_(y_(0))^(y_(1)) integral_(x_(0))^(x_(1)) f (x , y , z) upright(d) x upright(d) y upright(d) z . $]

如果样本 $X_(i) = (x_(i) , y_(i) , z_(i))$ 从立方体 $[x_(0) , x_(1)] × [y_(0) , y_(1)] × [z_(0) , z_(1)]$ 中均匀选取，那么 PDF $p (X)$ 就是常数

#align(center)[$ frac(1, (x_(1) - x_(0))) frac(1, (y_(1) - y_(0))) frac(1, (z_(1) - z_(0))) , $]

估计量则为

#align(center)[$ frac((x_(1) - x_(0)) (y_(1) - y_(0)) (z_(1) - z_(0)), n) sum_(i = 1)^(n) f (X_(i)) . $]

对均匀随机变量的限制可以通过一个小的推广来放宽。这是重要的一步，因为精心选择抽取样本所用的 PDF，是降低蒙特卡洛误差的一项关键技术，我们将在 2.2.2 节中介绍。如果随机变量 $X_(i)$ 从 PDF $p (x)$ 中抽取，那么可以改用估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ F_(n) = frac(1, n) sum_(i = 1)^(n) frac(f (X_(i)), p (X_(i))) $, text(size: 8.5pt)[( 2.7 )])

来估计该积分。对 $p (x)$ 的唯一限制是：在所有满足 $abs(f (x)) > 0$ 的 $x$ 处它必须非零。

同样不难看出，该估计量的期望值正是所求的 $f$ 的积分：

#align(center)[$ mat(delim: #none, align: #left, E [F_(n)], = E [frac(1, n) sum_(i = 1)^(n) frac(f (X_(i)), p (X_(i)))]; , = frac(1, n) sum_(i = 1)^(n) integral_(a)^(b) frac(f (x), p (x)) p (x) upright(d) x; , = frac(1, n) sum_(i = 1)^(n) integral_(a)^(b) f (x) upright(d) x; , = integral_(a)^(b) f (x) upright(d) x .) $]

现在我们就能理解 #raw("RandomWalkIntegrator") 的实现中因子 $1 / (4 pi)$ 的由来了：方向是在单位球上均匀采样的，而单位球的面积为 $4 pi$。由于 PDF 在采样定义域上被归一化，它必须取常数值 $1 / (4 pi)$。应用式 (2.7) 的估计量时，该值就出现在分母中。

使用蒙特卡洛方法时，样本数 $n$ 可以任意选取，与被积函数的维度无关。这是蒙特卡洛相对传统确定性求积技术的另一个重要优势：后者通常需要随维度呈指数增长的样本数。

=== 2.1.4 蒙特卡洛估计量的误差

仅证明蒙特卡洛估计量收敛到正确答案还不足以说明使用它的合理性；其收敛速度同样重要。#emph[方差]，即函数偏离其期望值的平方的期望，是刻画蒙特卡洛估计量收敛性的有用方式。估计量 $F$ 的方差定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ V [F] = E [(F - E [F])^(2)] , $, text(size: 8.5pt)[( 2.8 )])

由此可得

#align(center)[$ V [a F] = a^(2) V [F] . $]

结合这一性质与式 (2.5)，可以得到方差的另一种表达式：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ V [F] = E [F^(2)] - E [F]^(2) . $, text(size: 8.5pt)[( 2.9 )])

因此，方差等于平方的期望减去期望的平方。

如果估计量是独立随机变量之和（例如蒙特卡洛估计量 $F_(n)$），那么和的方差等于各个随机变量方差之和：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ V [sum_(i = 1)^(n) X_(i)] = sum_(i = 1)^(n) V [X_(i)] . $, text(size: 8.5pt)[( 2.10 )])

由式 (2.10) 容易证明，方差随样本数 $n$ 线性下降。由于方差是误差的平方，蒙特卡洛估计的误差随样本数只能以 $O (n^(-1 / 2))$ 的速率下降。虽然标准求积技术在一维情形下收敛更快，但随着被积函数维度的增加，其性能会呈指数级恶化，而蒙特卡洛的收敛速度与维度无关，因此蒙特卡洛是高维积分唯一实用的数值积分算法。

在观察场景的渐进式渲染时，蒙特卡洛误差以 $O (n^(-1 / 2))$ 速率降低这一特性显而易见：所有像素都在逐步增加采样。在最初的几个样本阶段，由于样本数翻倍所需的额外计算量相对较小，图像改善很快。而到了已采集数十或数百个样本之后，每次样本翻倍都需要长得多的时间，图像中残留的误差也要很久才能消失。

方差随样本数增加而线性下降，使得比较不同的蒙特卡洛估计量变得容易。考虑两个估计量，第二个的方差是第一个的一半，但计算一次估计所需的时间是第一个的三倍；哪一个更好？此时第一个更优：在第二个所耗的时间内，它可以采集三倍的样本，从而获得 $3 ×$ 的方差缩减。这一概念可以概括为估计量 $F$ 的#emph[效率]，其定义为

#align(center)[$ epsilon.alt [F] = frac(1, V [F] T [F]) , $]

其中 $V [F]$ 是其方差，$T [F]$ 是计算其值所需的运行时间。

并非所有积分估计量的期望值都等于积分的真实值。这样的估计量称为#emph[有偏]估计量，其中差值

#align(center)[$ beta = E [F] - integral f (x) upright(d) x $]

就是偏差的大小。如果有偏估计量能比无偏估计量更快地接近正确结果，它仍可能具有实用价值。Kalos 和 Whitlock（1986，第 36–37 页）给出了下面的例子：考虑估计区间 0 到 1 上均匀分布 $X_(i) ∼ p$ 的均值。可以使用估计量

#align(center)[$ frac(1, n) sum_(i = 1)^(n) X_(i) , $]

也可以使用有偏估计量

#align(center)[$ frac(1, 2) max (X_(1) , X_(2) , … , X_(n)) . $]

第一个估计量是无偏的，但其方差的阶为 $O (n^(-1))$。第二个估计量的期望值为

#align(center)[$ 0.5 frac(n, n + 1) ≠ 0.5 , $]

因此它是有偏的，尽管它的方差为 $O (n^(-2))$，这要好得多。该估计量具有一个有用的性质：当样本数 $n$ 趋于无穷时，其误差在极限下趋于 0；这样的估计量是#emph[一致的]。#footnote[从技术上讲，方差为无穷大的估计量可能是无偏的，但并不一致。不过，这类估计量通常不会出现在渲染中。] 在 #raw("pbrt") 中使用的大多数蒙特卡洛估计量都是无偏的，显著的例外是实现了光子映射算法的 #raw("SPPMIntegrator")。

与方差密切相关的是#emph[均方误差]（MSE），它定义为估计量与真实值之差的平方的期望，

#align(center)[$ M S E [F] = E [(F - integral f (x) upright(d) x)^(2)] . $]

对于无偏估计量，MSE 等于方差；否则，它等于方差与估计量偏差平方之和。

对于某些简单的估计量，可以用闭式形式求得其方差和 MSE，但渲染中大多数令人感兴趣的估计量都无法这样做。不过，能够量化这些值仍然很有用。为此，可以使用一组独立随机变量 $X_(i)$ 来计算#emph[样本方差]。公式 (2.8) 给出了一种计算一组 $n$ 个随机变量 $X_(i)$ 的样本方差的方法。如果将#emph[样本均值]计算为它们的平均值，即 $overline(X) = (1 / n) sum X_(i)$，那么样本方差为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(1, n - 1) sum_(i = 1)^(n) (X_(i) - overline(X))^(2) . $, text(size: 8.5pt)[( 2.11 )])

这里除以 $n - 1$ 而不是 $n$ 是#emph[贝塞尔校正]，它确保样本方差是方差的无偏估计。（另见附录 B.2.11，其中介绍了一种数值稳定的样本方差计算方法。）

样本方差本身也是对方差的一个估计，因此它自身也有方差。例如，考虑一个随机变量：它有 99.99% 的时间取值为 1，有 0.01% 的时间取值为 100 万。如果我们对它随机抽取十个样本，且这些样本的值全为 1，那么样本方差会表明该随机变量的方差为零，尽管它的实际方差要大得多。

如果能够计算出积分 $tilde(F) ≈ integral f (x) upright(d) x$ 的准确估计值（例如，通过使用大量样本），那么均方误差可以估计为

#align(center)[$ M S E [F] ≈ frac(1, n) sum_(i = 1)^(n) (f (X_(i)) - tilde(F))^(2) . $]

#raw("pbrt") 发行版中提供的 #raw("imgtool") 实用程序可以通过其 #raw("diff") 选项，计算一幅图像相对于参考图像的 MSE。

== 2.2 提高效率

对于无偏蒙特卡洛估计量，我们很幸运地拥有一个可靠的关系，可以将采样数量与方差（进而与误差）联系起来。如果渲染图像的噪声大到无法接受，增加采样数量将以可预测的方式减小误差，而且只要计算量足够，就能生成质量合格的图像。

然而，计算需要时间，而且时间往往并不充裕。电影的交付期限可能迫在眉睫，或者实时渲染器中六十分之一秒的时间片可能即将结束。由于采样数量因此受到限制，减少方差的唯一选择就是设法更充分地利用能够采集的样本。幸运的是，人们已经开发出多种技术，通过充分利用所采集的样本来改进基本的蒙特卡洛估计量；这里我们将讨论 #raw("pbrt") 中使用的几种最重要的技术。

=== 2.2.1 分层采样

一类经典而有效的方差缩减技术，是通过精心布置样本来更好地捕捉被积函数的特征（更准确地说，是降低漏掉重要特征的可能性）。这些技术在 #raw("pbrt") 中得到了广泛使用。分层采样将积分域分解为若干区域，并在每个区域中放置样本；这里我们将根据其方差缩减性质来分析这种方法。稍后在 8.2.1 节中，我们将借助基于傅里叶分析的工具进一步深入理解它。

分层采样将积分域 $upright(Lambda)$ 细分为 $n$ 个互不重叠的区域 $upright(Lambda)_(1) , upright(Lambda)_(2) , … , upright(Lambda)_(n)$。每个区域称为一个#emph[层]，并且它们必须完全覆盖原始积分域：

#align(center)[$ ∪_(i = 1)^(n) upright(Lambda)_(i) = upright(Lambda) . $]

为了从 $upright(Lambda)$ 中抽取样本，我们将按照各层内的密度 $p_(i)$，从每个 $upright(Lambda)_(i)$ 中抽取 $n_(i)$ 个样本。一个简单的例子是对像素进行超采样。使用分层采样时，像素周围的区域被划分为一个 $k × k$ 网格，并在每个网格单元内均匀地抽取一个样本。这比抽取 $k^(2)$ 个随机样本更好，因为采样位置不太可能聚集在一起。这里我们将说明这种技术为何能够减小方差。

在单独一层 $upright(Lambda)_(i)$ 内，蒙特卡洛估计为

#align(center)[$ F_(i) = frac(1, n_(i)) sum_(j = 1)^(n_(i)) frac(f (X_(i , j)), p_(i) (X_(i , j))) , $]

其中 $X_(i , j)$ 是从密度 $p_(i)$ 中抽取的第 $j$ 个样本。总体估计为 $F = sum_(i) v_(i) F_(i)$，其中 $v_(i)$ 是层 $i$ 的体积占比（$v_(i) ∈ (0 , 1]$）。

被积函数在层 $i$ 内的真实值为

#align(center)[$ mu_(i) = E [f (X_(i , j))] = frac(1, v_(i)) integral_(upright(Lambda)_(i)) f (x) upright(d) x , $]

而该层内的方差为

#align(center)[$ sigma_(i)^(2) = frac(1, v_(i)) integral_(upright(Lambda)_(i)) (f (x) - mu_(i))^(2) upright(d) x . $]

因此，当该层内有 $n_(i)$ 个样本时，每层估计量的方差为 $sigma_(i)^(2) / n_(i)$。这表明总体估计量的方差为

#align(center)[$ mat(delim: #none, align: #left, V [F], = V [sum v_(i) F_(i)]; , = sum V [v_(i) F_(i)]; , = sum v_(i)^(2) V [F_(i)]; , = sum frac(v_(i)^(2) sigma_(i)^(2), n_(i)) .) $]

如果我们作出一个合理的假设，即样本数 $n_(i)$ 与体积 $v_(i)$ 成正比，那么就有 $n_(i) = v_(i) n$，并且总体估计量的方差为

#align(center)[$ V [F_(n)] = frac(1, n) sum v_(i) sigma_(i)^(2) . $]

为了将这一结果与未分层时的方差进行比较，我们注意到，选择一个未分层样本等价于先按照由各层体积 $v_(i)$ 定义的离散概率分布选择一个随机层 $I$，然后在 $upright(Lambda)_(I)$ 中选择一个随机样本 $X$。从这个意义上说，$X$ 是在给定 $I$ 的条件下#emph[有条件地]选择的，因此可以利用条件概率证明

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ V [F] = frac(1, n) [sum v_(i) sigma_(i)^(2) + sum v_(i) (mu_(i) - Q)^(2)] , $, text(size: 8.5pt)[( 2.12 )])

其中 $Q$ 是 $f$ 在整个域 $upright(Lambda)$ 上的均值。#footnote[这一结果的推导参见 Veach（1997）。]

关于式 (2.12) 有两点需要注意。首先，我们知道右边的和必定非负，因为方差总是非负的。其次，该式表明分层采样永远不会增大方差。除非右边的和恰好为 0，否则分层总是能降低方差。只有当函数 $f$ 在每个分层 $upright(Lambda)_(i)$ 上的均值都相同时，这个和才可能为 0。要让分层采样发挥最佳效果，我们希望最大化右边的和，因此最好让各分层的均值尽可能不相等。这解释了为什么在完全不了解函数 $f$ 的情况下，#emph[紧凑]的分层是可取的：如果分层很宽，其中会包含更多变化，其 $mu_(i)$ 也会更接近真实均值 $Q$。

图 2.1 展示了在渲染包含光泽反射的图像时，使用分层采样与独立随机分布进行采样的效果对比。分层采样在几乎不增加运行时间的情况下，显著降低了方差。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Monte_Carlo_Integration__bunny-independent.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 独立])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Monte_Carlo_Integration__bunny-stratified.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 分层])),
)
  ],
  caption: [图 2.1：与 (b) 采用分层分布的采样方向相比，(a) 使用独立随机采样时方差更高，图像噪声也更多。#emph[（兔子模型由斯坦福计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

分层采样的主要缺点是，它与标准数值求积一样，会受到“维数灾难”的影响。在 $D$ 个维度上进行完全分层，且每个维度划分为 $S$ 层，需要 $S^(D)$ 个样本，这很快就会变得难以承受。幸运的是，通常可以对其中一些维度独立进行分层，然后随机组合来自不同维度的样本；第 8.5 节将采用这种方法。选择对哪些维度进行分层时，应优先分层那些对被积函数值的影响往往高度相关的维度（Owen 1998）。

=== 2.2.2 重要性采样

重要性采样是一种强大的方差缩减技术，它利用了这样一个事实：蒙特卡洛估计量

#align(center)[$ F_(n) = frac(1, n) sum_(i = 1)^(n) frac(f (X_(i)), p (X_(i))) $]

如果样本取自与被积函数中的函数 $f (x)$ 相似的分布 $p (x)$，收敛速度就会更快。在这种情况下，当被积函数的值相对较大时，抽取到样本的可能性也更高。重要性采样是渲染中最常用的方差缩减技术之一，因为它易于应用，并且在使用良好的采样分布时非常有效。

为了说明为什么这类采样分布能够降低误差，首先考虑使用分布 $p (x) ∝ f (x)$ 或 $p (x) = c f (x)$ 的效果。#footnote[我们通常假设 f(x) ≥ 0；若其为负，则可取 p(x) ∝ |f(x)|。关于该主题的更多讨论，请参见“延伸阅读”一节。] 很容易证明，概率密度函数的归一化要求

#align(center)[$ c = frac(1, integral f (x) upright(d) x) . $]

要找到这样的概率密度函数，就必须知道该积分的值，而这恰恰是我们一开始想要估计的量。尽管如此，如果我们#emph[能够]从这个分布中采样，那么估计量中求和的每一项都会具有如下值

#align(center)[$ frac(f (X_(i)), p (X_(i))) = frac(1, c) = integral f (x) upright(d) x . $]

该估计量的方差为零！当然，这显然荒谬，因为如果我们能够直接对 $f$ 进行积分，就不会费心使用蒙特卡洛方法了。不过，如果能找到一种与 $f (x)$ 形状相似的密度 $p (x)$，方差就会减小。

作为一个更贴近实际的例子，考虑图 2.2(a) 中在 $[0 , 1]$ 上绘制的高斯函数 $f (x) = upright(e)^(- 1000 (x - 1 / 2)^(2))$。在其定义域的大部分区域内，该函数的值都接近于零。使用 $X < 0.2$ 或 $X > 0.3$ 得到的样本 $X$ 对估计积分值帮助不大，因为它们无法提供函数值在 $1 / 4$ 附近隆起程度的信息。采用均匀采样和基本蒙特卡洛估计量时，方差约为 $0.0365$。

如果改为从分段常数分布中抽取样本

#align(center)[$ p (x) = cases(0.1 & x ∈ [0 , 0.45), 9.1 & x ∈ [0.45 , 0.55), 0.1 & x ∈ [0.55 , 1) ,) $]

该分布绘制于图 2.2(b) 中；若改用式 (2.7) 中的估计量，方差大约会降低 $6.7 ×$ 倍。图 2.2(c) 展示了从该分布中选取的一组具有代表性的 6 个点；可以看到，大多数对 $f (x)$ 的求值都落在其值并非接近于零的有趣区域中。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Monte_Carlo_Integration__narrow-gaussian.svg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Monte_Carlo_Integration__piecewise-gaussian-pdf.svg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Monte_Carlo_Integration__piecewise-gaussian-samples.svg", width: 100%))),
)
  ],
  caption: [图 2.2：(a) 一个狭窄的高斯函数，在区间 $[0 , 1]$ 的大部分范围内取值接近于零。若用式 (2.6) 的基本蒙特卡洛估计量来对该函数积分，方差会相对较高，因为大多数样本的取值都接近于零。(b) 一个大致逼近该函数分布的概率密度函数。若使用这个概率密度函数来生成样本，方差会大幅降低。(c) 根据 (b) 生成的样本分布的典型示例。],
  numbering: none,
  gap: 8pt,
)

不过，如果所选分布不当，重要性采样反而会增加方差。此时不妨考虑改用该分布。

#align(center)[$ p (x) = cases(1.2 & x ∈ [0 , 0.4), 0.2 & x ∈ [0.4 , 0.6), 1.2 & x ∈ [0.6 , 1) ,) $]

用于估计高斯函数的积分。该 PDF 会提高在函数值接近零处进行采样的概率，并降低在函数值绝对值较大处进行采样的概率。

这个概率密度函数不仅会在被积函数较大的地方生成更少的样本，而且当它这样做时，蒙特卡洛估计量中 $f (x) / p (x)$ 的幅值会特别高，因为在该区域 $p (x) = 0.4$。其结果是与均匀采样相比方差大约高出 $5.4 ×$，与上面更好的概率密度函数相比方差几乎高出 $36 ×$。在渲染的蒙特卡洛积分中，由于计算被积函数通常需要付出追踪一条光线的代价，因此最好尽量减少采样次数；使用较差的采样分布再靠计算更多样本来弥补，并不是一个可取的选择。

=== 2.2.3 多重重要性采样

我们经常会遇到由两个或更多函数的乘积构成的积分：$integral f_(a) (x) f_(b) (x) upright(d) x$。通常可以为各个因子分别推导独立的重要性采样策略，却无法得到一个与它们的乘积相匹配的策略。这种情况在光传输所涉及的积分中尤为常见，例如光传输方程 (1.1) 中 BSDF、入射辐射亮度与余弦因子的乘积。

为了理解将蒙特卡洛应用于这类乘积时所面临的挑战，我们暂且假设运气不错，恰好拥有两个采样分布 $p_(a)$ 和 $p_(b)$，它们与 $f_(a)$ 和 $f_(b)$ 的分布完全吻合。（在实际中，通常并不会如此理想。）使用式 (2.7) 的蒙特卡洛估计量时，我们有两种选择：可以用 $p_(a)$ 抽取样本，此时得到的估计量为

#align(center)[$ frac(f (X), p_(a) (X)) = frac(f_(a) (X) f_(b) (X), p_(a) (X)) = c f_(b) (X) , $]

其中，$c$ 是一个常数，等于 $f_(a)$ 的积分，因为 $p_(a) (x) ∝ f_(a) (x)$。该估计量的方差与 $f_(b)$ 的方差成正比，而后者本身可能很大。#footnote[请注意，公式 (2.8) 中对方差的定义并不排除计算函数本身的方差。] 反过来，我们也可以从 $p_(b)$ 中采样，但这样得到的估计量，其方差与 $f_(a)$ 的方差成正比，同样可能很大。在更常见的情况下，采样分布只与其中一个因子近似匹配，此时情况通常还会更糟。

遗憾的是，显而易见的解决办法——从两个分布中各取一些样本，然后对两个估计量取平均——也好不了多少。由于方差具有可加性，一旦估计量中混入了方差，就无法通过将它与另一个低方差估计量相加来消除。

多重重要性采样（MIS）正是为了解决这一问题，它是一种易于实现的方差缩减技术。其基本思想是：在估计积分时，应当从多个采样分布中抽取样本，并希望其中至少有一个分布能较好地匹配被积函数的形状，即使我们事先并不知道是哪一个。随后，MIS 提供了一种对各技术所得样本进行加权的方法，能够消除由被积函数取值与采样密度不匹配所导致的巨大方差峰值。甚至可以鼓励使用只针对特殊情况的专用采样例程，因为在这些情况出现时，它们能降低方差，而通常只需付出相对较小的代价。

对于两个采样分布 $p_(a)$ 和 $p_(b)$，并从每个分布中各取一个样本 $X ∼ p_(a)$ 和 $Y ∼ p_(b)$，MIS 蒙特卡洛估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(a) (X) frac(f (X), p_(a) (X)) + w_(b) (Y) frac(f (Y), p_(b) (Y)) , $, text(size: 8.5pt)[( 2.13 )])

其中，$w_(a)$ 和 $w_(b)$ 是加权函数，选择它们使得该估计量的期望值等于 $f (x)$ 的积分值。

更一般地，给定 $n$ 个采样分布 $p_(i)$，并从第 $i$ 个分布中抽取 $n_(i)$ 个样本 $X_(i , j)$，MIS 蒙特卡洛估计量为

#align(center)[$ F_(n) = sum_(i = 1)^(n) frac(1, n_(i)) sum_(j = 1)^(n_(i)) w_(i) (X_(i , j)) frac(f (X_(i , j)), p_(i) (X_(i , j))) . $]

（为使估计量无偏，加权函数必须满足的完整条件是：在 $f (x) ≠ 0$ 时它们的和为 1，$sum_(i = 1)^(n) w_(i) (x) = 1 ,$，并且如果 $p_(i) (x) = 0$，则 $w_(i) (x) = 0$。）

令 $w_(i) (X) = 1 / n$ 对应于将各个估计量直接相加的情况，而我们已经看到，这是一种无效的方差缩减方式。更好的做法是，当相应的采样技术与被积函数匹配良好时，让加权函数相对较大；匹配不佳时，让加权函数相对较小，从而减小高方差样本的贡献。

实践中，加权函数的一个良好选择是#emph[平衡启发式]。它不仅考虑实际用于生成样本的那一种方式，还考虑生成该样本的所有不同方式，以此实现上述目标。平衡启发式对第 $i$ 种采样技术的加权函数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(i) (x) = frac(n_(i) p_(i) (x), sum_(j) n_(j) p_(j) (x)) . $, text(size: 8.5pt)[( 2.14 )])

采用平衡启发式，并使用我们从两种采样技术中各取一个样本的例子，式 (2.13) 的估计量可化为

#align(center)[$ frac(f (X), p_(a) (X) + p_(b) (X)) + frac(f (Y), p_(a) (Y) + p_(b) (Y)) . $]

每次计算 $f$ 时，样本都除以对应样本在所有概率密度函数下的概率之和，而不是只除以生成该样本的那个概率密度函数。因此，如果 $p_(a)$ 在某一点生成样本的概率较低，而 $p_(b)$ 在该点的概率较高，那么除以 $p_(a) (X) + p_(b) (X)$ 就会减小该样本的贡献。实际上，从 $p_(a)$ 中采得这类样本时，它们会被赋予较低权重，因为与 $p_(b)$ 相关的采样技术在积分域中的相应点更有效。只要其中一种采样技术在函数取值较大的点上具有合理的采样概率，MIS 权重就能显著降低方差。

#raw("BalanceHeuristic()") 针对两个分布 $p_(a)$ 和 $p_(b)$ 的具体情况计算式 (2.14)。在 #raw("pbrt") 中，我们不需要更一般的多分布情形。

```
<<Sampling Inline Functions>>=
Float BalanceHeuristic(int nf, Float fPdf, int ng, Float gPdf) {
    return (nf * fPdf) / (nf * fPdf + ng * gPdf);
}
```

实践中，#emph[幂启发式]往往能进一步降低方差。对于指数 $beta$，幂启发式为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(i) (x) = frac((n_(i) p_(i) (x))^(beta), sum_(j) (n_(j) p_(j) (x))^(beta)) . $, text(size: 8.5pt)[( 2.15 )])

注意，幂启发式与平衡启发式形式相似，但它会进一步减小相对较低概率所对应的贡献。在我们的实现中，$beta = 2$ 被硬编码在实现里；该参数值在实践中通常效果良好。

```
<<Sampling Inline Functions>>+=
Float PowerHeuristic(int nf, Float fPdf, int ng, Float gPdf) {
    Float f = nf * fPdf, g = ng * gPdf;
    return Sqr(f) / (Sqr(f) + Sqr(g));
}
```

即使不从所有分布中采样，也可以应用多重重要性采样。这种方法称为#emph[单样本模型]。这里不给出推导，但可以证明：给定被积函数 $f (x)$，如果以概率 $q_(i)$ 从一组技术中选出采样技术 $p_(i)$，并从 $p_(i)$ 中抽取样本 $X$，那么#emph[单样本估计量]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(w_(i) (X), q_(i)) frac(f (X), p_(i) (X)) $, text(size: 8.5pt)[( 2.16 )])

将给出该积分的无偏估计。对于单样本模型，平衡启发式可证明是最优的。

多重重要性采样的一个缺点是，如果其中一种采样技术与被积函数非常匹配，MIS 可能会略微增大方差。对于渲染应用而言，在那些否则可能产生高方差的情况下，MIS 所带来的方差缩减几乎总是值得的。

==== MIS 补偿

多重重要性采样通常使用多个概率分布，并且每个分布本身都适用于对被积函数进行重要性采样，即在被积函数非零的任何位置，生成样本的概率都非零。然而，使用 MIS 时，并不要求所有概率密度函数在函数值非零的位置都非零；只需其中一个满足即可。

这一观察促成了一种名为#emph[MIS 补偿]的技术的发展，它可以进一步降低方差。其动机在于，如果所有采样分布都会向被积函数取值较小的区域分配一定的采样概率，那么这些区域往往会被过度采样，而被积函数取值较高的区域则采样不足。

MIS 补偿基于这样一种思想：锐化一个或多个（但不是全部）概率分布，例如，调整这些分布，使它们在原先概率较低的区域具有零概率。例如，可以通过以下方式定义一个新的采样分布 $p'$

#align(center)[$ p' (x) = frac(max (0 , p (x) - delta), integral max (0 , p (x) - delta) upright(d) x) , $]

其中 $delta$ 为某个固定值。

对于表格化的采样分布，这种技术尤其容易应用。在第 12.5 节中，它被有效地用于环境贴图光源的采样。

=== 2.2.4 俄罗斯轮盘赌

俄罗斯轮盘赌是一种可以通过跳过对最终结果贡献很小的样本的求值，来提高蒙特卡洛估计效率的技术。在渲染中，我们经常遇到如下形式的估计量

#align(center)[$ frac(f (X) v (X), p (X)) , $]

其中，被积函数由一些易于求值的因子 $f (X)$（例如与表面如何散射光相关的因子）以及其他求值代价更高的因子组成，例如需要追踪一条光线的二值可见性因子 $v (X)$。在这些情况下，求值该估计量的大部分计算开销都在于 $v$。

如果 $f (X)$ 为零，那么显然值得跳过求值 $v (X)$ 的工作，因为它的值不会影响估计量的结果。然而，如果我们在 $f (X)$ 较小但不为零时也跳过求值，就会给估计量引入偏差，并系统性地低估被积函数的值。俄罗斯轮盘赌解决了这个问题，使得在 $f (X)$ 的值较小但不一定为 0 时也可以跳过光线追踪，同时平均意义上仍能计算出正确的值。

为了应用俄罗斯轮盘赌，我们选定某个终止概率 $q$。这个值几乎可以以任意方式选取；例如，它可以基于对所选特定样本的被积函数值的估计，当被积函数值越小时该概率越大。以概率 $q$，该样本的估计量不被求值，而是用某个常数值 $c$ 代替（通常使用 $c = 0$）。以概率 $1 - q$，估计量仍然被求值，但要乘以因子 $1 / (1 - q)$ 加权，这有效地补偿了被跳过的样本。

于是我们得到新的估计量

#align(center)[$ F' = cases(frac(F - q c, 1 - q) & xi > q, c & "否则" .) $]

很容易看出，它的期望值与原估计量的期望值相同：

#align(center)[$ E [F'] = (1 - q) (frac(E [F] - q c, 1 - q)) + q c = E [F] . $]

俄罗斯轮盘赌从不降低方差。事实上，除非 $c = F$ 恰好成立，否则它总会增加方差。然而，如果概率选取得当，使得那些对最终结果贡献可能很小的样本被跳过，它确实能提高蒙特卡洛的效率。

=== 2.2.5 分裂采样

俄罗斯轮盘赌减少样本数量，而分裂采样则增加多维积分在某些维度上的样本数量，以提高效率。举个例子，考虑如下一般形式的积分

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(A) integral_(B) f (x , y) upright(d) x upright(d) y . $, text(size: 8.5pt)[( 2.17 )])

使用标准的重要性采样估计量，我们可能会从相互独立的分布 $X_(i) ∼ p_(x)$ 和 $Y_(i) ∼ p_(y)$ 中抽取 $n$ 个样本，并计算

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(1, n) sum_(i = 1)^(n) frac(f (X_(i) , Y_(i)), p_(x) (X_(i)) p_(y) (Y_(i))) . $, text(size: 8.5pt)[( 2.18 )])

分裂采样使我们能够将如下想法形式化：对于在 $A$ 中取得的每个样本，在 $B$ 上的积分取多个样本。采用分裂采样时，我们可以为每个样本 $X_(i)$ 取 $m$ 个样本 $Y_(i , j)$，从而得到估计量

#align(center)[$ frac(1, n) sum_(i = 1)^(n) frac(1, m) sum_(j = 1)^(m) frac(f (X_(i) , Y_(i , j)), p_(x) (X_(i)) p_(y) (Y_(i , j))) . $]

如果能够对每个 $X_(i)$ 部分地求值 $f (X_(i) , ⋅)$，那么我们就可以比使用式 (2.18) 取 $n m$ 个相互独立的 $X_(i)$ 值更高效地计算出总共 $n m$ 个样本。

以渲染中的一个例子来说明：形如式 (2.17) 的积分被用来计算图像中像素的颜色：在像素面积 $A$ 上求积分，其中在像素内的每一点 $x$ 处，向场景追踪一条光线，并用半球上的积分（此处记为 $B$）计算交点处的反射辐射亮度，为此还需追踪一条或多条光线。通过分裂采样，我们可以为每个光照积分取多个样本，从而将从相机追踪初始光线的开销分摊到这些样本上，提高效率。

== 2.3 使用逆变换法采样

为了计算式 (2.7) 中的蒙特卡洛估计量，必须能够从选定的概率分布中抽取随机样本。有多种技术可以做到这一点，但对渲染而言最重要的技术之一是#emph[逆变换法]（inversion method），它通过求分布 CDF 的逆，把来自 $[0 , 1)$ 的均匀样本映射到给定的一维概率分布上。（在 2.4.2 节中我们将看到，通过考虑一维分布的序列，这一方法如何推广到更高维的函数。）当与分布良好的样本（例如第 8 章中定义的采样器所生成的样本）配合使用时，逆变换法可以特别有效。在本书的后续内容中，我们将看到逆变换法在从 BSDF、光源、相机以及散射介质所定义的分布中生成样本方面的应用。

=== 2.3.1 离散情形

式 (2.2) 给出了一种利用均匀随机变量从一组离散概率中采样的算法。假设我们有一个具有四种可能结果的过程，四种结果的概率分别为 $p_(1)$、$p_(2)$、$p_(3)$ 和 $p_(4)$，且满足 $sum_(i) p_(i) = 1$。相应的 PMF 如图 2.3 所示。

#figure(
  [
#fig-pmf()
  ],
  caption: [图 2.3：四个事件的 PMF，每个事件的概率为 $p_(i)$。它们的概率之和 $sum_(i) p_(i)$ 必然为 1。],
  numbering: none,
  gap: 8pt,
)

式 (2.2) 中的求和与 CDF 的定义之间存在直接联系。离散 CDF 由下式给出

#align(center)[$ P_(i) = sum_(j = 1)^(i) p_(j) , $]

从图形上可以将其解释为：从左端开始，把 PMF 的各个条形依次堆叠起来。这一想法如图 2.4 所示。

#figure(
  [
#image("/figures/Monte_Carlo_Integration__discrete-cdf.svg", width: 187.5pt)
  ],
  caption: [图 2.4：离散 CDF，对应于图 2.3 中的 PMF。每一列的高度等于它所表示事件的 PMF 加上之前各事件 PMF 之和，即 $P_(i) = sum_(j = 1)^(i) p_(j)$。],
  numbering: none,
  gap: 8pt,
)

式 (2.2) 的采样操作可以表示为寻找满足下式的 $i$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ P_(i - 1) ≤ xi < P_(i) , $, text(size: 8.5pt)[( 2.19 )])

这可以解释为对 CDF $P$ 求逆，这也是该技术名称的由来。延续前面的图形解释，这一采样操作可以理解为：把各事件的概率投影到纵轴上，使它们覆盖区间 $[0 , 1]$，然后用一个随机变量 $xi$ 在其中进行选择（见图 2.5）。显然，这样抽取的样本来自正确的分布——均匀样本命中任一特定条形的概率恰好等于该条形的高度。

函数 #raw("SampleDiscrete()") 实现了这一算法。它接受一组不必归一化的非负权重和一个均匀随机样本 #raw("u")，并以与权重成正比的概率返回其中一个权重的索引。它执行的采样操作对应于寻找满足下式的 $i$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ sum_(j = 1)^(i - 1) w_(j) ≤ xi sum w_(i) < sum_(j = 1)^(i) w_(j) , $, text(size: 8.5pt)[( 2.20 )])

这相当于将式 (2.19) 乘以 $sum w_(i)$。（不要求 PMF 归一化对调用代码来说更方便，而在函数实现中也几乎不增加额外工作。）该函数还提供了两个可选参数，用于返回该样本对应的 PMF 值，以及一个由 #raw("u") 派生出的新的均匀随机样本。

这个函数是为只需从权重分布中生成单个样本的情形设计的；如果需要生成多个样本，通常应改用将在 A.1 节介绍的 #raw("AliasTable")：它在经过 $O (n)$ 的预处理步骤后能以 $O (1)$ 的时间生成样本，而 #raw("SampleDiscrete()") 每生成一个样本需要 $O (n)$ 的时间。

```
<<Sampling Inline Functions>>+=
int SampleDiscrete(pstd::span<const Float> weights, Float u, Float *pmf,
                   Float *uRemapped) {
    <<Handle empty weights for discrete sampling>>
    <<Compute sum of weights>>
    <<Compute rescaled
u prime








 sample>>
    <<Find offset in weights corresponding to
u prime








>>
    <<Compute PMF and remapped u value, if necessary>>
    return offset;
}
```

首先处理 #raw("weights") 为空的情形，这样后续代码就可以假定至少存在一个权重。

```
<<Handle empty weights for discrete sampling>>=
if (weights.empty()) {
    if (pmf)
        *pmf = 0;
    return -1;
}
```

采样到第 #raw("i") 个元素的离散概率由 #raw("weights[i]") 除以所有权重值之和给出。因此，函数接下来计算该和。

```
<<Compute sum of weights>>=
Float sumWeights = 0;
for (Float w : weights)
    sumWeights += w;
```

按照式 (2.20)，将均匀样本 #raw("u") 乘以权重之和，得到用于从中采样的值 $u'$。尽管传入的 #raw("u") 值应位于区间 $[0 , 1)$ 内，但由于浮点舍入误差，#raw("u * sumWeights") 仍有可能等于 #raw("sumWeights")。在这种罕见情况下，将 #raw("up") 调低到下一个更小的浮点值，以便后续代码可以假定 #raw("up < sumWeights")。

```
<<Compute rescaled u prime sample>>=
Float up = u * sumWeights;
if (up == sumWeights)
    up = NextFloatDown(up);
```

现在，我们要在权重数组 $i$ 中找到最后一个偏移量，使得随机样本 #raw("up") 大于截至 $i$ 的权重之和。采样时从数组开头进行线性搜索，并不断累加权重，直到累加后的权重和将大于 $u'$。

```
<<Find offset in weights corresponding to u prime >>=
int offset = 0;
Float sum = 0;
while (sum + weights[offset] <= up)
    sum += weights[offset++];
```

在 #raw("while") 循环终止后，所提供样本 #raw("u") 中的随机性仅被用于选择数组中的一个元素，也就是进行离散选择。样本在其两侧 CDF 值之间的偏移量本身是一个均匀随机值，可以很容易地重新映射到 $[0 , 1)$。如果需要，该值会通过 #raw("uRemapped") 返回给调用者。

有人可能会问：何必多此一举？生成均匀随机变量并不困难，因此提供这一选项的好处似乎微乎其微。不过，对于第 8 章中的一些高质量样本生成算法，以这种方式复用样本可能比生成新样本更有利，因此这里提供了这一选项。

```
<<Compute PMF and remapped u value, if necessary>>=
if (pmf)
    *pmf = weights[offset] / sumWeights;
if (uRemapped)
    *uRemapped = std::min((up - sum) / weights[offset], OneMinusEpsilon);
```

#figure(
  [
#image("/figures/Monte_Carlo_Integration__discrete-inversion.svg", width: 187.5pt)
  ],
  caption: [图 2.5：要用反演法从图 2.3 中的 PMF 所描述的分布中抽取样本，需要将一个标准均匀随机变量绘制在纵轴上。根据构造方式，$xi$ 的水平延长线与表示第 $i$ 个结果的方框相交的概率为 $p_(i)$。如果对一组随机变量 $xi$ 分别选择相应的结果，那么最终得到的结果分布将遵循该 PMF。],
  numbering: none,
  gap: 8pt,
)

=== 2.3.2 连续情形

为了将这一技术推广到连续分布，考虑离散可能性的数量趋于无穷大时会发生什么。图 2.3 中的 PMF 变为 PDF，而图 2.4 中的 CDF 则成为它的积分。投影过程保持不变，但现在它具有一个方便的数学解释——它表示对 CDF 求逆，并在 $xi$ 处计算该反函数。

更准确地说，可以按以下步骤从 PDF $p (x)$ 中抽取样本 $X_(i)$：

+ 对 PDF 进行积分，求得 CDF#footnote[一般来说，积分下限应为 -∞，不过如果当 x \< 0 时 p(x) = 0，那么这个方程是等价的。] $P (x) = integral_(0)^(x) p (x') upright(d) x'$。

+ 获取一个均匀分布的随机数 $xi$。

+ 通过求解 $xi = P (X)$ 来得到 $X$，从而生成样本；换言之，求出 $X = P^(-1) (xi)$。



下面用一个简单示例说明该算法；它在其他若干函数上的应用见附录 A.4。

==== 对线性函数采样

函数 $f (x) = (1 - x) a + x b$ 定义在 $[0 , 1]$ 上，在 $x = 0$ 处的 $a$ 与在 $x = 1$ 处的 $b$ 之间进行线性插值。这里我们假设 $a , b ≥ 0$；本章末尾的一道习题将讨论更一般的情形。

```
<<Math Inline Functions>>=
Float Lerp(Float x, Float a, Float b) {
    return (1 - x) * a + x * b;
}
```

该函数的积分为 $integral_(0)^(1) f (x) upright(d) x = (a + b) / 2$，由此得到用于定义其 PDF 的归一化常数 $2 / (a + b)$，

#align(center)[$ p (x) = frac(2 f (x), a + b) . $]

```
<<Sampling Inline Functions>>+=
Float LinearPDF(Float x, Float a, Float b) {
    if (x < 0 || x > 1)
        return 0;
    return 2 * Lerp(x, a, b) / (a + b);
}
```

对该 PDF 积分可得到 CDF，它是一个二次函数

#align(center)[$ P (x) = frac(x (a (2 - x) + b x), a + b) . $]

对 $xi = P (X)$ 求逆，即可得到如下采样方法

#align(center)[$ X = frac(a - sqrt((1 - xi) a^(2) + xi b^(2)), a - b) , $]

不过请注意，以这种形式，$a = b$ 这种情况会得到不定结果。更稳定的形式

#align(center)[$ X = frac(xi (a + b), a + sqrt((1 - xi) a^(2) + xi b^(2))) $]

计算出的结果相同，这里实现的就是这种形式。

```
<<Sampling Inline Functions>>+=
Float SampleLinear(Float u, Float a, Float b) {
    if (u == 0 && a == 0) return 0;
    Float x = u * (a + b) / (a + std::sqrt(Lerp(u, Sqr(a), Sqr(b))));
    return std::min(x, OneMinusEpsilon);
}
```

需要注意的一个细节是返回语句中的 #raw("std::min") 调用，它确保返回值位于范围 $[0 , 1)$ 内。尽管在给定 $xi ∈ [0 , 1)$ 时，采样算法生成的值都位于该范围内，但舍入误差可能导致结果等于 1。由于调用这些采样例程的部分代码依赖返回值处于指定范围内，采样例程必须确保这一点。

除了提供从分布中采样以及计算样本 PDF 的函数之外，#raw("pbrt") 通常还提供对采样操作求逆的函数，返回与值 $x$ 对应的随机样本 $xi$。在一维情况下，这等价于计算 CDF 的值。

```
<<Sampling Inline Functions>>+=
Float InvertLinearSample(Float x, Float a, Float b) {
    return x * (a * (2 - x) + b * x) / (a + b);
}
```

== 2.4 分布之间的变换

在介绍反演法时，我们引入了一种技术：通过以特定方式变换标准均匀随机变量，使其按照某种分布生成样本。这里我们将研究一个更一般的问题：当使用函数 $f$ 将来自任意分布的样本变换为另一种分布时，会得到怎样的分布？理解这类变换的作用有几个好处，不过这里我们将重点关注如何利用它们推导多维采样算法。

假设给定一个随机变量 $X$，它服从 PDF $p (x)$，其 CDF 为 $P (x)$。给定一个满足 $y = f (x)$ 的函数 $f (x)$，如果计算 $Y = f (X)$，我们希望求出新随机变量 $Y$ 的分布。在这种情况下，函数 $f (x)$ 必须是一一变换；如果多个 $x$ 值都映射到同一个 $y$ 值，就不可能明确描述某个特定 $y$ 值的概率密度。$f$ 为一一映射的直接结果是，它的导数必须严格大于 0 或严格小于 0，这意味着对于给定的 $x$，

#align(center)[$ "probability" {Y ≤ f (x)} = P r {X ≤ x} . $]

根据 CDF 的定义，即式 (2.3)，可以看出

#align(center)[$ P_(f) (y) = P_(f) (f (x)) = P (x) . $]

CDF 之间的这种关系可以直接导出其 PDF 之间的关系。如果假设 $f$ 的导数大于 0，求导可得

#align(center)[$ p_(f) (y) frac(upright(d) f, upright(d) x) = p (x) , $]

因此

#align(center)[$ p_(f) (y) = (frac(upright(d) f, upright(d) x))^(-1) p (x) . $]

一般而言，$f$ 的导数要么严格为正，要么严格为负，因此密度之间的关系为

#align(center)[$ p_(f) (y) = abs(frac(upright(d) f, upright(d) x))^(-1) p (x) . $]

如何使用这个公式？假设 $p (x) = 2 x$ 定义在域 $[0 , 1]$ 上，并令 $f (x) = sin x$。随机变量 $Y = f (X)$ 的 PDF 是什么？由于我们知道 $upright(d) f / upright(d) x = cos x$，

#align(center)[$ p_(f) (y) = frac(p (x), abs(cos x)) = frac(2 x, cos x) = frac(2 arcsin y, sqrt(1 - y^(2))) . $]

这个过程可能看起来有些本末倒置——通常我们有一个想要从中采样的 PDF，而不是一个给定的变换。例如，我们可能有一个服从某个 $p (x)$ 的 $X$，并希望计算服从某个分布 $p_(f) (y)$ 的 $Y$。应该使用什么变换？我们只需令两个 CDF 相等，即 $P_(f) (y) = P (x)$，便可立即得到变换

#align(center)[$ f (x) = P_(f)^(-1) (P (x)) . $]

这是反演法的一种推广，因为如果 $X$ 在 $[0 , 1)$ 上均匀分布，那么 $P (x) = x$，于是就得到了前面介绍过的同一过程。

=== 2.4.1 多维变换

在一般的 $d$ 维情形下，类似的推导可以给出不同密度之间的对应关系。这里我们不再展示推导过程，它与一维情形的形式相同。假设我们有一个 $d$ 维随机变量 $X$，其密度函数为 $p (x)$。现在令 $Y = T (X)$，其中 $T$ 是一个双射。此时，两个密度之间的关系为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p_(T) (y) = p_(T) (T (x)) = frac(p (x), abs(J_(T) (x))) , $, text(size: 8.5pt)[( 2.21 )])

其中 $abs(J_(T))$ 是 $T$ 的雅可比矩阵行列式的绝对值，该矩阵为

#align(center)[$ mat(delim: "(", ∂ T_(1) / ∂ x_(1), ⋯, ∂ T_(1) / ∂ x_(d); ⋮, ⋱, ⋮; ∂ T_(d) / ∂ x_(1), ⋯, ∂ T_(d) / ∂ x_(d)) , $]

其中下标表示 $T (x)$ 和 $x$ 的各个维度。

作为方程 (2.21) 在二维情形下的应用示例，极坐标变换将笛卡尔坐标 $(x , y)$ 与极径和极角联系起来：

#align(center)[$ mat(delim: #none, align: #left, x, = r cos theta; y, = r sin theta .) $]

假设我们从某个密度 $p (r , theta)$ 中抽取样本，那么对应的密度 $p (x , y)$ 是什么？该变换的雅可比矩阵为

#align(center)[$ J_(T) = mat(delim: "(", frac(∂ x, ∂ r), frac(∂ x, ∂ theta); frac(∂ y, ∂ r), frac(∂ y, ∂ theta)) = mat(delim: "(", cos theta, - r sin theta; sin theta, r cos theta) , $]

其行列式为 $r (cos^(2) theta + sin^(2) theta) = r$，因此 $p (x , y) = p (r , theta) / r$。当然，这与我们通常想要的方向正好相反——通常我们是先有笛卡尔坐标系下的采样策略，然后想把它变换到极坐标系下。在这种情况下，我们会得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (r , theta) = r p (x , y) . $, text(size: 8.5pt)[( 2.22 )])

在三维情形下，给定方向的球坐标表示（方程 (3.7)），该变换的雅可比矩阵的行列式为 $abs(J_(T)) = r^(2) sin theta$，因此对应的密度函数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (r , theta , phi.alt) = r^(2) sin theta p (x , y , z) . $, text(size: 8.5pt)[( 2.23 )])

这个变换非常重要，因为它帮助我们把方向表示为单位球上的点 $(x , y , z)$。

=== 2.4.2 利用多维变换进行采样

假设我们有一个二维联合密度函数 $p (x , y)$，希望从中抽取样本 $(X , Y)$。如果各密度相互独立，它们可以表示为一维密度的乘积：

#align(center)[$ p (x , y) = p_(x) (x) p_(y) (y) , $]

此时随机变量 $(X , Y)$ 可以通过独立采样得到：从 $p_(x)$ 中采样 $X$，从 $p_(y)$ 中采样 $Y$。然而，许多有用的密度并不可分离，因此我们将在一般情形下介绍如何从多维分布中采样的理论。

给定一个二维密度函数，#emph[边缘密度函数] $p (x)$ 通过对其中一个维度“积分消去”得到：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (x) = integral p (x , y) upright(d) y . $, text(size: 8.5pt)[( 2.24 )])

它可以被看作 $X$ 单独的密度函数。更准确地说，它是某个特定 $x$ 在#emph[所有]可能的 $y$ 取值上的平均密度。

如果我们能抽取样本 $X ∼ p (x)$，那么——利用方程 (2.1)——可以看到，为了采样 $Y$，我们需要从条件概率密度 $Y ∼ p (y | x)$ 中采样，它由下式给出：

#align(center)[$ p (y | x) = frac(p (x , y), integral p (x , y) upright(d) y) . $]

从更高维分布中采样可以用类似的方式进行：先对所有维度除一个之外积分消去，对该维度采样，然后对剩下的条件分布（其维度少了一）应用同样的技术。

==== 双线性函数的采样

双线性函数

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (x , y) = (1 - x) (1 - y) w_(0) + x (1 - y) w_(1) + y (1 - x) w_(2) + x y w_(3) $, text(size: 8.5pt)[( 2.25 )])

在 $[0 , 1]^(2)$ 的四个角点处对四个值 $w_(i)$ 进行插值。（$w_(0)$ 位于 $(0 , 0)$，$w_(1)$ 位于 $(1 , 0)$，$w_(2)$ 位于 $(0 , 1)$，$w_(3)$ 位于 $(1 , 1)$。）经过积分和归一化后，可以求得其 PDF 为

#align(center)[$ p (x , y) = frac(4 f (x , y), w_(0) + w_(1) + w_(2) + w_(3)) . $]

```
<<Sampling Inline Functions>>+=
Float BilinearPDF(Point2f p, pstd::span<const Float> w) {
    if (p.x < 0 || p.x > 1 || p.y < 0 || p.y > 1)
        return 0;
    if (w[0] + w[1] + w[2] + w[3] == 0)
        return 1;
    return 4 * ((1 - p[0]) * (1 - p[1]) * w[0] + p[0] * (1 - p[1]) * w[1] +
                (1 - p[0]) * p[1] * w[2] + p[0] * p[1] * w[3]) /
           (w[0] + w[1] + w[2] + w[3]);
}
```

该函数的两个维度并不独立，因此其采样方法是先采样一个边缘分布，再采样由此得到的条件分布。

```
<<Sampling Inline Functions>>+=
Point2f SampleBilinear(Point2f u, pstd::span<const Float> w) {
    Point2f p;
    <<Sample
y






 for bilinear marginal distribution>>
    <<Sample
x






 for bilinear conditional distribution>>
    return p;
}
```

我们可以选择 $x$ 或 $y$ 作为边缘分布。如果选择 $y$ 并对 $x$ 积分消去，可以得到

#align(center)[$ mat(delim: #none, align: #left, p (y) = integral_(0)^(1) p (x , y) upright(d) x, = 2 frac((1 - y) (w_(0) + w_(1)) + y (w_(2) + w_(3)), w_(0) + w_(1) + w_(2) + w_(3)); , ∝ (1 - y) (w_(0) + w_(1)) + y (w_(2) + w_(3)) .) $]

$p (y)$ 在两个常数值之间做线性插值，因此我们可以使用 #raw("SampleLinear()") 从这个简化后的比例函数中采样，因为它会对相应的 PDF 进行归一化。

```
<<Sample y for bilinear marginal distribution>>=
p.y = SampleLinear(u[1], w[0] + w[1], w[2] + w[3]);
```

应用方程 (2.1) 并再次消去公因子，我们得到

#align(center)[$ p (x | y) = frac(p (x , y), p (y)) ∝ (1 - x) [(1 - y) w_(0) + y w_(2)] + x [(1 - y) w_(1) + y w_(3)] , $]

它同样可以在 $x$ 中使用 #raw("SampleLinear()") 进行采样。

```
<<Sample x for bilinear conditional distribution>>=
p.x = SampleLinear(u[0], Lerp(p.y, w[0], w[2]), Lerp(p.y, w[1], w[3]));
```

由于双线性采样例程基于两个一维线性采样操作的复合，因此可以通过按相反顺序应用这两个操作的逆运算来求逆。

```
<<Sampling Inline Functions>>+=
Point2f InvertBilinearSample(Point2f p, pstd::span<const Float> w) {
    return {InvertLinearSample(p.x, Lerp(p.y, w[0], w[2]),
                               Lerp(p.y, w[1], w[3])),
            InvertLinearSample(p.y, w[0] + w[1], w[2] + w[3])};
}
```

关于多维采样算法的更多示例，包括在单位球和半球上采样方向、采样单位圆盘以及其他对渲染有用的分布的技术，请参见 A.5 节。

== 延伸阅读

蒙特卡洛方法由 Stanislaw Ulam 和 John von Neumann 在数字计算机问世后不久提出（Ulam et al. 1947），不过它似乎也被 Enrico Fermi 独立发明过（Metropolis 1987）。Metropolis 和 Ulam（1949）撰写了一篇关于蒙特卡洛方法的早期论文。

关于蒙特卡洛积分已有许多著作。Hammersley 和 Handscomb（1964）、Spanier 和 Gelbard（1969）以及 Kalos 和 Whitlock（1986）是经典参考文献。关于该主题较新的著作包括 Sobol$'$（1994）、Fishman（1996）和 Liu（2001）的著作。我们还发现 Owen 尚在撰写中的书（2019）是极为宝贵的资源。Motwani 和 Raghavan（1995）对更广泛的随机算法主题写了一本出色的入门书。

渲染中感兴趣的大多数函数都是非负的；对负函数应用重要性采样需要特别小心。一个直接的做法是定义一个与函数绝对值成比例的采样分布。关于针对此类函数更有效的采样方法，另见 Owen 和 Zhou（2000）。

多重重要性采样由 Veach 和 Guibas 提出（Veach and Guibas 1995；Veach 1997）。通常会对每种采样技术采用预定数量的样本；Pajot 等人（2011）和 Lu 等人（2013）提出了在多种策略之间自适应分配样本的方法，通过选择与被积函数最匹配的策略来降低方差。Grittmann 等人（2019）跟踪每种采样技术的方差，并据此动态调整 MIS 权重。MIS 补偿方法由 Karlík 等人（2019）提出。

Sbert 及其合作者（2016, 2017, 2018）对 MIS 估计量做了进一步的方差分析，并基于按每种技术的方差和开销分配样本的思路提出了改进方法。Kondapaneni 等人（2019）考虑了 MIS 向包含负权重的推广，并在该设定下推导出了最优估计量。West 等人（2020）考虑了存在连续统多种采样技术的情形，并为该情形推导出了最优 MIS 估计量；Grittmann 等人（2021）则在样本之间存在相关性时（例如双向光传输算法中就是如此）提出了改进的 MIS 估计量。

Heitz（2020）描述了一种基于求逆的采样方法，可用于无法对一维函数进行 CDF 求逆的情形。该方法基于从一个近似原函数的第二个函数中采样，然后使用第二个随机变量来调整样本，使其匹配原函数的分布。Anderson 等人（2017）描述了一种手动推导采样技术的有趣替代方案：他们开发了一种用于采样的领域特定语言，在给定采样算法实现的情况下自动计算概率。他们通过若干棘手采样技术的简洁实现展示了该方法的有效性。

#raw("SampleLinear()") 中使用的数值稳定采样技术，是 Heitz（2020）对 Muller 方法（1956）的一种应用。

在图形学中的蒙特卡洛应用中，被积函数往往是多个因子的乘积，而通常不存在与整个乘积相匹配的采样分布。虽然多重重要性采样在这种情况下能给出合理的结果，至少可以减小无效采样技术带来的方差，但对完整乘积进行采样仍然更为理想。Talbot 等人（2005）将#emph[重要性重采样]应用于这一问题：先从某个分布中抽取多个样本，再按照与完整被积函数成比例的概率从中进行选择。最近，Hart 等人（2020）提出了一种基于扭曲均匀样本的简单技术，可用于近似乘积采样。有关这一主题的更多信息，还可参见第 13 章和第 14 章的“延伸阅读”部分，其中讨论了特定光传输算法背景下的乘积采样方法。

调试蒙特卡洛算法可能颇具挑战性，因为决定其正确性的是算法在期望意义上的行为：对于某个特定样本，很难判断程序执行是否正确。统计检验是检查其正确性的一种有效方法。适用的技术可参见 Subr 和 Arvo（2007a）以及 Jung 等人（2020）的论文。

另请参见附录 A 的“延伸阅读”部分，其中介绍了那里实现的采样算法以及相关方法。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Anderson, L., T.-M. Li, J. Lehtinen, and F. Durand. 2017. Aether: An embedded domain specific sampling language for Monte Carlo rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2017)] #emph[36] (4), 99:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fishman, G. S. 1996. #emph[Monte Carlo: Concepts, Algorithms, and Applications]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Grittmann, P., I. Georgiev, and P. Slusallek. 2021. Correlation-aware multiple importance sampling for bidirectional rendering algorithms. #emph[Computer Graphics Forum (Proceedings of Eurographics)] #emph[40] (2), 231–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Grittmann, P., I. Georgiev, P. Slusallek, and J. Křivánek. 2019. Variance-aware multiple importance sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2019)] #emph[38] (6), 152:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hammersley, J., and D. Handscomb. 1964. #emph[Monte Carlo Methods]. New York: John Wiley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, D., M. Pharr, T. Müller, W. Lopes, M. McGuire, and P. Shirley. 2020. Practical product sampling by fitting and composing warps. #emph[Computer Graphics Forum] #emph[39] (4), 149–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E. 2020. Can’t invert the CDF? The triangle-cut parameterization of the region under the curve. #emph[Computer Graphics Forum] #emph[39] (4), 121–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jung, A., J. Hanika, and C. Dachsbacher. 2020. Detecting bias in Monte Carlo renderers using Welch’s t-test. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[9] (2), 1–25.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kalos, M. H., and P. A. Whitlock. 1986. #emph[Monte Carlo Methods: Volume I: Basics]. New York: Wiley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karlík, O., M. Šik, P. Vévoda, T. Skřivan, and J. Křivánek. 2019. MIS compensation: Optimizing sampling techniques in multiple importance sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 151:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kondapaneni, I., P. Vévoda, P. Grittmann, T. Skřivan, P. Slusallek, and J. Křivánek. 2019. Optimal multiple importance sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 37:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Liu, J. S. 2001. #emph[Monte Carlo Strategies in Scientific Computing]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lu, H., R. Pacanowski, and X. Granier. 2013. Second-order approximation for variance reduction in multiple importance sampling. #emph[Computer Graphics Forum] #emph[32] (7), 131–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Metropolis, N. 1987. The beginning of the Monte Carlo method. #emph[Los Alamos Science Special Issue] #emph[15], 125–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Metropolis, N., and S. Ulam. 1949. The Monte Carlo method. #emph[Journal of the American Statistical Association] #emph[44] (247), 335–41.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Motwani, R., and P. Raghavan. 1995. #emph[Randomized Algorithms]. Cambridge, U.K.: Cambridge University Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Muller, D. E. 1956. A method for solving algebraic equations using an automatic computer. #emph[Mathematical Tables and Other Aids to Computation] #emph[10] (56), 208–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Owen, A. B. 1998. Latin supercube sampling for very high-dimensional simulations. #emph[Modeling and Computer Simulation] #emph[8] (1), 71–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Owen, A. B. 2019. Monte Carlo theory, methods and examples. https://statweb.stanford.edu/ owen/mc/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Owen, A., and Y. Zhou. 2000. Safe and effective importance sampling. #emph[Journal of the American Statistical Association] #emph[95] (449), 135–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pajot, A., L. Barthe, M. Paulin, and P. Poulin. 2011. Representativity for robust and adaptive multiple importance sampling. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[17] (8), 1108–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ross, S. M. 2002. #emph[Introduction to Probability Models] (8th ed.). San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sbert, M., and V. Havran. 2017. Adaptive multiple importance sampling for general functions. #emph[The Visual Computer] #emph[33], 845–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sbert, M., V. Havran, and L. Szirmay-Kalos. 2016. Variance analysis of multi-sample and one-sample multiple importance sampling. #emph[Computer Graphics Forum] #emph[35] (7), 451–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sbert, M., V. Havran, and L. Szirmay-Kalos. 2018. Multiple importance sampling revisited: Breaking the bounds. #emph[EURASIP Journal on Advances in Signal Processing] #emph[15], 1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sobol$'$, I. M. 1994. #emph[A Primer for the Monte Carlo Method]. Boca Raton: CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Spanier, J., and E. M. Gelbard. 1969. #emph[Monte Carlo Principles and Neutron Transport Problems]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Subr, K., and J. Arvo. 2007a. Statistical hypothesis testing for assessing Monte Carlo estimators: Applications to image synthesis. In #emph[Pacific Graphics ’97], 106–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Talbot, J., D. Cline, and P. Egbert. 2005. Importance resampling for global illumination. #emph[Rendering Techniques 2005: 16th Eurographics Workshop on Rendering], 139–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ulam, S., R. D. Richtmyer, and J. von Neumann. 1947. Statistical methods in neutron diffusion. #emph[] Los Alamos Scientific Laboratory Report LAMS-551.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E. 1997. Robust Monte Carlo methods for light transport simulation. Ph.D. thesis, Stanford University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E., and L. J. Guibas. 1995. Optimally combining sampling techniques for Monte Carlo rendering. In #emph[Computer Graphics (SIGGRAPH ’95 Proceedings)], 419–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[West, W., I. Georgiev, A. Gruson, and T. Hachisuka. 2020. Continuous multiple importance sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 136:1–12.]]

#v(0.25em)

== 习题

+ 编写一个程序，比较蒙特卡洛与一种或多种其他数值积分技术。合理组织程序结构，使其易于替换具体的被积函数。验证不同技术计算出相同的结果（每种技术都使用足够多的样本）。修改程序，使蒙特卡洛估计从均匀分布以外的分布中抽取样本，并验证在使用正确的估计量，即式 (2.7) 时，程序仍能计算出正确结果。（请确保所使用的任何其他分布，对于 $x$ 中满足 $f (x) > 0$ 的任何值，都具有非零的选中概率。）

+ 编写一个程序，对给定函数的积分进行无偏蒙特卡洛估计。通过执行一系列样本数逐次增加的试验，并为每次试验计算均方误差，从而估计这些估计量的方差。用数值方式证明方差以 $O (n)$ 的速率下降。

+ 第 2.3.2 节中用于对线性插值函数进行采样的算法隐含地假设 $a , b ≥ 0$，并因此假设 $f (x) ≥ 0$。如果 $f$ 为负，那么重要性采样的概率密度函数应当与 $abs(f (x))$ 成正比。推广 #raw("SampleLinear()") 及其相关的概率密度函数和反演函数，使其既能处理 $f$ 始终为负的情况，也能处理由于 $a$ 和 $b$ 异号而使它穿过零点的情况。


