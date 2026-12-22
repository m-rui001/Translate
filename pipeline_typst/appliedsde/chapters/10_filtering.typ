#import "../template.typ": *
#import "../figures.typ" as figures
#chap("10", "滤波与平滑理论")

本章考虑如下问题的解。假设有一对过程 $(bold(x)(t), bold(y)(t))$，其中 $bold(y)(t)$ 可观测而 $bold(x)(t)$ 隐藏。问题在于：给定在某时间区间内观测到的 $bold(y)(t)$，我们能在统计意义上对隐藏过程 $bold(x)(t)$ 说些什么？这是一个经典问题，已从不同视角得到透彻处理，例如 Stratonovich（1968）、Jazwinski（1970）、Maybeck（1979，1982a）、Särkkä（2006，2013）以及 Crisan 和 Rozovskiĭ（2011）的著作。

处理该问题最富成果的统计方法是所谓概率方法或贝叶斯方法，上述文献均采用此方法，本书也遵循之。统计意义上的主要问题是给定观测过程 $bold(y)(t)$ 时隐藏过程 $bold(x)(t)$ 的条件概率分布。该分布包含在给定模型与观测下关于过程所能知道的全部统计信息。重要的是要理解：从建模角度看，随机性并不“存在”，它仅仅被用来表示不确定性。

虽然本书语境下最自然的是把 $bold(x)(t)$ 与 $bold(y)(t)$ 都建模为定义为 SDE 解的连续时间过程，但现实世界未必如此。现实中过程 $bold(x)(t)$ 确实常常是连续时间过程，但观测并非如此；由于采样过程，我们只能看到样本 $bold(y)_k$，它们与隐藏过程的离散时间样本 $bold(x)(t_k)$ 相联系。时间点 $t_1, t_2, dots.c$ 有时等间隔，即有时 $Delta t_k = t_(k+1) - t_k$ 为常数；但在多传感器应用中，由于传感器异步，往往并非如此。这种异步情形正是基于 SDE 的模型最具优势之处：可在任意时间点求值，从而构造任意离散化与采样方案，而不改变底层的连续时间（SDE）模型。这一性质有时称为“离散化不变性”，在多传感器系统中极其有用。

== SDE 上的统计推断

现在假设有一个物理系统，其动力学由微分方程
#eqn("10.1", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t) $)
支配。我们通过向系统加入噪声过程 $bold(w)(t)$ 来建模物理系统中的不确定性，得到白噪声驱动的微分方程
#eqn("10.2", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t) + bold(L)(bold(x), t) bold(w)(t), $)
根据前面章节所学，现在更恰当地把它重新解释为伊藤随机微分方程
#eqn("10.3", $ dif bold(x)(t) = bold(f)(bold(x)(t), t) dif t + bold(L)(bold(x), t) dif bold(beta)(t). $)
对于测量，可把理想测量建模为状态的函数
#eqn("10.4", $ bold(y)(t) = bold(h)(bold(x)(t), t), $)
其中 $bold(h)(⋅, ⋅)$ 建模我们拥有的传感器。若直接测量状态，则 $bold(h)$ 为恒等函数；但例如在距离测量情形，该函数可以是状态 $bold(x)(t)$ 中位置坐标的非线性函数。为考虑传感器测量的不确定性与不准确性，可假设它们受某些白噪声 $bold(epsilon)(t)$ 污染：
#eqn("10.5", $ bold(y)(t) = bold(h)(bold(x)(t), t) + bold(epsilon)(t). $)
为把它解释为 SDE，需定义过程 $bold(z)(t)$ 使形式上 $bold(y)(t) = dif bold(z)(t)\/dif t$，从而可把测量模型写成随机微分方程
#eqn("10.6", $ dif bold(z)(t) = bold(h)(bold(x)(t), t) dif t + dif bold(eta)(t), $)
其中 $bold(epsilon)(t) = dif bold(eta)(t)\/dif t$。所得模型称为连续时间状态空间模型，定义如下。

#defblock("定义 10.1", [（连续时间状态空间模型）连续时间状态空间模型是如下形式的模型：
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), quad dif bold(z) = bold(h)(bold(x), t) dif t + dif bold(eta),$]
其中第一式是动态模型，第二式是测量模型。式中 $bold(x)(t) in RR^n$ 是状态过程，$bold(z)(t) in RR^m$ 是（积分）测量过程，$bold(f)$ 是漂移函数，$bold(h)$ 是测量模型函数，$bold(L)(bold(x), t)$ 是扩散矩阵，$bold(beta)(t) in RR^s$ 与 $bold(eta)(t) in RR^m$ 是独立布朗运动，扩散矩阵分别为 $bold(Q)$ 与 $bold(R)$。])

该模型也可解释为白噪声驱动模型
#eqn("10.8", $ (dif bold(x))/(dif t) = bold(f)(bold(x), t) + bold(L)(bold(x), t) bold(w), quad bold(y) = bold(h)(bold(x), t) + bold(epsilon), $)
其中形式上有 $bold(w)(t) = dif bold(beta)(t)\/dif t$、$bold(y)(t) = dif bold(z)(t)\/dif t$、$bold(epsilon)(t) = dif bold(eta)(t)\/dif t$。

如前所述，现实中我们常常在离散时刻而不是像前述模型那样连续地获得测量。此时可把测量建模为
#eqn("10.9", $ bold(y)_k = bold(h)_k (bold(x)(t_k)) + bold(r)_k, $)
其中 $t_k in {t_1, t_2, dots.c}$ 是某测量时刻序列，$bold(r)_k$ 是独立高斯噪声序列 $cal(N)(bold(0), bold(R)_k)$。这是实际应用中最重要的一类模型。

然而该模型本质上表示
#eqn("10.10", $ p(bold(y)_k | bold(x)(t_k)) = cal(N)(bold(y)_k | bold(h)_k (bold(x)(t_k)), bold(R)_k), $)
其局限是假定噪声为高斯。通过让测量模型具有更一般形式
#eqn("10.11", $ bold(y)_k tilde p(bold(y)_k | bold(x)(t_k)), $)
即可摆脱该限制，即通过定义测量的条件分布 $p(bold(y)_k | bold(x)(t_k))$ 来构造测量模型。该分布也可以是非高斯的。所得模型即连续–离散状态空间模型。

#figc("10.1", [例 10.3 中汽车的 (a) 动态模型与 (b) 测量模型示意。在动态模型中，未知力 $w_1 (t)$ 与 $w_2 (t)$ 建模为白噪声过程；测量 $(y_1, y_2)$ 建模为受噪声污染的位置观测。], figures.fig101)

#defblock("定义 10.2", [（连续–离散状态空间模型）一般的连续–离散状态空间模型可表述为
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), quad bold(y)_k tilde p(bold(y)_k | bold(x)(t_k)),$]
其中 $bold(x)(t) in RR^n$ 是状态，$bold(y)_k in RR^m$ 是时刻 $t_k$ 获得的测量。$bold(f)$ 是漂移函数，$bold(L)$ 是扩散矩阵，$bold(beta)(t) in RR^s$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。此外，$p(bold(y)_k | bold(x)(t_k))$ 是测量模型，定义给定状态 $bold(x)(t_k)$ 时测量 $bold(y)_k$ 的分布（或似然）。假设测量在给定状态下条件独立。])

实践中，我们常把测量模型 $p(bold(y)_k | bold(x)(t_k))$ 构造为受噪声污染的测量
#eqn("10.13", $ bold(y)_k = bold(h)_k (bold(x)(t_k)) + bold(r)_k, $)
其中 $bold(r)_k tilde cal(N)(bold(0), bold(R)_k)$ 是高斯测量噪声。这意味测量模型为
#eqn("10.14", $ p(bold(y)_k | bold(x)(t_k)) = cal(N)(bold(y)_k | bold(h)_k (bold(x)(t_k)), bold(R)_k). $)
例 10.3 描述了一个典型的统计推断问题。

#example("10.3", "汽车跟踪模型", [
回忆例 3.4 中通过白噪声力牛顿定律建模汽车动力学：
#eqx[$(dif^2 x_1)/(dif t^2) = w_1 (t) quad "与" quad (dif^2 x_2)/(dif t^2) = w_2 (t)$]
（见图 10.1(a)），由此得到如下形式的 SDE 模型（白噪声解释下）：
#eqx[$(dif bold(x))/(dif t) = bold(F) bold(x) + bold(L) bold(w).$]
现在假设用雷达获得汽车位置的含噪测量 $(y_1, y_2)$，可建模为
#eqx[$y_1 (t) = x_1 (t) + epsilon_1 (t), quad y_2 (t) = x_2 (t) + epsilon_2 (t),$]
其中 $epsilon_1 (t)$、$epsilon_2 (t)$ 是白噪声过程（见图 10.1(b)）。测量模型可写为
#eqn("10.15", $ bold(y)(t) = bold(H) bold(x)(t) + bold(epsilon)(t), quad bold(H) = mat(1, 0, 0, 0; 0, 1, 0, 0), $)
其中 $bold(epsilon) = (epsilon_1, epsilon_2)^T$。若把动态模型与测量模型都解释为恰当的 SDE，则所得模型可写为
#eqn("10.16", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), quad dif bold(z) = bold(H) bold(x) dif t + dif bold(eta), $)
其中形式上有 $bold(y) = dif bold(z)\/dif t$、$bold(epsilon) = dif bold(eta)\/dif t$。

相应连续–离散模型通过假设测量
#eqn("10.17", $ y_(1,k) = x_1 (t_k) + r_(1,k), quad y_(2,k) = x_2 (t_k) + r_(2,k), $)
得到，其中 $bold(r)_k = (r_(1,k), r_(2,k)) tilde cal(N)(bold(0), bold(R)_k)$。所得模型为
#eqn("10.18", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), quad bold(y)_k = bold(H) bold(x)(t_k) + bold(r)_k. $)
式 (10.16) 与 (10.18) 中的模型是状态空间模型的典型例子，我们关心的是从含噪测量 $bold(z)(t)$ 或 $bold(y)_k$ 推断状态（汽车的位置与速度）。统计上，这对应计算给定测量时状态 $bold(x)(t)$ 的条件分布或后验分布。给定条件分布后，可计算状态的条件均值（也是其最小均方估计）以及协方差（度量估计精度）。
])

现在考虑该模型上不同类型的统计估计问题（离散时间类比见 Särkkä，2013）：
- *批估计问题*：从测量 $Z_(t_T) = {bold(z)(tau) | 0 <= tau <= t_T}$ 或连续–离散情形下的 $bold(y)_(1:T) = {bold(y)_1, bold(y)_2, dots.c, bold(y)_T}$ 重建整个状态轨迹 $X_(t_T) = {bold(x)(tau) | 0 <= tau <= t_T}$。解涉及计算后验分布 $p(X_(t_T) | Z_(t_T))$ 或 $p(X_(t_T) | bold(y)_(1:T))$，一般难以处理。因此方便的做法是考虑接下来的滤波与平滑问题。在汽车例子中，批估计对应于给定所有测量确定整个状态轨迹的联合条件分布。
- *滤波问题*：给定截至目前获得的测量历史，确定时刻 $t$ 的状态 $bold(x)(t)$，即连续时间下 $Z_t = {bold(z)(tau) | 0 <= tau <= t}$，或连续–离散时间下满足 $t_k <= t$ 的 $bold(y)_(1:k)$。相应后验分布称为滤波分布 $p(bold(x)(t) | Z_t)$ 或 $p(bold(x)(t) | bold(y)_(1:k))$。严格地说，当 $t > t_k$ 时后者是预测分布，但我们常也简称为滤波分布。在上述汽车例子中，这对应于给定截至目前获得的测量历史确定汽车位置与速度的条件分布。这类估计在各类目标跟踪应用中很有用，其中我们关心在已有测量（不看向未来）下系统的当前状态。
- *平滑问题*：给定测量历史 $Z_(t_T) = {bold(z)(tau) | 0 <= tau <= t_T}$ 或连续–离散时间下的 $bold(y)_(1:T)$，确定每个 $tau in [0, t_T]$ 的状态 $bold(x)(tau)$。要计算的后验分布为所有 $tau in [0, t_T]$ 的 $p(bold(x)(tau) | Z_(t_T))$ 或 $p(bold(x)(tau) | bold(y)_(1:T))$。与批估计的区别在于对每个 $tau$ 分别计算分布，而不试图重建所有时刻的联合分布。在汽车跟踪例子中，这对应于在测量区间内每个时刻确定状态历史的条件分布。这类平滑解可通过同时利用“来自未来”的信息来改善跟踪问题的状态估计。

== 批轨迹估计

现在简要考察批估计问题，看看它为何计算上不便。最容易从定义 10.2 的连续–离散问题开始。若把式 (10.12) 中 SDE 的转移密度记为 $p(bold(x)(t_(k+1)) | bold(x)(t_k))$，则可在测量时刻 $t_1, t_2, dots.c, t_T$ 及初始状态 $t_0$ 构造状态分布：
#eqn("10.19", $ p(bold(x)(t_0), dots.c, bold(x)(t_T)) = p(bold(x)_0) product_(k=0)^(T-1) p(bold(x)(t_(k+1)) | bold(x)(t_k)). $)
类似地可以构造过程的其他有限维分布，不过为记号简单仍沿用测量时刻。由于测量的条件独立性，可写出
#eqn("10.20", $ p(bold(y)_1, dots.c, bold(y)_T | bold(x)(t_0), dots.c, bold(x)(t_T)) = product_(k=1)^T p(bold(y)_k | bold(x)(t_k)). $)
原则上，对给定 $T$，可简单由贝叶斯法则计算状态的后验分布：
#eqn("10.21", $ p(bold(x)(t_0), dots.c, bold(x)(t_T) | bold(y)_1, dots.c, bold(y)_T) &= (p(bold(y)_1, dots.c, bold(y)_T | bold(x)(t_0), dots.c, bold(x)(t_T)) p(bold(x)(t_0), dots.c, bold(x)(t_T)))/(p(bold(y)_1, dots.c, bold(y)_T)) \
&prop p(bold(y)_1, dots.c, bold(y)_T | bold(x)(t_0), dots.c, bold(x)(t_T)) p(bold(x)(t_0), dots.c, bold(x)(t_T)). $)
该问题现在等价于离散时间批状态估计问题，其缺点在 Särkkä（2013）中已有讨论。该表述的挑战是计算复杂度至少随测量数量立方增长，另一个问题是无法在不重新计算整个状态后验分布的情况下把更多测量纳入后验分布。

因此即使在有限时间点数（如前述离散时间表述）的情形，显式批估计问题也很快变得计算繁重甚至难以处理。在当前情形问题更糟——我们要估计整个状态轨迹 $X_(t_T)$，而不只是其某些有限维分布。

批表述的另一个问题是联合分布 $p(X_(t_T))$ 的定义不像有限维情形那样简单。联合分布实际上是类似于第 7.2 节讨论的维纳测度的测度。原则上，只要让时间点任意，式 (10.19) 确实定义了该测度，但这一定义在计算上帮助不大。

不过，利用 Onsager–Machlup 泛函（Ikeda 和 Watanabe，1981；Dutra 等，2014）可计算整个状态轨迹的最大后验（MAP）估计，其形式为
#eqn("10.22", $ J[phi] = 1/2 integral_0^T [(dif phi)/(dif t) - bold(f)(phi, t)]^T bold(W)^(-1) [(dif phi)/(dif t) - bold(f)(phi, t)] + nabla ⋅ bold(f)(phi, t) dif t, $)
其中 $bold(W) = bold(L) bold(Q) bold(L)^T$ 假设可逆且与状态、时间无关。该泛函可推广到不可逆及时变情形，但这里为记号方便使用受限版本。

该泛函的解释是：它是关于 $phi$ 的 $epsilon$-管概率对数在 $epsilon -> 0$ 时的极限。即若定义
#eqn("10.23", $ B_epsilon (phi) = {bold(x) | sup_(t in [0, T]) norm(bold(x)(t) - phi(t)) <= epsilon}, $)
则
#eqn("10.24", $ lim_(epsilon arrow.r #0) (P(B_epsilon (phi)))/(P(B_epsilon (phi'))) = (exp(J[phi]) p(phi(0)))/(exp(J[phi']) p(phi'(0))), $)
其中 $p(phi(0))$ 表示 $p(bold(x)(0))$ 在 $bold(x)(0) = phi(0)$ 处的取值。事实证明（Dutra 等，2014），可把测量模型与泛函结合，按算法 10.4 计算连续–离散模型的 MAP 路径。

#algo("10.4", "连续–离散 MAP 路径估计", [
连续–离散 MAP 路径可通过最大化如下泛函计算：
#eqx[$H[phi] = J[phi] + log p(phi(0)) + sum_(k=1)^K log p(bold(y)_k | phi(t_k)) = -1/2 integral_0^T [(dif phi)/(dif t) - bold(f)(phi, t)]^T bold(W)^(-1) [(dif phi)/(dif t) - bold(f)(phi, t)] + nabla ⋅ bold(f)(phi, t) dif t + log p(phi(0)) + sum_(k=1)^K log p(bold(y)_k | phi(t_k)).$]
])

Onsager–Machlup 泛函与负能量泛函也密切相关，后者为
#eqn("10.26", $ J_e [phi] = 1/2 integral_0^T [(dif phi)/(dif t) - bold(f)(phi, t)]^T bold(W)^(-1) [(dif phi)/(dif t) - bold(f)(phi, t)] dif t. $)
因此差别在于缺少散度项 $nabla ⋅ bold(f)(phi, t)$。在经典状态估计文献（Jazwinski，1970）中，这似乎更常见，尽管它对应噪声的 MAP 估计而非路径的 MAP 估计（Dutra 等，2014）。最小能量路径确实可通过把前面算法中的 $J[phi]$ 替换为 $J_e[phi]$ 求得。

连续时间测量模型版本的 MAP 路径估计器已在例如 Aihara 和 Bagchi（1999）及 Zeitouni（1989）中讨论。连续时间最小能量泛函与概率密度泛函在 Jazwinski（1970）中讨论。不过，连续时间 MAP 估计的形式似乎为算法 10.5 所示。

#algo("10.5", "连续时间 MAP 路径估计", [
连续时间 MAP 路径可通过最大化如下泛函计算：
#eqx[$H[phi] = J[phi] - 1/2 integral_0^T bold(h)^T (phi(t), t) bold(R)^(-1) bold(h)(phi(t), t) dif t + integral_0^T bold(h)^T (phi(t), t) bold(R)^(-1) dif bold(z) = -1/2 integral_0^T [(dif phi)/(dif t) - bold(f)(phi, t)]^T bold(W)^(-1) [(dif phi)/(dif t) - bold(f)(phi, t)] + nabla ⋅ bold(f)(phi, t) dif t - 1/2 integral_0^T bold(h)^T bold(R)^(-1) bold(h) dif t + integral_0^T bold(h)^T bold(R)^(-1) dif bold(z).$]
])

== Kushner–Stratonovich 与 Zakai 方程

本节给出经典的连续时间滤波方程，它们提供滤波问题的形式（贝叶斯）解。回忆第 5.3 节结论：FPK 方程 (5.11) 可紧凑地写为
#eqn("10.28", $ (partial p)/(partial t) = cal(A)^* p, $)
其中 $cal(A)^*$ 是式 (5.36) 定义的算子。

计算 $p(bold(x)(t) | Z_t)$ 的连续时间最优滤波方程称为 Kushner–Stratonovich（KS）方程（Kushner，1964；Bucy，1965），可由所谓贝叶斯滤波方程的连续时间极限导出（参见例如 Särkkä，2013）。该方程的 Stratonovich 微积分版本早在 20 世纪 50 年代末就由 Stratonovich 研究过（参见 Stratonovich，1968）。

#algo("10.6", "Kushner–Stratonovich 方程", [
滤波密度 $p(bold(x), t | Z_t) approx p(bold(x)(t) | Z_t)$ 所满足的随机偏微分方程为
#eqx[$dif p(bold(x), t | Z_t) = cal(A)^* p(bold(x), t | Z_t) dif t + (bold(h)(bold(x), t) - E[bold(h)(bold(x), t) | Z_t])^T bold(R)^(-1) (dif bold(z) - E[bold(h)(bold(x), t) | Z_t] dif t) p(bold(x), t | Z_t),$]
其中 $dif p(bold(x), t | Z_t) = p(bold(x), t + dif t | Z_(t + dif t)) - p(bold(x), t | Z_t)$，且
#eqx[$E[bold(h)(bold(x), t) | Z_t] = integral bold(h)(bold(x), t) p(bold(x), t | Z_t) dif bold(x).$]
])

该方程只是形式上的，因为直接使用它相当困难。不过可以从中推导矩方程以及构造解的近似。方程之所以困难，在于它是随机偏微分方程——回忆算子 $cal(A)^*$ 含偏导数；此外方程是非线性的，展开期望积分即可看出（它们是对 $p(bold(x), t | Z_t)$ 的积分）。随机性由观测过程 $bold(z)(t)$ 产生。

通过推导未归一化滤波分布的方程而非归一化分布，可消除 KS 方程中的非线性。这引出所谓 Zakai 方程（Zakai，1969）。

#algo("10.7", "Zakai 方程", [
设 $q(bold(x), t | Z_t) approx q(bold(x)(t) | Z_t)$ 是 Zakai 随机偏微分方程
#eqx[$dif q(bold(x), t | Z_t) = cal(A)^* q(bold(x), t | Z_t) dif t + bold(h)^T (bold(x), t) bold(R)^(-1) dif bold(z) q(bold(x), t | Z_t)$]
的解，其中 $dif q(bold(x), t | Z_t) = q(bold(x), t + dif t | Z_(t + dif t)) - q(bold(x), t | Z_t)$，$cal(A)^*$ 是式 (5.36) 定义的 FPK 算子。则有
#eqx[$p(bold(x)(t) | Z_t) = (q(bold(x)(t) | Z_t))/(integral q(bold(x)(t) | Z_t) dif bold(x)(t)).$]
])

KS 与 Zakai 方程的闭式解只能在个别特殊情形找到。第 10.4 节考虑线性滤波问题的解，称为 Kalman–Bucy 滤波器。不过也有一些非高斯闭式解，下例给出其中之一。

#example("10.8", "Beneš 滤波器", [
Beneš 滤波器（Beneš，1981）是如下模型的 Kushner–Stratonovich 与 Zakai 方程的精确解：
#eqn("10.33", $ dif x = tanh(x) dif t + dif beta, $)
#eqn("10.34", $ dif z = x dif t + dif eta, $)
其中 $beta(t)$ 与 $eta(t)$ 是标准布朗运动，$x(0) = 0$，$z(0) = 0$。后验分布的充分统计量 $(mu(t), P(t))$ 的方程为
#eqn("10.35", $ dif mu(t) = P(t) dif z - P(t) mu(t) dif t, quad (dif P(t))/(dif t) = 1 - P^2 (t), $)
初始条件 $mu(0) = 0$、$P(0) = 0$。后验分布则具有形式
#eqn("10.36", $ p(x(t) | Z_t) prop cosh(x(t)) exp(-((x(t) - mu(t))^2)/(2 P(t))). $)
])

== 线性与扩展 Kalman–Bucy 滤波

例 10.3 的汽车模型实际上是一个线性高斯滤波问题，即函数 $bold(f)$ 与 $bold(h)$ 关于 $bold(x)$ 线性的问题。此时滤波解是高斯的，可闭式求解滤波方程。所有连续时间线性高斯问题的一般滤波解也可闭式求得，如下给出。

Kalman–Bucy 滤波器（Kalman 和 Bucy，1961）是连续时间线性高斯滤波问题
#eqn("10.37", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(L)(t) dif bold(beta), quad dif bold(z) = bold(H)(t) bold(x) dif t + dif bold(eta), $)
的精确解，其中 $bold(x)(t) in RR^n$ 是状态过程，$bold(z)(t) in RR^m$ 是（积分）测量过程，$bold(F)(t)$ 是动态模型矩阵，$bold(H)(t)$ 是测量模型矩阵，$bold(L)(t)$ 是任意时变矩阵（与 $bold(x)(t)$、$bold(y)(t)$ 无关），$bold(beta)(t) in RR^s$ 与 $bold(eta)(t) in RR^m$ 是独立布朗运动，扩散矩阵分别为 $bold(Q)$、$bold(R)$。解如下。

#algo("10.9", "Kalman–Bucy 滤波器", [
计算系统 (10.37) 的后验分布 $p(bold(x)(t) | Z_t) = cal(N)(bold(x)(t) | bold(m)(t), bold(P)(t))$ 的贝叶斯滤波器为
#eqx[$bold(K) = bold(P) bold(H)^T (t) bold(R)^(-1), quad dif bold(m) = bold(F)(t) bold(m) dif t + bold(K)[dif bold(z) - bold(H)(t) bold(m) dif t],$]
#eqx[$(dif bold(P))/(dif t) = bold(F)(t) bold(P) + bold(P) bold(F)^T (t) + bold(L)(t) bold(Q) bold(L)^T (t) - bold(K) bold(R) bold(K)^T.$]
])

#example("10.10", "Ornstein–Uhlenbeck 模型的 Kalman–Bucy 滤波器", [
考虑连续时间状态估计问题：
#eqn("10.39", $ dif x = -lambda x dif t + sigma dif beta, quad dif z = x dif t + dif eta, $)
其中 $lambda > 0$，$beta(t)$ 与 $eta(t)$ 是独立布朗运动，扩散系数分别为 $q > 0$ 与 $r > 0$。该模型对应 Ornstein–Uhlenbeck 过程，其测量受高斯噪声污染。计算均值 $m(t)$ 与方差 $P(t)$ 使 $p(x(t) | Z_t) = cal(N)(x(t) | m(t), P(t))$ 的 Kalman–Bucy 滤波器为
#eqn("10.40", $ dif m = -lambda m dif t + P/r (dif z - m dif t), quad (dif P)/(dif t) = -2 lambda P + sigma^2 q - (P^2)/r. $)
])

Kalman–Bucy 滤波器也为近似（难以处理的）非线性滤波问题的解提供了有用基础。存在各种近似方法处理非线性模型，例如基于蒙特卡洛近似、过程与密度的级数展开、高斯（过程）近似等（参见例如 Crisan 和 Rozovskiĭ，2011）。不过最常见的做法是使用第 9 章开头概述的高斯近似，把非线性滤波问题转化为近似 Kalman–Bucy 滤波问题。经典滤波理论很大程度上基于这一思想，典型做法是使用漂移函数的泰勒级数展开（Jazwinski，1970）。高斯 sigma 点型近似在此语境中的使用已在 Särkkä（2007）及 Särkkä 和 Sarmavuori（2013）中研究。本节只概述基于高斯近似的近似滤波；其他方法参见 Crisan 和 Rozovskiĭ（2011）。

扩展 Kalman–Bucy 滤波器（参见例如 Gelb，1974）也许是把 Kalman–Bucy 滤波器推广到形式 (10.7) 非线性模型最常见、最简单的扩展。它可通过对函数 $bold(f)$ 与 $bold(h)$ 在当前均值估计附近作一阶泰勒展开导出。

#algo("10.11", "扩展 Kalman–Bucy 滤波器", [
扩展 Kalman–Bucy 滤波器（EKBF）的方程为
#eqx[$bold(K) = bold(P) bold(H)_x^T (bold(m), t) bold(R)^(-1), quad dif bold(m) = bold(f)(bold(m), t) dif t + bold(K)[dif bold(z) - bold(h)(bold(m), t) dif t],$]
#eqx[$(dif bold(P))/(dif t) = bold(F)_x (bold(m), t) bold(P) + bold(P) bold(F)_x^T (bold(m), t) + bold(L)(bold(m), t) bold(Q) bold(L)^T (bold(m), t) - bold(K) bold(R) bold(K)^T,$]
其中 $bold(F)_x$ 是 $bold(f)$ 的雅可比矩阵，元素 $[bold(F)_x]_(i j) = partial f_i \/ partial x_j$，$bold(H)_x$ 是 $bold(h)$ 的雅可比矩阵，元素 $[bold(H)_x]_(i j) = partial h_i \/ partial x_j$。
])

#example("10.12", "扩展 Kalman–Bucy 滤波器", [
例 10.8 中 Beneš 滤波问题的扩展 Kalman–Bucy 滤波器为
#eqn("10.42", $ dif m = tanh(m) dif t + P(dif z - m dif t), quad (dif P)/(dif t) = 2(1 - tanh^2 (m)) P + 1 - P^2. $)
])

现在容易看出，算法 10.11 实际上采用了算法 9.4 的线性化近似。退一步，现在可用算法 9.1 表述非线性滤波问题的如下一般高斯近似（参见例如 Särkkä 和 Sarmavuori，2013）。

#algo("10.13", "连续时间高斯假定密度滤波器", [
连续时间高斯假定密度滤波器的方程为
#eqx[$bold(K) = E_N [(bold(x) - bold(m)) bold(h)^T (bold(x)(t), t)] bold(R)^(-1),$]
#eqx[$dif bold(m) = E_N [bold(f)(bold(x), t)] dif t + bold(K)(dif bold(z) - E_N [bold(h)(bold(x), t)] dif t),$]
#eqx[$(dif bold(P))/(dif t) = E_N [(bold(x) - bold(m)) bold(f)^T (bold(x), t)] + E_N [bold(f)(bold(x), t)(bold(x) - bold(m))^T] + E_N [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)] - bold(K) bold(R) bold(K)^T,$]
其中期望关于 $bold(x)(t) tilde cal(N)(bold(m)(t), bold(P)(t))$ 取。
])

现在可类似算法 9.5，把前述高斯期望替换为 sigma 点近似，从而生成连续时间滤波问题的各种 sigma 点近似。由式 (10.45) 近似所得的一般形式在算法 10.14 中描述。

#algo("10.14", "连续时间 sigma 点滤波器", [
一般连续时间 sigma 点滤波器的方程为
#eqx[$bold(K) = sum_i W^((i)) sqrt(bold(P)) bold(xi)_i bold(h)^T (bold(m) + sqrt(bold(P)) bold(xi)_i, t) bold(R)^(-1),$]
#eqx[$dif bold(m) = sum_i W^((i)) bold(f)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) dif t + bold(K)(dif bold(z) - sum_i W^((i)) bold(h)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) dif t),$]
#eqx[$(dif bold(P))/(dif t) = sum_i W^((i)) bold(f)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) bold(xi)_i^T sqrt(bold(P))^T + sum_i W^((i)) sqrt(bold(P)) bold(xi)_i bold(f)^T (bold(m) + sqrt(bold(P)) bold(xi)_i, t) + sum_i W^((i)) bold(L)(bold(m) + sqrt(bold(P)) bold(xi)_i, t) bold(Q) bold(L)^T (bold(m) + sqrt(bold(P)) bold(xi)_i, t) - bold(K) bold(R) bold(K)^T.$]
])

sigma 点 $bold(xi)_i$ 与权重 $W^((i))$ 的选取详见第 9.1 节。例如，选取无迹变换的 sigma 点与权重即得无迹 Kalman–Bucy 滤波器（Särkkä，2007）。

== 连续–离散贝叶斯滤波方程

在涉及数字计算机与计算机控制传感器的应用中，测量通常不在连续时间获得，而只能在离散时刻获得底层过程的样本。对这类模型，问题的连续–离散表述更合适。一般连续–离散滤波问题已在定义 10.2 中表述。

滤波问题现在是确定分布
#eqn("10.49", $ p(bold(x)(t_k) | bold(y)_(1:k)), $)
即给定截至目前获得的测量时，测量时刻 $t_k$ 状态的后验分布。更一般地，我们可能关心确定概率密度
#eqn("10.50", $ p(bold(x)(t) | bold(y)_(1:k)), quad t in [t_k, t_(k+1)), $)
它们也给出上一次与下一次测量之间状态的分布。虽然这些分布常称为预测分布（例如 Särkkä，2013），如本章前面所述，为与连续时间情形术语一致，我们也常称其为滤波分布。

处理连续–离散时间滤波问题的一种概念上简单的方法，是从 FPK 前向偏微分方程求解转移密度 $p(bold(x)(t_(k+1)) | bold(x)(t_k))$（见第 5.4 节定理 5.10）。滤波问题于是成为
#eqn("10.51", $ bold(x)(t_(k+1)) tilde p(bold(x)(t_(k+1)) | bold(x)(t_k)), quad bold(y)_k tilde p(bold(y)_k | bold(x)(t_k)), $)
这是一个标准的离散时间滤波问题（Särkkä，2013）——只需引入记号 $bold(x)_k = bold(x)(t_k)$。

现在可从先验分布 $p(bold(x)(t_0))$ 出发，用如下贝叶斯滤波递推计算时刻 $t_1, t_2, dots.c$ 的滤波分布（见 Särkkä，2013）。

#algo("10.15", "贝叶斯滤波器", [
贝叶斯滤波递推从先验分布 $p(bold(x)(t_0))$ 出发。然后对每个 $k = 1, 2, dots.c$：
+ *预测步*：给定动态模型，时刻 $t_k$ 状态 $bold(x)(t_k)$ 的预测分布可由 Chapman–Kolmogorov 方程计算：
  #eqx[$p(bold(x)(t_k) | bold(y)_(1:k-1)) = integral p(bold(x)(t_k) | bold(x)(t_(k-1))) p(bold(x)(t_(k-1)) | bold(y)_(1:k-1)) dif bold(x)(t_(k-1)).$]
+ *更新步*：给定时刻 $t_k$ 的测量 $bold(y)_k$，状态 $bold(x)(t_k)$ 的后验分布可由贝叶斯法则计算：
  #eqx[$p(bold(x)(t_k) | bold(y)_(1:k)) = 1/Z_k p(bold(y)_k | bold(x)(t_k)) p(bold(x)(t_k) | bold(y)_(1:k-1)),$]
  其中归一化常数 $Z_k = integral p(bold(y)_k | bold(x)(t_k)) p(bold(x)(t_k) | bold(y)_(1:k-1)) dif bold(x)(t_k)$。
])

注意给定 $p(bold(x)(t_k) | bold(y)_(1:k))$ 后，可再应用 Chapman–Kolmogorov 方程得到 $t > t_k$ 的预测（或滤波）分布：
#eqn("10.55", $ p(bold(x)(t) | bold(y)_(1:k)) = integral p(bold(x)(t) | bold(x)(t_k)) p(bold(x)(t_k) | bold(y)_(1:k)) dif bold(x)(t_k). $)
还有用的是：测量缺失的情形只需跳过更新步。

算法 10.15 中的方程正是离散时间贝叶斯滤波方程，因此 Särkkä（2013）中的所有方法都直接适用。不过要使用这些方程，需要计算或近似 SDE 的转移密度，可用第 9 章介绍的各种数值方法完成。

也可以不先构造等价离散时间系统，而直接为连续–离散滤波问题 (10.12) 推导贝叶斯滤波器。结果如下。

#algo("10.16", "连续–离散贝叶斯滤波器", [
连续–离散贝叶斯滤波递推从先验分布 $p(bold(x)(t_0))$ 出发。然后对每个 $k = 1, 2, dots.c$：
+ *预测步*：从上一测量时刻 $t_(k-1)$ 的滤波密度积分 FPK 方程（见定理 5.4）到当前时刻 $t_k$，求解测量时刻的预测概率密度 $p(bold(x)(t_k) | bold(y)_(1:k-1))$：
  #eqx[$(partial p(bold(x), t))/(partial t) = -sum_i (partial)/(partial x_i)[f_i (bold(x), t) p(bold(x), t)] + 1/2 sum_(i,j) (partial^2)/(partial x_i partial x_j){[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j) p(bold(x), t)},$]
  其中 $p(bold(x), t) approx p(bold(x)(t) | bold(y)_(1:k-1))$，初始条件 $p(bold(x), t_(k-1)) approx p(bold(x)(t_(k-1)) | bold(y)_(1:k-1))$。
+ *更新步*：给定新测量 $bold(y)_k$，用贝叶斯法则 (10.53) 计算条件密度 $p(bold(x)(t_k) | bold(y)_(1:k))$。
])

同样，若给定 $p(bold(x)(t_k) | bold(y)_(1:k))$ 而关心 $t > t_k$ 的 $p(bold(x)(t) | bold(y)_(1:k))$，可再应用预测步从 $t_k$ 积分到 $t$。

与连续时间情形一样，贝叶斯滤波方程只在个别特殊情形有闭式解。在进入线性高斯特例之前，考虑如下非线性滤波问题——例 10.8 中 Beneš 滤波器的连续–离散版本。

#example("10.17", "Beneš–Daum 滤波器", [
由例 7.10 的式 (7.62)，Beneš SDE
#eqn("10.57", $ dif x = tanh(x) dif t + dif beta $)
的转移密度为
#eqn("10.58", $ p(x(t_k) | x(t_(k-1))) = 1/sqrt(2 pi Delta t_(k-1)) (cosh(x(t_k)))/(cosh(x(t_(k-1)))) exp(-(Delta t_(k-1))/2) exp(-(x(t_k) - x(t_(k-1)))^2/(2 Delta t_(k-1))), $)
其中 $Delta t_(k-1) = t_k - t_(k-1)$。这也是相应 FPK 方程的解。假设测量来自模型
#eqn("10.59", $ p(y_k | x(t_k)) = cal(N)(y_k | x(t_k), xi). $)
若假设时刻 $t_(k-1)$ 的滤波解具有形式
#eqn("10.60", $ p(x(t_(k-1)) | y_(1:k-1)) prop cosh(x(t_(k-1))) exp(-1/(2 P_(k-1)) (x(t_(k-1)) - m_(k-1))^2), $)
其中 $m_(k-1)$、$P_(k-1)$ 已知，则 Chapman–Kolmogorov 方程给出
#eqn("10.61", $ p(x(t_k) | y_(1:k-1)) prop cosh(x(t_k)) exp(-1/(2 P_k^-) (x(t_k) - m_k^-)^2), $)
其中
#eqn("10.62", $ m_k^- = m_(k-1), quad P_k^- = P_(k-1) + Delta t_(k-1). $)
贝叶斯法则给出
#eqn("10.63", $ p(x(t_k) | y_(1:k)) prop cosh(x(t_k)) exp(-1/(2 P_k) (x(t_k) - m_k)^2), $)
其中参数（充分统计量）的方程可写为
#eqn("10.64", $ m_k = m_k^- + (P_k^-)/(P_k^- + xi) (y_k - m_k^-), quad P_k = P_k^- - ((P_k^-)^2)/(P_k^- + xi). $)
在指数中配方即可容易得到该结果。Beneš–Daum 滤波器（Daum，1984）的这些预测与更新方程在功能上与离散观测布朗运动的方程完全相同，只是概率密度由式 (10.63) 给出。特别地，条件均值与方差为
#eqn("10.65", $ E[x(t_k) | y_(1:k)] = m_k + P_k tanh(m_k), quad "Var"[x(t_k) | y_(1:k)] = P_k + (1 - tanh^2 (m_k)) P_k^2. $)
图 10.2 给出滤波结果的例子。测量之间的预测分布通过把式 (10.62) 中的 $Delta t_(k-1)$ 替换为在 $[0, Delta t_k]$ 上变化的 $eta$ 得到。
])

#fig("10.2", [例 10.17 中 Beneš–Daum 滤波器的结果。图中也展示观测之间预测分布的演化。连续–离散滤波的特征不连续性在此清晰可见——预测的不确定性增长直到下一次观测，而用贝叶斯法则对观测作条件化使滤波分布发生跳跃。], width: 88%)

== 卡尔曼滤波

与连续时间情形一样，连续–离散线性高斯滤波问题的解可闭式求得。定义 10.2 中连续–离散状态空间模型的线性高斯特例一般具有形式
#eqn("10.66", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(L)(t) dif bold(beta), quad bold(y)_k = bold(H)_k bold(x)(t_k) + bold(r)_k, $)
其中 $bold(r)_k tilde cal(N)(bold(0), bold(R)_k)$，$bold(beta)$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。该模型正是例 10.3 中已遇到的类型。由第 6.1、6.2 节，相应离散时间模型具有形式
#eqn("10.67", $ bold(x)(t_(k+1)) = bold(A)_k bold(x)(t_k) + bold(q)_k, quad bold(y)_k = bold(H)_k bold(x)(t_k) + bold(r)_k, $)
其中 $bold(q)_k tilde cal(N)(bold(0), bold(Sigma)_k)$，$bold(A)_k$ 与 $bold(Sigma)_k$ 由式 (6.9)、(6.11) 给出；在线性时不变（LTI）情形由式 (6.24)、(6.25) 给出。因此该模型是类似于式 (10.51) 的线性高斯模型的离散时间版本。

假设 $p(bold(x)(t_0)) = cal(N)(bold(x)(t_0) | bold(m)_0, bold(P)_0)$，则对应于算法 10.15 的滤波解由如下卡尔曼滤波器（Kalman，1960；Särkkä，2013）给出。

#algo("10.18", "卡尔曼滤波器", [
卡尔曼滤波递推从先验均值 $bold(m)_0$ 与协方差 $bold(P)_0$ 开始。对 $k = 1, 2, dots.c$：
+ *预测步*：
  #eqx[$bold(m)_k^- = bold(A)_(k-1) bold(m)_(k-1), quad bold(P)_k^- = bold(A)_(k-1) bold(P)_(k-1) bold(A)_(k-1)^T + bold(Sigma)_(k-1).$]
+ *更新步*：
  #eqx[$bold(v)_k = bold(y)_k - bold(H)_k bold(m)_k^-, quad bold(S)_k = bold(H)_k bold(P)_k^- bold(H)_k^T + bold(R)_k,$]
  #eqx[$bold(K)_k = bold(P)_k^- bold(H)_k^T bold(S)_k^(-1), quad bold(m)_k = bold(m)_k^- + bold(K)_k bold(v)_k, quad bold(P)_k = bold(P)_k^- - bold(K)_k bold(S)_k bold(K)_k^T.$]
])

卡尔曼滤波器给出如下分布：
#eqn("10.70", $ p(bold(x)(t_k) | bold(y)_1, dots.c, bold(y)_(k-1)) = cal(N)(bold(x)(t_k) | bold(m)_k^-, bold(P)_k^-), quad p(bold(x)(t_k) | bold(y)_1, dots.c, bold(y)_k) = cal(N)(bold(x)(t_k) | bold(m)_k, bold(P)_k), $)
#eqx[$p(bold(y)_k | bold(y)_1, dots.c, bold(y)_(k-1)) = cal(N)(bold(y)_k | bold(H)_k bold(m)_k^-, bold(S)_k).$]
若希望从时刻 $t_k$ 预测到某时刻 $t = t_k + Delta t$，只需构造时间步 $t_k -> t_k + Delta t$ 的离散化矩阵，然后执行前述预测步。测量缺失只需跳过更新步。卡尔曼滤波方程在下一一维例子中说明。

#example("10.19", "Ornstein–Uhlenbeck 模型的卡尔曼滤波器", [
回忆例 6.2，Ornstein–Uhlenbeck 模型的等价离散化为
#eqn("10.71", $ x(t_(k+1)) = a_k x(t_k) + q_k, quad y_k = x(t_k) + r_k, $)
其中 $q_k tilde cal(N)(0, Sigma_k)$、$r_k tilde cal(N)(0, R)$、$a_k = exp(-lambda Delta t_k)$、$Sigma_k = (sigma^2 q)/(2 lambda)[1 - exp(-2 lambda Delta t_k)]$。该模型的卡尔曼滤波器为：
+ 从初始均值 $m_0$ 与方差 $P_0$ 开始。
+ 对每个 $k = 1, 2, dots.c$，以测量序列 $y_1, y_2, dots.c$ 为输入计算：
  #eqn("10.72", $ m_k^- = exp(-lambda Delta t_(k-1)) m_(k-1), quad P_k^- = exp(-2 lambda Delta t_(k-1)) P_(k-1) + (sigma^2 q)/(2 lambda)[1 - exp(-2 lambda Delta t_(k-1))], $)
  #eqx[$m_k = m_k^- + (P_k^-)/(P_k^- + R)(y_k - m_k^-), quad P_k = P_k^- - ((P_k^-)^2)/(P_k^- + R).$]
得到测量之间的预测分布时，可把测量时间网格替换为更密的时间网格，在没有测量的时刻只执行预测步（前两式）。图 10.3 给出在仿真数据上运行这种卡尔曼滤波器的结果。
])

#fig("10.3", [例 10.19 与 10.21 中卡尔曼滤波器的结果。], width: 86%)

也可以构造对应于算法 10.16 中连续–离散贝叶斯滤波器表述的卡尔曼滤波器，结果如下。

#algo("10.20", "连续–离散卡尔曼滤波器", [
连续–离散卡尔曼滤波递推从先验均值 $bold(m)_0$ 与协方差 $bold(P)_0$ 开始。对 $k = 1, 2, dots.c$：
+ *预测步*：把微分方程
  #eqx[$(dif bold(m))/(dif t) = bold(F)(t) bold(m), quad (dif bold(P))/(dif t) = bold(F)(t) bold(P) + bold(P) bold(F)^T (t) + bold(L)(t) bold(Q)(t) bold(L)^T (t)$]
  从初始条件 $bold(m)(t_(k-1)) = bold(m)_(k-1)$、$bold(P)(t_(k-1)) = bold(P)_(k-1)$ 积分到时刻 $t_k$。预测均值与协方差分别为 $bold(m)_k^- = bold(m)(t_k)$、$bold(P)_k^- = bold(P)(t_k)$。
+ *更新步*：与式 (10.69) 给出的离散时间卡尔曼滤波更新步相同。
])

#example("10.21", "Ornstein–Uhlenbeck 模型的连续–离散卡尔曼滤波器", [
例 10.19 中 Ornstein–Uhlenbeck 模型的连续–离散卡尔曼滤波器现在与前面相同，只是 $m_k^-$ 与 $P_k^-$ 通过求解微分方程
#eqn("10.74", $ (dif m)/(dif t) = -lambda m, quad (dif P)/(dif t) = -2 lambda P + sigma^2 q $)
从初始条件 $m(t_(k-1)) = m_(k-1)$、$P(t_(k-1)) = P_(k-1)$ 到时刻 $t_k$ 得到。该滤波器产生与例 10.19 相同的结果（见图 10.3）。
])

== 近似连续–离散滤波

对于非线性滤波问题存在各种近似（参见例如 Jazwinski，1970；Maybeck，1982a；Särkkä，2006，2013）。近似非线性连续–离散滤波的一种方法是，用伊藤–泰勒或随机龙格–库塔近似或前几章讨论的其他近似来近似转移密度（尤其见第 9.2 节）。例如，由模型 (10.12) 的欧拉–丸山离散化得近似模型
#eqn("10.75", $ bold(x)(t_(k+1)) = bold(x)(t_k) + bold(f)(bold(x)(t_k), t_k) Delta t + bold(L)(bold(x)(t_k), t_k) bold(beta)_k, quad bold(y)_k tilde p(bold(y)_k | bold(x)(t_k)), $)
它对应于离散时间模型 (10.51)，其中
#eqn("10.76", $ p(bold(x)(t_(k+1)) | bold(x)(t_k)) = cal(N)(bold(x)(t_(k+1)) | bold(x)(t_k) + bold(f)(bold(x)(t_k), t_k) Delta t, bold(L)(bold(x)(t_k), t_k) bold(Q) bold(L)^T (bold(x)(t_k), t_k) Delta t). $)
弱伊藤–泰勒级数与龙格–库塔近似类似地对应于是高斯或二项/三项噪声的转移密度近似。一旦得到转移密度近似，就可使用标准离散时间贝叶斯滤波近似，如 Särkkä（2013）综述的扩展卡尔曼滤波、无迹卡尔曼滤波或粒子滤波。

为说明算法形式，考察该问题的扩展卡尔曼滤波（EKF）解。它要求测量模型具有特定形式 $bold(y)_k = bold(h)(bold(x)_k) + bold(r)_k$（也可扩展；见 Särkkä，2013）。假设近似离散时间模型具有形式
#eqn("10.77", $ bold(x)_k = bold(f)_(Delta t, k-1)(bold(x)_(k-1)) + bold(q)_(k-1), quad bold(y)_k = bold(h)(bold(x)_k) + bold(r)_k, $)
其中 $bold(x)_k = bold(x)(t_k)$、$bold(q)_(k-1) tilde cal(N)(bold(0), bold(Sigma)_(k-1)(bold(x)_(k-1)))$、$bold(r)_k tilde cal(N)(bold(0), bold(R)_k)$，则 EKF 具有算法 10.22 所示形式。矩阵 $bold(F)_x^((Delta t))$ 与 $bold(H)_x$ 分别表示 $bold(f)_(Delta t, k-1)$ 与 $bold(h)$ 的雅可比矩阵。

#algo("10.22", "扩展卡尔曼滤波器（EKF）", [
EKF 的预测与更新步：
+ *预测步*：
  #eqx[$bold(m)_k^- = bold(f)_(Delta t, k-1)(bold(m)_(k-1)), quad bold(P)_k^- = bold(F)_x^((Delta t))(bold(m)_(k-1)) bold(P)_(k-1) (bold(F)_x^((Delta t)))^T (bold(m)_(k-1)) + bold(Sigma)_(k-1)(bold(m)_(k-1)).$]
+ *更新步*：
  #eqx[$bold(v)_k = bold(y)_k - bold(h)(bold(m)_k^-), quad bold(S)_k = bold(H)_x (bold(m)_k^-) bold(P)_k^- bold(H)_x^T (bold(m)_k^-) + bold(R)_k,$]
  #eqx[$bold(K)_k = bold(P)_k^- bold(H)_x^T (bold(m)_k^-) bold(S)_k^(-1), quad bold(m)_k = bold(m)_k^- + bold(K)_k bold(v)_k, quad bold(P)_k = bold(P)_k^- - bold(K)_k bold(S)_k bold(K)_k^T.$]
])

更一般的高斯假定密度滤波器或高斯滤波器具有如下形式。

#algo("10.23", "高斯假定密度滤波器", [
假定密度高斯（卡尔曼）滤波器的预测与更新步：
+ *预测步*：
  #eqx[$bold(m)_k^- = integral bold(f)_(Delta t, k-1)(bold(x)_(k-1)) cal(N)(bold(x)_(k-1) | bold(m)_(k-1), bold(P)_(k-1)) dif bold(x)_(k-1),$]
  #eqx[$bold(P)_k^- = integral [(bold(f)_(Delta t, k-1)(bold(x)_(k-1)) - bold(m)_k^-)(bold(f)_(Delta t, k-1)(bold(x)_(k-1)) - bold(m)_k^-)^T cal(N)(bold(x)_(k-1) | bold(m)_(k-1), bold(P)_(k-1)) + bold(Sigma)_(k-1)(bold(x)_(k-1))] dif bold(x)_(k-1).$]
+ *更新步*：
  #eqx[$bold(mu)_k = integral bold(h)(bold(x)_k) cal(N)(bold(x)_k | bold(m)_k^-, bold(P)_k^-) dif bold(x)_k,$]
  #eqx[$bold(S)_k = integral (bold(h)(bold(x)_k) - bold(mu)_k)(bold(h)(bold(x)_k) - bold(mu)_k)^T cal(N)(bold(x)_k | bold(m)_k^-, bold(P)_k^-) dif bold(x)_k + bold(R)_k,$]
  #eqx[$bold(C)_k = integral (bold(x)_k - bold(m)_k^-)(bold(h)(bold(x)_k) - bold(mu)_k)^T cal(N)(bold(x)_k | bold(m)_k^-, bold(P)_k^-) dif bold(x)_k,$]
  #eqx[$bold(K)_k = bold(C)_k bold(S)_k^(-1), quad bold(m)_k = bold(m)_k^- + bold(K)_k(bold(y)_k - bold(mu)_k), quad bold(P)_k = bold(P)_k^- - bold(K)_k bold(S)_k bold(K)_k^T.$]
])

实现前述滤波器时，可用式 (9.16) 形式的 sigma 点方法数值计算高斯积分，由此得到一大类滤波器，称为 sigma 点滤波器（例如 Särkkä，2013）。

前述算法对应于算法 10.15 的贝叶斯滤波器表述。由于该算法只是离散时间滤波器，这里不再给出更多算法例子，各种算法参见 Särkkä（2013）。算法 10.23 也对应所谓先验线性化，但也可能关于其他分布线性化。更多细节见 García-Fernández 等（2015）、García-Fernández 等（2017）及 Tronarp 等（2018）。线性化的选取也与迭代扩展卡尔曼滤波和平滑器的 Gauss–Newton 解释密切相关（Bell 和 Cathey，1993；Bell，1994）。

还可像算法 10.16 那样表述滤波器的连续–离散版本，此时不再等价于离散时间滤波问题。

#algo("10.24", "连续–离散扩展卡尔曼滤波器", [
连续–离散扩展卡尔曼滤波器（CDEKF）的预测与更新步：
+ *预测步*：把微分方程
  #eqx[$(dif bold(m))/(dif t) = bold(f)(bold(m), t), quad (dif bold(P))/(dif t) = bold(P) bold(F)_x^T (bold(m), t) + bold(F)_x (bold(m), t) bold(P) + bold(L)(bold(m), t) bold(Q) bold(L)^T (bold(m), t)$]
  从初始条件 $bold(m)(t_(k-1)) = bold(m)_(k-1)$、$bold(P)(t_(k-1)) = bold(P)_(k-1)$ 积分到时刻 $t_k$。预测均值与协方差分别为 $bold(m)_k^- = bold(m)(t_k)$、$bold(P)_k^- = bold(P)(t_k)$。
+ *更新步*：与式 (10.79) 相同。
])

也可把算法 10.24 背后的泰勒级数展开替换为更一般的高斯假定密度近似（参见 Särkkä，2013；Särkkä 和 Sarmavuori，2013），得到如下算法。

#algo("10.25", "连续–离散高斯假定密度滤波器", [
连续–离散假定密度高斯（卡尔曼）滤波器的预测与更新步：
+ *预测步*：把微分方程
  #eqx[$(dif bold(m))/(dif t) = integral bold(f)(bold(x), t) cal(N)(bold(x) | bold(m), bold(P)) dif bold(x),$]
  #eqx[$(dif bold(P))/(dif t) = integral bold(f)(bold(x), t)(bold(x) - bold(m))^T cal(N) dif bold(x) + integral (bold(x) - bold(m)) bold(f)^T (bold(x), t) cal(N) dif bold(x) + integral bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) cal(N) dif bold(x)$]
  从初始条件 $bold(m)(t_(k-1)) = bold(m)_(k-1)$、$bold(P)(t_(k-1)) = bold(P)_(k-1)$ 积分到时刻 $t_k$，得到 $bold(m)_k^- = bold(m)(t_k)$、$bold(P)_k^- = bold(P)(t_k)$。
+ *更新步*：与式 (10.81) 相同。
])

若对均值与协方差微分方程使用 sigma 点近似，就得到算法 9.5 中使用的 sigma 点 SDE 近似。关于其他近似贝叶斯滤波器，读者可参阅 Jazwinski（1970）、Gelb（1974）、Maybeck（1982a）、Särkkä（2006）、Särkkä（2007）、Särkkä 和 Sottinen（2008）、Särkkä 和 Sarmavuori（2013）、Särkkä（2013）及其参考文献。

#example("10.26", "Beneš–Daum 问题的连续–离散 EKF 解", [
例 10.17 中 Beneš–Daum 滤波问题的连续–离散扩展卡尔曼滤波器如下：
*预测步*：
#eqn("10.85", $ (dif m)/(dif t) = tanh(m), quad (dif P)/(dif t) = 2(1 - tanh^2 (m)) P + 1. $)
*更新步*：
#eqn("10.86", $ m_k = m_k^- + (P_k^-)/(xi + P_k^-)(y_k - m_k^-), quad P_k = P_k^- - ((P_k^-)^2)/(xi + P_k^-). $)
使用该 EKF 的滤波结果如图 10.4 所示。
])

#fig("10.4", [例 10.26 中 Beneš–Daum 滤波问题的 EKF 近似。此时 EKF 对精确的 Beneš–Daum 滤波器（图中标记为 “BD”）给出了非常准确的近似。], width: 86%)

== 连续–离散与连续时间平滑

平滑问题关心计算
#eqn("10.87", $ p(bold(x)(t) | bold(y)_1, dots.c, bold(y)_T), quad t in [t_0, t_T], $)
或连续情形下的
#eqn("10.88", $ p(bold(x)(t) | Z_T), quad t in [t_0, T]. $)
即平滑关心计算全部测量范围内状态的后验分布。例如在汽车跟踪问题中，这对应于确定汽车在过去某些时刻的位置与速度，但仍利用全部测量信息。因此平滑问题大致等价于状态批估计，尽管算法表述略有不同以获得更好的计算扩展性。不过，平滑算法每次只能给出单个时刻 $bold(x)(t)$ 的后验分布，而完全批解则对应所有时刻的联合分布。

为数学简单，先从连续–离散问题开始。类似第 10.5 节，原则上可求解 SDE 的转移密度以构造离散时间模型：
#eqn("10.89", $ bold(x)(t_(k+1)) tilde p(bold(x)(t_(k+1)) | bold(x)(t_k)), quad bold(y)_k tilde p(bold(y)_k | bold(x)(t_k)). $)
时刻 $t_k$ 的平滑解现在可用如下离散时间平滑递推计算（参见例如 Särkkä，2013）。

#algo("10.27", "贝叶斯平滑器", [
计算任意 $k < T$ 的平滑分布 $p(bold(x)(t_k) | bold(y)_(1:T))$ 的后向递推方程（贝叶斯平滑器）为如下贝叶斯（固定区间）平滑方程：
#eqx[$p(bold(x)(t_(k+1)) | bold(y)_(1:k)) = integral p(bold(x)(t_(k+1)) | bold(x)(t_k)) p(bold(x)(t_k) | bold(y)_(1:k)) dif bold(x)(t_k),$]
#eqx[$p(bold(x)(t_k) | bold(y)_(1:T)) = p(bold(x)(t_k) | bold(y)_(1:k)) integral (p(bold(x)(t_(k+1)) | bold(x)(t_k)) p(bold(x)(t_(k+1)) | bold(y)_(1:T)))/(p(bold(x)(t_(k+1)) | bold(y)_(1:k))) dif bold(x)(t_(k+1)),$]
其中 $p(bold(x)(t_k) | bold(y)_(1:k))$ 是时间步 $k$ 的滤波密度。注意 $p(bold(x)(t_(k+1)) | bold(y)_(1:k))$ 正是算法 10.15 中时间步 $k+1$ 的预测分布。递推从最后一步开始，该步滤波密度与平滑密度相同：$p(bold(x)(t_T) | bold(y)_(1:T))$。
])

算法 10.27 可通过向滤波器加入额外无测量时刻来计算任意给定时刻 $t$ 的平滑解（参见例如 Särkkä，2006）。

Rauch–Tung–Striebel（RTS）平滑器是线性高斯平滑问题的闭式解。假设已构造形式 (10.67) 的等价离散时间模型，则可用如下 RTS 平滑器计算平滑分布的均值与协方差。

#algo("10.28", "RTS 平滑器", [
RTS 平滑器的后向递推方程为
#eqx[$bold(m)_(k+1)^- = bold(A)_k bold(m)_k, quad bold(P)_(k+1)^- = bold(A)_k bold(P)_k bold(A)_k^T + bold(Sigma)_k,$]
#eqx[$bold(G)_k = bold(P)_k bold(A)_k^T [bold(P)_(k+1)^-]^(-1), quad bold(m)_k^s = bold(m)_k + bold(G)_k [bold(m)_(k+1)^s - bold(m)_(k+1)^-],$]
#eqx[$bold(P)_k^s = bold(P)_k + bold(G)_k [bold(P)_(k+1)^s - bold(P)_(k+1)^-] bold(G)_k^T,$]
其中 $bold(m)_k$、$bold(P)_k$ 是由卡尔曼滤波器计算的均值与协方差。递推从最后时间步 $T$ 开始，$bold(m)_T^s = bold(m)_T$、$bold(P)_T^s = bold(P)_T$。注意前两式正是卡尔曼滤波预测方程。
])

该算法计算
#eqn("10.92", $ p(bold(x)(t_k) | bold(y)_(1:T)) = cal(N)(bold(x)(t_k) | bold(m)_k^s, bold(P)_k^s) $)
对所有 $k = 1, 2, dots.c, T$。

#example("10.29", "Ornstein–Uhlenbeck 模型的 RTS 平滑器", [
例 10.19 中 Ornstein–Uhlenbeck 模型的 RTS 平滑器为：
+ 从滤波均值 $bold(m)_T^s = bold(m)_T$ 与方差 $P_T^s = P_T$ 开始。
+ 对每个 $k = T - 1, T - 2, dots.c$，使用例 10.19 中卡尔曼滤波器算出的均值 $m_k$ 与方差 $P_k$ 计算：
  #eqn("10.93", $ m_(k+1)^- = exp(-lambda Delta t_k) m_k, quad P_(k+1)^- = exp(-2 lambda Delta t_k) P_k + (sigma^2 q)/(2 lambda)[1 - exp(-2 lambda Delta t_k)], $)
  #eqx[$m_k^s = m_k + ((P_k exp(-lambda Delta t_k))/(P_(k+1)^-))(m_(k+1)^s - m_(k+1)^-), quad P_k^s = P_k + ((P_k exp(-lambda Delta t_k))/(P_(k+1)^-))^2 (P_(k+1)^s - P_(k+1)^-).$]
在与例 10.19 相同的数据上运行该平滑器的结果如图 10.5 所示。为可视化，我们在比测量更密的网格上运行平滑器以获得测量之间的中间平滑结果。
])

#fig("10.5", [例 10.29 中 Rauch–Tung–Striebel 平滑器的结果。], width: 86%)

也可以直接在连续时间表述平滑解。Leondes 等（1970）给出的如下平滑解是一个后向偏微分方程，可看作式 (10.90) 的连续时间版本。事实证明同一方程适用于连续–离散与连续时间问题：只需在方程中使用正确的滤波/预测密度——平滑器本身完全不依赖测量模型。

#algo("10.30", "连续–离散/连续贝叶斯平滑器", [
把滤波密度记为
#eqx[$q(bold(x), t) approx cases(p(bold(x)(t) | bold(y)_(1:k)), "连续–离散情形", p(bold(x)(t) | Z_t), "连续时间情形"),$]
其中 $k$ 是使 $t_k <= t$ 的最大整数。把平滑密度记为
#eqx[$s(bold(x), t) approx cases(p(bold(x)(t) | bold(y)_(1:T)), "连续–离散情形", p(bold(x)(t) | Z_T), "连续时间情形").$]
则平滑解由如下后向偏微分方程的解给出：
#eqx[$(partial s(bold(x), t))/(partial t) = s sum_j (partial f_j)/(partial x_j) - sum_j f_j (partial s)/(partial x_j) + 1/2 s sum_(j,k) (partial^2 [bold(L) bold(Q) bold(L)^T]_(j k))/(partial x_j partial x_k) - 1/2 sum_(j,k) [bold(L) bold(Q) bold(L)^T]_(j k) (partial^2 s)/(partial x_j partial x_k) + 1/q sum_(j,k) [bold(L) bold(Q) bold(L)^T]_(j k) (partial s)/(partial x_j)(partial q)/(partial x_k) - s/q^2 sum_(j,k) [bold(L) bold(Q) bold(L)^T]_(j k) (partial q)/(partial x_j)(partial q)/(partial x_k) + s/q sum_(j,k) (partial [bold(L) bold(Q) bold(L)^T]_(j k))/(partial x_j)(partial q)/(partial x_k) + s/q sum_(j,k) [bold(L) bold(Q) bold(L)^T]_(j k) (partial^2 q)/(partial x_j partial x_k),$]
终端条件 $q(bold(x), t_T) = s(bold(x), t_T)$。
])

#defblock("注 10.31", [如 Anderson（1972）指出，算法 10.30 中的平滑方程也可写成更简单的形式：
#eqx[$(partial s(bold(x), t))/(partial t) = cal(A)[(q(bold(x), t) s(bold(x), t))/(q(bold(x), t))] - q(bold(x), t) cal(A)^* [s(bold(x), t)/(q(bold(x), t))].$]
])

对应于前述表述的线性高斯模型 RTS 平滑器如下。

#algo("10.32", "连续–离散/连续 RTS 平滑器", [
线性高斯模型平滑解（由均值 $bold(m)^s$ 与协方差 $bold(P)^s$ 刻画）的后向微分方程为
#eqx[$(dif bold(m)^s)/(dif t) = -bold(F)(t) bold(m)^s + bold(L)(t) bold(Q)(t) bold(L)^T (t) bold(P)^(-1) [bold(m)^s - bold(m)],$]
#eqx[$(dif bold(P)^s)/(dif t) = -(bold(F)(t) + bold(L)(t) bold(Q)(t) bold(L)^T (t) bold(P)^(-1)) bold(P)^s + bold(P)^s -(bold(F)(t) + bold(L)(t) bold(Q)(t) bold(L)^T (t) bold(P)^(-1))^T - bold(L)(t) bold(Q)(t) bold(L)^T (t).$]
])

均值 $bold(m)(t)$ 与协方差 $bold(P)(t)$ 可来自算法 10.9 的 Kalman–Bucy 滤波器，或算法 10.18、10.20 中的连续–离散卡尔曼滤波器。后一种情形下，测量之间的均值与协方差应为其预测值。

#example("10.33", "Ornstein–Uhlenbeck 模型的连续–离散/连续 RTS 平滑器", [
例 10.29 中平滑器的连续时间版本由微分方程
#eqn("10.99", $ (dif m^s)/(dif t) = -lambda m^s + (sigma^2 q)/P (m^s - m), quad (dif P^s)/(dif t) = -2(lambda + (sigma^2 q)/P) P^s - sigma^2 q $)
定义。该平滑器产生的结果与例 10.29 及图 10.5 中的 RTS 平滑器相同。
])

== 近似平滑算法

可以构造对应于算法 10.27 与 10.30 中离散化与连续平滑器的近似平滑算法。只要把模型离散化为形式 (10.77)，就可直接应用现成的非线性平滑器（例如 Särkkä，2013）。例如扩展 RTS 平滑器如下。

#algo("10.34", "离散时间扩展 RTS 平滑器", [
离散时间扩展 RTS（ERTS）平滑器的方程为
#eqx[$bold(m)_(k+1)^- = bold(f)_(Delta t, k)(bold(m)_k), quad bold(P)_(k+1)^- = bold(F)_x^((Delta t))(bold(m)_k) bold(P)_k (bold(F)_x^((Delta t)))^T (bold(m)_k) + bold(Sigma)_k (bold(m)_k),$]
#eqx[$bold(G)_k = bold(P)_k bold(F)_x^T (bold(m)_k) [bold(P)_(k+1)^-]^(-1), quad bold(m)_k^s = bold(m)_k + bold(G)_k [bold(m)_(k+1)^s - bold(m)_(k+1)^-],$]
#eqx[$bold(P)_k^s = bold(P)_k + bold(G)_k [bold(P)_(k+1)^s - bold(P)_(k+1)^-] bold(G)_k^T,$]
其中矩阵 $bold(F)_x(bold(m)_k)$ 是 $bold(f)(bold(x))$ 在 $bold(m)_k$ 处的雅可比。前述过程是从时间步 $k+1$ 的平滑分布计算时间步 $k$ 平滑分布的递推。由于最后时间步 $T$ 的平滑分布与滤波分布相同，$bold(m)_T^s = bold(m)_T$、$bold(P)_T^s = bold(P)_T$，因此递推可从最后一步 $k = T$ 开始反向进行到初始步 $k = 0$，计算所有时间步的平滑分布。
])

基于 sigma 点近似与蒙特卡洛的各种其他离散时间平滑近似可参见 Särkkä（2013）的书。García-Fernández 等（2017）与 Tronarp 等（2018）还引入了某些迭代 sigma 点平滑器，它们又基于 Bell（1994）讨论的扩展卡尔曼平滑器的 Gauss–Newton 方法解释。

对应于算法 10.30 平滑器表述的基于高斯近似的非线性平滑器综述见 Särkkä 和 Sarmavuori（2013）。下面简要表述 Särkkä 和 Sarmavuori（2013）引入的 I、II、III 型平滑器的思想，并给出基于泰勒级数展开的实现示例。为记号方便，下面假设 $bold(L)(t)$ 与状态无关。

“I 型”平滑器指由 Leondes 等（1970）平滑方程（算法 10.30 给出）的高斯近似导出的平滑器。该类型的一阶泰勒级数平滑器如下。

#algo("10.35", "I 型扩展 RTS 平滑器", [
该平滑器由如下方程构成，从端点处的滤波解 $bold(m)^s (t_T) = bold(m)(t_T)$、$bold(P)^s (t_T) = bold(P)(t_T)$ 反向积分：
#eqx[$(dif bold(m)^s)/(dif t) = bold(f)(bold(m)^s, t) + bold(L)(t) bold(Q) bold(L)^T (t) bold(P)^(-1) [bold(m)^s - bold(m)],$]
#eqx[$(dif bold(P)^s)/(dif t) = bold(F)_x (bold(m)^s, t) bold(P)^s + bold(P)^s bold(F)_x^T (bold(m)^s, t) - bold(L)(t) bold(Q) bold(L)^T (t) + bold(L)(t) bold(Q) bold(L)^T (t) bold(P)^(-1) bold(P)^s + bold(P)^s bold(P)^(-1) bold(L)(t) bold(Q) bold(L)^T (t).$]
])

“II 型”平滑器指通过取相应离散时间平滑器的形式极限导出的平滑器（参见 Särkkä，2013）。这类平滑器的特征是它们关于平滑解是线性的。其基于一阶泰勒级数的近似如下。

#algo("10.36", "II 型扩展 RTS 平滑器", [
该平滑器从端点处滤波解 $bold(m)^s (t_T) = bold(m)(t_T)$、$bold(P)^s (t_T) = bold(P)(t_T)$ 反向积分如下方程：
#eqx[$(dif bold(m)^s)/(dif t) = bold(f)(bold(m), t) + (bold(F)_x (bold(m), t) + bold(L)(t) bold(Q) bold(L)^T (t) bold(P)^(-1))[bold(m)^s - bold(m)],$]
#eqx[$(dif bold(P)^s)/(dif t) = bold(F)_x (bold(m), t) bold(P)^s + bold(P)^s bold(F)_x^T (bold(m), t) - bold(L)(t) bold(Q) bold(L)^T (t) + bold(L)(t) bold(Q) bold(L)^T (t) bold(P)^(-1) bold(P)^s + bold(P)^s bold(P)^(-1) bold(L)(t) bold(Q) bold(L)^T (t).$]
])

“III 型”指与 II 型平滑器数学等价，但把后向微分方程改写为两个前向微分方程与一个离散时间后向递推的平滑器。这种表述在数值上有利。由一阶泰勒级数展开所得的算法在算法 10.37 中给出。

#algo("10.37", "III 型扩展 RTS 平滑器", [
该平滑器由三个前向微分方程与一个离散时间后向递推组成：
#eqx[$(dif bold(m))/(dif t) = bold(f)(bold(m), t), quad (dif bold(P))/(dif t) = bold(F)_x (bold(m), t) bold(P) + bold(P) bold(F)_x^T (bold(m), t) + bold(L)(t) bold(Q) bold(L)^T (t),$]
#eqx[$(dif bold(C)_k (t))/(dif t) = bold(C)_k (t) bold(F)_x^T (bold(m), t), quad bold(G)_(k+1) = bold(C)_k (t_(k+1)) bold(P)^(-1)(t_(k+1)),$]
#eqx[$bold(m)^s (t_k) = bold(m)(t_k) + bold(G)_(k+1)[bold(m)^s (t_(k+1)) - bold(m)(t_(k+1))], quad bold(P)^s (t_k) = bold(P)(t_k) + bold(G)_(k+1)[bold(P)^s (t_(k+1)) - bold(P)(t_(k+1))] bold(G)_(k+1)^T.$]
该平滑器从滤波解 $bold(m)^s (t_T) = bold(m)(t_T)$、$bold(P)^s (t_T) = bold(P)(t_T)$ 开始。在求解 $bold(C)_k (t)$ 关于 $t in [t_k, t_(k+1)]$ 的微分方程之前，总是需要设 $bold(C)_k (t_k) = bold(P)(t_k)$。
])

下例展示一个 II 型平滑器。

#example("10.38", "Beneš 与 Beneš–Daum 滤波问题的扩展 RTS 解", [
既可用于例 10.8 的 Beneš 滤波问题，也可用于例 10.17 的 Beneš–Daum 滤波问题的 II 型扩展 RTS 平滑器方程为
#eqn("10.104", $ (dif m^s)/(dif t) = tanh(m) + ((1 - tanh^2 (m)) P + 1)/P (m^s - m), quad (dif P^s)/(dif t) = -2(((1 - tanh^2 (m)) P + 1)/P) P^s - 1, $)
其中 $m(t)$、$P(t)$ 是扩展卡尔曼滤波器的均值与协方差。该平滑器的结果如图 10.6 所示。
])

#fig("10.6", [例 10.38 中 Beneš–Daum（平滑）问题的 ERTS 解。估计与不确定性估计现在以全部数据为条件，这使图 10.2 与 10.4 中的不连续性消失。], width: 86%)

== 习题

#exer("10.1", [考虑例 10.8 的 Beneš 滤波问题：\
(a) 通过计算式 (10.36) 中的归一化常数求归一化后验分布。\
(b) 证明归一化后验分布满足 Kushner–Stratonovich 方程。\
(c) 构造相应的未归一化分布 $q(x, t)$ 并证明它满足 Zakai 方程。])

#exer("10.2", [考虑 Ornstein–Uhlenbeck 模型的 Kushner–Stratonovich 方程：\
(a) 写出模型 $dif x = -lambda x dif t + sigma dif beta$、$dif z = x dif t + dif eta$ 的 Kushner–Stratonovich 方程，其中 $beta$ 与 $eta$ 是独立标准布朗运动，扩散系数为 $q$ 与 $r$。\
(b) 证明例 10.10 中 Ornstein–Uhlenbeck 模型的 Kalman–Bucy 滤波器满足 Kushner–Stratonovich 方程。])

#exer("10.3", [写出例 10.3 中汽车跟踪模型的 Kalman–Bucy 滤波器方程。])

#exer("10.4", [连续时间近似非线性滤波：考虑模型
#eqx[$dif x = tanh(x) dif t + dif beta, quad dif z = sin(x) dif t + dif eta,$]
其中 $beta$ 与 $eta$ 是独立布朗运动，扩散系数分别为 $q = 1$ 与 $r = 0.01$。\
(a) 写出该模型的扩展 Kalman–Bucy 滤波器。\
(b) 在时间跨度 $[0, 5]$ 上以 $Delta t = 1\/100$ 从模型仿真数据并数值实现该滤波方法。效果如何？如何改进滤波器？])

#exer("10.5", [证明例 10.19 与 10.21 中的卡尔曼滤波器等价。])

#exer("10.6", [在 Särkkä（2013）书的资源中找出汽车跟踪模型的卡尔曼滤波器。为同一问题实现连续–离散卡尔曼滤波器并检验结果一致。])

#exer("10.7", [回忆智能手机跟踪例 3.5，其中借助设备本地坐标系中加速度与角速度的观测建模设备三维姿态。考虑以 100 Hz 有（含噪）陀螺仪与加速度计观测（可假设 $Delta t$ 为常数）。\
(a) 写出智能手机跟踪问题相应的状态空间模型。如何用两个数据源表述该模型？并回忆该 SDE 模型已在习题 6.2 中求解。\
(b) 表述给出跟踪问题解的滤波问题。\
(c) 数值实现滤波器并通过仿真数据检验解（仿真中可假设设备绕某轴以恒定速度旋转）。])

#exer("10.8", [考虑例 3.8 的布莱克–舒尔斯模型：\
(a) 表述相应状态空间模型，其中状态通过对数正态测量模型观测。\
(b) 表述该状态空间模型的滤波解。\
(c) 推导相应的平滑器。])

#exer("10.9", [证明例 10.29 与 10.33 中的 Rauch–Tung–Striebel 平滑器等价。])

#exer("10.10", [证明例 10.33 中 Ornstein–Uhlenbeck 模型的平滑器满足 Leondes 方程（算法 10.30）。])

#exer("10.11", [写出例 10.38 的 I 型与 III 型平滑器。])
