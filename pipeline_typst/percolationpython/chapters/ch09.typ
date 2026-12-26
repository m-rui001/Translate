#import "../style.typ": *
#import "cetz_figs.typ": fig91

#chapter(9, [无序介质中的流动])

本章引入无序介质的基本概念。我们介绍电流或流体流动的性质，然后讨论接近渗流阈值 $p_c$ 的渗流系统中的流动。我们将从数值上研究其行为、发展标度理论，并用重整化群方法求得相关性质。最初的研究对象是渗流系统的二元多孔介质；不过我们也可以把结果推广到更一般的随机介质，并在本章末尾演示如何做到这一点。

#section("9.1", [无序性简介])

现在我们已经发展出研究无序系统（例如模型多孔介质：渗流系统）几何统计性质的工具。在接下来的几章中，我们将应用这些知识来讨论无序系统的物理性质，并研究无序材料中的物理过程。

我们已经知道，无序系统的几何结构在渗流阈值附近表现出分形标度。诸如单连通格点密度或渗流团簇骨架等材料性质表现出自相似标度。骨架是贯穿簇中参与流体流动的部分。骨架的质量 $M_B$ 按标度关系 $M_B = L^(D_B)$ 随系统尺寸 $L$ 标度，其中 $D_B$ 小于欧几里得维数。因此骨架的密度随系统尺寸增大而减小。这意味着我们通常视为材料常数的性质，实际上依赖于样品的尺寸。在本部分中，我们将理解这种行为的起源，并展示如何利用渗流理论的工具处理这类系统的行为。

原则上，无序系统的行为总是可以通过直接数值模拟来研究。例如，对于不可压缩单相流体通过多孔材料的流动，可以通过流体流动的详细数值模型以很高的精度求得样品的有效渗透率。然而，在更具应用性的问题中，通常并不需要对最小尺度的流动建模。因此我们需要从小尺度外推到更大尺度。这个通常称为*升尺度*（up-scaling）的过程，要求我们知道系统的标度性质。我们将在接下来的几章详细讨论升尺度。

也许有人会认为，处于渗流阈值的系统是反常的，而任何实际系统（例如地质系统）都远离渗流阈值。在这种情况下，系统只会在不超过关联长度 $xi$ 的尺度上表现出依赖于尺寸的反常行为，而在更大尺度上行为就像均匀材料一样。然而我们应该意识到，许多物理性质由宽的材料性质分布描述，这会导致类似于渗流阈值附近的行为，我们将在本部分详细讨论。此外，若干物理过程会驱使系统进入或恰好处于渗流阈值。一个例子是侵入渗流过程，它对油水就位过程（如二次石油运移）给出了合理描述。对于这类系统，我们发展的标度理论可以很好地描述其行为。

在本章及后续几章中，我们首先介绍电导率（第 9 章）、弹性（第 10 章）和扩散（第 11 章）等材料性质的标度，然后演示具有冻结无序的系统（如多孔材料）中发生的过程如何常常导致分形结构的形成（第 12 章）。

#section("9.2", [电导率与渗透率])

我们先从无序介质中的物理研究入手，讨论流动——无论是随机多孔系统中的不可压缩流体流动，还是随机多孔材料中的电流。首先，我们考察这两种流动现象之间的相似性。

#topic[电导率与电阻网络]
传统上，无序材料的导电性质通过研究随机电阻网络来讨论，这种网络称为*随机电阻网络* [1, 23, 24]。在这类问题中，在无序材料（例如键渗流网络）两端施加电压 $V$，测量通过样品的总电流 $I$，得到样品的电导 $G$ 为比例常数：

#ceq($ I = G V , $)

（回顾：电流 $I$ 是单位时间内流过给定截面积的电荷量。）由电磁学我们知道要区分电导与电导率：

#blist(
  [电导 $G$ 是特定样品的性质——具有特定尺寸的给定介质；],
  [电导率 $g$ 是材料的性质。]
)

对于 $d$ 维系统中尺寸为 $L^d$ 的样品，电导率为 $g$ 的均匀材料其电导为

#eqn("9.1", $ G = (L^(d-1) g) / L = L^(d-2) g . $)

在电磁学中常用 $sigma$ 表示电导率。这里我们改用 $g$，以避免与前面描述 $xi$ 行为时引入的指数 $sigma$ 混淆。电导与样品沿流动方向的长度成反比，与 $(d-1)$ 维截面积成正比。可以这样理解：共有 $L^(d-1)$ 个平行部分对流动有贡献，并联部分使电导相加；此外每个部分的长度为 $L$，而由电磁学可知电阻随长度增加，因此电导随长度减小。

#topic[多孔系统的流动传导率]
我们也可以把多孔介质中的流体流动作为基本物理系统。在缓慢、不可压缩流体流动的极限下，这两个系统实际上完全相同。对于长度为 $L$、截面积为 $A$ 的多孔介质中的流体流动，系统由达西定律描述，它给出了单位时间内流过给定截面积 $A$ 的流体体积 $Phi$ 与样品两端压降 $Delta p$ 之间的关系：

#eqn("9.2", $ Phi = (k A) / eta (Delta p) / L , $)

其中 $k$ 称为材料的*渗透率*，是材料几何结构的性质；$eta$ 是流体黏度。同样，我们希望所得描述使 $k$ 成为材料性质，而关于材料几何结构的全部信息通过长度 $L$ 与截面积 $A$ 进入样品的渗透率。推广到 $d$ 维系统，关系为

#eqn("9.3", $ Phi = (k L^(d-1)) / (eta L) Delta p = L^(d-2) k / eta Delta p . $)

由此可见，在这一极限下，电导问题与达西流动渗透率问题是相同的：$Delta p \/ L$ 对应电压差 $V$，$k \/ eta$ 对应电导率 $g$。因此下文中我们不再区分这两个问题，而统称为*流动问题*，并用电流 $I$、电导率 $g$、电导 $G$ 和电势 $V$ 来描述。我们将在尺寸为 $L^d$ 的渗流晶格上，利用迄今发展的理论、概念和计算工具来研究这些问题。

#section("9.3", [渗流晶格的电导])

首先讨论尺寸为 $L^d$ 的渗流系统的电导。系统可以是格点渗流或键渗流，但若只考虑键渗流系统，所引入的许多概念更容易解释。

我们从简化系统开始：一个键以概率 $p$ 存在的网络。假设所有键具有相同电导，不失一般性地可设为 1。键以概率 $1-p$ 被移除，我们通过把被移除键的电导设为 0 来建模。

#topic[求系统的电导]
尺寸为 $L^d$ 的样品的电导通过求解图 9.1 所示的流动问题得到。在整个样品两端施加电势差 $V$，求出（测量）由此产生的电流 $I$。由欧姆定律（对流体流动则由达西定律）：

#eqn("9.4", $ I = G V arrow.r.double G = I / V . $)

一般地，电导 $G$ 是 $p$ 与 $L$ 的函数：$G = G(p, L)$。

#fig("9.1", fig91(), [(a) 通过键渗流系统流动的示意图。红色键是单连通键：所有通量都必须经过这些键。蓝色键是骨架的其余部分：流动只发生在单连通键和骨架中，其余键为悬空端，不参与流体流动。(b) 两个相邻格点上的电势 $V_i$、$V_j$ 以及从格点 $i$ 流入格点 $j$ 的电流 $I_(i,j)$ 的示意图。])

#topic[局部电势与电流]
让我们更仔细地考察网络。图 9.1(b) 展示了整个系统的一小部分。相邻的两个格点 $i$ 与 $j$ 由电导为 $G_(i,j)$ 的键连接。在渗流系统中，若该键存在（概率为 $p$），则 $G_(i,j)=1$，否则为 0。

从格点 $i$ 到格点 $j$ 的电流与两点之间的电势差相关：

#eqn("9.5", $ I_(i,j) = G_(i,j) (V_i - V_j) , $)

注意当格点 $i$ 的电势高于格点 $j$ 时电流为正。

#topic[电流守恒]
此外，连续性条件给出电流的守恒方程：净电荷（对达西流动则是流体质量）守恒，因此流入晶格内任意点的净电流必须为零。这对应于从格点 $i$ 流入其所有相邻格点 $k$ 的电流之和为零：

#eqn("9.6", $ sum_k I_(i,k) = 0 . $)

电磁学中称其为基尔霍夫电流定律。把 (9.5) 代入 (9.6)，可以改写成局部电势 $V_i$ 的形式：

#eqn("9.7", $ sum_k G_(i,k) (V_i - V_k) = 0 . $)

这给出了关于所有电势 $V_i$ 的方程组，我们必须求解它才能得到电势，进而得到渗流系统中所有格点之间的电流。

#topic[求电流与电势]
我们可以借此求出渗流系统的全部电势。考虑尺寸为 $L times L$ 的二维系统。晶格上位置 $(x,y)$ 处的电势为 $V(x,y)$，其中 $x$ 与 $y$ 为整数，$x = 0, 1, 2, dots, L-1$，$y = 0, 1, 2, dots, L-1$。把 $G_(i,j)$ 记作 $G(x_i, y_i; x_j, y_j)$，于是可以把 (9.7) 改写为

#eqn("9.8", $ G(x,y; x+1,y) (V(x,y) - V(x+1,y)) + $)
#eqn("9.9", $ G(x,y; x-1,y) (V(x,y) - V(x-1,y)) + $)
#eqn("9.10", $ G(x,y; x,y+1) (V(x,y) - V(x,y+1)) + $)
#eqn("9.11", $ G(x,y; x,y-1) (V(x,y) - V(x,y-1)) = 0 . $)

为了求解这个二维问题，通常将其改写为单指标的方程组。指标 $i = x + y L$ 唯一地描述一个点，使 $V(x,y) = V_i$。可以看到 $(x,y) = i$，$(x+1,y) = i+1$，$(x-1,y) = i-1$，$(x,y+1) = i+L$，$(x,y-1) = i-L$。用这一指标系统改写上述方程：

#eqn("9.12", $ G_(i,i+1) (V_i - V_(i+1)) + G_(i,i-1) (V_i - V_(i-1)) + $)
#eqn("9.13", $ G_(i,i+L) (V_i - V_(i+L)) + G_(i,i-L) (V_i - V_(i-L)) = 0 . $)

这实际上是一组关于 $V_i$ 的 $L^d$ 个方程。此外还有边界条件：对 $j=0,1,dots,L-1$，有 $V(0,j) = V$ 以及 $V(L-1,j) = 0$。这是一个三对角线性方程组，可以很容易地数值求解。

#topic[计算方法]
现在我们已经把渗流晶格上的电导问题重新表述为一个可以求解的计算问题。具体做法是：生成尺寸为 $L times L$ 的随机晶格，求解得到电势 $V(x,y)$，然后求有效电导 $G = I/V$，即把所有离开系统（或进入系统，二者应相同）的电流求和。

我们可以生成键晶格，其中 $G_(i,j)$ 为 0 或 1。不过到目前为止，我们的可视化方法都是针对格点晶格建立的。因此我们研究格点晶格，但根据格点是否存在来生成两点之间的 $G_(i,j)$：对一对最近邻格点，当且仅当格点 $i$ 与 $j$ 都占据时，令 $G_(i,j)=1$；否则（至少一个格点为空）令 $G_(i,j)=0$。假设左右边界上的所有格点都存在——这是电流流入以及设定电势的地方；并假设上下边界上的所有格点都为空，因此没有来自上方或下方的流动。所以我们只研究从左到右的渗流。

我们已编写子程序辅助这些研究。函数 `sitetobond` 把渗流矩阵 `z` 变换为键矩阵；函数 `FIND_COND` 求解方程组得到电势 $V_i$，函数 `coltomat` 则把所得电势数组变换回矩阵形式 $V(x,y)$。下面给出用于计算电势、电流并可视化结果的程序，所得图形见图 9.2。

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.sparse import spdiags, dia_matrix, coo_matrix
from scipy.sparse.linalg import spsolve
from scipy.ndimage import measurements

# Written by Marin Soreng 2004
# Calculates the effective flow conductance Ceff of the
# lattice A as well as the potential V in every site.
def FIND_COND(A, X, Y):
    V_in = 1.
    V_out = 0.
    # Calls MK_EQSYSTEM.
    B, C = MK_EQSYSTEM(A, X, Y)
    # Kirchhoff's equations solve for V
    V = spsolve(B, C)
    # The pressure at the external sites is added
    # (Boundary conditions)
    V = np.concatenate((V_in*np.ones(X), V, V_out*np.ones(X)))
    # Calculate Ceff
    # second-last X elements of V multiplied with second-last
    # elem. of A, these are the second last column of the
    # system gives the conductivity of the system per row
    Ceff = np.dot((V[-1-2*X:-1-X]-V_out).T, A[-1-2*X:-1-X, 1]) \
        / (V_in - V_out)
    return V, Ceff

# Sets up Kirchoff's equations for the 2D lattice A.
# A has X * Y rows and 2 columns. The rows indicate the site,
# the first column the bond perpendicular to the flow direction
# and the second column the bond parallel to the flow direction
#
# The return values are [B, C] where B * x = C.
# This is solved for the site pressure by x = B \ C.
def MK_EQSYSTEM(A, X, Y):
    # Total no of internal lattice sites
    sites = X*(Y-2)
    # Allocate space for the nonzero upper diagonals
    main_diag = np.zeros(sites)
    upper_diag1 = np.zeros(sites-1)
    upper_diag2 = np.zeros(sites-X)
    # Calculates the nonzero upper diagonals
    main_diag = A[X:X*(Y-1), 0] + A[X:X*(Y-1), 1] + \
        A[0:X*(Y-2), 1] + A[X-1:X*(Y-1)-1, 0]
    upper_diag1 = A[X:X*(Y-1)-1, 0]
    upper_diag2 = A[X:X*(Y-2), 1]
    main_diag[np.where(main_diag == 0)] = 1
    # Constructing B which is symmetric, lower=upper diagonals
    B = dia_matrix((sites, sites)) # B * u = t
    B = -spdiags(upper_diag1, -1, sites, sites)
    B = B + -spdiags(upper_diag2, -X, sites, sites)
    B = B + B.T + spdiags(main_diag, 0, sites, sites)
    # Constructing C
    C = np.zeros(sites)
    # C = dia_matrix((sites, 1))
    C[0:X] = A[0:X, 1]
    C[-1-X+1:-1] = 0*A[-1-2*X+1:-1-X, 1]
    return B, C

def sitetobond(z):
    # Function to convert the site network z(L,L) into a
    # (L*L,2) bond network
    # g[i,0] gives bond perpendicular to direction of flow
    # g[i,1] gives bond parallel to direction of flow
    # z[nx,ny] -> g[nx*ny, 2]
    nx = np.size(z, 1-1)
    ny = np.size(z, 2-1)
    N = nx*ny
    gg_r = np.zeros((nx, ny)) # First, find these
    gg_d = np.zeros((nx, ny)) # First, find these
    gg_r[:, 0:ny-1] = z[:, 0:ny-1] * z[:, 1:ny]
    gg_r[:, ny-1] = z[:, ny-1]
    gg_d[0:nx-1, :] = z[0:nx-1, :] * z[1:nx, :]
    gg_d[nx-1, :] = 0
    # Then, concatenate gg onto g
    g = np.zeros((nx*ny, 2))
    g[:, 0] = gg_d.reshape(-1, order='F').T
    g[:, 1] = gg_r.reshape(-1, order='F').T
    return g

def coltomat(z, x, y):
    # Convert z(x*y) into a matrix of z(x,y)
    # Transform this onto a nx x ny lattice
    g = np.zeros((x, y))
    for iy in range(1, y):
        i = (iy-1)*x + 1
        ii = i + x - 1
        g[:, iy-1] = z[i-1:ii]
    return g

# Generate spanning cluster (l-r spanning)
lx = 400
ly = 400
p = 0.5927
ncount = 0
perc = []
while (len(perc)==0):
    ncount = ncount + 1
    if (ncount > 100):
        break
    z = np.random.rand(lx, ly) < p
    lw, num = measurements.label(z)
    perc_x = np.intersect1d(lw[0, :], lw[-1, :])
    perc = perc_x[np.where(perc_x > 0)]
    print("Percolation attempt", ncount)
zz = np.asarray((lw == perc[0]))
# zz now contains the spanning cluster
zzz = zz.T # Transpose
g = sitetobond(zzz) # Generate bond lattice
V, c_eff = FIND_COND(g, lx, ly) # Find conductivity
x = coltomat(V, lx, ly) # Transform to nx x ny lattice
V = x * zzz
g1 = g[:, 0]
g2 = g[:, 1]
z1 = coltomat(g1, lx, ly)
z2 = coltomat(g2, lx, ly)

# Plot results
plt.figure(figsize=(16, 16))
ax = plt.subplot(2, 2, 1)
plt.imshow(zzz, interpolation='nearest')
plt.title("Spanning cluster")
plt.subplot(2, 2, 2, sharex=ax, sharey=ax)
plt.imshow(V, interpolation='nearest')
plt.title("Potential")

# Calculate current from top to down from the potential
f2 = np.zeros((lx, ly))
for iy in range(ly-1):
    f2[:, iy] = (V[:, iy] - V[:, iy+1]) * z2[:, iy]
# Calculate current from left to right from the potential
f1 = np.zeros((lx, ly))
for ix in range(lx-1):
    f1[ix, :] = (V[ix, :] - V[ix+1, :]) * z1[ix, :]
# Find the sum of (absolute) currents in and out of each site
fn = np.zeros((lx, ly))
fn = fn + abs(f1)
fn = fn + abs(f2)
# Add for each column (expt leftmost) the offset up-down current
fn[:, 1:ly] = fn[:, 1:ly] + abs(f2[:, 0:ly-1])
# For the left-most one, add the inverse potential
# multiplied with the spanning cluster bool information
fn[:, 0] = fn[:, 0] + abs((V[:, 0] - 1.0)*(zzz[:, 0]))
# For each row (expt topmost) add the offset left-right current
fn[1:lx, :] = fn[1:lx, :] + abs(f1[0:lx-1, :])
# Plot results
plt.subplot(2, 2, 3, sharex=ax, sharey=ax)
plt.imshow(fn, interpolation='nearest')
plt.title("Current")
# Singly connected
zsc = fn > (fn.max() - 1e-6)
# Backbone
zbb = fn > 1e-6
# Combine visualizations
ztt = (zzz*1.0 + zsc*2.0 + zbb*3.0)
zbb = zbb / zbb.max()
plt.subplot(2, 2, 4, sharex=ax, sharey=ax)
plt.imshow(ztt, interpolation='nearest')
plt.title("SC, BB and DE")
```

#fig("9.2", image("../figures/fig9_2.png", width: 88%), [贯穿簇、电势 $V(x,y)$、流入每个格点的电流绝对值，以及单连通键、骨架与悬空端的图。])

#topic[测量电导]
现在我们可以用这个程序测量系统的电导 $G(p, L)$ 及其随 $p$ 与 $L$ 的变化。思路是根据 $G = I/V$，选取 $V$ 并用程序计算 $I$。$I$ 由所有离开（或进入）系统的电流求和得到。程序中把左侧电势设为 1。我们仍用指标 $j = x + y L$ 描述位置，左侧对应 $x=0$，因此 $j = y L$，写作 $i L$，其中 $i=y$ 是沿 $y$ 轴的位置。左侧各点的电势为 $V_(i L)=1$，$i=0,1,dots,L-1$。从格点 $i L$ 流入右侧格点 $i L + 1$ 的电导为 $G_(i L, i L+1)=1$，从左侧流入系统的电流为 $I_(i L, i L+1) = G_(i L, i L+1)(V_(i L) - V_(i L+1))$。因此流入系统的总电流为

#eqn("9.14", $ I = sum_(i=0)^(L-1) I_(i L, i L+1) = sum_(i=0)^(L-1) G_(i L, i L+1)(V_(i L) - V_(i L+1)) = sum_(i=0)^(L-1) (V_(i L) - V_(i L+1)) . $)

下面的程序用于求 $L times L$ 系统的电导 $G(p,L)$（$L=400$），以及贯穿簇的密度 $P(p,L)$。

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
Lvals = [400]
pVals = np.logspace(np.log10(0.58), np.log10(0.85), 20)
C = np.zeros((len(pVals), len(Lvals)), float)
P = np.zeros((len(pVals), len(Lvals)), float)
nSamples = 600
G = np.zeros(len(Lvals))
for iL in range(len(Lvals)):
    L = Lvals[iL]
    lx = L
    ly = L
    for pIndex in range(len(pVals)):
        p = pVals[pIndex]
        ncount = 0
        for j in range(nSamples):
            ncount = 0
            perc = []
            while (len(perc)==0):
                ncount = ncount + 1
                if (ncount > 1000):
                    print("Couldn't make percolation cluster")
                    break
                z = np.random.rand(lx, ly) < p
                lw, num = measurements.label(z)
                perc_x = np.intersect1d(lw[0, :], lw[-1, :])
                perc = perc_x[np.where(perc_x > 0)]
            if len(perc) > 0: # Found spanning cluster
                area = measurements.sum(z, lw, perc[0])
                P[pIndex, iL] = P[pIndex, iL] + area # Find P(p,L)
                zz = np.asarray((lw == perc[0])) # zz=spanning
                zzz = zz.T
                g = sitetobond(zzz) # Generate bond lattice
                Pvec, c_eff = FIND_COND(g, lx, ly)
                C[pIndex, iL] = C[pIndex, iL] + c_eff
        C[pIndex, iL] = C[pIndex, iL]/nSamples
        P[pIndex, iL] = P[pIndex, iL]/(nSamples*L*L)
plt.plot(pVals, C[:, -1], '-ob', label='$C$')
plt.plot(pVals, P[:, -1], '-or', label='$P$')
plt.legend()
plt.xlabel(r"$p$")
plt.ylabel(r"$g,P$")
```

对 $L=400$ 及 $M=600$ 个不同实现得到的数值结果如图 9.3 所示。从图中可以观察到两点：首先，$G(p,L)$ 与 $P(p,L)$ 在 $p=p_c$ 附近的行为在定性上不同：$P(p,L)$ 随 $(p-p_c)^beta$ 迅速增长，其中 $beta$ 小于 1；而 $G(p,L)$ 增长得更慢，从图中看似乎按 $(p-p_c)^x$ 增长，且指数 $x$ 大于 1。为什么会这样？为什么贯穿簇密度增长很快，而电导却增长慢得多？这可能令人惊讶，但下面我们将对此给出解释。

#fig("9.3", image("../figures/fig9_3.png", width: 58%), [$L=400$ 时电导 $G(p,L)$ 与贯穿簇密度 $P(p,L)$ 的图。])

#topic[电导与贯穿簇密度]
对于无限系统，即 $L -> infinity$ 时，我们不能定义电导 $G$，而必须用电导率 $g = L^(d-2) G$ 描述系统（见 (9.1)）。二维系统是电导与电导率相等的一个特例；但一般情况下需要用这一变换联系 $G$ 与 $g$。

对于无限系统，当 $p<p_c$ 时不存在贯穿簇，因此有效电导率为零。当 $p$ 接近 1 时，贯穿簇密度将与 $p$ 成正比，我们也预期电导在该范围内与 $p$ 成正比。这或许会使我们假设，在 $p$ 接近 $p_c$ 时贯穿簇密度与样品电导也成正比。然而上面的直接测量（最早由 Last 与 Thouless [24] 完成）表明，当 $p$ 逼近 $p_c$ 时 $P$ 与 $G$ 并不成正比。

我们有工具理解这一行为。贯穿簇由骨架与悬空端组成，而只有骨架对样品电导有贡献。即使去掉所有悬空端，电导仍然相同。这表明骨架的标度行为对电导才是重要的。然而我们发现骨架的质量标度指数 $D_B$ 小于贯穿簇的质量标度指数 $D$，这意味着贯穿簇的大部分质量位于悬空端中。这正是 $p$ 接近 $p_c$ 时 $P(p)$ 与 $G(p)$ 行为差异的原因。下面我们将为渗流系统的电导 $G$ 与电导率 $g$ 建立详细的标度论证。

#section("9.4", [电导与电导率的标度论证])

现在我们将使用前面为求 $P(p,L)$ 行为而引入的标度技巧，为电导 $G(p,L)$ 发展理论。首先，与其用 $p$ 作变量，我们可以把电导描述为 $xi$ 与 $L$ 的函数：$G(p,L) = G(xi, L)$。其次，系统只有在存在贯穿簇时才能导电，即 $p >= p_c$。我们将处理两种极限行为：(i) $L gt.double xi$；(ii) $xi gt.double L$，即 $p$ 接近 $p_c$。

#topic[$p>p_c$ 且 $L gt.double xi$ 的标度论证]
当 $L gt.double xi$ 时，在大于 $xi$ 的尺度上系统实际上是均匀的。如果把系统细分为尺寸为 $xi$ 的单元，就得到共 $(L/xi)^d$ 个有效均匀单元。

对于由 $ell^d$ 个尺寸为 $ell$ 的盒子组成的均匀系统，电导为 $G = ell^(d-2) G_ell$，其中 $G_ell$ 是单个盒子的电导。我们把同样的原理应用到本系统：电导 $G(xi, L)$ 为

#eqn("9.15", $ G(xi, L) = (L / xi)^(d-2) G(xi, xi) , $)

其中 $(L/xi)$ 是盒子数，$G(xi, xi) = G_ell$ 是单个盒子的电导。可以看出 $G(xi, xi)$ 是关联长度 $xi$ 等于系统尺寸（即 $L=xi$）时系统的电导。由 (9.1) 可以求得电导率 $g(xi, L)$：

#eqn("9.16", $ g(xi, L) = L^(-(d-2)) G(xi, L) = (G(xi, xi)) / (xi^(d-2)) . $)

那么 $G(xi, xi)$ 是什么？关联长度等于系统尺寸的系统与 $p=p_c$ 时的系统不可区分。因此 $G(xi, xi)$ 就是尺寸为 $L=xi$ 的系统在 $p=p_c$ 时贯穿簇的电导。下面我们来求渗流阈值处尺寸为 $L$ 的有限系统的电导。

#topic[贯穿簇的电导]
$p=p_c$ 时贯穿簇的电导 $G(infinity, L)$ 是多少？我们知道贯穿簇由骨架与悬空端组成，只有骨架对电导率有贡献。骨架可以用团块模型描述（见 8.2 节关于团块模型的讨论）：骨架由相互并联的键团块以及在它们之间起连接作用的单连通键组成。

我们从电导的标度假设出发，推出这一假设的后果，然后用数据检验这些后果是否与假设一致，从而确证假设。我们的标度假设是：$p=p_c$ 时尺寸为 $L$ 的系统的电导可以用一个标度指数 $tilde(zeta)_R$ 描述：

#eqn("9.17", $ G(infinity, L) prop L^(-tilde(zeta)_R) . $)

#topic[求标度行为的界]
在很多情况下，我们无法直接求出标度指数，但可以求出它的界。这里我们将沿着这条途径，求出 $G(infinity, L)$ 标度的界，并由此确定指数 $tilde(zeta)_R$ 的界。

*标度指数的下界*　首先，贯穿簇由团块与单连通键串联组成。因此贯穿簇的电阻率（电阻）$R = 1/G$ 等于单连通键的电阻 $R_(S C)$ 加上团块的电阻 $R_(b l o b)$，因为串联电阻相加：

#eqn("9.18", $ 1 / G = R = R_(S C) + R_(b l o b) . $)

这意味着 $R > R_(S C)$。单连通键一个接一个串联，其总电阻是各键电阻之和，即单个键的电阻乘以单连通键的数目 $M_(S C)$。由于 $R_(b l o b)$ 为正，由 (9.18) 得

#eqn("9.19", $ R_(S C) = M_(S C) = R - R_(b l o b) < R . $)

因为 $M_(S C) prop L^(D_(S C))$，并且我们假设了 $R prop L^(tilde(zeta)_R)$，所以

#eqn("9.20", $ L^(D_(S C)) < L^(tilde(zeta)_R) arrow.r.double D_(S C) <= tilde(zeta)_R . $)

这给出了指数的下界！

*标度指数的上界*　考察最短路径可以求得一个上界。贯穿簇的电阻小于或等于最短路径的电阻，因为贯穿簇中有一些区域（团块）存在并联键。加入并联键总会降低电阻。因此贯穿簇的电阻不超过最短路径的电阻。由于最短路径是电阻的串联，其总电阻等于最短路径的质量乘以单个键的电阻。于是贯穿簇的电阻小于最短路径的质量 $M_(min)$，而我们知道 $M_(min) prop L^(D_(min))$。因此得到指数的上界

#eqn("9.21", $ L^(tilde(zeta)_R) prop R <= L_(min) prop L^(D_(min)) , $)

即

#eqn("9.22", $ tilde(zeta)_R <= D_(min) . $)

*上下界共同说明标度关系*　我们因此证明（或论证）了标度关系

#eqn("9.23", $ D_(S C) <= tilde(zeta)_R <= D_(min) . $)

由于该标度关系表明 $R$ 的标度被两个 $L$ 的幂律夹在中间，我们也证明了电阻 $R$ 是幂律，且指数位于给定界内。注意当系统维数较高时，出现回路的概率较低，团块不太可能出现，此时

#eqn("9.24", $ D_(S C) = tilde(zeta)_R = D_(min) = D_(max) . $)

#topic[$p>p_c$ 时的电导率]
通过标度论证，我们已经确定尺寸为 $L$ 的系统中贯穿簇的电导 $G(infinity, L)$ 由指数 $tilde(zeta)_R$ 描述：

#eqn("9.25", $ G(infinity, L) prop L^(-tilde(zeta)_R) quad "当" L <= xi . $)

我们用它来求 $G(xi, xi)$——即 $p=p_c$ 时尺寸为 $L=xi$ 的系统中贯穿簇的电导——只需把 $L=xi$ 代入 (9.25)：

#eqn("9.26", $ G(xi, xi) prop xi^(-tilde(zeta)_R) . $)

把 (9.26) 代入 (9.16)，得到 $p>p_c$ 时电导率 $g$ 的行为：

#eqn("9.27", $ g = (G(xi, xi)) / (xi^(d-2)) prop xi^(-(d-2 + tilde(zeta)_R)) $)
#eqn("9.28", $ quad prop (p - p_c)^(nu(d-2 + tilde(zeta)_R)) prop (p - p_c)^mu , $)

其中引入了指数 $mu$：

#eqn("9.29", $ mu = nu(d - 2 + tilde(zeta)_R) . $)

注意到对于二维渗流，任何大于 $1/nu$ 的 $tilde(zeta)_R$ 都会导致 $mu > 1$，这正是图 9.3 中观测到的情形。因此指数 $mu$ 大于 1，与描述贯穿簇质量的指数 $beta < 1$ 显著不同。

#topic[结果能否推广?]
我们因此解释了在 $p_c$ 附近 $P(p,L)$ 与 $G(p,L)$（或 $g(p,L)$）随 $(p-p_c)$ 标度的差异。这是一个有用的洞见与结果，提供了关于随机多孔材料在刚开始出现流动时如何行为的重要信息。注意在研究渗流系统时，我们通常假设孔隙率是不相关的。对实际系统，由于形成孔隙或底层材料的物理过程，孔隙率可能存在相关性。然而，一旦我们知道如何描述像渗流系统这样的不相关系统，我们就可以用类似的理论、标度和计算方法来研究实际（可能相关）的系统的行为。

#section("9.5", [重整化计算])

理解和处理系统行为的另一种理论途径是重整化计算。这里我们将对正方形键晶格使用重整化方法，以估计指数 $tilde(zeta)_R$。

为应用重整化方法，我们计算 $2 times 2$ 胞的平均电阻 $chevron.l R chevron.r$。采用 H 胞方法，并且只考察水平方向的渗流。各种构型 $c$ 及其简并度 $g(c)$ 列于表 9.1（简并度是同一类中构型的数目）。假设单个键的电阻为 $R_0$。重整化胞的平均电阻 $chevron.l R chevron.r$ 等于重整化胞被占据的概率 $p'$ 乘以重整化胞的电阻 $R'$，即 $p' R' = chevron.l R chevron.r$。利用电阻的标度关系 $R prop L^(tilde(zeta)_R)$，可以由下式确定指数：

#eqn("9.30", $ tilde(zeta)_R = (ln R') / (ln b) , $)

其中所有数值都在 $p^*$ 处计算；我们记得该方案中 $p^* = 1/2$。重整化方案及所用数值见表 9.1，其中我们用 $p'=p^*=1/2$ 计算 $R'$。所得重整化电阻为

#eqn("9.31", $ R' = 1 / p' sum_c g(c) P(c) R(c) $)
#eqn("9.32", $ quad = 1 / p' (1/2)^5 (1 + 1 + 4 dot 5/3 + 2 dot 2 + 2 dot 3 + 4 dot 2 + 2 dot 2) $)
#eqn("9.33", $ quad ≃ 1.917 . $)

#tab("9.1", [随机电阻网络中电阻 $R$ 标度的重整化方案。$R(c)$ 给出构型 $c$ 的电阻，$g(c)$ 是简并度，即此类构型的数目。原表第二列为 H 胞构型示意图，与图 7.10(d) 中的键构型对应。], table(
  columns: (auto, auto, auto, auto),
  align: center + horizon,
  stroke: 0.5pt + luma(150),
  inset: (x: 8pt, y: 4pt),
  table.header([$c$], [$P(c)$], [$g(c)$], [$R_c$]),
  [1], [$p^5 (1-p)^0$], [1], [1],
  [2], [$p^4 (1-p)^1$], [1], [1],
  [3], [$p^4 (1-p)^1$], [4], [$5/3$],
  [4], [$p^3 (1-p)^2$], [2], [2],
  [5], [$p^3 (1-p)^2$], [2], [3],
  [6], [$p^3 (1-p)^2$], [4], [2],
  [7], [$p^2 (1-p)^3$], [2], [2],
))

因此指数 $tilde(zeta)_R$ 为

#eqn("9.34", $ tilde(zeta)_R = (ln 1.917) / (ln 2) ≃ 0.939 . $)

该值与由 (9.23) 中标度关系给出的界一致。

#section("9.6", [有限尺寸标度])

一般地，电导与电导率的关系为

#eqn("9.35", $ G(p, L) = L^(d-2) g(p, L) . $)

我们已经得到电导率的标度：

#eqn("9.36", $ g prop (p - p_c)^mu prop xi^(-mu \/ nu) , $)

其中指数 $mu$ 由 $mu = nu(d-2+tilde(zeta)_R)$ 给出。如何以这种标度行为为基础构造有限尺寸标度假设？我们通过引入有限尺寸标度函数 $f(L/xi)$ 把无限系统的行为推广到有限尺寸系统：

#eqn("9.37", $ g(xi, L) = xi^(-mu \/ nu) f(L / xi) . $)

通过考察极限情形可以求出标度函数 $f(u)$ 的行为。当 $xi -> infinity$ 时，$g(xi, L)$ 只依赖于 $L$，这意味着 $f(L/xi)$ 必须抵消 $xi^(-mu\/nu)$ 项，即 $u lt.double 1$ 时 $f(u) prop u^(-mu\/nu)$。类似地，当 $xi lt.double L$ 时，$g(xi, L)$ 只依赖于 $xi$，意味着 $f(L/xi)$ 必须是常数。因此标度函数 $f(u)$ 的形式为

#eqn("9.38", $ f(u) = cases("const." & quad "当" u gt.double 1 "，即" L -> infinity, u^(-mu \/ nu) & quad "当" u lt.double 1 "，即" xi -> infinity) . $)

#topic[有限尺寸标度的观测]
标度假设与观测如何对应？我们可以用所发展的程序测量电导率作为 $p$ 与系统尺寸 $L$ 的函数。下面的程序已针对这类测量做了修改：

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.ndimage import measurements
from matplotlib.colors import ListedColormap
Lvals = [25, 50, 100, 200, 400]
pVals = np.logspace(np.log10(0.58), np.log10(0.85), 20)
C = np.zeros((len(pVals), len(Lvals)), float)
P = np.zeros((len(pVals), len(Lvals)), float)
nSamples = 600
mu = np.zeros(len(Lvals))
for iL in range(len(Lvals)):
    L = Lvals[iL]
    for pIndex in range(len(pVals)):
        p = pVals[pIndex]
        ncount = 0
        for j in range(nSamples):
            ncount = 0
            perc = []
            while (len(perc)==0):
                ncount = ncount + 1
                if (ncount > 1000):
                    print("Couldn't make percolation cluster")
                    break
                z = np.random.rand(L, L) < p
                lw, num = measurements.label(z)
                perc_x = np.intersect1d(lw[0, :], lw[-1, :])
                perc = perc_x[np.where(perc_x > 0)]
            if len(perc) > 0:
                zz = np.asarray((lw == perc[0]))
                # zz now contains the spanning cluster
                zzz = zz.T
                # Generate bond lattice from this
                g = sitetobond(zzz)
                # Generate conductivity matrix
                Pvec, c_eff = FIND_COND(g, L, L)
                C[pIndex, iL] = C[pIndex, iL] + c_eff
        C[pIndex, iL] = C[pIndex, iL]/nSamples
for iL in range(len(Lvals)):
    L = Lvals[iL]
    plt.plot(pVals, C[:, iL], label="L="+str(L))
plt.xlabel(r"$p$")
plt.ylabel(r"$g(p,L)$")
plt.legend()
```

$L=25,50,100,200,400$ 的结果如图 9.4 所示。这里既画出原始数据 $g(p,L)$，也画出 $g(p_c, L)$ 作为 $L$ 的双对数行为，表明 $g(p_c,L)$ 确实按 $L$ 的幂律标度。

#fig("9.4", image("../figures/fig9_4.png", width: 86%), [(a) 电导率 $g(p,L)$ 作为 $p$ 的函数，$L=25, 50, 100, 200, 400$。(b) 在 $p_c$ 处电导率 $g(p_c, L)$ 按 $g prop L^(-mu\/nu)$ 标度。])

#topic[标度数据坍缩]
我们还可以通过绘制有限尺寸标度数据坍缩来检验标度假设。我们预期电导率行为为

#eqn("9.39", $ g(p, L) = L^(-mu \/ nu) tilde(f)(L / xi) , $)

引入 $xi = xi_0 (p - p_c)^(-nu)$ 后可改写为

#eqn("9.40", $ g(p, L) = L^(-mu \/ nu) tilde(f)((L^(1 \/ nu)(p - p_c))^nu) . $)

图 9.5 表明这种标度形式是有效的：以 $L^(mu\/nu) g(p,L)$ 对 $L^(1\/nu)(p-p_c)$ 作图时得到数据坍缩。

#fig("9.5", image("../figures/fig9_5.png", width: 60%), [$g(p,L)$ 的有限尺寸数据标度坍缩，显示标度假设的有效性。])

#topic[从数据估计指数 $mu$]
我们也可以用模拟结果，通过把 $g(p,L)$ 对 $(p-p_c)$ 作图并在双对数图上拟合直线来直接测量 $mu$。对递增的 $L$ 值这样做，结果见图 9.6。（注意小 $L$ 的曲线明显不是直线，理想情况下应只对近似线性部分拟合直线。这里不讨论具体拟合方法，但应在自己的研究中发展这类方法。）

#fig("9.6", image("../figures/fig9_6.png", width: 86%), [(a) 不同 $L$ 值下 $g(p,L)$ 的图。(b) 对递增系统尺寸 $L$，由双对数图上的线性拟合计算指数 $mu$ 的图。])

#topic[标度假设的启示]
我们的结论是：电导率是 $p$ 的函数，也是系统尺寸的函数；这意味着在 $p_c$ 附近无序系统的电导率并不像通常熟悉的简单材料常数。因此，要理解系统的电导率与电导行为，需要详细研究系统的标度性质。

#section("9.7", [电流的内部分布])

在渗流团簇上求解流动问题时，对骨架上的每个键 $b=(i,j)$ 得到电流 $I_b = I_(i,j)$，所有其他键中的电流恒为零。如何描述骨架上的电流分布？

对于电流流动，能量守恒写成

#eqn("9.41", $ R I^2 = sum_b r_b I_b^2 , $)

其中 $R$ 是系统总电阻，$I$ 是总电流，$r_b$ 是键 $b$ 的电阻，$I_b$ 是键 $b$ 中的电流。因此总电阻可以写成

#eqn("9.42", $ R = sum_b r_b (I_b / I)^2 = sum_b r_b i_b^2 , $)

其中引入了分数电流 $i_b = I_b/I$。也就是说，总电阻被写成了各键分数电流平方之和。

#topic[分数电流的分布]
分数电流 $i_b$ 分配给骨架上的每个键。我们可以通过统计具有分数电流 $i_b$ 的键数 $n(i_b)$ 来描述键的分数电流在不同取值下的概率分布。键的总数是骨架的质量：

#eqn("9.43", $ sum_b 1 = M_B prop L^(D_B) . $)

因此分数电流的分布为 $P(i_b) = n(i_b)/M_B$。我们用分布的矩来刻画 $P(i)$：

#eqn("9.44", $ chevron.l i^(2q) chevron.r = 1 / M_B sum_b i_b^(2q) = 1 / M_B integral i^(2q) n(i) dif i . $)

遗憾的是，这一关系一般无法简化，因为我们不知道函数 $n(i)$ 是否具有简单的标度形式。

#topic[电流分布的矩]
不过，我们可以考察分布的特定矩。已知骨架的质量以指数 $D_B$ 分形标度，这对应于分布的零阶矩。我们预期（或假设）在 $p=p_c$ 时其他矩具有标度形式

#eqn("9.45", $ sum_b i_b^(2q) prop L^(y(q)) . $)

关于矩 $q$ 的标度指数 $y(q)$，我们能说些什么？

#blist(
  [当 $q=0$ 时，求和给出
  #eqn("9.46", $ sum_b (i_b^2)^0 prop L^(y(0)) prop L^(D_B) , $)
  即 $y(0)=D_B$。],
  [当 $q -> infinity$ 时，求和中只有 $i_b=1$ 的项重要，因为其他项都将变为零。具有 $i_b=1$ 的键是单连通键：所有电流都经过这些键。因此
  #eqn("9.47", $ sum_b (i_b^2)^infinity prop L^(y(infinity)) prop M_(S C) prop L^(D_(S C)) , $)
  从而 $y(infinity)=D_(S C)$。],
  [当 $q=1$ 时，由 (9.42) 可知该和等于团簇的总电阻
  #eqn("9.48", $ sum_b (i_b^2)^1 = R prop L^(tilde(zeta)_R) , $)
  这意味着 $y(1)=tilde(zeta)_R$。]
)

#topic[多重分形分布]
分数电流的分布是多重分形分布的一个例子。该分布的高阶矩具有非平凡的标度关系

#eqn("9.49", $ M_q = chevron.l i^(2q) chevron.r = (sum_b i_b^(2q)) / M_B prop L^(y(q) - D_B) . $)

由于求和中的每一项 $(i_b)^(2q)$ 随 $q$ 单调递减，整个和也单调递减。因此我们可以像图 9.7 那样画出曲线 $y(q)$，可以看到 $y(q)$ 是 $q$ 的非平凡函数。这与单分形分布形成对比。我们已经见过单分形，例如团簇数密度。团簇数密度的各阶矩具有形式 $M_q prop xi^(x q)$，其中 $x = gamma(beta+1)\/nu$。这意味着所有矩实际上都由单一指数 $x$ 描述。我们称这类分布为单分形；而关系非线性的分布（如 $y(q)$）称为多重分形。

#fig("9.7", image("../figures/fig9_7.png", width: 48%), [刻画分数电流分布各阶矩标度的指数 $y(q)$ 作为矩的阶数 $q$ 的函数示意图。])

在实际电阻网络中，情况甚至更复杂，因为电阻率来自杂质，而杂质会扩散。因此电阻率的涨落也会包含依赖于时间的部分。这正是电路中热噪声的起源。若保持总电流 $I$ 不变，电阻率的涨落将导致电压涨落。

#section("9.8", [实际电导率])

到目前为止，我们讨论的是渗流团簇的电导率，即局部电导（或渗透率）要么为零、要么为给定常数的系统。也就是说，我们研究的局部电导 $G_(i,j)$ 满足

#eqn("9.50", $ G_b = G_(i,j) = cases(1 & quad "以概率" p, 0 & quad "以概率" 1-p) . $)

然而在实际中，我们希望处理具有某种电导分布的系统，例如良导体与不良导体的二元混合物，其电导为

#eqn("9.51", $ G_b = G_(i,j) = cases(G_2 & quad "以概率" p, G_1 & quad "以概率" 1-p) . $)

#topic[超导网络]
为了处理这个问题，先考察随机电阻网络的对偶问题——随机超导网络。假设电导为

#eqn("9.52", $ G_b = G_(i,j) = cases(infinity & quad "以概率" p, 1 & quad "以概率" 1-p) . $)

此时，当 $p$ 从下方逼近 $p_c$ 时电导预计会发散，且当 $p>p_c$ 时电导为无穷。可以证明随机超导网络的行为与随机电阻网络类似，但描述当 $p$ 逼近 $p_c$ 时电导（从而电导率）发散的指数为 $s$：

#eqn("9.53", $ G prop (p_c - p)^(-s) . $)

#topic[结合两种方法]
如何同时处理这两个问题？对任意具有有限最小电导 $G_min$ 的系统，我们总可以把较小的电导作为电导单位，并把整个系统电导的函数形式写成

#eqn("9.54", $ G(G_1, G_2, p) = (G(G_1/G_1, G_2/G_1, p)) / G_1 = G(G_2/G_1, p) . $)

我们对 $G$ 的一般行为作标度假设：

#eqn("9.55", $ G = G_2 (p - p_c)^mu f_(plus.minus)(((G_1/G_2)) / (p - p_c)^(-y)) , $)

其中指数 $y$ 尚待确定。

#blist(
  [前面研究的随机电阻网络对应于 $G_1 -> 0$、$G_2=c$。此时若假设 $f_+(0)$ 为常数，即可恢复 $p$ 接近 $p_c$ 时的标度行为。],
  [对随机超导网络，电导为 $G_2 -> infinity$、$G_1 = "const."$。因此需要构造 $f_-(u)$，使无穷大电导从前面因子中消去，即需要 $f_-(u) prop u$。把它代入 (9.55)，得到
  #eqn("9.56", $ G prop G_2 (p - p_c)^mu (G_1/G_2)/(p - p_c)^(-y) prop G_1 |p - p_c|^(mu + y) . $)
  由于已知这一极限下标度指数应为 $mu+y = -s$，因此确定了 $y$：$y = -mu - s$，其中 $mu$ 与 $s$ 分别由随机电阻网络和随机超导网络确定。]
)

#topic[有限的 $G_2$ 与 $G_1$]
当 $G_2$ 与 $G_1$ 都有限时，$p -> p_c$ 时电导 $G$ 应趋于一个常数值。然而 $p -> p_c$ 对应于函数 $f_(plus.minus)(x)$ 的自变量 $x -> +infinity$。要确保总电导有限，唯一办法是要求两个关于 $(p-p_c)$ 的依赖恰好抵消。为此选择

#eqn("9.57", $ f_(plus.minus)(x) prop x^(mu \/ (mu + s)) . $)

代入 (9.55) 得到

#eqn("9.58", $ G = G_2 |p - p_c|^mu (( (G_1/G_2) / |p - p_c|^(mu + s)))^(mu \/ (mu + s)) , $)

化简后得到

#eqn("9.59", $ G = G_2 (G_1 / G_2)^(mu \/ (mu + s)) . $)

该表达式还可进一步化简为

#eqn("9.60", $ G(p = p_c) = G_2^(s \/ (mu + s)) G_1^(mu \/ (mu + s)) . $)

在二维中，$mu = s ≃ 1.3$，关系变为

#eqn("9.61", $ G prop (G_1 G_2)^(1\/2) . $)

#heading(level: 2, outlined: false, bookmarked: false)[习题]

#exercise("9.1", [骨架密度], [
  贯穿簇的骨架是从团簇一侧走到相对侧的所有自避路径的并集。骨架对应于对贯穿簇的流动传导率有贡献的格点，其余格点则是悬空端。
  我们称骨架的质量为 $M_B$，骨架密度为 $P_B = M_B/L^d$，其中 $L$ 是系统尺寸，$d$ 是渗流系统的维数。这里研究二维格点渗流。
  #parts(
    ([（a）], [论证当 $p -> p_c^+$ 时 $P_B(p)$ 的函数形式为 $P_B(p) = P_0 (p - p_c)^x$，并求出指数 $x$ 的表达式。可以假设骨架的分形维数 $D_B$ 已知。]),
    ([（b）], [假设当 $p -> p_c^+$ 且 $xi lt.double L$ 时 $P_B(p)$ 的函数形式为 $P_B(p) = P_0 (p - p_c)^x$。通过数值实验确定指数 $x$。必要时可用 $nu = 4/3$。]),
  )
])

#exercise("9.2", [分形上的流动], [
  使用正文中的示例程序研究渗流系统中的流体流动。
  #parts(
    ([（a）], [运行正文提供的示例程序，可视化贯穿簇上的电流。]),
    ([（b）], [修改程序，找出贯穿簇的骨架与悬空端。]),
    ([（c）], [用程序找出贯穿簇中的单连通键。]),
  )
])

#exercise("9.3", [电导率], [
  #parts(
    ([（a）], [求电导率作为 $p-p_c$ 的函数，通过直接测量确定指数 $tilde(zeta)_R$。]),
    ([（b）], [求 $p=p_c$ 处电导率作为系统尺寸 $L$ 的函数。]),
  )
])

#exercise("9.4", [电流分布], [
  使用正文中的示例程序，求 $p=p_c$、$p=0.585$ 以及 $p=0.60$ 时贯穿簇上每个键 $b$ 中的电流 $I_b$。
  #parts(
    ([（a）], [求通过系统的总电流 $I$。]),
  )
  下面研究归一化电流 $i_b = I_b/I$。
  #parts(
    ([（b）], [求归一化电流的分布 $P(i)$。]),
    ([（c）], [测量分布的矩。]),
  )
])

#exercise("9.5", [二元多孔介质], [
  改写正文中的程序以研究电导的二元分布：对每个格点，电导以概率 $p$ 为 1，以概率 $1-p$ 为 $g_0 < 1$。
  #parts(
    ([（a）], [可视化 $g_0 = 0.1$ 时的电流分布。]),
    ([（b）], [求 $sigma_0 = 0.1$、$0.01$ 和 $0.001$ 时的电导率 $g(p)$。]),
    ([（c）], [画出 $sigma(p_c)$ 作为 $sigma_0$ 的函数。]),
    ([（d）], [（进阶）能否找到一种重新标度电导率的方法，使数据坍缩?]),
  )
])
