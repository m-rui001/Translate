#import "../style.typ": *

#chapter(6, [有限尺寸标度])

在本章中我们将引入有限尺寸标度（finite size scaling）理论，并说明如何应用该理论改进我们对渗流团簇性质的测量。通常，我们会尝试在能模拟的最大系统中测量渗流系统的性质。这里我们将说明，如果系统遵循简单的标度关系，那么系统性地改变系统尺寸并外推到无限大系统反而要好得多。这种方法通常称为有限尺寸标度，我们将全面介绍这一理论，并把它应用于理解贯穿簇密度 $P(p, L)$、平均团簇尺寸 $S(p, L)$ 与渗流概率 $Pi(p, L)$ 的标度行为。

如何把有限系统尺寸这样的劣势转化为优势呢？通常在模拟中，我们会觉得有限系统尺寸是个麻烦：我们想找出一般行为，却受限于所能模拟的最大有限系统尺寸。我们可能很想把所有资源都投入一次尝试——在一个真正巨大的系统中做一次模拟。然而这通常不是好策略，因为那样我们会知道结果受系统尺寸限制，却不知道有限系统尺寸在多大程度上影响了结果。

相反，我们将采用另一种策略：有限尺寸标度的策略。我们将系统地增大系统尺寸，测量我们关心的量，然后尝试外推到无限大系统。这样做有几个好处：它能让我们理解并估计预言中的误差，也让我们能够使用较小系统的模拟。事实上，结果表明，做较小系统的模拟比只尝试模拟尽可能大的系统更重要。不过，要使这种方法有效，我们需要在理论上理解有限尺寸标度 [7]。

这里发展出的方法很强大，可以推广到许多其他的实验与计算情形中。在许多实验中，人们也容易倾向于通过减小噪声或测量误差来追求完美的实验。例如，我们做一个实验时需要让实验系统尽可能水平，因为偏离水平会引入误差。与其设法让系统尽可能水平，我们不如系统地改变其朝向，然后外推到系统完全水平的情形。这样就能控制不确定度。当然，在实验或模拟中我们不可能改变所有可能的不确定度，但这种替代性的思维方式为我们提供了一件新工具，以及处理不确定度的新方式。

在实际情形中，我们总会受限于有限的系统尺寸。如果你测量地壳中地震的大小，结果会受到地壳厚度或均匀区域尺度的限制；如果你模拟一个分子系统，你肯定会受限于模拟中包含的原子数。因此，更深入地理解如何系统地改变系统尺寸并利用它获得洞见，是具有巨大实用价值的一般工具。

在这里，你将学习如何系统性地改变系统尺寸 $L$，从而获得指数与渗流阈值的良好估计。事实上，我希望你能看到，有限尺寸标度是一个既可用于理论又可用于计算的强大工具。为了引入这个工具，我们需要讨论一些具体例子，以帮助建立直觉并塑造思维方式。因此我们将从几个例子开始，例如贯穿簇密度 $P(p, L)$ 的有限尺寸标度，然后把方法应用到新的问题——渗流概率 $Pi(p, L)$。

#section("6.1", [有限尺寸标度的一般方面])

我们已经发现，一个渗流系统由三个长度尺度描述：格点尺寸、系统尺寸 $L$ 与关联长度 $xi$。有限尺寸标度关注的是当我们改变系统尺寸 $L$ 时系统行为的变化。通常，我们把行为分为两类：

#blist(
  [当系统尺寸 $L$ 远小于关联长度 $xi$ 时，$L << xi$，系统看起来处于渗流阈值；],
  [当 $L$ 远大于 $xi$ 时，$L >> xi$，在长于 $xi$ 的长度上几何结构基本上是均匀的。]
)

接下来我们讨论 $p_c$ 附近的行为。在渗流情形下，我们通常假定行为是 $p - p_c$ 的幂律。例如，贯穿簇的质量 $M(p; L)$：

#eqn("6.1", $ M(p) prop (p - p_c)^(-x) , $)

其中指数 $x$ 决定了 $p_c$ 附近的行为。

有限尺寸标度的一般方法是作出标度假设，即对系统行为作出假定，它通常由一个标度项与一个截断函数组成，正如你在本书中多次见到的那样：

#eqn("6.2", $ M(p, L) = L^(x / nu) f(L / xi) , $)

其中 $f(u)$ 是未知函数。（有时我们改为假设 $M(p, L) = xi^(x / nu) tilde(f)(L / xi)$。我们请读者证明这两种假设是等价的。）

然后我们利用对系统具体性质的理解，推断 $xi >> L$ 与 $xi << L$ 两种极限下的行为，从而确定标度函数 $f(u)$ 的形式，并把它作为研究系统行为的工具。我们将通过三个例子说明这一推理：$P(p, L)$ 的情形、$S(p, L)$ 的情形以及 $Pi(p, L)$ 的情形。

#section("6.2", [$P(p, L)$ 的有限尺寸标度])

#topic[测量有限 $L$ 下的 $P(p, L)$]
现在让我们把这一方法应用于研究有限系统尺寸下贯穿簇密度 $P(p, L)$ 的行为。首先，我们用下面的程序生成不同 $L$ 值下 $P(p, L)$ 的图：

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
LL = [25,50,100,200]
p = np.linspace(0.4,0.75,50)
nL = len(LL)
nx = len(p)
Ni = np.zeros(nx)
P = np.zeros((nx,nL),float)
for iL in range(nL):
    L = LL[iL]
    N= int(2000*25/L)
    for i in range(N):
        z = np.random.rand(L,L)
        for ip in range(nx):
            m = z<p[ip]
            lw, num = measurements.label(m)
            perc_x = np.intersect1d(lw[0,:],lw[-1,:])
            perc = perc_x[np.where(perc_x>0)]
            if (len(perc)>0):
                    Ni[ip] = Ni[ip] + 1
                    area = measurements.sum(m, lw, perc[0])
                    P[ip,iL] = P[ip,iL] + area
    P[:,iL] = P[:,iL]/((L*L)*N)
for iL in range(nL):
    L = LL[iL]
    plt.plot(p,P[:,iL],label="L = "+str(L))
```

```python
plt.ylabel('$P(p,L)$')
plt.xlabel('$p$')
plt.legend()
```

所得的 $P(p, L)$ 图见图 6.1。我们看到，随着 $L$ 增大，$P(p, L)$ 趋近于 $L -> infinity$ 极限下预期的形状。通过求 $P(p_c, L)$ 作为 $L$ 的函数，我们可以看到它如何趋近这一极限。我们预期这个值随 $L$ 增大而趋于零。图 6.1b 显示了 $P(p_c, L)$ 如何趋于零。让我们看看能否为这一行为建立理论预言，并检验测量结果是否证实了预言。

#fig("6.1", image("../figures/fig6_1.svg", width: 82%), [(a) $P(p, L)$ 的曲线。(b) $P(p_c, L)$ 作为 $L$ 的函数。])

#topic[$P(p, L)$ 中的有限尺寸效应]
我们知道 $P(p) prop (p - p_c)^beta$ 且 $xi prop |p - p_c|^(-nu)$，因此

#eqn("6.3", $ P(p) prop (p - p_c)^beta prop xi^(-beta / nu) . $)

这在 $L -> infinity$ 即 $L >> xi$ 的极限下成立。在 $L << xi$ 的极限下（当 $p$ 接近 $p_c$ 且 $xi$ 发散时最终会出现这种情形），从图 6.1 我们看到 $P(p_c, L)$ 依赖于 $L$。在这种情况下，我们前面已经发现

#eqn("6.4", $ P(p, L) ≃ P(p_c, L) = M(p_c, L) / L^d prop L^D / L^d prop L^(-beta / nu) . $)

综合起来，我们得到如下行为：

#eqn("6.5", $ P(p, L) prop cases(xi^(-beta / nu) & "当" L >> xi, L^(-beta / nu) & "当" L << xi) . $)

#topic[有限尺寸标度假设]
有限尺寸标度的基本思想是假定一个特定的函数形式，把 $xi << L$ 与 $xi >> L$ 两种行为都包含进来，即把 $P(p, L)$ 的表达式改写为

#eqn("6.6", $ P(p, L) = L^(-beta / nu) f(L / xi) . $)

这里我们假定唯一相关的长度尺度是 $L$ 与 $xi$，因此函数只能依赖于这两个长度尺度之比。为了使这一一般形式约化为 (6.3) 与 (6.4)，函数 $f(u)$ 必须如何表现呢？

首先我们看到，当 $xi >> L$ 时函数 $f(L / xi)$ 应为常数，即当 $u << 1$ 时 $f(u)$ 为常数。其次，当 $xi << L$ 时，需要函数 $f(L / xi)$ 抵消所有对 $L$ 的依赖，才能得到 (6.3) 的关系：

#eqn("6.7", $ P(p, L) = L^(-beta / nu) f(L / xi) = xi^(-beta / nu) . $)

这成立当且仅当 $f(u)$ 是幂律，即 $f(u) = u^a$。为了抵消对 $L$ 的依赖，$L$ 项的幂指数必须为零：

#eqn("6.8", $ P(p, L) prop L^(-beta / nu) (L / xi)^a prop L^(-beta / nu + a) xi^(-a) prop xi^(-beta / nu) $)
#eqn("6.9", $ quad ⇒ -beta / nu + a = 0 ⇒ a = beta / nu . $)

事实上，我们本可以利用这一点来求出关系 $xi^(-beta / nu)$ 中的指数：只需假定在 $xi << L$ 的极限下 $P(p, L) prop xi^x$（某个指数 $x$）即可。

因此，为满足这些条件，$P(p, L)$ 的标度形式必须是

#eqn("6.10", $ P(p, L) = L^(-beta / nu) f(L / xi) , $)

其中

#eqn("6.11", $ f(u) = cases("常数" & "当" u << 1, u^(beta / nu) & "当" u >> 1) . $)

#topic[检验标度假设]
现在我们可以按照与 $n(s, p)$ 类似的策略，根据假设绘制 $P(p, L)$ 来检验标度假设。我们利用 $xi = xi_0 |p - p_c|^(-nu)$，把标度函数 $P(p, L) = L^(-beta / nu) f(L / xi)$ 用 $|p - p_c|$ 改写：

#eqn("6.12", $ P(p, L) = L^(-beta / nu) f(L / xi) $)
#eqn("6.13", $ quad = L^(-beta / nu) f(L xi_0 |p - p_c|^nu) $)
#eqn("6.14", $ quad = L^(-beta / nu) f((xi_0 L^(1 / nu) (p - p_c))^nu) $)
#eqn("6.15", $ quad = L^(-beta / nu) tilde(f)(L^(1 / nu) (p - p_c)) . $)

它可以再次改写为

#eqn("6.16", $ L^(beta / nu) P(p, L) = tilde(f)(L^(1 / nu) (p - p_c)) . $)

因此，如果我们以 $L^(1 / nu) (p - p_c)$ 为横轴、以 $L^(beta / nu) P(p, L)$ 为纵轴作图，我们预期不同 $L$ 值的模拟数据会落到同一条曲线即曲线 $f(u)$ 上。图 6.2 说明了这一点，显示测量数据与标度假设一致。我们把这样的图称为*标度数据坍缩图*。

#fig("6.2", image("../figures/fig6_2.svg", width: 56%), [以 $L^(1/nu)(p - p_c)$ 为横轴、$L^(beta/nu) P(p, L)$ 为纵轴的 $P(p, L)$ 标度数据坍缩图。])

#topic[与 $p = p_c$ 处的理论比较]
最后，我们现在可以用这一理论来理解 $P(p_c, L)$ 的行为。在这种情况下得到 $P(p_c, L) = c L^(-beta / nu)$。因此可以从图 6.1 中 $P(p_c, L)$ 的图测量 $-beta / nu$。虽然该图中的数据太差，无法给出可靠结果，但它说明了原理。

#topic[改变 $L$ 以获得洞见]
要点在于：与其尝试用尽可能大的 $L$ 做一次单独的模拟，不如系统地改变 $L$，并利用这种变化来估计相关指数 $nu$ 与 $beta$。这里演示的方法在指数精度方面通常比针对大系统尺寸的直接测量好得多。

#topic[其他途径]
我们也可以从 $P(p, L) = (p - p_c)^beta g(L / xi) = xi^(-beta / nu) g(L / xi)$ 的标度假设出发，最终结果会相同。我们把它留作热心读者的练习。

#section("6.3", [平均团簇尺寸])

我们可以用团簇数分布的各阶矩来刻画团簇尺寸分布。第 $k$ 阶矩 $M_k(p, L)$ 定义为：

#eqn("6.17", $ M_k(p, L) = sum_(s=1)^infinity s^k n(s, p; L) . $)

我们已经引入了二阶矩 $M_2(p, L)$，并称之为平均团簇尺寸 $S(p, L)$：

#eqn("6.18", $ S(p, L) = M_2(p, L) = sum_(s=1)^infinity s^2 n(s, p; L) . $)

现在让我们看看能否应用有限尺寸标度方法为 $S(p, L)$ 建立标度理论。首先我们测量 $S(p, L)$，然后建立并检验标度理论。

#topic[测量团簇数密度的各阶矩]
如何测量 $S(p, L)$ 呢？我们记得团簇数密度由下式测量：

#eqn("6.19", $ overline(n(s, p; L)) = N_s / L^d , $)

其中 $N_s$ 是尺寸为 $s$ 的团簇数目。因此我们可以由下式估计 $S(p, L)$：

#eqn("6.20", $ overline(S(p, L)) = sum_(s=1)^infinity s^2 overline(n(s, p; L)) = sum_(s=1)^infinity s^2 N_s / L^d . $)

我们意识到，可以通过对所有可能的 $s$ 求和并计入给定 $s$ 有多少个团簇来完成这个求和，也可以改为对所有观测到的团簇 $s_i$ 求和。（试着通过考察团簇尺寸序列 $1, 2, 1, 5, 1, 2$ 来说服自己两者相同。）因此，我们可以由下面的求和估计二阶矩：

#eqn("6.21", $ overline(S(p, L)) = sum_i s_i^2 / L^2 . $)

类似地，对第 $k$ 阶矩求和 $s_i^k$。我们在下面的程序中实现这一点：

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
LL = [25,50,100,200]
p = np.linspace(0.4,0.75,50)
nL = len(LL)
nx = len(p)
S = np.zeros((nx,nL),float)
for iL in range(nL):
    L = LL[iL]
    M= int(2000*25/L)
    for i in range(M):
        z = np.random.rand(L,L)
        for ip in range(nx):
            m = z<p[ip]
            lw, num = measurements.label(m)
            labelList = np.arange(lw.max()+1)
            area = measurements.sum(m, lw, labelList)
            # Remove spanning cluster by setting area to zero
            perc_x = np.intersect1d(lw[0,:],lw[-1,:])
            perc = perc_x[np.where(perc_x>0)]
            if (len(perc)>0):
                    area[perc[0]] = 0
            S[ip,iL] = S[ip,iL] + np.sum(area*area)
    S[:,iL] = S[:,iL]/(L**2*M)
# Plotting the results
plt.figure(figsize=(6,4))
for iL in range(nL):
    L = LL[iL]
    lab = "$L="+str(L)+"$"
    plt.plot(p,S[:,iL],label=lab)
plt.ylabel('$S(p,L)$')
plt.xlabel('$p$')
plt.legend()
```

所得的 $S(p, L)$ 随 $p$ 变化的图（针对不同 $L$）见图 6.3。

#fig("6.3", image("../figures/fig6_3.svg", width: 82%), [(a) $S(p, L)$ 的曲线。(b) $S(p_c, L)$ 作为 $L$ 的函数。])

#topic[$S(p, L)$ 的标度理论]
如何理解这些图，又如何为 $S(p, L)$ 建立理论呢？前面我们发现，当 $p$ 接近 $p_c$ 时 $S$ 发散：

#eqn("6.22", $ S(p) = S_0 |p - p_c|^(-gamma) , $)

其中对 $d = 2$，指数为 $gamma = 43/18$。沿用上面引入的有限尺寸标度方法，我们通过标度函数 $f(L / xi)$ 引入有限尺寸 $L$，得到有限尺寸标度假设（我们的假说）：

#eqn("6.23", $ S(p, L) = S_0 |p - p_c|^(-gamma) f(L / xi) . $)

通过引入 $xi = xi_0 |p - p_c|^(-nu)$，把第一个表达式改写，注意 $S_0 |p - p_c|^(-gamma) = xi^(gamma / nu)$，于是得到：

#eqn("6.24", $ S(p, L) = xi^(gamma / nu) f(L / xi) . $)

现在，从图 6.3 我们看到，当 $p = p_c$ 时 $S(p_c, L)$ 不发散，而是受 $L$ 限制，这正是有限系统所预期的。因此我们知道，在 $p -> p_c$ 的极限下，$S(p, L)$ 只能依赖于 $L$。这意味着在此极限下函数 $f(L / xi)$ 必须使 $xi$ 依赖抵消前面的 $xi^(gamma / nu)$。这成立当且仅当 $f(L / xi) prop (L / xi)^(gamma / nu)$：

#eqn("6.25", $ S(p, L) prop xi^(gamma / nu) (L / xi)^(gamma / nu) prop L^(gamma / nu) . $)

于是我们发现 $S(p_c, L) prop L^(gamma / nu)$。

这使我们能够用另一种方式写出 $S(p, L)$ 的标度形式：

#eqn("6.26", $ S(p, L) = L^(gamma / nu) g(L / xi) . $)

我们可以通过绘制 $S(p, L) L^(-gamma / nu)$ 作为 $L / xi$ 的函数来检验这一预言：

#eqn("6.27", $ S(p, L) L^(-gamma / nu) = g(L / xi) = g(L (p - p_c)^(-nu)) $)
#eqn("6.28", $ quad = g((L^(1 / nu) (p - p_c))^nu) = tilde(g)(L^(1 / nu) (p - p_c)) . $)

所得图见图 6.4，它确实表明测量数据与标度理论一致。成功！

#fig("6.4", image("../figures/fig6_4.svg", width: 56%), [不同 $L$ 下重标度的平均团簇尺寸 $L^(-gamma/nu) S(p, L)$ 作为 $L^(1/nu)(p - p_c)$ 的函数的数据坍缩图。])

#section("6.4", [渗流阈值])

最后，我们将展示有限尺寸标度理论在渗流概率 $Pi(p, L)$ 上最优美的应用之一，并看看有限系统尺寸如何影响有效渗流阈值。

#topic[测量渗流概率 $Pi(p, L)$]
我们可以用前面发展的方法测量一组有限系统尺寸下的渗流概率。这里我们在下面的程序中实现测量，它非常类似于测量 $P(p, L)$ 的程序：

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
LL = [25,50,100,200]
p = np.linspace(0.4,0.75,50)
nL = len(LL)
nx = len(p)
Ni = np.zeros((nx,nL),float)
Pi = np.zeros((nx,nL),float)
for iL in range(nL):
    L = LL[iL]
    N= int(2000*25/L)
    for i in range(N):
        z = np.random.rand(L,L)
        for ip in range(nx):
            m = z<p[ip]
            lw, num = measurements.label(m)
            perc_x = np.intersect1d(lw[0,:],lw[-1,:])
            perc = perc_x[np.where(perc_x>0)]
            if (len(perc)>0):
                    Ni[ip,iL] = Ni[ip,iL] + 1
    Pi[:,iL] = Ni[:,iL]/N
for iL in range(nL):
    L = LL[iL]
    lab = "$L="+str(L)+"$"
    plt.plot(p,Pi[:,iL],label=lab)
plt.ylabel('$Pi(p,L)$')
plt.xlabel('$p$')
plt.legend()
```

不同 $L$ 值下所得的 $Pi(p, L)$ 图见图 6.5。

#fig("6.5", image("../figures/fig6_5.svg", width: 82%), [$Pi(p, L)$ 的曲线。])

#topic[测量渗流阈值 $p_c$]
现在假定我们事先并不知道 $p_c$ 或任何标度指数。如何利用这个数据集估计 $p_c$ 的值呢？

最简单的方法可能是把 $p_c$ 估计为使 $Pi(p, L) = 1/2$ 的 $p$ 值。这对应于水平线 $Pi = 1/2$ 与图 6.5 中曲线的交点，如图 6.6 所示。这里我们还把 $p_(1/2)$ 作为 $L$ 的函数画了出来，其中 $p_(1/2)$ 是使 $Pi(p_(1/2), L) = 1/2$ 的 $p$ 值。这些 $p_(1/2)$ 值通过简单的插值计算，如下面的程序所示。（注意，像本书一贯的做法那样，这个程序并不追求高精度：模拟采用的是小系统尺寸与少量样品，但旨在说明原理，并让你可以复现。）

```python
for iL in range(nL):
    ipc = np.argmax(Pi[:,iL]>0.5) # Find first i where Pi>0.5
    # Interpolate from ipc-1 to ipc to find intersection
    ppc = p[ipc-1] + (0.5-Pi[ipc-1,iL])*\
        (p[ipc]-p[ipc-1])/(Pi[ipc,iL]-Pi[ipc-1,iL])
    Pic = 0.5
    plt.plot(LL[iL],ppc,'o')
plt.xlabel('$L$')
plt.ylabel('$p_(1/2)$')
```

从图 6.6 我们看到，随着 $L$ 增大，$p_(1/2)$ 的值逐渐趋近 $p_c$。当然，我们并不能真正看出它在趋近 $p_c$，只是猜测它会如此。不过，为了把曲线外推到无限大 $L$，我们需要建立 $p_(1/2)$ 行为的理论。我们需要为 $Pi(p, L)$ 建立有限尺寸标度理论。

#fig("6.6", image("../figures/fig6_6.svg", width: 82%), [(a) $Pi(p, L)$ 的曲线。(b) $p_(1/2)$ 作为 $L$ 的函数。])

#topic[$Pi(p, L)$ 的有限尺寸标度理论]
我们应用与前面相同的方法为 $Pi(p, L)$ 建立理论。首先注意到，在 $p_c$ 处 $Pi(p_c, L)$ 既不发散也不趋于零。这意味着 $Pi(p, L)$ 不能仅仅是 $xi$ 的函数，而必须具有如下标度形式：

#eqn("6.29", $ Pi(p, L) = xi^0 f(L / xi) . $)

利用 $xi = xi_0 |p - p_c|^(-nu)$，把它用 $(p - p_c)$ 改写：

#eqn("6.30", $ Pi(p, L) = f(L xi_0 |p - p_c|^nu) = f(xi_0 (L^(1 / nu) (p - p_c))^nu) . $)

我们引入新函数 $Phi(u) = f(xi_0 u^(1 / nu))$：

#eqn("6.31", $ Pi(p, L) = Phi(L^(1 / nu) (p - p_c)) . $)

这就是我们的有限尺寸标度假设（理论）。

#topic[用标度假设估计 $p_c$]
如何利用这一理论估计 $p_c$？我们采用与上面类似的技巧：找出使 $Pi(p_x, L) = x$ 的值 $p_x$。上面我们针对 $x = 1/2$ 做过这件事，但可以更一般地做。事实上，当 $L -> infinity$ 时，我们预期任何这样的 $p_x$ 都收敛到 $p_c$。从上面注意到 $p_x$ 是 $L$ 的函数：

#ceq($ p_x = p_x(L) . $)

把它代入标度假设：

#eqn("6.32", $ x = Phi((p_x(L) - p_c) L^(1 / nu)) , $)

它可以解为

#eqn("6.33", $ (p_x - p_c) L^(1 / nu) = Phi^(-1)(x) = C_x , $)

这里重要的是要认识到右端 $C_x$ 是一个只依赖于 $x$ 而不依赖于 $L$ 的数。因此我们可以把它改写为

#eqn("6.34", $ p_x - p_c = C_x L^(-1 / nu) . $)

如果已知 $nu$，这就给出了一种估计 $p_c$ 的方法。图 6.7 给出了 $nu = 4/3$ 时 $p_(1/2) - p_c$ 作为 $L^(-1 / nu)$ 的函数图。我们可以用这张图外推，求 $L -> infinity$ 极限下的 $p_c$，如图所示。由 $L = 50, 100, 200$ 外推得到的 $p_c$ 值为 $p_c = 0.5935$；考虑到所用系统尺寸与样品数都很小，这个结果出奇地好。（已知最佳值为 $p_c = 0.5927$。）这展示了有限尺寸标度的威力。

#fig("6.7", image("../figures/fig6_7.svg", width: 56%), [$p_(1/2)$ 作为 $L^(-1/nu)$ 的函数。虚线表示对 $L = 50, 100, 200$ 数据的线性拟合。外推到 $L -> infinity$ 得到的 $p_c = 0.5935$。])

#topic[用标度假设估计 $p_c$ 与 $nu$]
不过，这一方法依赖于我们已知 $nu$ 的值。如果我们既不知道 $nu$ 也不知道 $p_c$ 呢？如何从标度假设同时估计两者？一种替代方案是对若干 $x$ 值绘制 $p_x$ 作为 $L^(-1 / nu)$ 的函数，然后调整 $nu$ 的值直到得到一条直线；此时可以把与 $p_x$ 轴的交点读作 $p_c$ 的值。

不过还有一个更好的技巧：对于两个 $x$ 值 $x_1$ 与 $x_2$，我们得到

#eqn("6.35", $ d p = p_(Pi = x_1)(L) - p_(Pi = x_2)(L) = (C_(x_1) - C_(x_2)) L^(-1 / nu) , $)

因此可以绘制 $log(d p)$ 作为 $log(L)$ 的函数来求 $nu$，再用它估计 $p_c$。作为练习，鼓励读者证明这一标度假设对 $d = 1$ 成立，并在该情形下显式求出 $C_x$。

#heading(level: 2, outlined: false, bookmarked: false)[习题]

#exercise("6.1", [一维中的有限尺寸标度], [
  #parts(
    ([（a）], [证明 $Pi(p, L)$ 的标度假设对 $d = 1$ 成立。]),
    ([（b）], [求 $d = 1$ 时 $C_x$ 的显式表达式。]),
  )
])

#exercise("6.2", [二维中的有限尺寸标度], [
  在本习题中，我们将用标度假设给出尺寸为 $L$ 的系统中 $nu$、$p_c$ 以及平均渗流概率 $chevron.l p chevron.r$ 的估计。我们定义 $p_x$ 使得 $Pi(p_x, L) = x$。注意 $p_x$ 是模拟所用系统尺寸 $L$ 的函数。
  #parts(
    ([（a）], [对 $L = 25, 50, 100, 200, 400, 800$，求 $x = 0.3$ 与 $x = 0.8$ 时的 $p_x$。绘制 $p_x$ 作为 $L$ 的函数。]),
  )
  根据标度理论，我们有
  #eqn("6.36", $ p_(x_1) - p_(x_2) = (C_(x_1) - C_(x_2)) L^(-1 / nu) . $)
  #parts(
    ([（b）], [绘制 $log(p_(0.8) - p_(0.3))$ 作为 $log(L)$ 的函数来估计指数 $nu$。它与精确结果相比如何？]),
  )
  下面请使用精确值 $nu = 4/3$。标度理论还预言
  #eqn("6.37", $ p_x = p_c + C_x L^(-1 / nu) . $)
  #parts(
    ([（c）], [绘制 $p_x$ 作为 $L^(-1 / nu)$ 的函数来估计 $p_c$。为 $Pi(p, L)$ 生成数据坍缩图以求出上面描述的 $Phi(u)$ 函数。]),
    ([（d）], [对上面所用的各 $L$ 值，绘制 $Pi'(p, L)$ 作为 $p$ 的函数。生成 $Pi'(p, L)$ 的数据坍缩图。求 $chevron.l p chevron.r$，并绘制 $chevron.l p chevron.r$ 作为 $L^(-1 / nu)$ 的函数来求 $p_c$。]),
  )
])

#exercise("6.3", [$n(s, p_c, L)$ 的有限尺寸标度], [
  #parts(
    ([（a）], [为 $n(s, p_c, L)$ 建立有限尺寸标度假设/理论。你应当为各种极限下的行为给出论证。]),
    ([（b）], [对 $L = 100, 200, 400, 800$，绘制 $n(s, p_c, L)$ 作为 $s$ 的函数。]),
    ([（c）], [通过为 $n(s, p_c, L)$ 生成数据坍缩图来证明标度理论的有效性。]),
  )
])
