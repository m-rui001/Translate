#import "../style.typ": *

#chapter(4, [有限维渗流])

在本章中，我们把在一维系统与无限维系统中发展起来的标度理论应用到有限维系统。具有有趣行为的最低维数是二维。在这里，我们引入在二维中测量团簇数密度 $n(s, p)$ 的有效方法，建立 $n(s, p)$ 的标度理论，并展示如何把数据坍缩图作为测量临界指数的有效工具。我们还将展示如何利用 $n(s, p)$ 的标度理论推导贯穿簇密度 $P$ 与平均团簇尺寸 $S$ 的表达式。最后，我们说明标度理论如何给出标度关系，即各指数之间的关系，以及临界指数取值的界限。

对于一维与无限维系统，我们已经能够求得渗流概率 $Pi(p)$、$P(p)$（格点属于无限团簇的概率）的精确结果，并用团簇尺寸分布 $n(s, p)$ 及其截断 $s_xi$ 刻画了其行为。在一维与无限维中，我们都能够精确计算这些函数。然而，在二维与三维中——它们与我们的世界关系最为密切——遗憾的是我们无法找到精确解。上面我们看到，$d$ 维的 $L^d$ 系统中构型数目随 $L$ 增长得非常快，快到完全枚举是不可能的。不过，我们仍然可以利用从一维与无限维系统中学到的东西吗？

在一维情形下求 $Pi(p, L)$ 很简单，因为从一侧到另一侧只有一条可能路径。这不能推广到二维，因为在二维中从一侧到另一侧有许多条路径，我们必须把全部路径都计入才能估计渗流概率。类似地，在一维中求 $n(s, p)$ 也很简单，因为所有团簇只有两个相邻格点，表面 $t$ 总是 2。这同样不能推广到更高维。

在无限维系统即 Bethe 晶格中，我们能够求出 $P(p)$，因为可以把团簇分解为不同的路径，这些路径由于 Bethe 晶格没有回路而只能在单点相交。在二维与三维中却不是这样，回路总是可能存在的。当存在回路时，我们就不能使用对 Bethe 晶格所用的论证，因为在某点被截断的分支可能在更远处重新连接。对于 Bethe 晶格，我们还能够估计团簇的重数 $g(s, t)$，即尺寸为 $s$、表面为 $t$ 的可能团簇数目，因为 $t$ 是 $s$ 的函数。在二维或三维系统中，这就不那么简单了，因为重数 $g(s, t)$——尺寸为 $s$、表面为 $t$ 的不同团簇构型数目——即使在二维中也不简单，如图 4.1 所示。

这意味着用于一维与无限维系统的求解方法无法推广来处理二维或三维系统。不过，我们为一维与 Bethe 晶格系统所作的若干技巧与观察，可以作为适用于任意维数的广义理论的基础。因此，这里我们将从团簇数密度 $n(s, p)$ 开始，研究渗流系统更一般的特征。

#section("4.1", [团簇数密度])

我们已经发现团簇数密度在理解渗流问题中起着基础性的作用，这里我们将把它作为渗流标度理论的基础。

在讨论 Bethe 晶格时我们发现，可以把团簇数密度写成对尺寸为 $s$ 的团簇所有可能构型的求和：

#eqn("4.1", $ n(s, p) = sum_j p^s (1 - p)^(t_j) , $)

其中 $j$ 遍历所有不同构型，$t_j$ 表示这一特定构型的邻居数。我们可以改写求和，使其遍历所有可能的邻居数 $t$，并引入简并度 $g_(s,t)$，即具有 $t$ 个邻居的构型数目，从而简化它：

#eqn("4.2", $ n(s, p) = sum_t g_(s, t) p^s (1 - p)^t . $)

对于较小的 $s$ 值可以求出 $g_(s,t)$。然而，尽管这能提供关于较小团簇的有趣信息（因而对较小的 $p$ 值有用），它并不能帮助我们建立 $p$ 接近 $p_c$ 时行为的理论。

为了处理团簇数密度，我们需要研究 $n(s, p)$ 的特征，例如通过生成其标度行为的数值估计，然后提出一种一般的标度形式，并在各种情形中加以检验。

#fig("4.1", image("../figures/fig4_1.png", width: 58%), [二维中尺寸为 $s = 1, 2, 3, 4$ 的团簇的可能构型示意图。])

#topic[数值估计 $n(s, p)$]
我们在第 2 章讨论了如何从一组数值模拟中测量 $n(s, p)$。同样的方法可以用于二维及更高维。我们由下式估计 $n(s, p; L)$：

#eqn("4.3", $ overline(n(s, p; L)) = N_s / (M L^d) , $)

其中 $N_s$ 是对尺寸为 $L^d$ 的系统、给定 $p$ 值进行 $M$ 次模拟所测得尺寸为 $s$ 的团簇总数。我们像一维那样用下面的程序完成这些模拟：

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
M = 2000
L = 200
p = 0.58
allarea = np.array([])
for i in range(M):
    z = np.random.rand(L,L)
    m=z<p
    lw, num = measurements.label(m)
    labelList = np.arange(lw.max() + 1)
    area = measurements.sum(m, lw, labelList)
    allarea = np.append(allarea,area)
n,sbins = np.histogram(allarea,bins=int(max(allarea)))
s = 0.5*(sbins[1:]+sbins[:-1])
nsp = n/(L*nsamp)
i = np.nonzero(n)
plt.figure(figsize=(12,4))
plt.subplot(1,2,1)
plt.plot(s[i],nsp[i],'o')
plt.xlabel('$s$')
plt.ylabel('$n(s,p)$')
plt.subplot(1,2,2)
plt.loglog(s[i],nsp[i],'o')
plt.xlabel('$s$')
plt.ylabel('$n(s,p)$')
```

$L = 200$ 时所得 $n(s, p; L)$ 的图见图 4.2。遗憾的是，这张图并不十分有用。问题在于有太多 $s$ 值处我们几乎或完全没有数据。对于较小的 $s$ 值，每个 $s$ 值都有许多团簇，统计很好；但对于较大的 $s$ 值，例如尺寸 $s = 10^4$ 及以上的团簇，每个 $s$ 值对应的数据点不到一个。因此在这一范围内，我们测得的分布 $n(s, p; L)$ 是对真实 $n(s, p; L)$ 的糟糕表示。

#fig("4.2", image("../figures/fig4_2.png", width: 92%), [由 $p = 0.58$、$L = 200$ 的 $M = 1000$ 个样品估计得到的 $n(s, p; L)$。（左）直接作图；（右）采用线性分箱与对数分箱的双对数图。])

#topic[测量稀有事件的概率密度]
图 4.2 中测量结果的问题在于，我们为直方图选取了非常小的箱宽。对于较小的 $s$，我们希望箱宽小，因为这里统计很好；但对于较大的 $s$，我们希望箱宽更大。这通常通过*对数分箱*来解决：令箱边界为 $a^i$，其中 $a$ 是分箱的基数，$i$ 是箱号。如果取 $a = 2$ 作为基数，箱边界为 $2^0, 2^1, 2^2, 2^3, dots$，即 $1, 2, 4, 8, dots$。然后统计每个这样的箱中有多少事件发生。若用索引 $i$ 对箱编号，则箱边界为 $s_i = a^i$，第 $i$ 个箱的宽度为 $Delta s_i = s_(i+1) - s_i$。接着统计在 $s_i$ 到 $s_i + Delta s_i$ 范围内发生的事件数 $N_i$。区间 $Delta s_i$ 内每个箱中的平均团簇数为：单次实现时 $overline(N)_i = N_i / Delta s_i$，$M$ 次实现时 $overline(N)_i = N_i / (Delta s_i M)$。在箱中点 $overline(s)_i = (s_(i+1) + s_i)/2$ 处，团簇数密度的估计为

#eqn("4.4", $ overline(n(overline(s)_i, p; L)) = overline(N)_i / L^d = N_i / (M Delta s_i L^d) . $)

一个常见错误是在箱宽不全相同时忘记除以箱宽 $Delta s_i$！我们通过生成所有箱边界组成的数组来实现这一方法。首先求箱的上限，即找一个 $i_m$ 使得

#eqn("4.5", $ i_m > max(s) ⇒ log_a a^(i_m) > log_a max(s) , $)
#eqn("4.6", $ i_m > log_a max(s) . $)

例如可以把右端向上取整到最近的整数：

```python
a = 1.2
logamax = np.ceil(np.log(max(allarea))/np.log(a));
```

其中 `allarea` 对应所有 $s$ 值。然后可以生成从 1 到该最大值的索引数组：

```python
logbins = a**np.arange(0,logamax)
```

并用这组箱边界进一步生成直方图：

```python
nl,nlbins = np.histogram(allarea,bins=logbins)
```

再计算箱宽与箱中心：

```python
ds = np.diff(logbins)
sl = 0.5*(logbins[1:]+logbins[:,-1])
```

最后计算 $n(s, p; L)$ 的估计值：

```python
nsl = nl/(M*L**2*ds)
```

这一分析的完整代码见下面的脚本：

```python
a = 1.2
logamax = np.ceil(np.log(max(s))/np.log(a))
logbins = a**np.arange(0,logamax)
nl,nlbins = np.histogram(allarea,bins=logbins)
ds = np.diff(logbins)
sl = 0.5*(logbins[1:]+logbins[:-1])
nsl = nl/(M*L**2*ds)
plt.loglog(sl,nsl,'.b')
```

取 $a = 1.2$ 时所得图像见图 4.2。注意对数分箱的图比线性分箱的图容易解读得多。不过你始终应当思考分箱方法是否会在某种程度上影响所得的图，因为在某些情形下分箱方法的选择可能影响结果——尽管在本书的测量中不预期会出现这种影响。下面，每当测量稀疏数据集时，我们都将采用对数分箱策略。

#topic[$p -> p_c$ 时 $n(s, p)$ 的测量]
当 $p$ 接近 $p_c$ 时，$n(s, p; L)$ 会怎样？我们对若干不同的 $p$ 值进行一系列模拟，并绘制所得的 $n(s, p; L)$。结果如图 4.3 所示。

由于图是双对数的，直线对应幂律行为 $n(s, p) prop s^(-tau)$。我们看到，当 $p$ 趋近 $p_c$ 时，团簇数密度 $n(s, p)$ 趋近于幂律。$n(s, p)$ 曲线在一定的 $s$ 范围内遵循幂律行为，但在更大的 $s$ 处迅速下降。这是特征团簇尺寸造成的效应；在图 1.4 与图 1.5 中也可以直观地看到这一点：特征团簇尺寸随 $p$ 趋近 $p_c$ 而增大。如何根据对 $n(s, p)$ 的这一测量来刻画特征团簇尺寸呢？我们可以直接从图上测量 $s_xi$：画一条平行于但低于 $n(s, p_c)$ 的直线，如图 4.3 所示。当测得的 $n(s, p)$ 与所画直线相交时，$n(s, p)$ 已从 $n(s, p_c)$ 下降了一个恒定因子。我们把这个交点定义为 $s_xi$，并从 $s$ 轴上读出它的值。所得到的一组 $s_xi$ 值作为 $p$ 的函数画在图 4.3 中。我们看到，当 $p$ 趋近 $p_c$ 时 $s_xi$ 增大，并可能发散。这也是我们在一维与无限维情形中发现的效应，那里我们得到

#eqn("4.7", $ s_xi prop |p - p_c|^(-1/sigma) , $)

其中一维情形下 $sigma = 1$。现在我们将利用这一点，基于从一维与无限维渗流获得的经验，建立 $n(s, p; L)$ 与 $s_xi$ 的理论。

#fig("4.3", image("../figures/fig4_3.png", width: 78%), [(a) $512 times 512$ 晶格中不同 $p$ 值下 $n(s, p; L)$ 作为 $s$ 的函数；(b) 由图 (a) 中圆圈所示点对应的 $n(s, p)$ 曲线测得的 $xi(p)$。])

#topic[$n(s, p)$ 的标度理论]
建立理论时我们意识到，只关心 $p -> p_c$ 即 $|p - p_c| << 1$、且 $s >> 1$ 的极限。在此极限下，我们预期 $s_xi$ 标志着两种不同行为之间的过渡。对于较小的 $s$，所有 $p$ 值的 $n(s, p)$ 都具有共同行为，直到截断 $s_xi$，这正如我们在图 4.3 中观察到的：不同 $p$ 值的曲线在较小的 $s$ 处近似相等。

基于在一维与无限维中的观察，我们预期并提出 $n(s, p)$ 的如下标度形式：

#eqn("4.8", $ n(s, p) = n(s, p_c) F(s / s_xi) , $)
#eqn("4.9", $ n(s, p_c) = C s^(-tau) , $)
#eqn("4.10", $ s_xi = s_0 |p - p_c|^(-1/sigma) . $)

基于本书介绍的方法，我们估计了各种系统的指数并列入表 4.1。你可以在维基百科关于渗流临界指数的条目中找到所有指数的最新列表：https://en.wikipedia.org/wiki/Percolation_critical_exponents。

我们常常把标度形式简写为

#eqn("4.11", $ n(s, p) = s^(-tau) F(s / s_xi) = s^(-tau) F((p - p_c)^(1/sigma) s) . $)

我们能对缩放函数 $F(x)$ 期待什么呢？这本质上是数据坍缩的预言：如果绘制 $s^tau n(s, p)$ 作为 $s |p - p_c|^(1/sigma)$ 的函数，我们预期得到缩放函数 $F(x)$，它应是一条普适曲线，如图 4.4 所示。另一种标度形式是

#eqn("4.12", $ n(s, p) = s^(-tau) hat(F)((p - p_c) s^sigma) , $)

其中引入了函数 $hat(F)(u) = F(u^sigma)$。这些形式是等价的，但在某些情形下这种形式会使计算更简单。这一标度形式尤其应对一维与 Bethe 晶格两种情形都成立——让我们详细检验一下。

#tab("4.1", [一维、二维、三维、四维及无限维中渗流标度指数的取值 [8, 37]], table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
  align: center + horizon,
  stroke: 0.5pt + luma(150),
  inset: (x: 3.5pt, y: 4pt),
  text(size: 8.6pt)[$d$], text(size: 8.6pt)[$beta$], text(size: 8.6pt)[$tau$], text(size: 8.6pt)[$sigma$], text(size: 8.6pt)[$gamma$], text(size: 8.6pt)[$nu$], text(size: 8.6pt)[$D$], text(size: 8.6pt)[$mu$], text(size: 8.6pt)[$D_min$], text(size: 8.6pt)[$D_max$], text(size: 8.6pt)[$D_B$],
  [1], [], [2], [1], [1], [1], [], [], [], [], [],
  [2], [0.14], [2.05], [0.4], [2.4], [1.33], [1.89], [1.3], [1.1], [1.4], [1.6],
  [3], [0.4], [2.2], [0.45], [1.8], [0.9], [2.5], [2.0], [1.3], [1.6], [1.7],
  [Bethe], [1], [5/2], [1/2], [1], [1/2], [4], [3], [2], [2], [2],
))

#fig("4.4", image("../figures/fig4_4.png", width: 86%), [$n(s, p) s^tau$ 作为 $|p - p_c|^(1/sigma) s$ 的函数图，表明团簇数密度满足 (4.11) 的标度假设。])

#topic[一维渗流的标度假设]
对于一维渗流，我们知道团簇密度可以精确写为

#eqn("4.13", $ n(s, p) = (1 - p)^2 e^(-s / s_xi) . $)

我们已经证明它可以改写为

#eqn("4.14", $ n(s, p) = s^(-2) F(s / s_xi) , $)

其中 $F(u) = u^2 e^(-u)$。这确实具有一般标度形式，且 $tau = 2$。

#topic[Bethe 晶格的标度假设]
对于 Bethe 晶格，我们发现团簇密度近似具有如下形式

#eqn("4.15", $ n(s, p) prop s^(-tau) e^(-s / s_xi) , $)

它已经具有所需的形式，因此

#eqn("4.16", $ n(s, p) = s^(-tau) F(s / s_xi) . $)

#section("4.2", [标度假设的推论])

标度假设的形式虽然简单，却具有强有力的推论。这里我们讨论标度假设在理论上的推论，并展示如何在理论论证中使用它。这里介绍的方法是标度理论中的重要方法，我们将在全书中把它们用于理论论证。

#topic[平均团簇尺寸]
让我们展示如何利用标度假设计算平均团簇尺寸 $S$ 的标度行为，以及如何用它给出指数 $tau$ 的界限。

#defbox([平均团簇尺寸 $S$ 的定义])[
平均团簇尺寸 $S$ 定义如下：在渗流系统中随机指向一个点，与该点相连的团簇的平均大小是多少？随机点属于尺寸为 $s$ 的团簇的概率为 $n(s, p)$，而该团簇的大小为 $s$。对所有（有限）团簇即从 $s = 1$ 到无穷求和，便得到平均团簇尺寸：
#eqn("4.17", $ S(p) = sum_(s=1)^infinity s s n(s, p) = sum_(s=1)^infinity s^2 n(s, p) . $)
]

我们假定研究的是 $p$ 接近 $p_c$ 的系统，因而团簇数密度 $n(s, p)$ 分布很宽，且其下降（过渡）$s_xi$ 很陡。这时对 $s$ 的求和包含许多不可忽略的项，我们可以用对 $s$ 的积分来近似这个求和：

#eqn("4.18", $ S(p) = sum_(s=1)^infinity s^2 n(s, p) ≃ integral_1^infinity s^2 n(s, p) dd s . $)

现在可以代入标度假设 $n(s, p) = s^(-tau) F(s / s_xi)$，得到

#eqn("4.19", $ S(p) = integral_1^infinity s^(2 - tau) F(s / s_xi) dd s . $)

我们知道，当 $s$ 大于 $s_xi$ 时函数 $F(s / s_xi)$ 非常迅速地趋于零，而当 $s$ 小于 $s_xi$ 时它近似为常数。因此我们把 $F(u)$ 近似为阶跃函数：在 $u = 1$ 之前为常数，当 $u > 1$ 时为 0。于是我们只积分到 $s_xi$，在 $F(s / s_xi)$ 近似为常数的区域内积分：

#eqn("4.20", $ S(p) = integral_1^infinity s^(2 - tau) F(s / s_xi) dd s ≃ integral_1^(s_xi) C s^(2 - tau) dd s . $)

计算这个积分，得到

#eqn("4.21", $ S(p) = C' s_xi^(3 - tau) , $)

其中 $C'$ 是常数。代入 $s_xi = |p - p_c|^(-1/sigma)$，得到

#eqn("4.22", $ S(p) prop (|p - p_c|^(-1/sigma))^(3 - tau) prop |p - p_c|^((3 - tau) / sigma) . $)

回想 $gamma$ 是 $S(p)$ 的标度指数：$S(p) prop |p - p_c|^(-gamma)$。因此我们找到了所谓的指数间标度关系：

#eqn("4.23", $ gamma = (3 - tau) / sigma . $)

#topic[对 $tau$ 的推论]
我们已经证明当 $p -> p_c$ 时平均团簇尺寸发散，这意味着指数 $gamma$ 必须为正。进而这意味着

#eqn("4.24", $ gamma > 0 ⇒ (3 - tau) / sigma > 0 ⇒ 3 > tau . $)

因此我们得到 $tau$ 的第一个界限：$tau < 3$。作为练习，你可以验证这一关系对一维系统与 Bethe 晶格成立。

#topic[贯穿簇的密度]
我们可以用类似的论证由团簇数密度求出 $P(p)$ 的行为，这会给出指数之间更多的标度关系以及对指数 $tau$ 的另一个界限。

#topic[$P(p)$ 与 $n(s, p)$ 的关系]
回想一般关系

#eqn("4.25", $ sum_s s n(s, p) + P(p) = p . $)

这个方程表示：随机选取一个格点，它以概率 $p$ 被占据（右端），而该格点要么属于有限团簇（概率对应求和 $sum_s s n(s, p)$），要么属于无限团簇（概率为 $P(p)$）。因此我们可以由

#eqn("4.26", $ P(p) = p - sum_s s n(s, p) , $)

通过计算右端的求和来求 $P(p)$。

#topic[利用标度假设求和]
当 $p$ 接近 $p_c$ 时，可以把求和变换为积分并代入标度假设 $n(s, p) = s^(-tau) F(s / s_xi)$ 来求 $s n(s, p)$ 的和：

#eqn("4.27", $ sum_(s=1)^infinity s n(s, p) ≃ sum_(s=1)^infinity s s^(-tau) F(s / s_xi) . $)

同样，我们用对 $s$ 的积分近似这个求和：

#eqn("4.28", $ sum_(s=1)^infinity s^(1 - tau) F(s / s_xi) ≃ integral_1^infinity s^(1 - tau) F(s / s_xi) dd s . $)

这里，当 $s < s_xi$ 时 $F(s / s_xi)$ 近似为常数，当 $s > s_xi$ 时它非常迅速地趋于零。所以假定 $F(s / s_xi)$ 在 $s_xi$ 之前为常数 $C$ 并积分到 $s_xi$，得到

#eqn("4.29", $ integral_1^infinity s^(1 - tau) F(s / s_xi) dd s ≃ integral_1^(s_xi) C s^(1 - tau) dd s = c_1 + c_2 s_xi^(2 - tau) . $)

把它代回 (4.26) 中 $P(p)$ 的表达式，得到

#eqn("4.30", $ P(p) = p - sum_s s n(s, p) ≃ p - c_1 - c_2 s_xi^(2 - tau) . $)

#topic[对 $tau$ 的推论]
首先我们意识到，当 $p -> p_c$ 时 $P(p)$ 不能发散。由于 $s_xi$ 发散，这意味着指数 $2 - tau$ 必须小于或等于零，否则 $P(p)$ 就会发散。这给出了 $tau$ 的新界限：

#eqn("4.31", $ 2 - tau <= 0 ⇒ 2 <= tau . $)

这意味着 $tau$ 介于 2 与 3 之间：$2 <= tau < 3$。这是标度假设得出的一个令人印象深刻的结果。

#topic[联系指数 $beta$ 与 $tau$]
我们可以改写 (4.30) 中 $P(p)$ 的表达式并代入 $s_xi = s_0 |p - p_c|^(-1/sigma)$，得到

#eqn("4.32", $ P(p) ≃ p - c_1 - c_2 s_xi^(2 - tau) ≃ (p - p_c) + c_2 (|p - p_c|^(-1/sigma))^(2 - tau) . $)

我们意识到，当 $p -> p_c$ 时线性项 $(p - p_c)$ 会小于 $|p - p_c|^((tau - 2)/sigma)$ 项。并且回想 $P(p) prop (p - p_c)^beta$。这给出了关于 $beta$ 的新标度关系：

#eqn("4.33", $ beta = (tau - 2) / sigma . $)

因此，我们再次展示了标度假设的威力：既得到了 $tau$ 的界限，又找到了各标度指数之间的关系。

#section("4.3", [渗流阈值])

指数是普适的，与晶格细节无关而只依赖于维数；与此不同，渗流阈值 $p_c$ 依赖于系统的细节，例如晶格类型与渗流类型。我们通常区分*格点渗流*与*键渗流*：在格点渗流中，晶格上相邻格点若存在则相连；在键渗流中，格点之间键的存在与否决定连通性。表 4.2 给出了渗流阈值的基本数值。这些结果是使用本书中的代码测量得到的，因此精度有限。你可以在维基百科关于渗流阈值的页面上找到各种模型渗流阈值的最新数据：https://en.wikipedia.org/wiki/Percolation_threshold。

#tab("4.2", [各种模型的渗流阈值], table(
  columns: (auto, auto, auto),
  align: (left + horizon, center + horizon, center + horizon),
  stroke: 0.5pt + luma(150),
  inset: (x: 10pt, y: 4pt),
  table.header([*晶格类型*], [*格点*], [*键*]),
  [ $d = 1$ ], [1], [1],
  table.cell(colspan: 3)[$d = 2$],
  [ 正方形 ], [0.5927], [1/2],
  [ 三角形 ], [1/2], [0.34],
  table.cell(colspan: 3)[$d = 3$],
  [ 立方 ], [0.3], [0.25],
))

#heading(level: 2, outlined: false, bookmarked: false)[习题]

#exercise("4.1", [分析渗流团簇的另一种方法], [
  在本习题中，我们将用 Python 生成并可视化渗流团簇。生成一个 $L times L$ 的随机数矩阵，并考察占据概率为 $p$ 时的团簇。我们用下面的代码生成由被占据（1）与未被占据（0）格点组成的渗流矩阵：

  ```python
  import numpy as np
  import matplotlib.pyplot as plt
  from scipy.ndimage import measurements
  L = 100
  r = np.random.rand(L,L)
  p = 0.6
  z=r<p # This generates the binary array
  lw, num = measurements.label(z)
  ```

  我们于是得到了包含每个连通团簇标号的数组 `lw`。

  #parts(
    ([（a）], [通过观察 `lw` 并研究 Python 帮助系统中图像分析工具箱的第二个示例，熟悉标记方法。]),
  )

  我们可以用 `imshow` 把标号映射到色图上，直接查看数组：

  ```python
  plt.imshow(lw)
  ```

  我们可以利用 `measurements` 提取带标记图像的信息，例如用下面的代码提取团簇面积数组：

  ```python
  labelList = np.arange(lw.max()+1)
  area = measurements.sum(z, lw, labelList)
  ```

  你也可以用 `skimage.measure` 模块提取团簇信息。它提供了一组强大的工具，可用于刻画系统中的团簇。例如，可以通过考察团簇的延展范围来判断系统是否发生渗流：如果团簇在任意方向上的延展等于 $L$，则该团簇贯穿系统。我们可以用这一点来求贯穿簇的面积或标记是否存在贯穿簇：

  ```python
  import skimage
  props = skimage.measure.regionprops(lw)
  spanning = False
  for prop in props:
      if (prop.bbox[2]-prop.bbox[0]==L or
          prop.bbox[3]-prop.bbox[1]==L):
          # This cluster is percolating
          area = prop.area
          spanning = True
          break
  ```

  #parts(
    ([（b）], [利用这些功能，编写一个程序计算二维系统在不同 $p$ 下的 $P(p, L)$。]),
    ([（c）], [你的算法对边界条件的改变有多稳健？能否处理 $L_x >> L_y$ 的矩形网格？能否处理更复杂的边界集合？你能想到一种简单方法，保证对任意边界几何形状都能计算 $P$ 吗？]),
  )
])

#exercise("4.2", [求 $Pi(p, L)$ 与 $P(p, L)$], [
  #parts(
    ([（a）], [编写程序求 $L = 2, 4, 8, 16, 32, 64, 128$ 时的 $P(p, L)$ 与 $Pi(p, L)$。评论为得到 $P$ 与 $Pi$ 的良好估计需要多少个样品。]),
    ([（b）], [用前面的精确结果检验小 $L$ 时的程序。对结果作何评论？]),
  )
])

#exercise("4.3", [确定 $beta$], [
  我们知道，当 $p > p_c$ 时，给定格点属于渗流团簇的概率 $P(p, L)$ 具有形式
  #eqn("4.34", $ P(p, L) tilde (p - p_c)^beta . $)
  利用上面的数据求 $beta$ 的表达式。为此你可能需要 $p_c = 0.59275$。
])

#exercise("4.4", [确定幂律分布的指数], [
  在本习题中，你将构建分析幂律型概率密度的工具。用 Python 生成如下数据点：
  ```python
  import numpy as np
  z = np.random.rand(int(1e6))**(-3+1)
  ```
  你的任务是确定该分布的概率密度函数 $f_Z(z)$。
  #text(size: 9.4pt, fill: luma(80))[提示：该分布具有 $f(u) prop u^alpha$ 的形式。]
  #parts(
    ([（a）], [求累积分布，即 $P(Z > z)$。然后可由 #eqn("4.35", $ f_Z(z) = (dd P(Z > z)) / (dd z) . $) 求出实际分布。]),
    ([（b）], [构造一种在 Python 中进行对数分箱的方法，即用箱宽按指数增长的分箱直方图来估计密度。提示：记住要除以正确的箱宽。]),
  )
])

#exercise("4.5", [团簇数密度 $n(s, p)$], [
  我们将由二维数据集生成团簇数密度 $n(s, p)$。
  #text(size: 9.4pt, fill: luma(80))[提示 1：用 `area = measurements.sum(z, lw, labelList)` 提取团簇尺寸，如前一个习题所述。提示 2：记住去掉渗流团簇。提示 3：采用对数分箱。]
  #parts(
    ([（a）], [对从 $p_c = 0.59275$ 上方和下方趋近的一系列 $p$ 值，估计 $n(s, p)$。]),
    ([（b）], [对 $k = 4, dots, 9$ 估计 $L = 2^k$ 时的 $n(s, p_c; L)$。用此图估计 $tau$。]),
    ([（c）], [你能用这个数据集估计 $s_xi tilde |p - p_c|^(-1/sigma)$ 的标度行为吗？提示 1：用 $n(s, p) / n(s, p_c) = F(s / s_xi) = 0.5$ 作为 $s_xi$ 的定义。]),
  )
])

#exercise("4.6", [平均团簇尺寸], [
  #parts(
    ([（a）], [对接近 $p_c$ 的 $p$（包括 $p_c$ 上方与下方），求平均（有限）团簇尺寸 $S(p)$。]),
    ([（b）], [确定标度指数 $S(p) tilde |p - p_c|^(-gamma)$。]),
    ([（c）], [可以用哪些方式生成 $S^((k))(p)$？你认为最好的方法是什么？]),
  )
])
