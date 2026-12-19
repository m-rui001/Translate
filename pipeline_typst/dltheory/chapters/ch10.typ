= 核学习
<ch:NTHb>
#block[
我反对把无穷量当作实际实体使用；这在数学中从来不被允许。无穷只是一种说话方式……。

Carl Friedrich Gauss \[61\]。

]
既然我们几乎已经知道关于预激活#emph[和 NTK] 初始化分布的一切可知之事，终于到了用#emph[梯度]学习的时候了！

本章我们将分析无限宽神经网络通过梯度下降优化的训练。当然，无限宽网络其实只是一种说话方式，实践中我们无法真正实例化一个。不过，正如我们从先前有限宽分析所见，当深宽比足够小时，它们仍能提供实际实体有用的#emph[模型]。

因此，这类网络的分析有两个重要原因。第一，这个极限能告诉我们很多关于各种超参数的正确缩放与调校；我们之前已经看到过这一点，因为我们的临界性分析总是从无限宽开始。第二，由于有限宽分析是在 $1 \/ n$ 中的微扰展开，理解无限宽极限是我们理解 @ch:features 和 @ch:eot 中更现实有限宽网络学习的前提。记住这些评论，让我们预览一下对无限宽下基于梯度学习的分析。

正如一个新生物神经网络通过迈出一小步开始旅程，一个新初始化的神经网络也是如此。在 @sec:small-step 中我们将迈出这样一步，观察到无限宽网络的梯度下降训练简单地由冻结 NTK 描述，且网络输出的变化可以一致地截断到全局学习率的线性阶。这种简单性首先让我们观察到网络输出各分量彼此独立移动（@subsec:GD_no_wiring_at_infinity），然后发现隐藏层中缺少表征学习（@subsec:GD_no_RL_at_infinity）。此时你可能会产生一种奇异的既视感，因为我们在 @sec:infinite-posterior 中对通过精确贝叶斯推断学习的无限宽网络发现了完全相同的局限。

一小步之后是一大步。在 @sec:giant-leap 中我们将作一个大的参数更新，并求出#emph[完全训练后]无限宽网络的闭式解。对这些网络，这样的解记住整个训练集；我们将展示无论是一步 Newton 法（@subsec:memorization-at-infinity）还是许多步（随机）梯度下降（@subsec:algorithmic-independence-at-infinity）得到它，也无论所用损失形式如何（@subsec:cross-entropy），这个解都相同。

事实上，在 @subsec:NTKprediction 中我们将看到，一个#emph[特定]完全训练后无限宽网络在未见测试输入上的预测完全由初始网络输出、冻结 NTK 和训练集内容共同固定。为分析这一点，我们评估相关#emph[系综]的统计，识别平均（神经正切）核预测以及该预测在不同实现间的协方差。回忆 @subsec:ForIO 中关于贝叶斯模型拟合近似方法的讨论，我们现在能通过讨论完全训练后无限宽网络分布是一种广义后验分布，来更精确地建立基于梯度学习与最大似然估计之间的联系。

在 @sec:generalization-at-infinity 中，我们将检验这些完全训练后无限宽网络的预测。这里我们引入训练成功的定量度量——#emph[泛化误差]，并把它分解为#emph[偏差]项与#emph[方差]项。前者比较系综在测试输入上的平均预测与测试集的真实函数值，后者度量该预测在我们系综中不同完全训练后网络之间的实例间涨落。

自然地，偏差与方差之间存在权衡，对应我们希望系综包含既灵活#emph[又]自信的网络。通过在 @subsec:robustness-from-infinite-GD 中显式计算测试输入靠近某个训练样本时的泛化误差，我们将看到平衡这种权衡如何给出通过临界性原理调校初始化超参数、并根据学习率等效原理调校训练超参数的处方。

在 @subsec:star-polation 中，我们将把分析扩展到测试输入靠近两个训练样本的情形。这将让我们理解完全训练后网络如何插值和外推，从而对网络输出由激活函数诱导的归纳偏置作一般评论。特别地，我们将看到非线性激活函数如何在两个训练样本周围非线性地插值或外推。

最后，在 @sec:lazy-kernel 中，我们将稍退一步，为无限宽网络的讨论提供更宽广的背景。特别地，我们将引入线性模型——传统机器学习中最简单的模型之一——并解释它与另一组传统算法即核方法的关系。这将让我们看到无限宽 MLP 本质上只是基于随机特征的线性模型，并对偶地让我们把无限宽贝叶斯#emph[核]与冻结神经正切#emph[核]都认同为这种更传统的#emph[核]概念。

在讨论这类核方法的局限之后，你将透彻理解为何需要超越无限宽极限，以便我们的有效理论能充分纳入实际深度学习模型的一些更激动人心的性质。

== 一小步
<sec:small-step>
现在让我们在通往损失最小值的旅程中迈出第一步。我们将先考虑初始化后第一步中预激活如何变化，此时步数 $t = 0$。

回忆任意神经网络可观测量 $cal(O) #h(-0.17em) (z^(\( ell \)))$ 的演化由 NTK 通过更新方程 @eq:obsevable-evolution-layer-ell 支配，对第 $ell$ 层预激活我们有：

$ macron(d) z_(i \; delta)^(\( ell \)) & equiv z_(i \; delta)^(\( ell \)) \( t = 1 \) - z_(i \; delta)^(\( ell \)) \( t = 0 \) thin\
 & = - eta sum_(j = 1)^(n_ell) sum_(tilde(alpha) in cal(A)) frac(d cal(L)_(cal(A)), d z_(j \; tilde(alpha))^(\( ell \))) hat(H)_(i j \; tilde(alpha) delta)^(\( ell \)) + O #h(-0.17em) (eta^2) thin . $<eq:GD-preactivation-reprint>

这里第 $ell$ 层 NTK $hat(H)_(i j \; tilde(alpha) delta)^(\( ell \))$ 和因子 $d cal(L)_(cal(A)) \/ d z_(j \; tilde(alpha))^(\( ell \))$ 都在初始化时求值；从现在起，当量在初始化 $t = 0$ 处求值时，除非为清晰想强调，我们将省略其对步数 $t$ 的显式依赖。往后，我们用前缀 $macron(d)$ 表示一次梯度下降步骤后对量的#emph[更新]。

此外，在写 @eq:GD-preactivation-reprint 时，我们复活了训练集 $tilde(alpha) in cal(A)$ 中输入使用顶部带波浪的 alpha 的样本指标记号；很快我们还将复活测试集 $dot(beta) in cal(B)$ 中输入使用顶部带点的 beta；和之前一样，我们也用无装饰的 delta 表示任一集合中的一般输入：$delta in cal(D) = cal(A) union cal(B)$。因此明确地说，更新 @eq:GD-preactivation-reprint 给出在来自测试集或训练集的样本上求值的第 $ell$ 层预激活在第一次梯度下降训练步骤后的变化。

现在让我们专门到无限宽极限。回忆在此极限下 NTK 自平均，使得对网络参数的#emph[任意]特定实现，NTK 都等于无限宽 NTK 均值，我们一直称之为#emph[冻结 NTK]：$hat(H)_(i j \; tilde(alpha) delta)^(\( ell \)) = delta_(i j) upright(Theta)_(tilde(alpha) delta)^(\( ell \)) + O #h(-0.17em) (1 \/ n)$。考虑到这一点，无限宽下的更新方程简化为

$ macron(d) z_(i \; delta)^(\( ell \)) = - eta sum_(tilde(alpha) in cal(A)) upright(Theta)_(delta tilde(alpha))^(\( ell \)) frac(d cal(L)_(cal(A)), d z_(i \; tilde(alpha))^(\( ell \))) + O #h(-0.17em) (1 / n) thin . $<eq:GD-preactivation-at-infty>

这里更新不混合神经元指标，因为 NTK 的均值在这些指标上对角；而冻结 NTK 中非对角项的存在将表明来自一个训练样本的信息告知另一个样本的更新。重要的是注意，我们特意截断了 @eq:GD-preactivation-reprint 中含有来自全局学习率 $eta$ 级数展开的更高阶更新修正的 $+ thin O #h(-0.17em) (eta^2)$ 部分；在 @ch:features 中我们将显式分析这些 $O #h(-0.17em) (eta^2)$ 项并展示它们被 $1 \/ n$ 压低。因此，在严格无限宽极限下它们恒为零，使线性截断精确。

本节我们来看这种无限宽小步更新对网络输出（$ell = L$，@subsec:GD_no_wiring_at_infinity）以及最终隐藏层预激活（$ell = L - 1$，@subsec:GD_no_RL_at_infinity）意味着什么。#footnote[读完下一节后，应当清楚这里的结果甚至在训练结束时损失的最小值处也成立。我们现在说这一点，是为了预先堵住诸如“如果存在某些步数 $t$ 使量 $eta t \/ n$ 为一阶怎么办？”的潜在异议。] 这些分析将或多或少平行于 @subsec:absence-FF-Bayes 和 @subsec:absence-RL-Bayes，其中我们考虑了通过精确贝叶斯推断更新的无限宽网络的后验分布。

=== 不连线
<subsec:GD_no_wiring_at_infinity>
专门到网络输出 $z_(i \; delta)^(\( L \))$，更新 @eq:GD-preactivation-at-infty 简单地变为

$ macron(d) z_(i \; delta)^(\( L \)) = - eta sum_(tilde(alpha) in cal(A)) upright(Theta)_(delta tilde(alpha))^(\( L \)) epsilon.alt_(i \; tilde(alpha)) thin \, $<eq:GD-output-at-infty>

这里我们回忆在 @eq:grad-loss-def 中定义的现已熟悉的误差因子：

$ epsilon.alt_(i \; tilde(alpha)) equiv frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))^(\( L \))) thin . $<eq:error-factor-reprint>

我们将在 @sec:giant-leap 及以后广泛分析这个对网络输出的更新。这里只指出，对第 $i$ 个特征 $z_(i \; delta)^(\( L \)) \( t = 1 \)$ 的更新只依赖误差因子 $epsilon.alt_(i \; tilde(alpha))$ 的第 $i$ 个分量。这镜像了我们在 @subsec:absence-FF-Bayes 中为无限宽精确贝叶斯推断观察到的网络输出#emph[不连线]现象。

更具体地，对 MSE 损失 @eq:MSE-loss

$ cal(L)_(cal(A)) equiv 1 / 2 sum_(i = 1)^(n_L) sum_(tilde(alpha) in cal(A)) #scale(x: 180%, y: 180%)[\(] z_(i \; tilde(alpha))^(\( L \)) - y_(i \; tilde(alpha)) #scale(x: 180%, y: 180%)[\)]^2 thin \, $<eq:MSE-loss-reprint>

误差因子简单地由真实输出与初始输出之差给出：$epsilon.alt_(i \; tilde(alpha)) = z_(i \; tilde(alpha))^(\( L \)) - y_(i \; tilde(alpha))$。因此我们看到所有输出分量彼此独立移动，这些分量之间的关联没有任何方式被学到。#footnote[作为另一个例子，我们可以取形如 $cal(L)_(cal(A)) = - sum_(j \, tilde(alpha)) p_(j \; tilde(alpha)) log \( q_(j \; tilde(alpha)) \)$ 的交叉熵损失；随意翻到前面看 @eq:loss-cross-entropy。此时我们有一个目标分布 $p_(i \; tilde(alpha))$，想拟合网络输出 $q_(i \; tilde(alpha)) equiv exp \( z_(i \; tilde(alpha))^(\( L \)) \) \/ #scale(x: 120%, y: 120%)[\[] sum_k exp \( z_(k \; tilde(alpha))^(\( L \)) \) #scale(x: 120%, y: 120%)[\]]$ 的#emph[softmax]（参见 @eq:softmax）。注意 $partial q_(j \; tilde(alpha)) \/ partial z_(i \; tilde(alpha))^(\( L \)) = \( delta_(i j) - q_(i \; tilde(alpha)) \) q_(j \; tilde(alpha))$ 后，我们求得误差因子

$ epsilon.alt_(i \; tilde(alpha)) = sum_j frac(partial cal(L)_(cal(A)), partial q_(j \; tilde(alpha))) frac(partial q_(j \; tilde(alpha)), partial z_(i \; tilde(alpha))^(\( L \))) = - sum_j p_(j \; tilde(alpha)) / q_(j \; tilde(alpha)) q_(j \; tilde(alpha)) \( delta_(i j) - q_(i \; tilde(alpha)) \) = - p_(i \; tilde(alpha)) + #scale(x: 120%, y: 120%)[\(] sum_j p_(j \; tilde(alpha)) #scale(x: 120%, y: 120%)[\)] q_(i \; tilde(alpha)) = q_(i \; tilde(alpha)) - p_(i \; tilde(alpha)) thin . $<eq:error-factor-cross-entropy>

因此在这种情况下我们也看到误差因子 $epsilon.alt_(i \; tilde(alpha))$ 只依赖 softmax 分布的第 $i$ 个分量，不会生成输出分量之间的关联。] 此外，由于 @eq:GD-output-at-infty 是描述系综中任意特定网络更新的随机方程，对一步进入训练的无限宽网络的任何特定实现都没有连线。

=== 没有表征学习
<subsec:GD_no_RL_at_infinity>
我们必须多费点力来分析倒数第二层 $z_(i \; delta)^(\( L - 1 \))$ 中预激活的更新。首先，我们可以用#emph[反向]方程 @eq:backward-pass 计算更新方程 @eq:GD-preactivation-at-infty 中损失的导数：

$ frac(d cal(L)_(cal(A)), d z_(j \; tilde(alpha))^(\( L - 1 \))) = sum_(i = 1)^(n_L) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))^(\( L \))) frac(d z_(i \; tilde(alpha))^(\( L \)), d z_(j \; tilde(alpha))^(\( L - 1 \))) = sum_(i = 1)^(n_L) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))^(\( L \))) thin W_(i j)^(\( L \)) sigma_(j \; tilde(alpha))^(' thin \( L - 1 \)) thin . $

把它代入 $ell = L - 1$ 处的更新 @eq:GD-preactivation-at-infty，我们得到一个随机方程，描述任意特定网络最终隐藏层表征的变化：

$ macron(d) z_(j \; delta)^(\( L - 1 \)) = - eta sum_(i = 1)^(n_L) sum_(tilde(alpha) in cal(A)) upright(Theta)_(delta tilde(alpha))^(\( L - 1 \)) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))^(\( L \))) thin W_(i j)^(\( L \)) sigma_(j \; tilde(alpha))^(' thin \( L - 1 \)) thin . $<eq:stochastic-penultimate-update>

为取得进展，我们必须分析这类更新上的分布。

首先，平均更新由

$ bb(E) [macron(d) z_(j \; delta)^(\( L - 1 \))] = - eta sum_(i = 1)^(n_L) sum_(tilde(alpha) in cal(A)) upright(Theta)_(delta tilde(alpha))^(\( L - 1 \)) bb(E) [frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))^(\( L \))) thin W_(i j)^(\( L \)) sigma_(j \; tilde(alpha))^(' thin \( L - 1 \))] thin . $<eq:expected-move-penultimate-infty-intermediate>

给出。这个期望涉及来自第 $L$ 层的误差因子 $partial cal(L)_(cal(A)) \/ partial z_(i \; tilde(alpha))^(\( L \))$ 与来自第 $\( L - 1 \)$ 层的激活导数 $sigma_(j \; tilde(alpha))^(' thin \( L - 1 \))$ 之间的层间关联，再加上一个权重插入 $W_(i j)^(\( L \))$。从先前经验我们知道这类层间期望被 $1 \/ n$ 因子压低，在严格无限宽极限下消失。为格外小心，让我们显式计算这个均值。

为此，回忆层间关联生成函数 @eq:master-weight-insertion 并专门到倒数第二层 $ell = L - 1$。（你大概想翻回去提醒自己。）由于我们之前没有计算过单权重插入情形，让我们在这里算出并记录。对生成函数关于源求导一次 $frac(d, d cal(J)_(i j))$，然后把源设为零，我们得到

$ bb(E) [cal(O) #h(-0.17em) (z^(\( L \))) W_(i j)^(\( L \)) cal(Q) #h(-0.17em) (z^(\( L - 1 \)))] = C_W^(\( L \)) / n_(L - 1) sum_(delta in cal(D)) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(O), partial z_(i \; delta)^(\( L \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( L \))) #h(-0.17em) #h(-0.17em) sigma_(j \; delta)^(\( L - 1 \)) cal(Q) #h(-0.17em) (z^(\( L - 1 \)))] thin . $<eq:one-weight-insertion>

把这个公式应用于上面的更新表达式 @eq:expected-move-penultimate-infty-intermediate，我们得到

$ bb(E) [macron(d) z_(j \; delta)^(\( L - 1 \))] & = - eta thin C_W^(\( L \)) / n_(L - 1) sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 tilde(alpha)_2 in cal(A)) #h(-0.17em) #h(-0.17em) upright(Theta)_(delta tilde(alpha)_1)^(\( L - 1 \)) thin bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^2 cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_1)^(\( L \)) partial z_(i \; tilde(alpha)_2)^(\( L \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) hat(G)^(\( L \))) #h(-0.17em) #h(-0.17em) sigma_(j \; tilde(alpha)_2)^(\( L - 1 \)) sigma_(j \; tilde(alpha)_1)^(' thin \( L - 1 \))] thin\
 & = - eta thin C_W^(\( L \)) / n_(L - 1) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) #h(-0.17em) upright(Theta)_(delta tilde(alpha)_1)^(\( L - 1 \)) sum_(i = 1)^(n_L) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^2 cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_1)^(\( L \)) partial z_(i \; tilde(alpha)_2)^(\( L \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(#h(-0.17em) #h(-0.17em) #h(-0.17em) K^(\( L \))) #h(-0.17em) #h(-0.17em) ⟨sigma'_(tilde(alpha)_1) sigma_(tilde(alpha)_2)⟩_(K^(\( L - 1 \))) #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (1 / n^2) thin \, $<eq:infinite-width-no-rl>

并看到这个表达式显明地被 $1 \/ n$ 压低。因此，在我们的系综上平均，我们发现无限宽极限下倒数第二层没有表征学习。

接下来，考虑更新 @eq:stochastic-penultimate-update 的方差：

$  & bb(E) [macron(d) z_(j_1 \; delta_1)^(\( L - 1 \)) macron(d) z_(j_2 \; delta_2)^(\( L - 1 \))]\
= & eta^2 sum_(i_1 \, i_2 = 1)^(n_L) sum_(tilde(alpha)_1 tilde(alpha)_2 in cal(A)) upright(Theta)_(delta_1 tilde(alpha)_1)^(\( L - 1 \)) upright(Theta)_(delta_2 tilde(alpha)_2)^(\( L - 1 \)) thin bb(E) [frac(partial cal(L)_(cal(A)), partial z_(i_1 \; tilde(alpha)_1)^(\( L \))) frac(partial cal(L)_(cal(A)), partial z_(i_2 \; tilde(alpha)_2)^(\( L \))) thin W_(i_1 j_1)^(\( L \)) W_(i_2 j_2)^(\( L \)) sigma_(j_1 \; tilde(alpha)_1)^(' thin \( L - 1 \)) sigma_(j_2 \; tilde(alpha)_2)^(' thin \( L - 1 \))] thin\
= & delta_(j_1 j_2) thin eta^2 C_W^(\( L \)) / n_(L - 1) sum_(tilde(alpha)_1 tilde(alpha)_2 in cal(A)) upright(Theta)_(delta_1 tilde(alpha)_1)^(\( L - 1 \)) upright(Theta)_(delta_2 tilde(alpha)_2)^(\( L - 1 \)) sum_(i = 1)^(n_L) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial cal(L)_(cal(A)), partial z_(i_1 \; tilde(alpha)_1)^(\( L \))) frac(partial cal(L)_(cal(A)), partial z_(i_2 \; tilde(alpha)_2)^(\( L \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(K^(\( L \))) ⟨sigma'_(tilde(alpha)_1) sigma'_(tilde(alpha)_2)⟩_(K^(\( L - 1 \))) + O #h(-0.17em) (1 / n^2) thin . $<eq:variance-move-penultimate-infty>

最后一步，我们应用带两个权重插入的层间关联公式 @eq:two-weight-insertions-general，然后取领头贡献。#footnote[注意 @eq:two-weight-insertions-general 中第二项是 $O #h(-0.17em) (1 \/ n^2)$ 阶，因而次领头。] 由此我们看到更新的协方差

$ upright("Cov") #h(-0.17em) [macron(d) z_(j_1 \; delta_1)^(\( L - 1 \)) \, thin macron(d) z_(j_2 \; delta_2)^(\( L - 1 \))] & equiv bb(E) [macron(d) z_(j_1 \; delta_1)^(\( L - 1 \)) macron(d) z_(j_2 \; delta_2)^(\( L - 1 \))] - bb(E) [macron(d) z_(j_1 \; delta_1)^(\( L - 1 \))] bb(E) [macron(d) z_(j_2 \; delta_2)^(\( L - 1 \))] = O #h(-0.17em) (1 / n) thin \, $

显明地被 $1 \/ n$ 压低，在严格无限宽极限下消失。由于倒数第二层预激活更新的分布均值和协方差都消失，我们得出结论：学习更新前后的分布相等；这镜像了我们在 @subsec:absence-RL-Bayes 中为精确贝叶斯推断发现的结果：无限宽极限下基于梯度学习没有表征学习。#footnote[如果你愿意，可以检查更新分布的更高阶连通关联函数。不过，正如我们在开始这些计算前所说的，这类层间关联自然被 $1 \/ n$ 因子压低，更高阶连通关联函数也将如此。]

== 一大步
<sec:giant-leap>
#block[
这是［机器］的一小步，AI 的一大步。

Neil AI-Strong

]
上一节我们通过迈出一小步梯度下降，开始理解无限宽网络的训练。当然，我们真正想要的是理解完全训练后网络在损失最小值处的行为。自然，我们可以继续迈出许多许多小步直到网络完全训练，事实上这正是实践中训练网络的典型方式。

话虽如此，在 @subsec:memorization-at-infinity 中我们将先展示，我们实际上可以在#emph[一个]理论梯度下降步中完全训练无限宽网络。也就是说，我们可以直接迈出#emph[一大步]到损失最小值。然后我们将在 @subsec:algorithmic-independence-at-infinity 中解释，由我们一大步找到的理论最小值，与实践中通过许多步梯度下降、甚至使用带递减学习率的#emph[随机梯度下降]所找到的最小值相同。这种等价性使我们的一大步成为强大的理论工具。在 @subsec:cross-entropy 简短旁白交叉熵损失之后，最后在 @subsec:NTKprediction 中我们将看到完全训练后无限宽网络如何在先前未见的样本上作预测，不过对这些测试集预测的详细分析将推迟到下一节。

=== Newton 法
<subsec:memorization-at-infinity>
我们的第一个目标是找到单步，使网络输出等于真实输出：

$ z_(i \; tilde(alpha))^(\( L \)) \( t = 1 \) = y_(i \; tilde(alpha)) thin \, $<eq:fully-trained-condition>

对所有训练集 $tilde(alpha) in cal(A)$ 中的样本 $x_(tilde(alpha))$ 成立。这个条件将是我们#emph[完全训练]的定义；容易看出，对描述过的任何损失函数，这样的条件都会最小化训练损失。回忆网络输出的梯度下降更新 @eq:GD-output-at-infty 并整理各项，我们看到为使网络完全训练，我们的一大步更新必须满足

$ z_(i \; tilde(alpha)_1)^(\( L \)) - y_(i \; tilde(alpha)_1) = eta sum_(tilde(alpha)_2 in cal(A)) tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_2)^(\( L \))) thin $<eq:what-we-want-rearranged>

提醒一下，我们的约定是不带显式步长自变量的量在初始化点 $t = 0$ 处求值；特别地，约束 @eq:what-we-want-rearranged 只用在初始化时的量写出。此外注意 $tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 上的波浪号强调它是完整冻结 NTK 矩阵 $upright(Theta)_(delta_1 delta_2)^(\( L \))$ 在训练集 $cal(A)$ #emph[仅有的]输入对 $\( x_(tilde(alpha)_1) \, x_(tilde(alpha)_2) \)$ 上求值的 $N_(cal(A)) times N_(cal(A))$ 维子矩阵。正如之前在 @ch:bayesian-inference 中那样，这一强调很快会证明有用。

我们如何满足一大步条件 @eq:what-we-want-rearranged？由于左边恰好是 #emph[MSE 损失] @eq:MSE-loss-reprint 的误差因子，让我们先专门到 MSE 损失。把 @eq:MSE-loss-reprint 代入 $cal(L)_(cal(A))$，我们得到一个具体要求解的方程：

$ z_(i \; tilde(alpha)_1)^(\( L \)) - y_(i \; tilde(alpha)_1) = sum_(tilde(alpha)_2 in cal(A)) eta tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin . $<eq:newton-minimum-implicit>

然而，对一般神经网络，冻结 NTK $upright(Theta)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 会有非零非对角分量混合不同样本指标。遗憾的是这意味着，仅通过调节单一全局学习率 $eta$ 不可能满足条件 @eq:newton-minimum-implicit。

换句话说，问题在于我们的全局学习率 $eta$ 是一个#emph[标量]，但这里需要它成为#emph[张量]，才能撤销冻结 NTK 对样本指标的混合。为使之可行，我们需要进一步推广梯度下降。在梯度下降算法的第一次扩展 @eq:gd-update-lambda 中——在#emph[张量梯度下降]标题下讨论——我们在参数空间上引入了#emph[学习率张量]

$ eta arrow.r eta lambda_(mu nu) thin \, $<eq:generalization-original>

它让我们调节每个模型参数分别如何贡献到其他参数的梯度下降更新，并让我们在参数空间不同方向上迈出不等大小的步。拥有这种学习率张量的后果被整合进 NTK 定义，然后指导了我们在 @ch:training——@ch:eft-ntk 中的分析。#footnote[最重要的是，这让我们能为偏置和权重分别缩放有效学习率；我们在 @sec:NTH-recursions 中、然后在 @sec:EVGP-WEP 中看到，这对确保两组参数都被恰当训练至关重要。另外请记住，即使一般地写作 $lambda_(mu nu)$，我们的学习率张量也受限制，不混合不同层的参数。]

现在，我们需要把这种推广进一步扩展到样本指标：

$ eta lambda_(mu nu) arrow.r eta lambda_(mu nu) kappa^(tilde(alpha)_1 tilde(alpha)_2) thin \, $<eq:generalization-of-generalization>

这里引入了一个新对称矩阵 $kappa^(tilde(alpha)_1 tilde(alpha)_2)$，我们称之为#strong[Newton 张量]。这使我们也能在样本空间中迈出各向异性的步。具体地，我们把参数更新方程 @eq:gd-update-lambda 扩展为

$ macron(d) theta_mu equiv theta_mu \( t = 1 \) - theta_mu \( t = 0 \) & = - sum_(nu \, tilde(alpha)_1 \, tilde(alpha)_2 \, i) eta lambda_(mu nu) kappa^(tilde(alpha)_1 tilde(alpha)_2) frac(d z_(i \; tilde(alpha)_1)^(\( L \)), d theta_nu) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_2)^(\( L \))) thin \, $<eq:second-order-update>

我们称之为#strong[二阶更新]。#footnote[这个更新的名字来自这样一个事实：类似更新被用来定义纳入损失二阶导数信息的优化算法。这类算法一般称为#emph[二阶方法]。我们很快将展示这个新算法同样好地（实际上更好）最小化损失。] 把这个二阶更新代入我们对网络输出的展开，我们得到

$ z_(i \; delta_1)^(\( L \)) \( t = 1 \) & = z_(i \; delta_1)^(\( L \)) + sum_mu frac(d z_(i \; delta_1)^(\( L \)), d theta_mu) macron(d) theta_mu + O #h(-0.17em) (1 / n) thin\
 & = z_(i \; delta_1)^(\( L \)) - eta sum_(tilde(alpha)_2 \, tilde(alpha)_3 in cal(A)) upright(Theta)_(delta_1 tilde(alpha)_2)^(\( L \)) kappa^(tilde(alpha)_2 tilde(alpha)_3) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_3)^(\( L \))) + O #h(-0.17em) (1 / n) thin . $<eq:expansion-outputs>

把这个更新代入完全训练条件 @eq:fully-trained-condition 并仍使用 MSE 损失，我们得到一个可满足的新约束：

$ z_(i \; tilde(alpha)_1)^(\( L \)) - y_(i \; tilde(alpha)_1) = sum_(tilde(alpha)_2 \, tilde(alpha)_3 in cal(A)) (eta tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) kappa^(tilde(alpha)_2 tilde(alpha)_3)) (z_(i \; tilde(alpha)_3)^(\( L \)) - y_(i \; tilde(alpha)_3)) thin . $<eq:newton-minimum-implicit-satisfiable>

我们马上会满足这个约束。

对这个新二阶更新，另一种视角是：与其修改优化算法，我们可以通过采用不同损失来得到同一个约束 @eq:newton-minimum-implicit-satisfiable。考虑#emph[广义] MSE 损失

$ cal(L)_(cal(A) \, thin kappa) \( theta \) = 1 / 2 sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) kappa^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_1)^(\( L \)) - y_(i \; tilde(alpha)_1)) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin \, $<eq:loss-MSE-gen>

其中 Newton 张量 $kappa^(tilde(alpha)_1 tilde(alpha)_2)$ 充当样本空间上的#emph[度规]。#footnote[类似地，我们可以采取这样的视角：学习率张量 $lambda_(mu nu)$ 充当#emph[参数空间]上的度规。

另注意在这种解释下，标准 MSE 损失只是取欧几里得度规 $kappa^(tilde(alpha)_1 tilde(alpha)_2) arrow.r delta^(tilde(alpha)_1 tilde(alpha)_2)$ 的广义 MSE 损失。某种意义上，如果你熟悉广义相对论，这样写更讨喜；把 Newton 张量写成样本指标#emph[升高]的形式，允许我们采用只在样本指标成升降配对出现时才求和的规则。类似地，注意二阶更新 @eq:second-order-update 中 Newton 张量的插入也遵循这一模式。] 对这个损失，关于网络输出的导数——即误差因子——现在由

$ frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha)_2)^(\( L \))) = sum_(tilde(alpha)_3 in cal(A)) kappa^(tilde(alpha)_2 tilde(alpha)_3) (z_(i \; tilde(alpha)_3)^(\( L \)) - y_(i \; tilde(alpha)_3)) thin . $

给出。把这个误差因子代入我们的完全训练条件 @eq:what-we-want-rearranged，我们得到与之前用二阶更新 @eq:second-order-update 配标准 MSE 损失相同的约束 @eq:newton-minimum-implicit-satisfiable，只是这里用标准梯度下降更新配广义 MSE 损失 @eq:loss-MSE-gen。两种视角都是思考我们理论优化的有效方式；正如我们将在 @subsec:algorithmic-independence-at-infinity 中更一般地解释的，这些算法和损失选择中的任何一种都会导致相同的完全训练后网络。

现在，让我们求一大步约束 @eq:newton-minimum-implicit-satisfiable 的解。通过检查，如果我们能把第一个括号中的项设为单位矩阵，它就可满足：

$ sum_(tilde(alpha)_2 in cal(A)) eta tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) kappa^(tilde(alpha)_2 tilde(alpha)_3) = delta_(tilde(alpha)_1)^(med tilde(alpha)_3) thin \, $

我们可以通过把全局学习率与 Newton 张量的乘积设为

$ eta kappa^(tilde(alpha)_1 tilde(alpha)_2) = tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) thin . $<eq:newtons-method-update>

来保证。这里右边对象是 $N_(cal(A)) times N_(cal(A))$ 维子矩阵 $tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 的#emph[逆]；提醒一下，该子矩阵仅在训练集 $cal(A)$ 的输入对 $\( x_(tilde(alpha)_1) \, x_(tilde(alpha)_2) \)$ 上求值，并通过方程

$ sum_(tilde(alpha)_2 in cal(A)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) thin tilde(upright(Theta))_(tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin . $<eq:training-set-ntk-inverse>

定义。类似我们在 @sec:infinite-posterior 中对无限宽贝叶斯推断的工作，给这些子矩阵加波浪号有助于清楚区分它们与也涉及#emph[测试集] $cal(B)$ 的子矩阵。此外，如同之前对核及其逆那样，我们将总是用样本指标#emph[升高]的对象来表示 NTK 逆。

采用特定选择 @eq:newtons-method-update 的算法称为#strong[Newton 法]（这因果地解释了我们为什么把 $kappa^(tilde(alpha)_1 tilde(alpha)_2)$ 称为#emph[Newton 张量]）。#footnote[#emph[Newton 法]是一种寻找函数零点的数值方法。为简化呈现，取单变量函数 $g \( x \)$，假设我们想求方程 $g #h(-0.17em) (x_star.op) = 0$ 的解；注意这等价于求函数 $L \( x \)$（导数为 $g \( x \)$，即 $L' \( x \) = g \( x \)$）的极值。Newton 法指示我们从某个猜测 $x_0$ 开始，然后迭代

$ x_(t + 1) = x_t - frac(g #h(-0.17em) (x_t), g' #h(-0.17em) (x_t)) = x_t - frac(L' #h(-0.17em) (x_t), L'' #h(-0.17em) (x_t)) thin . $<eq:Newtons-method>

这个算法基于作线性近似 $g' \( x_t \) approx \[ g \( x_(t + 1) \) - g \( x_t \) \] \/ \( x_(t + 1) - x_t \)$ 然后求解 $g \( x_(t + 1) \) = 0$。一般而言，需要迭代 @eq:Newtons-method 若干步才能得到好的近似解 $x_star.op$。然而当函数如 $g \( x \) = a \( x - x_star.op \)$ 是线性时，对任意起点 $x_0$ 我们得到

$ x_1 = x_0 - frac(a \( x_0 - x_star.op \), a) = x_star.op thin \, $

因此 Newton 法能一步落在解上，正如我们的一大步 @eq:parameters-update-reprint-generalized 所做。

@eq:Newtons-method 右边提供另一种视角：Newton 法是以“损失”$L \( x \)$ 和设为 $eta_t = 1 \/ L'' \( x_t \)$ 的学习率作梯度下降。为看出为什么这是学习率的好选择，让我们选一般学习率 $x_(t + 1) = x_t - eta_t L' \( x_t \)$，把更新后的损失 $L \( x_(t + 1) \)$ 按 $eta_t$ 作二阶泰勒展开：

$ L #h(-0.17em) (x_(t + 1)) = L #h(-0.17em) (x_t) - eta_t L' #h(-0.17em) (x_t)^2 + eta_t^2 / 2 L' #h(-0.17em) (x_t)^2 L'' #h(-0.17em) (x_t) + O #h(-0.17em) (eta_t^3) thin . $

优化学习率，我们看到右边截断表达式在 $eta_t = 1 \/ L'' \( x_t \)$ 时最小。特别地，对二次函数 $L \( x \) = a \( x - x_star.op \)^2 \/ 2$ 这个截断精确，Newton 法再次一步达到最小值。这也清楚说明为什么基于 Newton 法的优化算法属于#emph[二阶方法]：每次迭代使用函数的二阶信息——二阶导数 $L'' \( x \)$——来设置局部最优学习率。我们在 @eq:parameters-update-reprint-generalized 和 @eq:network-step-general 中表达的一大步，正是在参数优化和函数逼近两方面成功地做到了这一点！] <footnote:newtons-method> 有了它，我们可以直接写出一步完全训练网络的解：

$ theta_mu^star.op & = theta_mu \( t = 0 \) - sum_(nu \, tilde(alpha)_1 \, tilde(alpha)_2 \, i) lambda_(mu nu) frac(d z_(i \; tilde(alpha)_1)^(\( L \)), d theta_nu) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin . $<eq:parameters-update-reprint-generalized>

特别地，这正是通过把损失梯度设为零并求解最优参数（如 @eq:gradient-vanishing-mind）会得到的结果。正如我们在那里解释的，这种对优化问题的直接显式解只在特殊情形下可用，而结果证明无限宽正是这种特殊情形。#footnote[稍后我们将在 @sec:another-leap 展示有限宽下也存在微扰解。]

把 Newton 法更新代入网络输出展开 @eq:expansion-outputs，然后我们得到一般输入 $delta in cal(D)$ 的完全训练后网络输出：

$ z_(i \; delta)^(\( L \)) \( t = 1 \) = z_(i \; delta)^(\( L \)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin . $<eq:network-step-general>

特别地，对训练集 $cal(A)$ 中的样本，网络输出等于真实输出 $z_(i \; tilde(alpha))^(\( L \)) \( t = 1 \) = y_(i \; tilde(alpha))$，满足我们完全训练网络的条件 @eq:fully-trained-condition。换句话说，我们的网络完美地记住了整个训练集。#footnote[由于无限宽网络有无穷多个参数，在这个极限下网络能记住有限训练集并不令人惊讶。] 因此，这个解 @eq:parameters-update-reprint-generalized 也最小化任何通过把网络输出设为真实输出 $z^(\( L \)) \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 而最小化的损失 $cal(L)_(cal(A)) \( theta \)$：

$ theta_(upright("Newton"))^star.op = "arg min"_theta thin cal(L)_(cal(A)) \( theta \) thin . $<eq:loss-minimization-by-Newton>

这意味着无论我们使用标准 MSE 损失 @eq:MSE-loss-reprint 还是广义 MSE 损失 @eq:loss-MSE-gen（或完全不同的损失，只要它在 $z^(\( L \)) \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 处有最小值），我们的解 @eq:network-step-general 都将忠实描述最小值。#footnote[注意解 @eq:parameters-update-reprint-generalized 依赖初始化时网络输出 $z_(i \; delta)^(\( L \))$，而后者最终依赖参数初始化 $theta_("初始") = theta \( t = 0 \)$。对不同初始化，我们将达到不同的解 @eq:parameters-update-reprint-generalized，每个都最小化给定该特定初始化 $theta_("初始")$ 下的损失。我们将在 @subsec:NTKprediction 中更多讨论这一点。]

=== 算法无关性
<subsec:algorithmic-independence-at-infinity>
现在讨论无限宽极限的一个相关——且到现在已被充分预期的——性质：给定特定初始化 $z_(i \; delta)^(\( L \)) \( t = 0 \)$ 和冻结 NTK $upright(Theta)_(delta tilde(alpha)_1)^(\( L \))$，无论我们通过一大步到达还是通过许多小步序列到达，我们总会达到完全相同的极小值 @eq:network-step-general。也就是说，在无限宽下我们有#strong[算法无关性]。

假设我们已朝最小值走了 $T - 1$ 步，使用全局学习率 $eta \( t \)$、Newton 张量 $kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \)$ 和损失 $cal(L)_(cal(A)) \( t \)$，其中这些量一般依赖步数 $t$。不同的 $eta \( t \)$、$kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \)$ 和 $cal(L)_(cal(A)) \( t \)$ 选择将导致不同优化算法；这个类包括 Newton 法、梯度下降和随机梯度下降（SGD）。#footnote[要看出这如何包括 SGD @eq:sgd-update，注意我们可以选择把损失限制为每一步 $t$ 对不同#emph[批次] $cal(S)_t subset cal(A)$ 的求和，即 $cal(L)_(cal(A)) \( t \) = cal(L)_(cal(S)_t)$；或者等价地，我们可以选择 Newton 张量 $kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \)$ 投影到子集 $cal(S)_t$ 上。] 迭代更新 @eq:expansion-outputs，网络输出累积变化为

$ z_(i \; delta)^(\( L \)) \( T - 1 \) = z_(i \; delta)^(\( L \)) \( t = 0 \) - sum_(t = 0)^(T - 2) sum_(tilde(alpha)_1 \, tilde(alpha)_2) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) thin eta \( t \) thin kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \) thin epsilon.alt_(i \; tilde(alpha)_2) \( t \) thin \, $<eq:general-gd-steps>

其中 $epsilon.alt_(i \; tilde(alpha)_2) \( t \) equiv partial cal(L)_(cal(A)) \( t \) \/ partial z_(i \; tilde(alpha)_2)^(\( L \))$ 是关于第 $t$ 步网络输出 $z_(i \; tilde(alpha))^(\( L \)) \( t \)$ 求值的训练损失 $cal(L)_(cal(A)) \( t \)$ 的误差因子。

然后假设在下一步 $t = T$ 我们到达真实最小值。我们可以通过从 $z_(i \; delta)^(\( L \)) \( T - 1 \)$ 取一个 Newton 步来保证这一点，使得

$ z_(i \; delta)^(\( L \)) \( T \) = z_(i \; delta)^(\( L \)) \( T - 1 \) - sum_(tilde(alpha)_1 \, tilde(alpha)_2) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) [z_(i \; tilde(alpha)_2)^(\( L \)) \( T - 1 \) - y_(i \; tilde(alpha)_2)] thin \, $<eq:newton-at-last-intermediate>

这里我们设 $eta \( T - 1 \) thin kappa^(tilde(alpha)_1 tilde(alpha)_2) \( T - 1 \) = tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2)$，并在 $t = T - 1$ 处选择标准 MSE 损失，$epsilon.alt_(i \; tilde(alpha)_2) \( T - 1 \) = z_(i \; tilde(alpha)_2)^(\( L \)) \( T - 1 \) - y_(i \; tilde(alpha)_2)$。#footnote[注意如果我们已经在第 $T - 1$ 步达到最小值，那么 @eq:newton-at-last-intermediate 中最后这个 Newton 步对网络输出将不产生变化：$z_(i \; delta)^(\( L \)) \( T \) = z_(i \; delta)^(\( L \)) \( T - 1 \)$。因此我们的论证也适用于已经用 $T - 1$ 个其他步达到最小值的任何算法，我们不必在实践中真的应用 Newton 步。我们将在下下个脚注再次处理这一点。] 代入前 $T - 1$ 步后网络输出的表达式 @eq:general-gd-steps，我们看到

$ z_(i \; delta)^(\( L \)) \( T \) = & z_(i \; delta)^(\( L \)) \( t = 0 \) - sum_(t = 0)^(T - 2) sum_(tilde(alpha)_1 \, tilde(alpha)_2) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) thin eta \( t \) thin kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \) thin epsilon.alt_(i \; tilde(alpha)_2) \( t \) thin\
 & - sum_(tilde(alpha)_1 \, tilde(alpha)_2) #h(-0.17em) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) {[z_(i \; tilde(alpha)_2)^(\( L \)) \( t = 0 \) #h(-0.17em) - #h(-0.17em) #h(-0.17em) sum_(t = 0)^(T - 2) sum_(tilde(alpha)_3 \, tilde(alpha)_4) #h(-0.17em) tilde(upright(Theta))_(tilde(alpha)_2 tilde(alpha)_3)^(\( L \)) thin eta \( t \) thin kappa^(tilde(alpha)_3 tilde(alpha)_4) \( t \) thin epsilon.alt_(i \; tilde(alpha)_4) \( t \)] #h(-0.17em) - #h(-0.17em) y_(i \; tilde(alpha)_2) #h(-0.17em)} thin\
= & z_(i \; delta)^(\( L \)) \( t = 0 \) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) [z_(i \; tilde(alpha)_2)^(\( L \)) \( t = 0 \) - y_(i \; tilde(alpha)_2)] thin \, $<eq:newton-at-last>

其中从第二行到第三行利用了 NTK 子矩阵逆的定义方程 @eq:training-set-ntk-inverse，从而实现相消。这个结果表明，前 $#scale(x: 120%, y: 120%)[{] eta \( t \) \, kappa^(tilde(alpha)_1 tilde(alpha)_2) \( t \) \, cal(L)_(cal(A)) \( t \) #scale(x: 120%, y: 120%)[}]_(t = 0 \, dots.h \, T - 2)$ 步中训练算法的所有细节都被抹去了：这里 @eq:newton-at-last 中最后一步 $t = T$ 后的网络输出 $z_(i \; delta)^(\( L \)) \( T \)$ 与一大步 @eq:network-step-general 后达到的网络输出完全相同。#footnote[在 @subsec:real-GD-at-finite-width 中，我们将显式分析另一个优化算法——许多许多步普通梯度下降 @eq:gd-update-lambda——的动力学，并计算其相应完全训练后解。如算法无关性 @eq:newton-at-last 所预期的，在无限宽极限下这个解与通过不同训练算法得到的其他解完全一致。]

因此，在无限宽极限下，完全训练后解由以下确定：#emph[（i）] 冻结 NTK $upright(Theta)_(delta tilde(alpha))^(\( L \))$，其细节依赖学习率张量 $lambda_(mu nu)$ 中的#emph[训练超参数]；#emph[（ii）] 初始网络输出 $z_(i \; delta)^(\( L \)) \( t = 0 \)$，其分布依赖#emph[初始化超参数]；以及 #emph[（iii）] 训练集 $cal(A)$ 的真实输出 $y_(i \; tilde(alpha))$。我们用了哪种损失函数（例如 MSE 或交叉熵）、走了多少步到达最小值、或者用梯度下降还是 SGD，都无关紧要。#footnote[一些没进正文的额外评论：

- Newton 法往往难以直接实现，因为我们必须计算在整个训练集上求值的冻结 NTK 子矩阵的逆 $tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2)$，类似我们在 @subsec:absence-FF-Bayes 中为贝叶斯推断反演核。与精确贝叶斯推断中我们考虑学习算法的可行性不同，这里的要点是 Newton 法是一个理论工具，让我们描述完全训练后极宽网络，即使该网络事实上是用许多步（随机）梯度下降非常实际地训练出来的。

- 理论家常常取非常小步长的极限，并用常微分方程（ODE）近似优化动力学。这样的近似有时有误导性，这里我们看到它完全不必要。

- 为使 SGD 真正收敛到最小值，你需要在训练过程中降低学习率，否则网络会在最小值附近涨落但永不真正到达它。直观上，这是因为每一步的优化问题并不包括整个训练集。

- 好奇的读者可能想知道，如果无法按 Newton 法走最后一步（例如因为反演冻结 NTK 子矩阵不切实际）会怎样。事实上，如果你已经在 $t = T - 1$ 接近最小值，即如果本质上已到训练结束，那么精确落到最小值所需的最后一步将极其小，而解 @eq:newton-at-last 是取这最后一理论跳跃之前网络的很好近似。] 换句话说，#emph[算法无关性]意味着这些超参数和训练集唯一确定无限宽极限下完全训练后网络的统计；Newton 法只是直接跳到解的一个漂亮理论技巧。这样，我们可以用一大步解 @eq:network-step-general 研究所有这些不同优化算法的结果，这就是我们在简短旁白交叉熵损失之后要做的事。

=== #emph[旁白]：交叉熵损失
<subsec:cross-entropy>
让我们简短旁白一下，把#emph[交叉熵损失]从脚注带入正文。一般而言，对某个数据集 $cal(D)$，交叉熵损失定义为

$ cal(L)_(cal(D)) = - sum_(delta in cal(D)) sum_(i = 1)^(n_("输出")) p #h(-0.17em) (i \| x_delta) log #h(-0.17em) [q #h(-0.17em) (i \| x_delta)] thin \, $<eq:loss-cross-entropy>

其中 $p #h(-0.17em) (i \| x_delta)$ 是真实输出分量 $i$ 上的离散分布

$ p #h(-0.17em) (i \| x_delta) equiv frac(exp #h(-0.17em) [y_(i \; delta)], sum_(j = 1)^(n_("输出")) exp #h(-0.17em) [y_(j \; delta)]) thin \, $<eq:softmax-target>

而 $q #h(-0.17em) (i \| x_delta)$ 类似地是网络输出分量 $i$ 上的离散分布

$ q #h(-0.17em) (i \| x_delta) equiv frac(exp #h(-0.17em) [z_(i \; delta)^(\( L \)) \( t \)], sum_(j = 1)^(n_("输出")) exp #h(-0.17em) [z_(i \; delta)^(\( L \)) \( t \)]) thin . $<eq:softmax-output>

正如我们在 @subsec:ForIO 中贝叶斯模型拟合语境下讨论分类假说时提到的，用于 @eq:softmax-target 和 @eq:softmax-output 的离散分布有时称为#emph[softmax] @eq:softmax。交叉熵损失 @eq:loss-cross-entropy 是衡量 @eq:softmax-target 和 @eq:softmax-output 这类离散分布接近程度的自然度量。#footnote[衡量分布接近程度的恰当度量其实是#emph[Kullback–Leibler（KL）散度] @eq:KL-divergence-def，我们将在附录 @app:mi-stuff 中详细描述。不过 KL 散度 $K L [p thin \| \| thin q]$ 与交叉熵损失 @eq:loss-cross-entropy 只相差一个与 $z^(\( L \))$ 无关的常数——确切说是熵 $cal(S) #h(-0.17em) [p #h(-0.17em) (i \| x_delta)] = - sum_(delta in cal(D)) sum_(i = 1)^(n_("输出")) p #h(-0.17em) (i \| x_delta) log #h(-0.17em) [p #h(-0.17em) (i \| x_delta)]$——因此在任何基于梯度学习算法下使用哪一个完全相同。另注意两种损失在 $p$ 与 $q$ 之间都缺乏交换对称性。@eq:loss-cross-entropy 中的选择是有目的的，反映了未训练模型与观测所来自的真实分布处于不同地位，类似贝叶斯推断中先验与后验之间的不对称。] <footnote:KL>

特别地，交叉熵损失是#emph[分类]的适当选择，当我们想把输入 $x$ 分入 $n_("输出")$ 个不同类或类别之一时。相应地，softmax 分布 @eq:softmax-output 把具有 $n_("输出")$ 个实分量的模型输出向量变换成离散概率分布。相反，MSE 损失是#emph[回归]的适当选择，当我们要学习的函数是实数向量时。#footnote[我们可以把每种损失看作源自不同贝叶斯假说，参见我们在 @subsec:ForIO 中贝叶斯模型拟合语境下对不确定假说与 MSE 损失 @eq:noisy-conditional-Bayes、以及分类假说与 softmax 分布 @eq:softmax 的讨论。] 重要的是，当初始化超参数调到临界，且训练超参数按学习率等效原理选取时，#emph[两种损失在训练中都会完全表现良好]。

使用交叉熵损失时，通常训练集的真实输出以 softmax 值 $p #h(-0.17em) (i \| x_(tilde(alpha)))$ 给出，而不是以连续向量 $y_(i \; tilde(alpha))$ 给出。更通常地，值 $p #h(-0.17em) (i \| x_(tilde(alpha)))$ 以#emph[绝对确定]指定某个特定#emph[标签] $i = i_(tilde(alpha))^star.op$，即 $p #h(-0.17em) (i_(tilde(alpha))^star.op \| x_(tilde(alpha))) = 1$，而其余分量消失，$i eq.not i_(tilde(alpha))^star.op$ 时 $p #h(-0.17em) (i \| x_(tilde(alpha))) = 0$；这称为#emph[硬标签]或#strong[独热编码]，把网络输出 $y_(i_(tilde(alpha))^star.op \; tilde(alpha))$ 的真实值放在无穷。此时，任何有限训练量实际上都到不了最小值；实践中当你接近这样的最小值时，网络的泛化会越来越差。为补救这一点，使用训练算法的#strong[早停]作为正则化技术，以有效得到有限目标 $y_(i_(tilde(alpha))^star.op \; tilde(alpha))$。#footnote[或者，我们也可以显式选择输出类别上具有多个非零分量的目标分布 $p #h(-0.17em) (i \| x_(tilde(alpha)))$，称为#emph[软标签]。这可以作为称为#emph[标签平滑]的正则化技术实现，其中 $p #h(-0.17em) (i_(tilde(alpha))^star.op \| x_(tilde(alpha))) = 1 - epsilon.alt$ 且 $p #h(-0.17em) (i eq.not i_(tilde(alpha))^star.op \| x_(tilde(alpha))) = epsilon.alt \/ \( n_("输出") - 1 \)$；或作为 @ch:bayesian-inference 脚注 @foot:distillation 中提到的#emph[知识蒸馏]实现，当你真的想学习这种输出类别分布时。]

现在专门到当前无限宽极限下训练神经网络的语境（并假设使用了上述某种正则化）。上一节我们指出，任何通过把训练集网络输出设为真实输出（$z^(\( L \)) \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$）而最小化的损失，在最小值处都由 Newton 法一大步解 @eq:loss-minimization-by-Newton 描述。容易验证交叉熵损失 @eq:loss-cross-entropy 在 $q #h(-0.17em) (i \| x_delta) = p #h(-0.17em) (i \| x_delta)$ 时最小，而快速检查 @eq:softmax-target 和 @eq:softmax-output 表明这由条件 $z^(\( L \)) \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 得到。

对交叉熵损失我们还需作一个重要的额外备注。由于在此设置中我们用 softmax $p #h(-0.17em) (i \| x_(tilde(alpha)))$ 而非由 $y_(i \; tilde(alpha))$ 个实数组成的 $n_L$ 分量向量来指定真实输出，在如何设置网络输出 $z_(i \; tilde(alpha))^(\( L \))$ 上存在歧义：任何与分量无关的平移 $y_(i \; tilde(alpha)) arrow.r y_(i \; tilde(alpha)) + c_(tilde(alpha))$ 都保持目标分布 $p #h(-0.17em) (i \| x_delta)$ 不变。然而由于这种情况下我们关心的不是网络输出 $z_(i \; delta)^(\( L \))$，而是它们的 softmax $q #h(-0.17em) (i \| x_delta)$（@eq:softmax-output），这一歧义最终无关紧要。特别地，一大步解 @eq:newton-at-last 中平移 $y_(i \; tilde(alpha)) arrow.r y_(i \; tilde(alpha)) + c_(tilde(alpha))$ 会把每个输入 $x_delta$ 的所有输出分量平移相同量，$sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(delta tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) c_(tilde(alpha)_2)$，导致相同 softmax $q #h(-0.17em) (i \| x_delta)$。因此我们显式看到，我们的解 @eq:newton-at-last 无歧义地描述按交叉熵损失完全训练后的网络。

=== 核预测
<subsec:NTKprediction>
当一个智能——人工的或其他——经历激烈记忆训练后，通常会让它接受未见问题的#emph[测试]，以探查其真正理解。在机器学习语境中，我们通常通过要求模型对来自#emph[测试集] $dot(beta) in cal(B)$ 的新输入 $x_(dot(beta))$ 作预测来评估其理解。

在无限宽极限下，完全训练后 MLP 的预测由随机方程

$ z_(i \; dot(beta))^(\( L \)) \( T \) = z_(i \; dot(beta))^(\( L \)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin \, $<eq:kernel-prediction>

支配，无论我们一步训练模型 @eq:network-step-general 还是多步 @eq:newton-at-last，也无论损失函数选择或学习算法任何其他细节如何。#footnote[注意我们在 @sec:small-step 中的分析既适用于小步也适用于一大步：完全训练后无限宽网络在网络输出向量分量上既无连线（@subsec:GD_no_wiring_at_infinity），也无表征学习（@subsec:GD_no_RL_at_infinity）。] 清楚地说，逆冻结 NTK $tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2)$ 只相对于 $N_(cal(A))$ 乘 $N_(cal(A))$ 训练集子矩阵取，而冻结 NTK $upright(Theta)_(dot(beta) tilde(alpha)_1)^(\( L \))$ 是完整冻结 NTK 的一个#emph[非对角]块，连接训练集元素与测试集元素。另注意方程右边的网络输出 $z_(i \; delta)^(\( L \))$ 是在初始化时求值的：再说一次，不带步长自变量的可观测量应假定在初始化时求值，而带步长自变量 $T$ 的可观测量应假定在训练结束时求值。

随机方程 @eq:kernel-prediction 描述完全训练后神经网络特定实例的预测。随机性来自预测 @eq:kernel-prediction 依赖初始化时网络输出 $z_(i \; delta)^(\( L \))$，而后者本身依赖初始化参数 $theta_("初始") equiv theta \( t = 0 \)$ 的特定实现。既然我们已知这样的网络已完全记住训练集，使得 $z_(i \; tilde(alpha))^(\( L \)) \( T \) = y_(i \; tilde(alpha))$，这里的随机性意味着系综中任何给定网络可能对测试集元素作出不同预测。

考虑到这一点，现在让我们计算整个完全训练后网络系综在这些测试集预测上的完整分布。检查 @eq:kernel-prediction，我们看到预测 $z_(i \; dot(beta))^(\( L \)) \( T \)$ 是高斯分布初始输出 $z_(i \; delta)^(\( L \))$ 的简单线性变换，因此本身将是高斯的。均值预测简单地由

$ m_(i \; dot(beta))^oo equiv bb(E) [z_(i \; dot(beta))^(\( L \)) \( T \)] = sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin . $<eq:GD-frozen-mean>

给出。这个表达式完全类似于精确贝叶斯推断的无限宽后验均值预测 @eq:GP-mean，只需把所有类型的冻结神经正切核替换为核：$upright(Theta)^(\( L \)) arrow.r K^(\( L \))$。（马上详述。）同时，预测 @eq:kernel-prediction 的协方差由

$  & upright("Cov") #h(-0.17em) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) \, thin z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] equiv bb(E) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) thin z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] - m_(i_1 \; dot(beta)_1)^oo m_(i_2 \; dot(beta)_2)^oo\
= & delta_(i_1 i_2) #scale(x: 300%, y: 300%)[\[] K_(dot(beta)_1 dot(beta)_2)^(\( L \)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(dot(beta)_2 tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) K_(dot(beta)_1 tilde(alpha)_2)^(\( L \)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(dot(beta)_1 tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) K_(dot(beta)_2 tilde(alpha)_2)^(\( L \))\
 & #h(2em) + sum_(tilde(alpha)_1 \, tilde(alpha)_2 \, tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) upright(Theta)_(dot(beta)_1 tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) upright(Theta)_(dot(beta)_2 tilde(alpha)_3)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_3 tilde(alpha)_4) K_(tilde(alpha)_4 tilde(alpha)_2)^(\( L \)) #scale(x: 300%, y: 300%)[\]] thin . $<eq:generalized-posterior-variance>

给出。虽然这个表达式看起来有些复杂，同时涉及核与冻结 NTK，但在替换 $upright(Theta)^(\( L \)) arrow.r K^(\( L \))$ 下它同样退化为贝叶斯无限宽后验协方差 @eq:GP-posterior-variance。#footnote[精确贝叶斯推断与梯度下降一般作出不同预测这一事实，表明对一般超参数设置它们实际上是不同学习算法。]

这个网络预测系综 @eq:kernel-prediction，由其均值 @eq:GD-frozen-mean 和协方差 @eq:generalized-posterior-variance 完全指定，定义了一种#strong[广义后验分布]。这个分布包含我们无限宽网络系综训练结束时的完整闭式解，无论我们走哪条路径到达那里。分布的均值是网络在实例上#emph[平均]的预测，协方差量化这些预测的实例间涨落。

确实，回想我们在 @subsec:ForIO 中关于贝叶斯推断近似方法的讨论，把训练后网络系综认同为一种后验分布是合理的：最小化训练损失 $cal(L)_(cal(A)) \( theta \)$ 给出模型参数的最大似然估计（MLE） @eq:mle-estimate-loss，我们现在把它认同为完全训练后解 @eq:loss-minimization-by-Newton $theta_(upright("MLE"))^star.op = theta_(upright("Newton"))^star.op$。进一步回忆 @subsec:ForIO 脚注 @foot:foretelling-GD 的内容：对宽网络，损失最小值不唯一，MLE 方法将给出一族由初始化参数化的极小值：$theta_(upright("MLE"))^star.op \( theta_("初始") \)$。#footnote[按照同一脚注，我们还可以尝试在无限宽基于梯度学习语境下分析 MAP 估计 @eq:map-estimate-loss，向损失加入形如 $sum_(mu = 1)^P a_mu theta_mu^2$ 的正则化项。如果你开始这一分析，会立即发现梯度下降更新 $macron(d) theta_mu$ 包括额外项 $- 2 eta sum_nu lambda_(mu nu) thin a_nu theta_nu$，稍加思考你可能也意识到需要定义新的随机张量

$ hat(cal(R))_(i \; delta)^(\( ell \)) equiv sum_(mu \, nu) lambda_(mu nu) thin a_mu theta_mu frac(d z_(i \; delta)^(\( ell \)), d theta_nu) thin \, $

其随机迭代由

$ hat(cal(R))_(i \; delta)^(\( ell + 1 \)) = a_b^(\( ell + 1 \)) lambda_b^(\( ell + 1 \)) b_i^(\( ell + 1 \)) + a_W^(\( ell + 1 \)) lambda_W^(\( ell + 1 \)) / n_ell sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; delta)^(\( ell \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; delta)^(' thin \( ell \)) hat(cal(R))_(j \; delta)^(\( ell \)) thin \, $

给出，并且你会想计算它与预激活的互关联。这里，你会为系数 $a_mu$ 定义类似我们在 @eq:diag_LR 中为学习率张量所作的逐层偏置与权重正则化；作为额外加分，你可能想算出这些正则化超参数与初始化超参数之间的相互作用。] <footnote:regularization-recursion> 这种不唯一性最终源于训练后网络预测 $z_(i \; dot(beta))^(\( L \)) \( T \)$ 残留对初始函数输出 $z_(i \; delta)^(\( L \))$ 的依赖，而后者从实例到实例随机变化，参见我们的预测 @eq:kernel-prediction。考虑 $theta_("初始")$ 实例上的系综，我们现在精确看到这个均值为 @eq:GD-frozen-mean、协方差为 @eq:generalized-posterior-variance 的广义分布如何依赖训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$、初始化超参数 $C_b^(\( ell \))$ 和 $C_W^(\( ell \))$，以及训练数据 $(x_(tilde(alpha)) \, y_(tilde(alpha)))_(tilde(alpha) in cal(A))$。

学究地多说一段：广义后验分布 @eq:generalized-posterior-variance 中的协方差，其解释确实不同于我们为无限宽精确贝叶斯推断计算的表示后验协方差 @eq:GP-posterior-variance。在基于梯度学习设置中，输出协方差编码系综中网络之间预测的变化，每个网络对应不同参数设置但仍最小化训练损失 $cal(L)_(cal(A)) \( theta \)$。在精确贝叶斯推断设置中，协方差编码我们对未见数据的内禀不确定性，小不确定性可以作为对预测信心的度量。因此，这些协方差出于不同原因，在认识论上性质相当不同。

不过，务实地讲一句话：当你拥有多个训练好的模型时，试图把这个广义后验协方差 @eq:generalized-posterior-variance 也看作信心度量，并非完全不合理。

==== 梯度下降 = 精确贝叶斯推断的唯一地方
<that-one-place-where-gradient-descent-exact-bayesian-inference>
刚才我们随意注意到，如果我们把所有冻结#emph[神经正切核]替换为#emph[核]，$upright(Theta)^(\( L \)) arrow.r K^(\( L \))$，那么基于 @eq:kernel-prediction 的广义后验分布就退化为精确贝叶斯后验分布 @eq:posterior-at-infinite-width。现在让我们展示，在基于梯度学习语境下通过特定训练超参数选择，如何实际实现这种替换。

为看出怎么做，让我们并排写出定义输出层核的递归 @eq:K-recursion-reprint 与定义输出层冻结 NTK 的递归 @eq:frozen-NTK-recursion：

$ K_(delta_1 delta_2)^(\( L \)) = C_b^(\( L \)) + C_W^(\( L \)) ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( L - 1 \))) thin \, $<eq:kernel-recursion-reminder-reprint>

$ upright(Theta)_(delta_1 delta_2)^(\( L \)) = lambda_b^(\( L \)) + lambda_W^(\( L \)) ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( L - 1 \))) + C_W^(\( L \)) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(K^(\( L - 1 \))) upright(Theta)_(delta_1 delta_2)^(\( L - 1 \)) thin . $<eq:NTK-recursion-reminder-reprint>

通过检查，立即清楚把最后一层学习率设为

$ lambda_b^(\( L \)) = C_b^(\( L \)) \, #h(2em) lambda_W^(\( L \)) = C_W^(\( L \)) thin \, $<eq:last-layer-bayes-learning-rate>

几乎就给了我们想要的：

$ upright(Theta)_(delta_1 delta_2)^(\( L \)) = K_(delta_1 delta_2)^(\( L \)) + C_W^(\( L \)) ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(K^(\( L - 1 \))) upright(Theta)_(delta_1 delta_2)^(\( L - 1 \)) thin . $

为去掉那个讨厌的最后一项，我们需要办法使倒数第二层冻结 NTK $upright(Theta)_(delta_1 delta_2)^(\( L - 1 \))$ 消失。为确保这一点，我们可以简单把所有其他训练超参数设为零：

$ lambda_b^(\( ell \)) = 0 thin \, #h(2em) lambda_W^(\( ell \)) = 0 thin \, #h(2em) "对" quad ell < L thin . $<eq:hidden-layer-bayes-learning-rate>

结合 NTK 递归的初始条件 @eq:NTHinitial，这确保对所有 $ell < L$ 有 $upright(Theta)_(delta_1 delta_2)^(\( ell \)) = 0$，包括 $ell = L - 1$。因此，这个特定训练超参数配置设

$ upright(Theta)_(delta_1 delta_2)^(\( L \)) = K_(delta_1 delta_2)^(\( L \)) thin \, $

精确给出我们想要的。

换句话说，这个训练超参数选择 @eq:last-layer-bayes-learning-rate 和 @eq:hidden-layer-bayes-learning-rate 意味着我们只训练最后一层的偏置和权重。这确立了：在无限宽极限下，精确贝叶斯推断实际上是基于梯度学习训练的网络系综的一个非常特殊情形。

实践中，这意味着可以用训练超参数选择 @eq:last-layer-bayes-learning-rate 和 @eq:hidden-layer-bayes-learning-rate 通过梯度下降训练网络系综，以实现精确贝叶斯推断的很好近似。（如果系综中有无穷多个网络，近似将变得精确。）一方面，不同于 @sec:infinite-posterior 中呈现的精确贝叶斯推断版本，这里我们不再需要显式存储或反演核。另一方面，我们可能需要完全训练大量极宽网络，才能使系综给出好近似，这在计算和内存方面可能仍然昂贵。

有趣的是，通过显式关掉隐藏层中的学习，我们显著改变了用来计算预测的特征。特别地，这种情况下 NTK 只有来自最后一层偏置和权重的贡献。直观上，这里发生的是我们取倒数第二层 $sigma #h(-0.17em) (z_i^(\( L - 1 \)))$ 的随机特征，然后显式训练偏置 $b^(\( L \))$ 和权重 $W^(\( L \))$ 来最好地拟合这些随机特征的一个#emph[线性模型]。#footnote[我们将在 @sec:lazy-kernel 中解释，无限宽极限下基于梯度学习的一般版本也是随机特征的#emph[线性模型]，但由包含所有隐藏层的更大特征集合构造。]

== 泛化
<sec:generalization-at-infinity>
如前面所述，我们最终关心模型在先前未见测试集 $cal(B)$ 上相对于训练集 $cal(A)$ 表现如何。某些完全训练后网络将比另一些更好地#emph[泛化]到这些新样本，强烈依赖其初始化和训练超参数。

为评估这一点，我们可以计算#strong[泛化误差]：

$ cal(E) equiv cal(L)_(cal(B)) - cal(L)_(cal(A)) thin . $<eq:generalization-error>

泛化误差是对网络真正多好地逼近所需函数的定量度量。#footnote[不失一般性，下面讨论中我们隐含假设损失的最小值为零。] 具体地，如果训练损失小但测试损失大，以致存在显著泛化误差，那么网络并不是 $f \( x \)$ 的好模型；它只是一个查找表，记录当 $x$ 取自训练集 $cal(A)$ 时 $f \( x \)$ 的值。这称为#strong[过拟合]。相反，如果训练和测试损失都小，以致泛化误差小，那么我们预期模型超越了简单记忆。#footnote[如果泛化误差 $cal(E)$ 小但训练损失 $cal(L)_(cal(A))$ 大，则称模型#emph[欠拟合]。这种情况对极宽网络其实无关，因为正如已解释的，我们可以完全训练它们达到零训练损失。] 因此，泛化误差常被认为是机器学习模型成功的主要定量度量。

在无限宽极限下，上一节我们看到对任何特定网络都能轻松把训练损失设为零 $cal(L)_(cal(A)) = 0$。因此在当前语境下，泛化误差完全由测试损失评估：

$ cal(E) = cal(L)_(cal(B)) thin \, $

我们当前的目标是理解测试误差的统计，以刻画无限宽网络如何泛化。

对宽网络，我们知道有许多模型参数配置会最小化训练损失并记住训练数据。其中一些配置可能泛化得好，导致小测试损失；另一些可能过拟合，导致大测试损失。因此，泛化误差的统计由这些配置的统计决定，而这些配置的统计又由初始化和训练超参数决定。

平均泛化误差捕捉网络系综的泛化性质，其方差告诉我们实例间涨落如何使某些特定网络比另一些泛化更好。理解这些统计将指导我们如何选择超参数，以平均而言达到最佳泛化性能，并确保任何完全训练后网络的典型行为很可能接近平均值。#footnote[在某些机器学习应用中，未见样本进一步分为两类数据集：#emph[（i）] #emph[验证集]，一般用于模型选择，常专门用于调超参数；#emph[（ii）] #emph[测试集]，用于评估特定训练后模型的泛化性质。尽管我们宽松地使用“#emph[测试集]”一词，这里由于我们解析计算未见样本上的损失统计然后用它们调超参数，我们所做实际上更接近#emph[验证集]含义，因为我们调的是模型系综而不是评估任何特定模型。]

考虑到这一点，让我们先计算在完全训练后网络系综上平均的 MSE 测试损失：

$ bb(E) [cal(L)_(cal(B)) \( T \)] = & bb(E) [1 / 2 sum_(i = 1)^(n_L) sum_(dot(beta) in cal(B)) (z_(i \; dot(beta))^(\( L \)) \( T \) - y_(i \; dot(beta)))^2] thin\
= & bb(E) [1 / 2 sum_(i = 1)^(n_L) sum_(dot(beta) in cal(B)) (z_(i \; dot(beta))^(\( L \)) \( T \) - m_(i \; dot(beta))^oo + m_(i \; dot(beta))^oo - y_(i \; dot(beta)))^2] thin\
= & 1 / 2 sum_(dot(beta) in cal(B)) {sum_(i = 1)^(n_L) (m_(i \; dot(beta))^oo - y_(i \; dot(beta)))^2 + sum_(i = 1)^(n_L) upright("Cov") #h(-0.17em) [z_(i \; dot(beta))^(\( L \)) \( T \) \, thin z_(i \; dot(beta))^(\( L \)) \( T \)]} thin . $<eq:bias-variance-decomposition-generalized-mse>

第二行我们加上并减去了无限宽均值预测 @eq:GD-frozen-mean，为得到第三行我们注意到交叉项在期望下相消。

这个分解 @eq:bias-variance-decomposition-generalized-mse 展示了一种广义#strong[偏差-方差权衡]：第一项#emph[偏差]度量系综平均预测 $m_(i \; dot(beta))^oo$ 与真实输出 $y_(i \; dot(beta))$ 的偏离；第二项#emph[方差]——具体说是广义后验分布 @eq:generalized-posterior-variance 的协方差——度量该预测在我们系综中不同模型之间的实例间涨落。之所以称为#emph[权衡]，是因为通常不同超参数设置会以增加一项为代价降低另一项，使建模者不得不在两者之间选择。#footnote[我们称它为#emph[广义]偏差-方差权衡的原因是，在#emph[标准]偏差-方差权衡中，期望是对训练集 $cal(A)$ 的不同实现取，而不是对模型参数 $theta_mu$ 的不同初始化取。在那种典型设置中我们只有单个模型，#emph[偏差]刻画该模型在每个不同训练集上能被训练得多好——大偏差表示#emph[欠拟合]——而#emph[方差]刻画该模型性能在不同训练集上的涨落——大方差表示#emph[过拟合]。]

对更一般的损失，我们可以把测试损失在均值预测附近作泰勒展开：

$ cal(L)_(cal(B)) = & cal(L)_(cal(B)) #h(-0.17em) (m^oo) + sum_(i \, dot(beta)) frac(partial cal(L)_(cal(B)), partial z_(i \; dot(beta))^(\( L \))) #scale(x: 300%, y: 300%)[\|]_(z^(\( L \)) = m^oo) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) (z_(i \; dot(beta))^(\( L \)) \( T \) - m_(i \; dot(beta))^oo) thin\
 & + 1 / 2 sum_(i_1 \, i_2 \, dot(beta)_1 \, dot(beta)_2) frac(partial^2 cal(L)_(cal(B)), partial z_(i_1 \; dot(beta)_1)^(\( L \)) partial z_(i_2 \; dot(beta)_2)^(\( L \))) #scale(x: 300%, y: 300%)[\|]_(z^(\( L \)) = m^oo) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) (z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) - m_(i_1 \; dot(beta)_1)^oo) (z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \) - m_(i_2 \; dot(beta)_2)^oo) + dots.h thin \, $

其中我们把在均值预测处求值的测试损失记为

$ cal(L)_(cal(B)) #h(-0.17em) (m^oo) equiv cal(L)_(cal(B)) #h(-0.17em) (z^(\( L \)) = m^oo) thin . $<eq:general-loss-bias>

对系综取期望，并注意按定义 $bb(E) [z_(i \; dot(beta))^(\( L \)) \( T \) - m_(i \; dot(beta))^oo] = 0$（@eq:GD-frozen-mean），我们得到

$ bb(E) [cal(L)_(cal(B))] = cal(L)_(cal(B)) #h(-0.17em) (m^oo) + 1 / 2 sum_(i_1 \, i_2 \, dot(beta)_1 \, dot(beta)_2) frac(partial^2 cal(L)_(cal(B)), partial z_(i_1 \; dot(beta)_1)^(\( L \)) partial z_(i_2 \; dot(beta)_2)^(\( L \))) #scale(x: 300%, y: 300%)[\|]_(z^(\( L \)) = m^oo) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) upright("Cov") #h(-0.17em) [z_(i_1 \; dot(beta)_1)^(\( L \)) \( T \) \, thin z_(i_2 \; dot(beta)_2)^(\( L \)) \( T \)] + dots.h thin . $<eq:bias-variance-decomposition-generalized-general-loss>

这里我们再次发现广义偏差-方差分解：第一项 $cal(L)_(cal(B)) #h(-0.17em) (m^oo)$ 是偏差，度量平均预测在测试集上偏离真实输出的程度；第二项是方差，度量实例间不确定性，由协方差乘以损失关于网络输出的黑塞矩阵的迹给出。因此，对#emph[任何]损失函数选择，只要我们的模型预测接近平均预测，这些偏差和方差项就会给出泛化误差 $cal(E)$ 的良好代理。

现在，让我们看如何在几种不同设置中计算这些偏差与方差项。实践中最常见情形下，损失是#emph[广延的]或在样本上可加的，即 $cal(L)_(cal(B)) = sum_(dot(beta) in cal(B)) cal(L)_(dot(beta))$，我们可以一次考虑一个测试样本上求值的测试损失。因此对我们这里的分析而言，问题是：对给定测试输入，有多少训练样本与作出预测相关？

在 @subsec:robustness-from-infinite-GD 中，我们将用一个训练样本周围的泛化误差 @eq:bias-variance-decomposition-generalized-general-loss 的偏差和方差项，使用我们在 @ch:eft-mlp 中引入的 $delta$ 展开来计算，给出对我们两个普适类超参数调校与临界性的另一视角。不过这一视图会因训练集限制为一个样本而有些局限。

在 @subsec:star-polation 中，我们将把训练集扩大到包括两个样本。这里我们不再计算泛化误差本身，而能够直接探索泛化的另一个方面：完全训练后网络如何插值或外推来作出预测。

=== 偏差-方差权衡与临界性
<subsec:robustness-from-infinite-GD>
让我们用一个指标 $tilde(alpha) = +$ 标记一个训练样本，用 $dot(beta) = -$ 标记附近测试样本；让我们也聚焦于输出层 $ell = L$，并暂时省略冻结 NTK 的层指标 $upright(Theta)_(delta_1 delta_2) equiv upright(Theta)_(delta_1 delta_2)^(\( L \))$，直到稍后需要讨论各种 NTK 分量的深度依赖。

泛化误差中的偏差项由平均预测 @eq:GD-frozen-mean 偏离真实输出的程度决定：

$ m_(i \; -)^oo - y_(i \; -) & = upright(Theta)_(- +) / upright(Theta)_(+ +) y_(i \; +) - y_(i \; -) thin\
 & = \( y_(i \; +) - y_(i \; -) \) + (upright(Theta)_(- +) / upright(Theta)_(+ +) - 1) y_(i \; +) thin . $<eq:bias-factor-gen-error-not-squared>

在这个表达式中，第一项是两个不同输入上函数输出的真实差 $f \( x_(+) \) - f \( x_(-) \)$，而第二项是我们在 $x_(-)$ 上的预测输出与在 $x_(+)$ 上学到的真实输出之间类似的（期望）差 $z_(-) \( T \) - z_(+) \( T \)$。#footnote[一般而言，泛化误差 @eq:bias-variance-decomposition-generalized-general-loss 中的偏差项 $cal(L)_(cal(B)) #h(-0.17em) (m^oo)$ 依赖损失细节。当然，我们可以把 $cal(L)_(cal(B)) #h(-0.17em) (m^oo)$ 在真实输出 $y_(i \; -)$ 附近展开，展开将依赖差 $m_(i \; -)^oo - y_(i \; -)$（@eq:bias-factor-gen-error-not-squared）。对 MSE 损失，偏差正是这个差的平方。对交叉熵损失，更自然的是用差 $overline(q) \( i \| x_(-) \) - p \( i \| x_(-) \)$ 展开，$overline(q) #h(-0.17em) (i \| x_delta) equiv exp #h(-0.17em) [m_(i \; delta)^oo] \/ sum_(j = 1)^(n_("输出")) exp #h(-0.17em) [m_(j \; delta)^oo]$。] 注意这两项中 $+$ 与 $-$ 的相反顺序：如果我们的预测完全正确，这两项大小相等符号相反，泛化误差中的偏差项将消失。

考虑到这一点，偏差项 @eq:bias-factor-gen-error-not-squared 第二个因子中括号里的量

$ upright(Theta)_(- +) / upright(Theta)_(+ +) - 1 thin \, $<eq:robustness-measure>

充当#emph[稳健性]的自然度量，因为它刻画我们的预测如何敏感地变化——即 $\| z_(-) \( T \) - z_(+) \( T \) \|$ 如何随输入的相应小变化增长。不稳健的模型常常不正确，其预测与附近训练点上的网络输出差异很大；而过于稳健的模型输出缺乏灵活性。由于先验上我们不知道要逼近哪种函数，自然希望选一些超参数，使网络类既稳健又不过分不灵活。#footnote[专注的读者可能注意到这与 @subsec:Occam-criticality 的平行：我们在那里通过考虑具有不同真实输出的两个输入的证据 $f \( x_(+) \) - f \( x_(-) \) eq.not 0$ 来论证临界性，这要求函数逼近器选择具有类似灵活性。]

现在，由于我们考虑的是靠近训练输入的测试输入，这应让你想起我们在 @sec:bootstrapping 临界性分析中的 $delta$ 展开。#footnote[下面适用于平滑激活函数，意在给出一般图景。我们稍后在具体讨论非线性尺度不变激活函数时会给出专门分析。] 具体地，我们可以像对核在 @eq:kernel-expand-gamma 中那样，把冻结 NTK 在我们 $gamma^(\[ a \])$ 基中展开：

$ upright(Theta)_(plus.minus plus.minus) = upright(Theta)_(\[ 0 \]) plus.minus upright(Theta)_(\[ 1 \]) + upright(Theta)_(\[ 2 \]) thin \, #h(2em) upright(Theta)_(plus.minus minus.plus) = upright(Theta)_(\[ 0 \]) - upright(Theta)_(\[ 2 \]) thin \, $<eq:NTK-in-gamma-basis>

并作类似我们在 @eq:kernel-expand-1——@eq:kernel-expand-3 中对核所作的 $delta$ 展开：

$ upright(Theta)_(\[ 0 \]) = upright(Theta)_00 + delta delta upright(Theta)_(\[ 0 \]) + O #h(-0.17em) (delta^4) thin \, $<eq:frozen-NTK-delta-0>

$ upright(Theta)_(\[ 1 \]) = delta upright(Theta)_(\[ 1 \]) + O #h(-0.17em) (delta^3) thin \, $<eq:frozen-NTK-delta-1>

$ upright(Theta)_(\[ 2 \]) = delta delta upright(Theta)_(\[ 2 \]) + O #h(-0.17em) (delta^4) thin \, $<eq:frozen-NTK-delta-2>

其中展开围绕在中点输入 $x_(i \; 0) equiv \( x_(i \; +) + x_(i \; -) \) \/ 2$ 上求值的中点冻结 NTK $upright(Theta)_00$。

为呈现简单，现在假设两个输入具有相同范数 $sum_(i = 1)^(n_0) x_(i \; +)^2 = sum_(i = 1)^(n_0) x_(i \; -)^2$，于是 $K_(\[ 1 \]) = 0$，$upright(Theta)_(\[ 1 \]) = \( upright(Theta)_(+ +) - upright(Theta)_(- -) \) \/ 2 = 0$。有了这个简化，把分解 @eq:NTK-in-gamma-basis 然后展开 @eq:frozen-NTK-delta-0 和 @eq:frozen-NTK-delta-2 代入我们的稳健性度量表达式 @eq:robustness-measure，我们得到

$ upright(Theta)_(- +) / upright(Theta)_(+ +) - 1 = (frac(upright(Theta)_(\[ 0 \]) - upright(Theta)_(\[ 2 \]), upright(Theta)_(\[ 0 \]) + upright(Theta)_(\[ 2 \])) - 1) = - 2 frac(delta delta upright(Theta)_(\[ 2 \]), upright(Theta)_00) + O #h(-0.17em) (delta^4) thin . $<eq:robustness-measure-plugged-in>

因此，我们看到比值 $delta delta upright(Theta)_(\[ 2 \]) \/ upright(Theta)_00$ 捕捉附近测试输入预测的稳健性。我们很快将分析它对两个普适类的深度依赖。

覆盖了泛化误差中的偏差项后，接下来考虑方差项。方差中与损失无关的部分由广义后验分布的协方差 @eq:generalized-posterior-variance 给出。对单个训练样本 $tilde(alpha) = +$ 计算 @eq:generalized-posterior-variance，使用我们对核 @eq:kernel-expand-gamma 和冻结 NTK @eq:NTK-in-gamma-basis 的分解，然后使用展开 @eq:kernel-expand-1、@eq:kernel-expand-3、@eq:frozen-NTK-delta-0 和 @eq:frozen-NTK-delta-2，我们得到

$  & upright("Cov") #h(-0.17em) [z_(i \; -)^(\( L \)) \( T \) \, thin z_(i \; -)^(\( L \)) \( T \)] thin\
= & K_(- -) - 2 upright(Theta)_(- +) / upright(Theta)_(+ +) K_(- +) + (upright(Theta)_(- +) / upright(Theta)_(+ +))^2 K_(+ +) thin\
= & K_(\[ 0 \]) + K_(\[ 2 \]) - 2 (frac(upright(Theta)_(\[ 0 \]) - upright(Theta)_(\[ 2 \]), upright(Theta)_(\[ 0 \]) + upright(Theta)_(\[ 2 \]))) (K_(\[ 0 \]) - K_(\[ 2 \])) + (frac(upright(Theta)_(\[ 0 \]) - upright(Theta)_(\[ 2 \]), upright(Theta)_(\[ 0 \]) + upright(Theta)_(\[ 2 \])))^2 (K_(\[ 0 \]) + K_(\[ 2 \])) thin\
= & 4 delta delta K_(\[ 2 \]) + O #h(-0.17em) (delta^4) thin . $<eq:generalization-variance-expanded>

因此，在领头阶方差项只依赖核的垂直扰动 $delta delta K_(\[ 2 \])$。

此时，关于 $delta delta K_(\[ 2 \])$ 作为深度函数对两个普适类如何表现，我们已经无所不知（参见 @sec:non-scale-invariant-eft 和 @sec:finite_angle）。一方面，我们可以选初始化超参数使 $delta delta K_(\[ 2 \])$ 随深度指数增长。然而这种选择下方差项会增长非常快，导致不同实现之间模型预测的大涨落。另一方面，我们可以选初始化超参数使随深度指数衰减，导致方差项迅速消失和非常过度自信的预测。然而我们很快会看到这种过度自信有代价：指数消失的垂直扰动 $delta delta K_(\[ 2 \])$ 意味着指数消失的冻结 NTK 分量 $delta delta upright(Theta)_(\[ 2 \])$，因而稳健性度量 @eq:robustness-measure-plugged-in 消失，表示极端的不灵活。特别地，我们将学到一个恒等于 $y_(+)$ 的常数函数，与输入无关。

这正是我们上面描述的广义偏差-方差权衡：如果我们试图通过让 $delta delta K_(\[ 2 \])$ 指数消失来把方差设为零，那么 $delta delta upright(Theta)_(\[ 2 \])$ 的消失将导致对一般输入我们的偏差变大，从而网络无法以非平凡方式泛化。反过来，通过大的 $delta delta upright(Theta)_(\[ 2 \])$ 使函数过于灵活，不仅会使模型预测通过 $delta delta upright(Theta)_(\[ 2 \])$ 对输入小变化过于敏感，还会通过 $delta delta K_(\[ 2 \])$ 导致该预测在实现之间的大涨落。

当然，我们知道还有第三种选择：可以选择临界性条件 $chi_perp #h(-0.17em) (K^star.op) = 1$。这种初始化超参数设置有可能平衡偏差-方差权衡，在对其试图建模的底层数据集先验上一无所知时带来最佳结果。

那我们的另一临界性条件 $chi_parallel #h(-0.17em) (K^star.op) = 1$ 呢？回忆我们在 @sec:EVGP-WEP 中关于梯度爆炸与消失问题的讨论：平行磁化率 $chi_parallel$ 影响中点冻结 NTK $upright(Theta)_00$ 从不同层接收贡献的方式。由于中点冻结 NTK $upright(Theta)_00$ 以 @eq:robustness-measure-plugged-in 的方式进入稳健性度量，这提示它在泛化中也很重要。事实上，我们很快将在 @sec:lazy-kernel 中看到，确保所有层贡献相等是另一种说法，表示我们利用可用最大特征集合作预测。因此也选择临界性条件 $chi_parallel #h(-0.17em) (K^star.op) = 1$ 与条件 $chi_perp #h(-0.17em) (K^star.op) = 1$，是泛化的自然选择，此外还有我们对该选择的所有其他证据。#footnote[正如 @subsec:Occam-criticality 脚注 @foot:parallel-criticality，额外理由来自考虑具有不等范数的两个输入：$sum_(i = 1)^(n_0) x_(i \; +)^2 eq.not sum_(i = 1)^(n_0) x_(i \; -)^2$。这种情况下稳健性度量 @eq:robustness-measure-plugged-in 由

$ upright(Theta)_(- +) / upright(Theta)_(+ +) - 1 = - frac(delta upright(Theta)_(\[ 1 \]), upright(Theta)_00) - 2 frac(delta delta upright(Theta)_(\[ 2 \]), upright(Theta)_00) + (frac(delta upright(Theta)_(\[ 1 \]), upright(Theta)_00))^2 + O #h(-0.17em) (delta^3) thin \, $<eq:robustness-with-parallel>

给出，协方差由

$ upright("Cov") #h(-0.17em) [z_(i \; -)^(\( L \)) \( T \) \, thin z_(i \; -)^(\( L \)) \( T \)] = 4 delta delta K_(\[ 2 \]) - 2 delta K_(\[ 1 \]) frac(delta upright(Theta)_(\[ 1 \]), upright(Theta)_00) + K_00 (frac(delta upright(Theta)_(\[ 1 \]), upright(Theta)_00))^2 + O #h(-0.17em) (delta^3) thin . $

给出。首先，我们看到核分量 $delta K_(\[ 1 \])$ 和 $K_00$ 都贡献，因此需要按先前讨论设 $chi_parallel = 1$。此外，我们还需要驯服 $delta upright(Theta)_(\[ 1 \])$ 的爆炸与消失问题。

对尺度不变普适类，$upright(Theta)_(\[ 1 \]) = \( upright(Theta)_(+ +) - upright(Theta)_(- -) \) \/ 2$ 具有与单输入冻结 NTK @eq:frozen-ntk-critical-solution-relu 完全相同的深度依赖。此时 $chi_parallel = chi_perp equiv chi$，所有指数爆炸和消失都通过设 $chi = 1$ 得到缓解。

对 $K_()^star.op = 0$ 普适类，我们可以用 @eq:trace-projection 从完整冻结 NTK 递归 @eq:tired-repetition-of-frozen-yogurt 中投影出 $delta upright(Theta)_(\[ 1 \])$ 的 $gamma^(\[ 1 \])$ 分量，写出递归：

$ delta upright(Theta)_(\[ 1 \])^(\( ell + 1 \)) = chi_perp^(\( ell \)) delta upright(Theta)_(\[ 1 \])^(\( ell \)) + (lambda_W^(\( ell + 1 \)) / C_W chi_parallel^(\( ell \)) + C_W / K_00^(\( ell \)) ⟨z sigma' sigma''⟩_(K_00^(\( ell \))) upright(Theta)_00^(\( ell \))) delta K_(\[ 1 \])^(\( ell \)) thin \, $<eq:deltaNTK-recursion>

即推导几乎同构于下面关于 $delta delta upright(Theta)_(\[ 2 \])$ 的 @eq:deltadeltaNTK-recursion。我们特别看到 $delta K_(\[ 1 \])^(\( ell \))$ 贡献到 $delta upright(Theta)_(\[ 1 \])^(\( ell \))$——按我们刚才在 @subsec:NTKprediction 中的讨论，这可看作贝叶斯贡献——其爆炸与消失问题通过设 $chi_parallel #h(-0.17em) (K^star.op) = 1$ 得到缓解：参见 @K1。（此时你可能发现重读并反思 @subsec:Occam-criticality 脚注 @foot:parallel-criticality 最后一段有用。）你还可以研究临界点处 $delta upright(Theta)_(\[ 1 \])^(\( ell \))$ 的深度依赖，发现 $delta upright(Theta)_(\[ 1 \])^(\( ell \))$ 比 $upright(Theta)_00^(\( ell \))$ 和 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 衰减更快，从而把问题降低回正文中研究的那个。]

现在回到泛化误差的偏差部分，为完成分析我们需要解冻结 NTK 递归 @eq:frozen-NTK-recursion 的 $delta delta upright(Theta)_(\[ 2 \])$ 分量递归，这里完整重印：

$ upright(Theta)_(delta_1 delta_2)^(\( ell + 1 \)) & = lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( ell \))) + C_W ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(K^(\( ell \))) upright(Theta)_(delta_1 delta_2)^(\( ell \)) thin . $<eq:tired-repetition-of-frozen-yogurt>

我们先对 $K^star.op = 0$ 普适类做这件事，然后考虑尺度不变普适类；后者需要用到 @sec:finite_angle 的有限角度结果。无论哪种，此时这对我来说都应是小菜一碟。#footnote[更孩子气的游戏是研究贝叶斯版的泛化误差：按 @eq:last-layer-bayes-learning-rate 和 @eq:hidden-layer-bayes-learning-rate 设置训练超参数，使 $upright(Theta)_(delta_1 delta_2)^(\( L \)) = K_(delta_1 delta_2)^(\( L \))$。此时我们确切知道泛化误差的偏差与方差项如何表现。这是非常特殊的训练超参数设置，一般不太可能最优（参见我们将在 @sec:lazy-kernel 中按特征函数对冻结 NTK 与贝叶斯核差异的讨论）。确实对尺度不变普适类，我们将在 @eq:weird-asymptotic-behavior 附近显式看到精确贝叶斯推断的渐近行为不如更一般的基于梯度学习。]

==== $K_()^star.op = 0$ 普适类
<k_star0-universality-class>
回忆很久很久以前描述两个激活在 $gamma^(\[ a \])$ 基中高斯期望分解的 @eq:useful-much-later-too。关掉平行扰动 $K_(\[ 1 \])^(\( ell \)) = 0$ 后，这个展开读作

$ ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( ell \))) = #h(-0.17em) [⟨sigma sigma⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^2)] gamma_(delta_1 delta_2)^(\[ 0 \]) #h(-0.17em) + #h(-0.17em) [delta delta K_(\[ 2 \])^(\( ell \)) ⟨sigma' sigma'⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^4)] gamma_(delta_1 delta_2)^(\[ 2 \]) thin . $

通过替换 $sigma arrow.r sigma'$，我们对激活导数的高斯期望有类似分解：

$ ⟨sigma'_(delta_1) sigma'_(delta_2)⟩_(K^(\( ell \))) = #h(-0.17em) [⟨sigma' sigma'⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^2)] gamma_(delta_1 delta_2)^(\[ 0 \]) #h(-0.17em) + #h(-0.17em) [delta delta K_(\[ 2 \])^(\( ell \)) ⟨sigma'' sigma''⟩_(K_00^(\( ell \))) + O #h(-0.17em) (delta^4)] gamma_(delta_1 delta_2)^(\[ 2 \]) thin . $<eq:primeprimeprimeprime>

把这些展开代入完整冻结 NTK 递归 @eq:tired-repetition-of-frozen-yogurt，并使用分量恒等式 $gamma_(delta_1 delta_2)^(\[ 0 \]) gamma_(delta_1 delta_2)^(\[ 0 \]) = gamma_(delta_1 delta_2)^(\[ 2 \]) gamma_(delta_1 delta_2)^(\[ 2 \]) = gamma_(delta_1 delta_2)^(\[ 0 \])$ 和 $gamma_(delta_1 delta_2)^(\[ 0 \]) gamma_(delta_1 delta_2)^(\[ 2 \]) = gamma_(delta_1 delta_2)^(\[ 2 \])$，我们得到

$ delta delta upright(Theta)_(\[ 2 \])^(\( ell + 1 \)) = chi_perp^(\( ell \)) delta delta upright(Theta)_(\[ 2 \])^(\( ell \)) + (lambda_W^(\( ell + 1 \)) / C_W chi_perp^(\( ell \)) + C_W ⟨sigma'' sigma''⟩_(K_00^(\( ell \))) upright(Theta)_00^(\( ell \))) delta delta K_(\[ 2 \])^(\( ell \)) thin \, $<eq:deltadeltaNTK-recursion>

其中我们回忆了垂直磁化率的定义 @eq:chi-perp，即 $chi_perp^(\( ell \)) = C_W ⟨sigma' sigma'⟩_(K_00^(\( ell \)))$。#footnote[更一般地，在这个关于 $delta delta upright(Theta)_(\[ 2 \])$ 的递归中有正比于 $(delta K_(\[ 1 \]))^2$ 和 $delta K_(\[ 1 \]) delta upright(Theta)_(\[ 1 \])$ 的项；不过当训练和测试输入具有相同范数 $delta K_(\[ 1 \]) = 0$ 时，这些项消失。]

我们很久以前就学到垂直磁化率支配垂直扰动 $delta delta K_(\[ 2 \])^(\( ell \))$ 的行为，而从 @eq:deltadeltaNTK-recursion 我们看到它也控制冻结 NTK 分量 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 的行为。正如我们之前暗示的，$delta delta K_(\[ 2 \])^(\( ell \))$ 和 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 的指数衰减/增长因而相互联系。特别地，试图通过让 $delta delta K_(\[ 2 \])^(\( ell \))$ 指数衰减来消除泛化误差的方差项，也会导致 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 指数衰减，使模型预测成为常数、不灵活且高度有偏。

鉴于这一点以及先前关于平行磁化率 $chi_parallel$ 作用的讨论，现在让我们调到临界性 $chi_parallel #h(-0.17em) (K^star.op) = chi_perp #h(-0.17em) (K^star.op) = 1$ 并计算 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 的深度依赖。对 $K^star.op = 0$ 普适类，临界性 @eq:k-star-equals-zero-critical-initialization 通过调 $C_b = 0$ 和 $C_W = 1 / sigma_1^2$ 得到。有了这些设置，我们回忆来自 @eq:initial-tanh-wthout-subleading 和 @eq:perp-asymptotic-solution 的大 $ell$ 渐近解

$ K_00^(\( ell \)) = [frac(1, \( - a_1 \))] 1 / ell + dots.h thin \, #h(2em) delta delta K_(\[ 2 \])^(\( ell \)) = delta^2 / ell^(p_perp) + dots.h thin \, $<eq:perp-asymptotic-solution-reprint>

其中 $p_perp equiv b_1 \/ a_1$，依赖激活函数的常数 $a_1$ 和 $b_1$ 定义在 @eq:a1 和 @eq:b1，$delta^2$ 是与输入初始分离相关的常数，但不由渐近分析固定。还回忆较近的 @eq:ntk-k-star-perp-susceptibility-asymptotic：我们可以渐近展开垂直磁化率为

$ chi_perp^(\( ell \)) = 1 - p_perp / ell + dots.h thin . $<eq:perp-perp-perp-perp>

类似地，通过简单高斯积分可以计算如下高斯期望

$ ⟨sigma'' sigma''⟩_(K_00^(\( ell \))) = sigma_2^2 + O #h(-0.17em) (K_00^(\( ell \))) = sigma_2^2 + O #h(-0.17em) (1 / ell) thin \, $<eq:deri-deri-deri-deri>

记住我们的记号 $sigma_2 equiv sigma'' \( 0 \)$。

接下来，我们还需对训练超参数 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 作选择。确实，泛化误差的深度标度将依赖这些超参数，这不应令人惊讶：我们预期相对学习率的选择会影响模型性能。让我们先遵循 @sec:EVGP-WEP 中关于学习率#emph[等效原理]的指导，按 @eq:super-tanh-general 设置这些训练超参数，即 @eq:layer-independent-rates 乘以 $L^(p_perp - 1)$：

$ lambda_b^(\( ell \)) = tilde(lambda)_b (1 / ell)^(p_perp) L^(p_perp - 1) thin \, #h(2em) lambda_W^(\( ell \)) = tilde(lambda)_W (L / ell)^(p_perp - 1) thin . $<eq:super-tanh-general-reprint>

作此选择后，我们有中点冻结 NTK 的渐近解，它与 @eq:frozen-ntk-k-star-solution 中的解相同，直到乘以 $L^(p_perp - 1)$：

$ upright(Theta)_00^(\( ell \)) = [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))] (L / ell)^(p_perp - 1) + dots.h thin . $<eq:frozen-ntk-k-star-solution-reprint>

进一步把这些结果 @eq:perp-asymptotic-solution-reprint——@eq:frozen-ntk-k-star-solution-reprint 代入 @eq:deltadeltaNTK-recursion，我们得到

$ delta delta upright(Theta)_(\[ 2 \])^(\( ell + 1 \)) = & [1 - p_perp / ell + dots.h] delta delta upright(Theta)_(\[ 2 \])^(\( ell \)) thin\
 & + delta^2 {tilde(lambda)_W sigma_1^2 + sigma_2^2 / sigma_1^2 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]} L^(p_perp - 1) (1 / ell)^(2 p_perp - 1) + dots.h thin . $<eq:frozen-ntk-dd-recursion-k-star>

用我们通常的方法，可以在渐近大 $ell$ 极限求解这个递归：

$ delta delta upright(Theta)_(\[ 2 \])^(\( ell \)) = delta^2 frac(L^(p_perp - 1), \( 2 - p_perp \)) {tilde(lambda)_W sigma_1^2 + sigma_2^2 / sigma_1^2 [tilde(lambda)_b + frac(tilde(lambda)_W sigma_1^2, \( - a_1 \))]} (1 / ell)^(2 p_perp - 2) + dots.h thin . $<eq:k-star-odd-ddTheta-sol>

最后，取中点冻结 NTK @eq:frozen-ntk-k-star-solution-reprint 与垂直扰动 @eq:k-star-odd-ddTheta-sol 之比，并在输出层 $ell = L$ 求值，我们得到稳健性度量的总体网络深度依赖：

$ frac(- 2 delta delta upright(Theta)_(\[ 2 \])^(\( L \)), upright(Theta)_00^(\( L \))) & = frac(2 delta^2, \( p_perp - 2 \)) {frac(tilde(lambda)_W sigma_1^2, [tilde(lambda)_b + \( tilde(lambda)_W sigma_1^2 \) \/ \( - a_1 \)]) + sigma_2^2 / sigma_1^2} L^(1 - p_perp) prop L^(1 - p_perp) thin . $<eq:robustness-k-star-sol>

这令人惊讶：让非常深网络的稳健性度量保持一阶的愿望，恰好挑出这个普适类中满足 $p_perp = 1$ 的激活函数！#footnote[由于 $p_perp = b_1 \/ a_1$（参见 @eq:perp-asymptotic-solution）、$b_1 gt.eq a_1$（参见 @eq:a1 和 @eq:b1）以及 $a_1 < 0$（参见 @eq:initial-tanh-wthout-subleading），这些总体意味着对任意 $K^star.op = 0$ 激活函数有 $p_perp lt.eq 1$。特别地，对满足 $sigma_2 eq.not 0$ 的非奇激活函数，垂直扰动指数严格小于 1，$p_perp < 1$，因此泛化误差 @eq:bias-factor-gen-error-not-squared 中的偏差项将随网络深度 $L$ 增长。] <foot:p-perp-less-than-or-equal-to-zero> 这样的条件被任意奇 $K^star.op = 0$ 激活函数满足，例如 $mono("tanh")$ 和 $mono("sin")$，二者都是我们在全书中显著讨论过的。

现在，让我们退一步更广泛地反思这些计算。些许奇迹般地，对所有超参数的理论动机调校——初始化超参数的#emph[临界性]和训练超参数的#emph[学习率等效原理]——在这个一个训练一个测试的设置中导致泛化误差的实践最优解，把偏差-方差权衡保持在控制之下。更重要的是，这些选择和解在许多不同网络宽度和深度上稳健，使它们对实验和模型放大相当有用。#footnote[即使我们放宽无限宽要求、允许非零深宽比 $L \/ n lt.double 1$，这些调校也或多或少仍然有效。] 当然，其实并无奇迹：我们的理论原理从一开始就是实践动机驱动的。

既然我们知道#emph[应该]做什么，让我们讨论一个我们#emph[不应该]做的不同训练超参数选择。如果我们没有遵循学习率等效原理，也许我们只是把权重和偏置学习率都设为与层无关，$lambda_b^(\( ell \)) = lambda_b$ 和 $lambda_W^(\( ell \)) = lambda_W$。让我们看看那时会发生什么，为简单起见专门到满足 $sigma_2 = 0$ 和 $p_perp = 1$ 的奇激活函数。这种情况下，我们关于单输入冻结 NTK @eq:ntk-mean-k-star-formal-2 的一般形式解退化为

$ upright(Theta)_00^(\( ell \)) = (lambda_b / 2) ell + dots.h thin \, $<eq:frozen-ntk-k-star-solution-odd-mis-scaled>

它对层 $ell$ 有线性依赖，而与上面相同、带着 $sigma_2 = 0$ 和 $p_perp = 1$ 的计算给出关于 $delta delta upright(Theta)_(\[ 2 \])^(\( ell \))$ 的与层无关常数渐近解：

$ delta delta upright(Theta)_(\[ 2 \])^(\( ell \)) = lambda_W sigma_1^2 delta^2 + dots.h thin . $

合在一起，我们的稳健性度量变为

$ frac(- 2 delta delta upright(Theta)_(\[ 2 \])^(\( L \)), upright(Theta)_00^(\( L \))) = [frac(- 4 lambda_W sigma_1^2 delta^2, lambda_b)] 1 / L + dots.h thin \, $<eq:robustness-k-star-sol-bad>

它随网络总深度 $L$ 缓慢但确定地衰减。（考虑更一般的满足 $p_perp eq.not 1$ 的激活函数不会改变结论。）因此，与基于等效原理的选择相比，这个训练超参数选择在多项式上次优。#footnote[留给读者去看，如果我们决定不像 @eq:diag_LR 那样按前一层宽度缩放权重学习率——导致更极端地违反学习率等效原理——事情在单训练单测试泛化误差方面会有多糟。]

反思一下，当我们最初通过盯着形式解 @eq:ntk-mean-k-star-formal-2 讨论学习率等效原理时，动机是确保每层对 NTK 贡献相等。然后在 @sec:EVGP-WEP 中我们意识到这种选择解决了梯度爆炸与消失问题的多项式版本。这里我们通过泛化误差透镜看到这些选择的下游后果，按我们训练成功的定量度量给等效原理坚实支持。

==== 尺度不变普适类
<scale-invariant-universality-class-10>
为分析尺度不变激活函数，我们需要使用 @sec:finite_angle 有限角度分析的结果。特别地，@eq:primeprimeprimeprime 的 $delta$ 展开中出现的 $⟨sigma' sigma'⟩$ 高斯期望 $⟨sigma'' sigma''⟩$ 对非线性尺度不变函数由于原点折点而是奇异的，我们承诺当这种奇异性出现时要回忆有限角度结果。

履行承诺，让我们回忆那节的一堆内容。首先，我们把两输入核矩阵分解为 @eq:angle-parametrization

$ K_(delta_1 delta_2)^(\( ell \)) = mat(delim: "(", K_(+ +)^(\( ell \)), K_(+ -)^(\( ell \)); K_(- +)^(\( ell \)), K_(- -)^(\( ell \))) = K_d^(\( ell \)) mat(delim: "(", 1, cos #h(-0.17em) (psi^(\( ell \))); cos #h(-0.17em) (psi^(\( ell \))), 1) thin \, #h(2em) psi^(\( ell \)) in [0 \, pi] thin \, $<eq:angle-parametrization-reprint>

其中两个动力学变量是对角核 $K_d^(\( ell \))$ 和极角 $psi^(\( ell \))$。带着这种参数化，重印我们将需要的一堆先前结果：@eq:needed-to-recall-in-kernel-learning-chapter-I、@eq:needed-to-recall-in-kernel-learning-chapter-II、@eq:evaluated-gaussian-expectation 和 @eq:johnny-b-goode：

$ ⟨sigma_(+) sigma_(+)⟩_(K^(\( ell \))) = ⟨sigma_(-) sigma_(-)⟩_(K^(\( ell \))) = A_2 K_d^(\( ell \)) thin \, $<eq:scale-invariant-finite-identity-1>

$ C_W ⟨sigma'_(+) sigma'_(+)⟩_(K^(\( ell \))) = C_W ⟨sigma'_(-) sigma'_(-)⟩_(K^(\( ell \))) = C_W A_2 equiv chi thin \, $

$ ⟨sigma_(+) sigma_(-)⟩_(K^(\( ell \))) = A_2 K_d^(\( ell \)) {cos #h(-0.17em) (psi^(\( ell \))) + rho [sin #h(-0.17em) (psi^(\( ell \))) - psi^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))]} thin \, $

$ C_W ⟨sigma'_(+) sigma'_(-)⟩_(K^(\( ell \))) = chi \( 1 - rho psi^(\( ell \)) \) thin \, $<eq:scale-invariant-finite-identity-4>

其中 $A_2 equiv \( a_(+)^2 + a_(-)^2 \) \/ 2$、$rho equiv 1 / pi (a_(+) - a_(-))^2 / (a_(+)^2 + a_(-)^2)$，而 $a_(+)$ 和 $a_(-)$ 是定义特定激活函数的两个常数（不过现在你已烂熟于心）。

现在让我们对冻结 NTK 作类似分解：

$ upright(Theta)_(delta_1 delta_2)^(\( ell \)) = mat(delim: "(", upright(Theta)_(+ +)^(\( ell \)), upright(Theta)_(+ -)^(\( ell \)); upright(Theta)_(- +)^(\( ell \)), upright(Theta)_(- -)^(\( ell \))) = upright(Theta)_d^(\( ell \)) mat(delim: "(", 1, cos #h(-0.17em) (zeta^(\( ell \))); cos #h(-0.17em) (zeta^(\( ell \))), 1) thin \, #h(2em) zeta^(\( ell \)) in [0 \, pi] thin \, $<eq:angle-parametrization-for-ntk>

其中对角冻结 NTK 为 $upright(Theta)_d^(\( ell \))$，另一个极角为 $zeta^(\( ell \))$。

然后，把这个分解 @eq:angle-parametrization-for-ntk 和回忆结果 @eq:scale-invariant-finite-identity-1——@eq:scale-invariant-finite-identity-4 代入冻结 NTK 递归 @eq:tired-repetition-of-frozen-yogurt，我们得到冻结 NTK 的耦合递归，以有限角度参数化表示：

$ upright(Theta)_d^(\( ell + 1 \)) = chi upright(Theta)_d^(\( ell \)) + lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) A_2 K_d^(\( ell \)) thin \, $<eq:NTKI-diagonal-recursion>

$ upright(Theta)_d^(\( ell + 1 \)) cos #h(-0.17em) (zeta^(\( ell + 1 \))) = chi \( 1 - rho psi^(\( ell \)) \) upright(Theta)_d^(\( ell \)) cos #h(-0.17em) (zeta^(\( ell \))) thin $<eq:NTKI-offdiagonal-recursion>

$ + lambda_b^(\( ell + 1 \)) #h(-0.17em) #h(-0.17em) + #h(-0.17em) lambda_W^(\( ell + 1 \)) #h(-0.17em) A_2 K_d^(\( ell \)) #h(-0.17em) #h(-0.17em) {cos #h(-0.17em) (psi^(\( ell \))) #h(-0.17em) + rho [sin #h(-0.17em) (psi^(\( ell \))) #h(-0.17em) - psi^(\( ell \)) cos #h(-0.17em) (psi^(\( ell \)))]} thin . $

我们在这里的非对角递归 @eq:NTKI-offdiagonal-recursion 中看到我们在 @eq:deltadeltaNTK-recursion 无穷小角度递归中对 $K^star.op = 0$ 普适类微扰地所见之物的有限角度类比：核的极角 $psi^(\( ell \))$ 为冻结 NTK 的有限角 $zeta^(\( ell \))$ 提供源。换句话说，核角 $psi^(\( ell \))$ 的指数增长和衰减——至少对小角度——与冻结 NTK 角 $zeta^(\( ell \))$ 的指数增长和衰减相联系，后者又与广义偏差-方差权衡相联系。

带着这条联系链（以及本书几乎每一章中类似问题的平行讨论），我们自然应通过调到临界来设置初始化超参数：$chi = 1$。作此选择，我们回忆 @sec:finite_angle 中核对有限角度分析的临界解：

$ K_d^(\( ell \)) = K_d^star.op thin \, #h(2em) psi^(\( ell \)) = (3 / rho) 1 / ell + dots.h thin \, $<eq:scale-invariant-polar-angle-reprint>

其中 $K_d^star.op$ 恰好是常数，由第一层设定。此外，既然讨论 $K^star.op = 0$ 普适类时已经为学习率等效原理作了论证，让我们直接按尺度不变激活的等效原理 @eq:super-scale-invariant 设置训练超参数来简化讨论：$lambda_b^(\( ell \)) = tilde(lambda)_b \/ L$ 和 $lambda_W^(\( ell \)) = tilde(lambda)_W \/ L$。作此选择，我们看到

$ upright(Theta)_d^(\( ell \)) = (tilde(lambda)_b + tilde(lambda)_W A_2 K_d^star.op) ell / L thin $<eq:frozen-ntk-scale-invariant-equivalence-rates>

解出对角冻结 NTK 递归 @eq:NTKI-diagonal-recursion，初始条件为 @eq:frozen-ntk-intial。重要的是，这里 $ell$ 指网络的某一特定层，而 $L$ 是网络总深度。#footnote[冻结 NTK 解 @eq:frozen-ntk-scale-invariant-equivalence-rates 与我们先前单输入解 @eq:frozen-ntk-critical-solution-relu 相同，这里我们只是按等效原理 @eq:super-scale-invariant 要求，用总深度重新缩放了偏置与权重学习率，$lambda_b = tilde(lambda)_b \/ L$ 和 $lambda_W = tilde(lambda)_W \/ L$。]

把我们选择的学习率、核解 @eq:scale-invariant-polar-angle-reprint 和 NTK 解 @eq:frozen-ntk-scale-invariant-equivalence-rates 代入有限角度递归 @eq:NTKI-offdiagonal-recursion，稍作整理后得到

$ cos #h(-0.17em) (zeta^(\( ell + 1 \))) = (1 - 4 / ell + dots.h) cos #h(-0.17em) (zeta^(\( ell \))) + (1 / ell + dots.h) thin \, $

容易看出它由与一切无关的常数

$ cos #h(-0.17em) (zeta^(\( ell \))) = 1 / 4 + dots.h thin . $

解出。因此，对非线性尺度不变激活，泛化误差偏差项中的稳健性度量 @eq:robustness-measure 由简单一阶数给出：

$ upright(Theta)_(- +)^(\( L \)) / upright(Theta)_(+ +)^(\( L \)) - 1 = cos #h(-0.17em) (zeta^(\( L \))) - 1 = - 3 / 4 + dots.h thin . $<eq:weird-asymptotic-behavior>

类似地，鉴于附近输入分析可能对非线性尺度不变激活失效，让我们用有限角度分析也算出泛化误差的方差项 @eq:generalization-variance-expanded；代入核的渐近衰减 @eq:finite-angle-spin-0-solution 和 @eq:finite-angle-spin-2-solution，并对冻结 NTK 使用 @eq:weird-asymptotic-behavior，我们得到

$ upright("Cov") #h(-0.17em) [z_(i \; -)^(\( L \)) \( T \) \, thin z_(i \; -)^(\( L \)) \( T \)] & = K_(- -) - 2 upright(Theta)_(- +) / upright(Theta)_(+ +) K_(- +) + (upright(Theta)_(- +) / upright(Theta)_(+ +))^2 K_(+ +) thin\
 & = K_d^star.op [1 - cos #h(-0.17em) (zeta^(\( L \)))]^2 = 9 / 16 K_d^star.op + dots.h thin . $<eq:scale-invariant-variance-gen-error>

与先前 $K^star.op = 0$ 激活情形不同，这些泛化误差渐近结果 @eq:weird-asymptotic-behavior 和 @eq:scale-invariant-variance-gen-error 不依赖训练超参数 $tilde(lambda)_b$ 和 $tilde(lambda)_W$，也不依赖像 $delta^2$ 这样知道测试与训练点分离的常数。（不过，正如我们在 @sec:finite_angle 中对 $psi^(\( ell \))$ 所讨论的，这些渐近结果开始有效的深度确实依赖 $delta^2$、输入范数、激活函数和训练超参数。）尽管如此，再次通过基于临界性与等效原理的正确超参数调校，我们得到常数偏差和方差，在训练具有非线性尺度不变激活的深网络时给出最佳可能权衡。#footnote[值得一提的是精确贝叶斯推断的特殊情形，其中唯一非零学习率在最后一层以设 $upright(Theta)^(\( L \)) = K^(\( L \))$。此时稳健性度量由 $cos #h(-0.17em) (psi^(\( L \))) - 1 = O #h(-0.17em) (1 \/ ell^2)$ 给出。鉴于这种随深度的衰减，我们看到受限制的贝叶斯情形明显不如各层学习率均匀、通过梯度下降完全训练的网络系综。]

最后以关于深度线性网络的特别评论结束。对这些网络，我们使用 $mono("linear")$ 激活函数，$a_(+) = a_(-)$，因而有 $rho = 0$。特别地，我们在 @sec:finite_angle 中看到不仅对角核在临界点被保持，极角也被保持：$K_d^(\( ell \)) = K_d^star.op$ 和 $psi^(\( ell \)) = psi^star.op$。注意到这一点，冻结 NTK 的非对角递归 @eq:NTKI-offdiagonal-recursion 变为

$ upright(Theta)_d^(\( ell + 1 \)) cos #h(-0.17em) (zeta^(\( ell + 1 \))) = upright(Theta)_d^(\( ell \)) cos #h(-0.17em) (zeta^(\( ell \))) + tilde(lambda)_b / L + tilde(lambda)_W / L A_2 K_d^star.op cos #h(-0.17em) (psi^star.op) thin . $

这个递归由

$ upright(Theta)_d^(\( ell \)) cos #h(-0.17em) (zeta^(\( ell \))) = [tilde(lambda)_b + tilde(lambda)_W A_2 K_d^star.op cos #h(-0.17em) (psi^star.op)] frac(\( ell - 1 \), L) + upright(Theta)_d^(\( 1 \)) cos #h(-0.17em) (zeta^(\( 1 \))) thin . $

精确求解。把这个结果除以我们对角冻结 NTK 的解 @eq:frozen-ntk-scale-invariant-equivalence-rates，得到

$ cos #h(-0.17em) (zeta^(\( ell \))) = frac(tilde(lambda)_b + tilde(lambda)_W A_2 K_d^star.op cos #h(-0.17em) (psi^star.op), tilde(lambda)_b + tilde(lambda)_W A_2 K_d^star.op) + dots.h thin \, $

它在多项式上渐近到常数。与非线性尺度不变激活情形不同，这个常数以相当详细的方式依赖第一层可观测量，自然把网络的泛化性质与输入联系起来。深度线性网络的真正局限在考虑它们插值/外推的（无）能力时立即显现；接下来我们将对线性和非线性激活 MLP 分析这一点。

=== 插值与外推
<subsec:star-polation>
本小节我们不再主要聚焦成功训练的评估标准——泛化误差，而是更多聚焦我们训练后的神经网络实际计算哪种函数。这个分析将让我们考虑不同激活函数的#emph[归纳偏置]，并告诉我们如何把激活函数性质与数据集及我们要逼近的函数性质联系起来。

上一小节我们问：给定输入 $x_(i \; +)$ 的真实输出 $y_(i \; +)$，无限宽极限下完全训练后 MLP 对附近输入 $x_(i \; -)$ 的输出预测什么？这里我们加码问：给定#emph[两个]输入 $x_(i \; plus.minus) = x_(i \; 0) plus.minus frac(delta x_i, 2)$ 的真实输出 $y_(i \; plus.minus)$，对位于穿过 $x_(i \; +)$ 和 $x_(i \; -)$ 的直线上的单参数测试输入族

$ s x_(i \; +) + \( 1 - s \) x_(i \; -) = x_(i \; 0) + frac(\( 2 s - 1 \), 2) delta x_i equiv x_(i \; \( 2 s - 1 \)) thin \, $<eq:polation-input>

预测是什么？当参数 $s$ 在单位区间 $s in \[ 0 \, 1 \]$ 内时，这是神经网络#strong[插值]问题；当 $s$ 在单位区间外时，是#strong[外推]问题。对一般 $s$，我们统称为#strong[$*$ 插值]。

首先我们用深度线性网络做一点 $*$ 插值练习，看 $mono("linear")$ 激活网络会怎样。相应地，我们将具体看到深度线性网络如何逼近非常有限的一类函数。然后我们继续评估平滑非线性网络。

==== 深度线性网络的线性 $*$ 插值
<linear-ast-polation-by-deep-linear-networks>
有一种非常简单的方式看 $*$ 插值对深度线性网络如何工作。如果我们暂时（也是最后一次）回忆深度线性网络前向方程 @eq:deep-linear-foward-pass

$ z_(i \; alpha)^(\( ell + 1 \)) = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) z_(j \; alpha)^(\( ell \)) thin \, $<eq:deep-linear-foward-pass-reprint>

其中 $z_(j \; alpha)^(\( 0 \)) equiv x_(j \; alpha)$，显然输入 @eq:polation-input 中的线性结构将逐层保持。也就是说，给定第 $ell$ 层预激活具有形式

$ z_(i \; \( 2 s - 1 \))^(\( ell \)) = s z_(i \; +)^(\( ell \)) + \( 1 - s \) z_(i \; -)^(\( ell \)) $

具有这样的线性结构，则对下一层我们有

$ z_(i \; \( 2 s - 1 \))^(\( ell + 1 \)) & = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) [s z_(j \; +)^(\( ell \)) + \( 1 - s \) z_(j \; -)^(\( ell \))] thin\
 & = s (b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) z_(j \; +)^(\( ell \))) + \( 1 - s \) (b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) z_(j \; -)^(\( ell \)))\
 & = s z_(i \; +)^(\( ell + 1 \)) + \( 1 - s \) z_(i \; -)^(\( ell + 1 \)) thin \, $

它仍尊重线性结构。这只是深度线性网络计算其输入的线性函数这一事实的直接结果。

因此，对作为两个训练点线性组合的测试输入 @eq:polation-input，网络将输出两个单独训练点上网络输出的线性组合：

$ z_(i \; \( 2 s - 1 \))^(\( L \)) = s z_(i \; +)^(\( L \)) + \( 1 - s \) z_(i \; -)^(\( L \)) thin . $<eq:linear-polation-at-init>

这个方程在初始化时以及训练结束时都成立，意味着任何特定完全训练后深度线性网络将按

$ z_(i \; \( 2 s - 1 \))^(\( L \)) \( T \) = s y_(i \; +) + \( 1 - s \) y_(i \; -) thin \, $<eq:linear-polation>

进行 $*$ 插值，因为完全训练后网络输出对训练集中任意元素都等于真实输出：$z_(i \; plus.minus)^(\( L \)) \( T \) = y_(i \; plus.minus)$。由此我们看到，完全训练后深度线性网络无论如何都会#emph[线性地] $*$ 插值。这既直观又相当显然；因为深度线性网络执行线性变换，只能计算线性函数。

当然，这正是我们早在 @ch:deep-linear-eft 研究深度线性网络时所说的。这里我们通过展示它们利用训练样本作预测的（有限）方式，显式看到这些网络训练后为何受限。因此，如果你试图逼近的函数是输入数据的线性函数，那么深度线性网络是很好的建模选择。如果函数非线性，我们就得考虑非线性激活函数。这并不深奥。

==== 平滑非线性深度网络的非线性 $*$ 插值
<nonlinear-ast-polation-by-smooth-nonlinear-deep-networks>
我们得再费点力看非线性网络会怎样。#footnote[要看非线性尺度不变激活函数会怎样还需更费点力，所以这里我们聚焦于平滑非线性激活函数。对有折点的非线性尺度不变激活函数，由于 $*$ 插值输入 $x_(i \; \( 2 s - 1 \))$ 在 $s eq.not 0 \, 1$ 时与 $x_(i \; plus.minus)$ 不具有相同范数，我们需要把 @sec:finite_angle 的有限角度分析推广到不等输入范数情形。这留给未来深度学习书籍作者作为教学挑战。] 上一节我们看到，完全训练后网络的输出由随机核预测方程 @eq:kernel-prediction 给出，为方便重印：

$ z_(i \; dot(beta))^(\( L \)) \( T \) = z_(i \; dot(beta))^(\( L \)) - sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) upright(Theta)_(dot(beta) tilde(alpha)_1)^(\( L \)) tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) (z_(i \; tilde(alpha)_2)^(\( L \)) - y_(i \; tilde(alpha)_2)) thin . $<eq:kernel-prediction-reprint>

因此我们看到，更一般地研究 $*$ 插值，需要计算测试集与训练集之间的冻结 NTK 元素 $upright(Theta)_(\( 2 s - 1 \) plus.minus)^(\( L \))$，还需要仅在训练集上反演冻结 NTK 的二乘二子矩阵 $tilde(upright(Theta))_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2)$。

后一反演可以用二乘二矩阵逆的标准教科书公式轻松完成：

$ tilde(upright(Theta))^(tilde(alpha)_1 tilde(alpha)_2) = frac(1, upright(Theta)_(+ +) upright(Theta)_(- -) - upright(Theta)_(+ -)^2) mat(delim: "(", upright(Theta)_(- -), - upright(Theta)_(+ -); - upright(Theta)_(+ -), upright(Theta)_(+ +); #none) thin \, $<eq:frozen-NTK-submatrix-inverse>

这里我们也用了对称性 $upright(Theta)_(+ -) = upright(Theta)_(- +)$ 并去掉了层指标。本节余下部分总假设这些冻结 NTK 在输出层求值。

接下来，为计算训练集与测试集之间的非对角元素 $upright(Theta)_(\( 2 s - 1 \) plus.minus)$，我们需要把 $delta$ 展开稍微推广。先回忆 $gamma^(\[ a \])$ 基中冻结 NTK 分量的表达式 @eq:NTK-in-gamma-basis，然后代入我们在二乘二子矩阵 $tilde(upright(Theta))_(tilde(alpha)_1 tilde(alpha)_2)$ 上作的 $delta$ 展开 @eq:frozen-NTK-delta-0——@eq:frozen-NTK-delta-2，得到

$ upright(Theta)_(plus.minus plus.minus) = upright(Theta)_00 plus.minus delta upright(Theta)_(\[ 1 \]) + (delta delta upright(Theta)_(\[ 2 \]) + delta delta upright(Theta)_(\[ 0 \])) + O #h(-0.17em) (delta^3) med \, $<eq:kernel-diagonal-Taylor-in-delta>

$ upright(Theta)_(plus.minus minus.plus) = upright(Theta)_00 + (- delta delta upright(Theta)_(\[ 2 \]) + delta delta upright(Theta)_(\[ 0 \])) + O #h(-0.17em) (delta^3) med \, $<eq:kernel-offdiagonal-Taylor-in-delta>

用于输入对 $x_(i \; plus.minus) = x_(i \; 0) plus.minus frac(delta x_i, 2)$。现在考虑更一般形式的扰动输入对：

$ x_(i \; epsilon.alt_1) equiv x_(i \; 0) + epsilon.alt_1 / 2 delta x_i thin \, #h(2em) x_(i \; epsilon.alt_2) equiv x_(i \; 0) + epsilon.alt_2 / 2 delta x_i thin . $<eq:generic-two-perturabations-for-polation>

注意从 $plus.minus 1$ 取 $epsilon.alt_(1 \, 2)$ 使它们退化为 $x_(i \; plus.minus)$，而新的感兴趣情形 $upright(Theta)_(\( 2 s - 1 \) plus.minus)$ 对应设 $epsilon.alt_1 = \( 2 s - 1 \)$ 和 $epsilon.alt_2 = plus.minus 1$。对一般输入对 @eq:generic-two-perturabations-for-polation，$delta$ 展开修改为

$ upright(Theta)_(epsilon.alt_1 epsilon.alt_2) = & upright(Theta)_00 + (frac(epsilon.alt_1 + epsilon.alt_2, 2)) delta upright(Theta)_(\[ 1 \]) + (frac(epsilon.alt_1 + epsilon.alt_2, 2))^2 (delta delta upright(Theta)_(\[ 2 \]) + delta delta upright(Theta)_(\[ 0 \])) thin\
 & + (frac(epsilon.alt_1 - epsilon.alt_2, 2))^2 (- delta delta upright(Theta)_(\[ 2 \]) + delta delta upright(Theta)_(\[ 0 \])) + O #h(-0.17em) (epsilon.alt^3 delta^3) med . $<eq:key-extension>

为看出为什么这是正确表达式，注意：#emph[（i）] 每一项关于 $epsilon.alt_(1 \, 2)$ 有正确标度；#emph[（ii）] 对 $epsilon.alt_1 = epsilon.alt_2 = plus.minus 1$ 我们正确恢复 $upright(Theta)_(epsilon.alt_1 epsilon.alt_2) = upright(Theta)_(plus.minus plus.minus)$ 的表达式 @eq:kernel-diagonal-Taylor-in-delta；#emph[（iii）] 对 $epsilon.alt_1 = - epsilon.alt_2 = plus.minus 1$ 我们正确恢复 $upright(Theta)_(epsilon.alt_1 epsilon.alt_2) = upright(Theta)_(plus.minus minus.plus)$ 的表达式 @eq:kernel-offdiagonal-Taylor-in-delta；#emph[（iv）] 表达式在 $epsilon.alt_1 arrow.l.r epsilon.alt_2$ 下对称。冻结 NTK 分量 $upright(Theta)_(epsilon.alt_1 epsilon.alt_2)$ 必须满足这四个约束，而表达式 @eq:key-extension 是满足它们的唯一公式。

应用这个公式计算 $upright(Theta)_(\( 2 s - 1 \) plus.minus)$ 并稍作化简，我们得到

$ upright(Theta)_(\( 2 s - 1 \) plus.minus) = s upright(Theta)_(plus.minus +) + \( 1 - s \) upright(Theta)_(plus.minus -) - 2 s \( 1 - s \) delta delta upright(Theta)_(\[ 0 \]) + O #h(-0.17em) (delta^3) thin . $<eq:test-train-frozen-ntk-polation>

正如我们将看到的，非线性 $*$ 插值的关键——至少对附近输入——在于 $delta delta upright(Theta)_(\[ 0 \])$ 项。#footnote[注意 $delta delta upright(Theta)_(\[ 0 \])$ 非常不同于 $delta delta upright(Theta)_(\[ 2 \])$：前者是 $upright(Theta)_(\[ 0 \])$ 分量 $gamma^(\[ 0 \])$ 展开中的第二项（参见 @eq:frozen-NTK-delta-0），而后者是 $upright(Theta)_(\[ 2 \])$ 分量 $gamma^(\[ 2 \])$ 展开中的第一项（参见 @eq:frozen-NTK-delta-2）。] 首先，显然这一项非线性依赖测试输入，体现在 $s \( 1 - s \)$ 预因子上。确实，你可以回头检查这一项对深度线性网络恒为零，即对那些网络我们简单地有 $upright(Theta)_(\( 2 s - 1 \) plus.minus) = s upright(Theta)_(plus.minus +) + \( 1 - s \) upright(Theta)_(plus.minus -)$。#footnote[快速看出这一点：注意第一层度规 @eq:first-layer-metric 和第一层 NTK @eq:NTHinitial 都是两个输入的双线性函数，而这种双线性结构在深度线性网络的递归下保持：$K_(delta_1 delta_2)^(\( ell + 1 \)) = C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) K_(delta_1 delta_2)^(\( ell \))$（参见 @eq:K-recursion-reprint）以及 $upright(Theta)_(delta_1 delta_2)^(\( ell + 1 \)) = lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) K_(delta_1 delta_2)^(\( ell \)) + C_W^(\( ell + 1 \)) upright(Theta)_(delta_1 delta_2)^(\( ell \))$（参见 @eq:frozen-NTK-recursion）。] 考虑到这一点，把初始预激活分解为线性部分与非线性部分也有帮助：

$ z_(i \; \( 2 s - 1 \))^(\( L \)) = s z_(i \; +)^(\( L \)) + \( 1 - s \) z_(i \; -)^(\( L \)) + [z_(i \; \( 2 s - 1 \))^(\( L \)) - s z_(i \; +)^(\( L \)) - \( 1 - s \) z_(i \; -)^(\( L \))] thin . $<eq:init-preactivation-decomposition-for-polation>

这里第二项对深度线性网络消失（按 @eq:linear-polation-at-init），因此一般地它捕捉初始化时网络输出的非线性。

把 @eq:frozen-NTK-submatrix-inverse、@eq:test-train-frozen-ntk-polation 和 @eq:init-preactivation-decomposition-for-polation 代入核预测公式 @eq:kernel-prediction-reprint，我们看到对测试输入 $x_(i \; \( 2 s - 1 \)) = s x_(i \; +) + \( 1 - s \) x_(i \; -)$ 的完全训练后预测由

$  & z_(i \; \( 2 s - 1 \))^(\( L \)) \( T \) thin\
= & [z_(i \; \( 2 s - 1 \))^(\( L \)) - s z_(i \; +)^(\( L \)) - \( 1 - s \) z_(i \; -)^(\( L \))] + [s y_(i \; +) + \( 1 - s \) y_(i \; -)] thin\
 & - s \( 1 - s \) [frac(2 delta delta upright(Theta)_(\[ 0 \]), upright(Theta)_00 delta delta upright(Theta)_(\[ 2 \]) - delta upright(Theta)_(\[ 1 \])^2)] #scale(x: 180%, y: 180%)[\[] 2 delta delta upright(Theta)_(\[ 2 \]) (z_(i \; +)^(\( L \)) + z_(i \; -)^(\( L \)) + y_(i \; +) + y_(i \; -)) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad quad quad - delta upright(Theta)_(\[ 1 \]) (z_(i \; +)^(\( L \)) - z_(i \; -)^(\( L \)) + y_(i \; +) - y_(i \; -)) #scale(x: 180%, y: 180%)[\]] + O #h(-0.17em) (delta^3) thin . $<eq:polation-general>

给出。与我们的线性 $*$ 插值公式 @eq:linear-polation 比较，我们看到第一项和最后一项都是新的：非线性网络可以#emph[非线性地] $*$ 插值！有趣的是，非线性激活函数的完全训练后 $*$ 插值通过非线性 $z_(i \; \( 2 s - 1 \))^(\( L \)) - s z_(i \; +)^(\( L \)) - \( 1 - s \) z_(i \; -)^(\( L \))$ 依赖初始化时网络输出；相反，对深度线性网络，$*$ 插值只依赖训练样本的真实输出。

作为这个公式的具体例示，考虑两个训练输入具有相同范数的情形。这种情形下 $upright(Theta)_(\[ 1 \]) = 0$，我们得到简单得多的公式：

$ z_(i \; \( 2 s - 1 \))^(\( L \)) \( T \) = & [z_(i \; \( 2 s - 1 \))^(\( L \)) - s z_(i \; +)^(\( L \)) - \( 1 - s \) z_(i \; -)^(\( L \))] + [s y_(i \; +) + \( 1 - s \) y_(i \; -)] thin\
 & - 4 s \( 1 - s \) (frac(delta delta upright(Theta)_(\[ 0 \]), upright(Theta)_00)) (z_(i \; +)^(\( L \)) + z_(i \; -)^(\( L \)) + y_(i \; +) + y_(i \; -)) + O #h(-0.17em) (delta^3) thin . $<eq:polation-equal-norm-inputs>

在系综上平均，这个预测的均值为

$ m_(i \; \( 2 s - 1 \))^oo = s y_(i \; +) + \( 1 - s \) y_(i \; -) - 4 s \( 1 - s \) (frac(delta delta upright(Theta)_(\[ 0 \]), upright(Theta)_00)) (y_(i \; +) + y_(i \; -)) + O #h(-0.17em) (delta^3) thin . $<eq:equal-norm-polation-mean>

这里 @eq:polation-equal-norm-inputs 中捕捉初始化时网络输出非线性的第一项在期望下消失，因此 $*$ 插值均值的非线性完全由无量纲比 $delta delta upright(Theta)_(\[ 0 \]) \/ upright(Theta)_00$ 捕捉。

那么，我们完全训练后无限宽非线性神经网络计算的是哪种函数？为评估这一点，注意比值 $delta delta upright(Theta)_(\[ 0 \]) \/ upright(Theta)_00$ 捕捉训练点邻域中 $*$ 插值的#emph[曲率]。#footnote[注意当两个训练样本开始重合 $x_plus.minus arrow.r x_0$ 时，曲率二次消失 $delta delta upright(Theta)_(\[ 0 \]) \/ upright(Theta)_00 = O #h(-0.17em) (delta^2)$，$*$ 插值越接近线性 $*$ 插值。进一步把我们的广义 $delta$ 展开 @eq:key-extension 应用于核，我们可以展示 $*$ 插值的方差在这个重合极限中消失得更快，为 $ bb(E) [z_(i \; 2 s - 1)^(\( L \)) \( T \) z_(i \; 2 s - 1)^(\( L \)) \( T \)] - (bb(E) [z_(i \; 2 s - 1)^(\( L \)) \( T \)])^2 = O #h(-0.17em) (delta^3) thin . $。] 这个曲率编码激活函数与架构的非普适#emph[归纳偏置]，表明这类函数逼近器将如何泛化到新数据。

对给定任务和数据集，某些激活函数可能产生更想要的 $*$ 插值类型。这可通过泛化误差中的偏差项直接度量。代入我们等范数均值表达式 @eq:equal-norm-polation-mean：

$ m_(i \; \( 2 s - 1 \))^oo - y_(i \; \( 2 s - 1 \)) = & [y_(i \; +) + \( 1 - s \) y_(i \; -) - y_(i \; \( 2 s - 1 \))]\
 & - 4 s \( 1 - s \) (frac(delta delta upright(Theta)_(\[ 0 \]), upright(Theta)_00)) (y_(i \; +) + y_(i \; -)) + O #h(-0.17em) (delta^3) thin \, $<eq:polation-bias>

我们看到这个泛化误差偏差分解为真实输出中的非线性——由第一个方括号给出——与真实输出中点 $(y_(i \; +) + y_(i \; -)) \/ 2$ 附近网络曲率之间的比较。用这个框架，深度线性网络促进一种非常特殊的归纳偏置：只计算线性函数。更一般地，我们可以（但这里不做）对任意特定激活函数计算并求解 $delta delta upright(Theta)_(\[ 0 \])$ 的递归，以更多了解具有该激活函数的深度网络计算的函数类型。

最后注意，这个分析没有特别区分#emph[插值]与#emph[外推]，而且随着 $s arrow.r 0 \, 1$，$*$ 插值 @eq:polation-general 以绝对确定退化为 $y_(i \; plus.minus)$。事实上，在 $s = 0 \, 1$ 邻域中，$*$ 插值偏差 @eq:polation-bias 与我们在 @subsec:robustness-from-infinite-GD 中考虑只含一个训练样本的训练集时看到的预测偏差 @eq:bias-factor-gen-error-not-squared 和 @eq:robustness-measure-plugged-in 有许多共同点。重要的是，对测试点预测贡献最大的是最近的训练点。

作为思考更大训练集的指南，这些预测的#emph[局部]性质非常提示一些进一步推进的方式。一方面，我们也许能通过对给定测试点附近训练点给出的预测加权，在更复杂预测公式上取得理论进展——附近只有一个训练点时或许用 @subsec:robustness-from-infinite-GD 的近似，附近有一对时用 $*$ 插值 @eq:polation-general。另一方面，鉴于网络的归纳偏置，我们也许能通过这种分析告诉如何最好地在数据流形上采样训练输入，从而在训练集设计上取得实践进展。

== 线性模型与核方法
<sec:lazy-kernel>
在从无限宽极限退回之前，让我们用一节把本章所做置于机器学习更广阔背景中。下一章中，这样的背景将帮助我们理解有限宽深度学习在哪些方面与无限宽对应物有定性差异。

特别地，本节我们将解释一种#emph[对偶]方式来思考能用 @eq:kernel-prediction 这类核预测公式描述的模型类。一方面，核预测可看作使用核对训练数据进行 $*$ 插值。另一方面，可把它们看作用参数线性模型训练后的输出。鉴于我们总考虑模型参数上的系综然后积分掉参数，前一种视角对我们更自然。所以让我们先解释后一种#emph[线性模型]视角。#footnote[通过梯度下降训练的无限宽网络与核方法之间的联系，在引入 NTK 的 \[57\] 中被指出。随后，\[62\] 对这类网络作为线性模型作了扩展讨论。]

=== 线性模型
<subsec:linear-models>
最简单的线性模型——也许是最简单的机器学习模型——只是一层（即零隐藏层）网络

$ z_i \( x_delta \; theta \) = b_i + sum_(j = 1)^(n_0) W_(i j) x_(j \; delta) thin . $<eq:dumb-linear-model-def>

虽然这个模型关于参数 $theta = { b_i \, W_(i j) }$ 和输入 $x_(j \; delta)$ 都是线性的，#emph[线性模型]中的#emph[线性]得名于对参数 $theta$ 的依赖，而不是对输入 $x$ 的依赖。特别地，虽然输入样本 $x_(j \; delta)$ 的分量有时可以作为函数逼近的合理特征集，但一般并非如此。确实，考虑到我们已经在深度学习语境下为表征群流和表征学习倾注了多少笔墨，很自然预期我们需要对输入数据作（预）处理，然后它对任何机器学习任务才有用。

一种继承自统计学的传统修复方式是工程化更好的特征。当计算机不够强大、模型必须简单得多才可优化时，这种方法是必要的。例如，除了特征 $x_j$，模型考虑特征 $x_j x_k$ 可能也有用，让我们能考虑一个分量对另一个分量的依赖。更一般地，我们可以设计一组固定的#strong[特征函数] $phi.alt_j \( x \)$，意在为数据集 $cal(D)$ 和手头底层任务工作良好。#footnote[若输入 $x$ 是抽象事物——例如文本文档——因而在处理前需变换为数值向量，这类特征函数也有用。]

在这种传统进路中，希望所有复杂建模工作都进入这些特征函数 $phi.alt_j \( x \)$ 的构造；如果我们做得足够好，那么其关联的#strong[线性模型]

$ z_i \( x_delta \; theta \) = b_i + sum_(j = 1)^(n_f) W_(i j) phi.alt_j \( x_delta \) = sum_(j = 0)^(n_f) W_(i j) phi.alt_j \( x_delta \) thin \, $<eq:linear-model-def>

就易于训练、易于解释，并在所需任务上表现良好。这里我们沿用惯常的记号还原主义，通过设 $phi.alt_0 \( x \) equiv 1$ 和 $W_(i 0) equiv b_i$ 把偏置向量纳入权重矩阵。因此线性模型输出 $z_i \( x \; theta \)$ 线性依赖模型参数 $theta$，后者由维数 $n_("输出") times \( n_f + 1 \)$ 的组合权重矩阵 $W_(i j)$ 组成。我们仍可把这个模型看作单层神经网络，不过这种情况下在让每个输入通过网络前，我们先用函数 $phi.alt_j \( x \)$ 预处理它。

现在解释如何在给定训练集 $cal(A)$ 下学习权重矩阵 $W_(i j)^star.op$ 的最优值。最常见方法是最小化 MSE 损失

$ cal(L)_A \( theta \) = 1 / 2 sum_(tilde(alpha) in cal(A)) sum_(i = 1)^(n_("输出")) [y_(i \; tilde(alpha)) - z_i \( x_(tilde(alpha)) \; theta \)]^2 = 1 / 2 sum_(tilde(alpha) in cal(A)) sum_(i = 1)^(n_("输出")) [y_(i \; tilde(alpha)) - sum_(j = 0)^(n_f) W_(i j) phi.alt_j \( x_(tilde(alpha)) \)]^2 thin . $<eq:linear-regression>

用线性模型作监督学习称为#strong[线性回归]；由于线性模型的 MSE 损失必然是模型参数的二次函数，这是另一个解析可解学习问题 @eq:gradient-vanishing-mind 的情形。对 $cal(L)_(cal(A))$ 关于参数求导并设为零，我们得到一个隐式方程，确定最优权重矩阵 $W_(i j)^star.op$：

$ sum_(k = 0)^(n_f) W_(i k)^star.op [sum_(tilde(alpha) in cal(A)) phi.alt_k \( x_(tilde(alpha)) \) phi.alt_j \( x_(tilde(alpha)) \)] = sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) phi.alt_j \( x_(tilde(alpha)) \) thin . $<eq:linear-model-implicit-expression>

为解这个方程，让我们定义一个 $\( n_f + 1 \)$ 乘 $\( n_f + 1 \)$ 的对称特征矩阵

$ M_(i j) equiv sum_(tilde(alpha) in cal(A)) phi.alt_i \( x_(tilde(alpha)) \) phi.alt_j \( x_(tilde(alpha)) \) thin \, $<eq:no-good-matrix-name>

其元素给出对所有训练样本 $tilde(alpha) in cal(A)$ 求和的逐对特征函数聚合。然后把其逆应用于隐式表达式 @eq:linear-model-implicit-expression 两边，我们得到解：

$ W_(i j)^star.op = sum_(k = 0)^(n_f) sum_(tilde(alpha) in cal(A)) y_(i \; tilde(alpha)) phi.alt_k \( x_(tilde(alpha)) \) (M^(- 1))_(k j) thin . $<eq:linear-regression-optimal>

注意解依赖训练集，对真实函数值 $y_(i \; tilde(alpha))$ 是线性的，对输入特征 $phi.alt_k \( x_(tilde(alpha)) \)$ 依赖更复杂。#footnote[如果特征数 $\( n_f + 1 \)$ 大于训练集规模 $N_(cal(A))$，则模型#emph[过参数化]，$M_(i j)$ 不唯一可逆。指定解的一种方案是向损失 @eq:linear-regression 加入形如 $a sum_(i j) W_(i j)^2$ 的正则化项，参见 @subsec:NTKprediction 脚注 @footnote:regularization-recursion 中关于无限宽网络正则化的相关讨论。在这个修改后的回归问题中，我们随后可以反演正则化矩阵

$ M_(i j) = 2 a thin delta_(i j) + sum_(tilde(alpha) in cal(A)) phi.alt_i \( x_(tilde(alpha)) \) phi.alt_j \( x_(tilde(alpha)) \) thin \, $<eq:inverse-of-M-regularized>

并在计算结束时让调节子趋于零 $a arrow.r 0^(+)$。注意无论调节子 $a$ 保持有限，还是处于 $\( n_f + 1 \) < N_(cal(A))$ 的#emph[欠参数化]区域，线性模型即使完全优化也不会达到零训练损失。] <footnote:inverse-existing> 最后，我们可以用这个带有相关最优参数 $W_(i j)^star.op$ 的完全训练后线性模型对新的测试集输入 $x_(dot(beta))$ 作预测：

$ z_i #scale(x: 120%, y: 120%)[\(] x_(dot(beta)) \; theta^star.op #scale(x: 120%, y: 120%)[\)] = sum_(j = 0)^(n_f) W_(i j)^star.op phi.alt_j \( x_(dot(beta)) \) thin \, $<eq:kernel-prediction-kernel-methods-before-duality>

给出我们线性回归问题的闭式解。重要的是，学习完成后我们可以只存储最优参数 $W_(i j)^star.op$ 而忘掉训练数据。

=== 核方法
<subsec:kernel-methods>
虽然这一切很容易，但它在我们书中不那么熟悉，因为我们通常不显式处理参数。为把线性模型转成更熟悉的形式，考虑解的一个#emph[对偶]表达式。首先，把最优参数表达式 $W_(i j)^star.op$（@eq:linear-regression-optimal）代入线性回归解 @eq:kernel-prediction-kernel-methods-before-duality，得到

$ z_i #scale(x: 120%, y: 120%)[\(] x_(dot(beta)) \; theta^star.op #scale(x: 120%, y: 120%)[\)] = sum_(tilde(alpha) in cal(A)) [sum_(j \, k = 0)^(n_f) phi.alt_j \( x_(dot(beta)) \) (M^(- 1))_(j k) phi.alt_k \( x_(tilde(alpha)) \)] y_(i \; tilde(alpha)) thin . $<eq:kernel-prediction-kernel-methods-before-duality-square>

注意方括号中的表达式涉及一个 $\( n_f + 1 \) times \( n_f + 1 \)$ 维矩阵 $M_(i j)$ 的反演，这是获得最优参数 $W_(i j)^star.op$ 所需的。当特征数小时这工作良好，但如果我们定义的特征函数数非常多 $n_f gt.double 1$，表示和反演这样的矩阵可能在计算上困难。

然而结果证明我们其实根本不需要做这些。为看出原因，引入一个新的 $N_(cal(D)) times N_(cal(D))$ 维对称矩阵：

$ k_(delta_1 delta_2) equiv k #h(-0.17em) (x_(delta_1) \, x_(delta_2)) equiv sum_(i = 0)^(n_f) phi.alt_i #h(-0.17em) (x_(delta_1)) phi.alt_i #h(-0.17em) (x_(delta_2)) thin . $<eq:kernel-with-features>

作为特征函数的内积，$k_(delta_1 delta_2)$ 是特征空间中两个输入 $x_(i \; delta_1)$ 和 $x_(i \; delta_2)$ 之间相似度的度量。这样的相似度度量称为#strong[核]。#footnote[例如，对最简单线性模型 @eq:dumb-linear-model-def，核只是两个输入之间的内积

$ k_(delta_1 delta_2) equiv sum_(i = 1)^(n_0) x_(i \; delta_1) x_(i \; delta_2) thin \, $<eq:linear-kernel-methods>

常称为#emph[线性核]。] 以一种应感到非常熟悉的方式，我们也把核在训练集上求值的 $N_(cal(A))$ 乘 $N_(cal(A))$ 维子矩阵记为带波浪的 $tilde(k)_(tilde(alpha)_1 tilde(alpha)_2)$。这让我们把其逆写作 $tilde(k)^(tilde(alpha)_1 tilde(alpha)_2)$，满足

$ sum_(tilde(alpha)_2 in cal(A)) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) tilde(k)_(tilde(alpha)_2 tilde(alpha)_3) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin . $

注意给定核定义 @eq:kernel-with-features，为使这个逆存在且这个方程成立，我们必须处于 $\( n_f + 1 \) gt.eq N_(cal(A))$ 的#emph[过参数化]区域。

有了这些，看看我们能如何重新整理解 @eq:kernel-prediction-kernel-methods-before-duality-square 方括号中的因子。把它乘以子矩阵 $tilde(k)_(tilde(alpha) tilde(alpha)_1)$，我们可以简化这个因子：

$  & sum_(tilde(alpha) in cal(A)) [sum_(j \, k = 0)^(n_f) phi.alt_j \( x_(dot(beta)) \) (M^(- 1))_(j k) phi.alt_k \( x_(tilde(alpha)) \)] tilde(k)_(tilde(alpha) tilde(alpha)_1) thin\
= & sum_(tilde(alpha) in cal(A)) sum_(j \, k = 0)^(n_f) phi.alt_j \( x_(dot(beta)) \) (M^(- 1))_(j k) phi.alt_k \( x_(tilde(alpha)) \) sum_(i = 0)^(n_f) phi.alt_i #h(-0.17em) (x_(tilde(alpha))) phi.alt_i #h(-0.17em) (x_(tilde(alpha)_1)) thin\
= & sum_(i \, j \, k = 0)^(n_f) phi.alt_j \( x_(dot(beta)) \) (M^(- 1))_(j k) M_(k i) thin phi.alt_i #h(-0.17em) (x_(tilde(alpha)_1)) thin\
= & sum_(i = 0)^(n_f) phi.alt_i \( x_(dot(beta)) \) phi.alt_i #h(-0.17em) (x_(tilde(alpha)_1)) = k_(dot(beta) tilde(alpha)_1) thin . $<eq:kernel-trick>

为得到这个结果，第二行代入核定义 @eq:kernel-with-features，第三行用特征矩阵 $M_(i j)$ 的定义 @eq:no-good-matrix-name 完成对 $tilde(alpha)$ 的求和，第四行最后等式再次用核定义。最后，用逆子矩阵 $tilde(k)^(tilde(alpha)_1 tilde(alpha)_2)$ 乘第一和最后表达式，我们得到方括号中因子的新表示

$ [sum_(j \, k = 0)^(n_f) phi.alt_j \( x_(dot(beta)) \) (M^(- 1))_(j k) phi.alt_k \( x_(tilde(alpha)_2) \)] = sum_(tilde(alpha)_1 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) thin \, $<eq:kernel-trick-result>

这让我们把线性模型预测 @eq:kernel-prediction-kernel-methods-before-duality 改写为

$ z_i #scale(x: 120%, y: 120%)[\(] x_(dot(beta)) \; theta^star.op #scale(x: 120%, y: 120%)[\)] = sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) k_(dot(beta) tilde(alpha)_1) tilde(k)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin . $<eq:kernel-prediction-kernel-methods>

当线性模型的预测这样计算时，它称为#emph[核机器]或#strong[核方法]。

注意在解的这个对偶表达式中，最优参数 $W_(i j)^star.op$ 和特征函数 $phi.alt_i \( x \)$ 不出现。因此，我们成功地把特征空间量——一个 $\( n_f + 1 \)$ 维特征向量和 $\( n_f + 1 \) times \( n_f + 1 \)$ 维矩阵的逆——换成了样本空间量——一个 $N_(cal(A))$ 维向量 $k_(dot(beta) tilde(alpha)_1)$ 和 $N_(cal(A)) times N_(cal(A))$ 维矩阵 $tilde(k)_(tilde(alpha)_1 tilde(alpha)_2)$ 的逆。#footnote[某些情形下，指定和计算核比指定和计算特征函数简单得多。例如，#emph[高斯核]由

$ k_(delta_1 delta_2) equiv exp #h(-0.17em) [- frac(1, 2 sigma^2) sum_(i = 1)^(n_0) (x_(i \; delta_1) - x_(i \; delta_2))^2] thin \, $<eq:gaussian-kernel-methods>

给出，意味着无限维特征空间，但只需计算 $n_("输入")$ 维输入向量之间的平方距离然后对结果取指数即可求值。（要看出为什么高斯核意味着无穷多个特征函数，我们可以把平方距离表达为三个内积之和，然后对这些内积泰勒展开指数；泰勒展开中的项给出特征函数。）这样，我们看到计算核可以比显式表示特征容易得多。

事实上，任何基于线性核 @eq:linear-kernel-methods 的算法都可以通过把简单核换成更复杂的核（如高斯核 @eq:gaussian-kernel-methods）来推广。这称为#strong[核技巧]，是用核方法语言描述我们如何把最简单线性模型 @eq:dumb-linear-model-def——关于输入线性——推广到更一般线性模型 @eq:linear-model-def——关于输入非线性——的方式。] <footnote:kernel-vs-feature-functions> 这成立是因为在解 @eq:kernel-prediction-kernel-methods 中，我们其实只关心特征函数的内积——即核——而不是特征本身的值。

通过把线性模型预测用核写成 @eq:kernel-prediction-kernel-methods，我们可以把预测解释为与先前见过样本的直接比较。特别地，这个解计算新测试输入 $x_(dot(beta))$ 与所有训练样本 $k_(dot(beta) tilde(alpha)_1)$ 的相似度，然后用该相似度以样本空间度规 $tilde(k)^(tilde(alpha)_1 tilde(alpha)_2)$ 线性加权训练集的真实函数值 $y_(i \; tilde(alpha)_2)$。因此核方法有时称为#emph[基于记忆]的方法，因为它们涉及记住整个训练集。#footnote[通常为使特定核方法可处理，模型预测是#emph[局部]作出的，主要纳入离感兴趣测试样本最近的训练样本信息。鉴于上一节的 $*$ 插值结果，不难想象这类方法如何能工作良好。

这类局部方法的典型例子是 #emph[$k$ 最近邻] \[63, 64\]，它是一种特殊核方法。通过只考虑附近训练点，这类局部算法可以绕开我们为精确贝叶斯推断预测以及冻结 NTK 预测所指出的某些不切实际之处。把这类局部算法推广到我们在 @sec:finite-posterior 中讨论的有限宽精确贝叶斯推断，或推广到我们将在 @ch:eot 中讨论的有限宽基于梯度学习预测，会很有趣。] 这应与参数化线性模型解 @eq:kernel-prediction-kernel-methods-before-duality 形成对比：在那里我们忘掉训练集样本，只是显式存储最优参数值 $W_(i j)^star.op$。

最后注意预测中“没有连线”：预测的 $z_i$ 分量完全由训练样本的 $y_i$ 分量确定。在线性模型解 @eq:kernel-prediction-kernel-methods-before-duality 的最优权重矩阵 $W_(i j)^star.op$（@eq:linear-regression-optimal）中这只是隐式的，而在核方法解 @eq:kernel-prediction-kernel-methods 中是显式的。这是这类线性模型与核方法是受限机器学习模型的众多方式之一。

=== 作为线性模型的无限宽网络
<subsec:linear-at-infinity>
核方法的预测公式 @eq:kernel-prediction-kernel-methods 对你来说一定非常熟悉：它恰好与精确贝叶斯均值预测 @eq:GP-mean 相同（如果我们把核方法的核 $k_(delta_1 delta_2)$ 认同为贝叶斯核 $K_(delta_1 delta_2)^(\( L \))$），也恰好与（神经正切）核均值预测 @eq:GD-frozen-mean 相同（如果我们把核方法的核 $k_(delta_1 delta_2)$ 认同为冻结神经正切核 $upright(Theta)_(delta_1 delta_2)^(\( L \))$）。#footnote[你可能注意到，我们的随机（神经正切）核预测公式 @eq:kernel-prediction 还依赖初始化时网络输出并有非零协方差。这与我们先前在脚注 @footnote:inverse-existing 中的讨论有关：当我们处于 $\( n_f + 1 \) > N_(cal(A))$ 的#emph[过参数化]区域——特别是当有无穷多个特征时——$\( n_f + 1 \)$ 乘 $\( n_f + 1 \)$ 矩阵 $M_(i j) equiv sum_(tilde(alpha) in cal(A)) phi.alt_i \( x_(tilde(alpha)) \) phi.alt_j \( x_(tilde(alpha)) \)$（@eq:no-good-matrix-name）没有唯一逆。因此在这个区域，最优权重矩阵 $W^star.op$ 不唯一：如果我们不用正则化技巧 @eq:inverse-of-M-regularized 唯一挑出一个解，对偶核描述中的预测将依赖模型初始化。] 这最终为这些对象的名称以及当前章节的名称提供了理由。

确实，这些传统线性模型与核方法同我们无限宽模型的（神经正切）核学习之间有非常直接的联系。首先讨论较简单的贝叶斯核情形。正如 @subsec:NTKprediction 所指出的，这个选择对应只把输出层偏置 $b_i^(\( L \))$ 和权重 $W_(i j)^(\( L \))$ 当作可训练模型参数，因此初始化时网络输出由

$ z_i^(\( L \)) (x_delta \; theta) = b_i^(\( L \)) + sum_(j = 1)^(n_(L - 1)) W_(i j)^(\( L \)) sigma_(j \; delta)^(\( L - 1 \)) = sum_(j = 0)^(n_(L - 1)) W_(i j)^(\( L \)) sigma_(j \; delta)^(\( L - 1 \)) thin \, $<eq:linear-model-BI>

给出，其中右边我们定义了 $sigma_(0 \; delta)^(\( L - 1 \)) equiv 1$ 和 $W_(i 0)^(\( L \)) equiv b_i^(\( L \))$。这几乎与我们的线性模型 @eq:linear-model-def 相同，只是特征函数是#emph[随机的]：$hat(phi.alt)_(j \; delta) equiv sigma_(j \; delta)^(\( L - 1 \))$。特别地，这里我们给这些特征函数#emph[戴上帽子]，强调它们依赖隐藏层中参数，这些参数在开始时从初始化分布采样然后#emph[固定]；这有时称为#strong[随机特征模型]。

这种情况下，核方法意义上的核也是随机的

$ hat(k)_(delta_1 delta_2) = & C_b^(\( L \)) hat(phi.alt)_(0 \; delta_1) hat(phi.alt)_(0 \; delta_2) + C_W^(\( L \)) / n_(L - 1) sum_(j = 1)^(n_(L - 1)) hat(phi.alt)_(j \; delta_1) hat(phi.alt)_(j \; delta_2) thin\
= & C_b^(\( L \)) + C_W^(\( L \)) (1 / n_(L - 1) sum_(j = 1)^(n_(L - 1)) sigma_(j \; delta_1)^(\( L - 1 \)) sigma_(j \; delta_2)^(\( L - 1 \))) thin \, $<eq:stochastic-kernel>

其中第一行我们按 $C_b^(\( L \))$ 和 $C_W^(\( L \)) \/ n_L$ 重新加权了核定义 @eq:kernel-with-features 特征和中的项。#footnote[核方法核 @eq:kernel-with-features 的更一般定义允许我们按

$ k_(delta_1 delta_2) equiv sum_(i \, j = 0)^(n_f) c_(i j) thin phi.alt_i #h(-0.17em) (x_(delta_1)) phi.alt_j #h(-0.17em) (x_(delta_2)) thin . $<eq:kernel-with-features-weighted>

加权每对特征函数的贡献。] 注意我们研究预激活 RG 流时把对象 @eq:stochastic-kernel 称为#emph[随机度规] @eq:general-stochastic-metric。现在，对初始化系综取期望，在无限宽极限下我们有

$ bb(E) [hat(k)_(delta_1 delta_2)] = C_b^(\( L \)) + C_W^(\( L \)) ⟨sigma_(delta_1) sigma_(delta_2)⟩_(K^(\( L - 1 \))) = K_(delta_1 delta_2)^(\( L \)) thin \, $

其中最后等式用了核递归 @eq:kernel-recursion-reminder-reprint。#footnote[或者注意，由中心极限定理，不必显式对初始化平均，随机核 $hat(k)_(delta_1 delta_2)$ 在无限宽极限下将等于核 $K_(delta_1 delta_2)^(\( L \))$。核的这种#emph[自平均]等价于连通四点关联函数在无限宽下消失这一事实。这里我们看到核的这种自平均也可以看作来自对无穷多个随机特征的求和。] 这样，我们看到如何把无限宽精确贝叶斯推断解释为固定随机特征的简单线性模型 @eq:linear-model-BI。

现在，让我们给无限宽下基于梯度学习一个线性模型解释。由于线性模型关于其参数线性，我们可以更一般地通过

$ hat(phi.alt)_(i \, mu) \( x_delta \) equiv frac(d z_(i \; delta)^(\( L \)), d theta_mu) thin . $<eq:feature-function-stochastic>

定义#strong[随机特征]。明确地说，这个导数在初始化时求值，因此这些特征在无限宽极限下固定。显式地，对 MLP，随机特征由

$ hat(phi.alt)_(i \, W_(k_1 k_2)^(\( ell \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) \( x_delta \) & = (sum_(j_(L - 1) \, dots.h \, j_(ell + 1)) W_(i j_(L - 1))^(\( L \)) sigma_(j_(L - 1) \; delta)^(' thin \( L - 1 \)) dots.h.c W_(j_(ell + 1) k_1)^(\( ell + 1 \)) sigma_(k_1 \; delta)^(' thin \( ell \))) sigma_(k_2 \; delta)^(\( ell - 1 \)) thin \, $<eq:NTK-weight-features>

给出，偏置分量通过设 $sigma_(0 \; delta)^(\( ell \)) equiv 1$ 和 $W_(k 0)^(\( ell \)) equiv b_k^(\( ell \))$ 得到。从这个表达式可见，这些特征是随机的，依赖初始化时偏置与权重的具体值。还注意贝叶斯线性模型 @eq:linear-model-BI 只使用这些特征的一个子集 $hat(phi.alt)_(i \, W_(i j)^(\( L \))) = sigma_(j \; delta)^(\( L - 1 \))$，因此是更受限、表达力更弱的模型。

进一步注意这些特征函数 $hat(phi.alt)_(i \, mu) \( x_delta \)$ 与我们在 @sec:marginalization-group-flow 讨论表征群流时给出的先前特征概念相关，但不完全等价。那种情况下，我们的第 $ell$ 层特征对应第 $ell$ 层预激活 $z_(i \; delta)^(\( ell \))$ 或激活 $sigma_(i \; delta)^(\( ell \))$。然而这里我们看到随机特征函数 @eq:NTK-weight-features 正比于第 $\( ell - 1 \)$ 层激活 $sigma_(i \; delta)^(\( ell - 1 \))$，但也乘以来自更深层的对象。#footnote[往后，当我们指网络的#emph[特征]时，将指核方法意义上的特征函数 $hat(phi.alt)_(i \, mu) \( x_delta \)$，而不是激活 $sigma_i^(\( ell \)) \( x_delta \)$。相应地，我们现在把#emph[表征学习]理解为描述这类特征函数如何在训练中发展出数据依赖。]

显而易见，与这些特征相关的随机核

$ hat(k)_(i j \; delta_1 delta_2) equiv sum_(mu \, nu) lambda_(mu nu) thin hat(phi.alt)_(i \, mu) \( x_(delta_1) \) hat(phi.alt)_(j \, nu) \( x_(delta_2) \) = sum_(mu \, nu) lambda_(mu nu) frac(d z_(i \; delta_1)^(\( L \)), d theta_mu) frac(d z_(j \; delta_2)^(\( L \)), d theta_nu) equiv hat(H)_(i j \; delta_1 delta_2)^(\( L \)) thin \, $<eq:stochastic-kernel-ntk>

正是第 $L$ 层随机 NTK @eq:midNTH-definition。#footnote[不过请重要地注意，在有限宽下随机神经正切#emph[核] $hat(k)_(i j \; delta_1 delta_2) = hat(H)_(i_1 i_2 \; delta_1 delta_2)^(\( L \))$ 在训练中并不固定——从数据学习有用特征——并在不同初始化间随机变化；因此尽管名字如此，它其实不是核。] 这里我们利用了核方法核的更一般定义 @eq:kernel-with-features-weighted，把学习率张量 $lambda_(mu nu)$ 纳入表达式。相应地，在无限宽下 NTK 冻结并在最后一层神经元指标上对角，给出

$ k_(delta_1 delta_2) equiv sum_(mu \, nu) lambda_(mu nu) thin hat(phi.alt)_(i \, mu) \( x_(delta_1) \) thin hat(phi.alt)_(i \, nu) \( x_(delta_2) \) = sum_(mu \, nu) lambda_(mu nu) frac(d z_(i \; delta_1)^(\( L \)), d theta_mu) frac(d z_(i \; delta_2)^(\( L \)), d theta_nu) equiv upright(Theta)_(delta_1 delta_2)^(\( L \)) thin . $

这样，我们看到在无限宽下完全训练后平均网络输出只是基于随机特征 @eq:feature-function-stochastic 的线性模型。在这个意义上，无限宽神经网络就模型复杂度而言相当浅，无论表面上多深。

回看本节开头讨论线性模型时，我们不得不引入特征函数 $phi.alt_i \( x \)$——用我们对任务和手头数据的知识设计——作为（预）处理输入的方式。这样我们学习的参数模型就真正简单，即线性。#footnote[请不要混淆这里对#emph[线性模型]的讨论与 @subsec:star-polation 中关于线性与非线性函数的讨论。

线性模型是关于模型参数 @eq:linear-model-def 线性的模型，并具有关于训练集 $cal(A)$ 中真实输出 $y_(i \; tilde(alpha))$ 线性的对偶核描述 @eq:kernel-prediction-kernel-methods；如我们所见，线性模型非常简单且易于解析求解。由定义 @eq:linear-model-def 清楚可见，对一般非线性特征函数 $phi.alt_i \( x \)$，线性模型一般关于输入 $x$ 是#emph[非线性的]。相应地，线性模型可以计算其输入的非线性函数。我们在 @eq:polation-general 中研究平滑非线性网络非线性 $*$ 插值如何工作时显式看到了这一点。

相反，深度线性网络是使用 $mono("linear")$ 激活函数的神经网络。这类网络计算其输入的线性函数，因此只能在训练点之间线性 $*$ 插值，参见 @eq:linear-polation。然而由于它们（对 $L > 1$）#emph[不是]线性模型，它们计算的函数非线性依赖模型参数。相应地，其训练动力学可能有些复杂，在有限宽下甚至表现出表征学习。] 然后我们按关联核重新解释这个拟合线性模型，核本身自然解释为衡量我们设计的特征之间的相似度。

然而对无限宽网络，我们并没有#emph[设计]冻结 NTK，其关联特征是#emph[随机的]。相反，网络由架构、超参数以及偏置和权重定义，而从这些变量到 NTK 与核预测的路径充满计算。所以实际神经网络的抽象似乎是一种非常奇怪的设计核的方式。

确实，我们刚学到无限宽神经网络只能作出关于训练集真实输出线性的预测；它们是只能计算随机特征线性组合的线性模型。当然，深度学习令人兴奋是因为它能在经典机器学习方法失败的问题上工作；它在那些我们不知道如何设计特征函数或核，或者这么做会太复杂的情形中工作。要使神经网络超越核方法，它们需要能够#emph[从数据学习]有用特征，而不只是利用随机特征的复杂线性组合。因此，为使特征函数 @eq:feature-function-stochastic 在训练中演化——即为拥有#emph[表征学习]——我们需要超越核方法。

幸运地，有限宽网络不是核方法。请现在翻到下一章，弄清它们究竟是什么。
