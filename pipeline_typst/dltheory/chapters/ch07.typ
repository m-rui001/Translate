= 基于梯度的学习
<ch:training>
#block[
当然，这就像说力学教科书中出现的牛顿第二定律 $F = m a$ 只是你所指“力”的定义。严格说来那是对的，但我们生活在一个隐含承诺的图景中：当有人写下它时……他们会给出力的定律，而不是说，给出涉及位置的第 17 阶时间导数的某个量的定律。

Sidney Coleman，在其 Dirac 讲座“面对面的量子力学” \[56\] 中。

]
上一章我们讨论了作为学习算法的贝叶斯推断，它自然来自我们对初始化时网络的研究。从描述具有参数——权重与偏置——的神经网络架构开始，我们积分掉这些参数，得到作为层和输入样本函数的预激活 $z^(\( ell \)) \( x \)$ 的分布，其中特别包括输出分布 $p #h(-0.17em) (z^(\( L \)) \( x \))$。这被解释为这类模型系综上的#emph[先验分布]，然后我们解释了贝叶斯规则逻辑如何让我们把先验演化为以观测数据为条件的#emph[后验分布]。尽管贝叶斯推断在理论上优雅，但其朴素实现随着条件化数据样本数增长很快在计算上变得不可处理。

退一步看，这个设置其实有点奇怪。一旦算出输出分布，实际网络本身就被丢弃了，参数早已被积分掉。由于贝叶斯推断只关心模型的输出分布，推断的起点其实可以是任何模型系综，因为它完全不是为神经网络量身定制的。那么为什么要费尽周折从神经网络模型开始？我们甚至怎么知道这些模型一开始就是好的抽象？

深度神经网络令人兴奋，因为它们工作得出奇地好。我们知道这一点，因为实践中这类网络被显式#emph[训练]并用于完成有用任务。最常见地，学习通过基于梯度的优化过程——例如#emph[梯度下降]——反复更新模型参数而发生。

特别地，基于梯度的学习算法可以通过优化一个直接比较网络输出 $f \( x \; theta \) equiv z^(\( L \)) \( x \)$ 与某个期望结果或#emph[标签]的辅助#emph[损失]函数，高效处理大量训练数据。这一优化过程只从初始化分布中采样一组网络参数，产生一个为感兴趣任务训练好的单一网络，而不是完整网络系综。这样，基于梯度学习以其数据效率和易扩展性弥补了无法表达预测信心——由于缺少系综——的不足。

由于梯度下降涉及对模型参数作显式更新，第一步是把它们带回来（从变量被积分掉后去的无论什么地方）。在监督学习中，模型参数的调整正比于函数逼近误差乘以模型输出关于参数的梯度。这一分解促使我们研究#emph[神经正切核]（NTK）。#footnote[NTK 最早由 Jacot #emph[等人] \[57\] 在无限宽网络语境中的开创性工作里识别出来。] 简言之，NTK 是一类哈密顿量，每当用梯度下降优化给函数逼近打分的辅助损失时，它控制可观测量的训练动力学。正如我们在 @ch:NTHb、@ch:features 和 @ch:eot 中详述的，理解给定神经网络架构的 NTK，将使我们能有效描述该模型的基于梯度学习。

本章中，我们在 @sec:supervised-learning 简短介绍监督学习，然后在 @sec:gd 讨论梯度下降，非常一般地关注 NTK 如何在监督学习中出现。下一章，我们将利用在 @ch:ngp 中用过的同样逐层 RG 流技术，把 NTK 纳入我们的深度学习有效理论。

== 监督学习
<sec:supervised-learning>
神经网络擅长的最基本建模任务之一称为#strong[监督学习]。给定#strong[数据分布] $p \( x \, y \) = p \( y \| x \) p \( x \)$，目标是对给定输入 $x$ 预测#strong[标签] $y$，其中输入-标签对从该分布联合采样。#footnote[在本节中，我们省略输入 $x_delta$、标签 $y_delta$ 和模型输出 $z (x_delta \; theta)$ 上的#emph[向量指标]，而常保留#emph[样本指标] $delta in cal(D)$。] 准确地说，模型试图学习条件分布 $p \( y \| x \)$，所得模型有时称为#strong[判别模型]。在计算机视觉的一个典型例子中，我们可能想按手写数字“$3$”的字面值 $y_delta =$ `3` 来#strong[分类]其图像 $x_delta$。或者，对自然语言处理例子，给定包含单词 $x_delta =$ `cat` 的句子，我们可能想识别词性为 $y_delta =$ `noun`。 #emph[概率模型]对分布 $p \( y \| x \)$ 学得越好，就越能准确地对新输入样本 $x$ 预测真实标签 $y$。生成这些数据集一般需要人类标注者给输入打标签，因此得名监督学习。

在这个设置中，监督学习模型输出预测 $z \( x_delta \; theta \)$。这个记号强调模型输出既是输入 $x_delta$ 的函数，也是某些可调参数 $theta$ 的函数。这在神经网络函数逼近语境中应当已经熟悉，其中模型参数由偏置和权重组成。

正如 @sec:MLP_distribution 中讨论的，模型参数从参数上的易采样先验分布中抽取，在基于梯度学习语境中也称为#emph[初始化分布]。重要的是，这个参数分布对数据分布一无所知。因此，为使模型作出好预测，其参数需要以某种方式调整。确实，这只是我们在 @sec:MLP_intro 中讨论的函数逼近的一个具体应用，其中被逼近的函数是条件分布 $p \( y \| x \)$。

在我们理解如何调整或#emph[拟合]模型参数之前，需要理解所谓作出好预测是什么意思。我们希望对于从数据分布 $p \( x \, y \)$ 采样的典型输入 $x_delta$ 和标签 $y_delta$，模型输出 $z \( x_delta \; theta \)$ 平均而言尽可能接近标签 $y_delta$。为衡量这种接近程度，对一个预测-标签对需要定义辅助#emph[目标函数]或#strong[损失]

$ cal(L) #scale(x: 180%, y: 180%)[\(] z \( x_delta \; theta \) \, thin y_delta #scale(x: 180%, y: 180%)[\)] thin \, $<eq:loss-per-example>

它具有性质：$z \( x_delta \; theta \)$ 越接近 $y_delta$，函数值越低。损失的一个非常直观选择是#emph[MSE 损失] @eq:MSE-loss-preview：

$ cal(L)_(upright("MSE")) #scale(x: 180%, y: 180%)[\(] z \( x_delta \; theta \) \, thin y_delta #scale(x: 180%, y: 180%)[\)] equiv 1 / 2 #scale(x: 180%, y: 180%)[\[] z \( x_delta \; theta \) - y_delta #scale(x: 180%, y: 180%)[\]]^2 thin \, $<eq:MSE-loss>

它显然具有所需性质，不过这并不是深度学习中最常见的选择。损失的具体形式对本章余下部分无关紧要。

有了损失函数，训练目标是调整模型参数，以对尽可能多的输入-标签对最小化损失。理想地，我们想最小化在整个数据分布上平均的损失：

$ bb(E) [cal(L) \( theta \)] = integral d x d y thin p \( x \, y \) thin cal(L) #scale(x: 180%, y: 180%)[\(] z \( x \; theta \) \, thin y #scale(x: 180%, y: 180%)[\)] thin . $<eq:entireloss>

但由于我们几乎从不知道数据分布 $p \( x \, y \)$ 的解析形式，实践中这需要采样无穷多个输入-标签对。作为整个损失 @eq:entireloss 的替代，我们采样大但有限数量的对 $\( x_(tilde(alpha)) \, y_(tilde(alpha)) \)_(tilde(alpha) in cal(A))$，并试图最小化

$ cal(L)_(cal(A)) \( theta \) equiv sum_(tilde(alpha) in cal(A)) cal(L) #scale(x: 180%, y: 180%)[\(] z \( x_(tilde(alpha)) \; theta \) \, thin y_(tilde(alpha)) #scale(x: 180%, y: 180%)[\)] thin . $<eq:training-loss>

这组样本 $cal(A)$ 称为#strong[训练集]，损失估计 @eq:training-loss 称为#strong[训练损失]；这里我们也从 @ch:bayesian-inference 继承了训练集 $tilde(alpha) in cal(A)$ 中输入使用顶部带波浪的 alpha 的样本指标记号，同时把一般输入记为无装饰的 delta $delta in cal(D)$，很快我们还将用顶部带点的 beta 表示#emph[测试集] $dot(beta) in cal(B)$ 中的输入。#footnote[注意我们对训练损失 @eq:training-loss 的定义与期望损失 @eq:entireloss 的定义有些出入。特别地，期望损失是#emph[强度的]，而训练损失是#emph[广延的]，随训练集 $N_(cal(A)) equiv \| cal(A) \|$ 大小线性增长。后一选择与我们在 @subsec:ForIO 中把该损失首次定义为 MLE 作为贝叶斯模型拟合近似方法语境下的 @eq:MSE-loss-preview 一致。在那里，损失的广延性按贝叶斯框架是自然的：随着观测到的输入-输出对数量 $N_(cal(A))$ 增加，我们希望似然支配先验。因此，我们将自然遵循这一约定。（你也可能更准确地把广延损失 @eq:MSE-loss-preview 称为 #emph[#strike[平均]平方误差]。）不过从非贝叶斯视角，通常习惯把训练损失定义为

$ cal(L)_(cal(A)) \( theta \) equiv frac(1, \| cal(A) \|) sum_(tilde(alpha) in cal(A)) cal(L) #scale(x: 180%, y: 180%)[\(] z \( x_(tilde(alpha)) \; theta \) \, thin y_(tilde(alpha)) #scale(x: 180%, y: 180%)[\)] thin \, $<eq:training-loss-intense>

它更好地对应期望损失 @eq:entireloss。由于在基于梯度学习语境中整体归一化总可以被吸收到下一节将引入的全局学习率 $eta$ 的重定义中，我们看到后一定义 @eq:training-loss-intense 的唯一优势是损失与其名称更好地对应。] 为训练模型，我们试图找到最小化训练损失的模型参数配置：

$ theta^star.op = "arg min"_theta cal(L)_(cal(A)) \( theta \) = "arg min"_theta [sum_(tilde(alpha) in cal(A)) cal(L) #scale(x: 180%, y: 180%)[\(] z \( x_(tilde(alpha)) \; theta \) \, thin y_(tilde(alpha)) #scale(x: 180%, y: 180%)[\)]] thin . $<eq:supervised-learning-criterion>

下一节我们将介绍梯度下降算法作为实现这一目标的方式。

把最小化训练损失 @eq:training-loss 设为优化问题后，重要的是记住监督学习的真正目标是在 @eq:entireloss 意义上最小化整个数据分布上的损失。换句话说，问题不是模型能否记住训练集中所有输入-标签对，而是它能否把预测泛化到训练时未见的额外输入-标签对。于是人们可能担心训练集在对数据分布的采样上是否有#emph[偏置]，或者某组特定样本是否有高#emph[方差]。

为显式评估模型的这个#strong[泛化]性质，通常留出一组单独的输入-标签样本 $\( x_(dot(beta)) \, y_(dot(beta)) \)_(dot(beta) in cal(B))$——称为#strong[测试集]——只在训练完成后用于评估模型。在训练集 $cal(A)$ 代表完整数据分布 $p \( x \, y \)$ 的程度上，减小训练损失通常会减小由测试损失 $cal(L)_(cal(B))$ 估计的整个损失 @eq:entireloss。我们将在 @ch:NTHb 中直接处理这一问题。

== 梯度下降与函数逼近
<sec:gd>
考虑训练损失最小化 @eq:supervised-learning-criterion，我们看到学习是一个复杂优化问题。完全朴素地说，为求函数极值，微积分指示我们对训练损失求导，并找出使所得表达式为零的宗量值：

$ 0 = frac(d cal(L)_(cal(A)), d theta_mu) #scale(x: 300%, y: 300%)[\|]_(theta = theta^star.op) thin . $<eq:gradient-vanishing-mind>

遗憾的是这个方程只在特殊情形下可精确求解，例如当损失关于模型参数是二次的。实践者通常不试图解析求极小值，而是采用迭代过程使损失越来越接近极小值。

#strong[梯度下降]就是这样一种方法，可用于最小化训练损失 @eq:training-loss 这样的非平凡函数，因此它是模型拟合的自然候选。该算法计算损失的梯度，并沿梯度的（负）方向迭代更新模型参数：

$ theta_mu \( t + 1 \) = theta_mu \( t \) - eta frac(d cal(L)_(cal(A)), d theta_mu) #scale(x: 300%, y: 300%)[\|]_(theta_mu = theta_mu \( t \)) thin \, $<eq:gd-update>

其中 $t$ 记录迭代训练过程中的步数，按惯例 $t = 0$ 是初始化点。这里 $eta$ 是正的#strong[训练超参数]，称为#strong[学习率]，控制在#emph[参数空间]中迈出的步长有多大。注意梯度下降的计算代价随数据集 $cal(A)$ 大小线性增长，因为只需计算每个样本的梯度然后相加。

对足够小的学习率，更新 @eq:gd-update 保证会减小训练损失 $cal(L)_(cal(A))$。为看出这一点，让我们在当前参数值 $theta \( t \)$ 附近泰勒展开训练损失，并计算作一次更新后损失的变化：

$ Delta cal(L)_(cal(A)) equiv cal(L)_(cal(A)) #scale(x: 180%, y: 180%)[\(] theta \( t + 1 \) #scale(x: 180%, y: 180%)[\)] - cal(L)_(cal(A)) #scale(x: 180%, y: 180%)[\(] theta \( t \) #scale(x: 180%, y: 180%)[\)] = - eta sum_mu (frac(d cal(L)_(cal(A)), d theta_mu))^2 #scale(x: 300%, y: 300%)[\|]_(theta = theta \( t \)) + O \( eta^2 \) thin . $<eq:gd-decreases-loss>

作为一列平方的负和，它严格为负。很典型地，迭代这些更新最终会达到（至少）训练损失的局部极小值。实践中，梯度下降算法的各种小变体负责了深度学习中几乎全部训练与优化。#footnote[特别地，最流行的学习算法是#strong[随机梯度下降]（SGD）。SGD 使用如下形式的更新：

$ theta_mu \( t + 1 \) = theta_mu \( t \) - eta frac(d cal(L)_(cal(S)_t), d theta_mu) #scale(x: 300%, y: 300%)[\|]_(theta_mu = theta_mu \( t \)) thin \, $<eq:sgd-update>

其中 $cal(S)_t$ 是训练集的子集，$cal(S)_t subset cal(A)$。每个子集 $cal(S)_t$ 称为#emph[小批量]或#strong[批次]。训练随后按#strong[轮次]（epoch）组织，即对训练集的一次完整遍历。通常，每轮中训练集被#emph[随机]划分为等大的子集，然后依次用这些子集估计梯度。

这个算法的优势是双重的：#emph[（i）] 训练的计算代价现在随集合 $cal(S)_t$ 的固定大小标度，而不是随整个训练集 $cal(A)$ 大小标度；#emph[（ii）] SGD 被认为比梯度下降有更好的泛化性质。不过，我们关于梯度下降所说的几乎所有内容也适用于随机梯度下降。]

==== 张量梯度下降
<tensorial-gradient-descent>
在其中一种变体中，我们可以通过把更新 @eq:gd-update 修改为

$ theta_mu \( t + 1 \) = theta_mu \( t \) - eta sum_nu lambda_(mu nu) frac(d cal(L)_(cal(A)), d theta_nu) #scale(x: 300%, y: 300%)[\|]_(theta = theta \( t \)) thin \, $<eq:gd-update-lambda>

来定义更一般的算法家族，其中张量 $lambda_(mu nu)$ 是参数空间上的#strong[学习率张量]；原始梯度下降更新 @eq:gd-update 是取张量为克罗内克 δ $lambda_(mu nu) = delta_(mu nu)$ 的特例。原梯度下降 @eq:gd-update 中我们有一个全局学习率 $eta$，而张量梯度下降 @eq:gd-update-lambda 中我们可以自由地分别指定梯度第 $nu$ 个分量 $d cal(L)_(cal(A)) \/ d theta_nu$ 如何通过张量 $lambda_(mu nu)$ 贡献到第 $theta_mu$ 个参数 $mu$ 的更新。用广义更新 @eq:gd-update-lambda 重复 @eq:gd-decreases-loss 中在 $eta$ 上的同样泰勒展开，我们得到

$ Delta cal(L)_(cal(A)) = - eta sum_(mu \, nu) lambda_(mu nu) frac(d cal(L)_(cal(A)), d theta_mu) frac(d cal(L)_(cal(A)), d theta_nu) + O \( eta^2 \) thin \, $<eq:change-in-loss-lambda>

表明只要学习率张量 $lambda_(mu nu)$ 是半正定矩阵，对足够小的学习率训练损失再次几乎必然下降。

==== 神经正切核
<sec:nth>
迄今我们关于梯度下降所说的一切同样可应用于任何函数的优化。不过，在函数逼近语境中还有额外结构：优化目标是模型输出的函数。

为利用这一结构，首先注意由链式法则，损失的梯度可以表达为

$ frac(d cal(L)_(cal(A)), d theta_mu) = sum_(i = 1)^(n_("输出")) sum_(tilde(alpha) in cal(A)) frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))) frac(d z_(i \; tilde(alpha)), d theta_mu) thin \, $<eq:gd-update-decomposed>

这意味着更新后损失的变化 @eq:change-in-loss-lambda 可以很好地分解为

$ Delta cal(L)_(cal(A)) = - eta sum_(i_1 \, i_2 = 1)^(n_("输出")) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) [frac(partial cal(L)_(cal(A)), partial z_(i_1 \; tilde(alpha)_1)) frac(partial cal(L)_(cal(A)), partial z_(i_2 \; tilde(alpha)_2))] [sum_(mu \, nu) lambda_(mu nu) frac(d z_(i_1 \; tilde(alpha)_1), d theta_mu) frac(d z_(i_2 \; tilde(alpha)_2), d theta_nu)] + O \( eta^2 \) thin . $<eq:change-in-loss-NTH>

第一个方括号中的量是函数逼近误差的度量。例如，对 MSE 损失 @eq:MSE-loss 我们看到，损失关于模型输出的梯度恰好是预测误差：

$ frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))) = z_i \( x_(tilde(alpha)) \; theta \) - y_(i \; tilde(alpha)) thin . $<eq:mse-function-approximation-error>

更一般地，对其他损失，损失的梯度或#strong[误差因子]

$ epsilon.alt_(i \; tilde(alpha)) equiv frac(partial cal(L)_(cal(A)), partial z_(i \; tilde(alpha))) thin \, $<eq:grad-loss-def>

在模型输出接近标签时很小。合理地，误差因子越大，更新 @eq:gd-update-decomposed 越大，损失变化 @eq:change-in-loss-NTH 也越大。第二个方括号中的量称为#strong[神经正切核]（NTK）：

$ H_(i_1 i_2 \; tilde(alpha)_1 tilde(alpha)_2) equiv sum_(mu \, nu) lambda_(mu nu) frac(d z_(i_1 \; tilde(alpha)_1), d theta_mu) frac(d z_(i_2 \; tilde(alpha)_2), d theta_nu) thin . $<eq:NTH-definition>

由 @eq:NTH-definition 清楚可见，NTK 独立于辅助损失函数。

重要的是，NTK 是函数逼近动力学的主要驱动者。确切地说，它支配比训练损失一般得多的可观测量集合的演化。考虑任何依赖模型输出的可观测量

$ cal(O) #h(-0.17em) (theta) equiv cal(O) #scale(x: 180%, y: 180%)[\(] z #h(-0.17em) (x_(delta_1) \; theta) #h(-0.17em) \, thin dots.h thin \, z #h(-0.17em) (x_(delta_M) \; theta) #scale(x: 180%, y: 180%)[\)] thin \, $<eq:observable-last-layer>

其中 $x_(delta_1) \, dots.h \, x_(delta_M) in cal(D)$，对某个数据集 $cal(D)$。例如，若 $cal(D)$ 是测试集 $cal(B)$，$cal(O)$ 是损失函数，则这个可观测量是测试损失 $cal(L)_(cal(B))$。除测试损失外，人们可能想观察输出某个特定分量的变化 $cal(O) = z_i \( x \)$，或跟踪给定输入 $x$ 下输出不同向量分量之间的关联 $cal(O) = z_i \( x \) thin z_j \( x \)$。对任何这样的可观测量 @eq:observable-last-layer，一次更新后的变化由下式给出：

$ cal(O) #scale(x: 180%, y: 180%)[\(] theta \( t + 1 \) #scale(x: 180%, y: 180%)[\)] - cal(O) #scale(x: 180%, y: 180%)[\(] theta \( t \) #scale(x: 180%, y: 180%)[\)] = - eta sum_(i_1 \, i_2 = 1)^(n_("输出")) sum_(tilde(alpha) in cal(A)) sum_(delta in cal(D)) [frac(partial cal(L)_(cal(A)), partial z_(i_1 \; tilde(alpha))) frac(partial cal(O), partial z_(i_2 \; delta))] H_(i_1 i_2 \; tilde(alpha) delta) + O \( eta^2 \) thin . $<eq:change-in-observable-NTH>

如我们所见，方括号包含函数逼近误差以及可观测量如何依赖模型输出的细节。相反，NTK 包含与特定模型有关的全部动力学信息，只依赖模型架构与参数。#footnote[正如我们讨论所清楚的，NTK 一般可对任意函数逼近器定义。这意味着其名字掩盖了其真正的一般性。除了反对名字中的“神经”部分，人们还可以反对“核”部分。特别地，NTK 更像哈密顿量而不是核，因为它生成可观测量的演化；我们将在 @subsec:real-GD-at-finite-width 中充分论证这一说法。] <footnote:ntk-name>

我们可以通过把一个特定样本的特定输出向量分量看作可观测量——即 $cal(O) = z_i \( x_delta \)$——来进一步理解梯度下降下的函数逼近动力学。此时，@eq:change-in-observable-NTH 中 $cal(O)$ 的导数是同时关于向量指标和样本指标的克罗内尔 δ，演化简化为

$ z_i #scale(x: 180%, y: 180%)[\(] x_delta \; theta \( t + 1 \) #scale(x: 180%, y: 180%)[\)] - z_i #scale(x: 180%, y: 180%)[\(] x_delta \; theta \( t \) #scale(x: 180%, y: 180%)[\)] = - eta sum_(j = 1)^(n_("输出")) sum_(tilde(alpha) in cal(A)) H_(i j \; delta tilde(alpha)) epsilon.alt_(j \; tilde(alpha)) + O \( eta^2 \) thin . $<eq:NTK-change-in-output>

这个方程展示一次训练更新后模型输出如何变化。重要的是，我们看到样本 $x_(tilde(alpha))$ 在模型输出分量 $j$ 上的误差因子 $epsilon.alt_(j \; tilde(alpha))$（@eq:grad-loss-def）如何影响不同样本 $x_delta$ 上模型输出分量 $i$ 的更新行为：它由 NTK 分量 $H_(i j \; delta tilde(alpha))$ 介导。这正是函数逼近成为可能的原因：通过观察一个样本 $x_(tilde(alpha))$ 学到关于另一个样本 $x_delta$ 的某些东西的能力。我们看到 NTK 在样本指标上的非对角分量决定模型的泛化行为，而向量指标上的非对角分量允许一个特征影响另一个特征的训练。我们将在 @ch:NTHb 中更多讨论前一性质，在 @ch:eot 中讨论后一性质。

最后顺便注意，与训练损失 @eq:change-in-loss-NTH 情形不同，对一般可观测量 @eq:change-in-observable-NTH，方括号中的项不一定是正的。虽然训练损失 $cal(L)_(cal(A))$ 对足够小的学习率总会下降，给定可观测量可能不会。特别地，没有任何保证测试损失会下降；对于过拟合训练集的模型，测试损失甚至可能增加。
