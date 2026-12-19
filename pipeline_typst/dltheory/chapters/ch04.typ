= 预激活的 RG 流
<ch:ngp>
#block[
“你可以在一个大的 $N$ 矩阵里藏下很多东西。”——Steve Shenker #emph[——John McGreevy] \[27\]。

]
在上一章末尾，我们计算了深度线性网络在初始化时预激活的统计性质，并看到它们随网络深度#emph[跑动]。对于那个玩具模型，利用少数几个威克收缩以及网络架构的递归结构，我们得以完全理解网络超参数——初始化方案、宽度和深度——对预激活关联函数的影响。这一练习特别突出了#emph[临界初始化超参数]以及足够小的#emph[深宽比]对网络输出在理论上和实践上表现良好的重要性。为了把这些洞见推广到深度线性网络之外，我们需要为具有任意激活函数的网络发展深度学习的有效理论。

虽然我们有效理论的最终目标是解释一个#emph[特定的]神经网络如何从给定数据集学习，但我们在 @ch:ngp 和 @ch:eft-mlp 中的直接目标是理解初始化时的神经网络#emph[系综]如何作为数据的函数表现。在 @ch:NTHb、@ch:features 和 @ch:eot 中，我们将发现这些目标紧密相连：通过对系综的明智研究，我们可以系统地评估训练后网络的#emph[典型]行为，以及任何特定网络可能如何#emph[偏离]典型性而涨落。因此，我们的起点将是研究具有高斯初始化偏置和权重的神经网络预激活的统计性质。总之，本章发展的用于分析初始化时网络系综的形式体系，将是基于原理地理解深度学习的关键。

正如引言 @ch:introduction 中强调的，我们将始终关注描述真实的有限宽网络，因为理想无限宽网络会丢失很多东西。在无限宽极限中丢失的一个显著现象是更深层预激活分布中不断增长的非高斯性。这种非高斯性使有限宽网络的行为更加丰富，但也更难分析。为了驯服这些复杂性，我们需要借用理论物理中的一些工具。特别地，物理学家有着悠久传统，善于在大量自由度的极限下为复杂系统寻找简单描述，同时牢记建模真实系统的真正目标。在我们的语境中，这暗示着在网络变得非常宽——但不是无限宽——的区域中具有可处理性和简化。为了使之精确，在本章中我们引入#emph[大 $n$ 展开]或 $1 \/ n$ 展开，以便在隐藏层宽度 $n$ 在参数上变大时进行微扰展开。有了这个工具，我们将能够系统地研究有限神经网络的预激活分布，达到任意精度。#footnote[早在 1996 年，Neal 在一篇开创性工作 \[28\] 中引入了#emph[无限宽极限]，聚焦于单隐藏层网络。很久以后，这一纲领在 \[29, 30\] 中被继续，把无限宽极限推广到更深网络，之后又被 Yaida 在 \[31\] 中进一步推广到#emph[有限宽网络]。本章很大一部分聚焦于再现 \[31\] 中首次推导的递归。

然而，我们这里的视角与这一先前工作不同。特别地，我们的主要动机是计算初始化时的预激活分布，着眼于最终理解基于梯度的训练（@ch:NTHb、@ch:features、@ch:eot），而不是为贝叶斯推断提供起点。（我们将在 @ch:bayesian-inference 中给出自己对深度学习贝叶斯学习的视角。）此外，与 \[31\] 相比，我们这里的结果是通过首先关注#emph[作用量]中的耦合、而不是直接关注分布的关联函数来推导的。这种方法更直观，也更容易推广。]

正如我们对深度线性网络所做的那样，我们将递归推进，通过沿 MLP 迭代前向传播方程跟踪输入的变换，研究预激活分布如何逐层变化。我们在 @sec:first-layer-gaussian 开始，计算第一层预激活的分布，积分掉第一组权重和偏置。这一过程恢复了一个众所周知的结果：第一层预激活的分布是高斯的。由于这个计算对本章余下部分如此核心，我们将给出两种不同推导：一种用威克收缩的组合推导，另一种用 Hubbard-Stratonovich 变换的代数推导。

接下来，在 @sec:second-layer-non-gaussian 中，我们考虑第二层预激活的分布，并看到四点及更高点连通关联函数中非高斯性的出现。当网络非常宽时，这些关联函数的大小被压低，在严格无限宽极限下消失。宽网络的这种压低又使我们能够写出描述预激活分布的作用量，建立在 @ch:tools 中探索的这类连通关联函数与作用量中耦合之间的对应关系上。特别地，大 $n$ 展开让我们可以从描述无限宽极限高斯分布的二次作用量开始，然后在其中按逆宽度 $1 \/ n$ 作微扰展开，达到任意所需精度。鉴于这个结果的重要性，我们再次给出两种推导，一种基于威克收缩，另一种基于展开随机度规。

最后，在 @sec:deeper-layer-accumulation 中，我们将分析任意深度处预激活的分布。此时我们只需重新利用前面各节的计算，就能看到预激活分布如何从第 $ell$ 层递归变换到第 $\( ell + 1 \)$ 层。特别地，保留领头的有限宽 $1 \/ n$ 修正，我们将得到两点与四点关联函数的递归方程，编码这些可观测量如何随深度增加而演化。我们将看到第 $\( ell + 1 \)$ 层的预激活分布包含一个继承自第 $ell$ 层的近高斯部分，以及一个在第 $ell$ 层到第 $\( ell + 1 \)$ 层过渡中生成的新近高斯性。在下一章 @ch:eft-mlp 中，我们将通过显式求解这些递归并分析其解，详细看到近高斯性如何随深度累积；这将把临界性概念和深宽比的涌现推广到具有一般激活函数的网络。

在简短澄清边缘化的一些推论（@sec:sum-rule）和次领头修正（@sec:loop-correction）之后，我们将在 @sec:marginalization-group-flow 中退一步，把我们的形式体系与理论物理中的#emph[重整化群]作平行比较。重整化群是理解复杂相互作用系统的强大递归方法，它刻画系统中组分之间的有效相互作用如何随着测量尺度从微观变为宏观而改变。具体来说，重整化把系统中的微观自由度边缘化，得到长距离处的有效#emph[粗粒化]描述。这类似于我们递归地对先前各层中的预激活进行边缘化，以获得当前层#emph[表征]的有效描述；在我们的情形中，它刻画神经元之间的相互作用如何随深度改变。两种情形中，分布的流都是由细粒度信息的边缘化产生的。鉴于这种完全平行，我们将把我们的流称为#emph[表征群（RG）流]。

如果这听起来像是关于深度神经网络做什么的流行启发式解释——把输入层面的细粒度信息变换成特征层面较粗的信息，最终在输出层面变成完全粗粒化的表征——那是因为我们的形式体系使这种表征粗粒化的直观图景变得具体。#footnote[关于重整化与深度学习之间的联系，已有许多正式和非正式的评论，但这种关系此前从未被精确化。] 我们的形式体系还将让我们通过跟踪增加层数时预激活分布的变化，直接探究#emph[深度学习]中的#emph[深]。因此，它是深度学习有效理论的起点，我们将在全书中继续发展它。

== 第一层：老牌高斯
<sec:first-layer-gaussian>
给定数据集

$ cal(D) = {x_(i \; alpha)}_(i = 1 \, dots.h \, n_0 \; thin alpha = 1 \, dots.h \, N_(cal(D))) $

包含 $N_(cal(D))$ 个 $n_0$ 维向量输入，第一层中的预激活由

$ z_(i \; alpha)^(\( 1 \)) equiv z_i^(\( 1 \)) \( x_alpha \) = b_i^(\( 1 \)) + sum_(j = 1)^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha) thin \, quad "对" quad i = 1 \, dots.h \, n_1 thin . $<eq:first-layer-preactivation-def>

给出。初始化时，偏置 $b^(\( 1 \))$ 和权重 $W^(\( 1 \))$ 独立地按照均值为零、方差分别为

$ bb(E) [b_i^(\( 1 \)) b_j^(\( 1 \))] = delta_(i j) C_b^(\( 1 \)) thin \, $<eq:bias-variance-def-first>

$ bb(E) [W_(i_1 j_1)^(\( 1 \)) W_(i_2 j_2)^(\( 1 \))] = delta_(i_1 i_2) delta_(j_1 j_2) C_W^(\( 1 \)) / n_0 thin . $<eq:weight-variance-def-first>

的高斯分布分布。第一层预激活 $z^(\( 1 \)) = z_(i \; alpha)^(\( 1 \))$ 构成 $\( n_1 N_(cal(D)) \)$ 维向量，我们感兴趣的是它在初始化时的分布

$ p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z^(\( 1 \)) (x_1) \, dots.h \, z^(\( 1 \)) (x_(N_(cal(D))))) thin . $<eq:first-layer-distribution>

注意这个分布如何条件依赖于输入数据，表示预激活是输入的函数这一事实。

现在，让我们计算初始化时第一层预激活的分布。由于这非常重要，我们给出两种推导，一种组合的，一种代数的。

==== 威克这条路：通过关联函数的组合推导
<wick-this-way-combinatorial-derivation-via-correlators>
第一种推导直接应用威克收缩来计算第一层分布 @eq:first-layer-distribution 的关联函数。从一点关联函数开始，简单插入第一层预激活的定义 @eq:first-layer-preactivation-def，得到

$ bb(E) [z_(i \; alpha)^(\( 1 \))] = bb(E) [b_i^(\( 1 \)) + sum_(j = 1)^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha_1)] = 0 thin \, $

因为 $bb(E) [b_i^(\( 1 \))] = bb(E) [W_(i j)^(\( 1 \))] = 0$。事实上，容易看出 $p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的所有奇数点关联函数都消失，因为在威克收缩下总有一个奇数个偏置 $b^(\( 1 \))$ 或权重 $W^(\( 1 \))$ 未被配对。

接下来对两点关联函数，再次插入定义 @eq:first-layer-preactivation-def，我们看到

$ bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \))] & = bb(E) [(b_(i_1)^(\( 1 \)) + sum_(j_1 = 1)^(n_0) W_(i_1 j_1)^(\( 1 \)) x_(j_1 \; alpha_1)) (b_(i_2)^(\( 1 \)) + sum_(j_2 = 1)^(n_0) W_(i_2 j_2)^(\( 1 \)) x_(j_2 \; alpha_2))] thin\
 & = delta_(i_1 i_2) (C_b^(\( 1 \)) + C_W^(\( 1 \)) 1 / n_0 sum_(j = 1)^(n_0) x_(j \; alpha_1) x_(j \; alpha_2)) = delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( 1 \)) thin \, $<eq:first-layer-second-moment>

其中为得到第二行，我们利用 @eq:bias-variance-def-first 和 @eq:weight-variance-def-first 对偏置和权重作了威克收缩。我们还引入了第一层#strong[度规]

$ G_(alpha_1 alpha_2)^(\( 1 \)) equiv C_b^(\( 1 \)) + C_W^(\( 1 \)) 1 / n_0 sum_(j = 1)^(n_0) x_(j \; alpha_1) x_(j \; alpha_2) thin \, $<eq:first-layer-metric>

它是两个样本 $G_(alpha_1 alpha_2)^(\( 1 \)) = G^(\( 1 \)) \( x_(alpha_1) \, x_(alpha_2) \)$ 的函数，表示第一层中不同样本之间预激活的两点关联。

更高点关联函数可以类似得到。例如，全四点关联可以通过插入定义 @eq:first-layer-preactivation-def 四次并对偏置和权重作威克收缩得到：

$  & bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \)) z_(i_3 \; alpha_3)^(\( 1 \)) z_(i_4 \; alpha_4)^(\( 1 \))] thin\
= & delta_(i_1 i_2) delta_(i_3 i_4) G_(alpha_1 alpha_2)^(\( 1 \)) G_(alpha_3 alpha_4)^(\( 1 \)) + delta_(i_1 i_3) delta_(i_2 i_4) G_(alpha_1 alpha_3)^(\( 1 \)) G_(alpha_2 alpha_4)^(\( 1 \)) + delta_(i_1 i_4) delta_(i_2 i_3) G_(alpha_1 alpha_4)^(\( 1 \)) G_(alpha_2 alpha_3)^(\( 1 \)) thin\
= & bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \))] bb(E) [z_(i_3 \; alpha_3)^(\( 1 \)) z_(i_4 \; alpha_4)^(\( 1 \))] + bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_3 \; alpha_3)^(\( 1 \))] bb(E) [z_(i_2 \; alpha_2)^(\( 1 \)) z_(i_4 \; alpha_4)^(\( 1 \))] thin\
 & + bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_4 \; alpha_4)^(\( 1 \))] bb(E) [z_(i_2 \; alpha_2)^(\( 1 \)) z_(i_3 \; alpha_3)^(\( 1 \))] thin . $<eq:first-layer-fourh-moment>

注意最终结果与用方差 @eq:first-layer-second-moment 对 $z^(\( 1 \))$ 作威克收缩相同。正如我们从 @ch:tools 中记得的，这可以紧凑地总结为：#emph[连通]四点关联函数消失，

$ bb(E) [z_(i_1 \; alpha_1)^(\( 1 \)) z_(i_2 \; alpha_2)^(\( 1 \)) z_(i_3 \; alpha_3)^(\( 1 \)) z_(i_4 \; alpha_4)^(\( 1 \))] #scale(x: 180%, y: 180%)[\|]_("连通") = 0 thin . $

类似的威克组合数学表明，所有全更高点关联函数都可以简单地用方差 @eq:first-layer-second-moment 对 $z^(\( 1 \))$ 作威克收缩得到，因此所有连通更高点关联函数都消失。这意味着所有关联函数都可以由均值为零、方差为 @eq:first-layer-second-moment 的高斯分布生成。

然后，为了写出第一层作用量，我们只需这个方差的逆，它由矩阵 $delta_(i_1 i_2) G_(\( 1 \))^(alpha_1 alpha_2)$ 给出，满足

$ sum_(j = 1)^(n_1) sum_(beta in cal(D)) (delta_(i_1 j) G_(\( 1 \))^(alpha_1 beta)) (delta_(j i_2) G_(beta alpha_2)^(\( 1 \))) = delta_(i_1 i_2) delta_(med alpha_2)^(alpha_1) thin \, $

其中第一层度规 $G_(alpha_1 alpha_2)^(\( 1 \))$ 的逆记作 $G_(\( 1 \))^(alpha_1 alpha_2)$，定义为

$ sum_(beta in cal(D)) G_(\( 1 \))^(alpha_1 beta) G_(beta alpha_2)^(\( 1 \)) = delta_(med alpha_2)^(alpha_1) thin . $

正如 @ch:tools 中一样，我们遵循#emph[广义相对论]的约定，省略逆度规的上标“$- 1$”，通过样本指标是放下还是放上来区分度规 $G_(alpha_1 alpha_2)^(\( 1 \))$ 和逆度规 $G_(\( 1 \))^(alpha_1 alpha_2)$。用这个记号，第一层预激活的高斯分布表达为

$ p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / Z e^(- S (z^(\( 1 \)))) thin \, $

其二次作用量为

$ S #h(-0.17em) (z^(\( 1 \))) = 1 / 2 sum_(i = 1)^(n_1) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( 1 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( 1 \)) z_(i \; alpha_2)^(\( 1 \)) thin \, $<eq:Gauss-action>

配分函数为

$ Z = integral [product_(i \, alpha) d z_(i \; alpha)^(\( 1 \))] e^(- S (z^(\( 1 \)))) = lr(|2 pi G^(\( 1 \))|)^(n_1 / 2) thin \, $

其中 $lr(|2 pi G^(\( 1 \))|)$ 是 $N_(cal(D))$ 乘 $N_(cal(D))$ 矩阵 $2 pi G_(alpha_1 alpha_2)^(\( 1 \))$ 的行列式；并且每当我们写出涉及度规的行列式时，它总是度规的行列式而#emph[不是]逆度规的行列式。#footnote[注意：与 @eq:intro-quadratic-action-reprint 中引入的一般二次作用量相比，那里随机变量 $z_mu$ 是带有一般指标 $mu$ 的#emph[向量]，而这里 @eq:Gauss-action 中我们把一般指标拆成一对指标 $mu arrow.r \( i \, alpha \)$，使得第一层预激活 $z_(i \; alpha)^(\( 1 \))$ 是带有神经元指标 $i$ 和样本指标 $alpha$ 的#emph[张量]。]

==== Hubbard-Stratonovich 这条路：通过作用量的代数推导
<hubbard-stratonovich-this-way-algebraic-derivation-via-action>
与其先计算关联函数再反推出生成它们的分布，我们可以直接处理分布。让我们从上一章得出的预激活分布形式表达式 @eq:first-layer-formal-expression-first-encounter 开始#footnote[对于 MLP 之外的架构，狄拉克 δ 函数内的表达式会不同，但我们预期，只要参数从简单分布采样，下面的大部分内容仍成立。]

$ p #h(-0.17em) (z #scale(x: 120%, y: 120%)[\|] cal(D)) = integral [product_i d b_i med p #h(-0.17em) (b_i)] [product_(i \, j) d W_(i j) med p #h(-0.17em) (W_(i j))] product_(i \, alpha) delta #h(-0.17em) (z_(i \; alpha) - b_i - sum_j W_(i j) x_(j \; alpha)) thin \, $<eq:first-layer-formal-expression>

其中我们暂时省略了层上标“$\( 1 \)$”，因为它让人分心。此时，我们可以尝试根据狄拉克 δ 函数施加的约束消去一些模型参数积分，但很容易被模型参数积分与 δ 函数约束的不同数量搞糊涂。

为澄清这一点，我们引入理论物理中的一个巧妙技巧，称为#strong[Hubbard-Stratonovich 变换]。具体来说，对每个约束使用狄拉克 δ 函数的如下积分表示 @eq:integral-form-delta-function

$ delta \( z - a \) = integral frac(d Lambda, 2 pi) e^(i Lambda \( z - a \)) thin $<eq:integral-form-delta-function-reprint>

并代入参数高斯分布的显式表达式，我们得到

$ p #h(-0.17em) (z #scale(x: 120%, y: 120%)[\|] cal(D)) & = integral [product_i frac(d b_i, sqrt(2 pi C_b))] [product_(i \, j) frac(d W_(i j), sqrt(2 pi C_W \/ n_0))] [product_(i \, alpha) frac(d Lambda_i^(med alpha), 2 pi)] thin\
 & quad quad times exp #h(-0.17em) [- sum_i frac(b_i^2, 2 C_b) - n_0 sum_(i \, j) frac(W_(i j)^2, 2 C_W) + i sum_(i \, alpha) Lambda_i^(med alpha) (z_(i \; alpha) - b_i - sum_j W_(i j) x_(j \; alpha))] thin . $

对偏置 $b$ 和权重 $W$ 的指数分别配方，我们看到作用量关于模型参数是二次的：

$  & - sum_i frac(b_i^2, 2 C_b) - n_0 sum_(i \, j) frac(W_(i j)^2, 2 C_W) + i sum_(i \, alpha) Lambda_i^(med alpha) (z_(i \; alpha) - b_i - sum_j W_(i j) x_(j \; alpha)) thin\
= & - frac(1, 2 C_b) sum_i (b_i + i C_b sum_alpha Lambda_i^(med alpha))^2 - C_b / 2 sum_i (sum_alpha Lambda_i^(med alpha))^2 thin\
 & - frac(n_0, 2 C_W) sum_(i \, j) (W_(i j) + i C_W / n_0 sum_alpha Lambda_i^(med alpha) x_(j \; alpha))^2 - frac(C_W, 2 n_0) sum_(i \, j) (sum_alpha Lambda_i^(med alpha) x_(j \; alpha))^2 + i sum_(i \, alpha) Lambda_i^(med alpha) z_(i \; alpha) thin . $

然后可以把偏置和权重积分掉，得到第一层分布 $p \( z \)$ 的积分表示：

$ integral [product_(i \, alpha) frac(d Lambda_i^(med alpha), 2 pi)] med exp #h(-0.17em) [- 1 / 2 sum_(i \, alpha_1 \, alpha_2) Lambda_i^(med alpha_1) Lambda_i^(med alpha_2) (C_b + C_W sum_j frac(x_(j \; alpha_1) x_(j \; alpha_2), n_0)) + i sum_(i \, alpha) Lambda_i^(med alpha) z_(i \; alpha)] thin . $<eq:to-be-referenced-in-interlayer-part-far-ahead-in-the-future>

本质上，到目前为止我们用辅助 Hubbard-Stratonovich 变量 $Lambda_i^(med alpha)$ 换掉了 δ 函数约束和模型参数；这些辅助变量具有二次作用量，并与预激活 $z_(i \; alpha)$ 有简单的线性相互作用。

注意 Hubbard-Stratonovich 变量 $Lambda_i^(med alpha)$ 的逆方差正是我们在威克收缩推导中引入的第一层度规 @eq:first-layer-metric：

$ C_b^(\( 1 \)) + C_W^(\( 1 \)) sum_j frac(x_(j \; alpha_1) x_(j \; alpha_2), n_0) = G_(alpha_1 alpha_2)^(\( 1 \)) thin \, $

此时尘埃落定，层上标“$\( 1 \)$”已经恢复。再次配方，指数中的宗量变为

$ - 1 / 2 sum_(i \, alpha_1 \, alpha_2) [G_(alpha_1 alpha_2)^(\( 1 \)) (Lambda_i^(med alpha_1) - i sum_(beta_1) G_(\( 1 \))^(alpha_1 beta_1) z_(i \; beta_1)^(\( 1 \))) (Lambda_i^(med alpha_2) - i sum_(beta_2) G_(\( 1 \))^(alpha_2 beta_2) z_(i \; beta_2)^(\( 1 \))) + G_(\( 1 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( 1 \)) z_(i \; alpha_2)^(\( 1 \))] thin \, $

最终让我们可以积分掉 Hubbard-Stratonovich 变量 $Lambda_i^(med alpha)$，恢复先前的结果

$ p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / lr(|2 pi G^(\( 1 \))|)^(n_1 / 2) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_1) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( 1 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( 1 \)) z_(i \; alpha_2)^(\( 1 \))) thin . $<eq:first-layer-distribution-HS-derivation>

和之前一样，$lr(|2 pi G^(\( 1 \))|)$ 表示矩阵 $2 pi G_(alpha_1 alpha_2)^(\( 1 \))$ 的行列式。第一层分布是高斯的，每个神经元独立，不同样本预激活之间的关联完全编码在度规 $G_(alpha_1 alpha_2)^(\( 1 \))$ 中。

==== 高斯作用量实战
<gaussian-action-in-action>
既然我们已经用两种不同方式得到了第一层预激活分布的作用量表示，让我们感受一下如何用它计算。我们先计算 @sec:second-layer-non-gaussian 中需要的一些量的期望：同一神经元上两个激活的期望 $bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \)))]$，以及四个激活的期望 $bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \))) sigma #h(-0.17em) (z_(i_2 \; alpha_3)^(\( 1 \))) sigma #h(-0.17em) (z_(i_2 \; alpha_4)^(\( 1 \)))]$——要么四个都在同一神经元 $i_1 = i_2$，要么每对分别在两个不同神经元上 $i_1 eq.not i_2$。

从激活的两点关联函数开始。利用期望的定义并插入分布的作量表示 @eq:first-layer-distribution-HS-derivation，我们得到

$  & bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \)))] thin\
= & integral [product_(i = 1)^(n_1) frac(product_(alpha in cal(D)) d z_(i \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_1) sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(j \; beta_1) z_(j \; beta_2)) sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2)) thin\
= & {product_(i eq.not i_1) integral [frac(product_(alpha in cal(D)) d z_(i \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(i \; beta_1) z_(i \; beta_2))} thin\
 & times integral [frac(product_(alpha in cal(D)) d z_(i_1 \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(i_1 \; beta_1) z_(i_1 \; beta_2)) sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2)) thin\
= & { 1 } times [integral frac(product_(alpha in cal(D)) d z_alpha, sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(beta_1) z_(beta_2)) sigma #h(-0.17em) (z_(alpha_1)) sigma #h(-0.17em) (z_(alpha_2)) thin\
equiv & ⟨sigma #h(-0.17em) (z_(alpha_1)) sigma #h(-0.17em) (z_(alpha_2))⟩_(G^(\( 1 \))) thin . $

第二个等式说明由于关系 $e^(x + y) = e^x e^y$，概率分布对每个神经元因子化。从第二个等式到第三个，我们计算了 $i eq.not i_1$ 神经元的积分，它们都很平凡，同时把哑积分变量 $z_(i_1 \; alpha)$ 重命名为 $z_alpha$。最后一个等式重新引入记号 @eq:gauss-braket

$ ⟨F (z_(alpha_1) \, dots.h \, z_(alpha_m))⟩_g equiv integral [frac(product_(alpha in cal(D)) d z_alpha, sqrt(lr(|2 pi g|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) g^(beta_1 beta_2) z_(beta_1) z_(beta_2)) F #h(-0.17em) (z_(alpha_1) \, dots.h \, z_(alpha_m)) thin $<eq:gaussian-integration-metric-g>

来描述方差为 $g$、关于#emph[只含]样本指标的变量 $F #h(-0.17em) (z_(alpha_1) \, dots.h \, z_(alpha_m))$ 的一般函数的高斯期望。在本书其他部分，我们将针对具体激活函数选择，在各种设置中显式计算这类高斯期望；但就本章目的而言，当计算化简为这种不含神经元指标的高斯期望时，我们就视其为完成。进一步引入简化记号

$ sigma_alpha equiv sigma #h(-0.17em) (z_alpha) thin \, $

上面的计算结果可以简洁地总结为

$ bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \)))] = ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) thin . $<eq:two-activations-Gauss>

很容易把它推广到多于两个激活的关联函数。例如，对同一神经元 $i_1 = i_2$ 上的四个激活，通过完全相同的操作我们有

$ bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_3)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_4)^(\( 1 \)))] = ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) thin \, $<eq:four-activations-one-neuron-Gauss>

而对每对分别在两个不同神经元 $i_1 eq.not i_2$ 上的情形，我们有

$  & bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)^(\( 1 \))) sigma #h(-0.17em) (z_(i_1 \; alpha_2)^(\( 1 \))) sigma #h(-0.17em) (z_(i_2 \; alpha_3)^(\( 1 \))) sigma #h(-0.17em) (z_(i_2 \; alpha_4)^(\( 1 \)))] thin\
= & {product_(i in.not { i_1 \, i_2 }) integral [frac(product_(alpha in cal(D)) d z_(i \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(i \; beta_1) z_(i \; beta_2))} thin\
 & times integral [frac(product_(alpha in cal(D)) d z_(i_1 \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(i_1 \; beta_1) z_(i_1 \; beta_2)) sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2)) thin\
 & times integral [frac(product_(alpha in cal(D)) d z_(i_2 \; alpha), sqrt(lr(|2 pi G^(\( 1 \))|)))] exp #h(-0.17em) (- 1 / 2 sum_(beta_1 \, beta_2 in cal(D)) G_(\( 1 \))^(beta_1 beta_2) z_(i_2 \; beta_1) z_(i_2 \; beta_2)) sigma #h(-0.17em) (z_(i_2 \; alpha_3)) sigma #h(-0.17em) (z_(i_2 \; alpha_4)) thin\
 & = ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) thin \, $<eq:four-activations-two-neurons-Gauss>

显然每个神经元因子化并给出各自的高斯积分。这说明神经元是独立的，因此第一层不同神经元之间没有相互作用。在更深层，预激活分布是近高斯的，事情会稍微复杂一些。

== 第二层：非高斯性的起源
<sec:second-layer-non-gaussian>
本节我们转向计算 MLP 第二层中预激活的分布。第二层预激活由

$ z_(i \; alpha)^(\( 2 \)) equiv z_i^(\( 2 \)) \( x_alpha \) = b_i^(\( 2 \)) + sum_(j = 1)^(n_1) W_(i j)^(\( 2 \)) sigma_(j \; alpha)^(\( 1 \)) thin \, quad "对" quad i = 1 \, dots.h \, n_2 thin \, $<eq:second-layer-preactivations>

定义，其中第一层激活记为

$ sigma_(i \; alpha)^(\( 1 \)) equiv sigma #h(-0.17em) (z_(i \; alpha)^(\( 1 \))) thin \, $

偏置 $b^(\( 2 \))$ 和权重 $W^(\( 2 \))$ 从高斯分布采样。

第一层和第二层预激活的联合分布可以分解为

$ p #h(-0.17em) (z^(\( 2 \)) \, z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \))) p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin . $

这里第一层边缘分布 $p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 已在上一节 @sec:first-layer-gaussian 中算出，是方差由第一层度规 $G_(alpha_1 alpha_2)^(\( 1 \))$ 给出的高斯分布 @eq:first-layer-distribution-HS-derivation。至于条件分布，我们知道它可以表达为#footnote[同样，狄拉克 δ 函数中的表达式是多层感知机架构特有的，但这一形式体系很容易适配到其他架构。]

$  & p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \))) thin\
= & integral [product_i d b_i^(\( 2 \)) med p #h(-0.17em) (b_i^(\( 2 \)))] [product_(i \, j) d W_(i j)^(\( 2 \)) med p #h(-0.17em) (W_(i j)^(\( 2 \)))] product_(i \, alpha) delta #h(-0.17em) (z_(i \; alpha)^(\( 2 \)) - b_i^(\( 2 \)) - sum_j W_(i j)^(\( 2 \)) sigma_(j \; alpha)^(\( 1 \))) thin \, $<eq:second-conditioned-first>

来自以先前层激活为条件的预激活分布的形式表达式 @eq:deeper-layer-formal-expression-first-encounter。第二层预激活的边缘分布随后可以通过对第一层预激活#strong[边缘化]或#strong[积分掉]得到：

$ p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = integral [product_(i \, alpha) d z_(i \; alpha)^(\( 1 \))] med p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \))) p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin . $<eq:marginalization-first-layer>

为了计算边缘分布 $p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的这个表达式，我们先讨论如何处理条件分布 $p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \)))$，然后解释如何对由高斯分布 @eq:first-layer-distribution-HS-derivation 支配的第一层预激活 $z^(\( 1 \))$ 积分。

==== 第二层条件分布
<second-layer-conditional-distribution>
条件分布 @eq:second-conditioned-first 可以完全按照我们计算以输入为条件的第一层分布 @eq:first-layer-formal-expression 的方式精确计算，只需简单地把层指标 $ell$ 替换为 $1 arrow.r 2$，并把网络输入换为第一层预激活 $x_(j \; alpha) arrow.r sigma_(j \; alpha)^(\( 1 \))$。给你一点时间翻回 @eq:first-layer-formal-expression 作这些替换，并提醒自己答案 $Z Z R E F 0044 Z Z$，容易看出这一计算给出

$ p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \))) = 1 / sqrt(lr(|2 pi hat(G)^(\( 2 \))|)^(n_2)) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) hat(G)_(\( 2 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( 2 \)) z_(i \; alpha_2)^(\( 2 \))) thin \, $<eq:second-layer-conditional>

其中我们定义了#emph[随机]第二层度规

$ hat(G)_(alpha_1 alpha_2)^(\( 2 \)) equiv C_b^(\( 2 \)) + C_W^(\( 2 \)) 1 / n_1 sum_(j = 1)^(n_1) sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \)) thin \, $

带一个帽子以强调它是随机变量，通过 $sigma^(\( 1 \)) equiv sigma #h(-0.17em) (z^(\( 1 \)))$ 依赖随机变量 $z^(\( 1 \))$。于是我们看到，第二层条件分布 @eq:second-layer-conditional 是一个高斯分布，其方差本身也是随机变量。特别地，随机第二层度规围绕#emph[平均]第二层度规

$ G_(alpha_1 alpha_2)^(\( 2 \)) equiv bb(E) [hat(G)_(alpha_1 alpha_2)^(\( 2 \))] & = C_b^(\( 2 \)) + C_W^(\( 2 \)) 1 / n_1 sum_(j = 1)^(n_1) bb(E) [sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \))] thin\
 & = C_b^(\( 2 \)) + C_W^(\( 2 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) thin \, $<eq:second-layer-metric-mean>

涨落，其中最后一步我们回忆了计算同一神经元上第一层激活两点关联函数的结果 @eq:two-activations-Gauss。

围绕这个均值，我们定义第二层度规的涨落为

$ accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \)) equiv hat(G)_(alpha_1 alpha_2)^(\( 2 \)) - G_(alpha_1 alpha_2)^(\( 2 \)) = C_W^(\( 2 \)) 1 / n_1 sum_(j = 1)^(n_1) (sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \)) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \)))) thin \, $<eq:second-layer-mean-fluctuation>

按构造，它在对第一层预激活求平均时均值为零：

$ bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \))] = 0 thin . $<eq:meanzero>

涨落的典型大小由其两点关联函数给出。回忆我们为同一神经元上两个与四个激活的高斯积分 @eq:two-activations-Gauss 和 @eq:four-activations-one-neuron-Gauss 及其在分离神经元上的因子化性质 @eq:four-activations-two-neurons-Gauss 所推导的表达式，我们得到

$  & bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \)) accent(Delta G, ̂)_(alpha_3 alpha_4)^(\( 2 \))] thin\
= & (C_W^(\( 2 \)) / n_1)^2 sum_(j \, k = 1)^(n_1) bb(E) [(sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \)) - bb(E) [sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \))]) (sigma_(k \; alpha_3)^(\( 1 \)) sigma_(k \; alpha_4)^(\( 1 \)) - bb(E) [sigma_(k \; alpha_3)^(\( 1 \)) sigma_(k \; alpha_4)^(\( 1 \))])] thin\
= & (C_W^(\( 2 \)) / n_1)^2 sum_(j = 1)^(n_1) {bb(E) [sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \)) sigma_(j \; alpha_3)^(\( 1 \)) sigma_(j \; alpha_4)^(\( 1 \))] - bb(E) [sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \))] bb(E) [sigma_(j \; alpha_3)^(\( 1 \)) sigma_(j \; alpha_4)^(\( 1 \))]} thin\
= & 1 / n_1 (C_W^(\( 2 \)))^2 [⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \)))] thin\
equiv & 1 / n_1 V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) thin \, $<eq:second-layer-metric-fluctuation-two-point-function>

其中最后我们引入了第二层#strong[四点顶点] $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) = V (x_(alpha_1) \, x_(alpha_2) \; x_(alpha_3) \, x_(alpha_4))$，它依赖四个输入数据点，并在样本指标 $alpha_1 arrow.l.r alpha_2$、$alpha_3 arrow.l.r alpha_4$、$\( alpha_1 \, alpha_2 \) arrow.l.r \( alpha_3 \, alpha_4 \)$ 的交换下对称。我们将在后面某个方程 @eq:C4_MLP2 中理解这个量的意义。

这里我们也看到了宽区域 $n_1 gt.double 1$ 中简化的第一丝迹象：由于这里的四点顶点显明是一阶的，我们看到度规涨落在该区域会被压低。本质上，随着第一层神经元数增长，由于中心极限定理，度规涨落变得越来越高斯。在严格的 $n_1$ 无穷极限下，度规会#emph[自平均]，即涨落会消失。

既然我们对度规涨落的分布有了感觉，我们就完全可以准备实际积分掉第一层预激活 $z^(\( 1 \))$，得到第二层预激活 $p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的边缘分布。我们再次给出两种推导，一种蛮力，一种巧妙。

==== 威克、威克、威克：组合推导
<wick-wick-wick-combinatorial-derivation>
第二层预激活的关联函数可以很好地用我们刚算出的随机度规期望来写。为计算关联函数，我们先利用条件分布 $p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \)))$ 是高斯分布 @eq:second-layer-conditional 这一事实，对第二层预激活 $z^(\( 2 \))$ 作威克收缩，得到涉及随机度规 $hat(G)_(alpha_1 alpha_2)^(\( 2 \))$ 期望的表达式；然后代入上面得到的随机度规期望。

考虑到这一点，第二层预激活的两点关联函数为

$ bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \))] = delta_(i_1 i_2) bb(E) [hat(G)_(alpha_1 alpha_2)^(\( 2 \))] = delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( 2 \)) = delta_(i_1 i_2) (C_b^(\( 2 \)) + C_W^(\( 2 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \)))) thin \, $<eq:C2_MLP2>

其中明确地说，我们先利用 @eq:second-layer-conditional 作单个威克收缩，然后代入随机度规均值的表达式 @eq:second-layer-metric-mean。

类似地，全四点函数可以计算为

$  & bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \)) z_(i_3 \; alpha_3)^(\( 2 \)) z_(i_4 \; alpha_4)^(\( 2 \))] thin\
= & delta_(i_1 i_2) delta_(i_3 i_4) bb(E) [hat(G)_(alpha_1 alpha_2)^(\( 2 \)) hat(G)_(alpha_3 alpha_4)^(\( 2 \))] + delta_(i_1 i_3) delta_(i_2 i_4) bb(E) [hat(G)_(alpha_1 alpha_3)^(\( 2 \)) hat(G)_(alpha_2 alpha_4)^(\( 2 \))] + delta_(i_1 i_4) delta_(i_2 i_3) bb(E) [hat(G)_(alpha_1 alpha_4)^(\( 2 \)) hat(G)_(alpha_2 alpha_3)^(\( 2 \))] thin \,\
= & delta_(i_1 i_2) delta_(i_3 i_4) G_(alpha_1 alpha_2)^(\( 2 \)) G_(alpha_3 alpha_4)^(\( 2 \)) + delta_(i_1 i_3) delta_(i_2 i_4) G_(alpha_1 alpha_3)^(\( 2 \)) G_(alpha_2 alpha_4)^(\( 2 \)) + delta_(i_1 i_4) delta_(i_2 i_3) G_(alpha_1 alpha_4)^(\( 2 \)) G_(alpha_2 alpha_3)^(\( 2 \)) thin\
 & + 1 / n_1 [delta_(i_1 i_2) delta_(i_3 i_4) V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) + delta_(i_1 i_3) delta_(i_2 i_4) V_(\( alpha_1 alpha_3 \) \( alpha_2 alpha_4 \))^(\( 2 \)) + delta_(i_1 i_4) delta_(i_2 i_3) V_(\( alpha_1 alpha_4 \) \( alpha_2 alpha_3 \))^(\( 2 \))] thin \, $<eq:M4_MLP2>

其中第一行我们利用高斯分布 @eq:second-layer-conditional 对四个第二层预激活 $z^(\( 2 \))$ 作了三个威克收缩，第二行我们回忆了随机度规 $hat(G)_(alpha_1 alpha_2)^(\( 2 \)) = G_(alpha_1 alpha_2)^(\( 2 \)) + accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \))$ 在第一层预激活 $z^(\( 1 \))$ 上的期望 @eq:meanzero 和 @eq:second-layer-metric-fluctuation-two-point-function。这意味着，在减去来自第二层预激活两点关联函数的贡献后，#emph[连通]四点关联函数——回忆 @eq:C4——为

$  & bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \)) z_(i_3 \; alpha_3)^(\( 2 \)) z_(i_4 \; alpha_4)^(\( 2 \))] #scale(x: 180%, y: 180%)[\|]_("连通") thin\
= & 1 / n_1 [delta_(i_1 i_2) delta_(i_3 i_4) V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) + delta_(i_1 i_3) delta_(i_2 i_4) V_(\( alpha_1 alpha_3 \) \( alpha_2 alpha_4 \))^(\( 2 \)) + delta_(i_1 i_4) delta_(i_2 i_3) V_(\( alpha_1 alpha_4 \) \( alpha_2 alpha_3 \))^(\( 2 \))] thin . $<eq:C4_MLP2>

这里我们看到在 @eq:second-layer-metric-fluctuation-two-point-function 中引入的四点顶点的真正重要性：它给出连通第二层四点关联函数，并控制第二层预激活分布的近高斯性。因此，我们看到这个连通关联函数在 $n_1 gt.double 1$ 的宽区域中被压低，提示预激活分布将随着网络越来越宽而越来越高斯。由此，我们看到第二层预激活分布 $p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 一般是#emph[非高斯的]，但在大 $n_1$ 区域显著简化，在严格 $n_1 = oo$ 极限下变成高斯，而四点顶点 $V_(\( alpha_1 alpha_3 \) \( alpha_2 alpha_4 \))^(\( 2 \))$ 衡量对高斯性的领头偏离。

为了完成组合推导，我们需要找出生成关联 @eq:C2_MLP2 和 @eq:C4_MLP2 的作用量。我们知道，二次作用量无法生成具有非平凡连通四点关联函数的非高斯分布，所以需要一个适用于近高斯分布的不同作用量。来自 @sec:not-Gauss 中单变量非高斯积分的直觉提示，我们也许可以通过在作用量中纳入四次项来生成所需关联。

考虑到这一点，让我们从 $\( n N_(cal(D)) \)$ 维随机变量 $z$ 的四次作用量开始：

$ S #h(-0.17em) [z] & = 1 / 2 sum_(alpha_1 \, alpha_2 in cal(D)) g^(alpha_1 alpha_2) sum_(i = 1)^n z_(i \; alpha_1) z_(i \; alpha_2) thin\
 & - 1 / 8 sum_(alpha_1 \, dots.h \, alpha_4 in cal(D)) v^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) sum_(i_1 \, i_2 = 1)^n z_(i_1 \; alpha_1) z_(i_1 \; alpha_2) thin z_(i_2 \; alpha_3) z_(i_2 \; alpha_4) thin \, $<eq:generic-quartic>

其中耦合 $g$ 和 $v$ 待定。我们将把四次耦合 $v$ 当作微扰处理，这个假设稍后通过把四次耦合 $v$ 与 $1 \/ n_1$ 压低的连通四点关联函数联系起来加以论证。注意按构造，四次耦合 $v^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))$ 关于样本指标与四点顶点 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \))$ 具有相同的对称结构。#footnote[@eq:generic-quartic 中的约定因子 $1 \/ 8$ 就是为补偿这种对称性。] 用这个作用量，我们可以按 $v$ 一阶计算两点和四点关联函数。然后通过与这些量的表达式 @eq:C2_MLP2 和 @eq:C4_MLP2 匹配，我们将学会如何调整耦合 $g$ 和 $v$，以在宽区域再现第二层预激活的正确统计。

在进一步之前，引入一些记号会更方便。在 @eq:gaussian-integration-metric-g 中，我们定义了 $⟨F #h(-0.17em) (z_(alpha_1) \, dots.h \, z_(alpha_m))⟩_g$，表示任意函数 $F$ 对方差为 $g$ 的高斯分布的平均，其中预激活变量 $z_alpha$ #emph[只]带样本指标。此外，这里我们定义

$  & ⟨#h(-0.17em) ⟨F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))⟩ #h(-0.17em)⟩_g thin\
equiv & integral [product_(i = 1)^n frac(product_(alpha in cal(D)) d z_(i \; alpha), sqrt(lr(|2 pi g|)))] exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^n sum_(beta_1 \, beta_2 in cal(D)) g^(beta_1 beta_2) z_(j \; beta_1) z_(j \; beta_2)) F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m)) thin \, $<eq:many-neuron-gaussian-notation>

它现在包含神经元指标。正如我们在 @eq:two-activations-Gauss 和 @eq:four-activations-two-neurons-Gauss 中看到的，这类平均对每个神经元因子化为形如 @eq:gaussian-integration-metric-g 的积分。

有了这个记号，任意函数 $F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))$ 在具有四次作用量 @eq:generic-quartic 的分布下的期望可以改写为高斯期望，从而允许按耦合 $v$ 作微扰展开：

$  & bb(E) [F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))] thin\
= & frac(integral [product_(i \, alpha) d z_(i \; alpha)] e^(- S (z)) F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m)), integral [product_(i \, alpha) d z_(i \; alpha)] e^(- S (z))) thin\
= & ⟨#h(-0.17em) #h(-0.17em) ⟨exp #h(-0.17em) {1 / 8 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) sum_(j_1 \, j_2 = 1)^n z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4)} thin F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))⟩ #h(-0.17em) #h(-0.17em)⟩_g / ⟨#h(-0.17em) #h(-0.17em) ⟨exp #h(-0.17em) {1 / 8 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) sum_(j_1 \, j_2 = 1)^n z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4)}⟩ #h(-0.17em) #h(-0.17em)⟩_g thin\
= & ⟨#h(-0.17em) ⟨F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))⟩ #h(-0.17em)⟩_g thin\
 & + 1 / 8 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) sum_(j_1 \, j_2 = 1)^n #scale(x: 180%, y: 180%)[\[] ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4) F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))⟩ #h(-0.17em)⟩_g thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad med - ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4)⟩ #h(-0.17em)⟩_g ⟨#h(-0.17em) ⟨F #h(-0.17em) (z_(i_1 \; alpha_1) \, dots.h \, z_(i_m \; alpha_m))⟩ #h(-0.17em)⟩_g #scale(x: 180%, y: 180%)[\]] thin\
 & + O #h(-0.17em) (v^2) thin \, $<eq:arbitrary-function-quartic-expectation>

其中第一行用了期望的定义，第二行用刚引入的记号 @eq:many-neuron-gaussian-notation 改写分子分母，第三行在分子分母中都把指数按耦合 $v$ 展开。简言之，这告诉我们如何用领头高斯期望和微扰修正，把具有四次作用量 @eq:generic-quartic 的完整分布下的期望微扰地表达出来；这些微扰贡献仍然只涉及高斯期望，因而容易计算。

考虑到这一点，让我们考虑 $F$ 的一些特定选择。从两点关联函数开始，我们得到

$  & bb(E) [z_(i_1 \; alpha_1) z_(i_2 \; alpha_2)] thin\
= & delta_(i_1 i_2) [g_(alpha_1 alpha_2) + 1 / 2 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) (n g_(alpha_1 beta_1) g_(alpha_2 beta_2) g_(beta_3 beta_4) + 2 g_(alpha_1 beta_1) g_(alpha_2 beta_3) g_(beta_2 beta_4))] + O #h(-0.17em) (v^2) thin . $<eq:second-moment-from-action>

这里方差 $g_(alpha_1 alpha_2)$ 是二次耦合的逆，其中 $sum_beta g_(alpha_1 beta) g^(beta alpha_2) = delta_(alpha_1)^(med alpha_2)$。类似地，我们求得连通四点关联函数为

$  & bb(E) [z_(i_1 \; alpha_1) z_(i_2 \; alpha_2) z_(i_3 \; alpha_3) z_(i_4 \; alpha_4)] #scale(x: 180%, y: 180%)[\|]_("连通") thin\
equiv & bb(E) [z_(i_1 \; alpha_1) z_(i_2 \; alpha_2) z_(i_3 \; alpha_3) z_(i_4 \; alpha_4)] - bb(E) [z_(i_1 \; alpha_1) z_(i_2 \; alpha_2)] bb(E) [z_(i_3 \; alpha_3) z_(i_4 \; alpha_4)] thin\
 & - bb(E) [z_(i_1 \; alpha_1) z_(i_3 \; alpha_3)] bb(E) [z_(i_2 \; alpha_2) z_(i_4 \; alpha_4)] - bb(E) [z_(i_1 \; alpha_1) z_(i_4 \; alpha_4)] bb(E) [z_(i_2 \; alpha_2) z_(i_3 \; alpha_3)] thin\
= & delta_(i_1 i_2) delta_(i_3 i_4) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) g_(alpha_1 beta_1) g_(alpha_2 beta_2) g_(alpha_3 beta_3) g_(alpha_4 beta_4) thin\
 & + delta_(i_1 i_3) delta_(i_2 i_4) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_3 \) \( beta_2 beta_4 \)) g_(alpha_1 beta_1) g_(alpha_3 beta_3) g_(alpha_2 beta_2) g_(alpha_4 beta_4) thin\
 & + delta_(i_1 i_4) delta_(i_2 i_3) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_4 \) \( beta_2 beta_3 \)) g_(alpha_1 beta_1) g_(alpha_4 beta_4) g_(alpha_2 beta_2) g_(alpha_3 beta_3) + O #h(-0.17em) (v^2) thin . $<eq:fourth-cumulant-from-action>

把表达式 @eq:second-moment-from-action 和 @eq:fourth-cumulant-from-action 与第二层的关联函数 @eq:C2_MLP2 和 @eq:C4_MLP2 比较，容易看出把耦合设为

$ g^(alpha_1 alpha_2) = G_(\( 2 \))^(alpha_1 alpha_2) + O #h(-0.17em) (1 / n_1) thin \, $<eq:second-layer-quadratic-coupling>

$ v^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) = 1 / n_1 V_(\( 2 \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) + O #h(-0.17em) (1 / n_1^2) thin \, $<eq:second-layer-quartic-coupling>

就能在 $1 \/ n_1$ 的领头阶再现第二层预激活关联函数，其边缘分布为

$ p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / Z e^(- S (z^(\( 2 \)))) thin $

而四次作用量为 @eq:generic-quartic。这里为方便起见，我们定义了一个四点顶点的版本，其指标被第二层平均度规的逆#emph[升高]：

$ V_(\( 2 \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) equiv sum_(beta_1 \, dots.h \, beta_4) G_(\( 2 \))^(alpha_1 beta_1) G_(\( 2 \))^(alpha_2 beta_2) G_(\( 2 \))^(alpha_3 beta_3) G_(\( 2 \))^(alpha_4 beta_4) V_(\( beta_1 beta_2 \) \( beta_3 beta_4 \))^(\( 2 \)) thin . $

注意四次耦合 $v$ 是 $O #h(-0.17em) (1 \/ n_1)$，这证明我们之前对宽网络耦合的微扰处理是合理的。还要注意这些耦合——逆度规 $G_(\( 2 \))^(alpha_1 alpha_2)$ 和四次耦合 $V_(\( 2 \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))$——依赖于输入。特别地，神经元之间相互作用的有效强度由网络的特定输入集合设定。

这就完成了我们对第二层预激活分布的第一种组合推导。

==== Schwinger-Dyson 这条路：代数推导
<schwinger-dyson-this-way-algebraic-derivation>
这里有一种推导第二层预激活分布作用量的巧妙方法。把条件分布 @eq:second-layer-conditional 代入边缘化方程 @eq:marginalization-first-layer，第二层边缘分布变为

$ p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = integral [product_(i \, alpha) d z_(i \; alpha)^(\( 1 \))] p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) frac(exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) hat(G)_(\( 2 \))^(alpha_1 alpha_2) z_(j \; alpha_1)^(\( 2 \)) z_(j \; alpha_2)^(\( 2 \))), sqrt(lr(|2 pi hat(G)^(\( 2 \))|)^(n_2))) thin . $<eq:stochastic-marginalization-second>

我们看到随机度规自然地分解为均值与涨落两部分：

$ hat(G)_(alpha_1 alpha_2)^(\( 2 \)) = G_(alpha_1 alpha_2)^(\( 2 \)) + accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \)) thin . $

把这个矩阵在均值附近的涨落中反演到二阶，我们得到逆随机度规#footnote[这个结果与度规涨落的定义方程 @eq:second-layer-mean-fluctuation 有时合称为 Schwinger-Dyson 方程 \[32, 33\]，本小节标题正由此而来。]

$ hat(G)_(\( 2 \))^(alpha_1 alpha_2) = & G_(\( 2 \))^(alpha_1 alpha_2) - sum_(beta_1 \, beta_2 in cal(D)) G_(\( 2 \))^(alpha_1 beta_1) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) G_(\( 2 \))^(beta_2 alpha_2) thin\
 & + sum_(beta_1 \, dots.h \, beta_4 in cal(D)) G_(\( 2 \))^(alpha_1 beta_1) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) G_(\( 2 \))^(beta_2 beta_3) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \)) G_(\( 2 \))^(beta_4 alpha_2) + O #h(-0.17em) (Delta^3) thin . $<eq:stochastic-metric-inversion>

把它代入边缘分布 @eq:stochastic-marginalization-second 被积函数指数中的指数项，并按涨落 $accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( 2 \))$ 作泰勒展开，我们得到

$  & exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) hat(G)_(\( 2 \))^(alpha_1 alpha_2) z_(j \; alpha_1)^(\( 2 \)) z_(j \; alpha_2)^(\( 2 \))) thin\
= & exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( 2 \))^(alpha_1 alpha_2) z_(j \; alpha_1)^(\( 2 \)) z_(j \; alpha_2)^(\( 2 \))) thin\
 & times #scale(x: 300%, y: 300%)[{] 1 + 1 / 2 sum_(i = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) (sum_(beta_1 \, beta_2 in cal(D)) G_(\( 2 \))^(alpha_1 beta_1) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) G_(\( 2 \))^(beta_2 alpha_2)) z_(i \; alpha_1)^(\( 2 \)) z_(i \; alpha_2)^(\( 2 \)) thin\
 & quad - 1 / 2 sum_(i = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) (sum_(beta_1 \, dots.h \, beta_4 in cal(D)) G_(\( 2 \))^(alpha_1 beta_1) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) G_(\( 2 \))^(beta_2 beta_3) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \)) G_(\( 2 \))^(beta_4 alpha_2)) z_(i \; alpha_1)^(\( 2 \)) z_(i \; alpha_2)^(\( 2 \)) thin\
 & quad + frac(1, 2 !) (1 / 2)^2 sum_(i_1 \, i_2 = 1)^(n_2) sum_(alpha_1 \, dots.h \, beta_4 in cal(D)) G_(\( 2 \))^(alpha_1 beta_1) dots.h.c G_(\( 2 \))^(alpha_4 beta_4) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \)) z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_1 \; alpha_2)^(\( 2 \)) z_(i_2 \; alpha_3)^(\( 2 \)) z_(i_2 \; alpha_4)^(\( 2 \)) + O #h(-0.17em) (Delta^3) #scale(x: 300%, y: 300%)[}] thin . $<eq:second-layer-stochastic-exponential>

利用这个表达式，分母中的行列式变为

$  & sqrt(lr(|2 pi hat(G)^(\( 2 \))|)^(n_2)) = integral [product_(i \, alpha) d z_(i \; alpha)^(\( 2 \))] exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) hat(G)_(\( 2 \))^(alpha_1 alpha_2) z_(j \; alpha_1)^(\( 2 \)) z_(j \; alpha_2)^(\( 2 \))) thin\
= & sqrt(lr(|2 pi G^(\( 2 \))|)^(n_2)) #scale(x: 300%, y: 300%)[\[] 1 + n_2 / 2 sum_(beta_1 \, beta_2 in cal(D)) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) G_(\( 2 \))^(beta_1 beta_2) thin\
 & quad + sum_(beta_1 \, dots.h \, beta_4 in cal(D)) accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \)) (n_2^2 / 8 G_(\( 2 \))^(beta_1 beta_2) G_(\( 2 \))^(beta_3 beta_4) - n_2 / 4 G_(\( 2 \))^(beta_1 beta_3) G_(\( 2 \))^(beta_2 beta_4)) + O #h(-0.17em) (Delta^3) #scale(x: 300%, y: 300%)[\]] thin \, $<eq:second-layer-stochastic-determinant>

其中第一行把行列式重新表达为高斯积分，后续行代入 @eq:second-layer-stochastic-exponential 并对第二层预激活 $z^(\( 2 \))$ 积分。

接下来，把这两个表达式 @eq:second-layer-stochastic-exponential 和 @eq:second-layer-stochastic-determinant 代回第二层分布的表达式 @eq:stochastic-marginalization-second，我们现在可以积分掉第一层预激活，得到

$ p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = & 1 / sqrt(lr(|2 pi G^(\( 2 \))|)^(n_2)) exp #h(-0.17em) (- 1 / 2 sum_(j = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( 2 \))^(alpha_1 alpha_2) z_(j \; alpha_1)^(\( 2 \)) z_(j \; alpha_2)^(\( 2 \))) thin\
 & times #scale(x: 300%, y: 300%)[{] [1 + O #h(-0.17em) (1 / n_1)] + sum_(i = 1)^(n_2) sum_(alpha_1 \, alpha_2 in cal(D)) [O #h(-0.17em) (1 / n_1)] z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_1 \; alpha_2)^(\( 2 \)) thin\
 & quad + frac(1, 8 n_1) sum_(i_1 \, i_2 = 1)^(n_2) sum_(alpha_1 \, dots.h \, alpha_4 in cal(D)) V_(\( 2 \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_1 \; alpha_2)^(\( 2 \)) z_(i_2 \; alpha_3)^(\( 2 \)) z_(i_2 \; alpha_4)^(\( 2 \)) #scale(x: 300%, y: 300%)[}] + O #h(-0.17em) (1 / n_1^2) thin \, $

其中用了度规涨落期望由 $bb(E) [accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \))] = 0$ 和 $bb(E) [accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \))] = 1 / n_1 V_(\( beta_1 beta_2 \) \( beta_3 beta_4 \))^(\( 2 \))$ 给出这一事实。#footnote[我们默认 $accent(Delta G, ̂)^(m gt.eq 3)$ 的期望为 $O #h(-0.17em) (1 \/ n_1^2)$ 阶或更高。例如，你可以完全按照 @eq:second-layer-metric-fluctuation-two-point-function 中的步骤计算

$  & bb(E) [accent(Delta G, ̂)_(beta_1 beta_2)^(\( 2 \)) accent(Delta G, ̂)_(beta_3 beta_4)^(\( 2 \)) accent(Delta G, ̂)_(beta_5 beta_6)^(\( 2 \))] thin\
= & 1 / n_1^2 (C_W^(\( 2 \)))^3 #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4) sigma_(alpha_5) sigma_(alpha_6)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4) sigma_(alpha_5) sigma_(alpha_6)⟩_(G^(\( 1 \))) thin\
 & #h(2em) #h(2em) #h(2em) - ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_5) sigma_(alpha_6) sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_5) sigma_(alpha_6)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) thin\
 & #h(2em) #h(2em) #h(2em) + 2 ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_5) sigma_(alpha_6)⟩_(G^(\( 1 \))) #scale(x: 180%, y: 180%)[\]] thin . $

正如 @eq:second-layer-metric-fluctuation-two-point-function 中间步骤一样，这里你大概也注意到非零贡献只在所有神经元指标重合时出现。你还可以用同样的洞见证明 $bb(E) [(accent(Delta G, ̂)^(\( 2 \)))^m] = O #h(-0.17em) (1 \/ n_1^(m - 1))$。] <foot:second-layer-hierarchy> 取对数以分离出作用量，并把无关常数项吸收进配分函数，我们得到正确的第二层四次作用量表达式，精确到第一层宽度的领头阶：

$ S #h(-0.17em) (z) = & 1 / 2 sum_(alpha_1 \, alpha_2 in cal(D)) [G_(\( 2 \))^(alpha_1 alpha_2) + O #h(-0.17em) (1 / n_1)] sum_(i = 1)^(n_2) z_(i \; alpha_1) z_(i \; alpha_2) thin\
 & - 1 / 8 sum_(alpha_1 \, dots.h \, alpha_4 in cal(D)) 1 / n_1 V_(\( 2 \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) sum_(i_1 \, i_2 = 1)^(n_2) z_(i_1 \; alpha_1) z_(i_1 \; alpha_2) z_(i_2 \; alpha_3) z_(i_2 \; alpha_4) + O #h(-0.17em) (1 / n_1^2) thin . $<eq:second-layer-quartic-action-in-SD-subsubsection>

这里，谨慎的读者可能会疑惑：为什么我们舍去二次耦合的 $1 \/ n_1$ 修正，却保留同阶的四次耦合。主要原因是这种修正是对两点关联函数的#emph[次领头]贡献，而四次耦合给出连通四点关联函数的#emph[领头]贡献。事实上，我们会遇到各种可观测量，它们的领头贡献完全来自四次耦合诱导的非平凡神经元-神经元相互作用。相比之下，有限宽下二次耦合的修正只是小的定量效应。不过，为完整起见，我们将在 @sec:loop-correction 中计算这个次领头修正。#footnote[还会证明（@sec:signal_prop_finite_width），通过微调初始化超参数，这类次领头修正随深度相对于近高斯修正被压低，所以从某种意义上说，二次耦合的这个次领头修正可以被双重忽略。]

==== 近高斯作用量实战
<nearly-gaussian-action-in-action>
完成两种推导后，在进入下一节之前，让我们借机对如何用近高斯分布计算获得更多感觉。与上一节对高斯作用量所做的平行，让我们计算同一神经元上两个激活以及四个激活的期望——四个都在同一神经元，或分成两对在不同神经元。所得表达式将使我们能够获得更深层预激活的分布。

下面只是应用一般函数期望的公式 @eq:arbitrary-function-quartic-expectation。这些表达式对任意层 $ell > 1$ 都有效。首先，对同一神经元上两个激活，我们得到

$  & bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2))] thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_g + 1 / 8 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) thin\
 & quad quad quad quad quad times #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2)) (z_(beta_3) z_(beta_4) - g_(beta_3 beta_4))⟩_g thin\
 & quad quad quad quad quad quad + 2 n ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2))⟩_g g_(beta_3 beta_4) - 2 ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_g g_(beta_1 beta_3) g_(beta_2 beta_4) #scale(x: 180%, y: 180%)[\]] + O #h(-0.17em) (v^2) thin \, $<eq:two-activations-deep>

这里我们假设读者现在已经足够熟悉高斯积分和向独立神经元的因子化，所以省略中间步骤。这个结果突出表明，加入四次耦合 $v$ 即使对同一神经元激活的两点关联函数也有非平凡影响。类似地，我们可以计算同一神经元上四个激活的期望，但只需要领头高斯贡献，即

$  & bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2)) sigma #h(-0.17em) (z_(i_1 \; alpha_3)) sigma #h(-0.17em) (z_(i_1 \; alpha_4))] - bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2))] bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_3)) sigma #h(-0.17em) (z_(i_1 \; alpha_4))] thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_g - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_g ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_g + O #h(-0.17em) (v) thin \, $<eq:four-activations-same-deep>

这里我们减去了两点关联函数的贡献，因为下一节出现的正是它。最后，对两个不同神经元对 $i_1 eq.not i_2$ 上四个激活的类似期望，可以通过应用公式 @eq:arbitrary-function-quartic-expectation 以及高斯期望中的神经元因子化来计算，给出

$  & bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2)) sigma #h(-0.17em) (z_(i_2 \; alpha_3)) sigma #h(-0.17em) (z_(i_2 \; alpha_4))] - bb(E) [sigma #h(-0.17em) (z_(i_1 \; alpha_1)) sigma #h(-0.17em) (z_(i_1 \; alpha_2))] bb(E) [sigma #h(-0.17em) (z_(i_2 \; alpha_3)) sigma #h(-0.17em) (z_(i_2 \; alpha_4))] thin\
= & 1 / 8 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) sum_(j_1 \, j_2 = 1)^n thin\
 & times #scale(x: 180%, y: 180%)[\[] ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4) sigma_(i_1 \; alpha_1) sigma_(i_1 \; alpha_2) sigma_(i_2 \; alpha_3) sigma_(i_2 \; alpha_4)⟩ #h(-0.17em)⟩_g thin\
 & quad - ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4) sigma_(i_1 \; alpha_1) sigma_(i_1 \; alpha_2)⟩ #h(-0.17em)⟩_g ⟨#h(-0.17em) ⟨sigma_(i_2 \; alpha_3) sigma_(i_2 \; alpha_4)⟩ #h(-0.17em)⟩_g thin\
 & quad - ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4) sigma_(i_2 \; alpha_3) sigma_(i_2 \; alpha_4)⟩ #h(-0.17em)⟩_g ⟨#h(-0.17em) ⟨sigma_(i_1 \; alpha_1) sigma_(i_1 \; alpha_2)⟩ #h(-0.17em)⟩_g thin\
 & quad + ⟨#h(-0.17em) ⟨z_(j_1 \; beta_1) z_(j_1 \; beta_2) thin z_(j_2 \; beta_3) z_(j_2 \; beta_4)⟩ #h(-0.17em)⟩_g ⟨#h(-0.17em) ⟨sigma_(i_1 \; alpha_1) sigma_(i_1 \; alpha_2)⟩ #h(-0.17em)⟩_g ⟨#h(-0.17em) ⟨sigma_(i_2 \; alpha_3) sigma_(i_2 \; alpha_4)⟩ #h(-0.17em)⟩_g #scale(x: 180%, y: 180%)[\]] thin\
= & 1 / 4 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2))⟩_g ⟨sigma_(alpha_3) sigma_(alpha_4) (z_(beta_3) z_(beta_4) - g_(beta_3 beta_4))⟩_g + O #h(-0.17em) (v^2) thin \, $<eq:four-activations-different-deep-connected>

其中只有当 $j_1 = i_1$ 与 $j_2 = i_2$ 或 $j_1 = i_2$ 与 $j_2 = i_1$ 时我们才得到非零贡献。这表明，向作用量加入四次耦合后，成对的激活才能够相互关联，暗示了有限宽对特征学习的作用。更一般地，考虑预激活的函数 $cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1))$ 和 $cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2))$，它们分别依赖子样本 $cal(A)_1$ 和 $cal(A)_2 subset cal(D)$（这里稍滥用记号，把集合依赖放进下标）。对不同神经元 $i_1 eq.not i_2$，与刚完成的计算完全相同的推导表明，它们的协方差为

$  & upright("Cov") #scale(x: 180%, y: 180%)[\[] cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)) #h(-0.17em) \, thin cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)) #scale(x: 180%, y: 180%)[\]]\
equiv & bb(E) #scale(x: 180%, y: 180%)[\[] cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)) cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)) #scale(x: 180%, y: 180%)[\]] - bb(E) #scale(x: 180%, y: 180%)[\[] cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)) #scale(x: 180%, y: 180%)[\]] thin bb(E) #scale(x: 180%, y: 180%)[\[] cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)) #scale(x: 180%, y: 180%)[\]] thin\
= & 1 / 4 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) #scale(x: 180%, y: 180%)[$chevron.l$] (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2)) cal(F) #h(-0.17em) (z_(cal(A)_1)) #scale(x: 180%, y: 180%)[$chevron.r$]_g #scale(x: 180%, y: 180%)[$chevron.l$] (z_(beta_3) z_(beta_4) - g_(beta_3 beta_4)) cal(G) #h(-0.17em) (z_(cal(A)_2)) #scale(x: 180%, y: 180%)[$chevron.r$]_g + O #h(-0.17em) (v^2) thin . $<eq:general-covariance>

这个公式将来会非常有用。

== 更深层：非高斯性的累积
<sec:deeper-layer-accumulation>
更深层中的预激活递归地由

$ z_(i \; alpha)^(\( ell + 1 \)) = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; alpha)^(\( ell \)) thin \, quad "对" quad i = 1 \, dots.h \, n_(ell + 1) thin \, $

给出，其中前一层的激活简记为

$ sigma_(i \; alpha)^(\( ell \)) equiv sigma #h(-0.17em) (z_(i \; alpha)^(\( ell \))) thin . $

我们可以通过遵循用于第二层分布的过程，得到这些更深层中预激活的边缘分布——包括输出分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D))$。唯一的复杂之处在于，前一层的预激活分布不再是高斯的，而第一层是高斯那样。

推导的三个关键概念是：递归、作用量、$1 \/ n$ 展开。让我们逐一走过。

==== 递归
<recursion>
递归的想法是从第 $ell$ 层边缘分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 中包含的信息开始，得到第 $\( ell + 1 \)$ 层的边缘分布。相邻层 $ell$ 和 $ell + 1$ 中预激活边缘分布的逐层变化，可以通过先写出联合概率分布

$ p #h(-0.17em) (z^(\( ell + 1 \)) \, z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin \, $<eq:joint-distribution-adjacent-layers>

再计算条件概率分布 $p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \)))$，最后对第 $ell$ 层预激活作边缘化：

$ p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = integral [product_(i \, alpha) d z_(i \; alpha)^(\( ell \))] p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin . $<eq:marginal-integrated-out-ell-layer>

特别地，条件概率分布 $p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \)))$ 充当#strong[转移矩阵]，桥接相邻层的预激活分布。

这个条件分布的计算与我们对第一层 @eq:first-layer-formal-expression 所做的完全相同，后来又被改用于计算第二层条件分布 @eq:second-conditioned-first。如果你愿意，可以再次跟随 @sec:first-layer-gaussian，把 $z^(\( 1 \))$ 换成 $z^(\( ell + 1 \))$、$x_(j \; alpha)$ 换成 $sigma_(j \; alpha)^(\( ell \))$，从而得到

$ p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) = 1 / sqrt(lr(|2 pi hat(G)^(\( ell + 1 \))|)^(n_(ell + 1))) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_(ell + 1)) sum_(alpha_1 \, alpha_2 in cal(D)) hat(G)_(\( ell + 1 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( ell + 1 \)) z_(i \; alpha_2)^(\( ell + 1 \))) thin \, $<eq:general-layer-conditional>

其中第 $\( ell + 1 \)$ 层随机度规

$ hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \)) equiv C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) thin \, $<eq:general-stochastic-metric>

通过激活 $sigma^(\( ell \))$ 依赖于前一层 $ell$ 中的随机变量 $z^(\( ell \))$。注意含奇数个第 $\( ell + 1 \)$ 层预激活的关联函数都消失，而偶数点关联函数通过威克收缩得到：

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) dots.h.c z_(i_(2 m) \; alpha_(2 m))^(\( ell + 1 \))] = sum_("所有配对") delta_(i_(k_1) i_(k_2)) dots.h.c delta_(i_(k_(2 m - 1)) i_(k_(2 m))) bb(E) [hat(G)_(alpha_(k_1) alpha_(k_2))^(\( ell + 1 \)) dots.h.c hat(G)_(alpha_(k_(2 m - 1)) alpha_(k_(2 m)))^(\( ell + 1 \))] \, $<eq:general-even-moment>

其中求和遍及辅助指标 $\( k_1 \, dots.h \, k_(2 m) \)$ 的所有 $\( 2 m - 1 \) ! !$ 种配对。左边期望值刻画第 $\( ell + 1 \)$ 层预激活分布；右边在代入随机度规 @eq:general-stochastic-metric 后，期望值变成第 $ell$ 层激活的关联函数，可用第 $ell$ 层分布计算。

随机度规的均值由

$ G_(alpha_1 alpha_2)^(\( ell + 1 \)) equiv bb(E) [hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \))] = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] thin \, $<eq:mean-metric-any-layer>

给出，而这个平均度规通过

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \))] = delta_(i_1 i_2) bb(E) [hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \))] = delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( ell + 1 \)) thin \, $<eq:C2_MLPH>

支配第 $\( ell + 1 \)$ 层的两点关联函数，正如我们对第二层 @eq:C2_MLP2 所看到的，它是方程 @eq:general-even-moment 的特例。同时，围绕均值的涨落

$ accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) equiv hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \)) - G_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) (sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) - bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))]) thin \, $<eq:metric-fluctuation-general-layer>

显然均值为零，

$ bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \))] = 0 thin \, $

其大小为

$ 1 / n_ell V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) equiv bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) accent(Delta G, ̂)_(alpha_3 alpha_4)^(\( ell + 1 \))] = bb(E) [hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \)) hat(G)_(alpha_3 alpha_4)^(\( ell + 1 \))] - G_(alpha_1 alpha_2)^(\( ell + 1 \)) G_(alpha_3 alpha_4)^(\( ell + 1 \)) thin . $<eq:vertex-in-terms-of-metric-fluctuation>

这里我们引入了第 $\( ell + 1 \)$ 层四点顶点 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \))$，推广了第二层四点顶点 @eq:second-layer-metric-fluctuation-two-point-function；它支配第 $\( ell + 1 \)$ 层的连通四点关联函数。具体地，跟随第二层的操作——参见 @eq:M4_MLP2 和 @eq:C4_MLP2——或者直接应用一般表达式 @eq:general-even-moment，我们看到

$  & bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \)) z_(i_3 \; alpha_3)^(\( ell + 1 \)) z_(i_4 \; alpha_4)^(\( ell + 1 \))] #scale(x: 180%, y: 180%)[\|]_("连通") thin\
= & 1 / n_ell [delta_(i_1 i_2) delta_(i_3 i_4) V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) + delta_(i_1 i_3) delta_(i_2 i_4) V_(\( alpha_1 alpha_3 \) \( alpha_2 alpha_4 \))^(\( ell + 1 \)) + delta_(i_1 i_4) delta_(i_2 i_3) V_(\( alpha_1 alpha_4 \) \( alpha_2 alpha_3 \))^(\( ell + 1 \))] thin . $<eq:C4_MLPH>

总之，目前我们有的是第 $\( ell + 1 \)$ 层预激活的两点关联函数 @eq:C2_MLPH 和连通四点关联函数 @eq:C4_MLPH 用第 $ell$ 层激活关联函数表达的式子，以及如果需要时更高点关联函数的相关表达式 @eq:general-even-moment。我们递归方法的策略是：先在给定第 $ell$ 层分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的情况下计算这些第 $ell$ 层激活关联函数，再由它们得到第 $\( ell + 1 \)$ 层预激活关联函数。利用这些关联函数，我们随后可以重构第 $\( ell + 1 \)$ 层边缘分布 $p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$。第 $ell$ 层激活关联函数的计算和第 $\( ell + 1 \)$ 层分布的重构，都可以通过使用作用量高效实现。

==== 作用量
<action>
预激活分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 可以用作用量写为

$ p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = frac(e^(- S (z^(\( ell \)))), Z \( ell \)) thin \, $<eq:marginal-distribution-action-ansatz>

其中第 $ell$ 层配分函数为

$ Z \( ell \) equiv integral [product_(i \, alpha) d z_(i \; alpha)^(\( ell \))] thin e^(- S (z^(\( ell \)))) thin \, $<eq:chapter-ngp-partition-function>

而我们对作用量的拟设为如下展开：

$ S #h(-0.17em) (z^(\( ell \))) equiv & 1 / 2 sum_(i = 1)^(n_ell) sum_(alpha_1 \, alpha_2 in cal(D)) g_(\( ell \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( ell \)) z_(i \; alpha_2)^(\( ell \)) thin\
 & - 1 / 8 sum_(i_1 \, i_2 = 1)^(n_ell) sum_(alpha_1 \, dots.h \, alpha_4 in cal(D)) v_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) z_(i_1 \; alpha_1)^(\( ell \)) z_(i_1 \; alpha_2)^(\( ell \)) thin z_(i_2 \; alpha_3)^(\( ell \)) z_(i_2 \; alpha_4)^(\( ell \)) + dots.h thin . $<eq:general-ell-action>

这个拟设既涵盖我们在 @sec:first-layer-gaussian 中对第一层预激活的作用量——其中 $g_(\( 1 \))^(alpha_1 alpha_2) = G_(\( 1 \))^(alpha_1 alpha_2)$、$v_(\( 1 \)) = 0$——也涵盖 @sec:second-layer-non-gaussian 中第二层预激活的作用量——其中耦合 $g_(\( 2 \))$ 和 $v_(\( 2 \))$ 分别由 @eq:second-layer-quadratic-coupling 和 @eq:second-layer-quartic-coupling 给出。事实上，鉴于预激活关联函数的对称性 @eq:general-even-moment，这代表了围绕高斯作用量最一般的展开。特别地，作用量中只出现预激活的偶次幂，因为我们知道含奇数个预激活的关联函数消失。

这里，系数 $g_(\( ell \))^(alpha_1 alpha_2)$、$v_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))$ 以及展开中隐含的额外项是#strong[数据依赖的耦合]，它们共同支配神经预激活的相互作用，并简单地与预激活 $z^(\( ell \))$ 的关联函数相关。特别地，在 @sec:second-layer-non-gaussian 中，我们给出了二次与四次耦合和两点与四点关联函数之间关系的两种推导。同样论证适用于任意层 $ell$，因此我们有

$ g_(\( ell \))^(alpha_1 alpha_2) = G_(\( ell \))^(alpha_1 alpha_2) + O #h(-0.17em) (v \, dots.h) thin \, $<eq:two-point-match-general>

$ v_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) = 1 / n_(ell - 1) V_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) + O #h(-0.17em) (v^2 \, dots.h) thin \, $<eq:four-point-match-general>

其中约定四点顶点的升高指标是与第 $ell$ 层逆度规缩写的记号：

$ V_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) equiv sum_(beta_1 \, dots.h \, beta_4 in cal(D)) G_(\( ell \))^(alpha_1 beta_1) G_(\( ell \))^(alpha_2 beta_2) G_(\( ell \))^(alpha_3 beta_3) G_(\( ell \))^(alpha_4 beta_4) V_(\( beta_1 beta_2 \) \( beta_3 beta_4 \))^(\( ell \)) thin . $<eq:vertex-UUUU-dddd>

注意 @eq:two-point-match-general 和 @eq:four-point-match-general 中的高阶项 $O #h(-0.17em) (. . .)$ 可以自洽地忽略，当且仅当四次耦合 $v$ 及更高阶耦合是微扰小量。当网络足够宽时确实如此，我们接下来会展示。

==== 大宽度展开
<large-width-expansion>
现在我们有了艰巨的任务。首先注意，这些关联函数与耦合之间的映射 @eq:two-point-match-general 和 @eq:four-point-match-general 已经完成了递归策略中提到的一项任务。也就是说，当应用于第 $\( ell + 1 \)$ 层时，它们从第 $\( ell + 1 \)$ 层预激活关联函数重构出第 $\( ell + 1 \)$ 层分布。于是唯一剩下的任务，就是利用第 $ell$ 层作用量 @eq:general-ell-action 计算第 $ell$ 层激活 $sigma^(\( ell \))$ 的期望，而这些期望出现在第 $\( ell + 1 \)$ 层预激活 $z^(\( ell + 1 \))$ 的两点关联函数 @eq:C2_MLPH 和四点关联函数 @eq:C4_MLPH 的表达式中。

这些计算在每层神经元数很大的宽区域中简化：

$ n_1 \, n_2 \, dots.h \, n_(L - 1) tilde.op n gt.double 1 thin . $<eq:wide-regime>

正如前面所宣传的，这个宽但有限的区域正是网络既在实际中可用、又在理论上可处理的区域。特别地，关联函数与耦合之间的关系 @eq:two-point-match-general 和 @eq:four-point-match-general 在这个区域简化，高阶非高斯修正可以按 $1 \/ n$ 的级数自洽截断。#footnote[用 @sec:marginalization-group-flow 的语言，这种截断在 RG 流下保持不变。] 准确地说，我们归纳假设第 $ell$ 层的平均度规 $G^(\( ell \)) = O #h(-0.17em) (1)$ 和四点顶点 $V^(\( ell \)) = O #h(-0.17em) (1)$ 都是一阶的——正如第一层和第二层那样——并证明在第 $\( ell + 1 \)$ 层同样成立。这个归纳假设特别通过 @eq:two-point-match-general 和 @eq:four-point-match-general 意味着四次耦合 $v_(\( ell \)) = O #h(-0.17em) (1 \/ n)$ 在第 $ell$ 层是微扰小的，而二次耦合由 $g_(\( ell \)) = G_(\( ell \)) + O #h(-0.17em) (1 \/ n)$ 给出。在完成这个归纳证明的过程中，我们得到支配预激活分布从第 $ell$ 层变到第 $\( ell + 1 \)$ 层的递归关系。

首先，我们看到第 $\( ell + 1 \)$ 层的两点关联函数 @eq:C2_MLPH 简单地由度规给出：

$ G_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] thin . $<eq:C2_MLP_exact>

由于有先见之明，我们已在上一节计算过这个特定的激活两点关联函数 @eq:two-activations-deep。代入这个结果以及二次耦合 $g_(\( ell \)) = G_(\( ell \)) + O #h(-0.17em) (1 \/ n)$ 和四次耦合 $v_(\( ell \)) = O #h(-0.17em) (1 \/ n)$，我们得到

$ G_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin \, $<eq:G-recursion-tree>

它是预激活两点关联函数的领头递归。#footnote[注意与 @sec:second-layer-non-gaussian 中第二层计算的差异只在于 @eq:C2_MLP_exact 中的期望并非精确高斯，而是有 $1 \/ n$ 修正。这突出了与该节的主要差异：前一层中的分布是近高斯的。] 我们看到这是自洽的；任何一阶的度规 $G_()^(\( ell \))$ 在下一层也会给出一阶的度规 $G_()^(\( ell + 1 \))$。修正被 $O #h(-0.17em) (1 \/ n)$ 压低，只影响二次耦合中的次领头项 $g_(\( ell + 1 \)) = G_(\( ell + 1 \)) + O #h(-0.17em) (1 \/ n)$。注意，忽略次领头 $1 \/ n$ 修正并把 $G$ 替换为 $g$ 后，两点关联函数的递归 @eq:G-recursion-tree 也可以看作二次耦合的领头递归。

接下来，让我们计算四点关联函数 @eq:C4_MLPH，它涉及计算度规涨落 @eq:vertex-in-terms-of-metric-fluctuation 的大小。代入我们关于第 $\( ell + 1 \)$ 层度规涨落的一般表达式 @eq:metric-fluctuation-general-layer，我们得到

$  & 1 / n_ell V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) thin\
= & (C_W^(\( ell + 1 \)) / n_ell)^2 sum_(j \, k = 1)^(n_ell) {bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))] - bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] bb(E) [sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]} thin . $<eq:midpoint-vertex-recursion>

这里有两类贡献：来自重合神经元的贡献和来自分离神经元对的贡献。同样由于先见之明，我们已在上一节计算过这两类四点激活关联函数。当四个全部重合 $j = k$ 时，代入 @eq:four-activations-same-deep，我们得到

$  & bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(j \; alpha_3)^(\( ell \)) sigma_(j \; alpha_4)^(\( ell \))] - bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] bb(E) [sigma_(j \; alpha_3)^(\( ell \)) sigma_(j \; alpha_4)^(\( ell \))] thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( ell \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin \, $<eq:activation-four-point-same-neurons>

其中由于第 $ell$ 层的归纳假设，我们截断到 $1 \/ n$ 的领头阶。同时，当 $j eq.not k$ 且关联发生在两个神经元之间时，代入表达式 @eq:four-activations-different-deep-connected，我们得到

$  & bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))] - bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] bb(E) [sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))] thin\
= & frac(1, 4 n_(ell - 1)) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2))⟩_(G^(\( ell \))) ⟨sigma_(alpha_3) sigma_(alpha_4) (z_(beta_3) z_(beta_4) - g_(beta_3 beta_4))⟩_(G^(\( ell \))) thin\
 & + O #h(-0.17em) (1 / n^2) thin \, $<eq:activation-four-point-different-neurons>

其中再次利用归纳假设截断到大宽度展开的领头阶。#footnote[再次，与第二层计算的差异在于，在 @sec:second-layer-non-gaussian 中这些期望是对精确高斯的第一层分布取的。在那个情形中，所有神经元重合时有一个形如 @eq:activation-four-point-same-neurons 的贡献，但两个神经元时#emph[没有]形如 @eq:activation-four-point-different-neurons 的贡献——参见 @eq:second-layer-metric-fluctuation-two-point-function。] 把这两个表达式代回 @eq:midpoint-vertex-recursion 并完成求和，我们得到四点顶点的递归：

$  & 1 / n_ell V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) thin\
= & 1 / n_ell (C_W^(\( ell + 1 \)))^2 [⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( ell \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( ell \)))] thin\
 & + 1 / n_(ell - 1) (C_W^(\( ell + 1 \)))^2 / 4 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - g_(beta_1 beta_2))⟩_(G^(\( ell \))) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad times ⟨sigma_(alpha_3) sigma_(alpha_4) (z_(beta_3) z_(beta_4) - g_(beta_3 beta_4))⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n^2) thin . $<eq:V-recursion-tree>

重要的是，我们看到

$ 1 / n_ell V^(\( ell + 1 \)) = O #h(-0.17em) (1 / n) thin \, $<eq:V-recursion-tree-redux>

以及 $V^(\( ell + 1 \)) = O #h(-0.17em) (1)$，从而完成归纳证明，也结束我们对两点与四点关联函数递归关系 @eq:G-recursion-tree 和 @eq:V-recursion-tree 的推导。正如二次耦合情形，如果我们忽略次领头 $1 \/ n^2$ 修正并把 $G$ 替换为 $g$、把 $V$ 替换为 $v$，则连通四点关联函数的递归 @eq:V-recursion-tree 也可看作四次耦合的递归。

注意在严格的 $n arrow.r oo$ 极限下，四次耦合消失，预激活 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的边缘分布对所有层 $ell$ 都是高斯的。对这个无限宽极限的第一个非平凡修正，通过研究耦合为 $v_(\( ell \))$ 的四次作用量来捕捉。下面我们主要聚焦于具有这个四次作用量的有效理论，因为我们预期二次作用量与四次作用量所描述的网络行为会有重要的定性差异。作用量中更高阶项给出的额外有限宽修正可以改变定量结果，但不应真正表现出定性差异。

== 边缘化规则
<sec:sum-rule>
在前面各节中，递归的每一步我们都对给定层中的所有预激活作边缘化。本节汇集关于另外几种#emph[部分]边缘化的两点评论，而不是积分掉#emph[整个]层。特别地，我们将讨论对数据集 $cal(D)$ 中 $N_(cal(D))$ 个样本的一个子集作边缘化，以及对一层中神经元的一个子集作边缘化。

宽松地说，这些边缘化让我们聚焦于感兴趣的特定输入数据和神经元。严格地说，考虑计算函数 $F #h(-0.17em) (z_(I \; cal(A))) = F #h(-0.17em) ({z_(i \; alpha)}_(i in I \; alpha in cal(A)))$ 的期望，它依赖于层 $ell$ 中的子样本 $cal(A) subset cal(D)$ 和神经元子集 $I subset {1 \, dots.h \, n_ell} equiv cal(N)$（这里稍滥用记号，把集合依赖放进下标）。我们有

$  & bb(E) [F #h(-0.17em) (z_(I \; cal(A)))] thin\
= & integral [product_(i in cal(N)) product_(alpha in cal(D)) d z_(i \; alpha)] F #h(-0.17em) (z_(I \; cal(A))) thin p #h(-0.17em) (z_(cal(N) \; cal(D)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin\
= & integral [product_(i in I) product_(alpha in cal(A)) d z_(i \; alpha)] F #h(-0.17em) (z_(I \; cal(A))) {integral [product_(\( j \; beta \) in [cal(N) times cal(D) - I times cal(A)]) d z_(j \; beta)] p #h(-0.17em) (z_(cal(N) \; cal(D)) #scale(x: 180%, y: 180%)[\|] cal(D))} thin\
= & integral [product_(i in I) product_(alpha in cal(A)) d z_(i \; alpha)] F #h(-0.17em) (z_(I \; cal(A))) thin p #h(-0.17em) (z_(I \; cal(A)) #scale(x: 180%, y: 180%)[\|] cal(A)) $<eq:marginalization-rule>

其中最后等式只是对不进入感兴趣可观测量的旁观变量作边缘化，并在某种意义上把子采样、子神经元分布定义为

$ p #h(-0.17em) (z_(I \; cal(A)) #scale(x: 180%, y: 180%)[\|] cal(A)) equiv integral [product_(\( j \; beta \) in [cal(N) times cal(D) - I times cal(A)]) d z_(j \; beta)] med p #h(-0.17em) (z_(cal(N) \; cal(D)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin . $<eq:sum-rule-mlp>

换句话说，在计算函数 $F #h(-0.17em) (z_(I \; cal(A)))$ 的期望时，完整分布 $p #h(-0.17em) (z_(cal(N) \; cal(D)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 可以简单地限制到子样本 $cal(A)$ 和子神经元 $I$ 的分布，即 $p #h(-0.17em) (z_(I \; cal(A)) #scale(x: 180%, y: 180%)[\|] cal(A))$。我们称这个性质为#strong[边缘化规则]。是的，这有些平凡——我们只是重申概率分布在边缘化下的一致性——但它对我们有两个相当有用的推论。

==== 对样本的边缘化
<marginalization-over-samples>
边缘化规则的第一个推论是，我们可以用它把对数据集中所有样本的巨大积分缩减为只对少数样本的紧凑积分。例如，在通过

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \))] = delta_(i_1 i_2) [C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin] thin \, $

递归得到两点关联函数时，我们可以把带 $N_(cal(D))$ 乘 $N_(cal(D))$ 方差矩阵 $G^(\( ell \))$ 的 $N_(cal(D))$ 维高斯积分 $⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \)))$，缩减为由 $alpha_1$ 和 $alpha_2$ 张成的二维子矩阵所对应的可处理二维积分（若 $alpha_1 = alpha_2$ 则为一维积分）。类似地，四点顶点递归中出现的四个激活 $⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( ell \)))$ 的高斯积分，只涉及#emph[至多]四个变量的积分。一般而言，在用作用量 @eq:general-ell-action 计算特定期望时，作用量中对整个数据集 $cal(D)$ 的求和可以限制到实际出现在期望中的输入数据子集。同样，在通过递归 @eq:V-recursion-tree 递归计算四点顶点 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \))$ 时，右边对数据集 $cal(D)$ 的求和可以限制到正在关联的样本集合 ${ alpha_1 \, alpha_2 \, alpha_3 \, alpha_4 }$。不过请记住，在 @eq:vertex-UUUU-dddd 中构造 $V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \))$ 所用的逆度规，必须是这个限制子空间上度规子矩阵的逆。#footnote[对求和作类似限制可以应用到我们所有其他递归上，并且在你尝试数值或解析计算它们时会特别有用。]

==== 对神经元的边缘化
<marginalization-over-neurons>
第二个推论涉及积分掉一层中的神经元子集。谨慎的读者可能担心，第 $ell$ 层作用量中的四次项

$ - 1 / 8 sum_(i_1 \, i_2 = 1)^(n_ell) sum_(alpha_1 \, dots.h \, alpha_4 in cal(D)) v_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) z_(i_1 \; alpha_1)^(\( ell \)) z_(i_1 \; alpha_2)^(\( ell \)) thin z_(i_2 \; alpha_3)^(\( ell \)) z_(i_2 \; alpha_4)^(\( ell \)) thin \, $<eq:marginalization-rules-quartic>

表面上看起来按 $tilde.op n_ell^2 \/ n_(ell - 1) = O #h(-0.17em) (n)$ 标度，因为对 $n_ell$ 有两个求和，而且我们从 @eq:four-point-match-general 知道耦合 $v_(\( ell \))$ 按 $tilde.op 1 \/ n_(ell - 1)$ 标度。类似地，二次项

$ 1 / 2 sum_(i = 1)^(n_ell) sum_(alpha_1 \, alpha_2 in cal(D)) g_(\( ell \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( ell \)) z_(i \; alpha_2)^(\( ell \)) thin \, $<eq:marginalization-rules-quadratic>

对 $n_ell$ 只有一个求和，所以表面上也是 $O #h(-0.17em) (n)$。这将意味着四次项相对于二次项没有被微扰压低，从而表面地质疑我们的微扰方法。

我们首先注意到，这个问题在最后一层 $ell = L$ 从不会出现，因为输出维数 $n_L$ 从不参数上大：二次项按 $tilde.op n_L = O #h(-0.17em) (1)$ 标度，而四次项按 $tilde.op n_L^2 \/ n_(L - 1) = O #h(-0.17em) (1 \/ n)$ 标度，后者是微扰压低的。

这一观察结合边缘化规则，为上述隐藏层的朴素标度计数问题指明了解决方案。事实上，我们迄今计算的所有期望——无论是预激活还是激活关联函数——各自都只涉及任意给定层 $ell$ 中的少数几个神经元 $m_ell$，其中 $m_ell lt.double n_ell$。这将始终成立；我们不可能真的同时关联无穷多个神经元！因此，在用概率分布的作用量表示 @eq:general-ell-action 计算第 $ell$ 层的这些关联函数时，我们可以先用边缘化规则 @eq:marginalization-rule 积分掉不参与计算的 $\( n_ell - m_ell \)$ 个旁观神经元，从而聚焦于实际出现在期望中的那 $m_ell$ 个相关神经元。这又让我们把对 $n_ell$ 个神经元的求和替换为对 $m_ell$ 个神经元的求和。#footnote[在计算诸如 @eq:arbitrary-function-quartic-expectation 的一般期望值时，你总可以检查来自 $\( n_ell - m_ell \)$ 个旁观神经元的贡献在 $1 \/ n_(ell - 1)$ 展开的每一阶都一致相消。如果你回到个人笔记补全我们计算中行间的小空隙，你肯定会注意到这种由于高斯因子化产生的相消。]

与此同时，前几层中的神经元数 $n_1 \, dots.h \, n_(ell - 1)$ 已经通过积分掉以得到第 $ell$ 层的作用量表示，它们#emph[是]参数上大的。这意味着第 $ell$ 层作用量中的二次项，约化到 $m_ell$ 个相关神经元后，按 $tilde.op m_ell = O #h(-0.17em) (1)$ 标度，而四次项按 $tilde.op m_ell^2 \/ n_(ell - 1) = O #h(-0.17em) (1 \/ n)$ 标度。因此，这保证了非高斯性的微扰处理。

==== 部分边缘化下的跑动耦合
<running-couplings-with-partial-marginalizations>
在把注意力只集中在样本或神经元的一个子集时，作用量的数据依赖耦合需要调整。由于这种耦合跑动具有启发性，而且是后续计算所必需的，让我们在这里说明二次耦合 $g_(\( ell \) \, m_ell)^(alpha_1 alpha_2)$ 如何依赖于作用量中的神经元数 $m_ell$。

为简化说明，让我们专门考虑单个输入 $x$ 并省略所有样本指标。然后，把 $m_ell$ 个神经元上的分布记为

$ p #h(-0.17em) (z_1^(\( ell \)) \, dots.h \, z_(m_ell)^(\( ell \))) & prop e^(- S #scale(x: 120%, y: 120%)[\(] z_1^(\( ell \)) #h(-0.17em) \, thin dots.h thin \, thin z_(m_ell)^(\( ell \)) #scale(x: 120%, y: 120%)[\)]) thin\
 & = exp #h(-0.17em) [- g_(\( ell \) \, m_ell) / 2 sum_(j = 1)^(m_ell) z_j^(\( ell \)) z_j^(\( ell \)) + v_(\( ell \)) / 8 sum_(j_1 \, j_2 = 1)^(m_ell) z_(j_1)^(\( ell \)) z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_2)^(\( ell \))] thin \, $<eq:m-neuron-action>

它用我们一直在使用的同一个作用量 @eq:general-ell-action 表达，只是现在显式写出二次耦合对 $m_ell$ 的依赖。#footnote[注意原则上四次耦合也应依赖 $m_ell$：$v_(\( ell \)) arrow.r v_(\( ell \) \, m_ell)$。不过，由于这种依赖只在 $v$ 的更高阶出现，我们将其省略。] 现在我们用两种方式看二次耦合 $g_(\( ell \) \, m_ell)$ 如何随 $m_ell$ #emph[跑动]。

第一种方式是从 $n_ell$ 个神经元的作用量出发，形式上积分掉 $\( n_ell - m_ell \)$ 个神经元。不失一般性，让我们积分掉#emph[最后] $\( n_ell - m_ell \)$ 个神经元，留下#emph[前] $m_ell$ 个神经元标记为 $1 \, dots.h \, m_ell$。利用边缘化规则 @eq:sum-rule-mlp，我们看到

$ e^(- S #scale(x: 120%, y: 120%)[\(] z_1^(\( ell \)) #h(-0.17em) \, thin dots.h thin \, thin z_(m_ell)^(\( ell \)) #scale(x: 120%, y: 120%)[\)]) prop & med p #h(-0.17em) (z_1^(\( ell \)) \, dots.h \, z_(m_ell)^(\( ell \))) = integral d z_(m_ell + 1)^(\( ell \)) dots.h.c d z_(n_ell)^(\( ell \)) med p #h(-0.17em) (z_1^(\( ell \)) \, dots.h \, z_(n_ell)^(\( ell \)))\
prop & integral d z_(m_ell + 1)^(\( ell \)) dots.h.c d z_(n_ell)^(\( ell \)) exp #h(-0.17em) #h(-0.17em) [- g_(\( ell \) \, n_ell) / 2 sum_(i = 1)^(n_ell) z_i^(\( ell \)) z_i^(\( ell \)) + v_(\( ell \)) / 8 #h(-0.17em) #h(-0.17em) sum_(i_1 \, i_2 = 1)^(n_ell) z_(i_1)^(\( ell \)) z_(i_1)^(\( ell \)) z_(i_2)^(\( ell \)) z_(i_2)^(\( ell \))] thin \, $

整个过程中我们忽略了归一化因子，因为如果只关心耦合的跑动它们无关紧要。接下来，我们可以分离出对 $m_ell$ 个神经元的依赖，把被积函数按四次耦合作微扰展开，最后通过计算几个简单高斯积分积分掉最后 $\( n_ell - m_ell \)$ 个神经元：

$  & p #h(-0.17em) (z_1^(\( ell \)) \, dots.h \, z_(m_ell)^(\( ell \))) thin\
prop & exp #h(-0.17em) #h(-0.17em) [- g_(\( ell \) \, n_ell) / 2 sum_(j = 1)^(m_ell) z_j^(\( ell \)) z_j^(\( ell \)) + v_(\( ell \)) / 8 #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 = 1)^(m_ell) z_(j_1)^(\( ell \)) z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_2)^(\( ell \))] thin\
 & times integral d z_(m_ell + 1)^(\( ell \)) dots.h.c d z_(n_ell)^(\( ell \)) exp #h(-0.17em) #h(-0.17em) [- g_(\( ell \) \, n_ell) / 2 sum_(k = m_ell + 1)^(n_ell) z_k^(\( ell \)) z_k^(\( ell \))] thin\
 & quad quad quad times [1 + frac(2 v_(\( ell \)), 8) sum_(j = 1)^(m_ell) sum_(k = m_ell + 1)^(n_ell) z_j^(\( ell \)) z_j^(\( ell \)) z_k^(\( ell \)) z_k^(\( ell \)) + v_(\( ell \)) / 8 #h(-0.17em) #h(-0.17em) sum_(k_1 \, k_2 = m_ell + 1)^(n_ell) z_(k_1)^(\( ell \)) z_(k_1)^(\( ell \)) z_(k_2)^(\( ell \)) z_(k_2)^(\( ell \)) + O #h(-0.17em) (v^2)] thin\
= & exp #h(-0.17em) #h(-0.17em) [- g_(\( ell \) \, n_ell) / 2 sum_(j = 1)^(m_ell) z_j^(\( ell \)) z_j^(\( ell \)) + v_(\( ell \)) / 8 #h(-0.17em) #h(-0.17em) sum_(j_1 \, j_2 = 1)^(m_ell) z_(j_1)^(\( ell \)) z_(j_1)^(\( ell \)) z_(j_2)^(\( ell \)) z_(j_2)^(\( ell \))] thin\
 & times {1 + frac(\( n_ell - m_ell \), 4) v_(\( ell \)) / g_(\( ell \) \, n_ell) #h(-0.17em) (sum_(i = 1)^(m_ell) z_i^(\( ell \)) z_i^(\( ell \))) + frac(v_(\( ell \)), 8 g_(\( ell \) \, n_ell)^2) #h(-0.17em) [\( n_ell - m_ell \)^2 + 2 \( n_ell - m_ell \)] #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (v^2) #h(-0.17em)} thin . $

最后，把正比于 $sum_(i = 1)^(m_ell) z_i^(\( ell \)) z_i^(\( ell \))$ 的四次耦合修正重新求和回指数中，忽略比例因子，并与 $m_ell$ 个神经元的作用量 @eq:m-neuron-action 比较，我们得到

$ g_(\( ell \) \, m_ell) = g_(\( ell \) \, n_ell) - frac(\( n_ell - m_ell \), 2) v_(\( ell \)) / g_(\( ell \) \, n_ell) + O #h(-0.17em) (v^2) thin $<eq:quadratic-partial-running>

作为二次耦合的跑动方程。

看到耦合跑动——并找到跑动方程 @eq:quadratic-partial-running 的解——的第二种方式是计算单输入度规 $G_()^(\( ell \)) equiv bb(E) [z_i^(\( ell \)) z_i^(\( ell \))]$，并直接用 $m_ell$ 神经元作用量 @eq:m-neuron-action 计算它。我们已在 @eq:second-moment-from-action 中用多输入四次作用量计算过它。专门考虑单个输入、考虑 $m_ell$ 个神经元的作用量，并明确写出二次耦合对神经元数的依赖，我们得到

$ G_()^(\( ell \)) = [1 / g_(\( ell \) \, m_ell) + frac(\( m_ell + 2 \), 2) v^(\( ell \)) / g_(\( ell \) \, m_ell)^3] + O #h(-0.17em) (v^2) thin . $<eq:second-moment-from-partial-action>

通过在 $v^(\( ell \))$ 中作微扰展开来解这个关于 $g_(\( ell \) \, m_ell)$ 的方程，我们得到

$ 1 / g_(\( ell \) \, m_ell) = G^(\( ell \)) - frac(\( m_ell + 2 \), 2) frac(V^(\( ell \)), n_(ell - 1) G^(\( ell \))) + O #h(-0.17em) (1 / n^2) thin \, $<eq:quadratic-reprint-m-emphasis>

其中我们也代入了

$ v_(\( ell \)) = frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^4) + O #h(-0.17em) (1 / n^2) thin \, $<eq:quartic-single-input-coupling-for-vertex>

用 @eq:four-point-match-general 和 @eq:vertex-UUUU-dddd 把四次耦合与四点顶点联系起来，并再次专门考虑单个输入。现在很容易检查这个表达式 @eq:quadratic-reprint-m-emphasis 解了跑动方程 @eq:quadratic-partial-running。#footnote[注意耦合 $g_(\( ell \) \, m_ell)$ 依赖 $m_ell$——也依赖其他隐藏层宽度 $n_1 \, n_2 \, dots.h \, n_(ell - 1)$——但#emph[不]依赖当前层的总宽度 $n_ell$。这意味着二次耦合 $g_(\( ell \) \, m_ell)$ 与如果第 $ell$ 层实际上只有 $m_ell$ 个神经元时我们会使用的耦合相同。]

这个替代推导的关键步骤是认识到：像 $G_()^(\( ell \))$ 这样没有任何神经元指标的可观测量，不应依赖我们在计算它们时使用哪个版本的 $m_ell$ 作用量。换句话说，耦合的这种跑动意味着，对于一层中不同的神经元数 $ell$——例如 $m_ell$ 和 $n_ell$——我们需要不同的二次耦合——在这个例子中即 $g_(\( ell \) \, m_ell)$ 和 $g_(\( ell \) \, n_ell)$——以便对像 $G_()^(\( ell \))$ 这样的第 $ell$ 层可观测量给出正确值。如果你有任何疑问，最安全的做法总是把感兴趣的可观测量用度规 $G_()^(\( ell \))$ 和四点顶点 $V_()^(\( ell \))$ 表达，而不是用耦合。

== 次领头修正
<sec:loop-correction>
在有限宽下，所有关联函数都会收到无穷级数的次领头修正。具体地，支配两点关联函数的度规和支配连通四点关联函数的四点顶点具有如下形式的 $1 \/ n$ 级数展开：

$ G_(alpha_1 alpha_2)^(\( ell \)) = G_(alpha_1 alpha_2)^({0} \( ell \)) + 1 / n_(ell - 1) G_(alpha_1 alpha_2)^({1} (ell)) + 1 / n_(ell - 1)^2 G_(alpha_1 alpha_2)^({2} \( ell \)) + O #h(-0.17em) (1 / n^3) thin \, $<eq:self-energy-decomposition>

$ V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \)) = V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^({0} \( ell \)) + 1 / n_(ell - 1) V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^({1} \( ell \)) + O #h(-0.17em) (1 / n^2) thin . $<eq:vertex-decomposition>

虽然到目前为止我们聚焦于领头贡献 $G_(alpha_1 alpha_2)^({0} \( ell \))$ 和 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^({0} \( ell \))$，但次领头修正也可以系统地计算。让我们通过推导度规的下一次领头阶（NLO）修正 $G_(alpha_1 alpha_2)^({1} (ell))$ 的递归来说明这一过程。

在继续之前，我们指出平均度规的领头贡献完全描述预激活分布的无限宽极限，因此给它一个符号

$ K_(alpha_1 alpha_2)^(\( ell \)) equiv G_(alpha_1 alpha_2)^({0} \( ell \)) thin \, $<eq:definition-of-kernel-first>

和名称：#strong[核]。由于核捕捉任意样本对之间的领头阶关联，它将在随后各章成为我们研究的中心对象。类似地，我们把 $G_(alpha_1 alpha_2)^({1} (ell))$ 称为#strong[NLO 度规]。

我们的第一步将是用 @eq:self-energy-decomposition 和 @eq:vertex-decomposition 中的 $1 \/ n$ 关联函数数据，把第 $ell$ 层二次耦合 $g_(\( ell \))^(beta_1 beta_2)$ 表达到 $1 \/ n$ 阶。让我们先回忆由四次作用量推导出的两点关联函数表达式 @eq:second-moment-from-action，这里为第 $ell$ 层重印：

$  & bb(E) [z_(i_1 \; alpha_1)^(\( ell \)) z_(i_2 \; alpha_2)^(\( ell \))] = delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( ell \))\
= & delta_(i_1 i_2) [g_(alpha_1 alpha_2)^(\( ell \)) + 1 / 2 sum_(beta_1 \, dots.h \, beta_4 in cal(D)) v_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) (n_ell thin g_(alpha_1 beta_1)^(\( ell \)) g_(alpha_2 beta_2)^(\( ell \)) g_(beta_3 beta_4)^(\( ell \)) + 2 g_(alpha_1 beta_1)^(\( ell \)) g_(alpha_2 beta_3)^(\( ell \)) g_(beta_2 beta_4)^(\( ell \)))] + O #h(-0.17em) (v^2) thin . $<eq:second-moment-from-action-reprinted>

提醒一下，$g_(alpha_1 alpha_2)^(\( ell \))$ 是二次耦合 $g_(\( ell \))^(alpha_1 alpha_2)$ 的矩阵逆。把展开 @eq:self-energy-decomposition 代入 @eq:second-moment-from-action-reprinted，代入四次耦合 $v_(\( ell \))^() = V_(\( ell \))^() \/ n_(ell - 1)$～@eq:four-point-match-general，并整理求解 $g_(alpha_1 alpha_2)^(\( ell \))$ 到次领头阶，我们得到

$ g_(alpha_1 alpha_2)^(\( ell \)) = K_(alpha_1 alpha_2)^(\( ell \)) + 1 / n_(ell - 1) [G_(alpha_1 alpha_2)^({1} (ell)) - sum_(beta_1 \, beta_2 in cal(D)) K_(\( ell \))^(beta_1 beta_2) (n_ell / 2 V_(\( alpha_1 alpha_2 \) \( beta_1 beta_2 \))^(\( ell \)) + V_(\( alpha_1 beta_1 \) \( alpha_2 beta_2 \))^(\( ell \)))] + O #h(-0.17em) (1 / n^2) thin . $<eq:matching-two-point-subleading>

注意在得到上述结果时，我们自洽地把次领头项中的 $g^(\( ell \))$ 替换为 $K^(\( ell \))$，这又让我们可以降低四点顶点的指标。反演表达式 @eq:matching-two-point-subleading，给出二次耦合用关联函数表示的次领头修正：

$  & g_(\( ell \))^(beta_1 beta_2) - K_(\( ell \))^(beta_1 beta_2) thin\
= & 1 / n_(ell - 1) sum_(beta_3 \, beta_4 in cal(D)) [- K_(\( ell \))^(beta_1 beta_3) K_(\( ell \))^(beta_2 beta_4) G_(beta_3 beta_4)^({1} (ell)) + K_(beta_3 beta_4)^(\( ell \)) (n_ell / 2 V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) + V_(\( ell \))^(\( beta_1 beta_3 \) \( beta_2 beta_4 \)))] + O #h(-0.17em) (1 / n^2) thin . $<eq:inverse-difference>

注意这个修正中有一项按 $n_ell \/ n_(ell - 1)$ 标度。正如上一节所讨论的，第 $ell$ 层作用量的边缘化规则保证我们可以把这个量当作小的，$n_ell \/ n_(ell - 1) lt.double 1$，从而确保 $g_(alpha_1 alpha_2)^(\( ell \)) - K_(alpha_1 alpha_2)^(\( ell \))$ 是二次耦合在 $1 \/ n$ 中的次领头修正。与这一陈述一致，我们很快会看到在计算度规的次领头修正 $G_()^({1} (ell))$ 的递归时，因子 $n_ell$ 会相消。

完成第 $ell$ 层作用量的 $1 \/ n$ 修正后，我们转向计算第 $\( ell + 1 \)$ 层两点关联函数。#footnote[我们已经知道四次耦合的 $1 \/ n$ 贡献，即关系 $v_(\( ell \))^() = V_(\( ell \))^() \/ n_(ell - 1)$。] 这将让我们用第 $ell$ 层统计量表达第 $\( ell + 1 \)$ 层两点关联函数，最终得到 $G_(alpha_1 alpha_2)^({1} (ell))$ 的递归。从第 $\( ell + 1 \)$ 层的展开 @eq:self-energy-decomposition 开始并代入两点关联函数表达式 @eq:C2_MLP_exact，我们得到

$ K_(alpha_1 alpha_2)^(\( ell + 1 \)) + 1 / n_ell G_(alpha_1 alpha_2)^({1} (ell + 1)) + O #h(-0.17em) (1 / n^2) = G_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] thin . $<eq:recursion-two-point-subleading>

因此，我们需要第 $ell$ 层两个激活的期望到 $O #h(-0.17em) (1 \/ n)$ 阶；我们此前已在表达式 @eq:two-activations-deep 中用第 $ell$ 层耦合计算过它。

观察 @eq:two-activations-deep，次领头阶有两类贡献：一类来自 @eq:matching-two-point-subleading 中二次耦合 $g_(\( ell \))$ 的 $1 \/ n$ 修正，另一类来自四次耦合 $v_(\( ell \))$ 导致的分布近高斯性。后者容易处理：由于四次耦合已被 $1 \/ n$ 压低，我们只需在 @eq:two-activations-deep 的第二项中作替换 $g^(\( ell \)) arrow.r K^(\( ell \))$，得到

$  & frac(1, 8 n_(ell - 1)) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) thin\
 & times #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \))) (z_(beta_3) z_(beta_4) - K_(beta_3 beta_4)^(\( ell \)))⟩_(K^(\( ell \))) thin\
 & quad + 2 n_ell ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) K_(beta_3 beta_4)^(\( ell \)) - 2 ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) K_(beta_1 beta_3)^(\( ell \)) K_(beta_2 beta_4)^(\( ell \)) #scale(x: 180%, y: 180%)[\]] + O #h(-0.17em) (1 / n^2) thin . $<eq:quartic-easy>

然而，对前一类贡献，高斯项 $⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(g^(\( ell \)))$ 需要小心地分成领头与次领头部分。为此，我们可以把带有 $g^(\( ell \))$ 的高斯期望换成用领头核 $K^(\( ell \))$ 表达的期望：

$  & ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(g^(\( ell \))) thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2) exp #h(-0.17em) [- 1 / 2 sum_(beta_1 \, beta_2) (g_(\( ell \))^(beta_1 beta_2) - K_(\( ell \))^(beta_1 beta_2)) z_(beta_1) z_(beta_2)]⟩_(K^(\( ell \))) / ⟨exp #h(-0.17em) [- 1 / 2 sum_(beta_1 \, beta_2) (g_(\( ell \))^(beta_1 beta_2) - K_(\( ell \))^(beta_1 beta_2)) z_(beta_1) z_(beta_2)]⟩_(K^(\( ell \))) thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) - 1 / 2 sum_(beta_1 \, beta_2) (g_(\( ell \))^(beta_1 beta_2) - K_(\( ell \))^(beta_1 beta_2)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) + O #h(-0.17em) (1 / n^2) thin . $<eq:subleading-sigma-sigma>

把 @eq:inverse-difference 代入 @eq:subleading-sigma-sigma，我们得到由二次耦合变化引起的次领头贡献：

$  & ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(g^(\( ell \))) thin\
= & ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) + frac(1, 2 n_(ell - 1)) K_(\( ell \))^(beta_1 beta_3) K_(\( ell \))^(beta_2 beta_4) G_(beta_3 beta_4)^({1} (ell)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) thin\
 & - 1 / n_(ell - 1) sum_(beta_1 \, dots.h \, beta_4) (n_ell / 4 V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) + 1 / 2 V_(\( ell \))^(\( beta_1 beta_3 \) \( beta_2 beta_4 \))) K_(beta_3 beta_4)^(\( ell \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:subleading-sigma-sigma-more-explicit>

既然一切都算好了，我们可以把对 $bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))]$ 的两个贡献 @eq:quartic-easy 和 @eq:subleading-sigma-sigma-more-explicit 相加，代入预激活关联函数的表达式 @eq:recursion-two-point-subleading。整理各项，我们恢复领头贡献，即核的递归

$ K_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) thin \, $<eq:K-recursion>

并如所承诺地得到 NLO 度规的递归

$  & 1 / n_ell G_(alpha_1 alpha_2)^({1} (ell + 1)) thin\
= & C_W^(\( ell + 1 \)) 1 / n_(ell - 1) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) #scale(x: 300%, y: 300%)[\[] 1 / 2 K_(\( ell \))^(beta_1 beta_3) K_(\( ell \))^(beta_2 beta_4) G_(beta_3 beta_4)^({1} (ell)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) thin\
 & quad quad quad quad quad quad quad + 1 / 8 V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \))) (z_(beta_3) z_(beta_4) - K_(beta_3 beta_4)^(\( ell \)))⟩_(K^(\( ell \))) thin\
 & quad quad quad quad quad quad quad + 1 / 4 V_(\( ell \))^(\( beta_1 beta_3 \) \( beta_2 beta_4 \)) K_(beta_3 beta_4)^(\( ell \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (- 2 z_(beta_1) z_(beta_2) + K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) #scale(x: 300%, y: 300%)[\]] thin . $<eq:NLO-metric-recursion>

在你的个人笔记或本书页边完成这一计算时，你可以显式看到来自不参与期望 $bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))]$ 的 $n_ell - 1$ 个旁观神经元的贡献相消，正如第 $ell$ 层作用量的边缘化规则所要求的那样。事实上，方程 @eq:NLO-metric-recursion 右边方括号中的每一项都显明是一阶的。

这个过程可以系统地推到更高阶。正如 NLO 度规 $G_(alpha_1 alpha_2)^({1} \( ell \))$ 的计算涉及领头四次耦合，四点顶点的次领头修正 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^({1} \( ell \))$ 以及两点关联函数的 $1 \/ n^2$ 阶修正 $G_(alpha_1 alpha_2)^({2} \( ell \))$ 的计算将涉及领头六次耦合。这样的六次耦合出现在作用量的 $1 \/ n^2$ 阶，并贡献到连通六点函数，后者也按 $O #h(-0.17em) (1 \/ n^2)$ 消失。#footnote[对熟悉场论的人来说，作用量中耦合的领头部分是对关联函数的#emph[树图阶]贡献。它们应与本节讨论的、对两点关联函数的次领头修正形成对比；后者既包括来自四次相互作用的#emph[圈图阶]贡献，也包括来自裸二次耦合的 NLO 修正的树图阶贡献。]

== RG 流与 RG 流
<sec:marginalization-group-flow>
既然过去五节是一场方程、代数与积分的旋风，让我们花点时间回顾并汇集主要结果。

本章的目标是找出给定层 $ell$ 中预激活 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的边缘分布，用具有数据依赖耦合的#strong[有效作用量]表示。这些耦合逐层改变——或#strong[跑动]——而跑动由递归决定；递归又决定预激活分布如何随深度变化。等价地，这些递归告诉我们预激活的关联函数如何随层演化。用这种语言，我们从第一层独立神经元（@sec:first-layer-gaussian）出发，看到神经元之间的相互作用如何在第二层被诱导（@sec:second-layer-non-gaussian），然后在更深层被放大（@sec:deeper-layer-accumulation）。

具体而言，让我们总结有限宽网络在宽网络展开领头阶的行为。把预激活的两点关联函数用#strong[核] $K_(alpha_1 alpha_2)^(\( ell \))$ 表达为

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell \)) z_(i_2 \; alpha_2)^(\( ell \))] = delta_(i_1 i_2) G_(alpha_1 alpha_2)^(\( ell \)) = delta_(i_1 i_2) [K_(alpha_1 alpha_2)^(\( ell \)) + O #h(-0.17em) (1 / n)] thin \, $<eq:leading-kernel-reminder>

并把连通四点关联函数用#strong[四点顶点] $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \))$ 表达为

$  & bb(E) [z_(i_1 \; alpha_1)^(\( ell \)) z_(i_2 \; alpha_2)^(\( ell \)) z_(i_3 \; alpha_3)^(\( ell \)) z_(i_4 \; alpha_4)^(\( ell \))] #scale(x: 180%, y: 180%)[\|]_("连通") thin\
= & 1 / n_(ell - 1) [delta_(i_1 i_2) delta_(i_3 i_4) V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \)) + delta_(i_1 i_3) delta_(i_2 i_4) V_(\( alpha_1 alpha_3 \) \( alpha_2 alpha_4 \))^(\( ell \)) + delta_(i_1 i_4) delta_(i_2 i_3) V_(\( alpha_1 alpha_4 \) \( alpha_2 alpha_3 \))^(\( ell \))] thin \, $<eq:C4_MLPH_reprint>

这些关联函数的跑动由递归

$ K_(alpha_1 alpha_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) thin \, $<eq:K-recursion-reprint>

$ V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) = (C_W^(\( ell + 1 \)))^2 #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(K^(\( ell \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(K^(\( ell \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(K^(\( ell \))) #scale(x: 180%, y: 180%)[\]] thin $<eq:V-recursion-reprint>

$ + 1 / 4 (C_W^(\( ell + 1 \)))^2 n_ell / n_(ell - 1) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) (z_(beta_1) z_(beta_2) - K_(beta_1 beta_2)^(\( ell \)))⟩_(K^(\( ell \))) thin $

$ quad quad quad quad quad quad quad quad quad quad quad times ⟨sigma_(alpha_3) sigma_(alpha_4) (z_(beta_3) z_(beta_4) - K_(beta_3 beta_4)^(\( ell \)))⟩_(K^(\( ell \))) + O #h(-0.17em) (1 / n) thin \, $

给出，其中四点顶点上的指标由逆度规 $G_(\( ell \))$ 升高：

$ V_(\( ell \))^(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \)) equiv & sum_(beta_1 \, dots.h \, beta_4 in cal(D)) G_(\( ell \))^(alpha_1 beta_1) G_(\( ell \))^(alpha_2 beta_2) G_(\( ell \))^(alpha_3 beta_3) G_(\( ell \))^(alpha_4 beta_4) V_(\( beta_1 beta_2 \) \( beta_3 beta_4 \))^(\( ell \)) thin\
= & sum_(beta_1 \, dots.h \, beta_4 in cal(D)) K_(\( ell \))^(alpha_1 beta_1) K_(\( ell \))^(alpha_2 beta_2) K_(\( ell \))^(alpha_3 beta_3) K_(\( ell \))^(alpha_4 beta_4) V_(\( beta_1 beta_2 \) \( beta_3 beta_4 \))^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $

这些递归规定了预激活统计如何随深度流动。

这种流非常让人想起下面的启发式图景，常被用来解释神经网络应该如何工作：给定一个输入，比如猫的图像，前几层从像素中识别低级特征——比如低强度与高强度区域之间的`边缘`——然后中间层把这些低级特征组装成中级特征——比如`毛发`的纹理与图案——再在更深层聚合成更高级表征——比如`尾巴`和`耳朵`——最后一层把它们组合成原始像素代表`猫`的概率估计。事实上，一些研究支持训练后网络中特征表征的这种层级有序安排 \[34\]。#footnote[有人提出，即使未训练的网络也具有可作为某种滤波器的特征，实际上在未训练网络中允许原始边缘检测。关于相关想法，见 \[35\]。] 这种安排的可取性强调了深度在深度学习中的角色与重要性。

我们在讨论这个启发式图景时用到的一些术语，其实可以给出更精确的定义。例如，网络中的每个神经元——不仅包括输出层的，也包括隐藏层的——都是输入的一个标量函数，称为#strong[特征]。给定层的神经元可以组织成输入的一个向量值函数，我们称之为#strong[表征]。#footnote[虽然我们研究监督学习（@ch:training）的主要焦点将是理解输出层的表征 $z^(\( L \))$ 如何通过基于梯度的训练被学到，但理解隐藏层中如何学习表征也很重要（@ch:features）。除了作为确定输出层粗粒化表征的必要组件外，在深度学习的某些应用中，隐藏层学到的表征本身可以作为其他学习任务的输入。这在无监督学习中相当常见，例如自然语言处理任务的词嵌入。在这些情形中，嵌入——在完整句子这一更大语境中输入词的表征——通常不只取自最后一层，而是取自最后几层的拼接。参见例如 \[36\]。] 用这些概念来说，我们的形式体系跟踪表征从一层到下一层的变换。正是这种表征的流，我们称为#strong[表征群流]，简称#strong[RG 流]。#footnote[关于“#emph[表征群流]”这个名称有两点需要致歉：#emph[（i）] 它容易与数学中的#emph[群表示论]混淆；#emph[（ii）] 从技术上说这个流是一个#emph[半群]而不是群。（群论和半群论都是研究变换的，但群需要逆元而半群不要求；这个流没有逆。）这只是重复物理学中的一个历史错误，我们将在下面脚注中进一步解释。] RG 流通过反复边缘化浅层中的细粒度特征而被诱导，从而在输出层给出粗粒化表征。我们的 RG 流概念使上面的启发式图景变得具体。

这种粗粒化模式在理论物理中有平行对应，称为#strong[重整化群流]，简称#strong[RG 流]。在物理情形中，RG 流由反复边缘化系统中微观细粒度自由度产生，以用宏观粗粒化变量获得系统的#emph[有效理论]。类似地，控制这些有效自由度相互作用的物理耦合随探测它们的长度尺度而#emph[跑动]——例如电子的有效电荷在不同尺度上询问时会改变。与描述网络表征跑动耦合的递归方程类似，人们可以推导出微分方程——历史上称为 beta 函数——支配物理耦合随尺度的跑动。#footnote[#emph[物理学中重整化的简史。]

重整化最初在 20 世纪 30 至 40 年代被发展出来，以处理困扰量子场论中实验可观测量计算的发散——无穷大。起初，这些无穷大被简单地减去——可以说扫到地毯下面——得到的答案尽管经过这番把戏，仍与实验符合得极好。这整个状况被认为令人尴尬，导致该理论近乎被放弃。

这些发散本质上是由于未能正确考虑耦合可以依赖尺度。跑动耦合的想法最早由 Gell-Mann 和 Low 于 1954 年提出 \[37\]，但对重整化的完整概念化要等到 Wilson 在 1971 年发展出现代 RG 流概念 \[38, 39\]，为统计物理中的临界现象提供理论解释，也为理解量子场论中的发散奠定坚实基础。

此时，所有关于 RG 的历史叙述都有义务提到以下几点：重整化群不是群，而是半群。（这个错误来自 Stueckelberg 和 Petermann 的早期论文，把该流称为“规范化群” \[40\]。）在数学上，这是因为没有逆元；从联合分布中边缘化变量会删除信息，无法撤销。特别地，两个不同的联合分布有时在边缘化后可以流向同一个分布。直观地说，这是因为这些流从细粒度描述走向粗粒度描述。（这类汇聚流引出#emph[普适性]概念，我们将在 @ch:eft-mlp 中结合不同激活的神经网络在 RG 下流向相同边缘分布来作解释。）

显然，物理学中的 RG 流是一个内容非常丰富的主题。如果你有兴趣了解更多，我们推荐 \[41, 42\] 两篇文献。]

为使这一 RG 流与那个 RG 流之间的联系清楚明白，让我们窥探它在物理场论中如何实现。在物理情形中，自由度由场 $phi.alt #h(-0.17em) (x)$ 表示，它作为时空坐标 $x$ 的函数可以取不同值。首先，把 $phi.alt #h(-0.17em) (x)$ 分成由高频模式组成的细粒度变量 $phi.alt^(+)$ 和由低频模式组成的粗粒化变量 $phi.alt^(-)$，使场分解为 $phi.alt #h(-0.17em) (x) = phi.alt^(+) #h(-0.17em) (x) + phi.alt^(-) #h(-0.17em) (x)$。完整分布由完整作用量

$ S_("完整") \( phi.alt \) = S \( phi.alt^(+) \) + S \( phi.alt^(-) \) + S_(upright("I")) \( phi.alt^(+) \, phi.alt^(-) \) thin \, $

支配，其中最后一项特别描述这两组模式之间的相互作用。

现在，如果我们关心的所有可观测量只依赖宏观尺度上的粗粒化模式 $phi.alt^(-)$——而且这种长程尺度通常是实验相关的——那么完整描述就太笨重，无法有用地描述这类实验的结果。为了获得只用这些粗粒化变量 $phi.alt^(-)$ 的有效描述，我们可以积分掉（即边缘化掉）细粒度变量 $phi.alt^(+)$：

$ e^(- S_("有效") \( phi.alt^(-) \)) = integral d phi.alt^(+) med e^(- S_("完整") \( phi.alt \)) thin \, $<eq:field-theory-marginalization>

从而得到#strong[有效作用量] $S_("有效") \( phi.alt^(-) \)$，为实验感兴趣的可观测量提供有效理论。实践中，这种边缘化逐尺度进行：把场分为 $phi.alt = phi.alt^(\( 1 \)) + dots.h + phi.alt^(\( L \))$，从微观模式 $phi.alt^(\( 1 \))$ 一直到宏观模式 $phi.alt^(\( L \)) = phi.alt^(-)$，然后按顺序积分掉变量 $phi.alt^(\( 1 \))$、……、$phi.alt^(\( L - 1 \))$。跟踪有效作用量中耦合在这一边缘化下的流，就得到前述 beta 函数；把这些微分方程解到感兴趣尺度，我们就得到该尺度下可观测量的有效描述。

这正是我们在本章中对神经网络所做的。完整场 $phi.alt$ 类似于所有预激活 ${z^(\( 1 \)) \, dots.h \, z^(\( L \))}$ 的集合。它们的分布由预激活的完整联合分布

$ p #h(-0.17em) (z^(\( 1 \)) \, dots.h \, z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] z^(\( L - 1 \))) dots.h.c p #h(-0.17em) (z^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] z^(\( 1 \))) p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin \, $<eq:full-distribution-factorization>

支配，完整作用量为

$ S_("完整") #h(-0.17em) (z^(\( 1 \)) \, dots.h \, z^(\( L \))) equiv sum_(ell = 1)^L S_(upright("M")) #h(-0.17em) (z^(\( ell \))) + sum_(ell = 1)^(L - 1) S_(upright("I")) #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) thin . $<eq:full-action-decomposition>

这里完整作用量分解为变量 $z^(\( ell \))$ 的平均二次作用量

$ S_(upright("M")) #h(-0.17em) (z^(\( ell \))) = 1 / 2 sum_(i = 1)^(n_ell) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( ell \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( ell \)) z_(i \; alpha_2)^(\( ell \)) thin $

（用平均度规 $G_()^(\( ell \))$，即 @eq:mean-metric-any-layer），以及相邻层间的相互作用

$ S_(upright("I")) #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) = 1 / 2 sum_(i = 1)^(n_(ell + 1)) sum_(alpha_1 \, alpha_2 in cal(D)) [hat(G)_(\( ell + 1 \))^(alpha_1 alpha_2) (z^(\( ell \))) - G_(\( ell + 1 \))^(alpha_1 alpha_2)] z_(i \; alpha_1)^(\( ell + 1 \)) z_(i \; alpha_2)^(\( ell + 1 \)) thin . $

这里我们强调随机度规 $hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \))$ 是 $z^(\( ell \))$ 的函数，而 $z^(\( ell \))$ 与 $z^(\( ell + 1 \))$ 的诱导耦合导致层间相互作用。

现在，如果我们关心的所有可观测量只依赖网络输出——其中包括一个非常重要的可观测量……输出！——那么完整描述就太笨重了。为了得到输出 $z^(\( L \))$ 分布的有效（即有用）描述，我们可以对所有特征 ${z^(\( 1 \)) \, dots.h \, z^(\( L - 1 \))}$ 作边缘化：

$ e^(- S_("有效") (z^(\( L \)))) = integral [product_(ell = 1)^(L - 1) d z^(\( ell \))] e^(- S_("完整") (z^(\( 1 \)) \, dots.h \, z^(\( L \)))) thin \, $<eq:effective-action-full>

正如我们在 @eq:field-theory-marginalization 中积分掉细粒度模式 $phi.alt^(+)$，以得到用粗粒化模式 $phi.alt^(-)$ 表示的有效描述一样。而且，与会场论例子中一样，我们不是一次完成这个边缘化，而是逐层积分掉预激活。这给出递归关系 @eq:K-recursion-reprint 和 @eq:V-recursion-reprint；把这些递归关系解到感兴趣深度，就得到该深度下神经网络输出的有效描述。#footnote[给物理学家的注记：网络中从输入到输出的流是从紫外到红外的流。]

最后这句话暗示了一个微妙但有趣的视角转变，让我们展开一下。到目前为止，本章隐含着固定网络深度 $L$，描述输入 $x$ 通过中间层传播时预激活分布如何改变，给出关联函数与耦合从第 $ell$ 层演化到第 $ell + 1$ 层的递归关系（$ell = 0 \, dots.h \, L - 1$）。不过，把这些递归方程看成支配整体网络深度从 $L$ 变为 $L + 1$ 时输出分布的变化，也同样有效。#footnote[准确地说，输出维数 $n_("输出")$ 固定。因此，当深度从 $L$ 变为 $L + 1$ 时，我们设想固定 $ell < L$ 的宽度，插入一个宽度为 $n_L tilde.op n gt.double 1$ 的新层 $L$，然后把最后一层 $L + 1$ 的宽度设为 $n_("输出")$。] 换句话说，这些递归关系通过比较分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 和 $p #h(-0.17em) (z^(\( L + 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$，描述给神经网络增加一层所产生的效应。

从这一视角看，我们的 RG 流可以直接面对#emph[深度学习]中的#emph[深]的效应。例如，随着网络变深，神经元之间的相互作用——编码在四点顶点 $V^(\( ell \))$ 这样的有限宽修正中——是被放大还是衰减？用 RG 流的语言，随流增长的耦合称为#strong[相关的]，收缩的称为#strong[无关的]。#footnote[既不增长也不收缩的耦合称为#strong[边缘的]。] 这些名称让人联想到相互作用对有效理论是否重要，因此我们将沿用同样的术语。于是，要探究深度对神经元-神经元相互作用的影响，我们只需问四点顶点 $V^(\( ell \))$ 是相关的还是无关的。

这个问题对深度学习有重要含义。如果所有有限宽耦合都是无关的，那么有限宽网络在 RG 流下将渐近到无限宽架构。这将意味着这些网络随着变深表现得越来越像无限宽模型，于是深度学习实际上就是研究这些简单得多的高斯模型。幸运的是，我们很快会发现这些耦合#emph[是]相关的，使我们的生活更丰富——尽管也更复杂。在下一章中，我们将展示有限网络随着变深越来越偏离其无限宽对应物。这对控制监督训练中实例间涨落以及允许网络学习输入的非平凡表征（@ch:features）都有重要的实际后果。

下一章将通过显式求解 @eq:K-recursion-reprint 和 @eq:V-recursion-reprint 这样的递归方程，来探索这些相关问题。
