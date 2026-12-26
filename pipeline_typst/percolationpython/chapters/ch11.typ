#import "../style.typ": *

#chapter(11, [无序介质中的扩散])

本章研究无序介质中的扩散输运。我们可以通过求解扩散方程或研究随机行走随时间的演化来模拟扩散输运，两种方法给出相同的结果。我们将采用统计方法，研究随机行走者在自由空间以及渗流团簇上如何随时间扩展。我们将为这一过程在空间和时间上的行为引入标度理论，扩展先前的标度方法并由此获得新的工具和洞见。我们将分几步完成：先简要介绍均匀介质中的随机行走与扩散，接着引入渗流团簇上随机行走的计算模型，最后应用整套工具为观测到的行为发展标度理论 [13, 15, 26]。

#section("11.1", [均匀介质中的扩散与随机行走])

随机行走的典型例子是微小尘埃粒子因与空气分子随机碰撞而产生的随机运动，这一过程称为布朗运动。随机行走是一类一般的过程，我们常把它用作物理、理论或概念模型。

#topic[二维随机行走]
若随机行走者从 $bold(r)=0$ 出发，则经过 $n$ 步后的位置 $bold(r)_n$ 可写为

#eqn("11.1", $ bold(r)_n = bold(r)_0 + sum_(i=1)^n bold(u)_i , $)

其中 $bold(u)_i$ 是第 $i$ 步。通常假设各步 $bold(u)_i$ 相互独立且各向同性分布。

#fig("11.1", image("../figures/fig11_1.png", width: 84%), [$n=100$（左）与 $n=1000$（右）的 10 条随机行走轨迹图。])

#topic[生成随机行走]
我们可以通过选取 $bold(u)_i = (x_i, y_i)$ 来生成随机行走的示例，其中 $x_i$ 与 $y_i$ 从例如 $[-1,1]$ 上的均匀随机分布中抽取。下面的程序计算并可视化从原点出发的一条随机行走，所得路径如图 11.1 所示。可以看到随机行走者逐渐向外扩展，留下一道几何结构复杂的轨迹。

```python
import numpy as np
import matplotlib.pyplot as plt
n = 100
u = 2*np.random.rand(n,2)-1
r = np.cumsum(u,axis=0)
plt.plot(r[:,0],r[:,1])
```

#topic[随机行走随时间发展的理论]
我们可以为位置 $bold(r)_n$ 作为步数 $n$ 的函数建立理论。为简化，设行走者从原点出发，即 $bold(r)_0=0$。首先求 $n$ 步后的平均位置：

#eqn("11.2", $ chevron.l bold(r)_n chevron.r = chevron.l sum_(i=1)^n bold(u)_n chevron.r = sum_(i=1)^n chevron.l bold(u)_i chevron.r = bold(0) , $)

这里用到了 $bold(u)_i$ 各向同性，因此 $chevron.l bold(u)_i chevron.r = 0$。这并不奇怪：随机行走者沿各个方向行走的概率相同，所以平均而言不会去到任何地方。

然而从图 11.1 可以看到，路径的范围随步数 $n$ 增大。我们可以用描述渗流团簇几何时使用的同一类度量来刻画它，即测量 $r_n^2$。利用下式求 $r_n^2$ 的平均值：

#eqn("11.3", $ chevron.l r_n^2 chevron.r & = chevron.l bold(r)_n dot bold(r)_n chevron.r \ & = chevron.l (sum_i bold(u)_i) dot (sum_j bold(u)_j) chevron.r \ & = chevron.l sum_i sum_j bold(u)_i dot bold(u)_j chevron.r \ & = chevron.l sum_(i=j) bold(u)_i dot bold(u)_j chevron.r + chevron.l sum_(i != j) bold(u)_i dot bold(u)_j chevron.r \ & = sum_i chevron.l bold(u)_i dot bold(u)_i chevron.r + underbrace(sum_(i != j) chevron.l bold(u)_i dot bold(u)_j chevron.r, = 0) \ & = n delta^2 , $)

其中 $chevron.l bold(u)_i dot bold(u)_i chevron.r = delta^2$ 是 $bold(u)_i$ 分布的性质，对应于该分布的方差。这里还用到：由于 $bold(u)_i$ 与 $bold(u)_j$ 相互独立，它们乘积的平均等于各自平均的乘积：

#eqn("11.4", $ chevron.l bold(u)_i dot bold(u)_j chevron.r = chevron.l bold(u)_i chevron.r dot chevron.l bold(u)_j chevron.r = 0 dot 0 = 0 . $)

于是我们证明了 $chevron.l r_n^2 chevron.r = n delta^2$。这是一个非常一般的结果：扩散路径的范围随步数缓慢增长，$r_n = delta n^(1\/2)$。只要满足两个基本假设——各步相互独立，且单步分布各向同性从而单步平均位移为零——这一结果在任何维数下都成立。

#topic[随机行走的维数]
这里我们证明了以 $r^2$ 度量的随机行走尺寸正比于随机行走中的步数。这与我们用团簇的回转半径来度量团簇尺寸的方式类似。事实上可以证明，这两种定义给出相同的关系 $r_n^2 = b^2 n$，其中 $b$ 是描述单步分布的特征长度常数。我们认识到 $n$ 是随机行走中的元素数目，对应于团簇中的格点数 $s$。因此得到 $r_n = b n^(1\/2)$，类似地 $n = (r_n/b)^2 prop r^(d_w)$。这意味着随机行走的维数 $D_w$ 总是 $D_w=2$，与嵌入维数 $d$ 无关。也就是说，当 $d=1$ 时随机行走会重复覆盖空间，确实会反复踩到自己；$d=2$ 时随机行走恰好填满空间（$D_w=d$）；$d>=3$ 时随机行走只占据越来越小比例的空间。这正像贯穿簇的标度指数小于空间维数，因此贯穿簇密度随系统增大而减小。

#topic[随机行走者的连续描述]
我们也可以通过概率密度 $P(bold(r), t)$ 描述随机行走者的运动，其中 $P(bold(r), t) dif bold(r) dif t$ 是随机行走者在时间区间 $t$ 到 $t+delta t$ 内处于体积元 $dif bold(r)$ 中的概率。

对于网格上的随机行走者，处于格点位置 $i$ 的概率为 $P_i(t)$。则在时间 $t+delta t$ 处于位置 $i$ 的概率为

#eqn("11.5", $ P_i(t + delta t) = P_i(t) + sum_j [sigma_(j,i) P_j(t) - sigma_(i,j) P_i(t)] delta t , $)

其中求和遍历格点 $i$ 的所有邻点 $j$，$sigma_(i,j)$ 是从格点 $i$ 到格点 $j$ 的跃迁概率。求和中的第一项表示在时间 $delta t$ 内行走者从 $j$ 走入 $i$ 的概率，第二项表示在时间 $delta t$ 内行走者从 $i$ 走到某个邻点 $j$ 的概率。

当 $delta t -> 0$ 时，该方程趋于微分方程

#eqn("11.6", $ (partial P_i) / (partial t) = sum_j [sigma_(j,i) P_j(t) - sigma_(i,j) P_i(t)] . $)

如果假设对所有邻点跃迁概率相同，即 $sigma_(i,j)=1/Z$，其中 $Z$ 是邻点数目，则微分方程简化为

#eqn("11.7", $ (partial P) / (partial t) = D nabla^2 P , $)

我们认出这就是扩散方程，其中扩散常数 $D$ 与跃迁概率 $sigma_(i,j)$、邻点数 $Z$ 有关。该方程的通解为

#eqn("11.8", $ P(bold(r), t) = 1 / (2 pi D t)^(d\/2) e^(-r^2 \/ (2 D t)) = 1 / ((2 pi)^(d\/2) |R|^2) e^(-1/2 (r \/ |R|)^2) , $)

其中引入了 $|R| = sqrt(D t)$。可以证明该分布的矩为

#eqn("11.9", $ chevron.l r^k chevron.r = A_k R(t)^k prop t^(k\/2) , $)

特别地，

#eqn("11.10", $ chevron.l r^2 chevron.r = integral P(bold(r), t) r^2 dif bold(r) = R^2(t) = D t , $)

它显示了与上面相同的关系——范围 $chevron.l r^2 chevron.r$ 与时间 $t$ 的关系，其中时间 $t = n delta t$，$delta t$ 是单步所需时间。

#section("11.2", [团簇上的随机行走])

现在我们已经有了理解均匀介质中扩散的基本工具：通过研究随机行走者的位置 $bold(r)(t)$ 作为步数 $n$ 或时间 $t = n Delta t$ 的函数（$Delta t$ 是单步时间）。

如何用这一方法研究渗流团簇上的扩散？我们想要讨论粒子如何在团簇上扩散，即研究随机行走者如何在渗流系统的占据格点上移动。假设行走者每一步只能移动到相连的邻点格点上。

构造这类测量有许多不同方式，而且一如既往，需要在定义实验和度量集合时非常精确。我们的方案是把一个随机行走者随机放置到渗流系统的一个格点上，并测量其位置 $bold(r)(t)$ 随时间的变化。

#topic[研究团簇上随机行走的程序]
为了研究这种行为，需要一个程序在渗流晶格上生成随机行走、生成大量这样的路径，并收集、分析和可视化结果。

规则是随机选取一个位置，然后把行走者“空降”到该位置。设渗流系统由 $L times L$ 矩阵 `cluster` 给出，格点存在处 `cluster` 为 `True`。行走者在 $x$ 与 $y$ 方向的初始位置 `ix`、`iy` 因而是 $0$ 到 $L-1$ 之间的随机整数：

```python
ix = np.random.randint(L)
iy = np.random.randint(L)
```

其中 $L$ 是系统尺寸。若该格点为空，行走立即停止，长度为 0：

```python
if not cluster[ix,iy]:
    return
```

#topic[存储行走者的轨迹]
我们把轨迹存于两个数组（后面处理周期边界条件时需要两者）：`walker_map` 记录每一步行走者的位置 `ix,iy`；`displacement` 记录相对于行走者初始位置的相对位置。

#topic[随机选择下一步]
行走者如何选择可以移动到哪里？行走者被限制在存在的最近邻格点上移动。有几种做法：

#blist(
  [随机选择一个方向并尝试沿该方向移动。若行走者无法沿此方向移动，则这一步停在原地，下一步再试。此时行走者可能有很多步没有运动。],
  [找出行走者可能移动的所有方向，然后从中随机选择一个。此时行走者每一步都会移动到新的格点。]
)

两种方法产生相同的行为。我们采用第二种方法，因此需要建立一个可能移动方向的列表。为此使用名为 `directions` 的可能移动方向列表：

```python
directions = np.zeros((2, 4), dtype=np.int64)
# X-dir: east and west, Y-dir: north and south.
directions[0, 0] = 1
directions[1, 0] = 0
directions[0, 1] =-1
directions[1, 1] = 0
directions[0, 2] = 0
directions[1, 2] = 1
directions[0, 3] = 0
directions[1, 3] =-1
```

每一步需要把所有可能的步收集到名为 `neighbor_arr` 的列表中，由以下循环完成：

```python
neighbor = 0
for idir in range(directions.shape[1]):
    dr = directions[:,idir]
    iix = ix + dr[0]
    iiy = iy + dr[1]
    if 0<=iix<L and 0<=iiy< L and cluster[iix,iiy]:
        neighbor_arr[neighbor] = idir
        neighbor += 1
```

若该列表为空，即 `neighbor` 为零，则没有可移动的位置：说明行走者落在一个尺寸为 $s=1$ 的团簇上，此时停止并返回 $n=1$。

最后，随机选择邻点方向之一，把行走者移到该格点，更新 `walker_map` 与 `displacement`，并重复该过程：

```python
# Select random direction from 0 to neighbor-1
randdir = np.random.randint(neighbor)
dir = neighbor_arr[randdir]
ix += directions[0, dir]
iy += directions[1, dir]
step += 1
walker_map[0, step] = ix
walker_map[1, step] = iy
displacement[:,step]=displacement[:,step-1]+\
    directions[:,dir]
```

这里 `step` 对应于当前步数 $n$。

#topic[准备函数]
我们把上述过程放入函数中，并使用 `numba` 库加速模拟：

```python
import numba
import numpy as np

@numba.njit(cache=True)
def percwalk(cluster, max_steps):
    """Function performing a random walk on the spanning cluster
    Parameters
    ----------
    cluster : np.ndarray
        Boolean array with 1's signifying a present site
    max_steps : int
        Maximum number of walker steps to perform.
    Returns
    -------
    walker_map : np.ndarray
        A coordinate map of walk, x in [0] and y in [1]
    displacement : np.ndarray
        A coordinate map relative pos., x in [0] and y in [1]
    num_steps : int
        Number of steps performed.
    """
    walker_map = np.zeros((2, max_steps))
    displacement = np.zeros_like(walker_map)
    directions = np.zeros((2, 4), dtype=np.int64)
    neighbor_arr = np.zeros(4, dtype=np.int64)
    # X-dir: east and west, Y-dir: north and south.
    directions[0, 0] = 1
    directions[1, 0] = 0
    directions[0, 1] =-1
    directions[1, 1] = 0
    directions[0, 2] = 0
    directions[1, 2] = 1
    directions[0, 3] = 0
    directions[1, 3] =-1
    # Initial random position
    Lx, Ly = cluster.shape
    ix = np.random.randint(Lx)
    iy = np.random.randint(Ly)
    walker_map[0, 0] = ix
    walker_map[1, 0] = iy
    step = 0
    if not cluster[ix, iy]: # Landed outside the cluster
        return walker_map, displacement, step
    while step < max_steps-1:
        # Make list of possible moves
        neighbor = 0
        for idir in range(directions.shape[1]):
            dr = directions[:,idir]
            iix = ix + dr[0]
            iiy = iy + dr[1]
            if 0<=iix<Lx and 0<=iiy<Ly and cluster[iix,iiy]:
                neighbor_arr[neighbor] = idir
                neighbor += 1
        if neighbor == 0: # No way out, return
            return walker_map, displacement, step
        # Select random direction from 0 to neighbor-1
        randdir = np.random.randint(neighbor)
        dir = neighbor_arr[randdir]
        ix += directions[0, dir]
        iy += directions[1, dir]
        step += 1
        walker_map[0, step] = ix
        walker_map[1, step] = iy
        displacement[:,step]=displacement[:,step-1]+\
            directions[:,dir]
    return walker_map, displacement, step
```

#topic[检验函数]
下面在几个简化情形下检验新函数。首先在 $p=1$ 的系统（均匀系统）上试：

```python
import numpy as np
import matplotlib.pyplot as plt
L = 50
p = 1
z = np.random.rand(L,L)<p
plt.imshow(z,origin="lower")
walker_map, displacement, steps = percwalk(z,200)
# walker_map is oriented as row-column (ix, iy)
plt.plot(walker_map[1,:steps],walker_map[0,:steps])
```

10 次这类模拟得到的行走轨迹如图 11.2 所示。看起来合理而美观，但确实注意到不少行走到达了系统边界。我们可能会问：有限系统尺寸如何影响系统的行为与统计？

#fig("11.2", image("../figures/fig11_2.png", width: 54%), [均匀系统（$L=50$、$p=1$）中 10 条随机行走的轨迹。])

#topic[测量随机行走者的 $r^2(t)$]
函数 `percwalk` 返回从 $bold(r)_0=0$ 出发的行走位移 $bold(r)_n$。我们求 $r_n^2$ 并可视化单条行走的结果：

```python
L = 50
p = 1
z = np.random.rand(L,L)<p
walker_map, displacement, steps = percwalk(z,200)
r2 = np.sum(displacement**2,axis=0)
t = np.arange(len(r2))
plt.plot(t,r2)
```

所得图形如图 11.3 所示。从这个图里其实学不到太多东西，需要收集更多统计量：生成许多不同的行走，再对所有行走平均，得到统计上更好的 $r^2(t)$ 度量。

#fig("11.3", image("../figures/fig11_3.png", width: 60%), [(a) 均匀系统（$L=50$、$p=1$）中一条随机行走的轨迹。(b) 相应的 $r^2(t)$ 图。])

#topic[为 $r^2(t)$ 收集统计]
为此我们写一个小函数，生成给定数量、具有给定 $p$ 的团簇，并在每个团簇上生成给定数量的行走。注意还必须指定每条行走模拟的最大步数。下面的函数实现这些功能：

```python
@numba.njit(cache=True)
def find_displacements(p,L,num_systems,num_walkers,max_steps):
    displacements = np.zeros(max_steps)
    for system in range(num_systems):
        z = np.random.rand(L,L)<p
        for j in range(num_walkers):
            num_steps = 0
            while num_steps <= 1:
                walker_map,displacement,num_steps = \
                    percwalk(z,max_steps)
            displacements += np.sum(displacement**2, axis=0)
    displacements = displacements/(num_walkers*num_systems)
    return displacements
```

注意几个细节：若步数为 1 或更小，说明行走者落在空格点（$n=0$）或单个格点（$n=1$）上。我们不希望把它们计入统计，因为它们对随机行走者的行为提供的信息很少。下面用这个程序收集长度为 $n=10,000$ 步的 $M=500$ 条随机行走在 $L=100$ 系统上的统计：

```python
p = 1.0
L = 100
max_steps = 10000
num_walkers = 500
num_systems = 100
displacements = find_displacements(p,L,num_systems,\
                                    num_walkers,max_steps)
dr1 = displacements[1:]
t = np.arange(len(dr1))
plt.loglog(t,dr1)
```

图 11.4 中的结果表明系统确实如预期行为（在 $t$ 较小时）。然而随着 $t$ 增大，有限系统尺寸 $L$ 的影响开始显现：随机行走者被壁面限制，最终受限于 $L times L$ 系统。研究渗流系统时也会出现同样的问题。如何减轻这一问题？

#topic[引入周期边界条件]
减轻此问题的一种方法是引入周期边界条件。其思想是：若随机行走者在左侧走出晶格，则从右侧出现。也就是说，若 `ix` 变为 $-1$，则把它设为 $L-1$。下面在 `percwalk` 函数中实现。图 11.4 中 $r^2(t)$ 的结果表明这解决了边界问题。研究非均匀介质中的渗流系统时，这一点甚至更重要。

```python
# With periodic boundary conditions for good statistics
import numba
import numpy as np

@numba.njit(cache=True)
def percwalk(cluster, max_steps):
    """Function performing a random walk on the spanning cluster
    Parameters
    ----------
    cluster : np.ndarray
        Boolean array with 1's signifying a present site
    max_steps : int
        Maximum number of walker steps to perform.
    Returns
    -------
    walker_map : np.ndarray
        A coordinate map of walk, x in [0] and y in [1]
    displacement : np.ndarray
        A coordinate map of relative pos, x in [0] and y in [1]
    num_steps : int
        Number of steps performed.
    """
    walker_map = np.zeros((2, max_steps))
    displacement = np.zeros_like(walker_map)
    directions = np.zeros((2, 4), dtype=np.int64)
    neighbor_arr = np.zeros(4, dtype=np.int64)
    # X-dir: east and west, Y-dir: north and south.
    directions[0, 0] = 1
    directions[1, 0] = 0
    directions[0, 1] =-1
    directions[1, 1] = 0
    directions[0, 2] = 0
    directions[1, 2] = 1
    directions[0, 3] = 0
    directions[1, 3] =-1
    # Initial random position
    Lx, Ly = cluster.shape
    ix = np.random.randint(Lx)
    iy = np.random.randint(Ly)
    walker_map[0, 0] = ix
    walker_map[1, 0] = iy
    step = 0
    # Check if we landed outside the spanning cluster
    if not cluster[ix, iy]:
        # Return the map with starting pos and nr of steps
        return walker_map, displacement, step
    while step < max_steps-1:
        # Make list of possible moves
        neighbor = 0
        for idir in range(directions.shape[1]):
            dr = directions[:,idir]
            iix = ix + dr[0]
            iiy = iy + dr[1]
            # Periodic BC
            if iix>=Lx:
                iix = iix-Lx
            if iix<0:
                iix = iix+Lx
            if iiy>=Ly:
                iiy = iiy-Ly
            if iiy<0:
                iiy = iiy+Ly
            if cluster[iix, iiy]:
                neighbor_arr[neighbor] = idir
                neighbor += 1
        if neighbor == 0: # No way out, return
            return walker_map, displacement, step
        # Select random direction from 0 to neighbor-1
        randdir = np.random.randint(neighbor)
        dir = neighbor_arr[randdir]
        ix += directions[0, dir]
        iy += directions[1, dir]
        step += 1
        walker_map[0, step] = ix
        walker_map[1, step] = iy
        displacement[:,step]=displacement[:,step-1]+\
            directions[:,dir]
    return walker_map, displacement, step
```

#fig("11.4", image("../figures/fig11_4.png", width: 58%), [非周期与周期边界条件下 $L=100$ 系统中 $r^2(t)$ 的图；二者均取平均后比较。])

#topic[$p<p_c$ 时有限团簇上的扩散]
现在我们已经具备研究渗流系统上随机行走者行为的全部工具。选取 $p=p_c$，把随机行走者随机放到晶格位置上；此类模拟得到的一组行走轨迹如图 11.5 所示。

```python
L = 100
p = 0.5927
z = np.random.rand(L,L)<p
plt.imshow(z,origin="lower")
for i in range(30):
    walker_map, displacement, steps = percwalk(z,10000)
    plt.plot(walker_map[1,:steps],walker_map[0,:steps],'o')
```

#fig("11.5", image("../figures/fig11_5.png", width: 52%), [$L=100$、$p=p_c$ 系统中 30 条行走的轨迹图。])

#topic[$p>p_c$ 时行为的理解]
接着对 $p=0.45$、$0.50$、$0.55$、$p_c$ 模拟更多数量的行走，所得 $r^2(t)$ 图见图 11.6。可以看到 $p<p_c$ 时 $r^2(t)$ 在一段时间内按 $t^x$ 增长，但随后过渡为常数。如何理解这种行为？

#fig("11.6", image("../figures/fig11_6.png", width: 60%), [$L=100$ 时 $r^2(t;p,L)$ 随时间的图，$p=0.45$、$0.50$、$0.55$、$p_c$。])

#topic[$p<p_c$ 时的长期行为]
对落在尺寸为 $s$ 的团簇上的单个行走者，预期它只能在该团簇上移动，因而无法到达比回转半径 $R_s$ 远得多的位置。因此长时间后预期 $r^2(t) prop R_s^2$。若把实验重复多次，每次把行走者随机投放到系统中的占据点，就需要对尺寸为 $s$ 的所有团簇以及所有起始位置平均，以求出这些不同行走的 $r^2(t)$ 平均。若随机投放行走者，它落到尺寸为 $s$ 的团簇上的概率为 $n(s,p)$，该团簇在长时间后对 $r^2(t)$ 的贡献为 $R_s^2$。因此行走者的平均 $chevron.l r^2(t) chevron.r$ 为

#eqn("11.11", $ chevron.l r^2 chevron.r prop chevron.l R_s^2 chevron.r = sum_s R_s^2 s n(s,p) . $)

把求和近似为积分，并把 $n(s,p)$ 换成标度假设 $n(s,p)=s^(-tau) F(s/s_xi)$，得到

#eqn("11.12", $ chevron.l R_s^2 chevron.r = integral_1^infinity R_s^2 s s^(-tau) F(s/s_xi) dif s . $)

注意到当 $s>s_xi$ 时函数 $F(s/s_xi)$ 很快降为零，而在其下方实际为常数，因此把积分换成到 $s_xi$ 的积分：

#eqn("11.13", $ chevron.l R_s^2 chevron.r = integral_1^(s_xi) R_s^2 s s^(-tau) dif s . $)

代入 $R_s^2 prop s^(2\/D)$ 并计算积分，得到

#eqn("11.14", $ chevron.l R_s^2 chevron.r prop s_xi^(2\/D + 2 - tau) prop s_xi^(2\/D) s_xi^(2 - tau) . $)

其中认出第一个因子为 $xi^2 prop (p-p_c)^(-2 nu)$，第二个因子由 (4.33) 为 $(p-p_c)^beta$，所以

#eqn("11.15", $ chevron.l R_s^2 chevron.r prop (p - p_c)^(beta - 2 nu) . $)

注意这里平均是对 $n(s,p)$ 求 $R_s^2$ 的平均；而在 (5.18) 中计算关联长度时，是对 $s^2 n(s,p)$ 求平均。这就是为什么这里出现指数 $beta-2 nu$，而不是像关联长度那样简单地得到 $-2 nu$。

#topic[短期行为]
经过某个过渡时间 $t_0$ 之后，$r^2(t)$ 会转变为 $chevron.l R_s^2 chevron.r$。在比 $t_0$ 更短的时间里，从图 11.6 可以看到行为似乎是 $r^2(t) prop t^(2k)$，其中指数为 $2k$。注意当 $p$ 逼近 $p_c$ 时，过渡时间 $t_0$ 增大。不同 $p$ 值的所有曲线在 $t<t_0$ 时似乎具有相似甚至相同的行为。

在图 11.6 中，注意到指数 $2k$ 并不像均匀情形那样为 1，而是明显小于 1。测量可得

#ceq($ 2k ≃ 0.66 , quad k ≃ 0.33 . $)

我们称这种行为为*反常扩散*，因为均方位移 $r^2(t)$ 不随时间线性增长，而是按不同于 1 的指数增长。关于过渡时间 $t_0$ 能说些什么？考察 $p>p_c$ 的情形后再回来讨论。

#topic[$p=p_c$ 时的扩散]
从图 11.6 还可看到，$p=p_c$ 时随机行走遵循 $r^2(t) prop t^(2k)$，这与预期一致。在比 $t_0$ 短的时间里，行走者的行为如同处于 $p_c$；而在长时间 $t>t_0$ 后，开始注意到行走者在有限团簇上扩散时受到限制。另一种理解是：过渡时间 $t_0$ 随 $p -> p_c$ 增大，并在 $p=p_c$ 处发散。指数 $k$ 是渗流系统上扩散的普适指数，不依赖于晶格结构或连通规则，但依赖于嵌入维数 $d$。

#topic[$p>p_c$ 时的扩散]
我们可以用同样的计算方法研究 $p>p_c$ 时随机行走者的行为。$p=0.8$、$0.75$、$0.70$、$0.65$ 与 $p_c$ 的结果见图 11.7。图中表明，$p>p_c$ 时在短时间范围内 $r^2(t)$ 曲线遵循 $p=p_c$ 时的行为 $r^2(t) prop t^(2k)$（如实线所示）；但经过过渡时间 $t_0$ 后，行为转变为 $r^2(t) prop t^1$，即过渡到均匀系统的行为。如何理解这一点？

#fig("11.7", image("../figures/fig11_7.png", width: 60%), [$r^2(t;p,L)$ 的图，$p=0.8$、$0.75$、$0.70$、$0.65$、$p_c$。])

#topic[建立 $p>p_c$ 的模型]
已知 $p=1$ 时系统均匀，$chevron.l r^2 chevron.r = D(1) t$。因此可以把 $p>p_c$ 时的一般关系写成

#eqn("11.16", $ chevron.l r^2 chevron.r = D(p) t , quad r gt.double xi . $)

预期 $D(p)$ 如何行为？预期 $D(p)$ 以类似于骨架密度或电导率 $g$ 的方式增长。事实上，扩散的爱因斯坦关系把扩散常数与电导联系起来：

#eqn("11.17", $ D(p) prop g(p) prop (p - p_c)^mu . $)

因此预期 $p>p_c$ 且时间大于过渡时间 $t_0(p)$ 时，行为按与电导率相同的指数 $mu$ 标度；而时间短于过渡时间时，行为与 $p=p_c$ 时相同。这可以像上面一样理解：当 $t<t_c$ 时，行走者尚未经历到特征团簇受有限特征长度 $xi$ 限制的效应。

#topic[标度理论]
为 $chevron.l r^2 chevron.r$ 的行为发展标度理论。假设时间短于过渡时间时按指数 $2k$ 的幂律行为，而时间长于过渡时间时，$p>p_c$ 情形为扩散常数为 $D(p)$ 的扩散，$p<p_c$ 情形则达到常数平台。引入具有这些性质的标度假设：

#eqn("11.18", $ chevron.l r^2 chevron.r = t^(2k) f[(p - p_c) t^x] . $)

注意也可以从任一 Ru 端点出发，例如从假设

#eqn("11.19", $ chevron.l r^2 chevron.r = (p_c - p)^(beta - 2 nu) G_1(t / t_0) , $)

或

#eqn("11.20", $ chevron.l r^2 chevron.r = (p - p_c)^mu G_2(t / t_0) . $)

我们有两个未知指数 $k$ 与 $x$，必须由独立知识确定。假设函数 $f(u)$ 的行为为

#eqn("11.21", $ f(u) = cases("const." & quad |u| lt.double 1, u^mu & quad u gt.double 1, (-u)^(beta - 2 nu) & quad u lt.double -1) . $)

下面考察各种极限，以用已知指数确定标度指数 $k$ 与 $x$。

#topic[极限 $p>p_c$ 下的标度行为]
首先，当 $p>p_c$ 即 $u gt.double 1$ 时，有

#eqn("11.22", $ chevron.l r^2 chevron.r prop (p - p_c)^mu t , $)

它应相应于标度假设给出的函数形式：

#eqn("11.23", $ (p - p_c)^mu t prop t^(2k) f((p - p_c) t^x) prop t^(2k) [(p - p_c) t^x]^mu . $)

于是得到指数关系

#eqn("11.24", $ 2k = 1 - mu x , $)

即

#eqn("11.25", $ k = (1 - mu x) / 2 . $)

#topic[极限 $p<p_c$ 下的标度行为]
类似地，已知 $u lt.double -1$ 的极限下行为应正比于 $(p_c-p)^(beta-2nu)$。因此标度假设给出

#eqn("11.26", $ (p_c - p)^(beta - 2 nu) prop t^(2k) f((p - p_c) t^x) prop t^(2k) [(p_c - p) t^x]^(beta - 2 nu) , $)

从而得到指数关系

#eqn("11.27", $ 2k + x(beta - 2 nu) = 0 . $)

#topic[解出指数]
联立两方程解出 $x$ 与 $k$：

#eqn("11.28", $ k = 1/2 [1 - mu / (2 nu + mu - beta)] , $)

以及

#eqn("11.29", $ x = 1 / (2 nu + mu - beta) . $)

因此我们的论证表明，标度假设确实与已确定的极限行为一致，并给出了对 $k$ 与 $x$ 的预言。

#topic[检验标度假设]
可以通过直接绘制模拟结果检验标度函数。标度关系表明 $r^2(t) = t^(2k) f[(p-p_c) t^x]$，即 $r^2(t) t^(-2k) = f[(p-p_c)t^x]$。若以 $r^2(t)t^(-2k)$ 为纵轴、$(p-p_c)t^x$ 为横轴作图，不同 $p$ 的数据应落在同一条对应函数 $f(u)$ 的曲线上。如图 11.8 所示，标度假设与数据符合良好；该图还表明关于标度函数 $f(u)$ 形状的假设也是正确的。

#fig("11.8", image("../figures/fig11_8.png", width: 58%), [$p=0.45$、$0.50$、$0.55$ 时 $r^2(t;p,L)$ 按标度理论重新标度后的图。])

#topic[解释 $p=p_c$ 时行走的维数]
当 $p=p_c$ 时得到

#eqn("11.30", $ chevron.l r^2 chevron.r prop t^(2k) = t^((2 nu - beta) / (2 nu + mu - beta)) . $)

可以像普通随机行走那样改写这一关系：

#eqn("11.31", $ t prop r^(d_w) , $)

其中 $d_w$ 是随机行走的维数。因此得到

#eqn("11.32", $ d_w = 1 / k = 2 + mu / (nu - beta/2) , $)

这是一个大于 2 的数。这意味着给定时间内行走更紧凑，与直觉一致。

#topic[定义过渡时间]
我们引入了过渡时间 $t_0$，定义为

#eqn("11.33", $ (p - p_c) t_0^x ≃ 1 , $)

由此得到

#eqn("11.34", $ t_0 prop |p - p_c|^(-1\/x) prop |p - p_c|^(-(2 nu + mu - beta)) . $)

#topic[解释过渡时间]
如何解释这一关系？可以把它分解为

#eqn("11.35", $ t_0 prop (|p - p_c|^(beta - 2 nu)) / (|p - p_c|^mu) , $)

已知团簇的平均回转半径满足

#eqn("11.36", $ [R_s^2] prop |p - p_c|^(beta - 2 nu) , $)

这给出了扩散过渡时间的一种解释：

#eqn("11.37", $ t_0(p) prop ([R_s^2]) / D , $)

其中 $D$ 是扩散常数。为什么这个时间不正比于 $xi^2/D$（扩散与关联长度相当的距离所需时间）？差异来自我们设计实验的特殊方式：行走者被随机投放到一个随机选定的占据格点上。

#topic[解释 $p>p_c$ 时的行为]
现在讨论 $p>p_c$ 时发生什么。此时位置方差的贡献主要有两项：一项来自贯穿簇，另一项来自有限团簇：

#eqn("11.38", $ [chevron.l r^2 chevron.r] = D t = P/p D' t + R_s^2 , $)

其中第一项 $(P/p) D' t$ 是在无限团簇上随机行走者的贡献。这一项由行走者在贯穿簇上的扩散常数 $D'$ 以及前面因子 $P/p$ 组成；$P/p$ 来自行走者落到贯穿簇上的概率：随机放在系统占据点上的行走者，落在贯穿簇上的概率为 $P/p$，落在任何有限团簇上的概率为 $1-P/p$。

第二项来自有限团簇，在长时间 $t$ 后趋于常数值。因此唯一的时间依赖在第二项中，可写成

#eqn("11.39", $ D t = P/p D' t , $)

对长时间 $t$ 成立。即

#eqn("11.40", $ D' = (D p) / P prop (p - p_c)^(mu - beta) prop xi^(-(mu - beta)\/nu) prop xi^(-theta) , $)

其中引入了指数

#eqn("11.41", $ theta = (mu - beta) / nu . $)

#topic[解释 $p>p_c$ 时的过渡时间]
因此我们得到了过渡时间 $t_0$ 的一种解释，特别是注意到了 $beta$ 在指数中出现。过渡时间为

#eqn("11.42", $ t_0 prop (|p - p_c|^(beta - 2 nu)) / (|p - p_c|^mu) prop xi^2 / D' . $)

因此 $t_0$ 的解释是：当行走者在贯穿簇上以扩散常数 $D'$ 扩散时，走过距离 $xi$ 所需的时间。

#topic[贯穿簇上的扩散]
随机行走者在贯穿簇上如何行为？我们发现 $p>p_c$ 且 $t>t_0$ 时均方位移按

#eqn("11.43", $ chevron.l r^2 chevron.r = D' t prop (p - p_c)^(mu - beta) t , $)

增长。对于 $t<t_0$，预期行为为

#eqn("11.44", $ chevron.l r^2 chevron.r prop t^(2k') , $)

如图 11.6 所示。

#topic[贯穿簇上行走的 $t_0$ 解释]
预期这些关系在点 $(t_0, xi^2)$ 之前有效，两种描述应给出相同结果。因此预期

#eqn("11.45", $ xi prop t_0^(2k') prop D' t_0 , $)

从而

#eqn("11.46", $ t_0 prop xi^2 / D' prop (p - p_c)^(-2 nu) / (p - p_c)^(mu - beta) prop (p - p_c)^(-(2 nu + mu - beta)) . $)

因此对于贯穿簇上的扩散，$t_0$ 的值与包括贯穿簇在内的任意团簇上扩散的 $t_0$ 相同。一般地，$t_0$ 可以解释为：$p<p_c$ 时行走者扩散到团簇末端所需的时间；$p>p_c$ 时在贯穿簇上扩散到距离 $xi$ 所需的时间。

#topic[贯穿簇上行走的 $k$ 解释]
再检验另一个指数 $k'$。发现

#eqn("11.47", $ xi^2 prop (p - p_c)^(-2(2 nu + mu - beta) k') , $)

因此

#eqn("11.48", $ k' = nu / (2 nu + mu - beta) , $)

这与对所有团簇得到的 (11.28) 不同。$k'$ 略大于 $k$。

#topic[$k'$ 与 $k$ 的解释]
$k'$ 的含义是什么？若只考虑贯穿簇上的随机行走，$p=p_c$ 时的行为由

#eqn("11.49", $ chevron.l r^2 chevron.r prop t^(2k') , $)

描述，于是

#eqn("11.50", $ r^(1\/k') prop t prop r^(d_w) , $)

其中 $d_w$ 可解释为随机行走的维数。对于 $p=p_c$ 时贯穿簇上的随机行走者，我们得到

#eqn("11.51", $ d_w = 2 + (mu - beta) / nu . $)

分形维数大于 2，这对应于行走者滞留在渗流团簇上，因此行走的结构更致密。

#topic[扩散常数 $D$]
我们可以利用迄今发展的理论讨论扩散常数随时间的行为。菲克定律一般可表述为

#eqn("11.52", $ chevron.l r^2 chevron.r = cal(D) t , $)

等价地，可由下式求菲克定律的扩散常数：

#eqn("11.53", $ cal(D) = partial / (partial t) chevron.l r^2 chevron.r . $)

现在我们已经确定，在贯穿簇上 $p=p_c$ 时扩散是反常的，即平方距离与时间的关系不是线性的，而是更复杂的幂律关系：

#eqn("11.54", $ chevron.l r^2 chevron.r prop t^(2k') . $)

因此，由菲克定律定义的贯穿簇上扩散常数 $cal(D)'$ 满足

#eqn("11.55", $ cal(D)' prop partial / (partial t) t^(2k') prop t^(2k' - 1) . $)

于是可以把该过程解释为扩散常数 $cal(D)$ 随时间衰减的扩散过程。

在反常区域中，有

#eqn("11.56", $ r prop t^(k') , $)

因此

#eqn("11.57", $ r^(1\/k') prop t . $)

于是也可以把扩散常数 $cal(D)'$ 写成

#eqn("11.58", $ cal(D)' prop t^(2k' - 1) prop r^(2 - 1\/k') prop r^(-theta) . $)

因此也可以说扩散常数随距离减小。反过来一般也成立：只要 $cal(D)$ 依赖于距离，就会出现反常扩散。

我们可以改写行走维数 $d_w$，使随机行走者与其运动空间的维数之间的关系更明显：

#eqn("11.59", $ d_w = 2 - d + mu / nu + d - beta / nu , $)

其中认出第一项为

#eqn("11.60", $ tilde(zeta)_R = 2 - d + mu / nu , $)

第二项为贯穿簇的分形维数 $D$：

#eqn("11.61", $ D = d - beta / nu . $)

因此我们建立了关系

#eqn("11.62", $ d_w = tilde(zeta)_R + D . $)

这一关系实际上可推广：对于被限制在骨架上行走的随机行走者，其维数为

#eqn("11.63", $ d_(w,B) = tilde(zeta)_R + D_B . $)

#heading(level: 2, outlined: false, bookmarked: false)[习题]

#exercise("11.1", [贯穿簇上的随机行走], [
  本习题中我们将使用并修改正文中的程序 `percwalk`，研究渗流系统中的随机行走，特别是贯穿簇上的随机行走。我们希望求二维贯穿簇上随机行走的维数 $d_w$。
  #parts(
    ([（a）], [求 $p=p_c$ 时贯穿簇上随机行走的 $chevron.l r^2 chevron.r$ 作为步数 $N$ 的函数。]),
    ([（b）], [由关系 $chevron.l r^2 chevron.r prop N^(2\/d_w)$ 求行走维数 $d_w$。]),
    ([（c）], [求渗流团簇上随机行走者位置 $r$ 作为步数 $N$ 的函数的分布 $P(r,N)$。]),
    ([（d）], [（进阶）能否对分布 $P(r,N)$ 作数据坍缩？]),
    ([（e）], [（进阶）能否确定分布 $P(r,N)$ 的函数形式？它是高斯分布吗？]),
  )
])

#exercise("11.2", [渗流团簇上的随机行走], [
  使用并修改程序 `percwalk`，研究渗流系统贯穿簇上的随机行走。
  #parts(
    ([（a）], [求 $p<p_c$ 与 $p>p_c$ 时贯穿簇上随机行走的 $chevron.l r^2 chevron.r$ 作为步数 $N$ 的函数。]),
    ([（b）], [对不同的 $p$ 值画出 $log chevron.l R^2 chevron.r$ 作为 $N$ 的函数的图。]),
    ([（c）], [能否从此图求出关联长度 $xi$ 的行为？]),
    ([（d）], [根据图形讨论特征过渡时间 $t_0$ 的行为。]),
  )
])

#exercise("11.3", [分形上的自避行走], [
  （进阶）使用程序 `percwalk` 研究贯穿簇上的自避随机行走。本习题中需要收集大量统计量才能确定标度行为。
  #parts(
    ([（a）], [求 $p=p_c$ 时贯穿簇上随机行走的 $chevron.l R^2 chevron.r$ 作为步数 $N$ 的函数。]),
    ([（b）], [由关系 $chevron.l R^2 chevron.r prop N^(2\/d_w)$ 求行走维数 $d_w$。]),
  )
])
