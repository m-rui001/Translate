= 残差学习
<app:residual>
#block[
不是 Doc,不是我，是另一个我！那个在台上弹#emph[Johnny B. Goode] 的我！

Marty McFly \[87\]。

]
在这最后一个附录中，我们将分析带有残差连接的神经网络，通常称为#strong[残差网络]。这些网络最初被引入是为了使越来越深的网络可训练：传统深度网络受困于#emph[梯度爆炸与消失问题]，但即便在使用各种技巧确保前向与后向信号传播的网络中，经验上仍发现过深网络具有比其较浅对应物#emph[更高的训练与测试误差]。

从微观视角看，对拥有更多模型参数的更深模型，泛化误差增加是直观的，但训练误差增加并非如此：额外参数天真地应能#emph[更好]拟合训练数据。至少人们可以期望，额外层原则上能近似恒等映射而不更差。然而上述经验证据表明，优化算法很难把深度网络的隐藏层调成这样的近恒等映射。这称为#strong[退化]，原则上是大规模深度学习模型发展的主要限制因素。

从我们有效理论的宏观视角，我们可以为这一退化问题提供#emph[对偶]解释。作为解释前奏，先回忆：在 @sec:EVGP-WEP，我们没有用任何启发式方法求解梯度爆炸与消失问题，而是用临界性解析求解了其#emph[指数]表现，再用学习率等效原理求解了其#emph[多项式]表现。在 @sec:generalization-at-infinity 我们进一步确认，初始化超参数 $C_b^(\( ell \))$ 与 $C_W^(\( ell \))$、训练超参数 $lambda_b^(\( ell \))$ 与 $lambda_W^(\( ell \))$ 的相关调节导致 MLP 最稳健的泛化性能。

现在，#emph[即便]这些超参数被恰当调节，我们仍会预期过深网络会严重遭受实例间涨落，导致任何#emph[特定]网络的临界性崩溃。此问题最早在 @sec:solution_DLN 针对极深(线性)网络讨论，后在 @sec:signal_prop_finite_width 更一般地讨论，最后在尾声~@epi:overparameterization 的脚注~@footnote:epilogue-chaos。因此，结合我们在 @sec:information-beyond-infinity 对 MLP 深宽比 $r equiv L \/ n$ 的讨论，或许我们可以把训练损失退化问题理解为网络离开最优区、走向混沌区。

请把微观解释重新移到心头，我们可以解释 He #emph[等人]~\[88\] 对退化的一个巧妙解决方案。与其试图寻找更好的学习算法，不如修改深度网络架构，使隐藏层只需学习一个#emph[残差函数]：不用一般的非线性第 $\( ell + 1 \)$ 层

$ z^(\( ell + 1 \)) = mono("L") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \))) thin \, $<eq:zeroth-residual-connection>

我们把该层设计为

$ z^(\( ell + 1 \)) = mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \))) + z^(\( ell \)) thin \, $<eq:first-residual-connection>

使#strong[残差块] $mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \)))$ 是我们希望该层 @eq:zeroth-residual-connection 实现之函数的残差。这种一般残差层的基本结构示于@fig:residual-example 左面板，稍后进一步解释。

#figure([#block[
  #box(image("../images/residual.pdf", width: 100.0%))
  ]],
  caption: [
    #strong[左:] 一个非常一般的#emph[残差网络]中相邻层的两个残差块。这一详细结构描述了每层如何 #emph[(i)] 把加权块与加权预激活相加产生下一层预激活，#emph[(ii)] 复制预激活以跳到下一层，#emph[(iii)] 生成下一层的块。#strong[右:] #emph[残差 MLP] 中相邻层的两个神经元。这一详细结构描述每层如何 #emph[(i)] 把偏置、加权激活与加权预激活相加产生下一层预激活，#emph[(ii)] 复制预激活以跳到下一层，#emph[(iii)] 从预激活生成激活，#emph[(iv)] 把激活乘以下一层权重。
  ]
)
<fig:residual-example>

从微观视角，这些残差连接使学习近恒等映射容易得多。确实，把残差块 $mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \)))$ 设为近零，远比诱导一般非线性函数 $mono("L") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \)))$ 近似恒等容易。特别地，神经网络的常见构件往往在参数设零时消失(参见 @eq:mlp-definition 的#emph[MLP 层块])，且典型初始化分布均值为零(参见 @eq:full-bias-initialization 与 @eq:full-weights-initialization)，因此残差网络使找到 $mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^star.op) approx 0$ 的解相当容易，使隐藏层的加入不一定降低网络性能。

更一般地，我们希望预激活实际扮演两个角色：一是按表征群流#emph[粗粒化]输入信号(@sec:marginalization-group-flow)，二是传播输入信号的一个#emph[未退化]副本。这很可能相当有用，因为它使我们能用更多参数训练更深模型；经验上也确实证明此类更深残差网络在测试集上带来显著性能提升。

本附录目标之一是为残差连接为何使我们能训练过深网络提供对偶宏观解释。上文对退化问题起源的宏观解释——结合极深残差网络的经验成功——暗示残差连接的加入把最优深宽比 $r^star.op$ 从其 MLP 值 @eq:Banks-Zaks 移到更高值。这将扩展有效深网络的范围，从而解释残差连接为何让我们训练更深网络。为检验此假设，我们需要对残差网络展开有效理论分析。

尽管前言很长，本附录将相对简短，只涉及一些简单计算。这些练习有两目的。第一，鉴于#strong[残差连接]（有时称#emph[跳跃连接]或#emph[捷径]）在现代深度学习架构中无处不在，说明计入残差连接时临界初始化超参数如何#emph[移动]实际有用。第二，这将展示我们的有效理论形式如何轻易应用于普通 MLP 以外的神经网络架构。

为此——也为本书收尾——在 @sec:residual-mlp 我们先简要介绍或许最简单的残差网络：带残差连接的#emph[多层感知机]。在 @sec:residual-criticality 研究该模型的无限宽极限，进行临界性分析以理解#emph[残差超参数]如何与临界初始化超参数相互作用。

然后在 @sec:residual-MI 研究有限宽残差 MLP。用上一附录的辅助无监督学习目标，我们将看到残差连接的加入如何把网络#emph[最优深宽比] $r^star.op$ 移到更大值。我们还将得知，对深宽比低于某阈值的网络，按此判据残差连接#emph[总是]有害。总之，这为残差连接如何解决上述退化问题提供新的有效理论宏观视角，并进一步让我们理解信号通过残差块——此处是非线性 MLP 层块——传播与通过恒等块——把信号跳到更深层——传播之间的权衡。

最后，在 @sec:residual-emprical 我们给出一个理论-经验混合配方，把前两节分析应用于残差块 $mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \)))$ 任意复杂的#emph[一般]残差网络。我们希望本法可广泛应用到许多实现残差连接的深度学习架构。#footnote[残差网络最早由 He #emph[等人]~\[88\] 描述。通常提到残差网络为 #emph[ResNet] 时，基础块由卷积层组成(参见 @eq:conv-layer)，再辅以缓解梯度爆炸与消失问题的非常流行启发式 \[89\]。ResNet 原初领域是计算机视觉任务，现已被应用于其他领域；更宽泛地说，#emph[残差连接]是多种现代深度学习架构的组件，包括重要地已彻底变革自然语言处理的基于 transformer 的语言模型~\[14\]。] 此后，你就完成了本书所有残差学习。

== 残差多层感知机
<sec:residual-mlp>
#strong[带残差连接的多层感知机]可由前向方程定义:

$ z_(i \; delta)^(\( ell + 1 \)) = xi^(\( ell + 1 \)) #h(-0.17em) [b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; delta)^(\( ell \))] + gamma^(\( ell + 1 \)) z_(i \; delta)^(\( ell \)) thin . $<eq:ResMLP>

与我们示意性描述 @eq:first-residual-connection 相比，这里我们只取标准 MLP 层作为残差块 $mono("R") #h(-0.17em) (z^(\( ell \)) \; theta^(\( ell + 1 \)))$，并允许#emph[标量]#strong[残差超参数] $xi^(\( ell \))$ 与 $gamma^(\( ell \))$ 控制残差块项相对于恒等项的幅度。这里需取

$ n_ell = n_(ell + 1) equiv n thin $

以便能在激活前把加权偏置激活加回预激活，因此此类残差连接只为网络隐藏层引入。#footnote[更一般地，若要 $n_(ell + 1) eq.not n_ell$，可改用如下迭代方程

$ z_(i \; delta)^(\( ell + 1 \)) = sum_(j = 1)^(n_(ell + 1)) xi_(i j)^(\( ell + 1 \)) [b_j^(\( ell + 1 \)) + sum_(k = 1)^(n_ell) W_(j k)^(\( ell + 1 \)) sigma_(k \; delta)^(\( ell \))] + sum_(j = 1)^(n_ell) gamma_(i j)^(\( ell + 1 \)) z_(j \; delta)^(\( ell \)) thin \, $

其中残差超参数现为矩阵：$xi_(i j)^(\( ell + 1 \))$ 是 $n_(ell + 1)$ 乘 $n_(ell + 1)$ 矩阵，$gamma_(i j)^(\( ell + 1 \))$ 是 $n_(ell + 1)$ 乘 $n_ell$ 矩阵，一般两个矩阵都可逐层变化。] 残差 MLP 相邻层两个神经元的图见@fig:residual-example 右面板；若需回忆 MLP 整体结构，请回看@fig:ff-example。

尽管对称性好看，其中一个残差超参数是冗余的：可证明调节 $xi^(\( ell \))$ 对残差 MLP 系综的作用与重标初始化超参数 $C_b^(\( ell \))$、$C_W^(\( ell \))$ 及训练超参数 $lambda_b^(\( ell \))$、$lambda_W^(\( ell \))$ 相同。因此此后不失一般性设

$ xi^(\( ell \)) = 1 thin \, $

只剩一个(可依赖层的)残差超参数 $gamma^(\( ell \))$。重要地注意，在极限 $gamma^(\( ell \)) arrow.r 0$ 我们恢复无任何残差连接的普通 MLP。此超参数的习惯选择是 $gamma^(\( ell \)) = 1$(参见 @eq:first-residual-connection)，但现在让我们证明它次优，因为它#emph[破坏]临界性。#footnote[特别地，没有额外启发式(如 \[89\])缓解梯度爆炸与消失问题时，此选择有问题。以下分析因而解释了为何没有此类启发式的深 $gamma^(\( ell \)) = 1$ 残差网络总是表现差。]

== 残差无限宽：临界性分析
<sec:residual-criticality>
为理解如何设置残差超参数 $gamma^(\( ell \))$ 并为残差 MLP 保持临界性，让我们推导两点关联函数的递归:

$ bb(E) [z_(i_1 \; delta_1)^(\( ell \)) z_(i_2 \; delta_2)^(\( ell \))] = delta_(i_1 i_2) G_(delta_1 delta_2)^(\( ell \)) thin . $

利用前向方程 @eq:ResMLP，得到

$ G_(delta_1 delta_2)^(\( ell + 1 \)) = C_b + C_W 1 / n sum_(j = 1)^n bb(E) [sigma_(j \; delta_1)^(\( ell \)) sigma_(j \; delta_2)^(\( ell \))] + gamma^2 G_(delta_1 delta_2)^(\( ell \)) thin . $<eq:mean-metric-residual-MLP>

这里，映照我们此前关于临界性的全部讨论(如今多不胜引)，本节通篇设偏置方差 $C_b^(\( ell \))$、重标权重方差 $C_W^(\( ell \))$ 与残差超参数 $gamma^(\( ell \))$ 在各层一致:

$ C_b^(\( ell \)) = C_b thin \, #h(2em) C_W^(\( ell \)) = C_W thin \, #h(2em) gamma^(\( ell \)) = gamma thin . $<eq:everything-is-as-it-always-is-for-each-layer-is-the-same-amen>

与普通 MLP 的度量递归 @eq:mean-metric-any-layer 相比,

$ G_(delta_1 delta_2)^(\( ell + 1 \)) = C_b + C_W 1 / n sum_(j = 1)^n bb(E) [sigma_(j \; delta_1)^(\( ell \)) sigma_(j \; delta_2)^(\( ell \))] thin \, $<eq:mean-metric-any-layer-reprint>

残差 MLP 第 $\( ell + 1 \)$ 层度量被前向方程的(重标)恒等项平移，额外贡献第 $ell$ 层度量作为 @eq:mean-metric-residual-MLP 的(重标)末项。

特别地，残差 MLP 的无限宽极限导出其核的如下递归:

$ K_(delta_1 delta_2)^(\( ell + 1 \)) = C_b + C_W ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( ell \))) + gamma^2 K_(delta_1 delta_2)^(\( ell \)) thin . $<eq:kernel-recursion-res>

然后在 $gamma^(\[ a \])$ 基~@eq:kernel-expand-gamma 中写核，用 $delta$ 展开 @eq:kernel-expand-1 --@eq:kernel-expand-3，可遵循 @sec:bootstrapping 的两输入微扰分析推导分量递归

$ K_00^(\( ell + 1 \)) = C_b + C_W thin g #h(-0.17em) (K_00^(\( ell \))) + gamma^2 K_00^(\( ell \)) thin \, $<K0-Res>

$ delta K_(\[ 1 \])^(\( ell + 1 \)) = chi_parallel #h(-0.17em) (K_00^(\( ell \))) delta K_(\[ 1 \])^(\( ell \)) thin \, $<K1-Res>

$ delta delta K_(\[ 2 \])^(\( ell + 1 \)) = chi_perp #h(-0.17em) (K_00^(\( ell \))) delta delta K_(\[ 2 \])^(\( ell \)) + h #h(-0.17em) (K_00^(\( ell \))) (delta K_(\[ 1 \])^(\( ell \)))^2 thin \, $<K2-Res>

它们由普通表达式 @K0 --@K2 修改而来。#footnote[注意按第一递归 @K0-Res，对单输入 $K_00^(\( ell \)) = K_00^star.op + Delta K_00^(\( ell \))$ 的扰动由#emph[平移]的平行磁化率 @eq:chi-parallel-Res 支配，参见 @eq:single_expand。] 这里，#emph[平行磁化率]

$ chi_parallel \( K \) equiv gamma^2 + frac(C_W, 2 K^2) ⟨sigma \( z \) thin sigma \( z \) (z^2 - K)⟩_K thin \, $<eq:chi-parallel-Res>

与#emph[垂直磁化率]

$ chi_perp \( K \) equiv gamma^2 + C_W ⟨sigma' \( z \) thin sigma' \( z \)⟩_K thin \, $<eq:chi-perp-Res>

各自由先前值 @eq:chi-parallel 与 @eq:chi-perp 平移一个常数 $gamma^2$ 项得到，辅助函数 $g #h(-0.17em) (K)$ 与 $h #h(-0.17em) (K)$(@eq:g-function 与 @eq:h-function)与以前相同:

$ g #h(-0.17em) (K) equiv ⟨sigma \( z \) thin sigma \( z \)⟩_K thin \, $<eq:g-function-appendix-B-reprint>

$ h #h(-0.17em) (K) equiv 1 / 2 frac(d, d K) chi_perp \( K \) thin . $<eq:h-function-appendix-B-reprint>

这一简单分析已应清楚：计入残差连接($gamma eq.not 0$)将平移临界初始化超参数。固定临界性条件

$ chi_parallel #h(-0.17em) (K^star.op) = 1 thin \, #h(2em) chi_perp #h(-0.17em) (K^star.op) = 1 thin \, $

我们可为各普适类求出新的临界初始化：特别地，对尺度不变普适类，临界初始化超参数 @eq:criticality_scale_invariant 修改为

$ C_b = 0 thin \, #h(2em) C_W = C_W \( gamma \) equiv 1 / A_2 (1 - gamma^2) thin \, $<eq:criticality_scale_invariant-Res>

其中 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$，参见 @eq:scale-invariant-one-kink；类似地，对 $K^star.op = 0$ 普适类，临界初始化超参数 @eq:k-star-equals-zero-critical-initialization 修改为

$ C_b = 0 thin \, #h(2em) C_W = C_W \( gamma \) equiv 1 / sigma_1^2 (1 - gamma^2) thin \, $<eq:criticality_scale_invariant-K-star>

其中 $sigma_1 equiv sigma' \( 0 \)$。

在 @sec:MLP_distribution 我们讨论过，#emph[零初始化] $b_i^(\( ell \)) = W_(i j)^(\( ell \)) = 0$ 无法打破隐藏层 $n$ 个神经元之间的置换对称性。结合此推理，我们现在看到对残差超参数的习惯选择 $gamma = 1$，两类临界性条件 @eq:criticality_scale_invariant-Res 与 @eq:criticality_scale_invariant-K-star 均不可满足。更广泛地，每个普适类有一族#emph[单参数]临界重标权重方差：对每个 $0 < gamma^2 < 1$ 有相关临界值 $C_W = C_W \( gamma \)$。因此，为直接缓解梯度爆炸与消失问题，对特定 $0 < gamma^2 < 1$ 与激活函数选择，我们必须按相应 $C_W \( gamma \)$ 选取 $C_W$。

== 残差有限宽：最优深宽比
<sec:residual-MI>
从无限宽分析我们刚看到，残差网络有一族单参数临界解：$C_W \( gamma \)$。按核递归 @eq:kernel-recursion-res，这些解在恒等分支与 MLP 层分支对下一层预激活贡献程度之间权衡。在严格无限宽极限，临界性确保对范围 $0 < gamma^2 < 1$ 内任意选择 $C_W \( gamma \)$ 核都保持，所有涨落被抑制；因此原则上我们在这些临界调节之间完全无差别。

然而，正如现在应熟悉的讨论要点，无限宽极限网络有效深宽比为 $r equiv L \/ n arrow.r 0$。这意味着无限宽分析无法真正触及#strong[退化]问题：为何极深网络比其它方面等价的较浅网络训练误差更高。为比较不同深度的宽网络，我们需考虑不同深宽比 $r > 0$ 的有限宽网络。#footnote[特别地，有限宽下通过 MLP 层块的#emph[表征群流]导致两个竞争有限宽效应：#emph[(i)] 相关因而#emph[增长]的 dNTK 与 ddNTK 导致训练中非平凡表征学习；#emph[(ii)] 相关且#emph[增长]的四点顶角、NTK 方差与 NTK-预激活交叉关联导致系综从实例到实例的涨落。由于残差连接本应通过恒等分支复制未退化输入来缓解第二有害效应，我们自然期望它们将有一个
对这一竞争产生有意义的物理效应。换言之，我们期望不同残差超参数 $gamma$ 与不同深宽比 $r$ 的残差网络会导致非常不同的测试集泛化。]

本节主要分析工具是计算残差 MLP 深层中不重叠表征之间的#emph[初始化时互信息]。按上一附录的辅助无监督学习准则(参见 @sec:information-beyond-infinity 脚注~@footnote:info-max)，此互信息给出估计有限宽网络最优深宽比 $r^star.op$ 的自然方式。既然没有梯度爆炸与消失问题的残差网络解决了退化问题，对我们的残差 MLP 一个自然理论预测是：计入残差连接 $gamma > 0$，再调至临界性 $C_W \( gamma \)$，将共同#emph[把它们的最优深宽比移到更大值]。

为通过公式 @eq:optimal-aspect-ratio-natural-choice 求最优深宽比，我们只需计算残差 MLP 的归一化输出层单输入四点顶角系数 $nu$:

$ frac(V^(\( L \)), n (G^(\( L \)))^2) equiv nu r thin . $<eq:scaling-solution-reprinted-for-MIT-reprint>

注意我们已在 @K0-Res 推导了领头阶单输入度量即核 $K_()^(\( L \)) equiv G_()^({0} \( L \))$ 的递归。为计算四点顶角，先回忆多输入四点顶角把四点连通关联函数 @eq:C4_MLPH 定义为

$  & bb(E) [z_(i_1 \; delta_1)^(\( ell \)) z_(i_2 \; delta_2)^(\( ell \)) z_(i_3 \; delta_3)^(\( ell \)) z_(i_4 \; delta_4)^(\( ell \))] #scale(x: 180%, y: 180%)[\|]_("连通") thin\
= & 1 / n [delta_(i_1 i_2) delta_(i_3 i_4) V_(\( delta_1 delta_2 \) \( delta_3 delta_4 \))^(\( ell \)) + delta_(i_1 i_3) delta_(i_2 i_4) V_(\( delta_1 delta_3 \) \( delta_2 delta_4 \))^(\( ell \)) + delta_(i_1 i_4) delta_(i_2 i_3) V_(\( delta_1 delta_4 \) \( delta_2 delta_3 \))^(\( ell \))] thin . $<eq:C4_MLPRes>

利用前向方程 @eq:ResMLP 并遵循 @sec:deeper-layer-accumulation 分析，我们看到残差 MLP 四点顶角递归与普通 MLP 领头阶递归 @eq:V-recursion-tree 相比，被正比于 $gamma^2$ 与 $gamma^4$ 的两个附加项平移:

$  & V_(\( delta_1 delta_2 \) \( delta_3 delta_4 \))^(\( ell + 1 \)) thin\
= & C_W^2 [⟨sigma_(delta_1) sigma_(delta_2) sigma_(delta_3) sigma_(delta_4)⟩_(K^(\( ell \))) - ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( ell \))) ⟨sigma_(delta_3) sigma_(delta_4)⟩_(K^(\( ell \)))] thin\
 & + C_W^2 / 4 #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(delta_5 \, dots.h \, delta_8 in cal(D)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( delta_5 delta_6 \) \( delta_7 delta_8 \)) ⟨sigma_(delta_1) sigma_(delta_2) (z_(delta_5) z_(delta_6) - K_(delta_5 delta_6))⟩_(K^(\( ell \))) ⟨sigma_(delta_3) sigma_(delta_4) (z_(delta_7) z_(delta_8) - K_(delta_7 delta_8))⟩_(K^(\( ell \))) thin\
 & + C_W gamma^2 #scale(x: 180%, y: 180%)[\[] ⟨sigma_(delta_1) sigma_(delta_2) (z_(delta_3) z_(delta_4) - K_(delta_3 delta_4))⟩_(K^(\( ell \))) + ⟨sigma_(delta_3) sigma_(delta_4) (z_(delta_1) z_(delta_2) - K_(delta_1 delta_2))⟩_(K^(\( ell \))) thin\
 & quad quad quad quad + 1 / 2 sum_(delta_5 \, dots.h \, delta_8 in cal(D)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( delta_5 delta_6 \) \( delta_7 delta_8 \)) ⟨sigma_(delta_1) sigma_(delta_2) (z_(delta_5) z_(delta_6) - K_(delta_5 delta_6))⟩_(K^(\( ell \))) K_(delta_7 delta_3)^(\( ell \)) K_(delta_8 delta_4)^(\( ell \))\
 & quad quad quad quad + 1 / 2 sum_(delta_5 \, dots.h \, delta_8 in cal(D)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( delta_5 delta_6 \) \( delta_7 delta_8 \)) ⟨sigma_(delta_3) sigma_(delta_4) (z_(delta_5) z_(delta_6) - K_(delta_5 delta_6))⟩_(K^(\( ell \))) K_(delta_7 delta_1)^(\( ell \)) K_(delta_8 delta_2)^(\( ell \)) #scale(x: 180%, y: 180%)[\]]\
 & + gamma^4 thin V_(\( delta_1 delta_2 \) \( delta_3 delta_4 \))^(\( ell \)) thin \, $<eq:V-recursion-tree-Res>

解读此式时，请记住四点顶角的上指标是我们对与第 $ell$ 层逆核收缩的简写，参见 @eq:vertex-UUUU-dddd。这里推导正比于 $gamma^2$ 的中间项时，层#emph[内]公式~@eq:general-covariance 可能有用。

现在特化到单输入，得

$ V^(\( ell + 1 \)) = & C_W^2 [⟨sigma^4 \( z \)⟩_(K_()^(\( ell \))) - ⟨sigma^2 \( z \)⟩_(K_()^(\( ell \)))^2] + (chi_parallel^(\( ell \)))^2 V_()^(\( ell \)) + 4 gamma^2 (chi_parallel^(\( ell \)) - gamma^2) (K^(\( ell \)))^2 thin \, $<eq:V-recursion-tree-Res-single>

其中为方便我们像常做的那样简写 $chi_parallel^(\( ell \)) equiv chi_parallel #h(-0.17em) (K^(\( ell \)))$。这里的平行磁化率是 @eq:chi-parallel-Res 中为残差 MLP 定义的带 $gamma^2$ 项的平移版本；此外注意与普通 MLP 单输入递归 @eq:finite-width-reprinted-vertex 相比，增加了依赖 $gamma$ 的末项。在 $chi_parallel^(\( ell \)) = 1$ 的临界性处，此末项将对四点顶角的深渐近行为产生非平凡差异。现在，在临界性处为两个普适类求解此递归，使用惯常初始条件 $V^(\( 1 \)) = 0$(参见 @sec:first-layer-gaussian 的标题)。

==== 尺度不变普适类
<scale-invariant-universality-class-B>
对尺度不变普适类，用 @eq:criticality_scale_invariant-Res 把重标权重方差调至临界性，使 $chi_parallel^(\( ell \)) = 1$。于是单输入核精确固定为 $K^(\( ell \)) = K^star.op$，还需记住 @eq:acctivation-function-gaussian-cov,

$ [⟨sigma^4⟩_(K^star.op) - ⟨sigma^2⟩_(K^star.op)^2] = \( 3 A_4 - A_2^2 \) (K^star.op)^2 thin \, $

其中 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$ 与 $A_4 equiv \( a_(+)^4 + a_(-)^4 \) \/ 2$。把这些代入 @eq:V-recursion-tree-Res-single，递归变为

$ V^(\( ell + 1 \)) = V_()^(\( ell \)) + \( 1 - gamma^2 \) [\( 1 - gamma^2 \) (frac(3 A_4, A_2^2) - 1) + 4 gamma^2] (K^star.op)^2 thin \, $<eq:V-recursion-tree-Res-single-scale-invariant>

其给出形如 @eq:scaling-solution-reprinted-for-MIT-reprint 的简单加性解，其中

$ nu = nu \( gamma \) equiv \( 1 - gamma^2 \) [\( 1 - gamma^2 \) (frac(3 A_4, A_2^2) - 1) + 4 gamma^2] thin . $<eq:gamma-nu-scale-invariant>

作为快速检验，我们看到当 $gamma arrow.r 0$ 时 $nu$ 约化为我们此前普通 MLP 的结果 @eq:scale-invariant-nu。更重要的是，$nu \( gamma \)$ 在允许范围 $0 < gamma^2 < 1$ 严格为正，并随 $gamma$ 增大单调减至 $nu \( 1 \) = 0$。#footnote[要看出这点，需用所有尺度不变激活函数都有 $A_4 gt.eq A_2^2$ 的事实。]

==== $K^star.op = 0$ 普适类
<kstar0-universality-class-B>
对 $K^star.op = 0$ 普适类，用 @eq:criticality_scale_invariant-K-star 把重标权重方差调至临界性。此情形下核的单输入渐近行为被修改。在临界性处求残差 MLP 核递归 @K0-Res 并回忆展开 @eq:g0,

$ g \( K \) = sigma_1^2 [K + a_1 K^2 + O #h(-0.17em) (K^3)] thin \, $

单输入核递归变为

$ K_()^(\( ell + 1 \)) = K_()^(\( ell \)) + a_1 \( 1 - gamma^2 \) (K_()^(\( ell \)))^2 + dots.h thin \, $<K0-Res-K-star>

其深渐近行为为

$ K^(\( ell \)) = & [frac(1, \( - a_1 \) \( 1 - gamma^2 \))] 1 / ell + dots.h thin . $

为求四点顶角递归，我们需要

$ chi_parallel \( K \) = 1 + \( 1 - gamma^2 \) [2 a_1 K + O #h(-0.17em) (K^2)] thin \, $<eq:chi-parallel-agebriac-reprint>

$ [⟨sigma^4⟩_(K^star.op) - ⟨sigma^2⟩_(K^star.op)^2] = sigma_1^4 [2 K^2 + O #h(-0.17em) (K^3)] thin \, $<eq:first-part-of-vertex-algebriac-reprint>

其中第一式按 @eq:chi-parallel-Res 与 @eq:criticality_scale_invariant-K-star 由 @eq:chi-parallel-agebriac 平移而来，第二式则与之前 @eq:first-part-of-vertex-algebriac 相同。代入这些表达式并匹配各项，得

$ nu = nu \( gamma \) equiv 2 / 3 \( 1 - gamma^4 \) thin . $<eq:gamma-nu-k-star>

当 $gamma arrow.r 0$ 时它也约化为此前普通 $K^star.op = 0$ MLP 的结果 @eq:tanh-nu，并在允许范围 $0 < gamma^2 < 1$ 严格为正，随 $gamma$ 增大单调减至 $nu \( 1 \) = 0$。因此 $K^star.op = 0$ 普适类的 $nu \( gamma \)$ 在定性上与尺度不变普适类相当。

==== 最优深宽比的物理
<physics-of-the-optimal-aspect-ratio>
正如在 @sec:information-beyond-infinity 末尾所见，按无监督学习准则最大化 $1 \/ n^3$ 互信息 @eq:MIT-third-order 得出网络最优深宽比的自然估计 @eq:optimal-aspect-ratio-natural-choice。对残差 MLP,这给出

$ r^star.op \( gamma \) equiv (frac(4, 20 + 3 n_L)) frac(1, nu \( gamma \)) thin \, $<eq:Banks-Zaks-almost-reprint>

其中 $nu \( gamma \)$ 对尺度不变普适类由 @eq:gamma-nu-scale-invariant 给出，对 $K^star.op = 0$ 普适类由 @eq:gamma-nu-k-star 给出。因此我们看到，两类中 $nu \( gamma \)$ 的单调减小导致 $r^star.op \( gamma \)$ 随 $gamma$ 增大单调增大：从 $gamma = 0$ 的普通 MLP 开始，残差 MLP 将偏好越来越大的深宽比。于是我们实现了本节开头的理论预测，在有效理论形式中为残差连接能解决退化问题的假设找到了支持。

让我们对这一机制给出进一步解释。在 \[90\] 中，有人提出残差连接在极深网络中的好处是让全局网络架构表现为许多较浅网络的#emph[系综]：在此解释中，每个#emph[特定]"浅网络"通过沿信号从单个残差网络输入到输出的路径得到。所发现的是梯度由跳过网络大部分、只经过一小部分隐藏层残差块的路径主导。这实际上给出看待我们结果 @eq:Banks-Zaks-almost-reprint 的有趣方式：若我们对互信息 @eq:MIT-third-order 的最大化是在权衡深度作为神经关联归纳偏置(@subsec:Hebbian)的有利效应，与因增长涨落(@sec:signal_prop_finite_width)所致深度的有害效应，那么这种系综化将是在保持神经关联同时抑制涨落的自然方式。于是，用残差连接扩展#emph[可训练]网络的深度，至少到一定程度，也应带来更好的测试集性能。

最后注意，我们其实可用另一方式解释 @eq:Banks-Zaks-almost-reprint：不是在固定残差超参数 $gamma$ 下估计最优深宽比 $r^star.op \( gamma \)$，#emph[而是]可把它看作在固定深宽比 $r$ 下估计最优残差超参数 $gamma^star.op \( r \)$。取后一视角，我们学到有趣的东西。一方面，对很浅网络 $r lt.double 1$，准则 @eq:Banks-Zaks-almost-reprint 不可满足，因为 $nu \( gamma \)$ 从其 $gamma = 0$ 处的最大值单调减小。按我们原本对普通 MLP 的准则 @eq:optimal-aspect-ratio-natural-choice，这类网络浅于最优 $r < r^star.op \( gamma = 0 \)$，它们的互信息在#emph[没有]残差连接 $gamma^star.op \( r \) = 0$ 时最大。另一方面，对很深网络 $r > r^star.op \( gamma = 0 \)$，最优残差超参数 $gamma^star.op \( r \)$ 随 $r$ 增长单调渐近到 $1$。#footnote[设 $gamma^star.op$ 时，始终要记住按 @eq:criticality_scale_invariant-Res 或 @eq:criticality_scale_invariant-K-star 同时调整重标权重方差 $C_W \( gamma^star.op \)$ 以保持临界性。在 $r gt.double r^star.op \( gamma = 0 \)$ 极限，最优残差超参数渐近到一，因为 $1 - \[ gamma^star.op \( r \) \]^2 tilde.op 1 \/ r$，而临界初始化变小，因为 $C_W #scale(x: 120%, y: 120%)[\(] gamma = gamma^star.op \( r \) #scale(x: 120%, y: 120%)[\)] tilde.op 1 \/ r$。]
总之，这暗示我们只应对深宽比 $r$ 大于普通 MLP 最优深宽比所设阈值 $r^star.op \( gamma = 0 \)$ 的网络开启残差连接。

顺带一提，若你担心微扰论对大的 $r$ 的有效性，注意真正的物理展开参数由组合

$ frac(V^(\( L \)), n (G^(\( L \)))^2) = nu #scale(x: 180%, y: 180%)[\(] gamma = gamma^star.op \( r \) #scale(x: 180%, y: 180%)[\)] times r thin \, $

给出，即便比值 $r$ 渐近到无穷它仍保持有限。在这个意义上，我们可用 $gamma^star.op \( r \)$ 任意扩展可由有效理论描述的有效深网络范围。

== 残差构件块
<sec:residual-emprical>
在这最后一节，我们解释一种把非常一般的残差网络调至临界性的理论-经验混合方法。此法可实际实现，以调节多层感知机架构之外的残差网络超参数。我们希望此讨论提供一份#emph[蓝图]，说明如何把小网络上少数简单测量扩展至按有效理论进路高效设计大得多的模型。

#emph[一般]残差网络可通过把简单 MLP 层块~@eq:ResMLP 替换为一般非线性#strong[残差块]来定义:

$ b_i^(\( ell + 1 \)) + sum_(j = 1)^n W_(i j)^(\( ell + 1 \)) sigma_(j \; delta)^(\( ell \)) thin arrow.r med mono("R")_i #h(-0.17em) (z_delta^(\( ell \)) \; theta^(\( ell + 1 \))) equiv mono("R")_(i \; delta)^(\( ell + 1 \)) thin . $<eq:generic-residual-block>

这里第 $ell$ 层残差块 $mono("R")_(i \; delta)^(\( ell \))$ 由模型参数 $theta^(\( ell \))$ 塑形，应取 $mono("R")_(i \; delta)^(\( ell \))$ 为其神经指标上的方阵 $n_ell = n_(ell + 1) equiv n$，以便把残差块输出加回预激活。这导致如下前向方程:

$ z_(i \; delta)^(\( ell + 1 \)) = xi^(\( ell + 1 \)) mono("R")_i #h(-0.17em) (z_delta^(\( ell \)) \; theta^(\( ell + 1 \))) + gamma^(\( ell + 1 \)) z_(i \; delta)^(\( ell \)) thin \, $<eq:generic-residual-block-layer>

其中我们恢复了第二残差超参数 $xi^(\( ell \))$，以允许缩放残差块项的整体幅度。迭代方程 @eq:generic-residual-block-layer 足够一般，可示意捕捉许多流行深度学习架构，包括计算机视觉主力架构#emph[残差卷积网络]即#strong[ResNet]，以及多头自注意力语言建模 #strong[transformer]。由 @eq:generic-residual-block-layer 描述的一般残差网络相邻层两个残差块之图示于@fig:residual-example 左面板。

实践中，这些一般架构使用某些启发式与临时方法试图缓解梯度爆炸与消失问题。然而正如我们从 @sec:EVGP-WEP 所知，#emph[临界性]是更有动机的解决方案。在 @sec:residual-criticality 我们看到，对残差 MLP,残差超参数可用来控制网络临界性。现在看如何为我们的一般残差网络 @eq:generic-residual-block-layer 实现某种临界性。

大体上，我们现在需解决两个性质与难度不同的问题:

- 第一，需确保信号能轻易穿过残差块，尤其对某种意义#emph[深]的块；例如若一个块本身由 $L_(mono("R"))$ 个 MLP 层组成即#emph[一个 MLP-$L_(mono("R"))$-层块]，它内部将有梯度爆炸与消失问题。理论家应尽力批判分析此类实际块，但若因某种原因必须把残差块 $mono("R")_(i \; delta)^(\( ell \))$ 当黑箱，则需要一些#emph[工程]：需测量块输出处的两点块-块关联函数

  $ bb(E) [mono("R")_(i_1 \; delta_1)^(\( ell + 1 \)) mono("R")_(i_2 \; delta_2)^(\( ell + 1 \))] thin \, $<eq:block-block-correlator>

  并与输入块的两点关联函数比较

  $ bb(E) [z_(i_1 \; delta_1)^(\( ell \)) z_(i_2 \; delta_2)^(\( ell \))] thin . $<eq:residual-two-point-general-correlator>

  简而言之为具体起见，我们聚焦于其对角分量 $i_1 = i_2 equiv i$ 与 $delta_1 = delta_2 equiv delta$。特别地，对神经指标 $i = 1 \, dots.h \, n$ 和样本指标 $delta in cal(D)$ 取平均，以便比较两个标量

  $ overline(G)_(mono("R") mono("R"))^(\( ell + 1 \)) equiv frac(1, \| cal(D) \| n) sum_(i = 1)^n sum_(delta in cal(D)) bb(E) [mono("R")_(i \; delta)^(\( ell + 1 \)) mono("R")_(i \; delta)^(\( ell + 1 \))] thin \, #h(2em) overline(G)_(z z)^(\( ell \)) equiv frac(1, \| cal(D) \| n) sum_(i = 1)^n sum_(delta in cal(D)) bb(E) [z_(i \; delta)^(\( ell \)) z_(i \; delta)^(\( ell \))] $

  而非两个矩阵 @eq:block-block-correlator 与 @eq:residual-two-point-general-correlator。#footnote[更一般地，还应通过对输入对平均计入非对角分量，以估计 $K_(\[ 2 \])^(\( ell \))$ 的适当类比，参见 @eq:K2-decomposition。随后还应确保此分量递归的类比例如 @K2-Res 被保持。由于这些要点中的讨论稍示意图化，这些细节留给 PyTorch 文档。] 建立这些测量后，需调节块的#emph[初始化超参数]，使这些量幅度相近。例如若块内部由许多迭代层参数化——如我们的 MLP-$L_(mono("R"))$-层块——则需确保幅度差异不坏于关于此深度超参数 $L_(mono("R"))$ 的#emph[多项式]；重要地，要确保在 $overline(G)_(mono("R") mono("R"))^(\( ell + 1 \)) \/ overline(G)_(z z)^(\( ell \))$ 中没有指数增长或衰减。#footnote[对此问题一个合理的启发式解，被 #emph[transformer] 架构采用，可以是#emph[层归一化] \[91\]。但更理想地，不把块当黑箱，而利用块本身结构找临界性条件。] 注意在建立测量时，测量交叉关联函数

  $ overline(G)_(mono("R") z)^(\( ell + 0.5 \)) equiv frac(1, \| cal(D) \| n) sum_(i = 1)^n sum_(delta in cal(D)) bb(E) [mono("R")_(i \; delta)^(\( ell + 1 \)) z_(i \; delta)^(\( ell \))] thin \, $

  也有帮助，下一条需要它。

- 现在，用前向方程 @eq:generic-residual-block-layer，可写出两点关联函数对角分量的递归:

  $ overline(G)_(z z)^(\( ell + 1 \)) = gamma^2 thin overline(G)_(z z)^(\( ell \)) + 2 gamma xi thin overline(G)_(mono("R") z)^(\( ell + 0.5 \)) + xi^2 thin overline(G)_(mono("R") mono("R"))^(\( ell + 1 \)) thin \, $

  其中为清爽表达式省略了残差超参数中的层指标。#footnote[注意与 @sec:residual-criticality 讨论的 MLP 单层块不同，一般不能简单把 $xi$ 通过重标 $C_W$ 消去：例如若有深的 MLP-$L_(mono("R"))$-层块，$L_(mono("R")) gt.double 1$ 由 $mono("ReLU")$ 激活构建，则大概更容易设 $C_W = 2$ 而在末端调节 $xi$。因此一般应把块的初始化超参数视为#emph[先]固定——确保块内部临界性——#emph[然后]对每个 $gamma$ 按 @eq:criticality-residual-general 调节 $xi \( gamma \)$，确保整个网络临界性。] 为保持预激活两点关联函数的此分量，我们令此方程右边等于第 $ell$ 层关联函数。重排后，我们希望

  $ (1 - gamma^2) overline(G)_(z z)^(\( ell \)) = xi^2 thin overline(G)_(mono("R") mono("R"))^(\( ell + 1 \)) + 2 gamma xi thin overline(G)_(mono("R") z)^(\( ell + 0.5 \)) thin . $<eq:criticality-residual-general>

  既然我们假定已测量所有这些量，此方程应给出残差超参数的简单#emph[解析]解。#footnote[据此，方程 @eq:criticality-residual-general 的每个临界解 $(gamma \, xi)$ 将产生具有不同最优深宽比 $r^star.op \( gamma \, xi \)$ 的架构。对特定 $\( gamma \, xi \)$ 的最优深宽比，可用混合进路类比估计：像 @sec:residual-MI 那样作理论分析，并测量适当组合的四点连通关联函数。]

总体而言，这种混合进路实现了我们的一个目标：把实验可测可观测量作为有效理论分析的输入。我们希望类似思维方式将在未来带来设计与调节深度学习模型的强大方法。
