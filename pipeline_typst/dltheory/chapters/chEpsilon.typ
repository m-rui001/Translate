= 宏观视角下的模型复杂度
<epi:overparameterization>
#block[
按照 1987 年的宣传，神经网络本应是能够发现数据中特征与模式的智能模型。相比之下，高斯过程不过是平滑装置。高斯过程怎么可能取代神经网络呢？神经网络当时是炒作过头了，还是我们低估了平滑方法的能力？

David MacKay \[71\]。

]
贯穿本书，我们关注的是既非常宽又很深的深度学习模型。之所以聚焦于此类，是因为这种拥有极多模型参数的大型神经网络在实践中表现极佳，因而构成了现代人工智能方法的基石。

这些#strong[过参数化]模型拥有的参数远多于训练数据，它们的成功使许多人干脆猜想：在深度学习里"越多越好"。更精细地说，越来越多的经验证据表明，#strong[标度假设]能够准确刻画深度神经网络的行为，其关联的#emph[标度律]总体上指向过参数化区的最优性。#footnote[例如参见 \[72\] 对基于 transformer 架构的深度学习语言模型中标度律的实证研究。经验上观察到过参数化是有益的；最优训练样本数 $N_(cal(A))$ 的增长次线性于参数数 $P$ 的增长，不过重要之处在于二者仍应随幂律一同标度：对 $0 < alpha < 1$ 有 $N_(cal(A)) prop P^alpha$。] 这些经验律的简洁令人想起统计物理的早期时代，当时人们猜想类似的标度假设支配着统计力学中某些复杂系统的行为。#footnote[在物理中，这类标度律是#emph[普适性]现象的一例：当一个系统拥有许多基本组分时，它往往可以被一个非常简单的#emph[有效理论]描述，该理论独立于底层系统的微观细节 \[49\]。#emph[重整化群]框架随后通过刻画从微观到宏观的流，为这种普适性如何产生提供了解释 \[38, 39\]。这或许暗示，类似地，#emph[表征群流]概念(参见 @sec:marginalization-group-flow)也许能解释 \[72\] 的神经标度律。]

然而，过参数化模型在深度学习中的实际成功，似乎与正统机器学习和经典统计理论相抵触。启发地看，#emph[奥卡姆剃刀]稀疏原则主张我们应偏好能解释观测的最简单假设：在机器学习语境中，这通常被解释为在比较执行相同任务的模型时，应偏好参数更少的模型。更定量地说，我们期望参数更少的模型具有更小的#emph[泛化误差] $cal(E) equiv cal(L)_(cal(B)) - cal(L)_(cal(A))$，并且更不容易过拟合其训练集 $cal(A)$。反过来，我们天真地应期望过参数化模型#emph[会]过拟合训练数据并泛化很差。因而，这种正统观念与过参数化神经网络的经验成功直接冲突，构成理解现代深度学习中的一个重大理论谜题。#footnote[例如参见 \[73\] 的广泛讨论，其中指出按传统模型复杂度度量理解大型神经网络为何泛化如此之好是何等困难。]

在这段简短的尾声里，我们将给出这个谜题的一个解答。问题关键取决于#strong[模型复杂度]的概念。一方面，我们上文关于泛化的正统讨论采取的是#strong[微观视角]——关注网络如何由其显式低层组分构成——并希望将模型复杂度等同于模型参数。另一方面，在本书中我们消积掉了模型参数，发展出一种#strong[宏观视角]——为现实完全训练后网络的预测提供有效理论描述——对这个视角而言，上述模型复杂度观念被完全颠倒过来。

确实，我们在 @ch:introduction 中提出有效理论进路，理由是能在大量模型参数的极限下发现简洁性，而从 @ch:tools 到 @ch:eot 我们已经反复看到这个假设对现实的大而有限宽网络成立。现在所有技术计算(附录之外)均已完成，我们可以看到，正是深宽比

$ r equiv L \/ n thin \, $

控制着过参数化神经网络的模型复杂度。理解其缘由，回想这个比值在我们的计算中作为展开参数或有效理论的#emph[截断]出现，决定了我们如何能在仍以极小误差逼近网络真实行为的同时，#emph[截断]完全训练后分布的级数展开。这意味着，最终在深度学习中界定模型复杂度的，是被截断的近高斯分布中数据依赖耦合的数目——而#emph[不是]模型参数的数目。从这一宏观视角看，理论上奥卡姆剃刀的稀疏直觉与实践中标度假设的简洁性之间绝无冲突。

要更详细地看清其运作，让我们回忆本书开头在 @sec:why-it-works 中讨论的三个主要问题，并回顾稀疏原则如何使我们解决它们。#footnote[在本尾声中，由于一切都在输出层求值，我们省略变量的层指标以简化记号；当神经指标不重要时也予以省略。]将训练后网络输出围绕网络初始化作泰勒展开 @eq:proto-dynamics,

$ z \( x_delta \; theta^star.op \) = & z \( x_delta \; theta \) + sum_(mu = 1)^P (theta^star.op - theta)_mu frac(d z_delta, d theta_mu) + 1 / 2 sum_(mu \, nu = 1)^P (theta^star.op - theta)_mu (theta^star.op - theta)_nu frac(d^2 z_delta, d theta_mu d theta_nu) + dots.h thin \, $<eq:proto-dynamics-reprint>

我们阐述了#strong[问题 1], @eq:grand-probelm-1-reprint： 我们可能必须计算无穷多项

$ z thin \, quad frac(d z, d theta) thin \, quad frac(d^2 z, d theta^2) thin \, quad frac(d^3 z, d theta^3) thin \, quad frac(d^4 z, d theta^4) thin \, quad dots.h thin \, $<eq:grand-probelm-1-reprint>

#strong[问题 2], @eq:grand-probelm-2-reprint： 我们必须确定从模型参数上的初始化分布到网络输出及其导数上的诱导初始化分布的映射,

$ p \( theta \) arrow.r p #h(-0.17em) (z \, frac(d z, d theta) \, frac(d^2 z, d theta^2) \, thin dots.h) thin \, $<eq:grand-probelm-2-reprint>

以及#strong[问题 3], @eq:grand-probelm-3-reprint： 我们需要求解可能依赖#emph[一切]的训练动力学,

$ theta^star.op equiv [theta^star.op] #h(-0.17em) (theta \, thin z \, thin frac(d z, d theta) \, thin frac(d^2 z, d theta^2) \, thin dots.h \; thin "学习算法" \; thin "训练数据") thin . $<eq:grand-probelm-3-reprint>

现在让我们给出对这组问题的详细解答——在 @sec:why-it-works 的示意性解释基础上展开——然后透过#emph[模型复杂度]的透镜仔细审视它们。我们先从简单的无限宽极限开始，再讨论近乎简单但现实的 $1 \/ n$ 截断。

==== 无限宽下的稀疏性
<sparsity-at-infinite-width>
在无限宽极限下，我们现在可以如下理解我们的解:

- 回应#strong[问题 1], @eq:example-of-sparsity-1，所有高阶导数项消失，我们只需追踪两个统计变量:

  $ z thin \, quad frac(d z, d theta) quad arrow.r.double.long quad z_delta thin \, quad hat(H)_(delta_1 delta_2) thin . $<eq:example-of-sparsity-1-reprint>

  注意这个一阶导数给出线性模型描述中的#emph[随机特征]，参见 @eq:feature-function-stochastic，而与此类特征关联的核正是 NTK。

- 回应#strong[问题 2]，我们发现网络输出与其一阶导数统计独立，各自服从简单的分布 @eq:example-of-sparsity-2 :

  $ lim_(n arrow.r oo) p #h(-0.17em) (z \, frac(d z, d theta) \, frac(d^2 z, d theta^2) \, thin dots.h) = p #h(-0.17em) (z_delta) delta #h(-0.17em) (sum_(mu \, nu) lambda_(mu nu) frac(d z_(delta_1), d theta_mu) frac(d z_(delta_2), d theta_nu) - upright(Theta)_(delta_1 delta_2)) thin \, $<eq:example-of-sparsity-2-reprint>

  其中右侧 $p \( z_delta \)$ 是可观测量均值为零的高斯分布，其方差由核 $K_(delta_1 delta_2)$ 给出~@eq:definition-of-kernel-first，第二个因子是 Dirac delta 函数分布，它把构成 NTK $hat(H)_(delta_1 delta_2)$ 的一阶导数收缩确定性地固定为冻结 NTK $upright(Theta)_(delta_1 delta_2)$ @eq:frozen-NTK。

- 回应#strong[问题 3]，我们得到了训练后模型参数 $theta^star.op$ 的#emph[闭式]解 @eq:example-of-sparsity-3 :

  $ lim_(n arrow.r oo) theta_mu^star.op = theta_mu \( t = 0 \) - sum_(nu \, tilde(alpha)_1 \, tilde(alpha)_2 \, i) lambda_(mu nu) frac(d z_(i \; tilde(alpha)_1), d theta_nu) tilde(upright(Theta))^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2) - y_(i \; tilde(alpha)_2)) thin \, $<eq:example-of-sparsity-3-reprint>

  相应的完全训练后网络输出 $z_delta \( T \) = z \( x_delta \; theta^star.op \)$ 由 @eq:network-step-general 给出。我们在 @subsec:algorithmic-independence-at-infinity 中进一步证明，这一完全训练后解独立于训练网络所用的算法。

综合这些洞见，我们发现完全训练后分布

$ lim_(n arrow.r oo) p #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)] equiv p #h(-0.17em) (z \( T \) #scale(x: 180%, y: 180%)[\|] y_(tilde(alpha)) \, K_(delta_1 delta_2) \, upright(Theta)_(delta_1 delta_2)) thin \, $<eq:infinite-width-correct-conditioning>

是一个#emph[高斯分布]；将其这样写成条件分布的原因在于，均值 @eq:GD-frozen-mean 仅是训练集标签向量 $y_(tilde(alpha))$ 与冻结 NTK 矩阵 $upright(Theta)_(delta_1 delta_2)^(\( L \))$ 的函数，而方差 @eq:generalized-posterior-variance 仅是核矩阵 $K_(delta_1 delta_2)^(\( L \))$ 与冻结 NTK 矩阵 $upright(Theta)_(delta_1 delta_2)^(\( L \))$ 的函数。换言之，测试样本 $x_(dot(beta))$ 上预测的分布将依赖于该测试样本以及全部训练数据 $cal(D) = { dot(beta) } union cal(A)$，而这种数据依赖的形状由数据依赖耦合的具体函数形式支配，即输出层核 $K \( x_(delta_1) \, x_(delta_2) \)$ 与输出层冻结 NTK $upright(Theta) \( x_(delta_1) \, x_(delta_2) \)$。因此，无限宽解 @eq:infinite-width-correct-conditioning 允许非常稀疏的描述，仅以简单方式依赖少数几个对象。

==== 有限宽下的近稀疏性
<near-sparsity-at-finite-width>
类似地，在大而有限的宽度下，我们现在可以如下理解我们的解:

- 回应#strong[问题 1], @eq:example-of-sparsity-finite-n-1，对所有 $k gt.eq 4$ 的导数 $d^k f \/ d theta^k$ 均为 $O #h(-0.17em) (1 \/ n^2)$，所以我们只需追踪到三阶导数的统计变量:

  $ z thin \, quad frac(d z, d theta) thin \, quad frac(d^2 z, d theta^2) thin \, quad frac(d^3 z, d theta^3) quad arrow.r.double.long quad z_delta thin \, hat(H)_(delta_1 delta_2) thin \, accent(upright("d") H, ̂)_(delta_0 delta_1 delta_2) thin \, accent(upright("dd")_(upright("I")) H, ̂)_(delta_0 delta_1 delta_2 delta_3) thin \, accent(upright("dd")_(upright("II")) H, ̂)_(delta_1 delta_2 delta_3 delta_4) thin . $<eq:example-of-sparsity-finite-n-1-reprint>

  这里,NTK、dNTK 与 ddNTK 捕捉了我们泰勒展开 @eq:proto-dynamics-reprint 中针对基于梯度的学习更新直到三阶导数的全部项，参见 @eq:preactivation-updated-finite-width-refined、@eq:NTK-updated-finite-width-refined 与 @eq:dNTK-updated-finite-width。

- 回应#strong[问题 2], @eq:example-of-sparsity-finite-n-2，我们求出了所有这些统计变量的分布，发现其联合分布是近高斯的:

  $ p #h(-0.17em) (z \, frac(d z, d theta) \, frac(d^2 z, d theta^2) \, thin dots.h) = p #h(-0.17em) (z \, thin hat(H) \, thin accent(upright("d") H, ̂) \, thin accent(upright("dd")_(upright("I")) H, ̂) \, thin accent(upright("dd")_(upright("II")) H, ̂)) + O #h(-0.17em) (1 / n^2) thin . $<eq:example-of-sparsity-finite-n-2-reprint>

- 回应#strong[问题 3], @eq:example-of-sparsity-finite-n-3，我们能用微扰论求解非线性训练动力学，并求出有限宽下完全训练后网络的预测:

  $ z \( x_delta \; theta^star.op \) = [z \( x_delta \; theta^star.op \)] (z \, thin hat(H) \, thin accent(upright("d") H, ̂) \, thin accent(upright("dd")_(upright("I")) H, ̂) \, thin accent(upright("dd")_(upright("II")) H, ̂) \; thin "算法投影算子") thin . $<eq:example-of-sparsity-finite-n-3-reprint>

  这里预测的#emph[算法依赖性]细节是显式的，完全由少数几个算法投影子捕捉，参见 @eq:implicit-ZA-tensor --@eq:implicit-ZB-tensor-II。

综合这些洞见，我们发现完全训练后分布

$ p #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)] equiv p #h(-0.17em) (z \( T \) #scale(x: 180%, y: 180%)[\|] y \, G \, H \, V \, A \, B \, D \, F \, P \, Q \, R \, S \, T \, U) + O #h(-0.17em) (1 / n^2) thin \, $<eq:finite-width-correct-conditioning>

是一个#emph[近高斯分布]；其统计量完全由此处列出的条件变量描述，不过为了把它们都放进一行，我们省略了样本指标。#footnote[注意我们在该条件中也省略了算法投影子，假定考虑的是固定学习算法：一旦算法固定，投影子就只能是以含 $O #h(-0.17em) (1)$ 项的任意训练集张量为自变量的固定函数——即仅在训练集上求值的度量子矩阵与 NTK 均值子矩阵 $tilde(G)_(tilde(alpha)_1 tilde(alpha)_2)$ 与 $tilde(H)_(tilde(alpha)_1 tilde(alpha)_2)$——以及全局学习率 $eta$，例如梯度下降参见 @eq:implicit-ZA-tensor --@eq:implicit-ZB-tensor-II。因此，算法依赖性完全由我们已经作为条件的张量所处理。] 除了度量 $G$ 与 NTK 均值 $H$，在条件中我们还计入了来自预激活四点连通关联函数分解 $bb(E) [z z z z]_("连通")$ @eq:C4_MLPH、NTK-预激活交叉关联函数 $bb(E) [accent(Delta H, ̂) z z]$ @eq:D-F-decomposition-general-layer、NTK 方差 $bb(E) [accent(Delta H, ̂)^2]$ @eq:NTH-variance-decomposition、dNTK-预激活交叉关联函数 $bb(E) [accent(upright("d") H, ̂) z]$ @eq:dntk-ell-layer-decomposition，以及 ddNTK 均值 $bb(E) [accent(upright("dd")_(upright("I")) H, ̂)]$ 与 $bb(E) [accent(upright("dd")_(upright("II")) H, ̂)]$ 的有限宽数据依赖耦合，参见 @eq:decomposition-ddNTK 与 @eq:decomposition-ddNTK-II。重要的是，所有这些 $O #h(-0.17em) (1 \/ n)$ 阶有限宽张量各自都是恰好四个输入样本的函数，例如四点顶角有 $V_(\( delta_1 delta_2 \) \( delta_3 delta_4 \)) equiv V #h(-0.17em) (x_(delta_1) \, x_(delta_2) \, x_(delta_3) \, x_(delta_4))$，而这些数据依赖耦合的具体函数形式决定了分布的整体数据依赖。因此，虽然比无限宽描述 @eq:infinite-width-correct-conditioning 略复杂，截断到 $O #h(-0.17em) (1 \/ n)$ 阶的解 @eq:finite-width-correct-conditioning 是一种近稀疏描述，仅以近乎简单的方式依赖两只手数得过来的对象。

==== 完全训练后神经网络的模型复杂度
<model-complexity-of-fully-trained-neural-networks>
这些有效理论结果 @eq:infinite-width-correct-conditioning 与 @eq:finite-width-correct-conditioning 应已表明：对过参数化神经网络，再把模型参数数目等同于模型复杂度已不再恰当。考虑一个大小为 $N_(cal(D))$ 的固定训练与测试合并数据集:

- 对于描述完全训练后无限宽网络系综的高斯分布 @eq:infinite-width-correct-conditioning，我们只需要

  $ n_("输出") N_(cal(A)) + [frac(N_(cal(D)) \( N_(cal(D)) + 1 \), 2)] + [frac(N_(cal(D)) \( N_(cal(D)) + 1 \), 2)] = O #h(-0.17em) (N_(cal(D))^2) thin $

  个数就能完全确定该分布，其中各项分别对应枚举 $y_(i \; tilde(alpha))$、$K_(delta_1 delta_2)$ 与 $upright(Theta)_(delta_1 delta_2)$ 所需的数。

- 对于描述深宽比小而非零的 $0 < r lt.double 1$、完全训练后有限宽网络系综的近高斯分布 @eq:finite-width-correct-conditioning，我们现在需要

  $ O #h(-0.17em) (N_(cal(D))^4) thin $

  个数才能完全确定该分布，计数由有限宽张量主导，它们每个都恰好有四个样本指标。

因此，虽然每个无限宽网络拥有#emph[无穷]多个微观模型参数，其宏观数据依赖耦合仅为样本的#emph[二次]量。与此同时，我们的有限宽网络拥有的模型参数比无限宽网络更少——即有限的 $<$ 小于无穷——但它们的宏观有效描述却更复杂！我们在这里发现的是#strong[微观-宏观对偶]的表现：在这一对偶下，#emph[参数空间]中的复杂度被变换为#emph[样本空间]中的简洁性，#emph[模型参数]的稠密被交换为#emph[数据依赖耦合]的稀疏。在过参数化区，这一对偶表明我们确实应把模型复杂度等同于数据依赖耦合，而非模型参数。

为更深入阐述这一普遍论点，可以设想把我们的有限宽 $1 \/ n$ 展开 @eq:finite-width-limit-distribution-truncated 推向更高阶:

$ p #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)] = p^({ 0 }) #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)] + frac(p^({ 1 }) #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)], n) + frac(p^({ 2 }) #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)], n^2) + O #h(-0.17em) (1 / n^3) thin . $<eq:finite-width-limit-distribution-reprint>

首先，初始化时的预激活分布

$ p #h(-0.17em) (z #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / Z e^(- S \( z \)) + O #h(-0.17em) (1 / n^3) thin \, $<eq:marginal-distribution-action-ansatz-reprint>

现在将由一个#emph[六次作用量]有效描述为

$ S \( z \) equiv & 1 / 2 sum_(i = 1)^(n_L) sum_(delta_1 \, delta_2 in cal(D)) g^(delta_1 delta_2) z_(i \; delta_1) z_(i \; delta_2) thin\
 & - 1 / 8 sum_(i_1 \, i_2 = 1)^(n_L) sum_(delta_1 \, dots.h \, delta_4 in cal(D)) v^(\( delta_1 delta_2 \) \( delta_3 delta_4 \)) z_(i_1 \; delta_1) z_(i_1 \; delta_2) thin z_(i_2 \; delta_3) z_(i_2 \; delta_4)\
 & + 1 / 24 sum_(i_1 \, i_2 \, i_3 = 1)^(n_L) sum_(delta_1 \, dots.h \, delta_6 in cal(D)) u^(\( delta_1 delta_2 \) \( delta_3 delta_4 \) \( delta_5 delta_6 \)) z_(i_1 \; delta_1) z_(i_1 \; delta_2) thin z_(i_2 \; delta_3) z_(i_2 \; delta_4) thin z_(i_3 \; delta_5) z_(i_3 \; delta_6) thin . $<eq:general-L-action-sixth>

在此作用量中，#emph[六次耦合]标度为

$ u^(\( delta_1 delta_2 \) \( delta_3 delta_4 \) \( delta_5 delta_6 \)) = O #h(-0.17em) (1 / n^2) thin \, $

并导致由#emph[六点顶角]刻画的不平凡连通六点关联函数:

$U_(\( delta_1 delta_2 \) \( delta_3 delta_4 \) \( delta_5 delta_6 \))$。#footnote[我们曾在 @sec:second-layer-non-gaussian 的脚注 @foot:second-layer-hierarchy 中于第二层计算过该顶角，并且已经把你所需的全部知识都教给了你，以便将此类高阶关联函数的计算推广到更深层并分析它们在临界性的标度。作为代数自检，六点顶角在 $mono("ReLU")$ 激活函数下的单输入递归为

$ U^(\( ell + 1 \)) = 1 / 8 [C_W^(\( ell + 1 \))]^3 [U^(\( ell \)) + 30 V^(\( ell \)) K^(\( ell \)) + 44 (K^(\( ell \)))^3] thin \, $

其在临界性处的解为

$ frac(U^(\( ell \)), n^2 (K^(\( ell \)))^3) = 75 ell^2 / n^2 + dots.h thin . $]
在临界性处，此连通关联函数标度为

$ 1 / n^2 U_(\( delta_1 delta_2 \) \( delta_3 delta_4 \) \( delta_5 delta_6 \)) prop O #h(-0.17em) (L^2 / n^2) thin \, $

这与我们有效理论截断的预期一致。因此，我们预计精化描述 @eq:finite-width-limit-distribution-reprint 精确到 $L^2 \/ n^2$ 阶，但代价是模型复杂度显著增加：计数将由 $1 \/ n^2$ 阶有限宽张量主导——每个有六个样本指标——因此我们现已需要

$ O #h(-0.17em) (N_(cal(D))^6) $

个数来指定该分布的全体数据依赖耦合。一般地，要达到 $L^k \/ n^k$ 阶精度，我们预计宏观描述

$ p #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)] = sum_(m = 0)^k frac(p^({ m }) #scale(x: 180%, y: 180%)[\(] z \( T \) #scale(x: 180%, y: 180%)[\)], n^m) + O #h(-0.17em) (L^(k + 1) / n^(k + 1)) thin \, $<eq:finite-width-limit-distribution-reprint-more-terms>

的模型复杂度将由具有 $2 k$ 个样本指标的数据依赖耦合主导，需要

$ O #h(-0.17em) (N_(cal(D))^(2 k)) $

个数。这样，#strong[1/#emph[n] 展开]给出了一列有效理论，精度递增，代价是复杂度递增。#footnote[注意这里的计数针对训练集与测试集的并集 $cal(D) = cal(A) union cal(B)$，而非仅训练集 $cal(A)$；换言之，对测试样本 $x_(dot(beta))$ 所作的随机预测将必然依赖该测试样本。特别地，每当你想要对一个此前未预测过的新样本作预测时，$N_(cal(D))$ 的大小增加，你对整个数据集 $cal(D)$ 上联合分布——@eq:infinite-width-correct-conditioning 与 @eq:finite-width-correct-conditioning——的描述也随之增大。具有这种性质的统计模型有时被称为#strong[非参数模型]，因为整个分布的"参数"——即#emph[数据依赖耦合]——依赖于你甚至尚未见过的数据点。]

从宏观视角看，任何#emph[单个]预测的描述随训练集大小标度为 $O #scale(x: 120%, y: 120%)[\(] \( N_(cal(A)) + 1 \)^p #scale(x: 120%, y: 120%)[\)] approx O #h(-0.17em) (N_(cal(A))^p)$；原则上你只要把 $x_(dot(beta))$ 代入诸如 @eq:very-general-finite-width-solution-DONT-CHANGE 的预测公式即可。从微观视角看，如果我们训练一个模型并给定训练集 $cal(A)$ 解出模型参数 $theta^star.op equiv theta^star.op \( cal(A) \)$，那么实践中我们随后可以忘掉训练集，简单地按 $z \( x_(dot(beta)) \; theta^star.op \)$ 作预测——只付出使用模型作预测的计算复杂度代价。因此，在深度学习中，我们可以把宏观模型复杂度随测试集大小的这种非参数增长，视为在性质上类似于作一次新预测所需前向传播的微观 $O #h(-0.17em) (P)$ 复杂度。

或许早就该告诉你——至少为了理解本尾声的题词——基于高斯分布的非参数模型被称为#strong[高斯过程]，据此人们有时说无限宽极限下的神经网络是高斯过程。类似地，如果要在非参数统计语境中谈论有限宽网络上的分布，你可以称它为#strong[近高斯过程]。这些过程是函数 $z \( x \)$ 上的分布，其中例如 $z$ 是训练后模型输出函数。不过，我们此前未提及这一术语，是因为觉得它不必要：对任意固定数据集 $cal(D)$，我们无需操心#emph[函数]上的分布，只需考虑数据集中求值的有限#emph[集合]输出上的联合分布。】

重要的是，对我们想要描述的任何特定网络架构，随着深宽比 $r equiv L \/ n$ 增大，原则上将需要计入越来越多此类高阶项，使我们的宏观有效理论越来越复杂:

- 在严格极限 $r arrow.r 0$ 下，神经元之间的相互作用关闭，无限宽极限的稀疏 $O #h(-0.17em) (N_(cal(D))^2)$ #emph[高斯]描述 @eq:infinite-width-correct-conditioning 将准确。这类网络并不真正深，因为 $L \/ n = 0$，它们也不学习表征(@subsec:linear-at-infinity)。

- 在 $0 < r lt.double 1$ 区，神经元之间存在小而平凡的相互作用，截断在 $1 \/ n$ 阶的有限宽有效理论的近稀疏 $O #h(-0.17em) (N_(cal(D))^4)$ #emph[近高斯]描述 @eq:finite-width-correct-conditioning 将准确。这类网络既宽同时又有非平凡深度 $L \/ n eq.not 0$，并且确实学习表征(@subsec:nonlinear-at-finite)。

- 对于更大的 $r$，神经元强耦合，原则上需要更一般的 $O #scale(x: 120%, y: 120%)[\(] N_(cal(D))^(2 k) #scale(x: 120%, y: 120%)[\)]$ #emph[非高斯]描述 @eq:finite-width-limit-distribution-reprint-more-terms。然而在这种情况下，宏观视角导致的是一种不可处理的#emph[无效]描述；相关地，我们也不指望这类网络对机器学习任务实际有用(@sec:solution_DLN)。#footnote[在 @sec:solution_DLN 中，我们曾在#emph[深度线性网络]的特殊情形下触及这一区。那里我们看到，即便网络调至临界性，高阶连通关联函数也可能不可控地增长，而且没有理由期望这对非线性激活函数会更有利。此外，正如我们在 @sec:signal_prop_finite_width 中讨论的，所有激活函数选择下这些高阶关联函数的增长都将导致网络实例之间的巨大涨落，意味着系综描述 @eq:finite-width-limit-distribution-reprint-more-terms 对任何#emph[特定]网络都不再可信。总而言之，这暗示深宽比 $r$ 使得需要大样本空间复杂度 $O #scale(x: 120%, y: 120%)[\(] N_(cal(D))^(2 k) #scale(x: 120%, y: 120%)[\)]$(大 $k$)的网络，一般会展现强耦合混沌；我们不指望这类网络能被有效描述或实际训练。

  即便能找到如此大复杂度的可行网络，我们真的需要它吗？作为一个#emph[思想实验模型]，考虑几乎不截断的无效描述，比如 $k tilde.op N_(cal(D))$，它带来指数多个数据依赖耦合 $O #scale(x: 120%, y: 120%)[\(] N_(cal(D))^(N_(cal(D))) #scale(x: 120%, y: 120%)[\)]$。如此指数复杂的描述只有在处理#emph[无结构数据]时才真正合适：例如若我们有一个二值标记 $f \( x \) = { 0 \, 1 }$，每个标记#emph[随机]选取，那么 $N_(cal(D))$ 个不相关数据点的可能函数个数为 $2^(N_(cal(D)))$；每次想把一个新的输入-输出对纳入数据集，我们都必须把描述的复杂度#emph[加倍]。这种无结构数据与机器学习的主要目的之一相悖：识别数据中的模式——即相关性——从而能够学习表征并找到稀疏描述。事实上，由于没有有效方式学习此类无结构数据集——例如参见 \[74, 75\] 的#emph[没有免费午餐定理]——实践中在任何现实机器学习场景里都不可能要求这些无效描述。
] <footnote:epilogue-chaos>

这样，我们的有效理论截断标度 $r$ 支配着忠实描述不同神经网络行为所需的统计量的模型复杂度。#emph[宏观视角]的简洁性仅在小截断 $r$ 时浮现。

有鉴于此，深度学习在过参数化区的实际成功以及简单标度假设的经验准确性其实是在告诉我们：有用的神经网络应当是#emph[稀疏]的——因此偏好越来越大的模型——但又不能太稀疏——以便它们也#emph[深]。于是从宏观视角来看，#strong[近稀疏]模型复杂度或许是深度学习最重要的归纳偏置。

#block[
$lozenge.filled.medium$$lozenge.filled.medium$$lozenge.filled.medium$$lozenge.filled.medium$

]
若要对使"宽的简洁吸引"与"深的复杂需求"平衡至#emph[近稀疏]的深宽比 $r^star.op$ 作#emph[信息论]估计，请翻过此页，阅读附录 @app:mi-stuff 。
