#import "../template.typ": *
#chap("12", "机器学习中的随机微分方程")

本章旨在概述前几章主题与概率机器学习概念之间的联系，重点放在高斯过程上——前几章已经熟悉这类随机过程。特别值得注意的是，线性 SDE 的解总是高斯过程。一个有趣的问题是：是否所有高斯过程都可以构造为 SDE 的解？答案是否定的，但可以非常接近。

在概率机器学习中，高斯过程（GP）回归（O’Hagan，1978；MacKay，1998；Rasmussen 和 Williams，2006）是一种概率范式：不用固定形式的参数模型（如多层感知机神经网络；Bishop，2006）做回归，而是在模型函数上放置高斯过程先验。高斯过程回归中的“学习”意味着计算以观测测量为条件的高斯过程后验；对未观测值的预测则意味着计算预测分布及其统计量。虽然这里只讨论回归问题，但类似地也可做高斯过程分类（Rasmussen 和 Williams，2006），只要在测量模型中使用 logit 或 probit 变换（关于与一般非高斯似然的联系，见 Nickisch 等，2018）。

事实证明，线性随机微分方程上的滤波与平滑或多或少等价于高斯过程回归。本章内容总结了 Solin（2016）关于（无穷维）卡尔曼滤波与 GP 回归之间联系的论述（进一步结果与分析参见 Hartikainen 和 Särkkä，2010，2011；Särkkä 和 Hartikainen，2012；Särkkä 等，2013）。此外，还讨论用 GP 回归学习漂移函数，以及潜势力模型和 SDE 轨迹上的 GP 回归。

== 高斯过程

高斯过程 $x(⋅)$ 是 $d$ 维输入空间上的随机函数。注意前几章我们始终假定输入 $bold(xi)$ 是一维时间 $t$，而这里允许多维输入。

#defblock("定义 12.1", [（高斯过程，GP）高斯过程 $x(⋅)$ 是定义在 $d$ 维输入 $bold(xi)$ 上的随机函数，使得任意有限个随机变量 $x(bold(xi)_1), x(bold(xi)_2), dots.c, x(bold(xi)_n)$ 的集合服从多维高斯分布。])

如第 6 章所见，线性 SDE 的解是具有高斯转移密度的马尔可夫过程，因此其有限维分布是高斯的，按上述定义就是高斯过程。$d > 1$ 的高斯过程有时也称为高斯场，但这里按机器学习中的常见做法（Rasmussen 和 Williams，2006）只称其为过程。

GP 通常通过如下核（协方差函数）形式定义（Rasmussen 和 Williams，2006）：
#eqn("12.1", $ x(⋅) tilde cal("GP")(m(⋅), C(⋅, ⋅)), $)
意味着 $x(⋅)$ 是均值函数与协方差函数分别为 $m(⋅)$ 与 $C(⋅, ⋅)$ 的高斯过程。均值函数与协方差函数也完全刻画高斯过程。

#defblock("定义 12.2", [（GP 的均值与协方差函数）高斯过程可用均值 $m(⋅)$ 与协方差函数（核）$C(⋅, ⋅)$ 定义：
#eqx[$m(bold(xi)) = E[x(bold(xi))], quad C(bold(xi), bold(xi)') = E[(x(bold(xi)) - m(bold(xi)))(x(bold(xi)') - m(bold(xi)'))^T].$]
任意有限个随机变量 $x(bold(xi)_1), dots.c, x(bold(xi)_n)$ 的联合分布于是为多维高斯：式 (12.3)（原书矩阵形式）。
])

尽管模型建立在依赖连续定义输入的函数之上，数据总是有限的，因而计算可在有限指标集上进行。机器学习中 GP 模型常被称为非参数模型，因为模型参数数量不固定，而随数据点数量展开。

数据或协方差函数中的特殊结构会引出有用的特例与表述，沟通 SDE 与 GP 回归的概念。

#defblock("定义 12.3", [（平稳高斯过程）若过程的均值为常数，且协方差函数具有形式
#eqx[$C(bold(xi), bold(xi)') = C(bold(xi) - bold(xi)'),$]
则称过程是平稳的或齐次的。平稳过程的协方差函数常只写成变量 $tau$ 的函数 $C(tau)$，这里形式上作了替换 $tau = bold(xi) - bold(xi)'$。])

具有平稳协方差函数的 GP 模型可用其谱密度表示。这源于 Bochner 定理（参见例如 Akhiezer 和 Glazman，1993；Da Prato 和 Zabczyk，2014）：任意正定函数可表示为正测度的傅里叶变换。若该测度有密度，则称为过程的谱密度。这一关系是协方差与谱密度的傅里叶对偶，即 Wiener–Khinchin 定理（第 6.6 节已见过）。矩阵形式为
#eqn("12.5", $ bold(S)(omega) = cal(F)[bold(C)(tau)] = integral bold(C)(tau) exp(-i omega^T tau) dif tau. $)

#defblock("定义 12.4", [（各向同性高斯过程）各向同性协方差函数具有形式
#eqx[$C(bold(xi), bold(xi)') = C(norm(bold(xi) - bold(xi)')),$]
即它只是两个输入向量距离的函数，意味着协方差既平移不变又旋转不变。])

#defblock("定义 12.5", [（可分离高斯过程）可分离协方差函数可改写为两个不共享输入的协方差函数之积。例如若 $bold(xi) = (xi_1, xi_2)$，则 $C(bold(xi), bold(xi)') = C_1 (xi_1, xi_1') C_2 (xi_2, xi_2')$ 是可分离的。])

== 高斯过程回归

在其最简单形式中，高斯过程回归（Rasmussen 和 Williams，2006）考虑根据从某未知标量函数
#eqn("12.7", $ y = x(bold(xi)) $)
观测到的有限样本 ${(bold(xi)_k, y_k) | k = 1, 2, dots.c, n}$，预测该函数在某些测试点 ${(bold(xi)_(ast, i), y_(ast, i)) | i = 1, 2, dots.c, m}$ 的取值。与参数回归中假设函数 $x(bold(xi); bold(theta))$ 的参数形式并估计参数 $bold(theta)$ 不同，这里假定函数 $x(⋅)$ 是零均值高斯过程（给定协方差函数 $C(⋅, ⋅)$）的一个样本。协方差函数的典型选择是平方指数（Rasmussen 和 Williams，2006）或指数二次（Álvarez 等，2012）协方差函数
#eqn("12.8", $ C(bold(xi), bold(xi)') = sigma^2 exp(-1/(2 ell^2) norm(bold(xi) - bold(xi)')^2). $)
注意，虽然该协方差函数的常见名称是“平方指数协方差函数”，但“指数二次协方差函数”是更具描述性的名称——毕竟 $exp(x)^2 = exp(2x)$，并不等于 $exp(x^2)$。

若把观测点向量记为 $bold(y)_o = (y_1, dots.c, y_n)^T$，测试点向量记为 $bold(y)_(ast) = (y_(ast, 1), dots.c, y_(ast, m))^T$，则由高斯假设，其联合分布为
#eqn("12.9", $ mat(bold(y)_o; bold(y)_(ast)) tilde cal(N)(mat(bold(0); bold(0)), mat(bold(C)_(o o), bold(C)_(ast o)^T; bold(C)_(ast o), bold(C)_(ast ast))), $)
其中 $[bold(C)_(o o)]_(i j) = C(bold(xi)_i, bold(xi)_j)$ 是观测点的联合协方差矩阵，$[bold(C)_(ast o)]_(i j) = C(bold(xi)_(ast, i), bold(xi)_j)$ 是测试点与观测点的互协方差，$[bold(C)_(ast ast)]_(i j) = C(bold(xi)_(ast, i), bold(xi)_(ast, j))$ 是测试点的联合协方差。给定观测值时测试点的条件分布是高斯的，利用高斯分布的计算规则可得测试点的最小均方估计，即条件均值：
#eqn("12.10", $ E[bold(y)_(ast) | bold(y)_o] = bold(C)_(ast o) bold(C)_(o o)^(-1) bold(y)_o. $)
相应高斯后验分布的协方差为
#eqn("12.11", $ "Cov"[bold(y)_(ast) | bold(y)_o] = bold(C)_(ast ast) - bold(C)_(ast o) bold(C)_(o o)^(-1) bold(C)_(ast o)^T. $)
式 (12.10)、(12.11) 适用于可假定观测值无误差、希望用观测值插值测试点值的应用。

在统计估计问题中，常假定测量不完美而受加性高斯噪声污染，即测量建模为
#eqn("12.12", $ y_k = x(bold(xi)_k) + epsilon_k, quad epsilon_k tilde cal(N)(0, sigma_n^2), $)
其中 $epsilon_k$ 是独立随机变量，先验独立于高斯过程 $x(⋅)$。现在关心在给定观测点 $bold(xi)_o = {bold(xi)_i | i = 1, 2, dots.c, n}$ 的测量时，计算“干净”函数 $x(⋅)$ 在一组测试点 $bold(xi)_ast = {bold(xi)_(ast, i) | i = 1, 2, dots.c, m}$ 处取值的最小均方估计。若把测试点处函数值向量记为 $bold(x)_ast = (x(bold(xi)_(ast, 1)), dots.c, x(bold(xi)_(ast, m)))^T$，则观测测量与测试点函数值的联合分布为
#eqn("12.13", $ mat(bold(y)_o; bold(x)_ast) tilde cal(N)(mat(bold(0); bold(0)), mat(bold(C)_(o o) + sigma_n^2 bold(I), bold(C)_(ast o)^T; bold(C)_(ast o), bold(C)_(ast ast))), $)
条件均值与协方差为
#eqn("12.14", $ E[bold(x)_ast | bold(y)_o] = bold(C)_(ast o)(bold(C)_(o o) + sigma_n^2 bold(I))^(-1) bold(y)_o, quad "Cov"[bold(x)_ast | bold(y)_o] = bold(C)_(ast ast) - bold(C)_(ast o)(bold(C)_(o o) + sigma_n^2 bold(I))^(-1) bold(C)_(ast o)^T. $)
该模型可容易推广到向量过程，包括 GP 中的先验均值函数，如式 (12.15)–(12.17)（原书），其中 $bold(O)_Sigma = bold(I) times.o bold(Sigma)$ 是以 $bold(Sigma)$ 为对角块的块对角矩阵。条件均值与协方差具有几乎相同的函数形式 (12.17)。

一种有用的解释是：前述方程实际上定义了后验高斯过程，其均值与协方差函数为
#eqn("12.18", $ hat(m)(bold(xi) | bold(y)_o) = m(bold(xi)) + bold(C)(bold(xi), bold(xi)_o') (bold(C)(bold(xi)_o, bold(xi)_o') + bold(O)_Sigma)^(-1)(bold(y)_o - bold(m)(bold(xi)_o)), $)
#eqx[$hat(C)(bold(xi), bold(xi)' | bold(y)_o) = bold(C)(bold(xi), bold(xi)') - bold(C)(bold(xi), bold(xi)_o')(bold(C)(bold(xi)_o, bold(xi)_o') + bold(O)_Sigma)^(-1) bold(C)^T (bold(xi)', bold(xi)_o').$]
这里撇号用于强调指标集如 $bold(xi)_o$ 与 $bold(xi)_o'$ 相互独立，矩阵由所有指标对构成。特别地，任意函数值 $x(bold(xi))$ 的后验分布为
#eqn("12.19", $ p(x(bold(xi)) | bold(y)_o) = cal(N)(x(bold(xi)) | hat(m)(bold(xi) | bold(y)_o), hat(C)(bold(xi), bold(xi) | bold(y)_o)). $)
也可通过线性算子 $bold(H)$ 定义观测模型，它在观测输入处求潜函数值，使 $(x(bold(xi)_1), dots.c, x(bold(xi)_n))^T = bold(H) x(⋅)$。类似地可考虑更一般的测量算子，允许 $bold(H)$ 为更一般的线性算子，如微分或伪微分算子（参见例如 Särkkä，2011；Särkkä 等，2013）。广义 GP 回归问题于是具有形式
#eqn("12.20", $ x(⋅) tilde cal("GP")(m(⋅), C(⋅, ⋅)), quad bold(y)_o = bold(H) x(⋅) + bold(epsilon), $)
其解由式 (12.21) 给出（原书），其中 $bold(H)^*$ 表示 $bold(H)$ 的伴随，实际上反转运算方向（参见 Särkkä，2011；Särkkä 等，2013）。

#fig("12.1", [例 12.6 的批 GP 回归解：黑叉为数据，后验均值与边缘方差可视化，并叠加后验过程的随机实现。], width: 80%)

#example("12.6", "批 GP 回归", [
考虑如下一维 GP 回归模型：
#eqn("12.22", $ x(bold(xi)) tilde cal("GP")(0, C(bold(xi), bold(xi)')), quad y_k = x(bold(xi)_k) + epsilon_k, quad epsilon_k tilde cal(N)(0, sigma_n^2), $)
第一式定义 GP 先验，第二式定义观测模型。设先验协方差函数为 Matérn 协方差函数：
#eqn("12.23", $ C_("Mat.")(bold(xi), bold(xi)') = sigma^2 (1 + (sqrt(3) norm(bold(xi) - bold(xi)'))/ell) exp(-(sqrt(3) norm(bold(xi) - bold(xi)'))/ell), $)
其中 $ell$ 表示特征“长度尺度”，$sigma$ 是模型的幅度尺度（超）参数。图 12.1 给出示例，数据 ${(bold(xi)_k, y_k) | k = 1, 2, dots.c}$ 用黑叉表示，整个区间上的预测边缘后验过程用阴影区域可视化。
])

== 协方差函数与 SDE 之间的转换

现在考虑高斯过程回归的一个特例：输入是一维的，记为 $bold(xi) = t$。于是有关系 $y = x(t)$，先验均值与协方差函数为给定函数 $m(t)$ 与 $C(t, t')$。实践中通常只在离散时刻观测过程，且测量受噪声污染，例如 $y_k = x(t_k) + epsilon_k$，$epsilon_k tilde cal(N)(0, sigma^2)$。GP 回归的目标（在简单情形下）是对任意 $t$ 推断后验分布
#eqn("12.26", $ p(x(t) | bold(y)_o) = cal(N)(x(t) | hat(m)(t | bold(y)_o), hat(C)(t, t | bold(y)_o)). $)
现在容易看出，若过程 $x(t)$ 用 SDE（即状态空间模型）表示，这正对应第 10.8 节讨论的平滑分布。事实证明确实如此，只要找到“生成”均值与协方差函数 $m(t)$、$C(t, t')$ 的 SDE 即可。下面不失一般性取 $m(t) = 0$。

为说明主要思想，假设先验 GP 为零均值，协方差函数为
#eqn("12.27", $ C(t, t') = q/(2 lambda) exp(-lambda abs(t - t')), $)
即 Ornstein–Uhlenbeck 过程的协方差函数（见例 6.8）。具有该协方差函数的 SDE 为
#eqn("12.28", $ dif x = -lambda x dif t + sigma dif beta. $)
机器学习中该协方差函数也称为指数协方差函数。这意味着例 10.29 与 10.33 中的平滑器实际上计算了协方差函数 (12.27) 的 GP 回归解 (12.26)。

许多其他广泛使用的协方差函数也可转换为 SDE 模型。当协方差函数的谱密度是有理函数时，该转换可精确完成；对许多其他协方差函数，也可构造准确近似该协方差函数的 SDE 表示，例如把谱密度近似为有理函数。

下面几节关心可用如下线性时不变 SDE 模型与线性测量模型表示的 GP 回归问题：
#eqn("12.29", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), quad bold(y)_k = bold(H) bold(x)(t_k) + bold(epsilon)_k, $)
其中 $bold(x)(t) = (x_1 (t), dots.c, x_D (t))$ 包含 $D$ 个随机过程，$bold(beta)$ 的扩散矩阵为 $bold(Q) in RR^(s times s)$。模型由矩阵 $bold(F) in RR^(n times n)$、$bold(L) in RR^(n times s)$ 与初始状态协方差 $bold(P)_0$ 定义；观测模型由测量矩阵 $bold(H) in RR^(1 times n)$ 定义。测量假设受独立高斯噪声污染，$epsilon_k tilde cal(N)(0, sigma_n^2)$。

基本思想是构造 $bold(F)$、$bold(L)$ 与 $bold(P)_0$，使过程
#eqn("12.30", $ y(t) = bold(H) bold(x)(t) $)
具有为 GP 回归问题指定的协方差函数 $C(t, t')$。这样平滑算法将产生分布 $p(bold(x)(t) | bold(y)_o)$，对 $bold(x)(t)$ 边缘化即可恢复式 (12.26) 中的 $p(x(t) | bold(y)_o)$。

LTI SDE 类型中广泛使用的协方差函数包括以下这些。关于 GP 语境下大多数协方差函数的详细表述，见 Rasmussen 和 Williams（2006）；相应状态空间表示的细节见 Solin（2016）。本节末尾还展示如何组合状态空间模型以产生相应协方差函数的和与积。

*指数协方差*：指数（或 Ornstein–Uhlenbeck）协方差函数定义平稳过程，其模型函数连续但不可微：
#eqn("12.31", $ C_("exp")(t, t') = sigma^2 exp(-abs(t - t')/ell), $)
其中 $sigma$ 是幅度尺度参数，$ell$ 是特征长度尺度参数。指数协方差函数是 Ornstein–Uhlenbeck 过程的协方差函数，前面已用参数化 $lambda = 1\/ell$、$q = 2 lambda sigma^2$ 给出过。因此指数协方差函数具有如下 LTI SDE 表示：
#eqn("12.32", $ bold(F) = -1/ell, quad bold(L) = 1, quad q = (2 sigma^2)/ell, quad H = 1. $)
初始方差由稳态协方差给出 $P_0 = P_infinity = sigma^2$。

*Matérn 协方差*：一大类协方差函数可由 Matérn 类定义，其一般形式为
#eqn("12.33", $ C_("Mat.")(t, t') = sigma^2 2^(1-nu)/(Gamma(nu)) ((sqrt(2 nu) abs(t - t'))/ell)^nu K_nu((sqrt(2 nu) abs(t - t'))/ell), $)
其中 $sigma$ 是幅度尺度超参数，$ell$ 是特征长度尺度，$nu$ 是光滑度参数，$K_nu (⋅)$ 表示第二类修正贝塞尔函数。对该类，相应过程是 $k$ 次可微的若 $nu > k$。对半整数 $nu$，表达式简化并具有 LTI SDE 的精确表示。例如 $nu = 1\/2$ 恢复指数协方差函数。对更高阶半整数 Matérn 协方差函数，LTI SDE 表示如下（Hartikainen 和 Särkkä，2010）：令 $lambda = sqrt(2 nu)\/ell$，状态维数 $n = nu + 1\/2$，模型以所谓伴随形式给出：
#eqn("12.34", $ bold(F) = mat(0, 1, dots.c, 0; 0, 0, 1, dots.c, 0; dots.v, , dots.down, dots.v; 0, dots.c, 0, 1; -a_1 lambda^n, -a_2 lambda^(n-1), dots.c, -a_n lambda), quad bold(L) = mat(0; dots.v; 0; 1), $)
其中 $a_i = binom(n, i-1)$ 是二项式系数。测量模型矩阵 $bold(H) = (1, 0, dots.c, 0)$，扩散系数
#eqn("12.35", $ q = (sigma^2 [(n - 1)!]^2)/((2n - 2)!) lambda^(2n - 1), $)
初始状态协方差为模型的稳态协方差 $bold(P)_infinity$。对任意光滑度参数 $nu$，谱密度可用级数展开近似，得到有理表示。

*平方指数协方差*：平方指数（也称为高斯、径向基函数 RBF 或指数二次）协方差函数为
#eqn("12.36", $ C_("se")(t, t') = sigma^2 exp(-abs(t - t')^2/(2 ell^2)), $)
其中 $sigma$ 是幅度尺度超参数，$ell$ 是特征长度尺度。它可作为 Matérn 光滑度参数 $nu -> oo$ 的极限恢复。因此模型函数无限光滑（无限可微），精确 SDE 表示需要在状态中堆叠无穷多阶导数。不过平方指数的谱密度可用泰勒展开（见 Hartikainen 和 Särkkä，2010；Särkkä 等，2013）或 Padé 逼近（Särkkä 和 Piché，2014）有效近似，从而得到有限维 SDE 表示。特别地，如 Särkkä 和 Piché（2014）所述，可构造一般类近似
#eqn("12.37", $ S_("se")(omega) = sigma^2 sqrt(2 pi) ell exp(-(ell^2 omega^2)/2) approx sigma^2 sqrt(2 pi) ell (1 + b_1 (ell^2 omega^2)/2 + dots.c + b_L ((ell^2 omega^2)/2)^L)/(1 + a_1 (ell^2 omega^2)/2 + dots.c + a_M ((ell^2 omega^2)/2)^M), $)
其中 $a_i$（$i = 1, dots.c, M$）与 $b_j$（$j = 1, dots.c, L$）是 $exp(-x)$（$x >= 0$）的 Padé 逼近系数，且 $L < M$。相应 SDE 可用谱分解构造。

*有理二次协方差*：有理二次（RQ）协方差函数
#eqn("12.38", $ C_("rq")(t, t') = sigma^2 (1 + abs(t - t')^2/(2 alpha ell^2))^(-alpha), $)
其中 $alpha > 0$ 是决定尾部衰减的形状参数。RQ 协方差函数对应平方指数协方差函数的尺度混合模型，其逆平方长度尺度服从伽马先验；$alpha = 1$ 是柯西协方差的特例；$alpha -> oo$ 时收敛到平方指数。RQ 协方差函数的尺度混合表示可近似为（Solin 和 Särkkä，2014b）
#eqn("12.39", $ C_("rq")(t - t') approx sum_(i=1)^n C_("se")(t, t' | sigma_i, ell_i), $)
其中平方指数用幅度 $sigma_i^2 = sigma_("rq")^2 w_i \/ Gamma(alpha)$ 与长度尺度 $ell_i^2 = ell_("rq")^2 alpha \/ x_i$ 求值，点 $x_i$ 与权重 $w_i$ 取为 $x_i$（$i = 1, 2, dots.c, n$）是广义 Laguerre 多项式 $L_n^(alpha - 1)(x)$ 的根，权重为
#eqn("12.40", $ w_i = (Gamma(n + alpha) x_i)/(n! (n + 1)^2 [L_(n+1)^(alpha - 1)(x_i)]^2). $)
RQ 协方差函数的状态空间表示于是可构造为具有超参数 $sigma_i$ 与 $ell_i^2$ 的平方指数 SDE 模型之和。

*周期协方差*：机器学习应用中常见的标准周期协方差函数可写为
#eqn("12.41", $ C_("periodic")(t, t') = sigma^2 exp(-(2 sin^2(omega_0 abs(t - t')\/2))/ell^2), $)
其中 $sigma$ 是幅度尺度，$ell$ 是特征长度尺度，周期长度由 $omega_0 = 2 pi \/ t_("period")$ 决定。周期协方差函数的谱是在谐波频率处出现一组 delta 峰。近似 SDE 模型可由 $n$ 个如下形式的二维振荡 SDE 模型之和给出：反馈矩阵（Solin 和 Särkkä，2014a）
#eqn("12.42", $ bold(F)_j = mat(0, omega_0 j; -omega_0 j, 0), $)
扩散矩阵 $bold(L)_j = bold(I)$，稳态协方差 $bold(P)_(infinity, j) = q_j^2 bold(I)_2$。过程没有扩散项，故 $bold(Q) = bold(0)$。测量模型 $bold(H)_j = (1, 0)$。系数为 $q_j^2 = 2 sigma^2 I_j (ell^2) \/ exp(ell^2)$（$j = 1, 2, dots.c, n$）以及 $q_0^2 = sigma^2 I_0 (ell^2) \/ exp(ell^2)$，其中 $I_alpha (z)$ 是 $alpha$ 阶第一类修正贝塞尔函数。实际建模中，常通过考虑长长度尺度平稳协方差函数与周期协方差函数之积来允许季节性变化（准周期性），使模型可偏离严格周期性；SDE 表述中协方差函数之积的构造见算法 12.10。为使算法 12.10 的乘积表述成立，周期 SDE 的过程噪声谱密度需重新定义为 $bold(Q)_j = q_j^2 bold(I)_2$（见 Solin 和 Särkkä，2014a）。

*维纳过程*：如第 7.2 节所述，扩散常数为 $q$ 的维纳过程（布朗运动）的协方差函数为
#eqn("12.43", $ C_("WP")(t, t') = q min(t, t'), $)
定义域为 $t, t' >= 0$。

*维纳速度*：维纳速度模型是跟踪应用中常用的模型（见例 6.3），对应一次积分维纳过程，其导数（速度）建模为维纳过程。协方差函数为（$t, t' >= 0$）
#eqn("12.44", $ C_("WV")(t, t') = q (min^3 (t, t')\/3 + abs(t - t') min^2 (t, t')\/2). $)

*多项式协方差*：多项式协方差函数定义产生多项式的非平稳核：
#eqn("12.45", $ C_("poly")(t, t') = sigma^2 (t dot t')^p, $)
其中 $sigma$ 是幅度尺度超参数，$p$ 是正整数。例 12.8 与习题 12.6 给出这类协方差函数状态空间模型的例子。

*常数协方差*：输出中的常数偏置可通过在模型协方差结构中包含常数协方差函数建模：
#eqn("12.46", $ C_("const")(t, t') = sigma^2, $)
其中 $sigma$ 是幅度尺度超参数。该协方差函数退化，秩为 1。相应退化状态空间模型具有反馈 $F = 0$、扩散 $L = 1$、扩散系数 $q = 0$、观测模型 $H = 1$、初始状态方差 $P_0 = sigma^2$。

*噪声协方差*：（白）噪声协方差函数为
#eqn("12.47", $ C_("noise")(t, t') = sigma^2 delta(t - t'), $)
其中 $sigma$ 是幅度尺度超参数，$delta(t - t')$ 表示狄拉克 delta 函数。对索引输入集，协方差为 $C(t_i, t_j) = sigma^2 delta_(i j)$，$delta_(i j)$ 是 Kronecker delta。该协方差函数具有平坦频谱，可看作其他平稳核在特征长度尺度 $ell -> 0$ 时的极限（见习题 3.5）。

#example("12.7", "Matérn SDE 模型", [
对 $nu = 3\/2$ 的 Matérn 族协方差函数，过程连续且一次可微。协方差函数为
#eqn("12.48", $ C_("Mat.")(t, t') = sigma^2 (1 + (sqrt(3) abs(t - t'))/ell) exp(-(sqrt(3) abs(t - t'))/ell). $)
该模型具有 SDE 表示
#eqn("12.49", $ bold(F) = mat(0, 1; -lambda^2, -2 lambda), quad bold(L) = mat(0; 1), quad bold(P)_infinity = mat(sigma^2, 0; 0, lambda^2 sigma^2), $)
其中 $lambda = sqrt(3)\/ell$，布朗运动的扩散常数 $q = 4 sigma^2 lambda^3$，测量矩阵 $H = (1, 0)$。
])

#example("12.8", "线性协方差函数", [
在多项式协方差函数中，$p = 1$ 时成为线性协方差函数
#eqn("12.50", $ C_("linear")(t, t') = sigma^2 t t', $)
其中 $sigma$ 是幅度尺度超参数。这是退化协方差函数，相应 LTI SDE 模型由定义线性基函数演化与高斯初始状态协方差的 ODE 模型导出。于是 SDE 为
#eqn("12.51", $ bold(F) = mat(0, 1; 0, 0), quad bold(L) = mat(0; 1), quad bold(P)_0 = sigma^2 mat(t_0^2, t_0; t_0, 1), $)
其中 $t_0$ 是初始点处的时间。布朗运动的谱密度 $Q = 0$（零扩散），观测模型 $H = (1, 0)$。
])

在 GP 建模中，编码先验信念的常见做法是由更简单协方差函数的和与积构造更复杂的协方差函数。给定协方差函数 $C_1 (t, t')$ 与 $C_2 (t, t')$ 的 SDE 表示，可构造其和与积的 SDE 表示。

两个协方差函数之和 $C(t, t') = C_1 (t, t') + C_2 (t, t')$ 是有效协方差函数（参见例如 Rasmussen 和 Williams，2006）。

#algo("12.9", "平稳协方差函数之和的 SDE", [
在状态空间 SDE 模型方面，这对应于两个 SDE 模型的堆叠模型 $bold(x)(t) = (bold(x)_1 (t), bold(x)_2 (t))$：
#eqx[$bold(F) = "blkdiag"(bold(F)_1, bold(F)_2), quad bold(L) = "blkdiag"(bold(L)_1, bold(L)_2), quad bold(Q) = "blkdiag"(bold(Q)_1, bold(Q)_2), quad bold(P)_0 = "blkdiag"(bold(P)_(0,1), bold(P)_(0,2)),$]
其中下标 1、2 分别指 $C_1 (t, t')$ 与 $C_2 (t, t')$。两个状态空间模型的动力学独立，但通过测量模型 $bold(H) = (bold(H)_1, bold(H)_2)$ 耦合。状态维数为 $D = D_1 + D_2$。
])

两个协方差函数之积 $C(t, t') = C_1 (t, t') C_2 (t, t')$ 也是有效协方差函数（参见例如 Rasmussen 和 Williams，2006）。两个状态空间 SDE 的相应乘积必须保留两个模型的动力学。两个协方差函数之积对应的 SDE 由如下算法给出。

#algo("12.10", "平稳协方差函数之积的 SDE", [
反馈矩阵为
#eqx[$bold(F) = bold(F)_1 times.o bold(I) + bold(I) times.o bold(F)_2,$]
其中 $times.o$ 表示 Kronecker 积。扩散、谱密度、初始状态协方差与测量模型矩阵为
#eqx[$bold(L) = bold(L)_1 times.o bold(L)_2, quad bold(Q) = bold(Q)_1 times.o bold(Q)_2, quad bold(P)_0 = bold(P)_(0,1) times.o bold(P)_(0,2), quad bold(H) = bold(H)_1 times.o bold(H)_2.$]
状态维数为 $D = D_1 D_2$。
])

式 (12.53) 称为矩阵 $bold(F)_1$ 与 $bold(F)_2$ 的 Kronecker 和，它使矩阵指数分解为相应两个矩阵指数的 Kronecker 积（见 Higham，2008；Solin 和 Särkkä，2014a）。

== 通过卡尔曼滤波与平滑进行 GP 回归

第 6 章看到，线性随机微分方程可对离散时刻求解，对应转换为等价离散时间状态空间模型。若观测是线性的且受加性高斯噪声污染，状态空间推断问题可用卡尔曼滤波器（算法 10.18、10.20）与 Rauch–Tung–Striebel 平滑器（算法 10.28、10.32）求解。这意味着若 GP 协方差函数具有线性随机微分方程的等价表示，则批 GP 回归问题可用卡尔曼滤波器与 RTS 平滑器求解（Hartikainen 和 Särkkä，2010，2011；Särkkä 和 Hartikainen，2012；Särkkä 等，2013；Solin，2016）。

式 (12.18) 中批 GP 回归问题的朴素实现相对于观测数量呈立方缩放，而用卡尔曼滤波器与 RTS 平滑器顺序求解推断问题呈线性缩放。这使 GP 回归的顺序方法对长（甚至无界）时间数据集很有吸引力。卡尔曼滤波器与 RTS 平滑器只返回边缘均值与方差。为恢复完整后验 GP 协方差 $"Cov"[bold(x)_ast | bold(y)_o]$，可如下使用平滑器结果：对角元素（边缘方差）为 $Sigma_(k, k) = bold(H) bold(P)_k^s bold(H)^T$（$k = 1, 2, dots.c, n$），对称协方差矩阵的下三角为
#eqn("12.55", $ Sigma_(i, j) = bold(H) (product_(k=j)^(i-1) bold(G)_k) bold(P)_i^s bold(H)^T, quad i > j, $)
其中 $bold(P)_k^s$ 是状态的平滑协方差，$bold(G)_k$ 是式 (10.91) 中的平滑增益。不过，为从潜过程抽取后验样本，不必构造完整协方差，可直接用平滑解完成，如 Doucet（2010）所述（参见 Särkkä 等，2015b）。

训练超参数时，第 11.5、11.6 节讨论的参数估计方法可直接适用。

#fig("12.2", [例 12.11 的 GP 回归顺序解：(a)（前向）滤波步后的结果；(b)（后向）平滑器结果，对应批 GP 回归解。], width: 88%)

#example("12.11", "GP 回归的顺序解", [
图 12.2 演示了用卡尔曼滤波与 RTS 平滑求解例 12.6 的 GP 回归问题的方法。滤波结果展示了滤波器的顺序性质，随着新数据点的遇到，边缘方差下降。右侧的平滑结果与例 12.6 给出的批解精确一致（除浮点误差外）。
])

== 空时高斯过程模型

批 GP 回归模型与 SDE 之间的联系可从纯时间模型推广到空时模型。在 GP 回归范式下，空时数据建模是直接的：空间 $bold(r) in RR^d$ 与时间 $t in RR$ 变量共同承担回归函数输入变量的角色：$bold(xi) = (bold(r), t)$。第 12.2 节的批 GP 回归形式可用于求解这类模型，但实际应用中立方计算缩放很容易成为问题。

Särkkä 等（2013）的文章引入了空时 GP 回归问题的卡尔曼滤波与平滑解。其思想是让状态成为无穷维 Hilbert 空间中的函数。理由与式 (12.29) 中有限维状态变量类似：无穷维量的演化可编码到状态空间模型中。对空时模型，这可解释为随时间演化的高斯过程（高斯随机场）。GP 回归问题可重新表述为描述空间过程时间动力学的随机偏微分方程（SPDE；见 Da Prato 和 Zabczyk，2014）：
#eqn("12.56", $ (partial x(bold(r), t))/(partial t) = bold(F) x(bold(r), t) + bold(L) bold(w)(bold(r), t), quad bold(y)_k = bold(H)_k x(bold(r), t_k) + bold(epsilon)_k, $)
其中过程由谱密度函数为 $Q(bold(r), bold(r)')$ 的空时白噪声过程 $bold(w)(bold(r), t)$ 驱动。

式 (12.56) 中的动力学模型是无穷维、时不变线性随机偏微分方程。若算子 $bold(F)$ 是微分算子，则动力学模型是演化型 SPDE（参见例如 Chow，2007）。模型表述可推广到算子为积分微分算子或伪微分算子的情形（Shubin，1987）。伪微分算子指不是微分算子的有限线性组合、而可定义为它们的无穷级数的算子。

与一维 SDE 情形类似，无穷维 SPDE 模型可用卡尔曼滤波器与 RTS 平滑器求解，只是要使用它们的无穷维对应物。更详细的概述与该方法示例见 Särkkä 等（2013）和 Solin（2016）。

== 漂移函数的高斯过程近似

高斯过程也可用作非参数先验，通过观测 SDE 的一个实现路径来推断未知漂移函数。Ruttor 等（2013）提出一种方法，这里简化为 一维问题：
#eqn("12.57", $ dif x = f(x) dif t + dif beta, $)
其中 $beta(t)$ 是扩散常数为 $q$ 的布朗运动。假设 $f(x) tilde cal("GP")(0, C(x, x'))$ 具有已知协方差函数的高斯过程先验，并已观测到 SDE 的一个实现。

GP 近似的一般构造如下。考虑用欧拉–丸山方法近似观测路径：
#eqn("12.58", $ hat(x)(t_(k+1)) - hat(x)(t_k) = f(hat(x)(t_k)) Delta t + beta_k, $)
其中 $beta_k tilde cal(N)(0, q Delta t)$，$hat(x)(t)$ 表示离散时刻观测到的路径。如第 11.4 节，用欧拉–丸山离散化解轨迹并以此近似轨迹分布。由于模型中转移概率是高斯的，模型可读作
#eqn("12.59", $ p(hat(x)(t_1), dots.c, hat(x)(t_T) | f) prop exp(-1/(2 q Delta t) sum_(k=0)^(T-1) abs(hat(x)(t_(k+1)) - hat(x)(t_k) - f(hat(x)(t_k)) Delta t)^2). $)
现在可把高斯过程模型视为漂移函数 $f$ 的共轭先验。直接应用第 12.2 节的 GP 回归表述，得漂移函数在 $f$ 上的后验过程的均值与协方差：
#eqn("12.60", $ E[f(bold(x)_ast) | hat(x)(t_1), dots.c, hat(x)(t_T)] = bold(C)_(ast o)(bold(C)_(o o) + q/Delta t bold(I))^(-1) bold(d), quad "Cov"[f(bold(x)_ast) | dots.c] = bold(C)_(ast ast) - bold(C)_(ast o)(bold(C)_(o o) + q/Delta t bold(I))^(-1) bold(C)_(o ast), $)
其中 $bold(d)$ 的元素为 $d_k = (hat(x)(t_(k+1)) - hat(x)(t_k))\/Delta t$（$k = 1, 2, dots.c, T - 1$）。不过实践中，对大数据集与多维模型，该方法计算量大；数据非均匀采样时也更复杂。详见 Ruttor 等（2013）。

推断离散时间模型（所谓高斯过程状态空间 GPSS 模型）中非线性动力学的方法已在例如 Turner 等（2010）、Frigola 等（2013）与 Svensson 等（2016）中考虑。

#fig("12.3", [例 12.12 中用高斯过程先验从 (a) 所示观测随机过程学习双阱漂移模型的例子，(b) 为所得漂移估计。], width: 86%)

#example("12.12", "双阱模型的 GP 近似", [
考虑如下双阱模型
#eqn("12.61", $ dif x = 4 lambda(x - x^3) dif t + dif beta, $)
其中 $beta(t)$ 是标准布朗运动（$q = 1$）。用欧拉–丸山方法、$Delta t = 0.01$ 仿真 20000 个样本，每 20 个样本保留一个作为观测，得到 $n = 1000$ 个观测。希望用具有如下协方差函数的 GP 先验推断漂移函数：
#eqn("12.62", $ C(x, x') = 10^2 x x' + 20^2 exp(-abs(x - x')^2\/2), $)
它对应线性协方差函数与平方指数协方差函数之和（超参数固定）。图 12.3 展示原始数据、GP 解与真值漂移函数。
])

== 带高斯过程输入的 SDE

本书迄今假设 SDE 由布朗运动（等价地白噪声）驱动。不过从建模角度看，有时在驱动噪声中假定相关结构更方便。机器学习中这类模型称为潜势力模型（LFM；Álvarez 等，2009，2013；Hartikainen 和 Särkkä，2011；Hartikainen 等，2012）。为说明主要原理，考虑如下以高斯过程 $g(t)$ 为输入的弹簧模型（参见式 2.1）：
#eqn("12.63", $ (dif^2 x)/(dif t^2) + gamma (dif x)/(dif t) + nu^2 x = g(t), $)
等价于状态空间模型（参见式 2.4）
#eqn("12.64", $ (dif bold(x))/(dif t) = bold(F) bold(x) + bold(L) g(t), $)
其中 $bold(x) = (x, dif x \/ dif t)$，$bold(F) = mat(0, 1; -nu^2, -gamma)$，$bold(L) = mat(0; 1)$。回忆第 2 章，解为（假设零初始条件）
#eqn("12.66", $ bold(x)(t) = integral_0^t exp(bold(F)(t - tau)) bold(L) g(tau) dif tau. $)
假设 $g(t)$ 是零均值高斯过程，具有给定协方差函数 $C_g (t, t') = E[g(t) g(t')]$。则 $bold(x)(t)$ 也是零均值高斯过程，其协方差函数可计算为
#eqn("12.68", $ bold(C)_x (t, t') = integral_0^t integral_0^(t') exp(bold(F)(t - tau)) bold(L) C_g (tau, tau') bold(L)^T exp(bold(F)(t' - tau'))^T dif tau dif tau'. $)
即高斯过程驱动的弹簧模型等价于具有前述修改协方差函数的高斯过程模型。在 Álvarez 等（2009，2013）的 LFM 框架中（另见 Hartikainen 和 Särkkä，2011；Hartikainen 等，2012），随后用高斯过程回归方法推断 ODE 与驱动高斯过程两者的参数，并在给定 $bold(x)(t)$ 的（含噪）观测时进行预测。

如 Hartikainen 和 Särkkä（2011）指出，也可用前几节讨论的状态空间表示，把高斯过程驱动的 ODE（如 12.64）降为白噪声驱动的更大维 ODE，即线性伊藤 SDE。当驱动高斯过程也有状态空间表示时这是可能的。例如设 $g(t)$ 的协方差函数为
#eqn("12.69", $ C_g (t, t') = q/(2 lambda) exp(-lambda abs(t - t')), $)
可认出它是 Ornstein–Uhlenbeck 过程的稳态协方差函数（见例 6.8）。其 SDE 表示对应
#eqn("12.70", $ dif g = -lambda g dif t + sigma dif beta, quad g(0) tilde cal(N)(0, P_infinity), $)
其中 $P_infinity = C_g (0, 0) = q\/(2 lambda)$ 是 $x(t)$ 的稳态方差。于是如下系统在其 $(x_1, x_2)$ 分量中具有与 GP 驱动弹簧模型 (12.64) 相同的协方差函数，其中 $g(t)$ 的协方差 $C_g (t, t')$ 如式 (12.69)：
#eqn("12.71", $ dif x_1 = x_2 dif t, quad dif x_2 = -nu^2 x_1 dif t - gamma x_2 dif t + g dif t, quad dif g = -lambda g dif t + sigma dif beta, $)
其中 $x_1 (0) = 0$、$x_2 (0) = 0$、$g(0) tilde cal(N)(0, P_infinity)$。前述系统可写成如下状态空间 SDE：
#eqn("12.72", $ dif hat(bold(x)) = hat(bold(F)) hat(bold(x)) dif t + hat(bold(L)) dif beta, $)
其中 $hat(bold(x)) = (x_1, x_2, g)$，
#eqn("12.73", $ hat(bold(F)) = mat(0, 1, 0; -nu^2, -gamma, 1; 0, 0, -lambda), quad hat(bold(L)) = mat(0; 0; 1). $)
显然，前述过程可应用于任何 GP 驱动 ODE 模型，只要能把 GP 表示为状态空间形式。完成此转换后，本书提出的所有 SDE 方法以及卡尔曼滤波与平滑解都直接适用。特别地，第 6 章中线性 SDE 的计算方法为计算精确离散化与协方差函数提供了简便计算手段。

前述状态空间转换也适用于非线性 ODE 模型，此时把 GP 驱动 ODE 模型变为非线性 SDE。虽然不再像线性 SDE 那样得到闭式解，仍可应用前几章讨论的各种近似方法进行近似推断与协方差函数计算。

在数学意义上，LFM 与关于分数布朗运动及更一般高斯过程的随机积分相关。更多数学理论信息参见 Nualart（2006）及其参考文献。这类驱动过程可能没有状态空间表示，往往甚至不能合理地用状态空间模型近似。

== SDE 解的高斯过程近似

考虑如下连续–离散系统：
#eqn("12.74", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(t) dif bold(beta), quad bold(y)_k = bold(h)(bold(x)(t_k)) + bold(r)_k, $)
其中 $bold(beta)(t)$ 是扩散矩阵为 $bold(Q)$ 的布朗运动，$bold(r)_k tilde cal(N)(bold(0), bold(R))$。这类问题的平滑解在第 10.8 节给出。Archambeau 等（2007）给出通过变分近似评估平滑解的另一种方法，其基于用线性过程近似模型：
#eqn("12.75", $ dif hat(bold(x)) = [bold(A)(t) hat(bold(x)) + bold(b)(t)] dif t + bold(L)(t) dif bold(beta), $)
即实际漂移函数替换为近似 $hat(bold(f))(bold(x), t) = bold(A)(t) bold(x) + bold(b)(t)$，其中时变矩阵 $bold(A)(t)$ 与向量 $bold(b)(t)$ 是近似参数。

如第 6 章所见，线性 SDE 的解是高斯过程，近似给出的边缘密度为高斯 $q(bold(x)(t)) = cal(N)(bold(x)(t) | bold(m)(t), bold(P)(t))$，其均值与协方差满足微分方程
#eqn("12.76", $ (dif bold(m)(t))/(dif t) = bold(A)(t) bold(m)(t) + bold(b)(t), quad (dif bold(P)(t))/(dif t) = bold(A)(t) bold(P)(t) + bold(P)(t) bold(A)(t)^T + bold(L)(t) bold(Q) bold(L)^T (t). $)
参数 $bold(A)(t)$、$bold(b)(t)$ 可通过最小化 Kullback–Leibler（KL）散度估计（Archambeau 等，2007）：
#eqn("12.77", $ "KL"[q || p] = integral_(t_0)^T E_q [e(bold(x)(t), t) + sum_k u_k (bold(x)(t)) delta(t - t_k)] dif t, $)
其中期望关于边缘分布 $q$ 取，$delta(⋅)$ 表示狄拉克 delta 函数，
#eqn("12.78", $ e(bold(x)(t), t) = 1/2 [bold(f)(bold(x)(t), t) + bold(A)(t) bold(x)(t) + bold(b)(t)]^T [bold(L)(t) bold(Q) bold(L)^T (t)]^(-1) [bold(f)(bold(x)(t), t) + bold(A)(t) bold(x)(t) + bold(b)(t)], $)
#eqx[$u_k (bold(x)(t)) = 1/2 [bold(y)_k - bold(h)(bold(x)(t))]^T bold(R)^(-1) [bold(y)_k - bold(h)(bold(x)(t))].$]
为求参数与矩，在式 (12.76) 的约束下最小化 KL 散度 (12.77)。该问题可通过拉格朗日乘子 $bold(lambda)(t)$ 与 $bold(Psi)(t)$ 表述（详细解释见 Ala-Luhtala 等，2015），给出
#eqn("12.79", $ (dif bold(lambda)(t))/(dif t) = bold(A)(t) bold(lambda)(t) - nabla_(bold(m)) E_q [e(bold(x)(t), t)], quad (dif bold(Psi)(t))/(dif t) = bold(Psi)(t) bold(A)(t) + bold(A)(t)^T bold(Psi)(t) - nabla_(bold(P)) E_q [e(bold(x)(t), t)], $)
#eqn("12.80", $ bold(A)(t) = -E_q [bold(F)_x (bold(x)(t), t)] - 2 bold(L)(t) bold(Q) bold(L)^T (t) bold(Psi)(t), quad bold(b)(t) = E_q [bold(f)(bold(x)(t), t)] - bold(A)(t) bold(m)(t) - bold(L)(t) bold(Q) bold(L)^T (t) bold(lambda)(t). $)
平滑问题的变分高斯过程近似于是可写成如下算法的形式（Archambeau 等，2007）。

#algo("12.13", "连续–离散平滑的变分近似", [
适当初始化 $bold(A)^((0))(t)$ 与 $bold(b)^((0))(t)$。对 $i = 1, 2, dots.c$，迭代以下步骤直到收敛：
+ 给定 $bold(A)^((i))(t)$ 与 $bold(b)^((i))(t)$，前向求解均值与协方差方程 (12.76) 得 $bold(m)^((i+1))(t)$ 与 $bold(P)^((i+1))(t)$。
+ 用 $bold(m)^((i+1))(t)$、$bold(P)^((i+1))(t)$ 后向求解拉格朗日微分方程 (12.79) 得 $bold(lambda)^((i+1))(t)$ 与 $bold(Psi)^((i+1))(t)$。
+ 线性化模型的新参数估计为
  #eqx[$bold(A)^((i+1))(t) = bold(A)^((i))(t) + eta [bold(A)(t) - bold(A)^((i))(t)], quad bold(b)^((i+1))(t) = bold(b)^((i))(t) + eta [bold(b)(t) - bold(b)^((i))(t)],$]
  其中 $bold(A)(t)$、$bold(b)(t)$ 由式 (12.80) 解出，$eta in [0, 1]$ 是防止更新步过大导致不稳定的阻尼系数。
])

值得注意的是，虽然前述方法基于变分贝叶斯方法论，所得近似仍是 SDE 的高斯近似。与高斯假定密度近似的联系在 Ala-Luhtala 等（2015）中讨论。

== 习题

#exer("12.1", [考虑批 GP 回归的算子表述 (12.21)，其中线性算子定义为 $bold(H) bold(x)(t) = ((dif bold(x)(t))/(dif t)|_(t = t_1), dots.c, (dif bold(x)(t))/(dif t)|_(t = t_n))$，协方差函数为式 (12.48) 给出的 Matérn 类（$nu = 3\/2$）。推导该算子定义的“导数观测”模型对应的协方差函数。])

#exer("12.2", [例 12.7 给出了 $nu = 3\/2$ 的 Matérn 协方差函数对应的 SDE。从谱密度函数出发，推导 $nu = 5\/2$ 的 Matérn 协方差函数 (12.33) 的相应表达式。])

#exer("12.3", [平方指数协方差函数：\
(a) 为什么不可能为平方指数协方差函数写出精确有限维 SDE 模型？\
(b) 平方指数协方差函数的谱密度为 $S(omega) = sigma^2 sqrt(2 pi) ell exp(-(ell^2 omega^2)/2)$。通过在分母中构造泰勒级数展开，用有理函数近似它。\
(c) 把有理函数分解为对应于传递函数的稳定与不稳定部分（参见例如 Särkkä 等，2013）。\
(d) 通过截断级数并收集系数，构造线性 SDE 漂移函数对应的所谓伴随矩阵。截断模型使最终得到六维 SDE 模型。\
(e) 数值比较状态空间模型的协方差函数与原平方指数协方差函数。])

#exer("12.4", [周期协方差函数：\
(a) 推导式 (12.41) 中标准周期协方差函数的谱密度表达式。\
(b) 考虑用 $n$ 个随机振子叠加近似周期协方差函数的行为，反馈矩阵如式 (12.82)，零扩散，稳态协方差 $bold(P)_(infinity, j) = q_j^2 bold(I)_2$。推导匹配振子谱密度与原协方差函数谱密度的 $q_j^2$ 表达式。\
(c) 从所得 LTI SDE 模型仿真，并与直接从协方差矩阵由原周期协方差函数构成的高斯仿真比较。])

#exer("12.5", [扩展上题所得模型以产生准周期实现，例如由协方差函数 $C_("quasiperiodic")(t, t') = C_("periodic")(t, t') C_("exp")(t, t')$ 得到的实现。推导准周期协方差函数的截断 LTI SDE 近似。从模型仿真展示准周期行为的轨迹。])

#exer("12.6", [考虑 $p = 2$ 的多项式协方差函数。推导该协方差函数对应的 SDE 模型。])

#exer("12.7", [高斯过程回归：\
(a) 从具有指数（Ornstein–Uhlenbeck）协方差结构的高斯抽取 10 个随机点。自行选择幅度、长度尺度与测量噪声方差参数，先从区间 $[0, 1]$ 均匀抽取 10 个输入位置，并给实现轨迹加入独立高斯测量噪声。\
(b) 为指数协方差函数模型实现批高斯过程回归（使用刚仿真的数据），在 $[0, 1]$ 上以 100 个离散点画出均值与边缘方差。\
(c) 相应 SDE 模型在例 12.7 中给出，写出该 SDE 的闭式离散时间状态空间模型。\
(d) 实现用卡尔曼滤波与 Rauch–Tung–Striebel 平滑求解 GP 回归问题的顺序方法（实现细节参见第 10 章），数值检验所得解与 (b) 中批解一致（除微小数值误差外）。])
