#import "../template.typ": *
#chapter(4, "纳米尺度光子成像的统计基础")[
#chap-author[Axel Munk、Thomas Staudt、Frank Werner]
#chap-affil[德国格廷根大学数学随机学研究所，Goldschmidtstr. 7，37077 Göttingen，德国；马克斯·普朗克生物物理化学研究所，Am Faßberg 11，37077 Göttingen，德国]

#epigraph([本质上，所有模型都是错的，但有些是有用的。], attr: [George Box])

= 引言

== 背景与示例

“光子成像”一词描述一种光学成像装置，其中可用的测量数据 $Y$ 是探测到的光子计数。这些光子的来源多种多样。在相干 X 射线成像中（见第 2 章），X 射线源（如自由电子激光）发射的光子被样品散射（和/或吸收）。在荧光显微术中（见第 1 章或第 7 章），标记分子受激发脉冲激发，并以一定概率发射光子。这两个例子具有光成像中广泛情形的典型特征：相干 X 射线成像一方面有仅由少数光子组成的单分子衍射数据 [1]，另一方面有可从单个样品收集数百万光子的全息实验 [2]；在荧光显微术中，由于漂白效应，每个标记物的光子数本质上限于几百或几千，而时间分辨测量中每个时间步只有少数几个光子 [3]。类似限制出现在相关成像模式中，包括基于福斯特共振能量转移（FRET）或金属诱导能量转移（MIET）的方法，见第 8 章或 [4, 5]。虽不在纳米尺度成像语境中，天体物理成像在统计上相关：其观测时间从而光子数原则上没有先验上限，但为避免严重运动模糊，实际限于几分钟，见 [6, 7]。还提到正电子发射层析成像（PET），其发射光子总数应尽可能小以最小化患者辐射剂量 [8]。在所有这些应用中，被探测光子也可能来自不期望的背景，其性质强烈依赖实验装置，给观测增加额外噪声。

本章目的是概述从统计角度对光子成像数据进行建模的原型方法，基础是光子观测的物理建模。所考虑典型成像装置示于图 4.1。

假设成像过程由探测器界面处的潜在光子强度 $lambda: Omega times [0, T] -> [0, oo)$ 描述，其中 $Omega$ 是观测的空间域（可为二维或三维），$T$ 为总观测时间。把发射光子编号为 $1, dots, N$，其具体探测位置与时间记为 $(xi_i, t_i) in Omega times [0, T]$。对给定（可测）子集 $A subset Omega$ 与时间区间 $I subset [0, T]$，记 $Y(A times I) := sum_(1 <= i <= N) 1_(xi_i in A, t_i in I)$ 为在 $I$ 期间于 $A$ 中观测到的光子数。由 $lambda$ 的定义，$A times I$ 中探测到的期望光子数为

#eqn("4.1")[$ EE[Y(A times I)] = integral_I integral_A lambda(y, t) dif y dif t. $]

#noind[注意这包括所有探测到的光子，也包含所有背景贡献。始终假设 $lambda >= 0$，确保 (4.1) 中积分有定义（但可能为 $oo$）。]

全章讨论取决于物理测量装置的观测 $Y$ 分布统计模型。假设 $lambda$ 已知，因为推导或估计 $lambda$ 及/或由 $lambda$（隐式）描述的其他模型参数是其他章节的主题（见第 5 章或第 11 章）。

#figfile("4.1", [成像过程示意：源发射光子，经光学系统映射到（分箱的）探测界面 $Omega$；时刻 $t$ 的潜在光子强度 $lambda(dot, t)$ 由具体成像装置物理决定，用于对探测信号作统计建模。], width: 86%)

== 测量器件

依所用光子探测传感器类型，已有不同光子成像模型。所有测量装置的一个共同点是观测空间域 $Omega$ 被离散为探测器区域，即所谓箱（bin）；假设所有箱上的探测器物理性质相同，箱中心为 $x in Xi$，$Xi$ 为所有箱中心集合。若用 CCD 相机探测，所有箱（传感器像素）可同时观测，如多数相干 X 射线实验或天体物理成像；PET 需要由多个围绕患者的光电倍增管（PMT）组成的层析装置（见 [9]）；共聚焦荧光显微术中最广泛使用的探测器基于雪崩光电二极管，一次只能测量一个箱中的光子，因此观测域 $Omega$ 通常通过快速物理移动样品（或探测器）扫描，也可测量时间同时光子，但需要不同实验装置（见 [10]）。

多数光子探测器依赖光电效应：入射光子以一定概率（量子效率）在探测器表面释放光电子。由于单电子不能可靠探测，信号通常由电子倍增系统级联放大，这由于倍增步骤的随机性引入额外噪声。另一复杂因素是死时间：探测装置的死时间指（激活后）无法记录另一事件的时间间隔，可因测量间导体再充电或模数转换与数据存储造成的时间延迟而产生。不同探测器统计细节见 [11, 第 12 章]。

== 结构与记号

本章余下部分以不同精度建立和讨论图 4.1 右半部分的模型。模型选择主要取决于探测光子总数以及随机产生光子的空间、时间依赖结构。先介绍泊松模型，它众所周知且对许多应用最常见；在独立性假设下可立即由 (4.1) 导出，这解释了它在光子成像中的广泛使用（见综述 [7, 12] 及其参考文献）。但若须在小时间尺度计数光子，或独立性不成立，则需要更精细建模。此时转向伯努利与二项模型，并讨论它们与前文泊松模型的相容程度；最后转向大计数率情形，由渐近正态性得到高斯模型。讨论不同基础模型的差异与共性，指出何种情形应使用何种模型，并与本书不同例子联系，论证假设是否满足。

引入本章基本记号。始终假设观测 $y$ 是随机变量 $Y$ 的实现，记 $PP$ 为关于该随机对象的概率，$EE$、$VV$ 分别为关于 $PP$ 的期望与方差。字母 $cal(P)$、$cal(B)$、$cal(N)$ 分别表示下文引入的泊松、二项与正态分布。随机变量始终用大写字母 $X, X_i, Z$ 等表示；若写 i.i.d. 表示随机变量序列 $X_1, X_2, dots$ 独立同分布。

= 泊松建模

假设有一个完美光子探测器，能记录到达某箱的所有发射光子的各自到达时间而不漏任何一个。暂聚焦单个箱以避免记号困难。此时总收集光子数常可建模为泊松分布。若随机变量 $X$ 服从参数（强度）$mu >= 0$ 的泊松律：

#eqn("4.1b")[$ PP[X = j] = (mu^j)/(j!) exp(-mu), quad j in NN_0. $]

#noind[记 $X tilde cal(P)(mu)$。以下关于点过程的基本定理解释了为何建模光子计数时泊松分布常出现：]

*定理 4.1*　假设观测到随机数 $N$ 个光子，到达时间为随机 $0 <= t_1 < dots < t_N <= T$，使得：(a) 对任意互不相交区间 $I_1, dots, I_n subset [0, T]$，对应 $I_i$ 期间观测光子数的随机变量 $sum_(1 <= k <= N) 1_(t_k in I_i)$（$1 <= i <= n$）独立；(b) 存在 $[0, T]$ 上可积函数 $mu$，使对任意 $0 <= a < b <= T$ 有

#eqn("4.1c")[$ EE[sum_(1 <= k <= N) 1_(a <= t_k <= b)] = integral_a^b mu(t) dif t. $]

#noind[则在所有 $0 <= a < b <= T$ 下，时间 $a$ 与 $b$ 之间观测光子数服从参数为 $integral_a^b mu(t) dif t$ 的泊松分布：]

#eqn("4.1d")[$ sum_(1 <= k <= N) 1_(a <= t_k <= b) tilde cal(P)(integral_a^b mu(t) dif t). $]

#noind[证明见 [13, 定理 1.11.8]。在概率论意义上，该定理表明：若上述假设满足，点过程 $X := sum_(i=1)^N delta_(t_i)$（$delta_t$ 为 $t$ 处狄拉克测度）是强度为 $mu$ 的泊松点过程。]

讨论这些假设。条件 (b) 是整个建模过程 (4.1) 的基础，似普遍成立。条件 (a) 中到达时间的时间独立更关键，但在光子来自高强度源的许多成像模式（包括相干 X 射线成像）中（至少近似）合理。不过若光子来自荧光标记，隐藏内部态、不同荧光团在小时间与空间尺度上的能量转移（如 FRET）或探测器死时间都可能破坏时间独立性。

若时间独立性成立，定理 4.1 表明：在箱 $B_x$ 中直到时刻 $t in [0, T]$ 收集的光子数 $Y_(x,t)$ 自然可用强度为 $integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau$ 的泊松随机变量建模。于是得到：

*泊松模型*　设观测空间域 $Omega$ 离散为箱 $B_x$，中心 $x in Xi$。假设观测由随机变量场 $Y_t := (Y_(x,t))_(x in Xi)$ 给出，使得

#eqn("4.2")[$ Y_(x,t) tilde cal(P)(integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau), quad x in Xi, t in [0, T] $]

#noind[对某强度函数 $lambda >= 0$ 成立。]

这是许多覆盖不同应用的流行模型的基础，例如 PET（见 Vardi 等 [9]）、天文学与荧光显微术（见 Bertero 等 [7] 或 Hohage 与 Werner [12]），或 Snyder 等 [14, 15] 对 CCD 相机的更精细模型。

注意目前假设所有到达光子都被探测器收集，但由于若干物理限制这永远不会成立，见图 4.2。具体效率强烈依赖装置且变化很大。除不同探测器量子效率不同外，探测器也可能不覆盖整个 $Omega$ 或有死区（如各元件间界面），造成测量光子损失，从而使随机变量 $Y_(x,t)$ 统计稀疏化。此时实际观测随机变量可写为

#eqn("4.3")[$ Y_(x,t) = sum_(i=1)^(Y_(x,t)) X_i, $]

#noind[其中伯努利随机变量 $X_i$ 成功概率 $eta_i in [0, 1]$，每个 $X_i$ 指示第 $i$ 个光子是否被探测。若进一步每个光子的稀疏化独立同分布，即 $X_i tilde cal(B)(1, eta)$，则泊松律 (4.2) 中只有参数改变，分布结构不变。更准确地说，此时有（见附录）]

#eqn("4.3b")[$ Y_(x,t) tilde cal(P)(eta integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau). $]

#noind[因此，只要稀疏化对每个光子独立，探测器不完美性可视为用效率因子 $eta in (0, 1]$ 缩放潜在光子强度 $lambda$。与图 4.1 一致，以下可假设建模 $lambda$ 时所有造成稀疏化的物理过程都已处理。]

除这种独立稀疏化外，许多成像模式中另一个重要问题是所用探测器的死时间 $Delta t$。死时间依探测器类型差异很大，但通常在纳秒范围。若光子在时刻 $t in [0, T)$ 到达，探测器只能记录在 $t + Delta t$ 之后到达的下一个光子。注意只要 $Delta t > 0$，整个测量期间最多探测 $T\/Delta t$ 个光子，这与 (4.2) 矛盾，因为此时 $PP(Y_(x,T) > T\/Delta t) = 0$。对探测光子总数的这种上限会关键性地改变分布，例如可由附录中证明的以下事实看出：

*定理 4.2*　固定 $x in Xi$，设 $I_1, dots, I_m$ 为 $[0, T]$ 分解为互不相交区间，记 $X_i$ 为 $I_i$ 期间箱 $B_x$ 中观测光子数。假设模型 (4.2) 且 $X_1, dots, X_m$ 独立。则在给定 $Y_(x,T) = N$ 条件下，$(X_1, dots, X_m)$ 的条件分布为参数 $N$、概率向量 $(p_1, dots, p_m)$ 的多项分布，其中

#eqn("4.3c")[$ p_i = (integral_(I_i) integral_(B_x) lambda(y, tau) dif y dif tau)/(integral_0^T integral_(B_x) lambda(y, tau) dif y dif tau). $]

#noind[换言之，定理 4.2 表明：给定总光子数后，单个光子的到达时间行为像强度为 $tau -> integral_(B_x) lambda(y, tau) dif y$ 的伯努利过程。这说明对总光子数取条件会在不同时间区间计数之间引入依赖结构。因此若 $Delta t$ 不可忽略，时间独立性不再成立，泊松律受损，需要不同建模方法。]

#figfile("4.2", [探测器界面处的统计光子稀疏化：到达探测平面的光子可因多种原因未被探测，例如未能释放光电子、错过探测器箱灵敏区，或在先前记录光子造成的死时间内到达。], width: 86%)

= 伯努利建模

要测量入射光子的时间结构，上述计数不够。此时在（短）时间帧内连续计数光子。假设时间测量过程的离散化足够精细，使泊松模型背后的时间聚合不再适用。用（等距）时间帧描述：它们是连续等长区间 $I_1, I_2, dots, I_n subset [0, T]$，长度 $delta > 0$，选择使任意区间内每个箱 $B_x$ 观测到一个以上光子的概率足够接近 0，且间隔等待时间 $epsilon > 0$ 以忽略死时间。此时以下模型是合理近似：

*伯努利模型*　对 $x in Xi$ 与 $1 <= i <= n$，指示 $I_i$ 期间是否有光子到达箱 $B_x$ 的随机变量 $Y_(x,i)$ 服从伯努利分布

#eqn("4.4")[$ Y_(x,i) tilde cal(B)(1, p_(x,i)), $]

#noind[成功概率]

#eqn("4.5")[$ p_(x,i) approx integral_(I_i) integral_(B_x) lambda(y, tau) dif y dif tau. $]

#noind[如前所述，探测器几乎不会计数所有到达光子，造成 (4.3) 中的统计稀疏化。若稀疏化与光子到达独立，则得 $Y_(x,i) tilde cal(B)(1, eta dot p_(x,i))$，其中 $eta$ 为入射光子被探测概率；这立即由 $X dot Z tilde cal(B)(1, p p')$ 得出（若 $X tilde cal(B)(1, p)$ 与 $Z tilde cal(B)(1, p')$ 独立）。]

许多成像装置难以存储整个时间序列 $Y_(x,i)$（如内存限制）。例子包括共聚焦、STED 或 4Pi 荧光显微装置，或相干 X 射线成像，其中短时间观测到数百万光子，需要不合理精细的时间离散化。但其他例子如 SMS 显微术，时间结构可能重要（例如调整时间漂移，见 [16, 17]），因而须使用上述模型的大部分数据。若时间依赖性不太重要，只需在比 $delta$ 大的某区间 $I subset [0, T]$ 内计数光子到达，即考虑 $Y_(x,I) := sum_(I_i subset I) Y_(x,i)$。$Y_(x,I)$ 的分布强烈依赖 $Y_(x,i)$ 的时间依赖结构。若它们独立且所有 $1 <= i <= n$ 有 $p_(x,i) equiv p_x$，则得二项模型：

*二项模型*　对 $x in Xi$ 与 $I subset [0, T]$，$I$ 期间中心在 $x$ 的箱中观测光子数为

#eqn("4.6")[$ Y_(x,I) tilde cal(B)("#" {I_i subset I}, p_x) $]

#noind[其中所有 $1 <= i <= n$ 有 $p_(x,i) equiv p_x$，且 $p_(x,i)$ 如 (4.5)。]

注意若对稀疏化观测 $Y_(x,i)$ 类似处理，得 $Y_(x,I) tilde cal(B)("#" {I_i subset I}, eta p_x)$，即 (4.6) 的典范稀疏化，见 [18]。$Y_(x,i)$ 的独立性与光子源密切相关，如上讨论。若 $epsilon >= Delta t$，探测器死时间不再影响时间依赖结构。第二个假设 $p_(x,i) equiv p_x$ 等价于潜在光子源平稳，这也取决于成像模式；例如若冻干样品成像足够快，该假设合理。

除时间依赖外，随机变量场也可有空间依赖结构。许多模式中不同像素或体素 $x$ 的随机变量独立，但在足够小尺度上可能因分子间能量转移等出现依赖。

== 小数定律

二项分布在某些情形可用泊松分布近似，这是众所周知的基本事实。本节讨论它如何联系初始泊松建模 (4.2) 与前文伯努利建模 (4.6)。为此回顾所谓小数定律，用 Le Cam 定理 [19] 表述。暂略去对 $x$ 的依赖，只考虑对应固定箱的单个二项随机变量。

*定理 4.3（小数定律）*　设 $X_1, dots, X_m$ 独立且服从成功概率 $q_1, dots, q_m$ 的伯努利分布。则 $X := X_1 + dots + X_m$ 的分布可用 $cal(P)(lambda_m)$ 近似，$lambda_m = -sum_(i=1)^m log(1 - q_i)$。更准确地说，

#eqn("4.7")[$ sum_(k=0)^oo |PP[X = k] - (lambda_m^k)/(k!) exp(-lambda_m)| <= 2 sum_(i=1)^m (log(1 - q_i))^2. $]

#noind[教材式证明见 [20, 定理 5.1]。图 4.3 可视化小数定律。注意 (4.7) 右端界可用 $log(1 - x) <= -x$ 简化，结果为 $sum_(i=1)^m q_i^2$。另见 [21, 命题 4.3 与 4.4]，其中给出左端用 $k$ 上确界而非求和的界。定理 4.3 可以更差上界为代价推广到相依伯努利随机变量，见 [20, 定理 5.5]。]

该定律的经典例子是所有 $1 <= i <= m$ 有 $q_i equiv q_m$，且 $q_m dot m$ 收敛到某 $lambda > 0$，即 $q_m tilde 1\/m$。此时对小 $x$ 用 $log(1 - x) approx -x$，得 $lambda_m approx m q_m -> lambda$，且 $2 sum_(i=1)^m (log(1 - q_i))^2 approx 2 sum_(i=1)^m q_i^2 = 2 m q_m^2 tilde 1\/m -> 0$（$m -> oo$），即 $X$ 的二项分布快速收敛到参数 $lambda$ 的泊松分布。

另一方面，若成功概率 $q_i equiv q in (0, 1)$ 固定，(4.7) 右端发散。这符合直觉，因为此时应期待收敛到正态分布（参较下文第 4.4.1 节）。这也与增长参数 $lambda_m = -m log(1 - q)$ 的泊松分布收敛到正态分布一致（参较下文第 4.4.2 节）。

现在比较由定理 4.3 与 (4.2) 得到的两个泊松律。按 (4.4)，观测是成功概率

#eqn("4.7b")[$ p_(x,i) approx integral_(I_i) integral_(B_x) lambda(y, tau) dif y dif tau $]

#noind[的二项随机变量，这里用了观测到一个以上光子的概率接近 0。因此若记 $I_m$ 中最大时间为 $t_m$，再次用 $log(1 - x) approx -x$，则直到 $t_m$ 观测的光子数近似泊松分布，参数 $lambda_(x,m) = p_(x,1) + dots + p_(x,m) approx integral_0^(t_m) integral_(B_x) lambda(y, tau) dif y dif tau$（忽略等待时间）。这与 (4.2) 良好一致。按 (4.7)，该近似误差界为]

#eqn("4.7c")[$ 2 sum_(i=1)^m (log(1 - p_(x,i)))^2 <= 2 lambda_(x,m) max_(1 <= i <= m) p_(x,i) <= C max_(1 <= i <= m) |I_i|, $]

#noind[表明只要时间离散足够细它就有效。]

#figfile("4.3", [小数定律。a：50 个 $q_i = 0.1$ 的伯努利变量之和的概率及相应泊松近似 $lambda = -50 log(0.9) approx 5$。b：随 $m$ 增大、$q_i := 5\/m$ 时定理 4.3 中 (4.7) 左端及相应上界（右端）。], width: 86%)

= 高斯建模

== 作为二项模型的近似

除泊松近似外，众所周知二项模型在适当情形也可用高斯模型近似。从伯努利模型 (4.4) 出发，假设所有 $Y_(x,i)$ 独立且 $p_(x,i) equiv p_x$。若关心箱 $x$ 中总计数 $Y_x := sum_(i=1)^n Y_(x,i)$，de Moivre–Laplace 定理指出

#eqn("4.8")[$ (Y_x - n p_x)/sqrt(n p_x (1 - p_x)) -> Z quad "当" n -> oo $]

#noind[依分布收敛，其中 $Z tilde cal(N)(0, 1)$ 服从标准正态分布。注意 $(Y_x - n p_x)\/sqrt(n p_x (1 - p_x))$ 正是总计数 $Y_x$ 的中心化标准化版本。这表明若 $n$ 足够大，$Y_x$ 的分布可用均值 $n p_x$、方差 $n p_x (1 - p_x)$ 的高斯分布近似。这给出第一个高斯模型：]

*高斯模型 I*　对每个 $x in Xi$，直到时间 $T$ 在中心 $x$ 的箱中观测光子数为

#eqn("4.9")[$ Y_x tilde cal(N)(n p_x, n p_x (1 - p_x)) $]

#noind[其中 $n = n(T) tilde T\/delta$，$delta$ 为各时间帧长度。]

(4.8) 的收敛速度可更精确。例如 Berry–Esseen 定理的特殊情形给出

#eqn("4.10")[$ sup_(y in RR) |PP[(Y_x - n p_x)/sqrt(n p_x (1 - p_x)) <= y] - Phi(y)| < (sqrt(10) + 3)/(6 sqrt(2 pi)) (p_x^2 + (1 - p_x)^2)/sqrt(n p_x (1 - p_x)), $]

#noind[其中 $Phi$ 为 $cal(N)(0, 1)$ 分布函数，即]

#eqn("4.10b")[$ Phi(y) = 1/sqrt(2 pi) integral_(-oo)^y exp(-x^2/2) dif x. $]

#noind[事实上 (4.10) 右端常数不能改进 [22]。该定理解释是：只要 $n p_x (1 - p_x) > 9$，导致模型 (4.9) 的近似就合理，此时 (4.10) 右端至多为 $(sqrt(10) + 3)\/(18 sqrt(2 pi)) approx 0.137$。]

若成功概率 $p_(x,i)$ 随 $i$ 变化，de Moivre–Laplace 定理 (4.8) 不能直接应用。但在一定条件下仍可通过 Lindeberg 中心极限定理（见 [23]）导出形如 (4.9) 的近似高斯模型：即使 $Y_(x,i)$ 非独立同分布，和 $Y_x$ 经中心化标准化后仍依分布收敛到 $cal(N)(0, 1)$。这启发第二个高斯模型：

*高斯模型 II*　对每个 $x in Xi$，直到时间 $T$ 在中心 $x$ 的箱中观测光子数为

#eqn("4.11")[$ Y_x tilde cal(N)(sum_(i=1)^n p_(x,i), sum_(i=1)^n p_(x,i)(1 - p_(x,i))). $]

#noind[注意若 $Y_(x,i)$ 相依，依赖类型很大程度决定中心极限定理是否仍成立（极限方差不同），见 [24] 或 [25–27] 对混合序列、[28] 对鞅差序列的讨论，仅举两大类例子。]

== 作为泊松模型的近似

泊松模型 (4.2) 也可用高斯模型近似。这依赖泊松分布无限可分：只要 $X tilde "Poi"(mu)$，对任意 $n in NN$，$X$ 可表示为 $X = X_1 + dots + X_n$，其中 $X_1, dots, X_n tilde "Poi"(mu\/n)$。因此中心极限定理表明

#eqn("4.11b")[$ (X - mu)/sqrt(mu) -> Z, quad "当" mu -> oo $]

#noind[其中 $Z tilde cal(N)(0, 1)$。一般 Berry–Esseen 定理也可用于界定用 $Z$ 近似 $(X - mu)\/sqrt(mu)$ 的误差，得到（另见 [29]）]

#eqn("4.12")[$ sup_(y in RR) |PP[(X - mu)/sqrt(mu) <= y] - Phi(y)| < 5/(2 sqrt(mu)). $]

#noind[因此若 $mu$ 足够大，$X$ 的分布可用均值与方差均为 $mu$ 的高斯分布近似。若假设 $Y_(x,t)$ 满足 (4.2) 且当 $t -> oo$ 时 $integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau -> oo$，上述推理给出另一高斯模型：]

*高斯模型 III*　对每个 $x in Xi$，直到时间 $t$ 在中心 $x$ 的箱中观测光子数为

#eqn("4.13")[$ Y_(x,t) tilde cal(N)(integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau, integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau). $]

== 比较

简要比较高斯模型 I–III（(4.9)、(4.11)、(4.13)）。(4.11) 是 (4.9) 对非相同成功概率 $p_(x,i)$ 的推广；若 $p_(x,i)$ 与 $i$ 无关，二者一致。比较 (4.11) 与 (4.13)，回忆先前计算 $p_(x,1) + dots + p_(x,n) = integral_0^(t_n) integral_(B_x) lambda(y, tau) dif y dif tau -> oo$，其中 $t_n$ 为子区间 $I_n$ 中最大时间。因此 (4.11) 与 (4.13) 仅在方差上相差因子 $1 - p_(x,i)$，通常很小。因此三个高斯模型良好一致，可把 (4.13) 视为最简单且应使用的模型。

== 稀疏化

计入前面讨论的探测效率 $eta in [0, 1]$，会得到类似 (4.9)、(4.11)、(4.13) 的模型，唯一区别是 $p_x$、$p_(x,i)$ 或 $lambda$ 乘以 $eta$。在此意义上，泊松或二项模型的典范稀疏化也延续到高斯模型。

== 方差稳定化

高斯模型 I–III 中方差总是不均匀，这妨碍用标准方法作数据分析并造成进一步困难。可通过方差稳定化克服。最流行的选择是著名的 Anscombe 变换，它应用于泊松模型 (4.2)，渐近得到方差为 1 的正态分布。它基于以下结果（见 [30, 引理 1]）：

*引理 4.1（Anscombe 变换）*　设 $mu > 0$，$Y tilde cal(P)(mu)$ 为泊松随机变量。则对所有 $c >= 0$ 有

#eqn("4.14b")[$ EE[2 sqrt(Y + c)] = 2 sqrt(mu) + (4 c - 1)/(4 sqrt(mu)) + O(1/mu^(3/2)), $]

#eqn("4.14c")[$ VV[2 sqrt(Y + c)] = 1 + (3 - 8 c)/(8 mu) + O(1/mu^2). $]

#noind[由此可知 $c = 3\/8$ 确保 $2 sqrt(Y + c)$ 的方差直到二阶不再依赖参数 $mu$；为减小偏差，$c = 1\/4$ 是最佳选择。此外，把该结果应用于 (4.2) 泊松模型给出第四个高斯模型：]

*高斯模型 IV*　对每个 $x in Xi$，记直到时间 $t$ 中心在 $x$ 的箱中观测光子数为 $Y_(x,t)$。假设

#eqn("4.14")[$ 2 sqrt(Y_(x,t) + 3/8) tilde cal(N)(2 (integral_0^t integral_(B_x) lambda(y, tau) dif y dif tau)^(1\/2), 1) $]

#noind[对每个 $x in Xi$ 成立。]

强调模型 (4.14) 在统计学中的重要性：当总光子数（从而参数 $t$）趋于 $oo$ 时，它在严格意义上等价于前文泊松模型 (4.2)（见 [31–33]）。

= 结论

本章以不同精度介绍光子成像装置的模型。最常见基本的泊松模型 (4.2) 只要可忽略时间依赖且探测器无显著死时间就准确；若每个箱观测光子数足够大，则可用高斯模型 (4.13)。若存在显著时间依赖，应改用时间分辨单个光子到达的伯努利模型 (4.4) 或由此得到的二项模型 (4.6)。

图 4.4 概述前述各种成像技术的合适模型选择。

在荧光显微术中，逐像素扫描样品的 STED 方法每个荧光标记记录约 10–100 个光子；由于时间依赖性低，属于二项或泊松模型范围 [3]。尽管低强度区每箱只能收集几个光子，高斯近似看似可疑，但它已借助方差稳定化技术成功应用 [34]。分析 STORM/PALM 数据时使用全部建模方法：单帧含单个或几个光子的斑点及弱时间依赖，需要伯努利、二项或泊松模型，而高斯近似成功用于漂移与旋转校正 [17]。FRET/MIET 成像高度依赖荧光标记间相互作用，破坏时间独立性，使伯努利模型成为首选；若计数更多光子，也可用二项模型 [4, 5]。

伯努利模型范围内的另一例子是三光子相关技术（见第 16 章），用飞秒 X 射线脉冲探测分子结构，产生大量仅含少数光子的图像，其中只使用三元组；基于该图像序列的推断还因目标分子旋转而复杂 [1]。

X 射线衍射成像也允许一整组模型。乍看高斯模型足够，因为总共收集数百万光子；但依具体装置，光子强度 $lambda$ 在探测区上可能强烈变化。若在近场区域成像（如许多 X 射线显微装置），低强度区光子数比高强度区低约一个数量级，仍可用高斯模型。远场方法相反：高强度箱可收集 $10^4$ 个光子，低强度区只有少数几个光子，表明二项和/或泊松模型更合适 [12]。

#figfile("4.4", [不同成像方法的可行模型选择概览；灰色标出与各方法对应的 SFB 755 项目。], width: 88%)

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　感谢 Simon Maretzke、Tim Salditt 与 Britta Vinçon 的有益意见。
]

= 附录：泊松稀疏化

设 $mu > 0$、$eta in (0, 1)$，假设 $Y tilde cal(P)(mu)$，$X_1, X_2, dots tilde cal(B)(1, eta)$ 独立。$Y$ 的 $eta$-稀疏化定义为

#eqn("4.14d")[$ tilde(Y) := sum_(i=1)^Y X_i. $]

#noind[下面证明 $tilde(Y)$ 的分布仍为泊松，但参数为 $eta dot mu$。为此注意 $tilde(Y) = k$ 的概率等于对所有 $Y = l$ 且前 $l$ 个 $X_i$ 中恰有 $k$ 个为 1 的概率求和：]

#eqn("4.14e")[$ PP[tilde(Y) = k] = sum_(l=k)^oo PP[Y = l, sum_(i=1)^l X_i = k] = sum_(l=k)^oo PP[Y = l] PP[sum_(i=1)^l X_i = k], $]

#noind[由独立性。代入 $Y$ 的泊松分布与 $sum_(i=1)^l X_i$ 的二项分布：]

#eqn("4.14f")[$ PP[tilde(Y) = k] &= sum_(l=k)^oo (mu^l)/(l!) exp(-mu) binom(l, k) eta^k (1 - eta)^(l-k) \
  &= (exp(-mu))/(k!) (eta mu)^k sum_(l=k)^oo (mu(1 - eta))^(l-k)/((l-k)!) \
  &= (exp(-mu))/(k!) (eta mu)^k exp(mu(1 - eta)) \
  &= ((eta mu)^k)/(k!) exp(-mu eta), $]

#noind[证明 $tilde(Y) tilde cal(P)(eta mu)$。]

= 附录：条件泊松过程

假设观测到随机数 $N$ 个光子，到达时间随机为 $0 <= t_1 < dots < t_N <= T$，使时间 $a$ 与 $b$ 之间光子数对固定函数 $mu >= 0$ 服从参数 $integral_a^b mu(t) dif t$ 的泊松分布。给定 $[0, T]$ 分解为互不相交区间 $I_1, dots, I_m$，记

#eqn("4.14g")[$ Y_i := sum_(1 <= j <= N) 1_(t_j in I_i), quad 1 <= i <= m $]

#noind[为 $I_i$ 期间观测光子数。再假设 $Y_1, dots, Y_m$ 独立。下面证明给定 $N = n$ 时 $(Y_1, dots, Y_m)$ 的条件分布为参数 $n$、概率向量 $(p_1, dots, p_m)$ 的多项分布，其中]

#eqn("4.14h")[$ p_i = (integral_(I_i) mu(t) dif t)/(integral_0^T mu(t) dif t). $]

#noind[为此设 $n_1, dots, n_m in NN_0$ 使 $sum_(i=1)^m n_i = n$。则]

#eqn("4.14i")[$ PP[Y_1 = n_1, dots, Y_m = n_m | N = n] &= (PP[Y_1 = n_1, dots, Y_m = n_m, N = n])/(PP[N = n]) \
  &= (product_(i=1)^m [exp(- integral_(I_i) mu(t) dif t) 1/(n_i!) (integral_(I_i) mu(t) dif t)^(n_i)])/(exp(- integral_0^T mu(t) dif t) 1/(n!) (integral_0^T mu(t) dif t)^n) \
  &= n! product_(i=1)^m (p_i^(n_i))/(n_i!), $]

#noind[即证。]

#refhead()
#refs-list(
  [1. von Ardenne, B., Mechelke, M., Grubmüller, H.: Structure determination from single molecule x-ray scattering with three photons per image. Nat. Commun. *9*, 2375 (2018)],
  [2. Bartels, M., Krenkel, M., Haber, J., Wilke, R.N., Salditt, T.: X-ray holographic imaging of hydrated biological cells in solution. Phys. Rev. Lett. *114*, 048103 (2015)],
  [3. Aspelmeier, T., Egner, A., Munk, A.: Modern statistical challenges in high-resolution fluorescence microscopy. Annu. Rev. Stat. Appl. *2*, 163–202 (2015)],
  [4. Graen, T., Hoefling, M., Grubmüller, H.: Amber-dyes: Characterization of charge fluctuations and force field parameterization of fluorescent dyes for molecular dynamics simulations. J. Chem. Theory Comput. *10*(12), 5505–5512 (2014)],
  [5. Michalet, X., Weiss, S., Jäger, M.: Single-molecule fluorescence studies of protein folding and conformational dynamics. Chem. Rev. *106*(5), 1785–1813 (2006)],
  [6. Adorf, H.M.: Hubble space telescope image restoration in its fourth year. Inverse Probl. *11*(4), 639 (1995)],
  [7. Bertero, M., Boccacci, P., Desiderà, G., Vicidomini, G.: Image deblurring with Poisson data: from cells to galaxies. Inverse Probl. *25*(12), 025004 (2009)],
  [8. Sawatzky, A., Brune, C., Wubbeling, F., Kosters, T., Schafers, K., Burger, M.: Accurate em-tv algorithm in pet with low snr. In: 2008 IEEE Nuclear Science Symposium Conference Record, pp. 5133–5137 (2008)],
  [9. Vardi, Y., Shepp, L.A., Kaufman, L.: A statistical model for positron emission tomography. J. Am. Stat. Assoc. *80*(389), 8–37 (1985)],
  [10. Ta, H., Keller, J., Haltmeier, M., Saka, S.K., Schmied, J., Opazo, F., Tinnefeld, P., Munk, A., Hell, S.W.: Mapping molecules in scanning far-field fluorescence nanoscopy. Nat. Commun. *6*, 7977 (2015)],
  [11. Pawley, J. (ed.): Handbook of Biological Confocal Microscopy. Springer (2006)],
  [12. Hohage, T., Werner, F.: Inverse problems with poisson data: statistical regularization theory, applications and algorithms. Inverse Probl. *32*, 093001 (2016)],
  [13. Kerstan, J., Matthes, K., Mecke, J.: Infinitely divisible point processes. Wiley Series in Probability and Mathematical Statistics. Wiley (1978)],
  [14. Snyder, D.L., Helstrom, C.W., Lanterman, A.D., White, R.L., Faisal, M.: Compensation for readout noise in CCD images. J. Opt. Soc. Am. *12*(2), 272–283 (1995)],
  [15. Snyder, D.L., White, R.L., Hammoud, A.M.: Image recovery from data acquired with a charge-coupled-device camera. J. Opt. Soc. Am. *10*(5), 1014–1023 (1993)],
  [16. Geisler, C., Hotz, T., Schönle, A., Hell, S.W., Munk, A., Egner, A.: Drift estimation for single marker switching based imaging schemes. Opt. Express *20*(7), 7274–7289 (2012)],
  [17. Hartmann, A., Huckemann, S., Dannemann, J., Laitenberger, O., Geisler, C., Egner, A., Munk, A.: Drift estimation in sparse sequential dynamic imaging, with application to nanoscale fluorescence microscopy. J. Roy. Stat. Soc. Ser. B *78*(3), 563–587 (2016)],
  [18. Harremoës, P., Johnson, O., Kontoyiannis, I.: Thinning and the law of small numbers. In: IEEE International Symposium on Information Theory, 2007. ISIT 2007, pp. 1491–1495. IEEE (2007)],
  [19. Le Cam, L.: An approximation theorem for the poisson binomial distribution. Pac. J. Math. *10*(4), 1181–1197 (1960)],
  [20. den Hollander, F.: Probability Theory: The Coupling Method (2012)],
  [21. Novak, S.Y.: Extreme value methods with applications to finance. Monographs on Statistics and Applied Probability, vol. 122. CRC Press, Boca Raton, FL (2012)],
  [22. Schulz, J.: The optimal berry-esseen constant in the binomial case. Ph.D. thesis, University of Trier (2016)],
  [23. Billingsley, P.: Probability and Measure. Wiley (2008)],
  [24. Peligrad, M.: On the central limit theorem for triangular arrays of φ-mixing sequences. In: Asymptotic Methods in Probability and Statistics (Ottawa, ON, 1997), pp. 49–55. North-Holland, Amsterdam (1998)],
  [25. Bradley, R.C.: Introduction to Strong Mixing Conditions, vol. 1. Kendrick Press, Heber City, UT (2007)],
  [26. Bradley, R.C.: Introduction to Strong Mixing Conditions, vol. 2. Kendrick Press, Heber City, UT (2007)],
  [27. Bradley, R.C.: Introduction to Strong Mixing Conditions, vol. 3. Kendrick Press, Heber City, UT (2007)],
  [28. Shorack, G.R.: Probability for Statisticians. Springer Texts in Statistics. Springer (2000)],
  [29. Lane, J.A.: The Berry-Esseen bound for the Poisson shot-noise. Adv. Appl. Probab. *19*(2), 512–514 (1987)],
  [30. Brown, L., Cai, T.T., Zhang, R., Zhao, L., Zhou, H.: The root-unroot algorithm for density estimation as implemented via wavelet block thresholding. Probab. Theory Relat. Fields *146*(3–4), 401–433 (2010)],
  [31. Grama, I.: Gaussian approximation for nonparametric models. Tatra Mt. Math. Publ. *17*, 219–226 (1999)],
  [32. Grama, I., Nussbaum, M.: Asymptotic equivalence for nonparametric regression. Math. Methods Stat. *11*(1), 1–36 (2002)],
  [33. Ray, K., Schmidt-Hieber, J.: The le cam distance between density estimation, poisson processes and gaussian white noise. Math. Stat. Learn. *1*, 101–170 (2018)],
  [34. Frick, K., Marnitz, P., Munk, A.: Statistical multiresolution estimation for variational imaging: with an application in Poisson-biophotonics. J. Math. Imaging Vis. *46*(3), 370–387 (2013)],
)
]
