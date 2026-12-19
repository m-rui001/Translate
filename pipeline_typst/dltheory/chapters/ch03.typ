= 初始化时深度线性网络的有效理论
<ch:deep-linear-eft>
#block[
……一个具有球对称性的系统……当然不可能产生像马这样不具球对称性的有机体。

Alan Turing，论玩具模型的局限 \[24\]。

]
在这最后一章热身中，我们引入并求解深度学习的一个玩具模型：#strong[深度线性网络]。#footnote[对物理学家，我们给出一个类比：深度线性网络之于深度学习，正如简谐振子之于量子力学。] 正如在 @sec:DLN 中将要解释的，深度线性网络不过是一个采用 $mono("linear")$ 激活函数的 MLP。特别地，这类网络只能计算其输入的线性变换，当然无法产生像人这样的函数，因为经验上已知人是非线性的。尽管如此，研究深度线性网络将作为一个有用的蓝图，用于我们将在随后各章更一般地发展的#emph[深度学习有效理论]。具体来说，本章的练习将说明层间递归如何以非常直观的方式控制深度神经网络的统计性质，而不至于陷入所有技术细节。

为此，在 @sec:criticality_DLN 中，我们得到并精确求解深度线性网络中预激活两点关联函数的层间递归。结果突出表明，网络的统计性质敏感地依赖于#emph[初始化超参数]的设置，而且这种敏感性随深度指数增长。这引出了#emph[临界性]这一重要概念，我们将在 @ch:eft-mlp 中以更大的深度和更敏感的方式探索它。简言之，我们学到：要使网络表现良好，这些超参数需要被精细调校。

接下来，在 @sec:fluctuations_DLN 中，我们得到并求解四点关联函数的层间递归，不过为简化代数只考虑单个输入。这展示了网络行为如何依赖于#emph[架构超参数]，尤其是网络的宽度和深度。此外，我们把四点#emph[连通]关联函数解释为对网络函数在不同模型参数抽样之间#emph[涨落]的度量。这类涨落可能干扰初始化超参数的调校，需要加以控制，使网络对典型抽样都能可靠运行。涨落的尺度由网络的深宽比设定，凸显了 MLP 分析中的这一重要#emph[涌现尺度]；我们还会看到，只要让网络的深宽比足够小，就能把涨落控制在合理范围内。

最后，在 @sec:solution_DLN 中，我们得到深度线性网络在单个输入上取值时任意 $M$ 点关联函数的递归。这些递归在任意宽度 $n$ 和深度 $L$ 下都可精确求解，意味着我们能完全确定这些网络在初始化时的统计性质。#footnote[这里“求解”的概念不应与针对特定学习算法求解训练动力学相混淆。在深度线性网络的背景下，梯度下降动力学曾在 \[25\] 中被分析过。在 @ch:NTHb 和 @ch:eot 中，我们将在有效理论形式体系背景下，求解一般激活函数 MLP 的梯度下降训练动力学。] 给定这些非微扰解，我们取宽度大而深度固定、以及深度大而宽度固定的两种极限，并显式表明这两个极限不可交换。我们还构造一个宽度和深度都大但深宽比 $L \/ n$ 固定的插值解，并看到这个#emph[尺度]如何作为微扰参数控制网络中的所有相互作用，并控制微扰分析的有效性。

== 深度线性网络
<sec:DLN>
深度线性网络通过一系列简单线性变换迭代地变换输入 $x_(i \; alpha)$：

$ z_(i \; alpha)^(\( ell + 1 \)) = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) z_(j \; alpha)^(\( ell \)) thin \, $<eq:deep-linear-foward-pass>

其中 $z_(i \; alpha)^(\( 0 \)) equiv x_(i \; alpha)$、$z_(i \; alpha)^(\( ell \)) equiv z_i^(\( ell \)) \( x_alpha \)$。由于 $mono("linear")$ 激活函数是恒等函数，即 $sigma \( z \) = z$，这里预激活与激活没有区别。

在本章中，我们通过关掉所有偏置 $b_i^(\( ell \)) = 0$ 来稍微简化问题，使第 $ell$ 层的预激活简单由权重矩阵的重复矩阵乘法给出：

$ z_(i \; alpha)^(\( ell \)) = sum_(j_0 = 1)^(n_0) sum_(j_1 = 1)^(n_1) dots.h.c sum_(j_(ell - 1) = 1)^(n_(ell - 1)) W_(i j_(ell - 1))^(\( ell \)) W_(j_(ell - 1) j_(ell - 2))^(\( ell - 1 \)) dots.h.c W_(j_1 j_0)^(\( 1 \)) x_(j_0 \; alpha) equiv sum_(j = 1)^(n_0) cal(W)_(i j)^(\( ell \)) x_(j \; alpha) thin . $<eq:deep-linear-preactivation-compact>

这里我们引入了一个 $n_ell$ 乘 $n_0$ 的矩阵

$ cal(W)_(i j)^(\( ell \)) = sum_(j_1 = 1)^(n_1) dots.h.c sum_(j_(ell - 1) = 1)^(n_(ell - 1)) W_(i j_(ell - 1))^(\( ell \)) W_(j_(ell - 1) j_(ell - 2))^(\( ell - 1 \)) dots.h.c W_(j_1 j)^(\( 1 \)) thin \, $

它突出表明第 $ell$ 层的预激活只是输入的线性变换。此外，我们设 $C_W^(\( ell \)) equiv C_W$，使权重方差的量级为一部分与层无关。综合起来，这意味着权重上的初始化分布由以下期望刻画：

$ bb(E) [W_(i j)^(\( ell \))] = 0 thin \, #h(2em) bb(E) [W_(i_1 j_1)^(\( ell \)) W_(i_2 j_2)^(\( ell \))] = delta_(i_1 i_2) delta_(j_1 j_2) C_W / n_(ell - 1) thin . $<eq:deep-linear-weight-init>

有些反直觉的是，深度线性网络一般表示的是一组比完全一般线性变换——即具有相同输入输出维度的单层网络——更小的函数。#footnote[这未必是坏事，因为专注于一类特化函数常常在计算和表示上都有优势。例如，我们看到卷积网络表示的函数集合远小于 MLP，但由于其尊重平移不变性的#emph[归纳偏置]，以及稀疏连接模式所需计算显著更少，它们在计算机视觉任务上表现更好。话虽如此，与一般线性变换相比，深度线性网络是否有用的归纳偏置并不明显。] 作为一个极端例子，取一个两层深度线性网络，其中第一个隐藏层只有一个神经元 $n_1 = 1$，并考虑第二层的网络输出 $ell = 2$。在这种情况下，输入中的所有信息都通过一个#emph[瓶颈]被压缩成第一层的一个数，然后才被转换成输出层的一个 $n_2$ 维向量。只要 $n_0 \, n_2 > 1$，这样的深度线性网络所表示的线性变换子空间肯定比所有可能的 $n_2$ 乘 $n_0$ 矩阵所给出的更小。

更重要的是，我们将展示深度线性网络在初始化时的统计性质也与单层网络非常不同。特别地，虽然每个 $W_(i j)^(\( ell \))$ 的统计性质由简单的高斯分布给出，但它们的乘积 $cal(W)_(i j)^(\( ell \))$ 的统计性质是非高斯的，以复杂方式依赖于网络的深度 $ell$ 和各层宽度 $n_1 \, dots.h \, n_ell$。

本章余下部分的目标正是算出这种依赖关系。具体而言，我们将计算由迭代乘法 @eq:deep-linear-preactivation-compact 在整个数据集 $cal(D)$ 上求值所隐含的预激活 $z_(i \; alpha)^(\( ell \)) equiv z_i^(\( ell \)) #h(-0.17em) (x_alpha)$ 的非平凡分布

$ p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin equiv p #h(-0.17em) (z^(\( ell \)) (x_1) \, dots.h \, z^(\( ell \)) (x_(N_(cal(D))))) thin \, $

正如 @sec:not-Gauss 中提到的，一个分布完全由它所有 $M$ 点关联函数的集合确定，因此我们确定 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的方法将是直接计算这些关联函数。

在进入下一节之前，让我们考虑最简单的可观测量：预激活 $z_(i \; alpha)^(\( ell \))$ 的均值。对定义方程 @eq:deep-linear-preactivation-compact 取期望，容易看出平均预激活在任意层都必须为零：

$ bb(E) [z_(i \; alpha)^(\( ell \))] & = sum_(j_0 = 1)^(n_0) sum_(j_1 = 1)^(n_1) dots.h.c sum_(j_(ell - 1) = 1)^(n_(ell - 1)) bb(E) [W_(i j_(ell - 1))^(\( ell \)) W_(j_(ell - 1) j_(ell - 2))^(\( ell - 1 \)) dots.h.c W_(j_1 j_0)^(\( 1 \)) x_(j_0 \; alpha)] thin\
 & = sum_(j_0 = 1)^(n_0) sum_(j_1 = 1)^(n_1) dots.h.c sum_(j_(ell - 1) = 1)^(n_(ell - 1)) bb(E) [W_(i j_(ell - 1))^(\( ell \))] bb(E) [W_(j_(ell - 1) j_(ell - 2))^(\( ell - 1 \))] dots.h.c bb(E) [W_(j_1 j_0)^(\( 1 \))] x_(j_0 \; alpha) = 0 thin \, $

因为权重矩阵彼此独立——并且独立于输入——且均值为零 @eq:deep-linear-weight-init。通过类似论证，容易看出预激活的任意奇数点关联函数也都消失。因此，往后我们只需关心偶数点关联函数。

== 临界性
<sec:criticality_DLN>
既然均值是平凡的，下一个最简单的候选有趣可观测量是两点关联函数 $bb(E) [z_(i_1 \; alpha_1)^(\( ell \)) z_(i_2 \; alpha_2)^(\( ell \))]$，它量化预激活的典型大小。我们先进行数学推导，然后讨论物理。

==== 数学：两点关联函数的递归
<math-recursion-for-the-two-point-correlator>
让我们慢慢开始，先考虑第一层的两点关联函数。利用定义方程 @eq:deep-linear-preactivation-compact 把第一层预激活用输入表示为

$ z_(i \; alpha)^(\( 1 \)) = sum_j^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha) thin \, $<eq:deep-linear-preactivations-first-layer>

我们可以把两点关联函数表达为

$ bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \))] & = sum_(j_1 \, j_2 = 1)^(n_0) bb(E) [W_(i_1 j_1)^(\( 1 \)) x_(j_1 \; alpha_1) W_(i_2 j_2)^(\( 1 \)) x_(j_2 \; alpha_2)]\
 & = sum_(j_1 \, j_2 = 1)^(n_0) bb(E) [W_(i_1 j_1)^(\( 1 \)) W_(i_2 j_2)^(\( 1 \))] x_(j_1 \; alpha_1) x_(j_2 \; alpha_2)\
 & = sum_(j_1 \, j_2 = 1)^(n_0) C_W / n_0 delta_(i_1 i_2) delta_(j_1 j_2) x_(j_1 \; alpha_1) x_(j_2 \; alpha_2) = delta_(i_1 i_2) C_W 1 / n_0 sum_(j = 1)^(n_0) x_(j \; alpha_1) x_(j \; alpha_2) thin \, $<eq:deep-linear-two-point-first-layer>

其中从第二行到第三行，我们对两个权重作威克收缩并代入方差 @eq:deep-linear-weight-init。此外，让我们引入记号

$ G_(alpha_1 alpha_2)^(\( 0 \)) equiv 1 / n_0 sum_(i = 1)^(n_0) x_(i \; alpha_1) x_(i \; alpha_2) thin \, $<eq:deep-linear-normalized-inner-product-inputs>

表示两个输入的內积，以输入维数 $n_0$ 归一化。用这个对象，我们可以把第一层两点关联函数 @eq:deep-linear-two-point-first-layer 改写为

$ bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \))] = delta_(i_1 i_2) C_W G_(alpha_1 alpha_2)^(\( 0 \)) thin . $<eq:deep-linear-two-point-first-layer-simple>

接下来，我们可以不动脑筋地重复同样的练习，利用定义方程 @eq:deep-linear-preactivation-compact 把 $z_(i \; alpha)^(\( ell \))$ 用输入表示，从而得到任意层的两点关联函数。不过，为了练习递归方法，让我们递归地计算两点关联函数。为此，我们归纳假设第 $ell$ 层的两点关联函数已知，然后推导第 $\( ell + 1 \)$ 层的两点关联函数。利用偏置设为零的迭代方程 @eq:deep-linear-foward-pass，我们得到

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \))] = & sum_(j_1 \, j_2 = 1)^(n_ell) bb(E) [W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) z_(j_1 \; alpha_1)^(\( ell \)) z_(j_2 \; alpha_2)^(\( ell \))] thin\
= & sum_(j_1 \, j_2 = 1)^(n_ell) bb(E) [W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \))] bb(E) [z_(j_1 \; alpha_1)^(\( ell \)) z_(j_2 \; alpha_2)^(\( ell \))] thin\
= & delta_(i_1 i_2) C_W 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [z_(j \; alpha_1)^(\( ell \)) z_(j \; alpha_2)^(\( ell \))] thin \, $<eq:two-point-function-deep-linear-layer-ell>

其中从第一行到第二行，我们利用了第 $\( ell + 1 \)$ 层的权重 $W^(\( ell + 1 \))$ 与第 $ell$ 层的预激活 $z^(\( ell \))$ 统计独立这一事实；从第二行到第三行，我们对两个权重作威克收缩并代入方差 @eq:deep-linear-weight-init。注意在#emph[任意]层，两点关联函数都与克罗内克 δ $delta_(i_1 i_2)$ 成正比，除非神经元指标 $i_1$ 与 $i_2$ 相同，否则为零。考虑到这一点，让我们把两点关联函数分解为

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell \)) z_(i_2 \; alpha_2)^(\( ell \))] equiv delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( ell \)) thin \, $<eq:deep-linear-covariance-notation>

并对任意层 $ell$ 引入上述记号 @eq:deep-linear-normalized-inner-product-inputs 的推广。把这个方程乘以 $delta_(i_1 i_2)$，对 $i_1 \, i_2 = 1 \, dots.h \, n_ell$ 求和并除以 $n_ell$，量 $G_(alpha_1 alpha_2)^(\( ell \))$ 也可以表达为

$ G_(alpha_1 alpha_2)^(\( ell \)) = 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [z_(j \; alpha_1)^(\( ell \)) z_(j \; alpha_2)^(\( ell \))] thin \, $<eq:deep-linear-covariance-notation-2>

因此可看作第 $ell$ 层预激活的平均内积，再除以该层的神经元数 $n_ell$。这个内积#emph[只]依赖于样本指标，并让我们把 $G_(alpha_1 alpha_2)^(\( ell \)) equiv G^(\( ell \)) #h(-0.17em) (x_(alpha_1) \, x_(alpha_2))$ 解释为两个输入 $x_(alpha_1)$ 和 $x_(alpha_2)$ 经过一个 $ell$ 层深度线性网络后的协方差。

有了这些记号并充分解释后，容易看出上面的递归 @eq:two-point-function-deep-linear-layer-ell 可以紧凑地总结为

$ G_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_W G_(alpha_1 alpha_2)^(\( ell \)) thin \, $<eq:deep-linear-kernel-recursion>

它描述协方差 $G_(alpha_1 alpha_2)^(\( ell \))$ 如何逐层演化。显然，要把协方差从第 $ell$ 层变换到第 $ell + 1$ 层，我们只需乘以常数 $C_W$。初始条件 $G_(alpha_1 alpha_2)^(\( 0 \))$ 由两个输入的內积 @eq:deep-linear-normalized-inner-product-inputs 给出，而解是指数形式

$ G_(alpha_1 alpha_2)^(\( ell \)) = (C_W)^ell G_(alpha_1 alpha_2)^(\( 0 \)) thin \, $<eq:deep-linear-exponential-solution>

这是重复应用矩阵乘法的典型结果。注意权重方差 @eq:deep-linear-weight-init 中的宽度因子 $n_ell$ 很好地消去了，说明这正是缩放方差的正确方式。

==== 物理：临界性
<physics-criticality>
在此处，我们的分析已经展示了一个有趣且非常普遍的现象。考察解 @eq:deep-linear-exponential-solution，一般会发生两种情况之一。如果 $C_W > 1$，协方差指数爆炸，迅速被驱动到所有输入对都取值的固定点 $G_(alpha_1 alpha_2)^star.op = oo$，导致网络输出发散。如果 $C_W < 1$，协方差指数衰减到所有输入对都取值的固定点 $G_(alpha_1 alpha_2)^star.op = 0$，迅速削减网络输出中的任何数据依赖。每当可观测量指数快速地趋近某个值，我们把该极限值称为#strong[平凡不动点]。与 $C_W > 1$ 关联的值 $G_(alpha_1 alpha_2)^star.op = oo$ 以及与 $C_W < 1$ 关联的值 $G_(alpha_1 alpha_2)^star.op = 0$ 都是平凡不动点的典型例子。

进一步探讨时，首先注意输出层 $L$ 处协方差的对角部分估计了给定输入 $x_(i \; alpha)$ 时输出的典型大小：

$ G_(alpha alpha)^(\( L \)) = bb(E) [1 / n_L sum_(j = 1)^(n_L) (z_(j \; alpha)^(\( L \)))^2] thin . $

带着这个可观测量，上述指数行为应立即敲响警钟，标志着某种数值不稳定性（$C_W > 1$）或信息丢失（$C_W < 1$）。此外注意，网络输出不同分量的目标值通常是 $O #h(-0.17em) (1)$ 量级的数，既不是指数大也不是指数小。网络这种指数行为应当使学习逼近所需函数变得极其困难。这样，这个#emph[协方差爆炸与消失问题]就是臭名昭著的梯度爆炸与消失问题——基于梯度的深度网络训练的一个著名障碍——的婴儿版；我们将在 @ch:eft-ntk 中更精确地阐述它。

不过，我们之前的分析其实有点过快：如果调节权重方差 $C_W$ 使其恰好等于 $1$ 会怎样？这显然是初始化超参数空间中的一个特殊点，把指数增长解与指数衰减解分开。回到递归 @eq:deep-linear-kernel-recursion，我们看到如果 $C_W = 1$，则协方差固定为 $G_(alpha_1 alpha_2)^(\( ell \)) = G_(alpha_1 alpha_2)^(\( 0 \)) equiv G_(alpha_1 alpha_2)^star.op$，即使经过深度线性网络许多层后也显明地保留输入数据的完整协方差。这是一个真正的#strong[非平凡不动点]，因为它不会指数地把输入数据的结构平凡化。因此，至少在这个启发式分析层面，选择 $C_W = 1$ 似乎对以数值稳定方式保留输入数据结构至关重要。更一般地，流向非平凡不动点似乎是深度网络能做任何有用事情的先决条件。

当我们微调网络的初始化超参数，使协方差避免指数行为时，我们称它们为#strong[临界初始化超参数]。#footnote[这个措辞源于与统计物理中临界现象的类比。例如，考虑典型例子：一块铁磁体。在高温下，铁原子的磁矩——即自旋——指向随机方向，导致没有相干磁场的顺磁相。相反，在低温下，自旋试图集体朝同一方向排列，导致具有相干磁场的铁磁相——想想孩子们玩的 § 形卡通磁铁。一个临界温度把这两个磁性相分开，设在临界温度的磁铁会表现出非常特殊的行为，既非顺磁也非铁磁，而称为自相似性。] 对深度线性网络，临界初始化超参数 $C_W = 1$ 把两个区域分开：一个是 $C_W > 1$ 时协方差指数增长的区域，另一个是 $C_W < 1$ 时协方差指数衰减的区域。当权重方差调到临界 $C_W = 1$ 时，网络对协方差具有完美的自相似性，在逐层演化中精确保持它。

在 @ch:eft-mlp 中，我们将把#strong[临界性]分析推广到使用任意特定激活函数的 MLP。而且，正如稍后在 @ch:NTHb 和 @ch:eot 中将要看到的，把网络调到临界性对于任何#emph[深层]网络表现良好并完成有用任务都是#emph[至关重要的]——至少在不额外使用特别技巧来确保信号稳定传播时是如此。

== 涨落
<sec:fluctuations_DLN>
回忆 @ch:tools：如果一个分布是高斯的且均值为零，那么协方差完全确定该分布。如果预激活分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 是高斯的，这就意味着对单个初始化超参数 $C_W = 1$ 的临界调校就足以确保任何可观测量行为良好。然而，如果分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 不是高斯的，那么先验上并不清楚：依赖更高点连通关联函数的可观测量是否会在同一调校下表现良好。原则上，这类可观测量可能需要 $C_W$ 的其他调校，而这些调校可能与协方差 $G_(alpha_1 alpha_2)^(\( ell \))$ 的临界设置 $C_W = 1$ 不相容。为弄清这个问题，让我们考察下一个最简单的可观测量：连通四点关联函数。和之前一样，我们先进行数学推导，再讨论物理。

在本节和下一节中，为简化代数，我们将只关注在单个输入 $x_alpha = x$ 上求值的预激活关联函数。这足以定性突出更高点关联函数的重要性，同时避免一些烦人的技术操作干扰。相应地，在这些节中我们会省略预激活上的样本指标，并把协方差记为

$ G_2^(\( ell \)) equiv G_(alpha alpha)^(\( ell \)) = G^(\( ell \)) \( x \, x \) thin . $

下一章我们将考虑完全一般的情形。

==== 数学：四点关联函数的递归
<math-recursion-for-the-four-point-correlator>
像上一节对两点关联函数所做的那样，我们先算出第一层的四点关联函数，然后推导并求解更深层关联函数的递归。首先对第一层，利用省略样本指标的定义方程 @eq:deep-linear-preactivations-first-layer，我们得到#emph[全]四点关联函数

$  & bb(E) [z_(i_1)^(\( 1 \)) z_(i_2)^(\( 1 \)) z_(i_3)^(\( 1 \)) z_(i_4)^(\( 1 \))] thin\
= & sum_(j_1 \, j_2 \, j_3 \, j_4 = 1)^(n_0) bb(E) [W_(i_1 j_1)^(\( 1 \)) W_(i_2 j_2)^(\( 1 \)) W_(i_3 j_3)^(\( 1 \)) W_(i_4 j_4)^(\( 1 \))] x_(j_1) x_(j_2) x_(j_3) x_(j_4) thin\
= & C_W^2 / n_0^2 sum_(j_1 \, j_2 \, j_3 \, j_4 = 1)^(n_0) (delta_(i_1 i_2) delta_(j_1 j_2) delta_(i_3 i_4) delta_(j_3 j_4) + delta_(i_1 i_3) delta_(j_1 j_3) delta_(i_2 i_4) delta_(j_2 j_4) + delta_(i_1 i_4) delta_(j_1 j_4) delta_(i_2 i_3) delta_(j_2 j_3)) x_(j_1) x_(j_2) x_(j_3) x_(j_4) thin\
= & C_W^2 (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) (G_2^(\( 0 \)))^2 thin . $<eq:deep-linear-four-point-first-layer>

其中从第二行到第三行，我们对四个权重的两个威克收缩作了三种不同配对，然后利用权重方差 @eq:deep-linear-weight-init 计算每个收缩。为得到最终行，我们计算了对 $j$ 指标的求和，然后代入我们的内积定义 @eq:deep-linear-normalized-inner-product-inputs；对单个输入，它简单读作

$ G_2^(\( 0 \)) = 1 / n_0 sum_(j = 1)^(n_0) x_j x_j thin . $

把结果 @eq:deep-linear-four-point-first-layer 与第一层两点关联函数 @eq:deep-linear-two-point-first-layer-simple 比较，我们注意到，如果预激活分布恰好是高斯的，这正应当是全四点关联函数给出的结果。因此，至少在四点关联函数分析层面上，深度线性网络经过一层之后似乎是高斯分布。#footnote[在下一章中，我们将非常一般地证明第一层的预激活分布总是高斯的。]

这种高斯性在更深层#emph[不]成立。为了看清这一点，让我们推导并求解四点关联函数的递归。从偏置为零的迭代方程 @eq:deep-linear-foward-pass 开始，我们得到

$  & bb(E) [z_(i_1)^(\( ell + 1 \)) z_(i_2)^(\( ell + 1 \)) z_(i_3)^(\( ell + 1 \)) z_(i_4)^(\( ell + 1 \))] thin\
= & sum_(j_1 \, j_2 \, j_3 \, j_4 = 1)^(n_ell) bb(E) [W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \))] bb(E) [z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_3)^(\( ell \)) z_(j_4)^(\( ell \))] thin\
= & C_W^2 / n_ell^2 sum_(j_1 \, j_2 \, j_3 \, j_4 = 1)^(n_ell) (delta_(i_1 i_2) delta_(j_1 j_2) delta_(i_3 i_4) delta_(j_3 j_4) + delta_(i_1 i_3) delta_(j_1 j_3) delta_(i_2 i_4) delta_(j_2 j_4) + delta_(i_1 i_4) delta_(j_1 j_4) delta_(i_2 i_3) delta_(j_2 j_3)) thin\
 & quad quad quad quad quad quad times bb(E) [z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_3)^(\( ell \)) z_(j_4)^(\( ell \))] thin\
= & C_W^2 (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) bb(E) [z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \))] thin \, $<eq:deep-linear-four-point-a>

其中第二行利用了第 $\( ell + 1 \)$ 层权重与第 $ell$ 层预激活的独立性，第三行再次对四个权重的两对威克收缩作了三种不同配对，最后一行巧妙利用克罗内克 δ 消去了求和。

现在，从这个递归我们看到，在#emph[任意]层全四点关联函数都与因子 $(delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3))$ 成正比，这是一个固定张量结构，规定了关联函数的神经元指标依赖。因此，通过把全四点关联函数分解为

$ bb(E) [z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) z_(i_3)^(\( ell \)) z_(i_4)^(\( ell \))] equiv (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) G_4^(\( ell \)) thin \, $<eq:four-point-decompose>

我们可以把所有层依赖放进这个更简单的对象 $G_4^(\( ell \))$，而不必在递归中操心神经元指标。用这个分解，第一层关联函数的结果 @eq:deep-linear-four-point-first-layer 变为

$ G_4^(\( 1 \)) = C_W^2 (G_2^(\( 0 \)))^2 thin \, $<eq:deep-linear-four-point-first-layer-after-decompose>

而上述递归 @eq:deep-linear-four-point-a 中的最后因子可以改写为

$ 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) bb(E) [z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \))] = 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) (delta_(j j) delta_(k k) + delta_(j k) delta_(j k) + delta_(j k) delta_(k j)) G_4^(\( ell \)) = (1 + 2 / n_ell) G_4^(\( ell \)) thin . $

利用这一点，上述整个递归 @eq:deep-linear-four-point-a 可以简单地改写为关于 $G_4^(\( ell \))$ 的递归：

$ G_4^(\( ell + 1 \)) = C_W^2 (1 + 2 / n_ell) G_4^(\( ell \)) thin . $

这个递归的初始条件由 @eq:deep-linear-four-point-first-layer-after-decompose 设定，其解很简单：

$ G_4^(\( ell \)) = & C_W^(2 ell) [product_(ell' = 1)^(ell - 1) (1 + 2 / n_(ell'))] (G_2^(\( 0 \)))^2 thin\
= & [product_(ell' = 1)^(ell - 1) (1 + 2 / n_(ell'))] (G_2^(\( ell \)))^2 thin \, $<eq:deep-linear-four-point-solution>

其中最后一行我们代入了协方差的解 @eq:deep-linear-exponential-solution。现在让我们从这个紧凑公式中提取一些物理。

==== 物理：大 $n$ 展开、非高斯性、相互作用与涨落
<physics-large-n-expansion-non-gaussianities-interactions-and-fluctuations>
首先注意，四点关联函数 @eq:deep-linear-four-point-solution 在每隐藏层神经元数 $\( n_ell arrow.r oo \)$ 无穷的极限下大大简化。在这样的极限下，解 @eq:deep-linear-four-point-solution 退化为

$ G_4^(\( ell \)) = (G_2^(\( ell \)))^2 thin \, $

而全四点关联函数 @eq:four-point-decompose 变为

$ bb(E) [z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) z_(i_3)^(\( ell \)) z_(i_4)^(\( ell \))] = (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) (G_2^(\( ell \)))^2 thin . $

这正是如果预激活分布为高斯时我们会得到的结果：四点关联函数完全由两点关联函数确定，其张量结构由威克定理决定。事实上，正如我们将在下一章展示的，对任意选择非线性激活函数的任意 MLP，预激活分布在无限宽极限下都由高斯统计支配，意味着在此极限下神经元之间没有相互作用。

然而，尽管#emph[大型科技公司]能向机器学习问题投入相当多的计算资源，现实中的 MLP 每层并不拥有无穷多个神经元。为了理解这类现实 MLP，我们必须从无限宽极限退回。

为了最清楚地说明这一点，让我们把所有隐藏层宽度设为相等，均为 $n_1 = n_2 = dots.h = n_(L - 1) equiv n$。于是，计算 @eq:deep-linear-four-point-solution，在四点关联函数统计层面对无限宽极限的偏离由差

$ G_4^(\( ell \)) - (G_2^(\( ell \)))^2 = & [(1 + 2 / n)^(ell - 1) - 1] (G_2^(\( ell \)))^2 thin\
= & frac(2 \( ell - 1 \), n) (G_2^(\( ell \)))^2 + O #h(-0.17em) (1 / n^2) thin \, $<eq:leading-four-point-correction>

编码，其中最后一行我们按 $1 \/ n$ 展开，并保留对无限宽极限的领头修正。#footnote[只要网络深度不变得太大，这个近似就有效。请继续关注下一节的分析，我们将在那里讨论这一极限如何失效。] 特别地，在 $G_2^(\( ell \))$ 为常数的临界点，这个领头修正 @eq:leading-four-point-correction 与宽度成反比、与深度成正比。因此，偏离无限宽的程度与网络的深宽比成正比，这是我们第一次遇到这个重要的#strong[涌现尺度]。对这类有限宽修正有多种思考方式。

第一，连通四点关联函数 @eq:C4 由

$ bb(E) [z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) z_(i_3)^(\( ell \)) z_(i_4)^(\( ell \))] #scale(x: 180%, y: 180%)[\|]_("连通") = (delta_(i_1 i_2) delta_(i_3 i_4) + delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) [G_4^(\( ell \)) - (G_2^(\( ell \)))^2] thin \, $<eq:four-point-decompose-connected>

给出，它直接把差 @eq:leading-four-point-correction 与我们的非高斯性度量联系起来。我们看到，随着网络加深，非高斯性增长；只要涌现尺度——深宽比——保持微扰小，第 $ell$ 层的预激活统计就是#emph[近高斯]的。从作用量视角看，这意味着四次耦合随着我们考察预激活分布的层变化而改变——或#strong[跑动]——其中耦合的增长正比于层数 $ell$。

第二，在 @sec:perturbation 中我们给出了非零连通四点关联函数的另一种解释：它度量随机向量不同分量之间的相互作用——即统计独立性的破坏。具体而言，让我们看连通四点关联函数张量中满足 $i_1 = i_2 = j$、$i_3 = i_4 = k$ 的一个特定元素（$j eq.not k$）。这个元素可以表达为

$ bb(E) [(z_j^(\( ell \)) z_j^(\( ell \)) - G_2^(\( ell \))) (z_k^(\( ell \)) z_k^(\( ell \)) - G_2^(\( ell \)))] = G_4^(\( ell \)) - (G_2^(\( ell \)))^2 thin \, quad "对" med j eq.not k thin . $<eq:deep-linear-scale>

这表明 $z_j^(\( ell \)) z_j^(\( ell \))$ 对某个神经元 $j$ 上均值 $bb(E) [z_j^(\( ell \)) z_j^(\( ell \))] = G_2^(\( ell \))$ 的偏离，与不同神经元 $k$ 上同样偏离均值的行为相关联。因此，我们可以把有限宽差 @eq:leading-four-point-correction 解释为控制不同神经元之间的层内相互作用，其强度随深度增长。

第三，我们可以看到一些在无限宽极限下确定性的可观测量在有限宽下开始涨落。为此，考虑简单可观测量

$ cal(O)^(\( ell \)) equiv cal(O) #h(-0.17em) (z^(\( ell \))) equiv 1 / n sum_(j = 1)^n z_j^(\( ell \)) z_j^(\( ell \)) thin \, quad "对" med ell < L thin \, $

它刻画给定网络权重实例下，隐藏层 $ell$ 中所有不同神经元上预激活的平均大小。它在不同权重实现上的均值为期望

$ bb(E) [cal(O)^(\( ell \))] = 1 / n sum_(j = 1)^n bb(E) [z_j^(\( ell \)) z_j^(\( ell \))] = G_2^(\( ell \)) thin \, $

而这个可观测量在实例之间的涨落大小由其方差衡量：

$ bb(E) [(cal(O)^(\( ell \)) - bb(E) [cal(O)^(\( ell \))])^2] = & 1 / n^2 sum_(j \, k = 1)^n bb(E) [z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \))] - (G_2^(\( ell \)))^2 thin\
= & 1 / n^2 sum_(j \, k = 1)^n (delta_(j j) delta_(k k) + delta_(j k) delta_(j k) + delta_(j k) delta_(k j)) G_4^(\( ell \)) - (G_2^(\( ell \)))^2 thin\
= & 2 / n G_4^(\( ell \)) + [G_4^(\( ell \)) - (G_2^(\( ell \)))^2] thin\
= & frac(2 ell, n) (G_2^(\( ell \)))^2 + O #h(-0.17em) (1 / n^2) thin \, $

其中最后一步我们回忆了有限宽差的展开 @eq:leading-four-point-correction。正如所承诺的，$cal(O)^(\( ell \))$ 在无限宽下是确定性的，因为该方差被 $1 \/ n$ 压低，并在无限宽极限下恒为零。然而，随着我们从无限宽极限退回，在临界点处方差因有限宽修正 @eq:leading-four-point-correction 而随深度线性增长。因此，深度增大时涨落变大，意味着在深度线性网络的任意给定实现上测得的预激活 $cal(O)^(\( ell \))$ 的#emph[典型]大小可能更偏离均值 $bb(E) [cal(O)^(\( ell \))] = G_2^(\( ell \))$。

所有这些有限宽效应——无论是非高斯性、层内相互作用还是有限宽涨落——都与网络的深宽比成正比。这也许是本书最重要的反复出现的主题：临界点处的领头有限宽贡献随深度线性增长，尽管它们被层宽度的倒数压低。由于至少有一个隐藏层的真实网络深度下界为 $L gt.eq 2$——也就是至少有隐藏层和输出层各一层——实践中任何有限规模的网络都会在输出分布中表现出某种程度的有限宽效应，与它们的深宽比 $L \/ n$ 成正比。正如稍后在 @ch:eft-mlp 中看到的，这种涌现标度在临界点对任意激活函数的网络都将非常普遍地成立。

因此，网络越深，由于有限宽涨落的累积，无限宽高斯描述的适用性就越差。这其实是好事，因为正如我们在 @ch:features 中将更加强调的，无限宽网络的层内神经元之间没有关联，无法从输入数据中学习非平凡的表征。实践中真正使用的深度学习系统两者都做，而我们后面的分析将表明，更深的网络有能力做得更多。

然而，深度是一把双刃剑。当网络的总体深度 $L$ 变得与隐藏层宽度可比时，涨落可能开始占主导。特别地，这类极深网络的可观测量在不同实例之间会有巨大差异。因此，即使我们选择临界初始化超参数 $C_W = 1$，在某些实例中信号爆炸，在另一些实例中信号衰减，而很少能保持被驯服在一阶大小。从实践角度看，这些网络相当无用。

这一组情况从理论家角度实际上非常幸运：我们的#emph[深度学习有效理论]在网络深宽比 $L \/ n$ 小而非零时最准确——因为微扰大宽度展开适用——而这正是这些架构超参数使网络在实践中工作得最好的设置。事实上，可以预期，在非零深度对学习特征的效用与不断增长的涨落代价之间取得平衡，可能会为特定激活的 MLP 带来某个最优深宽比 $L \/ n$，正如我们看到深度线性网络对初始化超参数 $C_W$ 存在正确调校一样。我们将在 @ch:bayesian-inference 讨论归纳偏置时回到调校 $L \/ n$ 的问题；在此之前，我们先在接下来两章 @ch:ngp 和 @ch:eft-mlp 中，对任意激活函数重做临界性与涨落分析。特别地，在那些章节中我们将理解预激活统计如何随深度跑动，并看到深宽比作为一种尺度涌现出来，控制微扰 $1 \/ n$ 展开的有效性，正如这里深度线性网络的情形。

相当一般地，在微扰论有效的区域，有限宽修正随深度线性——#emph[而非]指数——增长，网络保持表现良好。相反，当深宽比变大时，微扰论失效，使这类网络很难分析。然而，在深度线性网络这一特例中，非微扰分析是可能的。下一节我们将显式说明当深宽比变得很大时深度线性网络会发生什么，以便对网络在这一区域的行为画出直观图景。

== 混沌
<sec:solution_DLN>
在最后两节中，我们用威克收缩方法推导了深度线性网络两点与四点关联函数的递归，并轻松求解。现在，我们用同样方法计算所有更高点关联函数，以完成确定完整分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的目标。为了先简化代数，然后聚焦于该分布的有趣性质，我们再次只在单个输入 $x_alpha = x$ 上计算关联函数，并在下面所有方程中省略样本指标。先数学，后物理。

==== 数学：六点与更高点关联函数的递归
<math-recursions-for-six-point-and-higher-point-correlators>
从第一层开始，让我们计算一般的 $2 m$ 点#emph[全]关联函数。由于这涉及许多威克收缩，翻回 @sec:Gauss 查阅 @eq:Wick-multi 的形式陈述以提醒自己威克定理，可能会有帮助……好。

现在，利用定义方程 @eq:deep-linear-preactivations-first-layer 把第一层预激活用输入表示，我们得到

$  & bb(E) [z_(i_1)^(\( 1 \)) z_(i_2)^(\( 1 \)) dots.h.c z_(i_(2 m - 1))^(\( 1 \)) z_(i_(2 m))^(\( 1 \))]\
= & sum_(j_1 \, dots.h \, j_(2 m) = 1)^(n_0) bb(E) [W_(i_1 j_1)^(\( 1 \)) W_(i_2 j_2)^(\( 1 \)) dots.h.c W_(i_(2 m - 1) j_(2 m - 1))^(\( 1 \)) W_(i_(2 m) j_(2 m))^(\( 1 \))] x_(j_1) x_(j_2) dots.h.c x_(j_(2 m - 1)) x_(j_(2 m))\
= & (sum_("所有配对") delta_(i_(k_1) i_(k_2)) dots.h.c delta_(i_(k_(2 m - 1)) i_(k_(2 m)))) C_W^m (G_2^(\( 0 \)))^m thin\
= & (sum_("所有配对") delta_(i_(k_1) i_(k_2)) dots.h.c delta_(i_(k_(2 m - 1)) i_(k_(2 m)))) (G_2^(\( 1 \)))^m thin \, $<eq:deep-linear-gaussian-first-layer>

其中和之前一样，我们用威克定理确定威克收缩，然后对每个收缩代入 @eq:deep-linear-weight-init 中的方差来求值。这里求和遍及 $2 m$ 个辅助指标 $k_1 \, dots.h \, k_(2 m)$ 的所有可能配对，给出 $\( 2 m - 1 \) ! !$ 个不同项；最后一行我们代入了第一层协方差的解 @eq:deep-linear-exponential-solution。

结果 @eq:deep-linear-gaussian-first-layer 证实了我们在上一节的猜测：第一层的预激活分布完全是高斯的。如果肉眼看不清楚，可以直接验证——基本上用同样的威克定理应用——关联函数 @eq:deep-linear-gaussian-first-layer 正是均值为零、方差为 $delta_(i_1 i_2) G_2^(\( 1 \))$ 的高斯分布的 $2 m$ 点关联函数。换句话说，第一层的预激活分布由二次作用量

$ S #h(-0.17em) (z^(\( 1 \))) = frac(1, 2 G_2^(\( 1 \))) sum_(i = 1)^(n_1) z_i^(\( 1 \)) z_i^(\( 1 \)) thin . $

支配。

在给出一般 $2 m$ 点关联函数的递归之前，让我们详细算出六点关联函数的递归。从偏置为零的迭代方程 @eq:deep-linear-foward-pass 开始，我们得到

$  & bb(E) [z_(i_1)^(\( ell + 1 \)) z_(i_2)^(\( ell + 1 \)) z_(i_3)^(\( ell + 1 \)) z_(i_4)^(\( ell + 1 \)) z_(i_5)^(\( ell + 1 \)) z_(i_6)^(\( ell + 1 \))] thin\
= & sum_(j_1 \, j_2 \, j_3 \, j_4 \, j_5 \, j_6 = 1)^(n_ell) bb(E) [W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) W_(i_5 j_5)^(\( ell + 1 \)) W_(i_6 j_6)^(\( ell + 1 \))] bb(E) [z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_3)^(\( ell \)) z_(j_4)^(\( ell \)) z_(j_5)^(\( ell \)) z_(j_6)^(\( ell \))] thin\
= & C_W^3 #scale(x: 180%, y: 180%)[\(] delta_(i_1 i_2) delta_(i_3 i_4) delta_(i_5 i_6) + delta_(i_1 i_3) delta_(i_2 i_4) delta_(i_5 i_6) + delta_(i_1 i_4) delta_(i_2 i_3) delta_(i_5 i_6) thin\
 & quad + delta_(i_1 i_2) delta_(i_3 i_5) delta_(i_4 i_6) + delta_(i_1 i_3) delta_(i_2 i_5) delta_(i_4 i_6) + delta_(i_1 i_5) delta_(i_2 i_3) delta_(i_4 i_6) thin\
 & quad + delta_(i_1 i_2) delta_(i_5 i_4) delta_(i_3 i_6) + delta_(i_1 i_5) delta_(i_2 i_4) delta_(i_3 i_6) + delta_(i_1 i_4) delta_(i_2 i_5) delta_(i_3 i_6) thin\
 & quad + delta_(i_1 i_5) delta_(i_3 i_4) delta_(i_2 i_6) + delta_(i_1 i_3) delta_(i_5 i_4) delta_(i_2 i_6) + delta_(i_1 i_4) delta_(i_5 i_3) delta_(i_2 i_6) thin\
 & quad + delta_(i_5 i_2) delta_(i_3 i_4) delta_(i_1 i_6) + delta_(i_5 i_3) delta_(i_2 i_4) delta_(i_1 i_6) + delta_(i_5 i_4) delta_(i_2 i_3) delta_(i_1 i_6) #scale(x: 180%, y: 180%)[\)] 1 / n_ell^3 sum_(i \, j \, k = 1)^(n_ell) bb(E) [z_i^(\( ell \)) z_i^(\( ell \)) z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \))] thin \, $

再次注意第 $\( ell + 1 \)$ 层权重与第 $ell$ 层预激活的独立性。最后一行我们看到，对六个权重作三个威克收缩有十五种不同方式。

正如对四点关联函数所见，全六点关联函数的神经元指标结构对#emph[任意]层都相同，并与一个常数张量成正比，该张量由上面括号中带有那些克罗内克 δ 的对象给出。这提示我们把六点关联函数分解为

$ bb(E) [z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) z_(i_3)^(\( ell \)) z_(i_4)^(\( ell \)) z_(i_5)^(\( ell \)) z_(i_6)^(\( ell \))] equiv (delta_(i_1 i_2) delta_(i_3 i_4) delta_(i_5 i_6) + dots.h + delta_(i_5 i_4) delta_(i_2 i_3) delta_(i_1 i_6)) G_6^(\( ell \)) thin \, $<eq:deep-linear-six-point-decomposition>

其中神经元依赖由那个复杂的克罗内克 δ 乘积之和封装，而层依赖仅由 $G_6^(\( ell \))$ 捕捉。

现在，为了找到 $G_6^(\( ell \))$ 的递归，我们需要在代入分解 @eq:deep-linear-six-point-decomposition 后计算求和

$ 1 / n_ell^3 sum_(i \, j \, k = 1)^(n_ell) bb(E) [z_i^(\( ell \)) z_i^(\( ell \)) z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \))] thin $

给定这种神经元指标模式，求和里实际上只有三类项。特别地，有一项形如

$ 1 / n_ell^3 sum_(i \, j \, k = 1)^(n_ell) delta_(i i) delta_(j j) delta_(k k) = 1 thin \, $

六项形如

$ 1 / n_ell^3 sum_(i \, j \, k = 1)^(n_ell) delta_(i j) delta_(j i) delta_(k k) = 1 / n_ell thin \, $

以及八项形如

$ 1 / n_ell^3 sum_(i \, j \, k = 1)^(n_ell) delta_(i j) delta_(j k) delta_(k i) = 1 / n_ell^2 thin . $

把所有项放在一起，我们得到全六点关联函数层依赖的递归

$ G_6^(\( ell + 1 \)) = C_W^3 (1 + 6 / n_ell + 8 / n_ell^2) G_6^(\( ell \)) thin \, $

其解很简单：

$ G_6^(\( ell \)) = & C_W^(3 ell) [product_(ell' = 1)^(ell - 1) (1 + 6 / n_(ell') + 8 / n_(ell')^2)] (G_2^(\( 0 \)))^3 thin\
= & [product_(ell' = 1)^(ell - 1) (1 + 6 / n_(ell') + 8 / n_(ell')^2)] (G_2^(\( ell \)))^3 thin . $

这里我们使用了初始条件 @eq:deep-linear-gaussian-first-layer $G_6^(\( 0 \)) = (G_2^(\( 0 \)))^3$，最后一行代入了单输入方差的解 @eq:deep-linear-exponential-solution。

类似地，我们可以把任意 $2 m$ 点关联函数分解为

$ bb(E) [z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) dots.h.c z_(i_(2 m - 1))^(\( ell \)) z_(i_(2 m))^(\( ell \))] = (sum_("所有配对") delta_(i_(k_1) i_(k_2)) dots.h.c delta_(i_(k_(2 m - 1)) i_(k_(2 m)))) G_(2 m)^(\( ell \)) thin \, $<eq:deep-linear-inductive-ansatz>

并用类似操作证明层依赖 $G_(2 m)^(\( ell \))$ 满足递归

$ G_(2 m)^(\( ell + 1 \)) = c_(2 m) \( n_ell \) thin C_W^m G_(2 m)^(\( ell \)) thin \, $

其中组合因子 $c_(2 m) \( n \)$ 由

$ c_(2 m) \( n \) = (1 + 2 / n) (1 + 4 / n) dots.h.c (1 + frac(2 m - 2, n)) = frac((n / 2 - 1 + m) !, (n / 2 - 1) !) (2 / n)^m thin . $<eq:combinatorial-2m>

给出。我们写出这个因子的显式形式只是为了完整。如果你坚持要检验这个因子，注意它对 $2 m = 2 \, 4 \, 6$ 给出了正确的组合因子，不过我强烈建议你不要对任何其他特定 $m$ 值显式写出所有项。总体而言，这个递归仍然只是一串简单乘法，其解很简单：

$ G_(2 m)^(\( ell \)) = [product_(ell' = 1)^(ell - 1) c_(2 m) \( n'_ell \)] (G_2^(\( ell \)))^m med . $<eq:2m-full-solution>

数学到此为止，该讲物理了。#footnote[如果你#emph[确实]想要更多数学，请查看 \[26\]，那里给出了这些 $2 m$ 点关联函数的另一种推导以及分布 $p #scale(x: 120%, y: 120%)[\(] z^(\( ell \)) #scale(x: 120%, y: 120%)[\|] x #scale(x: 120%, y: 120%)[\)]$ 的非微扰表达式。]

==== 物理：微扰论的失效与混沌的涌现
<physics-breakdown-of-perturbation-theory-and-the-emergence-of-chaos>
让我们稍微摆弄一下公式 @eq:2m-full-solution，取各种极限。为简单起见，设所有隐藏层宽度相等，均为 $n_1 = n_2 = dots.h = n_(L - 1) equiv n$，并且只关注输出分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] x)$。

- 一方面，如果我们把网络宽度送到无穷 $n arrow.r oo$，同时保持深度 $L$ 固定，那么所有组合因子 @eq:combinatorial-2m 都变为 1：

  $ lim_(n arrow.r oo) c_(2 m) \( n \) = 1 thin . $

  在这个无限宽极限下，所有关联函数 @eq:2m-full-solution 都由其高斯值给出：

  $ G_(2 m)^(\( L \)) = (G_2^(\( L \)))^m thin \, $<eq:deep-linear-higher-order-gaussian-limit>

  输出分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] x)$ 恰好是高斯的。更一般地，即使对多个输入，输出分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 仍保持高斯，协方差为 $G_(alpha_1 alpha_2)^(\( L \)) = C_W^L (1 / n_0 sum_(i = 1)^(n_0) x_(i \; alpha_1) x_(i \; alpha_2))$。由于这个分布等价于用权重方差 $C_W^L$ 初始化的单层网络的分布，我们看到这类网络终究并非真正深。

- 另一方面，如果我们把深度送到无穷 $L arrow.r oo$，同时保持宽度 $n$ 固定，那么所有组合因子都固定且大于 1，$c_(2 m) > 1$。这意味着 $2 m > 2$ 的更高点关联函数都将指数爆炸：

  $ G_(2 m)^(\( L \)) = #scale(x: 180%, y: 180%)[\[] c_(2 m) \( n \) #scale(x: 180%, y: 180%)[\]]^(L - 1) (G_2^(\( L \)))^m thin . $<eq:deep-linear-higher-order-chaotic-limit>

  注意即使我们通过设置 $C_W = 1$ 把网络调到临界点、使两点关联函数固定为 $G_2^(\( ell \)) = G_2^(\( 0 \))$，这种行为仍持续存在。这显式说明了上一节的大宽度分析在网络深度过大时如何失效。此外，这些关联函数所隐含的分布至少可以说是极度非高斯的，实践中这类网络的输出会从一次实例到另一次实例混沌地涨落。这样的网络完全无法使用。

- 显然这些极限不可交换，即

  $ lim_(n arrow.r oo) lim_(L arrow.r oo) G_(2 m)^(\( L \)) eq.not lim_(L arrow.r oo) lim_(n arrow.r oo) G_(2 m)^(\( L \)) thin . $

  不过，我们可以同时把宽度和深度送到无穷 $n \, L arrow.r oo$，同时保持它们的比固定，构造一个#emph[插值解]：

  $ r equiv L / n thin . $

  注意到我们可以把组合因子展开为

  $ c_(2 m) \( n \) = 1 + 1 / n (sum_(s = 1)^(m - 1) 2 s) + O #h(-0.17em) (1 / n^2) = 1 + frac(m \( m - 1 \), n) + O #h(-0.17em) (1 / n^2) thin \, $

  然后利用熟知的指数公式

  $ lim_(L arrow.r oo) [1 + a / L + O #h(-0.17em) (1 / L^2)]^L = e^a thin \, $

  我们可以对给定 $m$ 值和固定深宽比 $r$ 构造任意关联函数的极限值：

  $ G_(2 m)^(\( L \)) arrow.r e^(m \( m - 1 \) r) (G_2^(\( L \)))^m thin . $<eq:interpolating>

  这个解在两个极端极限之间插值：把 $r arrow.r 0$ 送走恢复高斯极限 @eq:deep-linear-higher-order-gaussian-limit；把 $r arrow.r oo$ 送走恢复演示临界性失效的混沌极限 @eq:deep-linear-higher-order-chaotic-limit。#footnote[这个#emph[双标度极限]对应于忽略形如 $L / n^2$、$L^3 / n^5$、$L^120 / n^157$ 等的项；当深度和宽度都大 $n \, L arrow.r oo$ 但比值 $r$ 固定时，它们都是次领头的。

  此外，当我们不只考虑给定 $2 m$ 的某个关联函数，而是考虑#emph[所有]关联函数的集合时，使用这个插值解有一个非常微妙之处——尽管是理论上的微妙之处。也就是说，对任意#emph[有限] $n \, L$——无论多大——总存在更高点关联函数，使指数近似 @eq:interpolating 失效，因为 $m \( m - 1 \)$ 的因子变得太大。也就是说，由于我们构造插值解时假设 $m$ 固定，当 $m$ 足够大时，这样的解可能失效。]

让我们再稍微摆弄一下临界点 $G_2^(\( L \)) = G_2^(\( 0 \))$ 处的最后插值公式 @eq:interpolating。这里，支配连通四点关联函数 @eq:four-point-decompose-connected 的有限宽差 @eq:leading-four-point-correction 变为

$ G_4^(\( L \)) - (G_2^(\( L \)))^2 & = (e^(2 r) - 1) (G_2^(\( 0 \)))^2 thin\
 & = 2 r (G_2^(\( 0 \)))^2 + O #h(-0.17em) (r^2) thin . $

这再现了四次耦合随深宽比的#emph[跑动] @eq:leading-four-point-correction。类似地，支配连通六点关联函数 @eq:C6 层依赖的相应量为

$ G_6^(\( L \)) - 3 G_2^(\( L \)) G_4^(\( L \)) + 2 (G_2^(\( L \)))^3 & = (e^(6 r) - 3 e^(2 r) + 2) (G_2^(\( 0 \)))^3\
 & = 12 r^2 (G_2^(\( 0 \)))^3 + O #h(-0.17em) (r^3) thin \, $

它按深宽比的#emph[平方]标度。因此，对深宽比 $r$ 足够小的大网络，连通六点关联函数比连通四点关联函数更加被压低。这与我们在 @sec:perturbation 中的评论一致：神经网络遵循#emph[近高斯]统计，连通关联函数具有层级结构。特别地，我们在这里看到关联函数的标度由同一个 $r$ 小参数控制，更高点连通关联函数被该参数的更高次幂压低。这意味着对小的 $r$，我们应该能够一致地截断分布，只计算到 $r$ 的固定阶数。
