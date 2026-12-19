= 神经正切核的 RG 流
<ch:NTKa>
#block[
人们把事情弄反了，而他们不该如此——有人说过，而且说得很明智：每一个成功的物理理论都会把它的前辈活活吞掉。

Sidney Coleman，在同一场“面对面的量子力学”Dirac 讲座 \[56\] 中更靠后、也更深一点的地方。

]
上一章我们引入了基于梯度的学习作为贝叶斯学习的替代，并特别聚焦于梯度下降算法。简言之，梯度下降算法涉及从先验分布实例化网络，然后通过让训练数据通过网络反复更新模型参数。这个算法实现直接，对任何特定网络运行起来都非常高效。实践中，它让事情很容易。

理论上，它让事情稍微难一点。对于贝叶斯先验，我们在推导输出分布时能够逐层积分掉模型参数，因为偏置和权重的初始化分布极其简单；此外，大宽度展开使得为有限宽网络导出贝叶斯后验的解析表达式成为可能。相比之下，梯度下降训练出的任何特定网络的模型参数与输出是一团复杂的相关乱麻。

为取得进展，我们首先需要把视角移回统计视角。与其聚焦任何特定网络如何从数据学习，我们不如问一个#emph[典型]网络在训练时如何表现。如果我们理解梯度下降下的典型行为（即均值），并控制网络实例之间的涨落（即方差），那么就能描述实践中使用的基于梯度学习。

带着这种统计视角，回忆上一章：梯度下降更新分解为误差因子乘以函数逼近因子。后一因子被称为#emph[神经正切核]（NTK），它方便地概括了模型参数变化对网络行为的影响。这意味着训练初期网络可观测量变化的统计由初始化时 NTK 的统计支配。为继续推进，本章和下一章的核心将涉及显式计算深度 MLP 的这类 NTK 统计；由这些 NTK 统计计算所支撑的对神经网络训练的实际分析，我们将推迟到 @ch:NTHb 和 @ch:eot。

在 @sec:NTH-recursions 中，我们将为 NTK 统计的递归计算奠定基础。也就是说，从 MLP 迭代方程——即预激活的#emph[前向]方程——出发，我们将导出 NTK 的相应前向方程。这个方程是一个逐层迭代方程，对模型参数的每个不同实例都成立。（这里我们还将评论学习率张量应如何随网络宽度缩放，这是一个实践中常被忽略的重要点。）

通过对不同实例平均，我们随后可以用前向方程递归计算 NTK 与预激活的联合统计。这里采取的方法完全镜像 @ch:ngp 中对预激活采取的#emph[RG 流]方法。在 @sec:first-layer-deterministic-NTK、@sec:second-layer-fluctuating-NTK 和 @sec:deeper-layer-accumulation-NTK 中，我们将分别逐步确定第一、第二和更深层中联合 NTK-预激活分布序列。

== NTK 的前向方程
<sec:NTH-recursions>
正如上一章所见，可观测量 $cal(O) \( z \)$ 在梯度下降下的演化由 NTK 支配：

$ H_(i_1 i_2 \; alpha_1 alpha_2) equiv sum_(mu \, nu) lambda_(mu nu) frac(d z_(i_1 \; alpha_1), d theta_mu) frac(d z_(i_2 \; alpha_2), d theta_nu) thin \, $<eq:NTH-definition-reprint>

其中 $lambda_(mu nu)$ 是学习率张量。

专门到 MLP，可观测量不仅可依赖网络输出 $z_(i \; alpha) = z_(i \; alpha)^(\( L \))$，还可依赖任意层中的预激活 $z_(i \; alpha) = z_(i \; alpha)^(\( ell \))$。这类 $ell$ 层可观测量（$ell < L$）告诉我们网络的#emph[隐藏层表征]。例如，神经分量 $cal(O) = z_i^(\( ell \)) \( x \)$ 告诉我们输入 $x$ 上求值的第 $ell$ 层特征，而带有神经元指标 $i eq.not j$ 的 $cal(O) = z_i^(\( ell \)) \( x \) thin z_j^(\( ell \)) \( x \)$ 跟踪给定 $x$ 时不同特征之间的关联。

用与之前类似的操作，我们求得只依赖第 $ell$ 层预激活的可观测量 $cal(O)$

$ cal(O) #h(-0.17em) (theta) equiv cal(O) #scale(x: 180%, y: 180%)[\(] z^(\( ell \)) #h(-0.17em) (x_(delta_1) \; theta) #h(-0.17em) \, thin dots.h thin \, z^(\( ell \)) #h(-0.17em) (x_(delta_M) \; theta) #scale(x: 180%, y: 180%)[\)] thin \, $<eq:observable-ell-layer>

在一次梯度下降更新后演化为

$ cal(O) #scale(x: 180%, y: 180%)[\(] theta \( t + 1 \) #scale(x: 180%, y: 180%)[\)] - cal(O) #scale(x: 180%, y: 180%)[\(] theta \( t \) #scale(x: 180%, y: 180%)[\)] = - eta sum_(i_1 \, i_2 = 1)^(n_ell) sum_(alpha in cal(A)) sum_(delta in cal(D)) [frac(d cal(L)_(cal(A)), d z_(i_1 \; alpha)^(\( ell \))) frac(partial cal(O), partial z_(i_2 \; delta)^(\( ell \)))] H_(i_1 i_2 \; alpha delta)^(\( ell \)) + O \( eta^2 \) thin \, $<eq:obsevable-evolution-layer-ell>

其中 $x_(delta_1) \, dots.h \, x_(delta_M) in cal(D)$，对某个数据集 $cal(D)$。#footnote[不过，注意这并不像我们在上一章给出的网络输出演化表达式 @eq:change-in-observable-NTH 那么简单。特别地，损失关于第 $ell$ 层预激活的导数需要由链式法则计算为

$ frac(d cal(L)_(cal(A)), d z_(i_1 \; alpha)^(\( ell \))) = sum_(j = 1)^(n_L) frac(partial cal(L)_(cal(A)), partial z_(j \; alpha)^(\( L \))) frac(d z_(j \; alpha)^(\( L \)), d z_(i_1 \; alpha)^(\( ell \))) thin \, $

其中误差因子 $partial cal(L)_(cal(A)) \/ partial z_(j \; alpha)^(\( L \))$ 现在乘以链式法则因子 $d z_(j \; alpha)^(\( L \)) \/ d z_(i_1 \; alpha)^(\( ell \))$。对依赖多层预激活的可观测量，@eq:obsevable-evolution-layer-ell 的推广还涉及额外链式法则因子以及来自不同层 NTK 的求和。] 这里，我们定义了#strong[第 $ell$ 层 NTK]

$ H_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) equiv sum_(mu \, nu) lambda_(mu nu) frac(d z_(i_1 \; alpha_1)^(\( ell \)), d theta_mu) frac(d z_(i_2 \; alpha_2)^(\( ell \)), d theta_nu) thin \, $<eq:midNTH-definition>

它支配第 $ell$ 层可观测量的演化；用这个记号，输出 NTK 就是 $H_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell = L \))$。注意每当我们像上面那样写出第 $ell$ 层 NTK 时，我们总假设学习率张量 $lambda_(mu nu)$ 不混合不同层的网络参数，尽管一般而言它仍可混合一层内的偏置与权重。我们将在另一段中对此施加进一步限制。

初始化时，模型参数从初始化分布采样，第 $ell$ 层 NTK 是随机对象。为强调这种随机性，下面我们给#emph[初始化时]的 NTK 戴上帽子：$hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \))$。目标是计算其统计。

在继续之前，方便的做法是对学习率张量 $lambda_(mu nu)$ 作一个专门选择。实践中通常 $lambda_(mu nu) = delta_(mu nu)$，整个模型只有一个#emph[全局]学习率 $eta$。即使在更一般设置中，学习率也常在从同一分布采样的每组参数之间共享。回忆给定层中偏置共享同一分布、方差相同 $C_b^(\( ell \))$（@eq:bias-variance-def-naive），权重的#emph[缩放]权重方差 $C_W^(\( ell \))$（@eq:weight-variance-def-naive）类似，这提示我们对#strong[训练超参数]的拟设：应把学习率张量 $lambda_(mu nu)$ 分解为对角矩阵

$ lambda_(b_(i_1)^(\( ell \)) b_(i_2)^(\( ell \))) = delta_(i_1 i_2) lambda_b^(\( ell \)) thin \, quad lambda_(W_(i_1 j_1)^(\( ell \)) W_(i_2 j_2)^(\( ell \))) = delta_(i_1 i_2) delta_(j_1 j_2) lambda_W^(\( ell \)) / n_(ell - 1) thin \, $<eq:diag_LR>

使一层中每组偏置有相同学习率、每组权重有相同学习率，并允许这些学习率逐层变化。

重要的是，我们像处理权重初始化分布方差那样，用前一层的宽度 $n_(ell - 1)$ 归一化给定权重 $W_(i_1 j_1)^(\( ell \))$ 的学习率。这个归一化出于大致相同的原因：把权重学习率与偏置学习率分开调校的自由，将被证明对拥有合理的大宽度展开是必要的。往后，我们的训练超参数将由全局学习率 $eta$ 以及第 $ell$ 层偏置与权重各自的学习率 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 组成。

把我们对 $lambda_(mu nu)$ 的选择代回第 $ell$ 层 NTK 的定义 @eq:midNTH-definition，这个表达式分解为

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) = sum_(ell' = 1)^ell [sum_(j = 1)^(n_(ell')) (lambda_b^(\( ell' \)) frac(d z_(i_1 \; alpha_1)^(\( ell \)), d b_j^(\( ell' \))) frac(d z_(i_2 \; alpha_2)^(\( ell \)), d b_j^(\( ell' \))) + lambda_W^(\( ell' \)) / n_(ell' - 1) sum_(k = 1)^(n_(ell' - 1)) frac(d z_(i_1 \; alpha_1)^(\( ell \)), d W_(j k)^(\( ell' \))) frac(d z_(i_2 \; alpha_2)^(\( ell \)), d W_(j k)^(\( ell' \))))] thin . $<eq:nth-layer-sum-definition>

这里方括号中的部分是模型参数对第 $ell$ 层 NTK 的逐层贡献，分别处理偏置和权重。我们还看到上面 @eq:diag_LR 中的直觉是对的：第 $ell'$ 层权重学习率 $lambda_W^(\( ell' \))$ 需要伴随一个 $1 \/ n_(ell' - 1)$ 因子，以补偿第二项中相比第一项多出的对第 $\( ell' - 1 \)$ 层神经元指标的求和。即便如此，@eq:nth-layer-sum-definition 中的层求和仍使表达式有些笨重，提示我们应寻找替代表示。

跟随对预激活的分析，让我们尝试寻找递归表达式。为此，考虑第 $\( ell + 1 \)$ 层 NTK $hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \))$，通过把第 $\( ell + 1 \)$ 层项与其余项分开来分解其定义中的层求和，得到

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \)) = & sum_(j = 1)^(n_(ell + 1)) (lambda_b^(\( ell + 1 \)) frac(d z_(i_1 \; alpha_1)^(\( ell + 1 \)), d b_j^(\( ell + 1 \))) frac(d z_(i_2 \; alpha_2)^(\( ell + 1 \)), d b_j^(\( ell + 1 \))) + lambda_W^(\( ell + 1 \)) / n_ell sum_(k = 1)^(n_ell) frac(d z_(i_1 \; alpha_1)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \))) frac(d z_(i_2 \; alpha_2)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \)))) thin\
 & + sum_(j_1 \, j_2 = 1)^(n_ell) frac(d z_(i_1 \; alpha_1)^(\( ell + 1 \)), d z_(j_1 \; alpha_1)^(\( ell \))) frac(d z_(i_2 \; alpha_2)^(\( ell + 1 \)), d z_(j_2 \; alpha_2)^(\( ell \))) hat(H)_(j_1 j_2 \; alpha_1 alpha_2)^(\( ell \)) thin . $<eq:NTHchain>

这里第一行是我们留出的第 $\( ell + 1 \)$ 层项，第二行给出所有其他层的项，用了链式法则然后回忆定义 @eq:nth-layer-sum-definition。这样，第 $ell$ 层 NTK 自然出现。这意味着我们能找到 NTK 的简单迭代表达式，精神上类似定义 MLP 的预激活前向方程。

为完成推导，我们需要计算 @eq:NTHchain 中的导数。为此，回忆预激活前向迭代方程

$ z_(i \; alpha)^(\( ell + 1 \)) = b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma_(j \; alpha)^(\( ell \)) thin \, $<eq:forward-pass>

并记住激活是预激活 $sigma_(i \; alpha)^(\( ell \)) equiv sigma #h(-0.17em) (z_(i \; alpha)^(\( ell \)))$ 的显式函数。@eq:NTHchain 第二行中来自链式法则的因子求值为

$ frac(d z_(i \; alpha)^(\( ell + 1 \)), d z_(j \; alpha)^(\( ell \))) = W_(i j)^(\( ell + 1 \)) sigma_(j \; alpha)^(' thin \( ell \)) thin \, $<eq:chain-rule-factor>

而关于第 $\( ell + 1 \)$ 层参数的导数求值为

$ frac(d z_(i \; alpha)^(\( ell + 1 \)), d b_j^(\( ell + 1 \))) = delta_(i j) thin \, #h(2em) frac(d z_(i \; alpha)^(\( ell + 1 \)), d W_(j k)^(\( ell + 1 \))) = delta_(i j) thin sigma_(k \; alpha)^(\( ell \)) thin . $<eq:same-layer-derivatives>

合在一起，我们可以把 @eq:NTHchain 改写为

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \)) = & delta_(i_1 i_2) [lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) #h(-0.17em) (1 / n_ell sum_(j = 1)^(n_ell) sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)))] thin\
 & + sum_(j_1 \, j_2 = 1)^(n_ell) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) sigma_(j_1 \; alpha_1)^(' thin \( ell \)) sigma_(j_2 \; alpha_2)^(' thin \( ell \)) hat(H)_(j_1 j_2 \; alpha_1 alpha_2)^(\( ell \)) thin . $<eq:NTH-recursion-without-expectation>

这就是#strong[NTK 的前向方程]，是一个对偏置和权重的任意实现逐层计算 NTK 的迭代方程。这类似于 @eq:forward-pass 对给定模型参数实现通过逐层迭代计算网络输出以及所有隐藏层预激活的方式。

==== 有效理论中的标度
<scaling-in-the-effective-theory>
前向方程 @eq:NTH-recursion-without-expectation 进一步澄清了我们的分解 @eq:diag_LR：其中我们区分了偏置学习率与权重学习率，赋予它们不同的相对于网络层宽度 $n_ell$ 的标度。#footnote[你需要等到 @ch:eft-ntk 才能理解为什么给 $lambda_b^(\( ell \))$ 和 $lambda_W^(\( ell \))$ 引入层依赖有好处，以及了解它们应如何随深度缩放。]

为看出原因，先回忆 @ch:training：一步梯度下降后训练损失的变化正比于全局学习率 $eta$ 与最后一层 NTK $hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( L \))$ 的乘积：

$ Delta cal(L)_(cal(A)) = - eta sum_(i_1 \, i_2 = 1)^(n_L) sum_(alpha_1 \, alpha_2 in cal(A)) epsilon.alt_(i_1 \; alpha_1) epsilon.alt_(i_2 \; alpha_2) thin hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( L \)) + O \( eta^2 \) thin \, $<eq:change-in-loss-NTH-reprint>

这里还回忆误差因子的定义

$ epsilon.alt_(i \; alpha) equiv frac(partial cal(L)_(cal(A)), partial z_(i \; alpha)^(\( L \))) thin . $<eq:error-factor-ntk>

注意这个误差因子在大宽度极限下一般保持一阶，参见使用 MSE 损失时的显式表达式 @eq:mse-function-approximation-error。因此，全局学习率与 NTK 的乘积 $eta hat(H)^(\( L \))$ 在大宽度网络中也保持一阶至关重要：如果它随宽度增大而发散，那么 @eq:change-in-loss-NTH-reprint 中的高阶项将占主导，损失不再保证下降；如果它反而在此极限下消失，那么根本不会发生训练。无论哪种方式，训练都会失败。

考虑到这一点，我们选择学习率张量的宽度标度，使 NTK 在大宽度极限下自然保持一阶，从而一个（足够小但非参数上小的）一阶全局学习率 $eta$ 确保训练成功。特别地，如果取 $lambda_b^(\( ell + 1 \)) \, lambda_W^(\( ell + 1 \)) = O #h(-0.17em) (1)$，前向方程 @eq:NTH-recursion-without-expectation 第一行中第 $\( ell + 1 \)$ 层贡献保持一阶，其中第 $\( ell + 1 \)$ 层权重学习率的 $1 \/ n_ell$ 归一化在补偿对 $n_ell$ 项的求和方面起关键作用。#footnote[作此选择后，前向方程 @eq:NTH-recursion-without-expectation 第二行中的递归项也保持一阶。要看出这一点，让我们计算其期望：

$ bb(E) [sum_(j_1 \, j_2 = 1)^(n_ell) W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \)) sigma_(j_1 \; alpha_1)^(' thin \( ell \)) sigma_(j_2 \; alpha_2)^(' thin \( ell \)) hat(H)_(j_1 j_2 \; alpha_1 alpha_2)^(\( ell \))] & = sum_(j_1 \, j_2 = 1)^(n_ell) bb(E) [W_(i_1 j_1)^(\( ell + 1 \)) W_(i_2 j_2)^(\( ell + 1 \))] bb(E) [sigma_(j_1 \; alpha_1)^(' thin \( ell \)) sigma_(j_2 \; alpha_2)^(' thin \( ell \)) hat(H)_(j_1 j_2 \; alpha_1 alpha_2)^(\( ell \))] thin\
 & = delta_(i_1 i_2) thin C_W^(\( ell + 1 \)) #h(-0.17em) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha_1 alpha_2)^(\( ell \))]) thin . $

特别地，我们看到初始化权重方差 $C_W^(\( ell + 1 \))$ 的 $1 \/ n_ell$ 标度不仅对确保网络输出的合理行为很重要，对 NTK 也很重要。]

相反，如果我们考虑原始版本的梯度下降（$lambda_(mu nu) = delta_(mu nu)$）而不是#emph[张量梯度下降]，我们就会有麻烦。用有效理论的语言，原始梯度下降对应设 $lambda_b^(\( ell \)) = 1$ 和 $lambda_W^(\( ell \)) = n_(ell - 1)$，意味着 NTK 本身将是 $O \( n \)$。然后我们得把全局学习率缩放为 $eta = O \( 1 \/ n \)$ 以补偿 NTK 的 $O \( n \)$ 标度。然而，由于此时 $eta lambda_b^(\( ell \)) = O \( 1 \/ n \)$，来自权重的一阶贡献将完全压倒来自偏置的 $1 \/ n$ 压低贡献。这将导致偏置对权重更新的贡献不足，以及偏置本身被严重欠训练。

最后，提出一个一般观点：在任何有效理论中，让所有大或小的尺度显式化——并相应重新缩放超参数——确实至关重要，正如我们早先对权重初始化分布方差所做的、这里对权重学习率所做的，以及稍后将对偏置与权重学习率的深度标度所做的。对有效理论家，这确保渐近 $1 \/ n$ 和 $1 \/ ell$ 展开健全且非平凡；对实际实践者，这有助于比较不同宽度和深度架构之间的超参数值。特别地，我们非常一般地预期，这应有助于减轻昂贵的超参数调校、消除启发式修补的需要，并在放大模型时提高最优超参数设置的稳健性。

==== 把事情反着来
<getting-things-backwards>
注意链式法则因子 @eq:chain-rule-factor 也出现在计算网络输出关于模型参数的导数时：

$ frac(d z_(i \; alpha)^(\( L \)), d b_j^(\( ell \))) = frac(d z_(i \; alpha)^(\( L \)), d z_(j \; alpha)^(\( ell \))) thin \, #h(2em) frac(d z_(i \; alpha)^(\( L \)), d W_(j k)^(\( ell \))) = sum_m frac(d z_(i \; alpha)^(\( L \)), d z_(m \; alpha)^(\( ell \))) frac(d z_(m \; alpha)^(\( ell \)), d W_(j k)^(\( ell \))) = frac(d z_(i \; alpha)^(\( L \)), d z_(j \; alpha)^(\( ell \))) sigma_(k \; alpha)^(\( ell - 1 \)) thin . $

计算这些导数给出另一个神经网络迭代方程

$ frac(d z_(i \; alpha)^(\( L \)), d z_(j \; alpha)^(\( ell \))) = sum_(k = 1)^(n_(ell + 1)) frac(d z_(i \; alpha)^(\( L \)), d z_(k \; alpha)^(\( ell + 1 \))) frac(d z_(k \; alpha)^(\( ell + 1 \)), d z_(j \; alpha)^(\( ell \))) = sum_(k = 1)^(n_(ell + 1)) frac(d z_(i \; alpha)^(\( L \)), d z_(k \; alpha)^(\( ell + 1 \))) W_(k j)^(\( ell + 1 \)) sigma_(j \; alpha)^(' thin \( ell \)) thin med med med "对" med med med ell < L thin \, $<eq:backward-pass>

不过这里是关于输出的导数。特别地，@eq:backward-pass 是一个#emph[反向]方程：从#emph[最终]条件

$ frac(d z_(i \; alpha)^(\( L \)), d z_(j \; alpha)^(\( L \))) = delta_(i j) thin \, $

出发，通过连续乘以链式法则因子 @eq:chain-rule-factor，逐层向后迭代 $ell = L - 1 \, L - 2 \, dots.h \, 1$。

基于这个反向方程的算法可以高效实现来计算关于模型参数的导数，因此大多数深度学习包用它计算作为任何神经网络基于梯度学习算法一部分的梯度。这样的包通常让实践者通过定义#strong[前向传播]来指定深度学习模型——对 MLP，实践者会实现前向方程 @eq:forward-pass——然后包会自动算出#strong[反向传播]——即对 MLP 它会实现 @eq:backward-pass。基于 @eq:backward-pass 的计算算法称为#strong[反向传播]，它在深度学习历史上被发现和重新发现了很多次。其中，一次特别的重新发现 \[15\] 对说服机器学习界多层神经网络可以被高效训练至关重要。

话虽如此，在有效理论中计算 NTK 时，我们必须使用前向方程 @eq:NTH-recursion-without-expectation，而不是把事情反着来。

在接下来三加一节中，我们确实将用前向方程递归计算第 $ell$ 层预激活#emph[与]第 $ell$ 层 NTK 的#emph[联合]初始化分布：

$  & p #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) equiv p mat(delim: "(", z^(\( ell \)) \( x_1 \), z^(\( ell \)) \( x_2 \), dots.h, z^(\( ell \)) \( x_(N_(cal(D))) \); hat(H)^(\( ell \)) \( x_1 \, x_1 \), hat(H)^(\( ell \)) \( x_1 \, x_2 \), dots.h, hat(H)^(\( ell \)) \( x_1 \, x_(N_(cal(D))) \); hat(H)^(\( ell \)) \( x_2 \, x_1 \), hat(H)^(\( ell \)) \( x_2 \, x_2 \), dots.h, hat(H)^(\( ell \)) \( x_2 \, x_(N_(cal(D))) \); dots.v, dots.v, dots.down, dots.v; hat(H)^(\( ell \)) \( x_(N_(cal(D))) \, x_1 \), hat(H)^(\( ell \)) \( x_(N_(cal(D))) \, x_2 \), dots.h, hat(H)^(\( ell \)) \( x_(N_(cal(D))) \, x_(N_(cal(D))) \); #none) thin .\
 $<eq:joint-preactivation-NTK>

（右边我们省略了神经元指标，同时显式写出输入依赖。这强调预激活各自是单个输入的函数，而 NTK 分量各自是一对输入的函数。）

== 第一层：确定性的 NTK
<sec:first-layer-deterministic-NTK>
回忆 @sec:first-layer-gaussian：初始化时第一层预激活

$ z_(i \; alpha)^(\( 1 \)) equiv b_i^(\( 1 \)) + sum_(j = 1)^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha) thin \, $<eq:first-layer-preactivation-def-reprint>

按照零均值高斯分布

$ p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = 1 / lr(|2 pi G^(\( 1 \))|)^(n_1 / 2) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_1) sum_(alpha_1 \, alpha_2 in cal(D)) G_(\( 1 \))^(alpha_1 alpha_2) z_(i \; alpha_1)^(\( 1 \)) z_(i \; alpha_2)^(\( 1 \))) thin \, $<eq:first-layer-distribution-reprint>

分布，其中第一层确定度规——输入的函数——由

$ G_(alpha_1 alpha_2)^(\( 1 \)) equiv C_b^(\( 1 \)) + C_W^(\( 1 \)) 1 / n_0 sum_(j = 1)^(n_0) x_(j \; alpha_1) x_(j \; alpha_2) thin . $<eq:first-layer-metric-reprint>

给出。特别地，@eq:first-layer-distribution-reprint 指数中的二次作用量表明神经元之间没有相互作用。这使我们能把第一层可观测量的期望因子化为每个神经元各自的高斯积分。

初始化时第一层 NTK 更加平凡，可以直接从 NTK 的原始定义 @eq:nth-layer-sum-definition 读出：代入导数 @eq:same-layer-derivatives 并记住识别 $sigma_(i \; alpha)^(\( 0 \)) = x_(i \; alpha)$：

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 1 \)) = delta_(i_1 i_2) [lambda_b^(\( 1 \)) + lambda_W^(\( 1 \)) (1 / n_0 sum_(j = 1)^(n_0) x_(j \; alpha_1) x_(j \; alpha_2))] equiv delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( 1 \)) thin . $<eq:NTHinitial>

像第一层度规一样，第一层 NTK 完全确定——因此方程右边没有帽子——并在神经元指标上对角。回忆我们在 @sec:gd 中关于 NTK 非对角分量的阐述，这特别意味着对单层网络，某个神经元捕捉的特征不能影响任何其他神经元上另一个特征的梯度下降更新。

最后，回忆我们在 @sec:MLP_distribution 中关于确定性分布的讨论，第一层预激活与第一层 NTK 的联合分布可以写成

$ p #h(-0.17em) (z^(\( 1 \)) \, hat(H)^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) product_(\( i_1 i_2 \) \, \( alpha_1 alpha_2 \)) delta #h(-0.17em) (hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 1 \)) - delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( 1 \))) thin \, $

其中狄拉克 δ 函数的乘积遍及所有神经元指标和样本指标对。正如第一层预激活分布在无限宽极限下代表更深层那样，这个第一层联合分布在无限宽极限下也代表更深层联合分布：预激活分布恰好高斯，NTK 分布完全确定，且二者无关联，即一旦数据集固定它们统计独立。

== 第二层：涨落的 NTK
<sec:second-layer-fluctuating-NTK>
现在让我们看有限宽修正如何在第二层修正这幅图景。

回忆 @sec:second-layer-non-gaussian：第二层预激活由

$ z_(i \; alpha)^(\( 2 \)) = b_i^(\( 2 \)) + sum_(j = 1)^(n_1) W_(i j)^(\( 2 \)) sigma_(j \; alpha)^(\( 1 \)) thin . $<eq:second-layer-preactivations-reprint>

给出。对第一层预激活 $z^(\( 1 \))$ 作边缘化后，第一层预激活的相关涨落导致第二层不同神经元之间的非平凡相互作用。在 $1 \/ n_1$ 的领头非平凡阶，这导致第二层预激活具有四次作用量 @eq:second-layer-quartic-action-in-SD-subsubsection 的近高斯分布，其中领头非高斯性由非零连通四点关联函数捕捉。

至于 NTK，看其前向方程 @eq:NTH-recursion-without-expectation 并回忆第一层 NTK 是确定的 @eq:NTHinitial，我们看到第二层 NTK 由

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) = delta_(i_1 i_2) #h(-0.17em) [lambda_b^(\( 2 \)) + lambda_W^(\( 2 \)) (1 / n_1 sum_(j = 1)^(n_1) sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \)))] + sum_(j = 1)^(n_1) W_(i_1 j)^(\( 2 \)) W_(i_2 j)^(\( 2 \)) thin sigma_(j \; alpha_1)^(' thin \( 1 \)) sigma_(j \; alpha_2)^(' thin \( 1 \)) thin H_(alpha_1 alpha_2)^(\( 1 \)) thin . $<eq:NTK-second-stochastic>

给出。这个第二层 NTK 依赖两组随机变量，权重 $W_(i j)^(\( 2 \))$ 和第一层预激活 $z_(i \; alpha)^(\( 1 \))$，因此它涨落。

为计算其均值，对 @eq:NTK-second-stochastic 取期望，得到

$  & bb(E) [hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \))]\
= & delta_(i_1 i_2) #h(-0.17em) [lambda_b^(\( 2 \)) + lambda_W^(\( 2 \)) (1 / n_1 sum_(j = 1)^(n_1) bb(E) [sigma_(j \; alpha_1)^(\( 1 \)) sigma_(j \; alpha_2)^(\( 1 \))])] thin + sum_(j = 1)^(n_1) bb(E) [W_(i_1 j)^(\( 2 \)) W_(i_2 j)^(\( 2 \))] bb(E) [sigma_(j \; alpha_1)^(' thin \( 1 \)) sigma_(j \; alpha_2)^(' thin \( 1 \))] H_(alpha_1 alpha_2)^(\( 1 \)) thin\
= & delta_(i_1 i_2) [lambda_b^(\( 2 \)) + lambda_W^(\( 2 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) + C_W^(\( 2 \)) ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( 1 \))) H_(alpha_1 alpha_2)^(\( 1 \))]\
equiv & delta_(i_1 i_2) thin H_(alpha_1 alpha_2)^(\( 2 \)) thin . $<eq:NTK-second-mean>

这里第二行中递归项的期望因子化，因为第二层权重 $W_(i j)^(\( 2 \))$ 与第一层预激活统计独立。此外第三行我们回忆了 @eq:two-activations-Gauss，其中展示两点关联函数可表达为每个神经元各自的高斯期望，方差由第一层度规 $G^(\( 1 \))$ 给出。#footnote[注意 @eq:two-activations-Gauss 周围的逻辑无论高斯期望是激活还是激活的导数都一样。换句话说，对第一层预激活我们也有 $bb(E) [sigma_(j \; alpha_1)^(' thin \( 1 \)) sigma_(j \; alpha_2)^(' thin \( 1 \))] = ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( 1 \)))$。] 进一步检查答案 @eq:NTK-second-mean，我们看到第二层 NTK 的均值在其神经元指标上对角。此外，我们分离出编码样本依赖的部分，并通过去掉帽子来符号化它，因为它是一个均值而非随机变量。

现在，让我们计算方差。首先，通过通常的分解定义第二层 NTK 涨落：

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) equiv delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( 2 \)) + accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) thin \, $

于是该涨落大小的期望决定协方差：

$ bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] = bb(E) [hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] - bb(E) [hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \))] bb(E) [hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] thin . $

代入第二层随机 NTK 的表达式 @eq:NTK-second-stochastic，并利用第二层权重与第一层预激活的独立性，我们得到一个看起来复杂的结果：

$  & bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] thin\
= & 1 / n_1 delta_(i_1 i_2) delta_(i_3 i_4) #scale(x: 300%, y: 300%)[{] (lambda_W^(\( 2 \)))^2 #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) #scale(x: 180%, y: 180%)[\]] thin\
 & quad quad quad quad quad + C_W^(\( 2 \)) H_(alpha_1 alpha_2)^(\( 1 \)) lambda_W^(\( 2 \)) [⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \)))] thin\
 & quad quad quad quad quad + lambda_W^(\( 2 \)) C_W^(\( 2 \)) H_(alpha_3 alpha_4)^(\( 1 \)) [⟨sigma_(alpha_1) sigma_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \)))] thin\
 & quad quad quad quad quad + (C_W^(\( 2 \)))^2 H_(alpha_1 alpha_2)^(\( 1 \)) H_(alpha_3 alpha_4)^(\( 1 \)) [⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \)))] #scale(x: 300%, y: 300%)[}] thin\
 & + 1 / n_1 (delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) (C_W^(\( 2 \)))^2 H_(alpha_1 alpha_2)^(\( 1 \)) H_(alpha_3 alpha_4)^(\( 1 \)) ⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) thin . $<eq:second-layer-ntk-pre-omega>

为得到这个表达式，我们不仅回忆了两点关联函数的 @eq:two-activations-Gauss，还回忆了 @eq:four-activations-one-neuron-Gauss 和 @eq:four-activations-two-neurons-Gauss 用于四点关联函数的不同配对；配对取决于所有激活都在同一神经元上还是分别在两个不同神经元上。如上面计算均值一样，这些四点关联函数的计算无论激活是否带导数都类似进行。

为帮助理解这个相当丑陋的表达式 @eq:second-layer-ntk-pre-omega，让我们先把第二层 NTK 方差分解为两类不同张量之和：

$  & bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( 2 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] thin\
equiv & 1 / n_1 [delta_(i_1 i_2) delta_(i_3 i_4) A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) + delta_(i_1 i_3) delta_(i_2 i_4) B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \)) + delta_(i_1 i_4) delta_(i_2 i_3) B_(alpha_1 alpha_4 alpha_2 alpha_3)^(\( 2 \))] thin . $<eq:NTH-variance-decomposition-second>

这个分解由 @eq:second-layer-ntk-pre-omega 中出现的克罗内克 δ 模式启发。接下来，通过与原始表达式 @eq:second-layer-ntk-pre-omega 比较，我们看到这些张量由

$ A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \)) = ⟨hat(Omega)_(alpha_1 alpha_2)^(\( 2 \)) hat(Omega)_(alpha_3 alpha_4)^(\( 2 \))⟩_(G^(\( 1 \))) - ⟨hat(Omega)_(alpha_1 alpha_2)^(\( 2 \))⟩_(G^(\( 1 \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( 2 \))⟩_(G^(\( 1 \))) thin \, $<eq:A-recursion-second>

$ B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \)) = (C_W^(\( 2 \)))^2 H_(alpha_1 alpha_2)^(\( 1 \)) H_(alpha_3 alpha_4)^(\( 1 \)) ⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) thin \, $<eq:B-recursion-second>

给出，其中第一行引入了一个辅助随机变量

$ hat(Omega)_(alpha_1 alpha_2)^(\( 2 \)) equiv lambda_W^(\( 2 \)) thin sigma_(alpha_1)^(\( 1 \)) sigma_(alpha_2)^(\( 1 \)) + C_W^(\( 2 \)) H_(alpha_1 alpha_2)^(\( 1 \)) thin sigma_(alpha_1)^(' thin \( 1 \)) sigma_(alpha_2)^(' thin \( 1 \)) thin \, $<eq:def-omega-without-neural-second>

以补救否则会非常长的表达式的丑陋。#footnote[注意 $A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( 2 \))$（@eq:A-recursion-second）具有与四点顶点 $V_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \))$ 相同的对称性。特别地，它在样本指标 $alpha_1 arrow.l.r alpha_2$、$alpha_3 arrow.l.r alpha_4$ 和 $\( alpha_1 alpha_2 \) arrow.l.r \( alpha_3 alpha_4 \)$ 的交换下对称，且这种对称性持续到更深层，参见 @eq:A-recursion。

现在，你可能会举手说 $B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \))$（@eq:B-recursion-second）也尊重相同对称性。这里是对的，但在更深层这种对称性会被破坏。一般而言——参见 @eq:B-recursion——$B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell \))$ 将在 $\( alpha_1 alpha_2 \) arrow.l.r \( alpha_3 alpha_4 \)$ 和 $\( alpha_1 alpha_3 \) arrow.l.r \( alpha_2 alpha_4 \)$ 下对称，但#emph[不]分别在 $alpha_1 arrow.l.r alpha_2$ 或 $alpha_3 arrow.l.r alpha_4$ 下对称。] 由 @eq:A-recursion-second 和 @eq:B-recursion-second 清楚看到这些张量是一阶的。结合 @eq:NTH-variance-decomposition-second，这反过来意味着第二层 NTK 方差在大宽度极限下被 $1 \/ n_1$ 压低。换句话说，第二层 NTK 在严格无限宽极限下是确定的，但从该极限退回时它按 @eq:NTH-variance-decomposition-second、@eq:A-recursion-second 和 @eq:B-recursion-second 涨落。

此外，在有限宽下第二层 NTK 不仅涨落，还与第二层预激活有非平凡互关联。这最终可追溯到这样一个事实：第二层预激活 @eq:second-layer-preactivations-reprint 与第二层 NTK @eq:NTK-second-stochastic 都是相同随机变量的函数：第二层权重 $W_(i j)^(\( 2 \))$ 和第一层预激活 $z_(i \; alpha)^(\( 1 \))$。

这种互关联可以类比计算 NTK 均值与方差的方式计算。代入第二层预激活定义 @eq:second-layer-preactivations-reprint 与第二层 NTK @eq:NTK-second-stochastic，再次利用第二层权重 $W_(i j)^(\( 2 \))$ 与第一层预激活 $z_(i \; alpha)^(\( 1 \))$ 的统计独立性，我们得到

$ bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) accent(Delta H, ̂)_(i_2 i_3 \; alpha_2 alpha_3)^(\( 2 \))] = 0 thin \, $<eq:unrolling-cross-first>

$ bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] = bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \)) hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] - bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \))] bb(E) [hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))] thin $<eq:unrolling-cross-second>

$ = 1 / n_1 delta_(i_1 i_2) delta_(i_3 i_4) #scale(x: 300%, y: 300%)[{] lambda_W^(\( 2 \)) C_W^(\( 2 \)) #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma_(alpha_3) sigma_(alpha_4)⟩_(G^(\( 1 \))) #scale(x: 180%, y: 180%)[\]] thin $

$ quad quad quad quad quad + (C_W^(\( 2 \)))^2 H_(alpha_3 alpha_4)^(\( 1 \)) #scale(x: 180%, y: 180%)[\[] ⟨sigma_(alpha_1) sigma_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) #scale(x: 180%, y: 180%)[\]] #scale(x: 300%, y: 300%)[}] thin $

$ + 1 / n_1 (delta_(i_1 i_3) delta_(i_2 i_4) + delta_(i_1 i_4) delta_(i_2 i_3)) (C_W^(\( 2 \)))^2 H_(alpha_3 alpha_4)^(\( 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) thin . $

这里如方差 @eq:second-layer-ntk-pre-omega 一样，我们回忆了适当推广的 @eq:two-activations-Gauss、@eq:four-activations-one-neuron-Gauss 和 @eq:four-activations-two-neurons-Gauss，用于两点与四点关联函数。因此，我们看到第二层预激活与第二层 NTK 之间互关联的第一个度量 @eq:unrolling-cross-first 消失，但第二个 @eq:unrolling-cross-second 在有限宽下非零。

为帮助深层分析，把这个互关联 @eq:unrolling-cross-second 分解为两个只含样本指标的张量会很方便，正如我们对 @eq:NTH-variance-decomposition-second 中的方差所做：

$  & bb(E) [z_(i_1 \; alpha_1)^(\( 2 \)) z_(i_2 \; alpha_2)^(\( 2 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( 2 \))]\
= & 1 / n_1 [delta_(i_1 i_2) delta_(i_3 i_4) D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( 2 \)) + delta_(i_1 i_3) delta_(i_2 i_4) F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \)) + delta_(i_1 i_4) delta_(i_2 i_3) F_(alpha_1 alpha_4 alpha_2 alpha_3)^(\( 2 \))] thin . $<eq:F-and-D-decomposition>

把这个分解与关联函数 @eq:unrolling-cross-second 的显式公式比较，我们可以识别这些张量的表达式：

$ D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( 2 \)) = C_W^(\( 2 \)) [⟨sigma_(alpha_1) sigma_(alpha_2) hat(Omega)_(alpha_3 alpha_4)^(\( 2 \))⟩_(G^(\( 1 \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( 1 \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( 2 \))⟩_(G^(\( 1 \)))] thin \, $<eq:D-recursion-second>

$ F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \)) = (C_W^(\( 2 \)))^2 H_(alpha_3 alpha_4)^(\( 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( 1 \))) thin \, $<eq:F-recursion-second>

其中我们也回忆了 @eq:def-omega-without-neural-second 中定义的随机张量 $hat(Omega)_(alpha_1 alpha_2)^(\( 2 \))$。#footnote[互关联张量 $D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( 2 \))$（@eq:D-recursion-second）——更一般地，更深层的 $D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( ell \))$（参见 @eq:D-recursion）——在样本指标 $alpha_1 arrow.l.r alpha_2$ 和 $alpha_3 arrow.l.r alpha_4$ 的交换下对称，但当然在 $\( alpha_1 alpha_2 \) arrow.l.r \( alpha_3 alpha_4 \)$ 下#emph[不]对称。另一张量 $F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( 2 \))$（@eq:F-recursion-second）在第二层尊重同样对称性，但在更深层完全没有对称性，参见 @eq:F-recursion。] 正如上面的 $A^(\( 2 \))$ 和 $B^(\( 2 \))$，$D^(\( 2 \))$ 和 $F^(\( 2 \))$ 都显明是一阶的。类似第二层 NTK 方差，这意味着互关联 @eq:F-and-D-decomposition 在大宽度极限下被 $1 \/ n_1$ 压低，在严格无限宽极限下消失。

总之，第二层预激活与第二层 NTK 的联合分布

$ p #h(-0.17em) (z^(\( 2 \)) \, hat(H)^(\( 2 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) thin \, $

在 $1 \/ n$ 展开的领头非平凡阶是#emph[近高斯分布]，具有 #emph[（i）] 不同神经元预激活之间的四次相互作用，#emph[（ii）] 涨落的 NTK，以及 #emph[（iii）] 预激活与 NTK 之间的互关联。所有这些有限宽效应对更深层都变得更复杂。

== 更深层：NTK 涨落的累积
<sec:deeper-layer-accumulation-NTK>
如同 @sec:first-layer-gaussian$thin parallel thin$@sec:first-layer-deterministic-NTK 和 @sec:second-layer-non-gaussian$thin parallel thin$@sec:second-layer-fluctuating-NTK 的情形，本节与 @sec:deeper-layer-accumulation 平行。在 @sec:deeper-layer-accumulation 中，我们通过考虑层间联合分布 $p #h(-0.17em) (z^(\( ell + 1 \)) \, z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 然后积分掉第 $ell$ 层预激活，研究了有限宽下预激活 $p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 的近高斯分布。特别地，由于对先前层预激活的相关依赖，预激活分布中的非高斯性随深度增加而累积，体现在跑动的四点顶点 $V^(\( ell \))$ 中。

同一机制使 NTK 涨落累积，放大 NTK 方差以及 NTK 与预激活之间的互关联。本节我们将推导 NTK 均值、NTK-预激活互关联和 NTK 方差的递归，它们共同确定 $1 \/ n$ 的领头非平凡阶第 $ell$ 层联合分布。下面是#emph[美好的旧式计算]，所以请削尖羽毛笔、铺开羊皮纸，并通知你的管家你今天余下时间需要清空日程。

=== 幕间：层间关联
<subsec:interlayer-interlude>
如果你有照相般的记忆，也许记得我们推导一般第 $\( ell + 1 \)$ 层预激活统计时——相比第二层统计——的主要复杂之处在于，第 $ell$ 层预激活分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$ 也非高斯，与第一层的高斯预激活分布不同。对这样的近高斯分布 $p #h(-0.17em) (z^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D))$，#emph[相互作用]意味着不同神经元 $i_1 eq.not i_2$ 的预激活可观测量之间存在非平凡#strong[层内关联]。具体地，依赖数据子样本 $cal(A)_1 \, cal(A)_2 subset cal(D)$ 的两个任意单神经元函数 $cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)^(\( ell \)))$ 和 $cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)^(\( ell \)))$ 的协方差由 @eq:general-covariance 给出，这里重印：

$  & upright("Cov") #h(-0.17em) [cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)^(\( ell \))) #h(-0.17em) \, thin cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)^(\( ell \)))] equiv bb(E) [cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)^(\( ell \))) cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)^(\( ell \)))] - bb(E) [cal(F) #h(-0.17em) (z_(i_1 \; cal(A)_1)^(\( ell \)))] bb(E) [cal(G) #h(-0.17em) (z_(i_2 \; cal(A)_2)^(\( ell \)))] thin\
= & #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(beta_1 \, dots.h \, beta_4 in cal(D)) #h(-0.17em) frac(1, 4 n_(ell - 1)) V_(\( ell \))^(\( beta_1 beta_2 \) \( beta_3 beta_4 \)) ⟨(z_(beta_1) z_(beta_2) - G_(beta_1 beta_2)^(\( ell \))) cal(F) #h(-0.17em) (z_(cal(A)_1))⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) ⟨(z_(beta_3) z_(beta_4) - G_(beta_3 beta_4)^(\( ell \))) cal(G) #h(-0.17em) (z_(cal(A)_2))⟩_(G^(\( ell \))) thin\
 & + O #h(-0.17em) (1 / n^2) thin . $<eq:general-covariance-reprint>

在这个重印中，我们隐含代入了大宽度领头表达式 @eq:two-point-match-general 和 @eq:four-point-match-general，分别用于二次耦合 $g_(\( ell \))$ 和四次耦合 $v_(\( ell \))$。我们还回忆了早已遗忘的随机变量协方差简写记号 @eq:C2，本节将明智地使用它。这个#emph[层内]公式很快会证明有用。

把视野扩大到预激活-NTK 联合分布 @eq:joint-preactivation-NTK，我们会遇到另一个复杂之处，来自形如

$ bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) cal(P) #h(-0.17em) (W^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin \, $<eq:abstract-interlayer-goal>

的#strong[#emph[层间]关联]，其中 $cal(O)$ 是第 $\( ell + 1 \)$ 层预激活的某个函数，$cal(P)$ 是第 $\( ell + 1 \)$ 层权重的多项式，$cal(Q)$ 是第 $ell$ 层预激活与第 $ell$ 层 NTK 的函数。例如，取 NTK-预激活互关联

$ bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \)) hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin $<eq:cross-general-ell-first-appearance>

并通过前向方程 @eq:NTH-recursion-without-expectation 展开 NTK，我们从方括号中的加性项得到形如 @eq:abstract-interlayer-goal 的层间关联（$cal(P) = 1$ 来自加性项），并从递归项得到同形层间关联（$cal(P) = W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \))$）。虽然对第二层计算这种期望足够简单，但对一般层有些微妙。

话虽如此，其实有一个相当巧妙的技巧，能把这类层间关联 @eq:abstract-interlayer-goal 归约为仅含第 $ell$ 层变量的期望。这类期望随后可用上面的#emph[层内]公式 @eq:general-covariance-reprint 计算。在深入深层分析之前，让我们先教你这一魔法。#footnote[由于 @ch:features 中会出现类似层间关联，我们的阐述将保持完全一般，而不是专门针对 NTK-预激活互关联 @eq:cross-general-ell-first-appearance。]

首先，利用期望定义与分布的条件结构，层间关联 @eq:abstract-interlayer-goal 可以表达为（省略所有指标）：

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) cal(P) #h(-0.17em) (W^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin\
= & integral d z^(\( ell \)) d hat(H)^(\( ell \)) p #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(D)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \))) thin\
 & quad times #scale(x: 300%, y: 300%)[\[] integral d b^(\( ell + 1 \)) d W^(\( ell + 1 \)) p #h(-0.17em) (b^(\( ell + 1 \))) p #h(-0.17em) (W^(\( ell + 1 \))) cal(P) #h(-0.17em) (W^(\( ell + 1 \))) thin\
 & quad quad quad times integral d z^(\( ell + 1 \)) p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] b^(\( ell + 1 \)) \, W^(\( ell + 1 \)) \, z^(\( ell \))) cal(O) #h(-0.17em) (z^(\( ell + 1 \))) #scale(x: 300%, y: 300%)[\]] thin . $<eq:decompose-interlayer>

我们的策略是#emph[积分掉]或边缘化第 $\( ell + 1 \)$ 层参数，以便把方括号中的对象表达为#emph[仅]含第 $ell$ 层变量的函数。这样，整个对象就成为我们已经知道如何处理的第 $ell$ 层期望。

其次，与其处理抽象多项式 $cal(P)$，让我们通过使用#emph[源项]为这些层间关联构造一个#emph[生成函数]：

$ cal(P) #h(-0.17em) (W^(\( ell + 1 \))) = e^(sum_(i \, j) cal(J)_(i j) W_(i j)^(\( ell + 1 \))) thin . $<eq:weighty-source>

回忆你预训练时代（@sec:Gauss）：像 @eq:weighty-source 这样的生成函数可用于计算形如 @eq:abstract-interlayer-goal、带有任意权重多项式插入 $W_(i j)^(\( ell + 1 \))$ 的期望。做法是对求值后的生成函数关于源 $cal(J)_(i j)$ 求导若干次，然后把源设为零。

现在带着我们对 $cal(P)$ 的选择 @eq:weighty-source，我们可以如下显式计算 @eq:decompose-interlayer 方括号中的表达式：#emph[（i）] 回忆偏置初始化分布 @eq:full-bias-initialization 和权重初始化分布 @eq:full-weights-initialization；#emph[（ii）] 回忆 @eq:deeper-layer-formal-expression-first-encounter：条件分布 $p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] b^(\( ell + 1 \)) \, W^(\( ell + 1 \)) \, z^(\( ell \)))$ 把 MLP 前向方程 @eq:forward-pass 编码为狄拉克 δ 函数；最后 #emph[（iii）] 回忆狄拉克 δ 函数的积分表示 @eq:integral-form-delta-function。合在一起，这给出如下积分集：

$  & integral [product_i frac(d b_i, sqrt(2 pi C_b^(\( ell + 1 \))))] [product_(i \, j) frac(d W_(i j), sqrt(2 pi C_W^(\( ell + 1 \)) \/ n_ell))] [product_(i \, alpha) frac(d Lambda_i^(med alpha) thin d z_(i \; alpha)^(\( ell + 1 \)), 2 pi)] cal(O) #h(-0.17em) (z^(\( ell + 1 \))) thin\
 & times exp #h(-0.17em) [- sum_i frac(b_i^2, 2 C_b^(\( ell + 1 \))) - sum_(i \, j) frac(n_ell W_(i j)^2, 2 C_W^(\( ell + 1 \))) + i sum_(i \, alpha) Lambda_i^(med alpha) (z_(i \; alpha)^(\( ell + 1 \)) - b_i - sum_j W_(i j) thin x_(j \; alpha)) + sum_(i \, j) cal(J)_(i j) W_(i j)] thin \, $

我们认出这就是我们在 @sec:first-layer-gaussian 中首次遇到的老牌#emph[Hubbard-Stratonovich 变换]。

接下来，正如我们在 @sec:first-layer-gaussian 和高中所学，我们可以关于偏置和权重#emph[配方]并把它们积分掉。与 @sec:first-layer-gaussian 中呈现的唯一实质偏离是，源项移动了权重的线性耦合：

$ - i W_(i j) sum_alpha Lambda_i^(med alpha) sigma_(j \; alpha)^(\( ell \)) arrow.r - i W_(i j) (sum_alpha Lambda_i^(med alpha) sigma_(j \; alpha)^(\( ell \)) + i cal(J)_(i j)) thin . $

完成这些高斯积分，我们得到

$  & integral #h(-0.17em) #h(-0.17em) [product_(i \, alpha) frac(d Lambda_i^(med alpha) thin d z_(i \; alpha)^(\( ell + 1 \)), 2 pi)] #h(-0.17em) cal(O) #h(-0.17em) (z^(\( ell + 1 \))) exp #h(-0.17em) #scale(x: 300%, y: 300%)[\[] #h(-0.17em) - #h(-0.17em) sum_(i \, alpha_1 \, alpha_2) Lambda_i^(med alpha_1) Lambda_i^(med alpha_2) (C_b^(\( ell + 1 \)) / 2 + frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_j sigma_(alpha_1 \; j)^(\( ell \)) sigma_(alpha_2 \; j)^(\( ell \))) thin\
 & quad quad quad quad quad quad quad quad + i sum_(i \, alpha) Lambda_i^(med alpha) (z_(i \; alpha)^(\( ell + 1 \)) - C_W^(\( ell + 1 \)) / n_ell sum_j cal(J)_(i j) sigma_(j \; alpha)^(\( ell \))) + frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_(i \, j) cal(J)_(i j)^2 #scale(x: 300%, y: 300%)[\]] thin . $

正如我们先前做 Hubbard-Stratonovich 变换 @eq:to-be-referenced-in-interlayer-part-far-ahead-in-the-future 一样，#emph[随机度规] @eq:general-stochastic-metric

$ hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \)) equiv C_b^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) thin \, $<eq:general-stochastic-metric-reprint>

出现在 Hubbard-Stratonovich 变量 $Lambda_i^(med alpha)$ 的二次项中，而线性项因预激活被减去量

$ hat(cal(M))_(i \; alpha) equiv C_W^(\( ell + 1 \)) (1 / n_ell sum_(j = 1)^(n_ell) cal(J)_(i j) sigma_(j \; alpha)^(\( ell \))) thin . $<eq:stochastic-mean>

而略微修改。对 Hubbard-Stratonovich 变量配方并积分掉它们，我们得到

$  & frac(exp #h(-0.17em) (frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_(i \, j) cal(J)_(i j)^2), sqrt(lr(|2 pi hat(G)^(\( ell + 1 \))|)^(n_(ell + 1)))) integral [product_(i \, alpha) d z_(i \; alpha)^(\( ell + 1 \))] cal(O) #h(-0.17em) (z^(\( ell + 1 \))) thin\
 & #h(2em) #h(2em) quad times exp #h(-0.17em) [- 1 / 2 sum_i sum_(alpha_1 \, alpha_2) hat(G)_(\( ell + 1 \))^(alpha_1 alpha_2) (z_(i \; alpha_1)^(\( ell + 1 \)) - hat(cal(M))_(i \; alpha_1)) (z_(i \; alpha_2)^(\( ell + 1 \)) - hat(cal(M))_(i \; alpha_2))] thin . $

忽略积分外的二次源因子 $cal(J)_(i j)^2$，这只是 $cal(O)$ 对第 $\( ell + 1 \)$ 层预激活分布的#emph[高斯期望]，均值为 $hat(cal(M))_(i \; alpha)$、方差为 $hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \))$。（确保记住我们的广义相对论约定：$hat(G)_(\( ell + 1 \))^(alpha_1 alpha_2)$ 是 $hat(G)_(alpha_1 alpha_2)^(\( ell + 1 \))$ 的逆。）

现在，让我们通过平移哑积分变量 $z_(i \; alpha)^(\( ell + 1 \)) arrow.r z_(i \; alpha)^(\( ell + 1 \)) + hat(cal(M))_(i \; alpha_1)$ 来补偿这个均值，得到用我们的#emph[零均值]高斯期望记号 @eq:many-neuron-gaussian-notation 表达的紧凑式子：

$ exp #h(-0.17em) (frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_(i \, j) cal(J)_(i j)^2) ⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)) + hat(cal(M)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) thin . $<eq:compact-stochastic-with-source>

把这个结果 @eq:compact-stochastic-with-source 代回层间关联 @eq:abstract-interlayer-goal，并代回均值平移 @eq:stochastic-mean，我们得到生成函数的简单公式：

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) e^(sum_(i \, j) cal(J)_(i j) W_(i j)^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin\
= & exp #h(-0.17em) (frac(C_W^(\( ell + 1 \)), 2 n_ell) sum_(i \, j) cal(J)_(i j)^2) bb(E) [⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨cal(O) #scale(x: 180%, y: 180%)[\(] z_(i \; alpha)^(\( ell + 1 \)) + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) cal(J)_(i j) sigma_(j \; alpha)^(\( ell \)) #scale(x: 180%, y: 180%)[\)]⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin . $<eq:master-weight-insertion>

在对第 $\( ell + 1 \)$ 层预激活 $z_(i \; alpha)^(\( ell + 1 \))$ 完成高斯期望之后——这在我们会遇到的所有具体应用中通常是平凡的——@eq:master-weight-insertion 中的期望只关于第 $ell$ 层变量。#footnote[回忆随机度规 $hat(G)^(\( ell + 1 \))$（@eq:general-stochastic-metric-reprint）只依赖第 $ell$ 层预激活。] 这就是我们想要的结果。

为看如何使用生成函数 @eq:master-weight-insertion，让我们算几个显式例子。首先考虑没有权重插入的情形。把源设为零 $cal(J)_(i j) = 0$，我们得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] = bb(E) [⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #scale(x: 180%, y: 180%)[\(] z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\)]⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin . $<eq:no-weight-insertion-general>

这个公式并不平凡，也不是我们以前知道的东西：这里我们看到相邻层预激活之间的关联，先通过计算第 $\( ell + 1 \)$ 层函数关于随机度规的高斯期望，再取所得第 $ell$ 层量的全期望得到。

接下来考虑两个权重插入。对生成函数 @eq:master-weight-insertion 关于源求导两次 $frac(d, d cal(J)_(i_3 j_3)) frac(d, d cal(J)_(i_4 j_4))$，然后把源设为零，我们得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin\
= & delta_(i_3 i_4) delta_(j_3 j_4) C_W^(\( ell + 1 \)) / n_ell bb(E) [⟨#h(-0.17em) ⟨cal(O)⟩ #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \)))] thin\
 & quad quad + (C_W^(\( ell + 1 \)) / n_ell)^2 sum_(beta_3 \, beta_4 \, gamma_3 \, gamma_4) bb(E) #scale(x: 300%, y: 300%)[\[] ⟨#h(-0.17em) #h(-0.17em) ⟨(z_(i_3 \; beta_3)^(\( ell + 1 \)) z_(i_4 \; beta_4)^(\( ell + 1 \)) - delta_(i_3 i_4) hat(G)_(beta_3 beta_4)^(\( ell + 1 \))) cal(O)⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad times hat(G)_(\( ell + 1 \))^(beta_3 gamma_3) hat(G)_(\( ell + 1 \))^(beta_4 gamma_4) sigma_(j_3 \; gamma_3)^(\( ell \)) sigma_(j_4 \; gamma_4)^(\( ell \)) cal(Q) #h(-0.17em) (z^(\( ell \)) \, hat(H)^(\( ell \))) #scale(x: 300%, y: 300%)[\]] thin . $<eq:two-weight-insertions-general>

这里我们用分部积分把导数换成一个投影：

$ ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨frac(partial^2 cal(O), partial z_(i_3 \; gamma_3)^(\( ell + 1 \)) partial z_(i_4 \; gamma_4)^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) = sum_(beta_3 \, beta_4) hat(G)_(\( ell + 1 \))^(beta_3 gamma_3) hat(G)_(\( ell + 1 \))^(beta_4 gamma_4) ⟨#h(-0.17em) #h(-0.17em) ⟨(z_(i_3 \; beta_3)^(\( ell + 1 \)) z_(i_4 \; beta_4)^(\( ell + 1 \)) - delta_(i_3 i_4) hat(G)_(beta_3 beta_4)^(\( ell + 1 \))) cal(O)⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) thin . $

直观上，@eq:two-weight-insertions-general 中的第一项来自与两个权重插入形成威克收缩，第二项来自两对威克收缩，每一对都在一个插入权重与隐藏在 $cal(O)$ 中 $z^(\( ell + 1 \))$ 里的权重之间。

这样，回忆了#emph[层内]公式 @eq:general-covariance-reprint，并导出了#emph[层间]公式 @eq:no-weight-insertion-general 和 @eq:two-weight-insertions-general 之后，我们就准备好递归分析更深层中 NTK 与预激活的联合统计了。幕间到此结束。

=== NTK 均值
<subsec:NTKmean>
对随机 NTK 前向方程 @eq:NTH-recursion-without-expectation 取期望，我们得到

$ bb(E) [hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \))] = & delta_(i_1 i_2) [lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))])] thin\
 & + delta_(i_1 i_2) C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha_1 alpha_2)^(\( ell \))] thin \, $<eq:NTK-mean-pre-recursion>

其中如现在所熟悉的，第二行用了第 $\( ell + 1 \)$ 层权重与第 $ell$ 层预激活的独立性，然后立即计算权重期望。我们立即看到，NTK 均值在任意网络深度下都在神经元指标上对角。

既然如此，让我们把第 $ell$ 层 NTK 分解为均值与涨落：

$ hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) equiv delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( ell \)) + accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) thin \, $<eq:NTK-fluc-decomposition>

其中我们把第 $ell$ 层 NTK 均值记为 $delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( ell \))$。和之前一样，我们分离出均值中编码样本依赖的部分，并去掉帽子来符号化它。把这个分解代入 NTK 均值表达式 @eq:NTK-mean-pre-recursion，我们看到第 $\( ell + 1 \)$ 层均值服从递归

$ H_(alpha_1 alpha_2)^(\( ell + 1 \)) = & lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) #h(-0.17em) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))]) + C_W^(\( ell + 1 \)) H_(alpha_1 alpha_2)^(\( ell \)) #h(-0.17em) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \))]) thin\
 & + C_W^(\( ell + 1 \)) #h(-0.17em) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \))]) thin \, $<eq:NTK-mean-recursion-with-E>

它同时依赖前一层 $ell$ 的均值和涨落。

在 $1 \/ n$ 的领头阶，@eq:NTK-mean-recursion-with-E 右边前两个期望由高斯期望给出：

$ bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] = ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin \, $<eq:ntk-mean-gaussian-1>

$ bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \))] = ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin . $<eq:ntk-mean-gaussian-2>

为看出这一点，注意第一个期望只是领头高斯贡献 @eq:two-activations-deep，其中非高斯耦合 $v$ 按 @eq:four-point-match-general 被 $tilde.op 1 \/ n$ 压低；第二个期望的计算与第一个完全相同，无论激活是否带导数。同时，@eq:NTK-mean-recursion-with-E 第二行最后的期望涉及 NTK-预激活互关联，它在大宽度极限下也被压低：

$ bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \))] = O #h(-0.17em) (1 / n) thin . $<eq:ntk-mean-cross-leading>

我们将在下一小节的 @eq:most-general 中很快证明这一点。

汇集这些领头贡献，NTK 均值递归简化为

$ H_(alpha_1 alpha_2)^(\( ell + 1 \)) = & lambda_b^(\( ell + 1 \)) + lambda_W^(\( ell + 1 \)) ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) + C_W^(\( ell + 1 \)) ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( ell \))) H_(alpha_1 alpha_2)^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $<eq:NTHmean_final>

如果你有在书上作标记的习惯，不妨在这个公式周围画个框。

=== NTK-预激活互关联
<subsec:NTK-cross>
接下来，让我们计算非常一般形式的互关联期望

$ bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) thin accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin . $<eq:cross-general>

例如，设 $cal(O) = z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \))$ 给出基本互关联 @eq:cross-general-ell-first-appearance，而设 $cal(O) = sigma_(i_1 \; alpha_1)^(' thin \( ell \)) sigma_(i_2 \; alpha_2)^(' thin \( ell \))$ 给出刚刚出现在（然后立即从）NTK 均值递归中消失的次领头互关联 @eq:ntk-mean-cross-leading。

首先，简单地把 NTK 前向方程 @eq:NTH-recursion-without-expectation 代入互关联 @eq:cross-general，得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] = upright("Cov") #h(-0.17em) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) \, thin hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin\
= & delta_(i_3 i_4) thin lambda_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) {bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) sigma_(j \; alpha_3)^(\( ell \)) sigma_(j \; alpha_4)^(\( ell \))] - bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \)))] bb(E) [sigma_(j \; alpha_3)^(\( ell \)) sigma_(j \; alpha_4)^(\( ell \))]} thin\
 & + sum_(j_3 \, j_4 = 1)^(n_ell) #scale(x: 180%, y: 180%)[{] bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \)) sigma_(j_3 \; alpha_3)^(' thin \( ell \)) sigma_(j_4 \; alpha_4)^(' thin \( ell \)) hat(H)_(j_3 j_4 \; alpha_3 alpha_4)^(\( ell \))] thin\
 & quad quad quad quad - bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \)))] bb(E) [W_(i_3 j_3)^(\( ell + 1 \)) W_(i_4 j_4)^(\( ell + 1 \))] bb(E) [sigma_(j_3 \; alpha_3)^(' thin \( ell \)) sigma_(j_4 \; alpha_4)^(' thin \( ell \)) hat(H)_(j_3 j_4 \; alpha_3 alpha_4)^(\( ell \))] #scale(x: 180%, y: 180%)[}] thin . $<eq:cross-general-reexpress>

现在把刚导出的层间公式 @eq:no-weight-insertion-general 和 @eq:two-weight-insertions-general 用上，这个互关联变为

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell + 1 \))) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin\
= & delta_(i_3 i_4) lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) thin bb(E) [⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) accent(Delta G, ̂)_(alpha_3 alpha_4)^(\( ell + 1 \))] thin\
 & + delta_(i_3 i_4) C_W^(\( ell + 1 \)) / n_ell sum_(j = 1)^(n_ell) #scale(x: 180%, y: 180%)[{] bb(E) [⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \)) hat(H)_(j j \; alpha_3 alpha_4)^(\( ell \))] thin\
 & quad quad quad quad quad quad quad quad - bb(E) [⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \)))] bb(E) [sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \)) hat(H)_(j j \; alpha_3 alpha_4)^(\( ell \))] #scale(x: 180%, y: 180%)[}] thin\
 & + (C_W^(\( ell + 1 \)) / n_ell)^2 sum_(j_3 \, j_4 = 1)^(n_ell) sum_(beta_3 \, beta_4 \, gamma_3 \, gamma_4) bb(E) #scale(x: 300%, y: 300%)[\[] ⟨#h(-0.17em) #h(-0.17em) ⟨(z_(i_3 \; beta_3)^(\( ell + 1 \)) z_(i_4 \; beta_4)^(\( ell + 1 \)) - delta_(i_3 i_4) hat(G)_(beta_3 beta_4)^(\( ell + 1 \))) cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) thin\
 & quad quad quad quad quad quad quad quad quad quad quad quad quad quad times hat(G)_(\( ell + 1 \))^(beta_3 gamma_3) hat(G)_(\( ell + 1 \))^(beta_4 gamma_4) sigma_(j_3 \; gamma_3)^(\( ell \)) sigma_(j_4 \; gamma_4)^(\( ell \)) sigma_(j_3 \; alpha_3)^(' thin \( ell \)) sigma_(j_4 \; alpha_4)^(' thin \( ell \)) hat(H)_(j_3 j_4 \; alpha_3 alpha_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]] thin . $<eq:cross-general-reexpress-II>

这里对第一项，我们还回忆了度规涨落的定义 @eq:metric-fluctuation-general-layer。从这个一般表达式，我们已经可以学到两条重要教训。

第一，设 $cal(O) = z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \))$，我们得到第 $\( ell + 1 \)$ 层基本互关联用第 $ell$ 层变量表达的式子：

$  & bb(E) [z_(i_1 \; alpha_1)^(\( ell + 1 \)) z_(i_2 \; alpha_2)^(\( ell + 1 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin\
= & delta_(i_1 i_2) delta_(i_3 i_4) {lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) accent(Delta G, ̂)_(alpha_3 alpha_4)^(\( ell + 1 \))] + C_W^(\( ell + 1 \)) 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \)) hat(H)_(j j \; alpha_3 alpha_4)^(\( ell \))]} thin\
 & + delta_(i_1 i_3) delta_(i_2 i_4) (C_W^(\( ell + 1 \)) / n_ell)^2 sum_(j \, k = 1)^(n_ell) bb(E) #scale(x: 300%, y: 300%)[\[] sigma_(j \; alpha_1)^(\( ell \)) sigma_(k \; alpha_2)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(j k \; alpha_3 alpha_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]] thin\
 & + delta_(i_1 i_4) delta_(i_2 i_3) (C_W^(\( ell + 1 \)) / n_ell)^2 sum_(j \, k = 1)^(n_ell) bb(E) #scale(x: 300%, y: 300%)[\[] sigma_(j \; alpha_2)^(\( ell \)) sigma_(k \; alpha_1)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(j k \; alpha_3 alpha_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]] thin\
equiv & 1 / n_ell [delta_(i_1 i_2) delta_(i_3 i_4) D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( ell + 1 \)) + delta_(i_1 i_3) delta_(i_2 i_4) F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) + delta_(i_1 i_4) delta_(i_2 i_3) F_(alpha_1 alpha_4 alpha_2 alpha_3)^(\( ell + 1 \))] thin \, $<eq:D-F-decomposition-general-layer>

其中最后一行我们把互关联分解为两个只含样本指标的张量，正如对第二层在 @eq:F-and-D-decomposition 中所做。令第一表达式等于第二表达式，我们看到这些张量由以下第 $ell$ 层期望定义：

$ 1 / n_ell D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( ell + 1 \)) equiv lambda_W^(\( ell + 1 \)) / C_W^(\( ell + 1 \)) thin bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) accent(Delta G, ̂)_(alpha_3 alpha_4)^(\( ell + 1 \))] thin $<eq:D-recursion-almost-there>

$ + C_W^(\( ell + 1 \)) (1 / n_ell sum_(j = 1)^(n_ell) bb(E) [accent(Delta G, ̂)_(alpha_1 alpha_2)^(\( ell + 1 \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \)) hat(H)_(j j \; alpha_3 alpha_4)^(\( ell \))]) thin \, $

$ 1 / n_ell F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) equiv (C_W^(\( ell + 1 \)))^2 (1 / n_ell^2 sum_(j \, k = 1)^(n_ell) bb(E) #scale(x: 300%, y: 300%)[\[] sigma_(j \; alpha_1)^(\( ell \)) sigma_(k \; alpha_2)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(j k \; alpha_3 alpha_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]]) thin . $<eq:F-recursion-almost-there>

我们将在揭示第二条教训后回到计算最后两个表达式——从而导出两个互关联张量的递归。

第二，我们可以再次从一般互关联 @eq:cross-general-reexpress-II 出发，把计算进一步推进到 $1 \/ n$ 的领头阶。关键步骤是微扰展开高斯期望——正如我们在使用 Schwinger-Dyson 方程 @eq:stochastic-metric-inversion 之前展开随机高斯分布 @eq:second-layer-stochastic-exponential 那样——得到

$  & ⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(hat(G)^(\( ell + 1 \))) thin\
= & ⟨#h(-0.17em) #h(-0.17em) ⟨cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell + 1 \))) thin\
 & + 1 / 2 #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨sum_m (z_(m \; beta_1)^(\( ell + 1 \)) z_(m \; beta_2)^(\( ell + 1 \)) - G_(beta_1 beta_2)^(\( ell + 1 \))) cal(O) #h(-0.17em) (z^(\( ell + 1 \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell + 1 \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) G_(\( ell + 1 \))^(beta_1 gamma_1) G_(\( ell + 1 \))^(beta_2 gamma_2) accent(Delta G, ̂)_(gamma_1 gamma_2)^(\( ell + 1 \)) #h(-0.17em) #h(-0.17em) #h(-0.17em) + O #h(-0.17em) (Delta^2) thin . $<eq:SD-again>

把它代回 @eq:cross-general-reexpress-II，拣出（领头阶）各部分，并利用定义 @eq:D-recursion-almost-there 和 @eq:F-recursion-almost-there，我们得到

$  & bb(E) [cal(O) #h(-0.17em) (z^(\( ell \))) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell \))] thin\
= & delta_(i_3 i_4) 1 / n_(ell - 1) [1 / 2 #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) ⟨#h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨sum_(m = 1)^(n_ell) (z_(m \; beta_1)^(\( ell \)) z_(m \; beta_2)^(\( ell \)) - G_(beta_1 beta_2)^(\( ell \))) cal(O) #h(-0.17em) (z^(\( ell \)))⟩ #h(-0.17em) #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2)] D_(gamma_1 gamma_2 alpha_3 alpha_4)^(\( ell \)) thin\
 & thin thin thin + 1 / n_(ell - 1) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) ⟨#h(-0.17em) #h(-0.17em) ⟨(z_(i_3 \; beta_1)^(\( ell \)) z_(i_4 \; beta_2)^(\( ell \)) - delta_(i_3 i_4) G_(beta_1 beta_2)^(\( ell \))) cal(O) #h(-0.17em) (z^(\( ell \)))⟩ #h(-0.17em) #h(-0.17em)⟩_(G^(\( ell \))) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) F_(gamma_1 alpha_3 gamma_2 alpha_4)^(\( ell \)) thin\
 & thin thin thin + O #h(-0.17em) (1 / n^2) thin thin \, $<eq:most-general>

其中我们为了方便后续代入，也把所有地方的#emph[层指标]重新标记为 $\( ell + 1 \) arrow.r ell$。#footnote[你可能担心 @eq:most-general 中第一个高斯期望内的求和 $sum_(m = 1)^(n_ell)$。然而由于高斯因子化，只要可观测量 $cal(O)$ 只依赖有限个神经元，这个期望就保持一阶。] 这个结果表明这些更一般的互关联由与基本互关联 @eq:D-F-decomposition-general-layer 相同的张量 $D^(\( ell \))$ 和 $F^(\( ell \))$ 支配。如果我们找到并解出 $D^(\( ell \))$ 和 $F^(\( ell \))$ 的递归，确实就能计算所有互关联。接下来我们就转向这一任务。

==== $D$ 递归
<d-recursion>
从 $D^(\( ell + 1 \))$ 的表达式 @eq:D-recursion-almost-there 出发，代入随机度规定义 @eq:general-stochastic-metric-reprint，我们得到

$ D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( ell + 1 \)) = & C_W^(\( ell + 1 \)) 1 / n_ell sum_(j \, k = 1)^(n_ell) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin lambda_W^(\( ell + 1 \)) sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \)) + C_W^(\( ell + 1 \)) H_(alpha_3 alpha_4)^(\( ell \)) sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] thin\
 & + (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j \, k = 1)^(n_ell) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] + O #h(-0.17em) (1 / n) thin \, $<eq:D-all-pieces>

其中我们再次把第 $ell$ 层 NTK 分解为均值与涨落部分。我们看到这里有两类项：单个神经元 $j = k$ 上的协方差和神经元对 $j eq.not k$ 之间的协方差。

对 $j = k$ 的单神经元贡献，在领头阶，我们得到与第二层 @eq:D-recursion-second 相同的贡献#footnote[次领头 $O #h(-0.17em) (1 \/ n)$ 部分既包括来自分布非高斯部分的贡献，也包括来自前一层的互关联贡献。]

$ C_W^(\( ell + 1 \)) [⟨sigma_(alpha_1) sigma_(alpha_2) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \)))] + O #h(-0.17em) (1 / n) thin . $<eq:D-piece1>

这里辅助随机矩阵 $hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))$ 定义为

$ hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \)) equiv lambda_W^(\( ell + 1 \)) sigma_(alpha_1)^(\( ell \)) sigma_(alpha_2)^(\( ell \)) + C_W^(\( ell + 1 \)) H_(alpha_1 alpha_2)^(\( ell \)) sigma_(alpha_1)^(' thin \( ell \)) sigma_(alpha_2)^(' thin \( ell \)) thin \, $<eq:def-omega-without-neural>

它简单地推广了第二层定义 @eq:def-omega-without-neural-second。提醒一下，无帽矩阵 $H_(alpha_1 alpha_2)^(\( ell \))$ 是 NTK 均值，它不是随机变量，可以安全地移到高斯期望 $⟨dot.op⟩_(G^(\( ell \)))$ 外。这意味着作为随机变量，$hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))$ 只依赖第 $ell$ 层预激活。

接下来，对 @eq:D-all-pieces 中 $j eq.not k$ 的神经元对贡献，第一项可由层内公式 @eq:general-covariance-reprint 计算，给出

$ frac(n_ell, 4 n_(ell - 1)) C_W^(\( ell + 1 \)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(gamma_1 \, gamma_2 \, gamma_3 \, gamma_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( gamma_1 gamma_2 \) \( gamma_3 gamma_4 \)) #h(-0.17em) ⟨(#h(-0.17em) z_(gamma_1) z_(gamma_2) #h(-0.17em) - #h(-0.17em) G_(gamma_1 gamma_2)^(\( ell \)) #h(-0.17em)) sigma_(alpha_1) sigma_(alpha_2) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) ⟨(#h(-0.17em) z_(gamma_3) z_(gamma_4) #h(-0.17em) - #h(-0.17em) G_(gamma_3 gamma_4)^(\( ell \)) #h(-0.17em)) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \)) #h(-0.17em)⟩_(G^(\( ell \))) thin . $

同时，第二项中的协方差可以展开为

$  & upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] thin\
= & bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] - bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \))] bb(E) [sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] thin\
= & frac(1, 2 n_(ell - 1)) #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨(#h(-0.17em) z_(beta_1) z_(beta_2) #h(-0.17em) - #h(-0.17em) G_(beta_1 beta_2)^(\( ell \)) #h(-0.17em)) sigma_(alpha_1) sigma_(alpha_2) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) #h(-0.17em) #h(-0.17em) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) D_(gamma_1 gamma_2 alpha_3 alpha_4)^(\( ell \)) #h(-0.17em) + O #h(-0.17em) (1 / n^2) thin #h(-0.17em) \, $<eq:how-to-unroll>

其中最后一行分别对可观测量 $cal(O) = sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))$ 和 $cal(O) = sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))$ 使用了互关联公式 @eq:most-general。把这些贡献与第一块 @eq:D-piece1 结合，我们得到所需递归：

$  & D_(alpha_1 alpha_2 alpha_3 alpha_4)^(\( ell + 1 \)) thin\
= & C_W^(\( ell + 1 \)) (⟨sigma_(alpha_1) sigma_(alpha_2) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) - ⟨sigma_(alpha_1) sigma_(alpha_2)⟩_(G^(\( ell \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \)))) thin\
 & + frac(n_ell, 4 n_(ell - 1)) C_W^(\( ell + 1 \)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(gamma_1 \, gamma_2 \, gamma_3 \, gamma_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( gamma_1 gamma_2 \) \( gamma_3 gamma_4 \)) #h(-0.17em) ⟨(#h(-0.17em) z_(gamma_1) z_(gamma_2) #h(-0.17em) - #h(-0.17em) G_(gamma_1 gamma_2)^(\( ell \)) #h(-0.17em)) sigma_(alpha_1) sigma_(alpha_2) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) ⟨(#h(-0.17em) z_(gamma_3) z_(gamma_4) #h(-0.17em) - #h(-0.17em) G_(gamma_3 gamma_4)^(\( ell \)) #h(-0.17em)) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \)) #h(-0.17em)⟩_(G^(\( ell \))) thin\
 & + frac(n_ell, 2 n_(ell - 1)) #h(-0.17em) (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) D_(gamma_1 gamma_2 alpha_3 alpha_4)^(\( ell \)) #h(-0.17em) ⟨(#h(-0.17em) z_(beta_1) z_(beta_2) #h(-0.17em) - #h(-0.17em) G_(beta_1 beta_2)^(\( ell \)) #h(-0.17em)) sigma_(alpha_1) sigma_(alpha_2) #h(-0.17em)⟩_(G^(\( ell \))) #h(-0.17em) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) #h(-0.17em) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) thin\
 & + O #h(-0.17em) (1 / n) thin . $<eq:D-recursion>

有趣的是，我们看到在领头阶，第 $\( ell + 1 \)$ 层 $D$ 型互关联混合了第 $ell$ 层的 $D$ 型关联与四点顶点 $V^(\( ell \))$，但不与 $F$ 型互关联或 NTK 方差的任何部分混合。

==== $F$ 递归
<f-recursion>
从 $F^(\( ell + 1 \))$ 的表达式 @eq:F-recursion-almost-there 出发并把 NTK 分解为均值与涨落，我们得到

$ F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) = & (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_2)^(\( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \))] H_(alpha_3 alpha_4)^(\( ell \)) thin\
 & + (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j \, k = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_2)^(\( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin . $

在领头阶，第一项简单地变成单神经元高斯期望；第二项可用互关联公式 @eq:most-general 计算，其中 $j = k$ 的对角求和是 $O #h(-0.17em) (1 \/ n)$ 阶可以忽略，而 $j eq.not k$ 的非对角求和给出涉及 $F^(\( ell \))$ 的项。合在一起，这给出

$ F_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) = & (C_W^(\( ell + 1 \)))^2 ⟨sigma_(alpha_1) sigma_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) H_(alpha_3 alpha_4)^(\( ell \)) thin\
 & + n_ell / n_(ell - 1) (C_W^(\( ell + 1 \)))^2 #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) ⟨sigma_(alpha_1) sigma'_(alpha_3) z_(beta_1)⟩_(G^(\( ell \))) ⟨sigma_(alpha_2) sigma'_(alpha_4) z_(beta_2)⟩_(G^(\( ell \))) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) thin F_(gamma_1 alpha_3 gamma_2 alpha_4)^(\( ell \)) thin\
 & + O #h(-0.17em) (1 / n) thin . $<eq:F-recursion>

与之前的 $D$ 递归一样，第一项出现在第二层 $F^(\( 2 \))$（@eq:F-recursion-second）中，而第二项是前一层有涨落 NTK $ell$ 的直接结果。此外，我们看到在领头阶 $F$ 型互关联完全不与我们的其他有限宽张量混合。

最后，在讨论 NTK 方差之前，我们指出 $D^(\( ell \))$ 和 $F^(\( ell \))$ 的递归——加上来自 NTK 确定的第一层的初始条件 $D^(\( 1 \)) = F^(\( 1 \)) = 0$——确保它们都保持一阶。鉴于把互关联分解为这些张量 @eq:D-F-decomposition-general-layer 中的因子 $1 \/ n_ell$，以及由互关联公式 @eq:most-general 概括的“第二条教训”，这意味着任何以及所有互关联在 $1 \/ n$ 展开中都被压低，并在严格无限宽极限下恒为零。

=== NTK 方差
<subsec:NTHvariance>
现在让我们终于#emph[斩杀野兽]——NTK 方差。与 NTK-预激活互关联类似，更深层的 NTK 方差计算不同于第二层计算，因为前一层有非平凡层内关联 @eq:general-covariance-reprint，而且 NTK 涨落 @eq:NTK-fluc-decomposition。

NTK 方差由 NTK 涨落的期望大小给出：

$  & bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] = upright("Cov") #h(-0.17em) [hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \)) \, thin hat(H)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))] thin . $<eq:NTHvR_primitive_before>

开始计算时，让我们把 NTK 前向方程 @eq:NTH-recursion-without-expectation 代入这个定义表达式，然后积分掉权重 $W^(\( ell + 1 \))$；这很容易，因为它们是独立随机变量。虽然项很多，但代数大多直接：

$  & bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell + 1 \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell + 1 \))]\
= & delta_(i_1 i_2) delta_(i_3 i_4) 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) #scale(x: 300%, y: 300%)[{] (lambda_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad quad quad + (lambda_W^(\( ell + 1 \))) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(k k \; alpha_3 alpha_4)^(\( ell \))]\
 & quad quad quad quad quad quad + (lambda_W^(\( ell + 1 \))) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad quad quad + (C_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha_1 alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(k k \; alpha_3 alpha_4)^(\( ell \))] #scale(x: 300%, y: 300%)[}]\
 & + delta_(i_1 i_3) delta_(i_2 i_4) (C_W^(\( ell + 1 \)))^2 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) hat(H)_(j k \; alpha_1 alpha_2)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(j k \; alpha_3 alpha_4)^(\( ell \))]\
 & + delta_(i_1 i_4) delta_(i_2 i_3) (C_W^(\( ell + 1 \)))^2 1 / n_ell^2 sum_(j \, k = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) hat(H)_(j k \; alpha_1 alpha_2)^(\( ell \)) sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \)) hat(H)_(k j \; alpha_3 alpha_4)^(\( ell \))] thin . $<eq:NTHvR_primitive>

在得到最后三项时，你应该对四个 $W^(\( ell + 1 \))$ 的两个威克收缩对作了三种不同配对：一种在同一个 NTK 内的配对，两种跨 NTK 的配对。

检查 @eq:NTHvR_primitive 中克罗内克 δ 的神经元指标模式，提示我们再次把 NTK 方差分解为两个张量：

$  & bb(E) [accent(Delta H, ̂)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(i_3 i_4 \; alpha_3 alpha_4)^(\( ell \))] thin\
equiv & 1 / n_(ell - 1) [delta_(i_1 i_2) delta_(i_3 i_4) A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \)) + delta_(i_1 i_3) delta_(i_2 i_4) B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell \)) + delta_(i_1 i_4) delta_(i_2 i_3) B_(alpha_1 alpha_4 alpha_2 alpha_3)^(\( ell \))] thin \, $<eq:NTH-variance-decomposition>

正如先前对第二层在 @eq:NTH-variance-decomposition-second 中所做。这里提出因子 $1 \/ n_(ell - 1)$ 是预期总方差将为 $O \( 1 \/ n \)$，正如第二层那样。现在你可以把这个参数化看作拟设；我们很快将递归证明当网络宽度增加时 $A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \))$ 和 $B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell \))$ 保持一阶。

现在，让我们推导 $A^(\( ell \))$ 和 $B^(\( ell \))$ 的层递归。

==== $B$ 递归
<b-recursion>
我们从更简单的 $B$ 递归开始。考虑 @eq:NTHvR_primitive 并带着分解 @eq:NTH-variance-decomposition，我们看到 $B^(\( ell + 1 \))$ 由以下第 $ell$ 层期望给出：

$ B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) = (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j \, k = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) hat(H)_(j k \; alpha_1 alpha_2)^(\( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin . $<eq:Bstart>

如现在应已熟悉的，@eq:Bstart 中的双求和分成两类项，对角项（$j = k$）和非对角项（$j eq.not k$）。

对对角的，领头的贡献来自 NTK 均值：

$  & (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j = 1)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(j \; alpha_4)^(' thin \( ell \))] H_(alpha_1 alpha_2)^(\( ell \)) H_(alpha_3 alpha_4)^(\( ell \)) + O #h(-0.17em) (1 / n) thin\
= & (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) H_(alpha_1 alpha_2)^(\( ell \)) H_(alpha_3 alpha_4)^(\( ell \)) + O #h(-0.17em) (1 / n) thin \, $<eq:NTHvariance_piece1>

这类似于我们在第二层 @eq:B-recursion-second 中发现的。#footnote[再次，次领头 $O #h(-0.17em) (1 \/ n)$ 部分既包括来自非高斯分布的贡献，也包括来自前一层的互关联贡献。]

对 @eq:Bstart 非对角部分，NTK 均值消失，领头贡献来自 NTK 涨落：

$  & (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j \, k = 1\
j eq.not k)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin . $<eq:NTHvariance_piece2_first_line>

由于其中已有两个 NTK 涨落，这个期望已是 $O #h(-0.17em) (Delta^2)$，因此忽略 $O #h(-0.17em) (Delta^3)$ 阶更高关联，我们有

$  & bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin\
= & bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] + O #h(-0.17em) (1 / n^2) thin \, $<eq:the-most-subtle>

其中这种因子化的详细解释在本脚注中给出。#footnote[更详细地说，你可以把这里的做法看作将 $sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))$ 分离为均值 $bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))]$ 和涨落，并且——由于期望已包含两个涨落 $accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))$——后者涨落部分贡献 $O #h(-0.17em) (Delta^3)$，因而可以忽略。

另一种详细看法是，把这个期望 @eq:the-most-subtle 看作三个随机变量 $sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))$、$accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \))$ 和 $accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))$ 的关联函数，并把它分解为一点与两点关联函数：

$  & bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin\
= & bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin\
 & + bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin\
 & + bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] thin\
 & + bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \))] + O #h(-0.17em) (1 / n^2) thin \, $<eq:correlator-paradise>

其中 $O #h(-0.17em) (1 \/ n^2)$ 部分包含分解的连通部分。由于 NTK 涨落均值为零，在此阶只有第二项存活。] 然后，使用 NTK 方差的分解 @eq:NTH-variance-decomposition 以及类似于 @eq:four-activations-different-deep-connected 的逻辑计算非对角激活的四点关联函数，我们得到

$  & (C_W^(\( ell + 1 \)))^2 1 / n_ell sum_(j \, k = 1\
j eq.not k)^(n_ell) bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(k \; alpha_2)^(' thin \( ell \)) sigma_(j \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] bb(E) [accent(Delta H, ̂)_(j k \; alpha_1 alpha_2)^(\( ell \)) accent(Delta H, ̂)_(j k \; alpha_3 alpha_4)^(\( ell \))] + O #h(-0.17em) (1 / n) thin\
= & (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(alpha_1) sigma'_(alpha_3)⟩_(G^(\( ell \))) ⟨sigma'_(alpha_2) sigma'_(alpha_4)⟩_(G^(\( ell \))) n_ell / n_(ell - 1) B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $<eq:NTHvariance_piece2>

把对角贡献 @eq:NTHvariance_piece1 和非对角贡献 @eq:NTHvariance_piece2 都代回 @eq:Bstart，我们得到 $B$ 递归：

$ B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell + 1 \)) & = (C_W^(\( ell + 1 \)))^2 #scale(x: 300%, y: 300%)[\[] ⟨sigma'_(alpha_1) sigma'_(alpha_2) sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) H_(alpha_1 alpha_2)^(\( ell \)) H_(alpha_3 alpha_4)^(\( ell \))\
 & med med med med med med med med med med med med med med med med med + (n_ell / n_(ell - 1)) ⟨sigma'_(alpha_1) sigma'_(alpha_3)⟩_(G^(\( ell \))) ⟨sigma'_(alpha_2) sigma'_(alpha_4)⟩_(G^(\( ell \))) B_(alpha_1 alpha_3 alpha_2 alpha_4)^(\( ell \)) #scale(x: 300%, y: 300%)[\]] + O #h(-0.17em) (1 / n) thin . $<eq:B-recursion>

如所承诺的，我们递归看到 $B^(\( ell \))$ 是一阶量。此外注意在领头阶这个 $B$ 型 NTK 方差不与任何其他有限宽张量混合。

==== $A$ 递归
<a-recursion>
现在让我们确定 $A$ 递归。再次令 NTK 方差表达式 @eq:NTHvR_primitive 等于 $A \/ B$ 分解 @eq:NTH-variance-decomposition，我们看到 $A^(\( ell + 1 \))$ 由以下第 $ell$ 层协方差给出：

$ A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) = & 1 / n_ell sum_(j \, k = 1)^(n_ell) #scale(x: 300%, y: 300%)[{] (lambda_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad + lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(k k \; alpha_3 alpha_4)^(\( ell \))]\
 & quad quad quad quad + lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad + (C_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) hat(H)_(j j \; alpha_1 alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) hat(H)_(k k \; alpha_3 alpha_4)^(\( ell \))] #scale(x: 300%, y: 300%)[}] thin . $<eq:A-recursion-mid-point>

如我们之前多次看到的，我们的方法是将 @eq:A-recursion-mid-point 中的双求和分成两类项：单个神经元上的对角项（$j = k$）和神经元对上的非对角项（$j eq.not k$）。

正如 $B$ 递归情形，$j = k$ 的对角部分领头贡献来自 NTK 均值，并与我们对第二层 @eq:A-recursion-second 的发现一致：

$ ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \)) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) - ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))⟩_(G^(\( ell \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) + O #h(-0.17em) (1 / n) thin \, $<eq:NTHA-piece1>

其中辅助随机张量 $hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))$ 的定义在 @eq:def-omega-without-neural 中给出。#footnote[再一次，次领头 $O #h(-0.17em) (1 \/ n)$ 部分既包括来自非高斯分布的贡献，也包括来自前一层的互关联贡献，#emph[还]现在包括来自前一层 NTK 方差的贡献。]

这留下 @eq:A-recursion-mid-point 中 $j eq.not k$ 的非对角部分。这里既有来自 NTK 均值的领头贡献，也有来自 NTK 涨落的领头贡献。来自均值的贡献通过替换 $hat(H)_(i_1 i_2 \; alpha_1 alpha_2)^(\( ell \)) arrow.r delta_(i_1 i_2) H_(alpha_1 alpha_2)^(\( ell \))$ 给出：

$  & 1 / n_ell sum_(j \, k = 1\
j eq.not k)^(n_ell) #scale(x: 300%, y: 300%)[{] (lambda_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad + lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)) H_(alpha_3 alpha_4)^(\( ell \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))]\
 & quad quad quad quad + lambda_W^(\( ell + 1 \)) C_W^(\( ell + 1 \)) H_(alpha_1 alpha_2)^(\( ell \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))]\
 & quad quad quad quad + (C_W^(\( ell + 1 \)))^2 H_(alpha_1 alpha_2)^(\( ell \)) H_(alpha_3 alpha_4)^(\( ell \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] #scale(x: 300%, y: 300%)[}] . $<eq:A-recursion-mean>

这四个协方差都可以用层内公式 @eq:general-covariance-reprint 计算。经过一点代数，在领头阶给出

$  & frac(n_ell, 4 n_(ell - 1)) sum_(gamma_1 \, gamma_2 \, gamma_3 \, gamma_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( gamma_1 gamma_2 \) \( gamma_3 gamma_4 \)) ⟨(z_(gamma_1) z_(gamma_2) - G_(gamma_1 gamma_2)^(\( ell \))) hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))⟩_(G^(\( ell \))) ⟨(z_(gamma_3) z_(gamma_4) - G_(gamma_3 gamma_4)^(\( ell \))) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) thin $<eq:NTHA-piece2>

其中我们再次利用了 $hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))$（@eq:def-omega-without-neural）的定义。

最后，剩下来自 NTK 涨落的非对角贡献，若极详细地写出来，由

$  & 1 / n_ell sum_(j \, k = 1\
j eq.not k)^(n_ell) #scale(x: 300%, y: 300%)[{] (lambda_W^(\( ell + 1 \))) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(\( ell \)) sigma_(j \; alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] thin\
 & quad quad quad quad + (lambda_W^(\( ell + 1 \))) C_W^(\( ell + 1 \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(\( ell \)) sigma_(k \; alpha_4)^(\( ell \))] thin\
 & quad quad quad quad + (C_W^(\( ell + 1 \)))^2 H_(alpha_1 alpha_2)^(\( ell \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] thin\
 & quad quad quad quad + (C_W^(\( ell + 1 \)))^2 H_(alpha_3 alpha_4)^(\( ell \)) upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \))] thin\
 & quad quad quad quad + (C_W^(\( ell + 1 \)))^2 upright("Cov") #h(-0.17em) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \)) \, thin sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] #scale(x: 300%, y: 300%)[}] thin . $<eq:A-recursion-rest>

给出。涉及两个 NTK 涨落的最后一项可以类似我们为 $B$ 递归在 @eq:the-most-subtle 中计算这类项的方式来算，#footnote[这与之前 @eq:the-most-subtle 的 $B$ 版本唯一不同在于，这里我们计算的是协方差，因此要减去项

$ bb(E) [sigma_(j \; alpha_1)^(' thin \( ell \)) sigma_(j \; alpha_2)^(' thin \( ell \)) accent(Delta H, ̂)_(j j \; alpha_1 alpha_2)^(\( ell \))] bb(E) [sigma_(k \; alpha_3)^(' thin \( ell \)) sigma_(k \; alpha_4)^(' thin \( ell \)) accent(Delta H, ̂)_(k k \; alpha_3 alpha_4)^(\( ell \))] $

然而该项是 $O #h(-0.17em) (1 \/ n^2)$ 阶，因而可以忽略。] 这里给出

$ (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( ell \))) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) n_ell / n_(ell - 1) A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \)) + O #h(-0.17em) (1 / n) thin . $<eq:NTHA-piece3>

@eq:A-recursion-rest 中剩下只有单个 NTK 涨落的四个协方差，结构与 @eq:how-to-unroll 相同，因此细节留给你和你的羊皮纸卷。

此时，让我们回顾 $A^(\( ell + 1 \))$ 表达式的全部组成部分：我们有对角贡献 @eq:NTHA-piece1；非对角贡献包括来自 NTK 均值的 @eq:NTHA-piece2、来自两个 NTK 涨落协方差的 @eq:NTHA-piece3，以及来自羊皮纸上四个协方差的贡献。汇集这些组成部分，我们得到 $A$ 递归：

$  & A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell + 1 \)) thin\
= & ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \)) hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) - ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \))⟩_(G^(\( ell \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \))⟩_(G^(\( ell \))) thin\
 & + frac(n_ell, 4 n_(ell - 1)) #h(-0.17em) sum_(gamma_1 \, gamma_2 \, gamma_3 \, gamma_4) #h(-0.17em) #h(-0.17em) #h(-0.17em) V_(\( ell \))^(\( gamma_1 gamma_2 \) \( gamma_3 gamma_4 \)) ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \)) (z_(gamma_1) z_(gamma_2) - G_(gamma_1 gamma_2)^(\( ell \)))⟩_(G^(\( ell \))) ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \)) (z_(gamma_3) z_(gamma_4) - G_(gamma_3 gamma_4)^(\( ell \)))⟩_(G^(\( ell \))) thin\
 & + n_ell / n_(ell - 1) (C_W^(\( ell + 1 \)))^2 ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( ell \))) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) A_(\( alpha_1 alpha_2 \) \( alpha_3 alpha_4 \))^(\( ell \)) thin thin\
 & + n_ell / n_(ell - 1) C_W^(\( ell + 1 \)) / 2 #h(-0.17em) #h(-0.17em) #h(-0.17em) sum_(beta_1 \, beta_2 \, gamma_1 \, gamma_2) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #scale(x: 180%, y: 180%)[\[] ⟨hat(Omega)_(alpha_1 alpha_2)^(\( ell + 1 \)) (z_(beta_1) z_(beta_2) - G_(beta_1 beta_2)^(\( ell \)))⟩_(G^(\( ell \))) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) D_(gamma_1 gamma_2 alpha_3 alpha_4)^(\( ell \)) ⟨sigma'_(alpha_3) sigma'_(alpha_4)⟩_(G^(\( ell \))) thin\
 & quad quad quad quad quad quad quad quad + ⟨hat(Omega)_(alpha_3 alpha_4)^(\( ell + 1 \)) (z_(beta_1) z_(beta_2) - G_(beta_1 beta_2)^(\( ell \)))⟩_(G^(\( ell \))) G_(\( ell \))^(beta_1 gamma_1) G_(\( ell \))^(beta_2 gamma_2) D_(gamma_1 gamma_2 alpha_1 alpha_2)^(\( ell \)) ⟨sigma'_(alpha_1) sigma'_(alpha_2)⟩_(G^(\( ell \))) #scale(x: 180%, y: 180%)[\]] thin\
 & + O #h(-0.17em) (1 / n) thin . $<eq:A-recursion>

如所承诺的，我们递归看到 $A^(\( ell \))$ 是一阶量。此外我们饶有兴趣地注意到，在领头阶，第 $\( ell + 1 \)$ 层 NTK 方差的这个 $A$ 型贡献与第 $ell$ 层的四点顶点 $V^(\( ell \))$ 和互关联 $D^(\( ell \))$ 混合，但不与 $B^(\( ell \))$ 或 $F^(\( ell \))$ 混合。

这就完成了我们对 NTK-预激活联合分布所有有限宽效应的分析；领头 NTK-预激活互关联和 NTK 方差都按 $tilde.op 1 \/ n$ 在大宽度展开中标度，并在无限宽极限下消失。#footnote[回忆我们在 @sec:MLP_distribution 脚注 @footnote:self-average 中的讨论，这意味着 NTK 在严格无限宽极限下#emph[自平均]；在此极限下，任何网络参数实例中 NTK 的特定值都是固定的，等于系综均值。] 这些量足以完全刻画基于梯度学习的领头有限宽效应。
