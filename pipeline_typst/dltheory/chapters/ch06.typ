= 贝叶斯学习
<ch:bayesian-inference>
#block[
……概率论的数学规则不只是计算“随机变量”频率的规则；它们也是进行任何类型推断（即似真推理）的唯一规则，我们将把它们完全一般地应用于这一目的。

E. T. Jaynes，解释其书 \[50\] 的主题。

]
在前三章中，我们花了相当多的时空分析初始化时宽神经网络的系综。特别地，通过 $1 \/ n$ 展开和深度渐近分析，我们对共同定义预激活有效分布的架构、宽度、深度和初始化超参数之间的相互作用有了相当透彻的理解。

在这项研究中，我们非常仔细地关注了#emph[深度学习]中的#emph[深]，却完全忽略了#emph[学习]。但这是一本#emph[深度学习书]，不只是#emph[深入的书]。因此，本章我们将开始了解学习；并且——如果各章标题确实能指导其内容的话——在本书余下部分将继续了解学习。

我们将以对#emph[贝叶斯推断]的讨论开始学习之旅，因为它为一般地思考学习提供了自然框架。我们首先在 @sec:PP-Bayes 解释概率的贝叶斯进路：其中概率被重新解释为按照不同假说我们对世界的信念强度。在那里，我们将了解到贝叶斯推断规则——实际上是逻辑规则推广到概率推理——挑选出一种逻辑一致的方式，把新观测到的信息纳入表示我们假说的概率模型。

从 @sec:PP-Bayes-2 往后，我们将看到为什么这个简单却强大的框架让我们能够分析并进而理解深度神经网络如何从观测数据学习。

在 @subsec:ForIO 中，我们将详述贝叶斯模型拟合对神经网络如何工作。首先，我们把研究透彻的有效预激活分布重新解释为一个#emph[先验]分布，编码我们在观测任何数据之前对模型输出的初始信念。以此为起点，贝叶斯推断规则随后蕴含一种学习算法，用来锐化我们的信念以最好地拟合观测。推断的结果——#emph[后验]分布——进一步让我们能对新输入作贝叶斯预测：这些输入的输出我们尚未观测但需要推断。这自然过渡到对实际实现的讨论：先讨论近似方法——给我们在本章之后各时期将探索的基于梯度的学习方法一个贝叶斯解释——然后讨论本章余下部分将基于的精确方法。

在 @subsec:bayesian-model-comparison 中，我们将通过思考生命、宇宙以及一切终极问题来扩展视野：贝叶斯模型比较。我们将解释如何用贝叶斯#emph[证据]在不同合理假说之间作选择——这些假说按不同超参数和网络架构选择组织——以挑出最好的。贝叶斯模型比较还给我们一种定量手段来处理#emph[归纳偏置]，即深度学习模型中常隐藏的假设。作为额外收获，我们还将看到#emph[奥卡姆剃刀]如何自动被纳入应用于这类模型比较的贝叶斯推断规则中。有了这些工具，我们就能真正开始处理本书开头提出的基本问题之一：为什么一些神经网络模型表现如此好，而另一些却失败？

这些抽象讨论之后，是在 @sec:infinite-posterior 和 @sec:finite-posterior 中分别对无限宽和有限宽神经网络的一连串具体计算。

这些计算中有一些强化了上一章的主题。我们将先展示贝叶斯模型比较偏好临界初始化超参数，为#emph[临界性原理]提供额外证据（@subsec:Occam-criticality）。我们还将说明有限宽相互作用的另一个作用。具体地，相关#emph[涨落]的累积诱导出一种偏向#emph[神经关联]的归纳偏置，导致倾向于 Hebb 学习——一种受生物神经元启发的学习原则（@subsec:Hebbian）。

这些计算中有一些对比了用精确贝叶斯学习训练的无限宽与有限宽模型的定性不同特征。分析网络输出的后验分布，我们将看到输出不同分量之间的关联只在有限宽下非零（@subsec:absence-FF-Bayes~$#h(-0.17em) perp$@subsec:presence-FF-Bayes）。所得表达式也将清楚说明为什么——尽管在理论上相当可处理——精确贝叶斯学习对任何合理规模的数据集都不切实际。接下来，分析隐藏层表征的后验分布，我们将看到无限宽/有限宽下表征学习的缺失/存在（@subsec:absence-RL-Bayes~$#h(-0.17em) perp$@subsec:presence-RL-Bayes）。总体而言，这种对比将为我们后来考虑用基于梯度学习训练的无限宽与有限宽模型（@ch:NTHb~$#h(-0.17em) perp$@ch:eot）提供有价值的蓝图。

== 贝叶斯概率
<sec:PP-Bayes>
一个贝叶斯主义者总是从一个#strong[假说] $cal(H)$ 开始。在数学上，假说是把数 $p \( A \| cal(H) \)$ 赋给关于世界的#emph[陈述] $A$ 的机制。这些陈述是逻辑命题——例如“明天会下雨”“这张图像 $x$ 包含一只猫”或“函数 $f \( x \)$ 在输入 $x$ 上求值的输出值为 $z$”——而这些数 $p \( A \| cal(H) \)$ 表示按照由假说 $cal(H)$ 概括的世界假设或模型，这些陈述的相对似真性。在机器学习语境中，$p \( A \| cal(H) \)$ 常称为#strong[概率模型]。

正如这个记号与讨论所应清楚的，这些信念 $p \( A \| cal(H) \)$ 用概率语言表达。然而，概率 $p \( A \| cal(H) \)$ 的#emph[贝叶斯]解释微妙地不同于我们在 @sec:MLP_distribution 中给出的#emph[系综]解释。也就是说，它不再表示随机变量的统计量——给定条件 $cal(H)$ 下观测到 $A$ 的相对频率或机会——而是构成按照假设 $cal(H)$ 我们对命题 $A$ 的信念强度。#footnote[当与#strong[贝叶斯概率]对比时，#emph[系综]解释常称为#strong[频率派概率]。在本书中，我们使用最适合当前特定问题的解释：如果我们通过从初始化分布中随机抽取参数来实例化模型，那么分析系综是有意义的；如果我们根据固定假说作推断或比较不同假说，那么采用贝叶斯视角是有意义的。]

此外，采用这种贝叶斯视角，整个概率论和统计推断都可以唯一地作为这些信念 $p \( A \| cal(H) \)$ 上逻辑约束的推论导出。#footnote[关于这一视角的扩展发展，见 Jaynes 的书 \[50\]，我们的简要总结不足以公正呈现它。] 接下来我们简要带你过一遍这些约束，因为它们构成本章基础；不过，由于我们在本书中已经使用概率相当一段时间了，我们就简短些。

形式上，第一个逻辑约束称为#strong[乘积规则]：

$ p \( A \, B \| cal(H) \) = p \( A \| B \, cal(H) \) thin p \( B \| cal(H) \) = p \( B \| A \, cal(H) \) thin p \( A \| cal(H) \) thin \, $<eq:logical-product>

其中 $p \( A \, B \| cal(H) \)$ 表示按照假说 $cal(H)$，对 $A$ #emph[且] $B$ 的#emph[联合]信念，而 $p \( A \| B \, cal(H) \)$ 表示在$B$ 已被观测到的#emph[条件下]，按照 $cal(H)$ 对 $A$ 的#emph[条件]信念。第二个逻辑约束称为#strong[求和规则]：

$ p \( A \| cal(H) \) = sum_B p \( A \, B \| cal(H) \) thin \, $<eq:logical-sum>

它把对 $A$ 与 $B$ 的联合信念与仅对 $A$ 的边缘信念联系起来。#footnote[我们实质上已在 @sec:sum-rule #emph[边缘化规则]下把这条求和规则作为 @eq:sum-rule-mlp 讨论过。] 这里，符号 $sum_B$ 表示对离散变量 $B$ 所有逻辑可能值的求和，或者对连续变量表示积分。#footnote[不过（贝叶斯地）如果你已经读到这里，大概已经清楚了：我们无法（贝叶斯地）确定，但让我们澄清信念系统 $p \( A \| cal(H) \)$ 内#emph[陈述] $A$ 的含义。有时陈述表示一个#emph[固定]逻辑命题，例如 $A =$ “薛定谔的猫活着”，其中 $p \( A \| cal(H) \)$ 编码猫活着的似真性。有时陈述表示二元#emph[变量]，例如 $B =$ “薛定谔的猫的生死状态”，取值于 ${"死" \, "活"}$，其中 $p \( B \| cal(H) \)$ 给出两个二元结果的分布。更一般地，陈述可以表示实验的可观测结果 $cal(O)$——即#emph[可观测量]——其中 $p \( cal(O) \| cal(H) \)$ 编码我们对不同结果似真性的相对信念，这类可观测量可以取离散或连续谱值。对我们而言，这类一般可观测量的突出例子包括模型参数 $theta$ 和预激活 $z^(\( ell \))$。] 特别地，如果对按照 $cal(H)$ #emph[绝对确定]成立的陈述 $C$ 赋予 $p \( C \| cal(H) \) equiv 1$，这条求和规则就蕴含归一化条件：

$ sum_B p \( B \| cal(H) \) = sum_B p \( C \, B \| cal(H) \) = p \( C \| cal(H) \) = 1 thin . $

记住这些规则后，贝叶斯主义者确定假说，然后收集信息以细化不同信念的似真性。例如，在#emph[观测]到 $A$ 后，我们可能想#emph[更新]关于 $B$ 的信念。这样的#strong[贝叶斯推断]可以通过注意到乘积规则 @eq:logical-product 的代数整理完成，它告诉我们当以额外信息 $A$ 为条件时信念应如何改变：

$ p \( B \| A \, cal(H) \) = frac(p \( A \| B \, cal(H) \) thin p \( B \| cal(H) \), p \( A \| cal(H) \)) thin . $<eq:Bayes-rule>

这个整理如此重要，以致它有自己的名字——#strong[贝叶斯规则]，甚至方程中的每个因子也各有名字：

- 因子 $p \( B \| cal(H) \)$ 称为 $B$ 的#strong[先验]，之所以如此命名，是因为它量化我们在#emph[先验地]（a priori）对 $B$ 的信念；也就是，它编码在观测任何额外信息之前完全基于模型 $cal(H)$ 的我们对 $B$ 的信念。

- 因子 $p \( B \| A \, cal(H) \)$ 称为给定 $A$ 时 $B$ 的#strong[后验]，之所以如此命名，是因为它量化在学习到 $A$ 后#emph[后验地]（a posteriori）我们对 $B$ 的信念；也就是，它编码模型 $cal(H)$ 在观测 $A$ 后如何更新其对 $B$ 的信念。

- 因子 $p \( A \| B \, cal(H) \)$ 称为#strong[似然]。我们稍后将在 @subsec:ForIO 讨论模型#emph[拟合]时详述其名称与解释。

- 因子 $p \( A \| cal(H) \)$ 称为 $cal(H)$ 的#strong[证据]。我们稍后将在 @subsec:bayesian-model-comparison 讨论模型#emph[比较]时详述其名称与解释。

注意后验自动归一化：

$ sum_B p \( B \| A \, cal(H) \) = sum_B frac(p \( A \| B \, cal(H) \) thin p \( B \| cal(H) \), p \( A \| cal(H) \)) = sum_B frac(p \( A \, B \| cal(H) \), p \( A \| cal(H) \)) = frac(p \( A \| cal(H) \), p \( A \| cal(H) \)) = 1 thin . $<eq:Bayes-consistency>

更重要的是，贝叶斯规则是在观测后更新一组信念的唯一逻辑一致方式。

== 贝叶斯推断与神经网络
<sec:PP-Bayes-2>
贝叶斯推断框架可用于构建、更新和推理强大的世界概率模型。现在让我们看看如何把贝叶斯框架应用于深度学习，先用于模型拟合（@subsec:ForIO），再用于模型比较（@subsec:bayesian-model-comparison）。

=== 贝叶斯模型拟合
<subsec:ForIO>
对神经网络而言，最自然的是从讨论模型参数 $theta_mu = {b_i^(\( ell \)) \, W_(i j)^(\( ell \))}$ 的先验分布 $p \( theta \| cal(H) \)$ 开始。这个先验让我们量化对决定神经网络函数逼近器 $f \( x \; theta \)$ 的模型参数具体值的初始信念。最常见的选择是直接把系综的初始化分布

$ p \( theta \| cal(H) \) equiv product_(ell = 1)^L {[product_(i = 1)^(n_ell) p #h(-0.17em) (b_i^(\( ell \)))] [product_(i = 1)^(n_ell) product_(j = 1)^(n_(ell - 1)) p #h(-0.17em) (W_(i j)^(\( ell \)))]} thin \, $<eq:parameter-prior>

重新解释为我们的贝叶斯先验分布。这里回忆 $p #h(-0.17em) (b_i^(\( ell \)))$ 和 $p #h(-0.17em) (W_(i j)^(\( ell \)))$——由 @eq:full-bias-initialization 和 @eq:full-weights-initialization 给出——是零均值高斯分布，偏置方差 $C_b^(\( ell \))$，权重方差 $C_W^(\( ell \)) \/ n_(ell - 1)$。

从贝叶斯视角看，这些初始化超参数是假说 $cal(H)$ 的一部分。这个假说 $cal(H)$ 还包含我们对架构的选择——MLP、CNN、Transformer 等——以及该架构类中的所有架构超参数——例如对 MLP 我们还需选择深度 $L$、隐藏层宽度 $n_ell$ 和激活函数 $sigma \( z \)$。简言之，$cal(H)$ 代表 $cal(H)$yperparameters（超参数）。#footnote[严格来说，每当我们讨论初始化分布时，本应始终以 $C_b^(\( ell \))$、$C_W^(\( ell \))$ 和 $n_ell$ 为条件：$p \( theta \) arrow.r p #h(-0.17em) (theta #scale(x: 180%, y: 180%)[\|] n_0 \, C_b^(\( 1 \)) \, C_W^(\( 1 \)) \, dots.h \, n_(L - 1) \, C_b^(\( L \)) \, C_W^(\( L \)))$。幸好到目前为止我们为了记号简洁一直隐含地省略了这类详细依赖，并将继续如此。不过，为强调假说对贝叶斯推断的重要性，在本章中我们 #emph[（i）] 将把对整体假说 $cal(H)$ 的条件依赖显式保留到 @subsec:Occam-criticality 结束；同时 #emph[（ii）] 将把数据集 $cal(D)$ 的依赖移到预激活的总体下标上。作为具体例子，第 $ell$ 层预激活 $p #scale(x: 120%, y: 120%)[\(] z_(cal(D))^(\( ell \)) #scale(x: 120%, y: 120%)[\|] cal(H) #scale(x: 120%, y: 120%)[\)]$ 的先验分布在下一段 @eq:gigantic-beast-that-we-tame-reprint 中定义，它等价于本章之外我们一直记作 $p #scale(x: 120%, y: 120%)[\(] z^(\( ell \)) #scale(x: 120%, y: 120%)[\|] cal(D) #scale(x: 120%, y: 120%)[\)]$ 的东西。]

这里，我们拿来了熟悉的对象——超参数和刻画潜在网络实现频率的初始化分布——并按贝叶斯的方式把它们解释为假说 $cal(H)$ 以及刻画我们对模型参数值初始信念的先验分布 $p \( theta \| cal(H) \)$。另一个熟悉的对象，当然是我们花了前三章显式计算的第 $ell$ 层预激活的分布。为了给它一个贝叶斯解释，让我们先把在某个数据集 $cal(D)$ 中、在输入 $x_(j \; delta) in cal(D)$ 上求值的第 $ell$ 层预激活集合记为 $z_(cal(D))^(\( ell \)) equiv {z_(i \; delta)^(\( ell \))}$。然后，这些第 $ell$ 层预激活上的先验分布可以通过

$ p #h(-0.17em) (z_(cal(D))^(\( ell \)) #scale(x: 180%, y: 180%)[\|] cal(H)) & = integral #scale(x: 300%, y: 300%)[\[] product_(mu = 1)^P d theta_mu #scale(x: 300%, y: 300%)[\]] p #h(-0.17em) (z_(cal(D))^(\( ell \)) \, theta #scale(x: 180%, y: 180%)[\|] cal(H)) = integral #scale(x: 300%, y: 300%)[\[] product_(mu = 1)^P d theta_mu #scale(x: 300%, y: 300%)[\]] p #h(-0.17em) (z_(cal(D))^(\( ell \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) thin p \( theta \| cal(H) \) thin \, $<eq:gigantic-beast-that-we-tame-reprint>

与模型参数上的先验分布联系起来，其中第一等式用了求和规则 @eq:logical-sum，第二等式用了乘积规则 @eq:logical-product。这个先验量化我们对不同神经网络变量的初始信念。更具体地，对隐藏层 $ell$，这个分布表示我们对输入某个特定#emph[特征] #emph[表征]的信念；对输出层 $L$，它表示我们对#emph[函数逼近] $f \( x \; theta \)$ 行为的初始信念。更一般地，对任意神经网络可观测量 $cal(O) = cal(O) \( theta \)$，我们的先验信念由

$ p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] cal(H)) & = integral #scale(x: 300%, y: 300%)[\[] product_(mu = 1)^P d theta_mu #scale(x: 300%, y: 300%)[\]] p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] theta \, cal(H)) thin p \( theta \| cal(H) \) thin . $<eq:prior-observable-predition>

确定。

为更好说明这些形式表达式表示什么，让我们把网络输出 $z_(cal(D))^(\( L \))$ 作为可观测量。那么输出层 $p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H))$ 的先验分布（@eq:gigantic-beast-that-we-tame-reprint）与初始化系综诱导的输出分布（@eq:gigantic-beast-that-we-tame-with-Dirac）相同，当且仅当我们还把给定参数下输出的条件分布选为确定性的：

$ p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) = product_(i = 1)^(n_L) product_(delta in cal(D)) delta #scale(x: 180%, y: 180%)[\(] z_(i \; delta)^(\( L \)) - f_i \( x_delta \; theta \) #scale(x: 180%, y: 180%)[\)] thin . $<eq:deterministic-conditional-Bayes>

这里，$f_i \( x_delta \; theta \)$ 是用定义 MLP 的迭代方程 @eq:mlp-definition 给出的网络输出表达式，而 $z_(i \; delta)^(\( L \))$ 被解释为随机变量。所得网络输出先验分布 $p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H))$ 随后刻画我们按照假说 $cal(H)$ 对给定输入集 $cal(D)$ 的输出值联合集合的总体初始信念，而不是刻画初始化时这类输出值在不同模型参数实现之间的相对频率。话虽如此，在操作上，前几章发展的形式体系可以直接用来对这些信念进行计算。

重要的是，注意输出的确定性条件分布 @eq:deterministic-conditional-Bayes 是我们在贝叶斯框架内假说的一部分：按照假说 $cal(H)$，给定模型参数 $theta$，输出#emph[肯定]是函数 $f \( x \; theta \)$ 计算出的那些。另一种常见假说是#emph[不确定假说]

$ p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) = product_(i = 1)^(n_L) product_(delta in cal(D)) {1 / sqrt(2 pi sigma_epsilon^2) exp #h(-0.17em) [- frac(1, 2 sigma_epsilon^2) (z_(i \; delta)^(\( L \)) - f_i \( x_delta \; theta \))^2]} thin \, $<eq:noisy-conditional-Bayes>

它在零方差和绝对确定的极限下退化为确定性假说 @eq:deterministic-conditional-Bayes：$sigma_epsilon^2 arrow.r 0$。#footnote[这个假说等价于向网络输出注入均值为零、方差为 $sigma_epsilon^2$ 的随机噪声 $epsilon_i$。这又等价于把最后一层偏置平移为 $b_i^(\( L \)) arrow.r b_i^(\( L \)) + epsilon_i$，因此我们可以通过把最终偏置方差改为 $C_b^(\( L \)) arrow.r C_b^(\( L \)) + sigma_epsilon^2$ 而轻松纳入分析。不过你应记住，$epsilon_i$ 与偏置 $b_i^(\( L \))$ 分开，并且#emph[不是]可调模型参数 $theta_mu$ 的一部分；相反，这个噪声意在体现我们对模型输出观测中存在的内禀不确定性。]

在继续之前，我们还要提一下网络输出的另一种常见假说：#emph[分类假说]，对每个输入 $x$ 定义为

$ p \( i \| theta \, cal(H) \) equiv frac(exp #h(-0.17em) [f_i \( x \; theta \)], sum_(j = 1)^(n_L) exp #h(-0.17em) [f_j \( x \; theta \)]) thin . $<eq:softmax>

这个分布有时也称为#emph[softmax]。这里，我们不再考虑 $n_L$ 个输出#emph[值] $z_i^(\( L \))$ 上的连续分布，而是考虑输出#emph[类别] $i$ 上的离散分布，例如 `狗`、`猫` 或 `车`；于是对于这类分类任务，每个数 $p \( i \| theta \, cal(H) \)$ 量化我们对输入 $x$ 代表类别 $i$ 的可能性的信念。在功能上，softmax 可以看作逻辑函数 @eq:sigmoid 的推广，因为它把实数向量映射为离散概率分布。

充分讨论先验之后，接下来考虑后验。随着我们收集更多关于目标函数 $f \( x \)$ 真实行为的信息 $A$，我们应更新对 $f \( x \; theta \)$ 的概率模型的信念。为了以逻辑一致方式纳入这一信息，我们应使用贝叶斯规则。具体地，为更新对模型参数的信念，贝叶斯规则 @eq:Bayes-rule 指示我们使用

$ p \( theta \| A \, cal(H) \) = frac(p \( A \| theta \, cal(H) \) thin p \( theta \| cal(H) \), p \( A \| cal(H) \)) thin . $<eq:Bayes-rule-model-fitting>

这里，为求后验分布 $p \( theta \| A \, cal(H) \)$，先验分布 $p \( theta \| cal(H) \)$ 乘以模型参数 $theta$ 关于观测到 $A$ 的似然 $p \( A \| theta \, cal(H) \)$，再除以证据 $p \( A \| cal(H) \)$。因此，有了这样的模型参数后验分布，我们对任意神经网络可观测量 $cal(O)$ 的信念就从先验 $p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] cal(H))$（@eq:prior-observable-predition）变为插入 $A$ 的后验：

$ p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] A \, cal(H)) & = integral #scale(x: 300%, y: 300%)[\[] product_(mu = 1)^P d theta_mu #scale(x: 300%, y: 300%)[\]] p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] theta \, cal(H)) thin p \( theta \| A \, cal(H) \) thin . $<eq:posterior-observable-predition>

这两个方程 @eq:Bayes-rule-model-fitting 和 @eq:posterior-observable-predition 唯一确定新信息 $A$ 如何被纳入以改变我们对任意神经网络可观测量值的信念。

对函数逼近任务，这类信息常以包含观测到的输入-输出对的数据集 $cal(A)$ 形式出现：

$ A equiv {\( x_(j \; tilde(alpha)) \, y_(i \; tilde(alpha)) \)} \|_(tilde(alpha) in cal(A)) thin . $<eq:input-output-information>

这里，每个输入 $x_(j \; tilde(alpha)) in cal(A)$ 与从目标函数 $f \( x \)$ 记录到的对应真实输出 $y_(i \; tilde(alpha)) equiv f_i \( x_(tilde(alpha)) \)$ 配对。#footnote[为最大程度避免歧义，在本章中我们对数据集 $cal(A)$ 中对应观测到来自 $f \( x \)$ 的#emph[真实]输出值的输入-输出对元素，使用形如 $tilde(alpha)$ 的样本指标——顶部带波浪的希腊字母 alpha。] 观测到真实值 $y_(cal(A)) equiv {y_(i \; tilde(alpha))}$ 后，似然和证据分别由条件信念 $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] theta \, cal(H))$ 和关于输出的信念 $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H))$ 给出。这类信念在考虑输出的先验分布 @eq:gigantic-beast-that-we-tame-reprint 时出现过（其中 $ell = L$），但现在是在给定输入 $x_(cal(A))$ 关联的#emph[固定]值 $y_(cal(A))$ 上求值。

为建立一些直觉，让我们再次采用确定性假说 @eq:deterministic-conditional-Bayes。此时似然由

$ p \( A \| theta \, cal(H) \) equiv p \( y_(cal(A)) \| theta \, cal(H) \) = product_(tilde(alpha) in cal(A)) product_(i = 1)^(n_L) delta #scale(x: 180%, y: 180%)[\(] y_(i \; tilde(alpha)) - f_i \( x_(tilde(alpha)) \; theta \) #scale(x: 180%, y: 180%)[\)] thin . $<eq:posterior-deterministic-hypothesis>

给出。这个似然相当显式地把模型参数限制到那些#emph[精确]满足拟合我们观测的约束 $f_i \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 的参数。反过来，我们集合中#emph[不]满足这些约束的函数被完全从后验分布中丢弃，视为#emph[不太可能]。注意刚才发生了什么。朴素地，$p \( y_(cal(A)) \| theta \, cal(H) \)$ 表示给定把模型参数设为 $theta$ 时我们对输出值 $y_(cal(A))$ 的信念。然而这里我们#emph[先]观测到真实输出值 $y_(cal(A))$，#emph[然后]把 $p \( y_(cal(A)) \| theta \, cal(H) \)$ 解释为模型参数 $theta$ 拟合观测 $A$ 的可能性。这就是“似然”名字的来源，也是为什么恰当的说法是“模型参数 $theta$ 关于观测 $A$ 的似然”。

为建立更多直觉，按惯例引入似然的#strong[负对数似然] $cal(L)_(cal(A)) #h(-0.17em) (theta)$——或#emph[损失]——表示：

$ p \( y_(cal(A)) \| theta \, cal(H) \) equiv exp #h(-0.17em) [- cal(L)_(cal(A)) #h(-0.17em) (theta)] thin . $

这里，通过把损失参数化为参数 $theta$ 的函数，我们强调它是参数的（负对数）似然。#footnote[虽然从函数逼近视角看似然函数——因而损失——被视为辅助的，但从贝叶斯推断视角看，似然形式被视为假说的一部分，参见确定性假说 @eq:deterministic-conditional-Bayes 与不确定假说 @eq:noisy-conditional-Bayes。] 对不确定假说 @eq:noisy-conditional-Bayes，负对数似然取著名的均方误差即#strong[MSE 损失]形式：

$ cal(L)_(upright("MSE")) \( theta \) = sum_(tilde(alpha) in cal(A)) {frac(1, 2 sigma_epsilon^2) #scale(x: 120%, y: 120%)[\[] f_i \( x_(tilde(alpha)) \; theta \) - y_(i \; tilde(alpha)) #scale(x: 120%, y: 120%)[\]]^2 + 1 / 2 log #h(-0.17em) (2 pi sigma_epsilon^2)} thin . $<eq:MSE-loss-preview>

特别地，随着网络输出 $f_i \( x_(tilde(alpha)) \; theta \)$ 接近其目标值 $y_(i \; tilde(alpha))$，MSE 损失减小而似然增大。#footnote[在确定性极限 $sigma_epsilon^2 arrow.r 0$，对不#emph[精确]拟合所有约束 $f_i \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 的函数，损失 $cal(L)_(cal(A)) #h(-0.17em) (theta)$ 将是无穷大，而对拟合的函数则是负无穷大。因此，不确定假说通过把狄拉克 δ 分布放宽为具有有限方差 $sigma_epsilon^2$ 的高斯分布，软化了确定性假设的这些硬拟合约束。

当我们考虑分类假说 @eq:softmax 时，softmax 分布的负对数似然给出#emph[交叉熵损失]。我们将在 @ch:NTHb 中更系统地处理这些不同损失函数选择的后果。] 因此，损失是衡量模型逼近函数真实行为好坏的自然的量。此外，由于损失 @eq:MSE-loss-preview 包含对观测的显式求和，随着观测到的输入-输出对数量 $N_(cal(A))$ 增加，似然可以支配先验；也就是说，如果我们收集到足够信息，最终我们的先验信念可以被我们从观测中学到的东西完全取代。

这就是#strong[贝叶斯模型拟合]：贝叶斯推断 @eq:Bayes-rule-model-fitting 被用作#emph[学习算法]以提高函数逼近的精度。它更偏好更好地拟合约束 $f_i \( x_(tilde(alpha)) \; theta \) = y_(i \; tilde(alpha))$ 的函数，并惩罚不拟合的。然后后验 @eq:Bayes-rule-model-fitting 被更新，以反映这种偏好与我们对模型参数应取值的先验信念之间的平衡。

最终，我们希望用拟合好的贝叶斯模型作#strong[贝叶斯预测]。这一般而抽象地体现在 @eq:posterior-observable-predition 中。具体地，对函数逼近任务我们最常关心关于网络输出 $cal(O) = z^(\( L \))$ 的后验信念，此时 @eq:posterior-observable-predition 读作

$ p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] A \, cal(H)) & = integral #scale(x: 300%, y: 300%)[\[] product_(mu = 1)^P d theta_mu #scale(x: 300%, y: 300%)[\]] p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) thin p \( theta \| A \, cal(H) \) thin . $<eq:posterior-observable-predition-but-actually>

一旦有了这个分布，我们就可以特别地用其均值作为预测、其方差作为置信程度。要计算这些量中的任何一个，我们都需要以某种方式对模型参数 $theta$ 执行巨大积分，以恰当地加权不同信念。考虑到这一点，我们现在介绍两类处理这个模型边缘化的方法：#emph[（i）] 基于鞍点近似的近似方法；#emph[（ii）] 基于我们有效理论进路的精确方法。

==== 模型边缘化的近似方法：MAP 与 MLE
<approximation-methods-for-model-marginalization-map-and-mle>
处理这种巨大积分的一种方式，是假设由后验分布 $p \( theta \| A \, cal(H) \)$ @eq:Bayes-rule-model-fitting 给出的积分测度非常集中在其#emph[峰]附近：

$ theta_(upright("MAP"))^star.op equiv "arg max"_theta p \( theta \| A \, cal(H) \) = "arg max"_theta [p \( y_(cal(A)) \| theta \, cal(H) \) thin p \( theta \| cal(H) \)] thin . $<eq:map-estimate>

这个最大值称为#strong[最大后验]（MAP）估计。作此最大化后，我们可以用函数 $f \( x \; theta_(upright("MAP"))^star.op \)$ 完成任务，并更一般地通过点估计 $cal(O) #h(-0.17em) (theta_(upright("MAP"))^star.op)$ 近似完整后验分布 $p #h(-0.17em) (cal(O) #scale(x: 120%, y: 120%)[\|] A \, cal(H))$（@eq:Bayes-rule-model-fitting）。用随机变量的单一值近似概率分布，在统计学中称为#emph[点估计]，在物理学中称为#emph[鞍点近似]。另一个常用的鞍点是似然的最大值：

$ theta_(upright("MLE"))^star.op equiv "arg max"_theta p \( y_(cal(A)) \| theta \, cal(H) \) thin \, $<eq:mle-estimate>

称为模型参数的#strong[最大似然估计]（MLE）。

用负对数似然 $cal(L)_(cal(A)) #h(-0.17em) (theta)$ 表示，MLE 等价于最小化损失

$ theta_(upright("MLE"))^star.op = "arg min"_theta cal(L)_(cal(A)) #h(-0.17em) (theta) thin \, $<eq:mle-estimate-loss>

而 MAP 估计 @eq:map-estimate 是联合最小化损失与先验的负对数：

$ theta_(upright("MAP"))^star.op = "arg min"_theta thin [cal(L)_(cal(A)) #h(-0.17em) (theta) - log p \( theta \| cal(H) \)] thin . $<eq:map-estimate-loss>

特别地，对形如 $p \( theta \| cal(H) \) prop exp #h(-0.17em) #scale(x: 120%, y: 120%)[\(] #h(-0.17em) - #h(-0.17em) sum_(mu = 1)^P #h(-0.17em) a_mu theta_mu^2 #scale(x: 120%, y: 120%)[\)]$ 的一般高斯先验，负对数先验充当形如 $sum_(mu = 1)^P a_mu theta_mu^2$ 的#emph[正则化]项，其作用是惩罚大的参数幅度。由于损失随数据集 $cal(A)$ 规模广泛增长，而这个正则化项保持不变，当我们作出足够多观测时，朴素地预期先验最终会被似然压倒，MAP 与 MLE 估计会变得相似。

如果要把这些近似方法应用于宽神经网络，有些事需要记住。#footnote[在 @ch:NTHb 中，我们将详细走过这一切如何运作。] 首先，最大似然估计 $theta_(upright("MLE"))^star.op$ 实际上没有单个最优值。相反，存在这样的最优值的连续统，我们仍需考虑它们之上的分布。重要的是，这类最大值上的分布关键地依赖最大值如何获得。例如，它依赖初始化模型参数 $theta_("初始")$ 的方式、用于估计这些最大值的学习算法——例如梯度下降与#emph[随机]梯度下降——以及控制学习算法的#emph[训练超参数]。对这个最优值系综及其对初始化和训练超参数依赖的研究，将或多或少是接下来 @ch:training——@ch:eot 各章的焦点。#footnote[由于后面各章将毫不感伤地丢开我们的贝叶斯透镜，让我们在这里用新鲜的贝叶斯眼光解释这些不同方法。

在#emph[不纯]贝叶斯进路——即 MLE——中，我们有初始化分布 $p \( theta_("初始") \)$ 但没有先验分布 $p \( theta \| cal(H) \)$。按构造，先验分布不进入不纯贝叶斯估计 @eq:mle-estimate，但初始化分布 @eq:full-bias-initialization 和 @eq:full-weights-initialization 进入其代码，给出作为优化和训练起点的特定网络实现。因此，这样的初始化分布在所得 MLE 估计上诱导出一个分布。

在#emph[不那么不纯]贝叶斯进路——即 MAP——中，我们#emph[既有]初始化分布 $p \( theta_("初始") \)$ #emph[也有]先验分布 $p \( theta \| cal(H) \)$。前者我们再次用初始化分布 @eq:full-bias-initialization 和 @eq:full-weights-initialization 提供优化起点；后者我们通常用高斯先验 $p \( theta \| cal(H) \) prop exp #h(-0.17em) #scale(x: 120%, y: 120%)[\(] #h(-0.17em) - #h(-0.17em) sum_(mu = 1)^P #h(-0.17em) a_mu theta_mu^2 #scale(x: 120%, y: 120%)[\)]$，正如所说，按 @eq:map-estimate-loss 加到优化目标——损失——上时充当正则化项。

在#emph[纯粹]贝叶斯进路——本章余下部分的焦点——中，有先验分布 $p \( theta \| cal(H) \)$，但不需要初始化分布 $p \( theta_("初始") \)$。纯粹贝叶斯主义者总是积分。我们通过 @eq:parameter-prior 实际所做的，是选取参数上的高斯先验，然后采用我们一直用于初始化分布 @eq:full-bias-initialization 和 @eq:full-weights-initialization 的相同方差约定。我们将在本章余下部分看到这为何合理。] <foot:foretelling-GD>

==== 模型边缘化的精确方法：有效理论
<exact-method-for-model-marginalization-effective-theory>
对于先验 @eq:gigantic-beast-that-we-tame-reprint，我们非常清楚，可以通过使用 $1 \/ n$ 展开直接积分掉模型参数。这样巨大的边缘化正是 @ch:ngp 的焦点；在写出 @eq:gigantic-beast-that-we-tame-reprint 时，我们已经把初始化时的有效预激活分布重新解释为对预激活的先验信念。对后验，唯一假想中的担心是我们需要执行完全不同集合的积分。下面我们将展示并无这种必要。因此，在非常真实的意义上，贝叶斯推断最费力的理论部分已经为我们完成了！

继续假设我们已对函数 $f \( x \)$ 在子样本 $cal(A)$ 中给定输入集 $x_(cal(A))$ 上的真实输出 $y_(i \; tilde(alpha)) equiv f_i \( x_(tilde(alpha)) \)$ 作了一些观测 $A$，如 @eq:input-output-information 所定义。现在我们想纳入从这些观测中学到的东西，以更新我们对另一子样本 $cal(B)$ 中可能不同输入集 $x_(j \; dot(beta)) in cal(B)$ 的输出值 $z_(cal(B))^(\( L \)) equiv {z_(i \; dot(beta))^(\( L \))}$ 的信念。#footnote[为最大程度避免歧义，在本章中我们对数据集 $cal(B)$ 中输出值来自 $f \( x \)$ 而#emph[未被]观测、而是要#emph[推断]的输入-输出对元素，使用形如 $dot(beta)$ 的样本指标——顶部带点的希腊字母 beta。] 从两个子样本并集 $cal(D) equiv cal(A) union cal(B)$ 上网络输出的联合先验开始：

$ p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)) equiv p #h(-0.17em) (z_(cal(A))^(\( L \)) #h(-0.17em) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)) thin \, $

我们可以设 $z_(cal(A))^(\( L \)) arrow.r y_(cal(A))$，并用乘积规则 @eq:logical-product 把关于 $z_(cal(B))^(\( L \))$ 的信念以观测到的#emph[真实]值 $y_(cal(A))$ 为条件：

$ p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)) = p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H)) p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] cal(H)) thin . $

然后像可敬的 Thomas Bayes 那样整理各项，我们得到

$ p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H)) = frac(p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)), p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] cal(H))) thin . $<eq:BB-NN>

由于贝叶斯规则的这次迭代如此重要，让我们啰唆而极其清楚地解释它：分母 $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H))$ 是给定子样本 $cal(A)$ 中输入 $x_(cal(A))$ 时网络输出的先验，在#emph[固定]观测值 $y_(cal(A))$ 上求值，因此它只是一个#emph[数]；分子 $p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H))$ 是给定联合数据集 $cal(D) equiv cal(A) union cal(B)$ 中输入 $x_(cal(D))$ 时网络输出的先验，在#emph[固定]观测值 $y_(cal(A))$ 上求值，但网络输出 $z_(cal(B))^(\( L \))$ 仍是#emph[变量]，因此它是 $z_(cal(B))^(\( L \))$ 的一个#emph[函数]。#footnote[这里说#emph[给定输入]的原因是，严格来说我们也应以 $x_(cal(A))$ 和 $x_(cal(B))$ 为条件。特别地，虽然在联合先验

$ p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)) equiv p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] x_(cal(D)) \, cal(H)) thin \, $

的表达式中 $y_(cal(A))$ 固定而 $z_(cal(B))^(\( L \))$ 完全可变，但完整输入集 $x_(cal(D)) equiv x_(cal(A)) union x_(cal(B))$ 决定#emph[数据依赖耦合] $g_(\( L \))$ 和 $v_(\( L \))$——或等价地度规 $G^(\( L \))$ 和四点顶点 $V^(\( L \))$——它们参数化输出分布。我们将在下面各节更详细地看到这如何运作。] 分子与分母结合给出左边的后验，因此后验是随机变量 $z_(cal(B))^(\( L \))$ 的函数，编码我们关于在 $cal(B)$ 中输入 $x_(cal(B))$ 的网络输出 $z_(cal(B))^(\( L \))$ 合理值的后验信念，并已用关于 $cal(A)$ 中输入 $x_(cal(A))$ 的输出真实值 $y_(cal(A))$ 的观测更新。这样，我们不是作贝叶斯推断来了解模型参数，以此维持关于灵活集合中不同函数 $f \( x \; theta \)$ 的不同信念；这里我们直接更新关于函数 $f \( x \)$ 行为的信念。

在贝叶斯规则的这一呈现 @eq:BB-NN 中，对所有模型参数的边缘化已经发生在从参数先验 @eq:parameter-prior 到预激活先验 @eq:gigantic-beast-that-we-tame-reprint 的过渡中。所得后验 @eq:BB-NN 事实上精确等价于对模型参数后验分布显式作边缘化所得的结果，例如 @eq:posterior-observable-predition 那样。为看出原因，考虑如下操作：

$ p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H)) = & integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (z_(cal(B))^(\( L \)) \, theta #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H)) = integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) med p \( theta \| y_(cal(A)) \, cal(H) \) thin\
= & integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) [frac(p \( y_(cal(A)) \| theta \, cal(H) \) thin p \( theta \| cal(H) \), p \( y_(cal(A)) \| cal(H) \))] thin\
= & frac(1, p \( y_(cal(A)) \| cal(H) \)) integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) thin p \( theta \| cal(H) \)\
= & frac(1, p \( y_(cal(A)) \| cal(H) \)) integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) \, theta #scale(x: 180%, y: 180%)[\|] cal(H)) = frac(p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)), p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] cal(H))) thin . $<eq:BB-NN-long>

唯一非平凡的步骤在第三行，我们反转分解

$ p #h(-0.17em) (z_(cal(A))^(\( L \)) #h(-0.17em) \, z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) = p #h(-0.17em) (z_(cal(A))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) thin p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(H)) thin \, $<eq:factorization-joint-network-outputs>

并在 $z_(cal(A))^(\( L \)) arrow.r y_(cal(A))$ 处求值。这个分解 @eq:factorization-joint-network-outputs 说网络输出在给定参数下是#emph[条件独立]的。这源于这样一个事实：对固定网络参数集，一个样本 $x_(tilde(alpha))$ 上的输出完全独立于任何其他样本 $x_(dot(beta))$ 上求值的输出；这对我们提到的所有假说都显明成立。（若不是这样，神经网络在实践中就相当无用。）第二行方括号中贝叶斯规则对模型参数的使用，也显明了#emph[贝叶斯模型拟合] @eq:Bayes-rule-model-fitting 与#emph[贝叶斯预测] @eq:posterior-observable-predition 之间的联系。

正如我们已经暗示的，这种模型边缘化的精确方法与理解神经网络的有效理论进路紧密相连。特别地，虽然模型参数始终是神经网络定义的一部分，但我们在确定网络输出分布的过程中一直必须把它们积分掉。这样，我们的深度学习有效理论一直直接处理由参数初始化分布 @eq:parameter-prior 隐含的全部网络函数系综，而不是任何#emph[特定]网络。到目前为止，我们通过#emph[典型性原理]为这种系综进路提供动机，其中我们用系综分析典型实现可能如何表现。#footnote[在 @ch:NTKa 及以后，我们将看到这一原理如何在通过基于梯度学习#emph[训练]的神经网络中体现。]

这里我们有一个略不同的解释：与其试图让系综描述一个典型网络，我们实际上想考虑全部潜在网络上的后验预测，每个网络按照我们关于其预测似真性的后验信念加权。

现在，在短暂转向贝叶斯模型比较之后，@sec:infinite-posterior 和 @sec:finite-posterior 的大部分焦点将分别是对无限宽和有限宽 MLP 的这些贝叶斯预测 @eq:BB-NN 的显式计算。

=== 贝叶斯模型比较
<subsec:bayesian-model-comparison>
在贝叶斯模型拟合和贝叶斯预测的语境中，#emph[证据] $p #scale(x: 120%, y: 120%)[\(] y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H) #scale(x: 120%, y: 120%)[\)]$ 迄今基本上没有扮演任何角色。在我们的近似方法 MAP 与 MLE 及其各自最大化 @eq:map-estimate 和 @eq:mle-estimate 中，被最大化宗量的值严格独立于证据，因为它不依赖模型参数。在我们的贝叶斯预测精确方法中，证据只是后验的归一化因子，对我们来说计算很平凡。

要实际看到证据发挥作用，#emph[亲爱的，你不能害怕把梦做得更大一点]。也就是说，我们不再固守单一假说 $cal(H)$，而是考虑众多不同假说 $cal(H)_a$ 作为对我们数据的可能解释。这就是#strong[贝叶斯模型比较]的本质：用#emph[证据]来权衡不同概率模型作为对我们全部观测的解释的似真性。在深度学习语境中，这对应比较我们对每个 $cal(H)_a$ 中封装的建模选择的相对信念——即比较不同超参数设置——并确定哪种建模选择最好地描述我们的观测 $y_(cal(A))$。

首先，让我们再次使用贝叶斯规则——这次用在证据上——把条件关系反转为

$ p #h(-0.17em) (cal(H)_a #scale(x: 120%, y: 120%)[\|] y_(cal(A))) = frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_a) p #h(-0.17em) (cal(H)_a), p #h(-0.17em) (y_(cal(A)))) thin . $<eq:bayes-rule-model-comparison>

在这个形式中，左边的后验 $p #h(-0.17em) (cal(H)_a #scale(x: 120%, y: 120%)[\|] y_(cal(A)))$ 编码给定观测 $y_(cal(A))$ 后我们对不同假说 $cal(H)_a$——不同超参数设置——似真性的更新信念，而右边的先验 $p #h(-0.17em) (cal(H)_a)$ 编码我们对这些假说的初始信念。有趣的是，来自贝叶斯模型拟合的假说 $cal(H)_a$ 的#emph[旧证据] $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_a)$ 现在在贝叶斯模型比较语境中作为假说 $cal(H)_a$ 关于观测 $y_(cal(A))$ 的#emph[新似然] $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_a)$ 出现。最后，#emph[新证据] $p #h(-0.17em) (y_(cal(A)))$ 只是一个可安全忽略的归一化因子。#footnote[当然，除非我们不害怕把梦做得更大。如果我们真这么做——#emph[旁白：] 他们不会——就需要引入一个#emph[元假说] $cal(G)$，编码我们对不同超参数配置 $p \( cal(H)_a \| cal(G) \)$ 的先验信念。这有时称为#emph[贝叶斯层次建模]。这种情况下，用这个更宏大证据 $p \( y_(cal(A)) \) arrow.r p \( y_(cal(A)) \| cal(G) \)$ 的贝叶斯模型比较原则上涉及对所有概率模型积分：$p \( y_(cal(A)) \| cal(G) \) = sum_a p \( y_(cal(A)) \| cal(H)_a \) med p \( cal(H)_a \| cal(G) \)$，即由 $cal(G)$ 编码的任何以及所有假说 $cal(H)_a$。元假说 $cal(G)$ 与假说 $cal(H)_a$ 之间的区分有些任意；例如，我们可以把整体架构选择——MLP、CNN、Transformer——放进 $cal(G)$，然后让 $cal(H)_a$ 索引超参数 $cal(H)$ 的不同设置。再递归下去，对 $cal(G)$ 的贝叶斯模型比较就是对数据最佳架构的加权评估，考虑这些架构所有可能的超参数设置。]

为看清模型比较如何运作，让我们用 @eq:bayes-rule-model-comparison 比较两个不同假说 $cal(H)_1$ 和 $cal(H)_2$，以确定哪个更适合我们的观测。由于只有#emph[相对信念]重要，让我们取两个后验之比：

$ frac(p #h(-0.17em) (cal(H)_1 #scale(x: 120%, y: 120%)[\|] y_(cal(A))), p #h(-0.17em) (cal(H)_2 #scale(x: 120%, y: 120%)[\|] y_(cal(A)))) = [frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_1), p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_2))] frac(p #h(-0.17em) (cal(H)_1), p #h(-0.17em) (cal(H)_2)) thin \, $<eq:bayes-factor>

由此我们看到无关的归一化因子 $p \( y_(cal(A)) \)$ 直接消去。这里，方括号中的比值有时称为#strong[贝叶斯因子]，它乘以我们先验信念之比。特别地，贝叶斯因子包含所有观测依赖，并刻画给定新数据 $y_(cal(A))$ 后我们应如何更新对各假说的相对先验信念。比值大于 1 表示更支持假说 $cal(H)_1$ 指定的模型，小于 1 表示更支持假说 $cal(H)_2$ 指定的模型。这样，旧证据——即新似然——$p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_a)$ 确实非常有用。

==== 奥卡姆剃刀
<occams-razor>
为进一步阐述贝叶斯模型比较 @eq:bayes-factor 背后的机制，让我们拿起#strong[奥卡姆剃刀] \[51\]，即著名的#emph[稀疏性原理]。它说我们应偏好拟合所有观测的最简单假说。在机器学习和参数化概率建模语境中，这一原理常被当作一种启发式，引导我们在其他条件相同时偏好参数更少的模型。对这一启发的直观解释是，参数更多的模型有更大灵活性拟合观测数据，使它们更可能#emph[过拟合]而不太可能#emph[泛化]以解释新观测。#footnote[这里自然会想，在我们实际上已经积分掉所有参数之后，应如何解释这种过拟合！（在机器学习文献中，这类系综有时称为#emph[非参数模型]，不过考虑到下面的解释，我们真的不喜欢这种术语。）这种潜在混淆的罪魁祸首是“#emph[参数]”一词的 overloaded 用法。用极端例子说明，考虑无限宽极限。尽管形式上从无穷多个模型参数开始——给出一个朴素地说非常#emph[过参数化]的模型——输出分布的有效理论完全由核 $K^(\( L \))$ 刻画，而核可以用有限个#emph[数据依赖耦合] $tilde.op N_(cal(D))^2$ 描述。因此，从贝叶斯模型比较的宏观视角看，控制模型复杂度的是这些耦合，而不是我们通常称为参数的可调权重和偏置。我们将在尾声 @epi:overparameterization 进一步更详细地讨论这一点，特别强调有限宽网络的 $1 \/ n$ 展开如何导致一系列复杂度递增的有效理论。] <footnote:occam-non-parametric>

朴素地，贝叶斯模型比较 @eq:bayes-rule-model-comparison 似乎给我们非常自然的方式来实现这把剃刀：我们可以#emph[主观地]调整先验信念之比 $p \( cal(H)_1 \) \/ p \( cal(H)_2 \)$，以显式偏好更简单假说，先验地惩罚更复杂模型。然而，正如 MacKay \[52\] 指出的：

#block[
一致的［贝叶斯］推断自动且定量地体现了奥卡姆剃刀。

]
也就是说，奥卡姆剃刀通过贝叶斯因子#emph[客观地]内置在贝叶斯模型比较 @eq:bayes-factor 中。#footnote[更多细节与例子见 MacKay 的出色阐述 \[52\]，特别强调（深度学习时代之前的）神经网络。]

为理解原因，注意先验分布 $p #h(-0.17em) (z_(cal(A))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)_a)$ 需要归一化。这意味着若给定假说 $cal(H)_a$ 复杂到足以解释极其广泛的各种#emph[潜在]观测 $z_(cal(A))^(\( L \))$，它必须对任何#emph[特定]观测 $y_(cal(A))$ 具有小支撑。因此这种假说的证据 $p \( y_(cal(A)) \| cal(H)_a \)$ 无论我们作何种实际观测都会很小。相反，若假说非常简单，先验 $p #h(-0.17em) (z_(cal(A))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)_a)$ 会作出受约束的预测集，但通过把支撑集中到少数合理结果上而强有力地作出预测。因此，仍能正确预测观测 $y_(cal(A))$ 的最简单模型自然会仅凭贝叶斯因子 $p \( y_(cal(A)) \| cal(H)_1 \) \/ p \( y_(cal(A)) \| cal(H)_2 \)$ 受到偏好。此外，我们作出的正确预测观测越多，贝叶斯因子就越会放大这种对仍能拟合的更简单模型的偏好。#footnote[这类似于当观测累积时似然因子支配先验的方式，正如贝叶斯模型拟合中那样。]

由于贝叶斯因子自动且客观地实现奥卡姆剃刀，就不需要用假说先验 $p \( cal(H)_a \)$ 主观表达对更简单模型的偏好。这意味着对离散假说集 ${ cal(H)_a }$，我们可以选择均匀先验分布，对任何特定假说 $cal(H)_a$ 给予同等先验偏好，无论其复杂度如何。作此选择后，我们的贝叶斯模型比较完全由贝叶斯因子刻画：

$ frac(p #h(-0.17em) (cal(H)_1 #scale(x: 120%, y: 120%)[\|] y_(cal(A))), p #h(-0.17em) (cal(H)_2 #scale(x: 120%, y: 120%)[\|] y_(cal(A)))) = frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_1), p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_2)) thin . $<eq:bayes-factor-equal-hypo>

因此，我们真的应把奥卡姆剃刀看作应用于模型比较的贝叶斯推断的#emph[归纳偏置]。

==== 归纳偏置
<inductive-bias>
鉴于最后一句，我们应澄清一个自 @sec:MLP_intro 以来一直非正式提及、现在终于准备好正式处理的东西：#strong[归纳偏置]。

早在 @sec:MLP_intro，归纳偏置被引入为某种隐含构建在神经网络架构中的东西，目的是使函数集合 ${ f \( x \; theta \) }$ 能更好表示特定数据集 $cal(D)$ 和手头函数逼近任务的性质。从贝叶斯视角看，归纳偏置表示在作任何观测之前对目标函数 $f \( x \)$ 所作的先验假设。更广泛地说，假说和学习算法都可能有各自一组归纳偏置；例如我们刚才指出奥卡姆剃刀是贝叶斯推断的一种归纳偏置。

在 @sec:infinite-posterior 和 @sec:finite-posterior 中，我们为无限宽和有限宽 MLP 作具体计算时会遇到各种归纳偏置。这里，让我们考虑一个非常简单的说明例子：假设一个贝叶斯主义者#emph[绝对确定]地相信陈述 $B$ 为假，以至于其假说 $cal(H)_(overline(B))$ 对这种信念赋予零先验概率，即 $p \( B \| cal(H)_(overline(B)) \) = 0$；那么通过贝叶斯规则 @eq:Bayes-rule，即使该贝叶斯主义者收集到一些新信息 $A$ 可作为 $B$ 的正面证据，$B$ 的后验也无法更新为除零以外的任何值。此时 $cal(H)_(overline(B))$ 显然是坏假说；其归纳偏置导致荒谬顽固的信念集。反过来，若 $B$ 实际上是假的，则 $cal(H)_(overline(B))$ 是好假说，因为它可以把更多概率赋给其他似真为真的陈述。正如这个#emph[思想实验推断]所示，归纳偏置的优势与劣势取决于真实情况。

回到我们在 @sec:MLP_intro 中关于不同神经网络架构归纳偏置的最初例子，一种架构相对于另一种的优势是高度依赖数据和任务的问题。原则上，只要我们知道如何计算那些架构的证据 $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H))$，就可以用贝叶斯模型比较 @eq:bayes-factor 直接比较这些不同架构——MLP、CNN 和 Transformer——对不同观测集 $y_(cal(A))$ 的优劣。#footnote[回忆 @sec:MLP_intro：CNN @eq:conv-layer 旨在利用计算机视觉数据把有用信息按空间局部、平移不变方式组织这一事实。把这一性质纳入架构设计就是 CNN 的归纳偏置；特别地，其假设是一只猫即使被平移了 #emph[上上 下下 左 右 左 右] $B A$，仍然是 $mono("cat")$。这种归纳偏置相对于 MLP 的优势应直接编码在贝叶斯因子 $p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_(upright("CNN"))) \/ p #h(-0.17em) (y_(cal(A)) #scale(x: 120%, y: 120%)[\|] cal(H)_(upright("MLP")))$ 中。对任何期望输出为 $y_(cal(A))$ 且空间局部性假设作为归纳偏置有用的数据集，这个比值大概应大于 1。] 前几章阐述的深度学习有效理论形式体系，正是为不同架构计算这类因子作为特定数据集函数的蓝图。我们鼓励你试一试。

== 无限宽下的贝叶斯推断
<sec:infinite-posterior>
本节我们将给出关于无限宽极限下贝叶斯学习的三条教训。第一，我们计算证据 $p \( y_(cal(A)) \| cal(H) \)$，看到贝叶斯模型比较对足够深的网络偏好临界性（@subsec:Occam-criticality）。然后，我们计算网络输出 $p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H))$ 的后验分布，看到在此极限下不同输出分量完全独立（@subsec:absence-FF-Bayes）。最后，我们计算#emph[倒数第二]层 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)) \, cal(H))$ 预激活的后验分布，并展示它与倒数第二层先验分布 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] cal(H))$ 相同，从而意味着这类无限宽网络缺少表征学习（@subsec:absence-RL-Bayes）。

开始之前，让我们从一些回忆开始，用新的贝叶斯眼镜重新表述。在无限宽极限下，网络输出的先验分布由简单的零均值高斯分布

$ p #h(-0.17em) (z_(cal(D))^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(H)) = 1 / sqrt(lr(|2 pi K|)^(n_L)) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_L) sum_(delta_1 \, delta_2 in cal(D)) K^(delta_1 delta_2) z_(i \; delta_1)^(\( L \)) z_(i \; delta_2)^(\( L \))) thin \, $<eq:GP-for-once>

给出，方差 $K_(delta_1 delta_2) equiv K_(delta_1 delta_2)^(\( L \)) = K^(\( L \)) \( x_(delta_1) \, x_(delta_2) \)$ 由输出层核给出——这里省略层指标——它显式依赖数据集 $cal(D)$ 中输入对 $x_(delta_1)$ 和 $x_(delta_2)$，并隐式依赖 $cal(H)$yperparameters $C_b$ 和 $C_W$。还回忆按照我们的#emph[广义相对论]约定，矩阵 $K^(delta_1 delta_2)$ 是协方差矩阵 $K_(delta_1 delta_2)$ 的#emph[逆]：

$ sum_(delta_2 in cal(D)) K^(delta_1 delta_2) K_(delta_2 delta_3) = delta_(med delta_3)^(delta_1) thin \, $<eq:whole-inverse>

这里我们既为样本指标 $delta_1 \, delta_2$ 与整体克罗内克 δ 的冲突感到有趣，也为此致歉；并进一步回忆 $lr(|2 pi K|)$ 是 $N_(cal(D))$ 乘 $N_(cal(D))$ 矩阵 $\( 2 pi K \)_(delta_1 delta_2)$ 的行列式。

=== 对临界性的证据
<subsec:Occam-criticality>
正如上一节所阐述的，证据就是给定子样本 $cal(A)$ 中输入 $x_(i \; tilde(alpha))$ 时，在观测到的真实输出值 $y_(i \; tilde(alpha))$ 上求值的网络输出先验分布：

$ p \( y_(cal(A)) \| cal(H) \) = 1 / sqrt(lr(|2 pi tilde(K)|)^(n_L)) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2)) thin . $<eq:Gaussian-evidence-general>

这里我们在样本指标 $tilde(alpha)$ 上以及核 $tilde(K)_(tilde(alpha)_1 tilde(alpha)_2)$ 上都加了波浪号，表明它是由子样本 $cal(A)$（大小 $N_(cal(A))$）中输入对 $\( x_(tilde(alpha)_1) \, x_(tilde(alpha)_2) \)$ 构造的 $N_(cal(A))$ 乘 $N_(cal(A))$ 子矩阵。重要的是，这意味着逆 $tilde(K)^(tilde(alpha)_1 tilde(alpha)_2)$ 是#emph[仅]相对于集合 $cal(A)$ 中样本取的：

$ sum_(tilde(alpha)_2 in cal(A)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) tilde(K)_(tilde(alpha)_2 tilde(alpha)_3) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin \, $<eq:inverse-subA>

特别地，$tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) eq.not K^(tilde(alpha)_1 tilde(alpha)_2)$。换句话说，$tilde(K)^(tilde(alpha)_1 tilde(alpha)_2)$ #emph[不]等于整个数据集 $cal(D)$ 上核 $K^(delta_1 delta_2)$（@eq:whole-inverse）在样本指标 $delta_1 = tilde(alpha)_1$ 和 $delta_2 = tilde(alpha)_2$ 上求值的逆；如果你愿意，可以翻到前面参见 @eq:Kinv-tratra。相应地，行列式 $lr(|2 pi tilde(K)|)$ 也由这个 $N_(cal(A))$ 乘 $N_(cal(A))$ 子矩阵计算。当我们考虑 @subsec:absence-FF-Bayes 中的后验时，这种记号的有用性和这一区分的必要性会更清楚。

在详细分析证据 @eq:Gaussian-evidence-general 之前，我们先确定假说空间。考虑无限宽极限下的 MLP 架构，只有三个相关超参数：偏置方差与缩放权重方差 $C_b$ 和 $C_W$，以及深度 $L$。原则上，这三个超参数的每种组合都是不同假说。然而，在大深度 $L gt.double 1$ 的渐近极限下，由 @sec:criticality_DLN 的讨论和 @ch:eft-mlp 的分析我们知道，一般地核递归要么指数地导致零处或无穷处的#emph[平凡不动点] $K^star.op = 0$、$K^star.op = oo$，要么在临界点缓慢趋近#emph[非平凡不动点]。#footnote[是的，我们知道对某些激活函数存在导致核非零值 $K^star.op eq.not 0$ 处平凡不动点的超参数设置。我们最终也会考虑——并论证反对——这类假说，不过要到后面脚注 @foot:parallel-criticality，并且要先考虑双输入证据的细节。] 因此对深网络，贝叶斯模型比较本质上归结为比较三种不同假说：$cal(H)_0$、$cal(H)_oo$ 和 $cal(H)_("临界")$，分别对应两个平凡不动点和一个非平凡不动点。

确定假说空间后，我们先看只有一个输入 $x$ 时贝叶斯模型比较如何工作。此时核只是标量，证据简单地由

$ p \( y \| cal(H) \) = 1 / (2 pi tilde(K))^(n_L / 2) exp #h(-0.17em) (- frac(1, 2 tilde(K)) sum_(i = 1)^(n_L) y_i^2) thin . $<eq:Gaussian-evidence-single>

给出。这里输出范数 $sum_(i = 1)^(n_L) y_i^2$ 由给定函数逼近任务固定。#footnote[许多常见的#emph[分类]数据集采用“独热”真实输出，其中特定输出的除一个分量 $y_i$ 外都为零，剩余单个分量——对应#emph[正确]类别——等于 1。对这类数据集，输出范数是平凡的 $sum_(i = 1)^(n_L) y_i^2 = 1$。] 因此对超参数 $cal(H)$ 的全部依赖编码在单个数 $tilde(K)$ 中。

从 $cal(H)_oo$（此时 $tilde(K) arrow.r oo$）开始。在这种情况下，@eq:Gaussian-evidence-single 中指数宗量消失，因此指数求值为 1，而前面的归一化因子消失。因此证据多项式地消失：

$ p \( y \| cal(H)_oo \) = lim_(tilde(K) arrow.r oo) 1 / (2 pi tilde(K))^(n_L / 2) = 0 thin . $<eq:exploding-kernel-evidence>

实际上，在此极限下输出分布变为所有可能输出范数上的（不可归一化）均匀分布。接下来考虑 $cal(H)_0$（$tilde(K) arrow.r 0$）。此时归一化因子多项式增长，而指数中的宗量趋近负无穷。因此证据指数地迅速趋近零：

$ p \( y \| cal(H)_0 \) = lim_(tilde(K) arrow.r 0) exp #h(-0.17em) [- frac(1, 2 tilde(K)) sum_(i = 1)^(n_L) y_i^2 + O #h(-0.17em) (log tilde(K))] = 0 thin . $

确实，回忆 @eq:gaussian-limit-delta-function，此极限下证据 @eq:Gaussian-evidence-single 变成狄拉克 δ 函数：

$ p \( y \| cal(H)_0 \) = product_(i = 1)^(n_L) delta #h(-0.17em) (y_i) thin \, $<eq:vanishing-kernel-evidence>

除非所有真实输出都是零向量，否则这是相当无用的假说。因此对一般非零且有限的输出值，最大证据应位于这两个极端之间。具体地，作为 $tilde(K)$ 的函数，证据 @eq:Gaussian-evidence-single 在 $tilde(K) = tilde(K)^(\( L \)) \( x \, x \) equiv sum_(i = 1)^(n_L) y_i^2 \/ n_L$ 处达到峰值。我们剩下的假说——临界性 $cal(H)_("临界")$——最接近实现这个最大值。

重申一下，对单个输入我们只需核 $tilde(K)$ 为一阶。对深度神经网络，这正是我们为避免单输入#emph[核爆炸与消失问题]而施加的条件，我们用平行磁化率条件 $chi_parallel #h(-0.17em) (K_()^star.op ) = 1$ 满足了它。物理上，爆炸的核给出分布非常平坦、散布在很大输出范数范围上，对任何特定输出范数给出微弱证据；消失的核在 @eq:vanishing-kernel-evidence 中给零范数尖锐支撑，在其他地方没有支撑。显然贝叶斯因子 @eq:bayes-factor-equal-hypo 会偏好对合理输出范数给出更集中支撑的假说。用我们奥卡姆剃刀的讨论语言，$cal(H)_oo$ 太复杂，预测每个可能范数；而 $cal(H)_0$ 太简单，只预测一个特定范数。在深渐近区域给出有限非零 $tilde(K)$ 的唯一假说是 $cal(H)_("临界")$，此时初始化超参数调到满足 $chi_parallel #h(-0.17em) (K_()^star.op ) = 1$。#footnote[注意：多项式消失的核对所有实际深度给出有限证据。对此非常学究地说，对这类核——例如 $mono("tanh")$——对深得荒谬的网络，真正贝叶斯最优的 $C_W$ 会略高于其临界值。]

既然看到这如何运作，让我们把证据分析推广到两个输入，其中 $tilde(alpha) = plus.minus$。直觉上，我们预期找到垂直磁化率条件 $chi_perp #h(-0.17em) (K_()^star.op ) = 1$，从而展示对临界性假说 $cal(H)_("临界")$ 的决定性偏好。为重新发现 $chi_perp #h(-0.17em) (K_()^star.op ) = 1$，只需考虑两个输入具有相同范数的情况：

$ sum_(i = 1)^(n_0) x_(i \; +)^2 = sum_(i = 1)^(n_0) x_(i \; -)^2 thin . $<eq:same-norm-dah>

然后回忆我们在 $gamma_(tilde(alpha)_1 tilde(alpha)_2)^(\[ a \])$ 基中的分解 @eq:kernel-expand-gamma，我们可以把核写成

$ tilde(K)_(tilde(alpha)_1 tilde(alpha)_2) = mat(delim: "(", tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \]), tilde(K)_(\[ 0 \]) - tilde(K)_(\[ 2 \]); tilde(K)_(\[ 0 \]) - tilde(K)_(\[ 2 \]), tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \])) thin \, $

其中用了当两个输入具有相同范数 @eq:same-norm-dah 时 $tilde(K)_(\[ 1 \]) = 0$ 这一事实。

在这个基中，行列式由 $lr(|2 pi tilde(K)|) = 16 pi^2 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \])$ 给出，核的逆由

$ tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) = frac(1, 4 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \])) mat(delim: "(", tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \]), - tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \]); - tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \]), tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 2 \])) thin \, $

给出，这进而让我们把 @eq:Gaussian-evidence-general 中指数宗量求值为

$ sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 = plus.minus) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2) thin = & sum_(i = 1)^(n_L) frac(1, 4 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \])) [tilde(K)_(\[ 2 \]) (y_(i \; +) + y_(i \; -))^2 + tilde(K)_(\[ 0 \]) (y_(i \; +) - y_(i \; -))^2]\
= & bb(Y)_(\[ 0 \]) / tilde(K)_(\[ 0 \]) + bb(Y)_(\[ 2 \]) / tilde(K)_(\[ 2 \]) thin \, $

其中最后等式引入了分量

$ bb(Y)_(\[ 0 \]) equiv sum_i^(n_L) (frac(y_(i \; +) + y_(i \; -), 2))^2 thin \, #h(2em) bb(Y)_(\[ 2 \]) equiv sum_i^(n_L) (frac(y_(i \; +) - y_(i \; -), 2))^2 thin . $<eq:output-matrix-decomposition>

合在一起，这给出双输入证据的简单表达式：

$ p #h(-0.17em) (y_(+) \, y_(-) \| cal(H)) = & (16 pi^2 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \]))^(- n_L / 2) exp #h(-0.17em) (- frac(bb(Y)_(\[ 0 \]), 2 tilde(K)_(\[ 0 \])) - frac(bb(Y)_(\[ 2 \]), 2 tilde(K)_(\[ 2 \]))) thin\
= & [(4 pi tilde(K)_(\[ 0 \]))^(- n_L / 2) exp #h(-0.17em) (- frac(bb(Y)_(\[ 0 \]), 2 tilde(K)_(\[ 0 \])))] times [(4 pi tilde(K)_(\[ 2 \]))^(- n_L / 2) exp #h(-0.17em) (- frac(bb(Y)_(\[ 2 \]), 2 tilde(K)_(\[ 2 \])))] thin . $<eq:Gaussian-evidence-double>

现在，考虑一般的一对输入-输出对 $\( x_(+) \, y_(+) \)$ 和 $\( x_(-) \, y_(-) \)$，其真实输出的平均与差 $bb(Y)_(\[ 0 \])$ 和 $bb(Y)_(\[ 2 \])$（@eq:output-matrix-decomposition）都非零且为一阶。然后，运行与单输入证据相同的论证，我们偏好尽可能同时接近 $tilde(K)_(\[ 0 \]) approx bb(Y)_(\[ 0 \]) \/ n_L = O #h(-0.17em) (1)$——来自最大化 @eq:Gaussian-evidence-double 第一个方括号中的对象——和 $tilde(K)_(\[ 2 \]) approx bb(Y)_(\[ 2 \]) \/ n_L = O #h(-0.17em) (1)$——来自最大化第二个方括号中的对象——的假说。而且，正如我们在 @ch:eft-mlp 中得知的，要使 $tilde(K)_(\[ 0 \])$ 和 $tilde(K)_(\[ 2 \])$ 都保持一阶，我们需要同时设临界平行磁化率条件 $chi_parallel #h(-0.17em) (K_()^star.op ) = 1$ 和临界垂直磁化率条件 $chi_perp #h(-0.17em) (K_()^star.op ) = 1$。#footnote[最后，让我们考虑具有非零核值的平凡不动点 $K^star.op eq.not 0$。（例如，对 $K^star.op = 0$ 普适类可以发生，其中存在不动点 $K^star.op$ 具有 $chi_perp \( K^star.op \) = 1$ 但 $chi_parallel \( K^star.op \) < 1$。）对此分析，我们需要放宽相同范数条件 @eq:same-norm-dah，考虑双输入核的最一般形式。把核投影到 $gamma_(tilde(alpha)_1 tilde(alpha)_2)^(\[ a \])$ 基 @eq:kernel-expand-gamma 为

$ tilde(K)_(tilde(alpha)_1 tilde(alpha)_2) = mat(delim: "(", tilde(K)_(\[ 0 \]) + tilde(K)_(\[ 1 \]) + tilde(K)_(\[ 2 \]), tilde(K)_(\[ 0 \]) - tilde(K)_(\[ 2 \]); tilde(K)_(\[ 0 \]) - tilde(K)_(\[ 2 \]), tilde(K)_(\[ 0 \]) - tilde(K)_(\[ 1 \]) + tilde(K)_(\[ 2 \])) thin \, $

我们同样可以用 @eq:trace-projection 把#emph[输出矩阵] $bb(Y)_(tilde(alpha)_1 tilde(alpha)_2) equiv sum_(i = 1)^(n_L) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2)$ 分解为分量

$ bb(Y)_(\[ 0 \]) = sum_i (frac(y_(i \; +) + y_(i \; -), 2))^2 thin \, quad bb(Y)_(\[ 1 \]) = frac(sum_i y_(i \; +)^2 - sum_i y_(i \; -)^2, 2) thin \, quad bb(Y)_(\[ 2 \]) = sum_i (frac(y_(i \; +) - y_(i \; -), 2))^2 thin . $

然后，快速计算表明证据求值为

$ p #h(-0.17em) (y_(+) \, y_(-) \| cal(H)) = & [4 pi^2 \( 4 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \]) - tilde(K)_(\[ 1 \])^2 \)]^(- n_L / 2) exp #h(-0.17em) [- frac(\( 4 tilde(K)_(\[ 0 \]) bb(Y)_(\[ 2 \]) + 4 tilde(K)_(\[ 2 \]) bb(Y)_(\[ 0 \]) - 2 tilde(K)_(\[ 1 \]) bb(Y)_(\[ 1 \]) \), 2 \( 4 tilde(K)_(\[ 0 \]) tilde(K)_(\[ 2 \]) - tilde(K)_(\[ 1 \])^2 \))] thin . $<eq:Gaussian-evidence-double-more>

现在，从这个表达式我们看到具有 $tilde(K)_(\[ 1 \]) bb(Y)_(\[ 1 \]) > 0$ 的假说相比非正 $tilde(K)_(\[ 1 \]) bb(Y)_(\[ 1 \])$ 的假说具有改进的证据。特别地，若不动点是平凡的，则即使核的不动点值非零 $K^star.op eq.not 0$，平行扰动 $tilde(K)_(\[ 1 \])$ 也总是指数消失。因此这种假说将不如 $cal(H)_("临界")$ 受偏好，完成我们的论证。

应当指出，为使这一区分有意义，我们必须有非零 $bb(Y)_(\[ 1 \])$，意味着 $sum_i y_(i \; +)^2 eq.not sum_i y_(i \; -)^2$。对用作一般函数逼近器的网络——或网络输出是一般的并用于下游其他任务的情形——这可能重要。对真实输出都具有相同范数的深度学习任务，这可能不重要。] <foot:parallel-criticality> 因此，有了这个#emph[对临界性的证据]，贝叶斯模型比较展示出对 $cal(H)_("临界")$ 的完全偏好。#footnote[技术上，我们这里展示的是贝叶斯先验分布中对临界性的偏好。在 @sec:EVGP-WEP 中，我们还将通过展示这种调校对控制基于梯度学习出现的爆炸与消失#emph[梯度]问题是必要的，来找到初始化分布中对临界性的自然偏好。] \
#emph[编程注记]：由于以 $cal(H)$ 为条件如今在我们脑中如此根深蒂固，为记号简洁，我们从这里开始重新省略这一条件。

=== 让我们别连在一起
<subsec:absence-FF-Bayes>
现在，让我们算出无限宽下的完整后验分布 @eq:BB-NN。#footnote[这个分布的形式最早由 Williams 在 \[53\] 中对单隐藏层网络算出。] 既然我们已有分母中的证据表达式 $p #h(-0.17em) (y_(cal(A)))$（@eq:Gaussian-evidence-general），让我们聚焦于分子中的联合分布 $p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)))$。还回忆为讨论后验，我们需要把数据分成两个子样本 $cal(D) equiv cal(A) union cal(B)$：一个是我们观测到真实输出值 $y_(cal(A))$ 的，另一个是我们要推断输出值的。

带着这样的数据划分，我们可以把联合分布写成

$  & p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \))) thin\
= & 1 / sqrt(lr(|2 pi K|)^(n_L)) exp #h(-0.17em) #scale(x: 300%, y: 300%)[\[] - 1 / 2 sum_(i = 1)^(n_L) #scale(x: 300%, y: 300%)[\(] sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) #h(-0.17em) #h(-0.17em) #h(-0.17em) K^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2) + sum_(tilde(alpha)_1 in cal(A) \, dot(beta)_2 in cal(B)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) K^(tilde(alpha)_1 dot(beta)_2) y_(i \; tilde(alpha)_1) z_(i \; dot(beta)_2)^(\( L \)) thin\
 & quad quad quad quad quad quad quad quad quad quad quad + sum_(dot(beta)_1 in cal(B) \, tilde(alpha)_2 in cal(A)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) K^(dot(beta)_1 tilde(alpha)_2) z_(i \; dot(beta)_1)^(\( L \)) y_(i \; tilde(alpha)_2) + sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) #h(-0.17em) #h(-0.17em) #h(-0.17em) K^(dot(beta)_1 dot(beta)_2) z_(i \; dot(beta)_1)^(\( L \)) z_(i \; dot(beta)_2)^(\( L \)) #scale(x: 300%, y: 300%)[\)] #scale(x: 300%, y: 300%)[\]] thin \, $<eq:joint-numerator>

其中 $K^(tilde(alpha)_1 tilde(alpha)_2)$、$K^(tilde(alpha)_1 dot(beta)_2)$、$K^(dot(beta)_1 tilde(alpha)_2)$ 和 $K^(dot(beta)_1 dot(beta)_2)$ 是

$ K^(delta_1 delta_2) equiv mat(delim: "(", K^(tilde(alpha)_1 tilde(alpha)_2), K^(tilde(alpha)_1 dot(beta)_2); K^(dot(beta)_1 tilde(alpha)_2), K^(dot(beta)_1 dot(beta)_2)) thin \, $<eq:kernel-inverse-joint-decompose>

的块，后者是整个 $N_(cal(D))$ 乘 $N_(cal(D))$ 核矩阵

$ K_(delta_1 delta_2) = mat(delim: "(", tilde(K)_(tilde(alpha)_1 tilde(alpha)_2), K_(tilde(alpha)_1 dot(beta)_2); K_(dot(beta)_1 tilde(alpha)_2), K_(dot(beta)_1 dot(beta)_2)) thin . $<eq:kernel-submatrix-decomposition>

的逆。为取得进展，我们需要把逆 @eq:kernel-inverse-joint-decompose 中的子矩阵与核分解 @eq:kernel-submatrix-decomposition 中的子矩阵联系起来，因为回忆

$ K_(delta_1 delta_2) equiv 1 / n_L sum_i^(n_L) bb(E) [z_i^(\( L \)) #h(-0.17em) (x_(delta_1)) z_i^(\( L \)) #h(-0.17em) (x_(delta_2))] + O #h(-0.17em) (1 / n) thin \, $

正是这些块按数据自然定义。#footnote[正如前面解释的，$tilde(K)_(tilde(alpha)_1 tilde(alpha)_2)$ 上的波浪号表示它是核仅在集合 $cal(A)$ 中样本上求值的子矩阵。该块的逆在 @eq:inverse-subA 中显式定义并记作 $tilde(K)^(tilde(alpha)_1 tilde(alpha)_2)$。还注意完整核的对称性 $K_(delta_1 delta_2) = K_(delta_2 delta_1)$ 赋予子矩阵类似的对称性：$tilde(K)_(tilde(alpha)_1 tilde(alpha)_2) = tilde(K)_(tilde(alpha)_2 tilde(alpha)_1)$、$K_(dot(beta)_1 dot(beta)_2) = K_(dot(beta)_2 dot(beta)_1)$ 和 $K_(dot(beta) tilde(alpha)) = K_(tilde(alpha) dot(beta))$。]

按逆公式 @eq:whole-inverse 显式反演 $K_(delta_1 delta_2)$，我们发现 @eq:kernel-inverse-joint-decompose 的子矩阵可以用核 @eq:kernel-submatrix-decomposition 的块以及 $cal(A)$ 上的逆子矩阵 $tilde(K)^(tilde(alpha)_1 tilde(alpha)_2)$ 定义为

$ K^(tilde(alpha)_1 tilde(alpha)_2) equiv tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) + sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) sum_(dot(beta)_3 \, dot(beta)_4 in cal(B)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_3) K_(tilde(alpha)_3 dot(beta)_3) bb(K)^(dot(beta)_3 dot(beta)_4) K_(dot(beta)_4 tilde(alpha)_4) tilde(K)^(tilde(alpha)_4 tilde(alpha)_2) thin \, $<eq:Kinv-tratra>

$ K^(tilde(alpha)_1 dot(beta)_2) equiv - sum_(tilde(alpha)_3 in cal(A)) sum_(dot(beta)_3 in cal(B)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_3) K_(tilde(alpha)_3 dot(beta)_3) bb(K)^(dot(beta)_3 dot(beta)_2) thin \, $<eq:Kinv-tratea>

$ K^(dot(beta)_1 tilde(alpha)_2) equiv - sum_(tilde(alpha)_3 in cal(A)) sum_(dot(beta)_3 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_3) K_(dot(beta)_3 tilde(alpha)_3) tilde(K)^(tilde(alpha)_3 tilde(alpha)_2) thin \, $<eq:Kinv-teatra>

$ K^(dot(beta)_1 dot(beta)_2) equiv bb(K)^(dot(beta)_1 dot(beta)_2) thin \, $<eq:Kinv-teatea>

这里我们不得不引入（并事后命名）#emph[后验协方差]

$ bb(K)_(dot(beta)_1 dot(beta)_2) equiv K_(dot(beta)_1 dot(beta)_2) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) K_(dot(beta)_1 tilde(alpha)_3) tilde(K)^(tilde(alpha)_3 tilde(alpha)_4) K_(tilde(alpha)_4 dot(beta)_2) thin . $<eq:GP-posterior-variance>

@eq:Kinv-teatea 的表达式通过取 @eq:GP-posterior-variance 的逆隐式定义：

$ sum_(dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) thin bb(K)_(dot(beta)_2 dot(beta)_3) = delta_(med dot(beta)_3)^(dot(beta)_1) thin . $<eq:inverse-posB>

由于这些是本质关系，让我们逐一检查逆公式 @eq:whole-inverse 的所有分量。首先，考虑 $delta_(med delta_3)^(delta_1) arrow.r delta_(med tilde(alpha)_3)^(tilde(alpha)_1)$ 分量，我们看到

$ sum_(delta_2 in cal(D)) K^(tilde(alpha)_1 delta_2) K_(delta_2 tilde(alpha)_3) & = sum_(tilde(alpha)_2 in cal(A)) K^(tilde(alpha)_1 tilde(alpha)_2) K_(tilde(alpha)_2 tilde(alpha)_3) + sum_(dot(beta)_2 in cal(B)) K^(tilde(alpha)_1 dot(beta)_2) K_(dot(beta)_2 tilde(alpha)_3) thin\
 & = sum_(tilde(alpha)_2 in cal(A)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) tilde(K)_(tilde(alpha)_2 tilde(alpha)_3) = delta_(med tilde(alpha)_3)^(tilde(alpha)_1) thin \, $

其中第一行按照划分 $cal(D) = cal(A) union cal(B)$ 把对 $delta_2 in cal(D)$ 的求和分解为对 $tilde(alpha)_2 in cal(A)$ 和对 $dot(beta)_2 in cal(B)$ 的分别求和，第二行代入逆块表达式 @eq:Kinv-tratra 和 @eq:Kinv-tratea，最后一步用了 $tilde(K)^(tilde(alpha)_1 tilde(alpha)_2)$ 是子矩阵 $tilde(K)_(tilde(alpha)_1 tilde(alpha)_2)$（@eq:inverse-subA）的逆这一事实。其次，考虑 $delta_(med delta_3)^(delta_1) arrow.r delta_(med dot(beta)_3)^(dot(beta)_1)$ 分量，我们看到

$  & sum_(delta_2 in cal(D)) K^(dot(beta)_1 delta_2) K_(delta_2 dot(beta)_3) = sum_(tilde(alpha)_2 in cal(A)) K^(dot(beta)_1 tilde(alpha)_2) K_(tilde(alpha)_2 dot(beta)_3) + sum_(dot(beta)_2 in cal(B)) K^(dot(beta)_1 dot(beta)_2) K_(dot(beta)_2 dot(beta)_3) thin\
= & sum_(dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) (K_(dot(beta)_2 dot(beta)_3) - sum_(tilde(alpha)_3 \, tilde(alpha)_2 in cal(A)) K_(dot(beta)_2 tilde(alpha)_3) tilde(K)^(tilde(alpha)_3 tilde(alpha)_2) K_(tilde(alpha)_2 dot(beta)_3)) = sum_(dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) bb(K)_(dot(beta)_2 dot(beta)_3) = delta_(med dot(beta)_3)^(dot(beta)_1) thin \, $

其中和之前一样，第一行按照划分 $cal(D) = cal(A) union cal(B)$ 把对 $delta_2 in cal(D)$ 的求和分解为对 $tilde(alpha)_2 in cal(A)$ 和对 $dot(beta)_2 in cal(B)$ 的求和，第二行代入逆块表达式 @eq:Kinv-teatra 和 @eq:Kinv-teatea，最后把括号中的表达式识别为后验协方差 $bb(K)_(dot(beta)_1 dot(beta)_2)$（@eq:GP-posterior-variance）的定义，由于 $bb(K)^(dot(beta)_1 dot(beta)_2)$ 是后验协方差（@eq:inverse-posB）的逆，我们得到最终结果。最后考虑非对角块：

$  & sum_(delta_2 in cal(D)) K^(tilde(alpha)_1 delta_2) K_(delta_2 dot(beta)_3) = sum_(tilde(alpha)_2 in cal(A)) K^(tilde(alpha)_1 tilde(alpha)_2) K_(tilde(alpha)_2 dot(beta)_3) + sum_(dot(beta)_2 in cal(B)) K^(tilde(alpha)_1 dot(beta)_2) K_(dot(beta)_2 dot(beta)_3) thin\
= & sum_(tilde(alpha)_2 in cal(A) \, dot(beta)_2 in cal(B)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) K_(tilde(alpha)_2 dot(beta)_2) (delta_(med dot(beta)_3)^(dot(beta)_2) + sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) sum_(dot(beta)_4 in cal(B)) bb(K)^(dot(beta)_2 dot(beta)_4) K_(dot(beta)_4 tilde(alpha)_4) tilde(K)^(tilde(alpha)_4 tilde(alpha)_3) K_(tilde(alpha)_3 dot(beta)_3) - sum_(dot(beta)_4 in cal(B)) bb(K)^(dot(beta)_2 dot(beta)_4) K_(dot(beta)_4 dot(beta)_3)) thin\
= & sum_(tilde(alpha)_2 in cal(A) \, dot(beta)_2 in cal(B)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) K_(tilde(alpha)_2 dot(beta)_2) (delta_(med dot(beta)_3)^(dot(beta)_2) - sum_(dot(beta)_4 in cal(B)) bb(K)^(dot(beta)_2 dot(beta)_4) bb(K)_(dot(beta)_4 dot(beta)_3)) = 0 thin \, $

这里遵循与之前相同的模式：#emph[（i）] 按划分 $cal(D) = cal(A) union cal(B)$ 分解求和，#emph[（ii）] 代入逆块表达式 @eq:Kinv-tratra 和 @eq:Kinv-tratea，#emph[（iii）] 使用后验协方差 @eq:GP-posterior-variance 和逆方程 @eq:inverse-posB。一切检查无误。

既然对反演有了信心，让我们把这些子矩阵表达式 @eq:Kinv-tratra——@eq:Kinv-teatea 代入联合先验 @eq:joint-numerator。由于后验 @eq:BB-NN 只是输出 $z_(cal(B))^(\( L \))$ 的函数，我们可以通过只关注 $z_(cal(B))^(\( L \))$ 依赖、忽略与 $z_(cal(B))^(\( L \))$ 无关的 $y_(cal(A))$ 项和归一化因子来简化：

$  & p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \))) prop exp #scale(x: 300%, y: 300%)[\[] - 1 / 2 sum_(i = 1)^(n_L) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) z_(i \; dot(beta)_1)^(\( L \)) z_(i \; dot(beta)_2)^(\( L \)) thin\
 & quad quad quad quad quad quad quad quad quad med + sum_(i = 1)^(n_L) sum_(dot(beta)_1 in cal(B) \, tilde(alpha)_1 in cal(A)) z_(i \; dot(beta)_1)^(\( L \)) (sum_(tilde(alpha)_2 in cal(A) \, dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) K_(dot(beta)_2 tilde(alpha)_2) tilde(K)^(tilde(alpha)_2 tilde(alpha)_1)) y_(i \; tilde(alpha)_1) #scale(x: 300%, y: 300%)[\]] thin . $

此时你知道该怎么做：配方——到现在这应已是你的第二本能——并忽略指数中新的与 $z_(cal(B))^(\( L \))$ 无关的加性常数，你得到

$ p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \))) prop & exp #scale(x: 300%, y: 300%)[\[] - 1 / 2 sum_(i = 1)^(n_L) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) #scale(x: 300%, y: 300%)[\(] z_(i \; dot(beta)_1)^(\( L \)) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) K_(dot(beta)_1 tilde(alpha)_3) tilde(K)^(tilde(alpha)_3 tilde(alpha)_4) y_(i \; tilde(alpha)_4) #scale(x: 300%, y: 300%)[\)] thin\
 & quad quad quad quad quad quad quad quad quad quad med times #scale(x: 300%, y: 300%)[\(] z_(i \; dot(beta)_2)^(\( L \)) - sum_(tilde(alpha)_5 \, tilde(alpha)_6 in cal(A)) K_(dot(beta)_2 tilde(alpha)_5) tilde(K)^(tilde(alpha)_5 tilde(alpha)_6) y_(i \; tilde(alpha)_6) #scale(x: 300%, y: 300%)[\)] #scale(x: 300%, y: 300%)[\]] thin . $<eq:mid-point-in-infinite-posterior>

这个分布 @eq:mid-point-in-infinite-posterior 仍是高斯的，方差由后验协方差 $bb(K)_(dot(beta)_1 dot(beta)_2)$ 给出，且具有#emph[非零]后验均值：

$ m_(i \; dot(beta))^oo equiv sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) K_(dot(beta) tilde(alpha)_1) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin . $<eq:GP-mean>

这里用上标 $oo$ 提醒我们处于无限宽极限。最后，我们认识到后验分布 @eq:BB-NN 正比于联合先验 @eq:mid-point-in-infinite-posterior，

$ p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) prop p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \))) thin \, $

而后验分布作为变量 $z_(cal(B))^(\( L \))$ 的函数自动归一化（@eq:Bayes-consistency）。因此，计算 @eq:mid-point-in-infinite-posterior 的归一化因子——或者干脆写出来，因为此时你已经烂熟于心如何归一化任何高斯分布——我们得到无限宽下的后验：

$  & p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) = 1 / sqrt(lr(|2 pi bb(K)|)^(n_L)) exp #h(-0.17em) [- 1 / 2 sum_(i = 1)^(n_L) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) bb(K)^(dot(beta)_1 dot(beta)_2) (z_(i \; dot(beta)_1)^(\( L \)) - m_(i \; dot(beta)_1)^oo) (z_(i \; dot(beta)_2)^(\( L \)) - m_(i \; dot(beta)_2)^oo)] thin . $<eq:posterior-at-infinite-width>

#emph[后验均值] $m_(i \; dot(beta))^oo$ 表示在纳入所有输入 $x_(j \; tilde(alpha)) in cal(A)$ 的真实输出 $y_(cal(A))$ 信息后，我们更新后的对输入 $x_(j \; dot(beta)) in cal(B)$ 期望网络输出的信念；因此它是子样本 $cal(A)$ 中真实输入-输出对 $x_(cal(A))$ 和 $y_(cal(A))$ 的显式函数，正如我们在 @eq:GP-mean 中看到的。重要的是，我们的期望预测先验地为零——表明平均而言输出趋于零的归纳偏置——而现在后验地我们的预测被移到非零。这种非零后验均值是学习（终于！）正在发生的标志。此外，后验协方差 $bb(K)_(dot(beta)_1 dot(beta)_2)$ 编码置信区间：协方差越小，后验围绕其均值越尖锐，模型对其预测越有信心。

实践上注意，为了按 @eq:GP-mean 的定义计算均值预测 $m_(i \; dot(beta)_1)^oo$，原则上需要反演——然后表示——$N_(cal(A))$ 乘 $N_(cal(A))$ 子矩阵 $tilde(K)_(tilde(alpha)_1 tilde(alpha)_2)$。随着观测规模 $N_(cal(A))$ 增长，这种反演的计算代价增长非常快。#footnote[例如，#emph[高斯-约当消元]的计算代价按 $tilde.op N_(cal(A))^3$ 标度，并且需要在内存中表示 $N_(cal(A)) times N_(cal(A))$ 维逆矩阵。通过认识到计算后验均值其实只需要逆与观测的#emph[矩阵-向量乘积]，情况可以稍微改善：$sum_(tilde(alpha)_2 in cal(A)) tilde(K)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2)$。然而，对大数据集 $cal(A)$，这种改进仍不足以让贝叶斯学习在实践中与基于梯度学习竞争。] 这个隐藏问题正是为什么——尽管理论上相当优雅——（至少任何朴素的）贝叶斯学习对大数据集不切实际。因此，由于这个原因，我们本质上需要依赖模型拟合的近似方法，例如 MLE @eq:mle-estimate。我们将在下一章（@ch:training）更多评论。

理论上#emph[且]实践上，无限宽后验均值还有另一个严重问题。看其表达式 @eq:GP-mean，我们看到输出分量 $i$ 上的均值预测完全独立于我们对其他分量（$j eq.not i$）所作观测 $y_(j \; alpha)$。因此，我们对这些不同输出分量的更新最佳估计完全无关联，尽管原则上对不同分量 $j$ 的观测可能包含关于给定分量 $i$ 的非常有用信息。#footnote[#emph[知识蒸馏] \[54\] 的概念正是以输出分量之间存在关联这一原理为前提。例如，若网络试图分类手写数字图像，某个“$2$”的样本可能更像“$7$”或更像“$3$”。这类特征信息相当有用，尤其当网络输出用于下游其他任务时。] <foot:distillation> 事实上，由 @eq:posterior-at-infinite-width 我们看到后验分布实际分解为

$ p #h(-0.17em) (z_(i \; cal(B))^(\( L \)) \, z_(j \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(i \; cal(A)) \, y_(j \; cal(A))) = p #h(-0.17em) (z_(i \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(i \; cal(A))) thin p #h(-0.17em) (z_(j \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(j \; cal(A))) thin \, #h(2em) \( i eq.not j \) thin \, $<eq:stat-independence-as-bad-posterior>

意味着不同输出分量完全统计独立。#footnote[公平地说，问题在无限宽极限本身，因为用基于梯度学习训练的无限宽网络的不同输出分量也是去关联的（@ch:NTHb）。]

我们可以把这种独立性追溯到无限宽先验分布的类似性质：

$ p #h(-0.17em) (z_(i \; cal(A))^(\( L \)) \, z_(j \; cal(A))^(\( L \))) = p #h(-0.17em) (z_(i \; cal(A))^(\( L \))) p #h(-0.17em) (z_(j \; cal(A))^(\( L \))) thin \, #h(2em) \( i eq.not j \) \, $<eq:stat-independence-as-bad-prior>

这一性质我们已经认识了一段时间，参见例如 @eq:infinite-distribution-factorization。因此，用贝叶斯学习，输出特征不会#emph[连在一起]：回忆之前关于归纳偏置的讨论（@subsec:bayesian-model-comparison），我们看到先验赋予后验一组荒谬顽固的信念，即输出各分量以#emph[绝对确定]完全独立。这种归纳偏置无论作多少学习都无法治愈，无论观测集 $cal(A)$ 多大；该先验的归纳偏置在无限宽极限中永不可能被压倒。

幸运的是，这种状况完全可以治愈——对贝叶斯学习和基于梯度学习两种算法——只需从无限宽极限退回，处理有限宽网络……即实践中实际使用的那类网络。

=== 缺乏表征学习
<subsec:absence-RL-Bayes>
考虑到后验中输出不同分量的独立性，一个自然的后续问题是无限宽下的贝叶斯学习是否容许表征学习。这里我们将决定性地展示它#emph[不]容许。

作为这个问题的代表性化身，让我们计算在给定观测 $y_(cal(A))$ 时，倒数第二层 $ell = L - 1$ 中预激活在整个样本集 $cal(D)$ 上的#emph[后验]分布：

$ p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) = frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))) p #h(-0.17em) (z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A)))) thin . $<eq:Bayes-posterior-general>

这是贝叶斯规则 @eq:Bayes-rule 的应用，来自把乘积规则 @eq:logical-product 应用于观测 $y_(cal(A))$ 与倒数第二层预激活 $z_(cal(D))^(\( L - 1 \))$ 之间的联合分布 $p #h(-0.17em) (y_(cal(A)) \, z_(cal(D))^(\( L - 1 \)))$。这里似然 $p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \)))$ 是条件分布 $p #h(-0.17em) (z_(cal(A))^(\( L \)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \)))$ 在观测集 $z_(cal(A))^(\( L \)) arrow.r y_(cal(A))$ 上求值。

我们已经知道这个条件分布的形式，因为它正是我们推导预激活逐层 RG 流所需的同一个对象 @eq:general-layer-conditional。一般而言，这个分布涉及#emph[随机]度规 $hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) = hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))$。然而在无限宽极限下，度规完全#emph[确定]

$hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) arrow.r G_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$，完全不依赖倒数第二层预激活 $z_(cal(D))^(\( L - 1 \))$。因此无限宽下的似然——把确定度规换成核——由

$ p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))) = 1 / sqrt(lr(|2 pi tilde(K)^(\( L \))|)^(n_L)) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) tilde(K)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2)) = p #h(-0.17em) (y_(cal(A))) thin \, $

给出，而我们对倒数第二层后验的表达式 @eq:Bayes-posterior-general 退化为先验：

$ p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) = p #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) thin . $<eq:infinite-width-penultimate-posterior-equals-prior>

由于后验等于先验，我们对 $y_(cal(A))$ 的观测对倒数第二层表征毫无影响；因此我们得出结论：无限宽下没有表征学习。

这种表征学习的缺失源于无限宽下联合分布 $p #h(-0.17em) (z_(cal(D))^(\( ell \)) \, z_(cal(D))^(\( ell + 1 \)))$ 中层间关联的缺失，因此它对所有隐藏层 $ell < L$ 持续存在。这是无限宽假说的另一个坏归纳偏置：无论我们作什么观测集 $y_(cal(A))$，都没有任何数量的新信息能让网络更新其在隐藏层中的表征 $ell < L$。

这种状况有些悲剧，因为拥有许多层的全部意义——事实上是整个深度学习给出的主要动机——就是在那些隐藏层中学习复杂表征。正如接下来将看到的，我们可以通过从无限宽极限退回并考察有限宽效应，解决这种表征学习缺失——以及输出中缺少#emph[连在一起]的问题。#footnote[在 @ch:NTHb 中还将展示同样的表征学习缺失发生在（理论上）用基于梯度学习训练的无限宽网络系综中。这个问题也在 @ch:features 中通过转向有限宽（实践上）得到解决。]

== 有限宽下的贝叶斯推断
<sec:finite-posterior>
本节我们将给出关于有限宽下贝叶斯学习的三条教训。首先，我们将展示有限宽神经网络由于神经元之间非高斯相互作用，自动具有偏向神经关联的归纳偏置，导致自然倾向于 Hebb 学习（@subsec:Hebbian）。带着这一点，我们将反过来通过先计算网络输出 $p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)))$ 的后验分布均值来展示这种学习如何运作——说明先验中的#emph[层内]神经相互作用如何产生输出分量之间的非平凡关联（@subsec:presence-FF-Bayes）——然后计算倒数第二层 $p #h(-0.17em) (z_(cal(B))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)))$ 中预激活的后验分布——说明#emph[层间]相互作用如何产生先验与后验之间非零移动，从而标志有限宽下表征学习的存在（@subsec:presence-RL-Bayes）。

=== Hebb 学习股份有限公司
<subsec:Hebbian>
本小节我们将看到有限宽神经网络具有促进#emph[神经关联]的归纳偏置。为解释#strong[Hebb 学习]，让我们先请荣誉客座演讲者 Donald Hebb 说几句：

#block[
总的观念是一个古老的观念：任何两个细胞或细胞系统若反复同时活跃，就会倾向于变得“相关联”，使得一个中的活动促进另一个中的活动。

Donald Hebb，在其 1949 年经典著作《行为的组织》 \[55\] 中。

]
（#emph[掌声]。）

#block[
非常感谢。

Donald Hebb，杜撰。

]
虽然 Hebb 原本思考的是生物神经元，Hebb 学习也已成为人工神经元系统的流行指导原则。实际上，我们已在讨论有限宽先验分布中神经相互作用存在的许多次中看到了这种神经关联归纳偏置。为使之显明，我们现在将显式确定在初始化时有效预激活分布中一个预激活对另一个的神经影响。

具体地，假设单个输入 $x$ 被送入网络，而我们在第 $ell$ 层检查到第一个预激活 $z_1^(\( ell \)) = caron(z)_1^(\( ell \))$ 的值比典型值大；给定这个非典型值 $caron(z)_1^(\( ell \))$，我们可以问第二个预激活 $z_2^(\( ell \))$ 是否也可能非典型地大。这类神经关联或影响编码在条件分布

$ p #scale(x: 180%, y: 180%)[\(] z_2^(\( ell \)) #scale(x: 180%, y: 180%)[\|] caron(z)_1^(\( ell \)) #scale(x: 180%, y: 180%)[\)] = frac(p #scale(x: 180%, y: 180%)[\(] caron(z)_1^(\( ell \)) \, z_2^(\( ell \)) #scale(x: 180%, y: 180%)[\)], p #scale(x: 180%, y: 180%)[\(] caron(z)_1^(\( ell \)) #scale(x: 180%, y: 180%)[\)]) thin . $<eq:condition-from-one-to-two>

中。注意在无限宽下 $p #scale(x: 180%, y: 180%)[\(] z_2^(\( ell \)) #scale(x: 180%, y: 180%)[\|] caron(z)_1^(\( ell \)) #scale(x: 180%, y: 180%)[\)] = p #scale(x: 180%, y: 180%)[\(] z_2^(\( ell \)) #scale(x: 180%, y: 180%)[\)]$

由于神经元上先验的因子化 @eq:infinite-distribution-factorization，我们立即看到在此极限下完全不存在神经关联。

为计算有限宽网络的这种关联，回忆 @sec:sum-rule 中 $m$ 个神经元上分布的作用量表示 @eq:m-neuron-action：

$ p \( z_1 \, dots.h \, z_m \) prop exp #h(-0.17em) (- g_m / 2 sum_(i = 1)^m z_i^2 + v / 8 sum_(i \, j = 1)^m z_i^2 z_j^2) thin \, $<eq:m-neuron-action-reprint-bayes>

其中我们暂时省略了变量与耦合上的层指标。这里二次耦合 $g_m$ 由表达式 @eq:quadratic-reprint-m-emphasis 隐式给出：

$ 1 / g_m = G^(\( ell \)) - frac(\( m + 2 \), 2 n_(ell - 1)) V^(\( ell \)) / G^(\( ell \)) + O #h(-0.17em) (1 / n^2) thin \, $<eq:quadratic-reprint-m-emphasis-reprinted>

我们强调了耦合对 $m$ 的依赖；类似地，四次耦合由 @eq:quartic-single-input-coupling-for-vertex 给出：

$ v = 1 / n_(ell - 1) V^(\( ell \)) / (G^(\( ell \)))^4 + O #h(-0.17em) (1 / n^2) thin \, $<eq:quartic-reprint-m-emphasis>

在 $1 \/ n$ 的此阶它与 $m$ 无关。在 $m = 1$ 与 $m = 2$ 个神经元上计算作用量表示 @eq:m-neuron-action-reprint-bayes，并把所得分布代入条件分布表达式 @eq:condition-from-one-to-two，我们得到

$ p \( z_2 \| caron(z)_1 \) & prop exp #h(-0.17em) [- g_2 / 2 z_2^2 + v / 8 (z_2^4 + 2 z_2^2 caron(z)_1^2)] thin \, $<eq:conditional-one-two-neuron>

其中与上一节类似，对这种条件分布我们只需跟踪作用量中依赖 $z_2$ 的项。

有了条件分布，让我们计算一些条件期望。由于这个分布在 $z_2$ 中显明是偶的，即在符号翻转 $z_2 arrow.l.r - z_2$ 下不变，所有奇数点关联函数都消失，包括条件均值。这意味着第一个非平凡可观测量是两点关联函数或条件方差：

$ integral d z_2 med p \( z_2 \| caron(z)_1 \) thin z_2^2 = & frac(integral d z_2 med exp #h(-0.17em) [- g_2 / 2 z_2^2 + v / 8 (z_2^4 + 2 z_2^2 caron(z)_1^2)] z_2^2, integral d z_2 med exp #h(-0.17em) [- g_2 / 2 z_2^2 + v / 8 (z_2^4 + 2 z_2^2 caron(z)_1^2)]) thin\
= & frac(integral d z_2 med e^(- frac(g_2 z_2^2, 2)) [z_2^2 + v / 8 (z_2^6 + 2 z_2^4 caron(z)_1^2) + O #h(-0.17em) (v^2)], integral d z_2 med e^(- frac(g_2 z_2^2, 2)) [1 + v / 8 (z_2^4 + 2 z_2^2 caron(z)_1^2) + O #h(-0.17em) (v^2)]) thin\
= & frac(g_2^(- 1) + v / 8 (15 g_2^(- 3) + 6 g_2^(- 2) caron(z)_1^2), 1 + v / 8 (3 g_2^(- 2) + 2 g_2^(- 1) caron(z)_1^2)) + O #h(-0.17em) (v^2) thin\
= & g_2^(- 1) + v / 2 g_2^(- 2) (3 g_2^(- 1) + caron(z)_1^2) + O #h(-0.17em) (v^2) thin . $<eq:Hebbian-calc-middle>

上面第一行我们在分子中用 @eq:conditional-one-two-neuron，同时计算分母中的归一化；第二行把分子分母都按 $v$ 展开；第三行计算了单变量高斯积分；最后一行把分母按 $v$ 展开。代入二次耦合 @eq:quadratic-reprint-m-emphasis-reprinted 和四次耦合 @eq:quartic-reprint-m-emphasis，并恢复层指标，我们得到

$ integral d z_2^(\( ell \)) med p #h(-0.17em) (z_2^(\( ell \)) #scale(x: 180%, y: 180%)[\|] caron(z)_1^(\( ell \))) (z_2^(\( ell \)))^2 = G^(\( ell \)) + 1 / 2 [(caron(z)_1^(\( ell \)))^2 - G^(\( ell \))] [frac(V^(\( ell \)), n_(ell - 1) (G^(\( ell \)))^2)] + O #h(-0.17em) (1 / n^2) thin . $<eq:conditional-variance>

顺便记下供后用：通过把神经元指标替换为 $1 \, 2 arrow.r i_1 \, i_2$（$i_1 eq.not i_2$），这个结果对任意不同神经元对成立。

这个条件方差 @eq:conditional-variance 体现了一些非常有趣的物理。如果观测值 $(caron(z)_1^(\( ell \)))^2$ 大于/小于其期望值 $bb(E) [(z_1^(\( ell \)))^2] = G^(\( ell \))$，那么 $z_2^(\( ell \))$ 的方差本身将大于/小于典型值。因此 $z_1^(\( ell \))$ 和 $z_2^(\( ell \))$ 关联它们的非典型发放。#footnote[你也许记得、也许不记得 @sec:not-Gauss 中脚注 @footnote-kurtosis 说过，非平凡连通四点关联函数可作为离群值可能性的度量。在统计学中，对单变量分布这称为#emph[超额峰度]；这里我们看到一个多神经元推广（显然可以称为#emph[余峰度]）。特别地，观测到离群值 $z_1^(\( ell \)) = caron(z)_1^(\( ell \))$ 意味着我们也更可能看到 $z_2^(\( ell \))$ 的离群值。在附录 @app:mi-stuff 末尾，我们将提供这一现象的信息论重述，也会进一步阐明网络应有多深才能最好利用它。] 这个效应正比于 @eq:conditional-variance 第二个方括号中的归一化四点顶点；正如我们从 @eq:k-star-equals-zero-normalized-four-point-scaling-law 和 @eq:vertex-scaling-law 知道的，在临界点时它在各普适类中正比于 $ell \/ n$。换句话说，更深的层有建立更多神经关联的归纳偏置。此外，这些关联的存在仅由有限宽下诱导的有效作用量中的相互作用介导。正如我们很快将展示的，非平凡表征学习正是这类关联的直接后裔。

注意这个结果应解释为对非典型性的#emph[倾向]而非#emph[保证]。由于条件方差 @eq:conditional-variance 适用于任意神经元对，在给定某个神经元 $i_(*)$ 范数大于/小于期望的条件下，所有其他满足 $i eq.not i_(*)$ 的神经元都更可能具有更大/更小的范数，虽然不是全部都会。在网络的一个给定实际实现中，那些碰巧具有更大/更小范数的神经元就是随着学习进展更可能与 $i_(*)$ 发展关联的神经元。

Hebb 学习常被概括为口号：#emph[一起发放的神经元，连在一起]。我们这里看到，在非典型发放 $caron(z)_1$ 条件下，另一个预激活（例如 $z_2$）更可能本身也具有非典型发放。有限宽网络这种#emph[一起发放]的倾向是贝叶斯学习之前先验信念的归纳偏置，也是基于梯度学习之前初始化分布的归纳偏置。为理解#emph[连在一起]部分，现在让我们考虑贝叶斯后验。#footnote[对某些人工神经元模型——如 Hopfield 网络——Hebbian 学习常被#emph[手动]加入。例如，这类网络显式实现 Hebbian 原则的一种学习规则是：对给定输入 $x$ 观测到活动 $z_i \( x \)$ 和 $z_j \( x \)$ 时，按 $W_(i j) prop z_i \( x \) z_j \( x \)$ 更新连接两个神经元 $i$ 和 $j$ 的权重。

相比之下，任何有限宽前馈神经网络都应#emph[自然地]自动纳入 Hebb 学习。为进一步强调这一点，在 @ch:eot 中我们将对梯度下降更新作类似计算。由于先验与初始化分布形式相同，我们预期所有学到的有限宽网络都会自动纳入 Hebb 学习原则，无论这种学习是贝叶斯的还是基于梯度的。]

=== 让我们连在一起
<subsec:presence-FF-Bayes>
让我们从更多回忆开始，透过我们现已调好的贝叶斯透镜。回忆 @eq:general-ell-action：在大但有限宽下，预激活上的先验分布是近高斯的：

$ p #h(-0.17em) (z_(cal(D))^(\( L \))) & prop exp #h(-0.17em) #scale(x: 300%, y: 300%)[\[] - 1 / 2 sum_(j = 1)^(n_L) sum_(delta_1 \, delta_2 in cal(D)) g^(delta_1 delta_2) z_(j \; delta_1)^(\( L \)) z_(j \; delta_2)^(\( L \)) thin\
 & quad quad quad med med + 1 / 8 sum_(j \, k = 1)^(n_L) sum_(delta_1 \, dots.h \, delta_4 in cal(D)) v^(\( delta_1 delta_2 \) \( delta_3 delta_4 \)) z_(j \; delta_1)^(\( L \)) z_(j \; delta_2)^(\( L \)) thin z_(k \; delta_3)^(\( L \)) z_(k \; delta_4)^(\( L \)) + dots.h #scale(x: 300%, y: 300%)[\]] thin . $<eq:general-ell-action-reprint>

提醒一下，二次耦合 $g^(delta_1 delta_2) equiv g_(\( L \))^(delta_1 delta_2)$（@eq:two-point-match-general）和四次耦合 $v^(\( delta_1 delta_2 \) \( delta_3 delta_4 \)) equiv v_(\( L \))^(\( delta_1 delta_2 \) \( delta_3 delta_4 \))$（@eq:four-point-match-general）显式依赖数据集 $cal(D)$ 中的输入组，并隐式依赖 $cal(H)$yperparameters $C_b$ 和 $C_W$、宽度 $n_ell$ 和深度 $L$。由于先验中不同输出预激活之间存在非零的#emph[层内]相互作用，网络输出各分量在后验中将有非零关联。

正如在无限宽下所做，我们从先验分布 @eq:general-ell-action-reprint 开始，然后通过代入观测 $z_(i \; tilde(alpha))^(\( L \)) arrow.r y_(i \; tilde(alpha))$ 并跟踪对剩余变量 $z_(i \; dot(beta))^(\( L \))$ 的依赖，得到后验分布 $p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) prop p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \)))$。对作用量中的二次项，用与无限宽极限（@subsec:absence-FF-Bayes）完全相同的操作，用有限宽下的二次耦合 $K^(delta_1 delta_2) arrow.r g^(delta_1 delta_2)$ 替换逆核，我们得到

$  & 1 / 2 sum_(j = 1)^(n_L) sum_(delta_1 \, delta_2 in cal(D)) g^(delta_1 delta_2) z_(j \; delta_1)^(\( L \)) z_(j \; delta_2)^(\( L \)) #scale(x: 180%, y: 180%)[\|]_(z_(i \; tilde(alpha))^(\( L \)) = y_(i \; tilde(alpha))) thin\
= & med "常数" + 1 / 2 sum_(j = 1)^(n_L) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) bb(G)^(dot(beta)_1 dot(beta)_2) (z_(j \; dot(beta)_1)^(\( L \)) - m_(j \; dot(beta)_1)) (z_(j \; dot(beta)_2)^(\( L \)) - m_(j \; dot(beta)_2)) thin \, $<eq:quardratic-posterior>

带有#emph[朴素]后验均值

$ m_(i \; dot(beta)) equiv sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) g_(dot(beta) tilde(alpha)_1) tilde(g)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) thin \, $<eq:naive-mean>

和#emph[朴素]后验协方差

$ bb(G)_(dot(beta)_1 dot(beta)_2) equiv g_(dot(beta)_1 dot(beta)_2) - sum_(tilde(alpha)_3 \, tilde(alpha)_4 in cal(A)) g_(dot(beta)_1 tilde(alpha)_3) tilde(g)^(tilde(alpha)_3 tilde(alpha)_4) g_(tilde(alpha)_4 dot(beta)_2) thin . $<eq:naive-posterior-variance>

这里说#emph[朴素]，是因为还需考虑来自作用量四次项的额外修正。让我们显式看看这对后验均值如何运作。

给定观测到的真实输出 $y_(i \; tilde(alpha))$ 和以朴素后验均值 $m_(i \; dot(beta))$ 为中心的二次项 @eq:quardratic-posterior，自然以

$ Phi_(i \; delta) equiv (y_(i \; tilde(alpha)) med \, med m_(i \; dot(beta))) = #scale(x: 180%, y: 180%)[\(] y_(i \; tilde(alpha)) med \, med sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) g_(dot(beta) tilde(alpha)_1) tilde(g)^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_2) #scale(x: 180%, y: 180%)[\)] thin \, $<eq:posmean-definition>

为中心，并定义涨落变量 $w_(i \; dot(beta)) equiv z_(i \; dot(beta))^(\( L \)) - m_(i \; dot(beta))$，以便把分解

$ z_(i \; delta)^(\( L \)) = (z_(i \; tilde(alpha))^(\( L \)) med \, med z_(i \; dot(beta))^(\( L \))) arrow.r (y_(i \; tilde(alpha)) med \, med m_(i \; dot(beta)) + w_(i \; dot(beta))) = Phi_(i \; delta) + (0 \, med w_(i \; dot(beta))) thin \, $<eq:posterior-mean-finite-width-decomposition>

代入作用量 @eq:general-ell-action-reprint，从而使划分为子样本 $cal(D) = cal(A) union cal(B)$ 显现。用这个涨落，二次项 @eq:quardratic-posterior 取形式

$ "常数" + 1 / 2 sum_(j = 1)^(n_L) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) bb(G)^(dot(beta)_1 dot(beta)_2) w_(j \; dot(beta)_1) w_(j \; dot(beta)_2) thin \, $

而四次项可以求值为

$  & cal(Q) #h(-0.17em) (w) equiv #scale(x: 300%, y: 300%)[\[] 1 / 8 sum_(j \, k = 1)^(n_L) sum_(delta_1 \, dots.h \, delta_4 in cal(D)) v^(\( delta_1 delta_2 \) \( delta_3 delta_4 \)) z_(j \; delta_1)^(\( L \)) z_(j \; delta_2)^(\( L \)) med z_(k \; delta_3)^(\( L \)) z_(k \; delta_4)^(\( L \)) #scale(x: 300%, y: 300%)[\]] #scale(x: 300%, y: 300%)[\|]_(z_(i \; tilde(alpha))^(\( L \)) = Phi_(i \; tilde(alpha)) \; med z_(i \; dot(beta))^(\( L \)) = Phi_(i \; dot(beta)) + w_(i \; dot(beta))) thin\
= & med "常数" + 4 / 8 sum_j sum_(dot(beta)_1 in cal(B)) w_(j \; dot(beta)_1) (sum_k sum_(delta_1 \, delta_2 \, delta_3 in cal(D)) v^(\( dot(beta)_1 delta_1 \) \( delta_2 delta_3 \)) Phi_(j \; delta_1) Phi_(k \; delta_2) Phi_(k \; delta_3)) thin\
 & + 2 / 8 sum_j sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) w_(j \; dot(beta)_1) w_(j \; dot(beta)_2) (sum_k sum_(delta_1 \, delta_2 in cal(D)) v^(\( dot(beta)_1 dot(beta)_2 \) \( delta_1 delta_2 \)) Phi_(k \; delta_1) Phi_(k \; delta_2)) thin\
 & + 4 / 8 sum_(j \, k) sum_(dot(beta)_1 \, dot(beta)_2 in cal(B)) w_(j \; dot(beta)_1) w_(k \; dot(beta)_2) (sum_(delta_1 \, delta_2 in cal(D)) v^(\( dot(beta)_1 delta_1 \) \( dot(beta)_2 delta_2 \)) Phi_(j \; delta_1) Phi_(k \; delta_2)) thin\
 & + 4 / 8 sum_(j \, k) sum_(dot(beta)_1 \, dot(beta)_2 \, dot(beta)_3 in cal(B)) w_(j \; dot(beta)_1) w_(j \; dot(beta)_2) w_(k \; dot(beta)_3) (sum_(delta_1 in cal(D)) v^(\( dot(beta)_1 dot(beta)_2 \) \( dot(beta)_3 delta \)) Phi_(k \; delta_1)) thin\
 & + 1 / 8 sum_(j \, k) sum_(dot(beta)_1 \, dots.h \, dot(beta)_4 in cal(B)) w_(j \; dot(beta)_1) w_(j \; dot(beta)_2) med w_(k \; dot(beta)_3) w_(k \; dot(beta)_4) (v^(\( dot(beta)_1 dot(beta)_2 \) \( dot(beta)_3 dot(beta)_4 \))) thin . $<eq:posterior-quartic>

给定所有这些表达式，我们最终可以通过计算如下期望确定真正的后验均值：

$ integral d z_(cal(B))^(\( L \)) p #h(-0.17em) (z_(cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) z_(i \; dot(beta))^(\( L \)) = & integral d z_(cal(B))^(\( L \)) frac(p #h(-0.17em) (y_(cal(A)) \, z_(cal(B))^(\( L \))), p #scale(x: 120%, y: 120%)[\(] y_(cal(A)) #scale(x: 120%, y: 120%)[\)]) z_(i \; dot(beta))^(\( L \))\
= & m_(i \; dot(beta)) + integral d w_(cal(B)) thin frac(p #h(-0.17em) (y_(cal(A)) \, med m_(cal(B)) + w_(cal(B))), p \( y_(cal(A)) \)) w_(i \; dot(beta)) thin\
= & m_(i \; dot(beta)) + ⟨#h(-0.17em) #h(-0.17em) ⟨w_(i \; dot(beta)) e^(cal(Q) (w))⟩ #h(-0.17em) #h(-0.17em)⟩_(bb(G)) / ⟨#h(-0.17em) ⟨e^(cal(Q) (w))⟩ #h(-0.17em)⟩_(bb(G)) thin\
= & m_(i \; dot(beta)) + ⟨#h(-0.17em) #h(-0.17em) ⟨w_(i \; dot(beta)) [1 + cal(Q) #h(-0.17em) (w)]⟩ #h(-0.17em) #h(-0.17em)⟩_(bb(G)) / ⟨#h(-0.17em) ⟨1 + cal(Q) #h(-0.17em) (w)⟩ #h(-0.17em)⟩_(bb(G)) + O #h(-0.17em) (v^2) thin\
= & m_(i \; dot(beta)) + ⟨#h(-0.17em) #h(-0.17em) ⟨w_(i \; dot(beta)) cal(Q) #h(-0.17em) (w)⟩ #h(-0.17em) #h(-0.17em)⟩_(bb(G)) + O #h(-0.17em) (v^2) thin \, $<eq:posterior-mean-at-finite-width>

其中第一行对后验 @eq:BB-NN 使用贝叶斯规则；第二行在两处插入分解 @eq:posterior-mean-finite-width-decomposition；第三行分离出四次项，以把后验期望改写为关于朴素后验协方差 $bb(G)$ 的高斯期望除以分布的归一化；第四行展开指数；最后一行用了涨落在高斯期望中均值为零 $⟨#h(-0.17em) #h(-0.17em) ⟨w_(i \; dot(beta))⟩ #h(-0.17em) #h(-0.17em)⟩_(bb(G)) = 0$。现在代入四次项表达式 @eq:posterior-quartic 并作威克收缩，我们可以计算剩余高斯期望：

$  & m_(i \; dot(beta)) + ⟨#h(-0.17em) #h(-0.17em) ⟨w_(i \; dot(beta)) cal(Q) (w)⟩ #h(-0.17em) #h(-0.17em)⟩_(bb(G)) thin\
= & m_(i \; dot(beta)) + 1 / 2 sum_(dot(beta)_1 in cal(B)) bb(G)_(dot(beta) dot(beta)_1) (sum_k sum_(delta_1 \, delta_2 \, delta_3 in cal(D)) v^(\( dot(beta)_1 delta_1 \) \( delta_2 delta_3 \)) Phi_(i \; delta_1) Phi_(k \; delta_2) Phi_(k \; delta_3)) thin\
 & + 1 / 2 sum_(dot(beta)_1 \, dot(beta)_2 \, dot(beta)_3 in cal(B)) (n_L bb(G)_(dot(beta)_1 dot(beta)_2) bb(G)_(dot(beta) dot(beta)_3) + 2 bb(G)_(dot(beta) dot(beta)_1) bb(G)_(dot(beta)_2 dot(beta)_3)) (sum_(delta_1 in cal(D)) v^(\( dot(beta)_1 dot(beta)_2 \) \( dot(beta)_3 delta_1 \)) Phi_(i \; delta_1)) thin . $<eq:mean-posterior-prediction-by-exact-Bayesian-at-finite-width>

于是我们看到，朴素后验均值 @eq:naive-mean 被若干依赖 $v$ 的项进一步修正。

为从这个复杂表达式提取一些物理，注意由 $Phi$（@eq:posmean-definition）的定义，$Phi_(i \; delta)$ 的第 $i$ 个分量依赖我们观测 $y_(i \; tilde(alpha))$ 的第 $i$ 个分量。这特别意味着上面的项 $prop sum_k Phi_(i \; delta_1) Phi_(k \; delta_2) Phi_(k \; delta_3)$ 纳入了来自观测到的真实输出所有分量的信息。换句话说，来自观测输出第 $k$ 个分量的信息成功影响了 $i eq.not k$ 时第 $i$ 个分量的后验均值预测。这意味着在有限宽下，后验输出各分量之间存在依赖：

$ p #h(-0.17em) (z_(i \; cal(B))^(\( L \)) \, z_(k \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(i \; cal(A)) \, y_(k \; cal(A))) eq.not p #h(-0.17em) (z_(i \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(i \; cal(A))) thin p #h(-0.17em) (z_(k \; cal(B))^(\( L \)) #scale(x: 180%, y: 180%)[\|] y_(k \; cal(A))) thin . $<eq:stat-dependence-as-good-posterior>

后验分布的这一性质继承自 @subsec:Hebbian 中讨论的有限宽先验中存在的非平凡#emph[一起发放]归纳偏置 $p #scale(x: 180%, y: 180%)[\(] z_i^(\( L \)) #scale(x: 180%, y: 180%)[\|] z_k^(\( L \)) #scale(x: 180%, y: 180%)[\)]$。后验输出各分量之间的依赖 @eq:stat-dependence-as-good-posterior 是我们后验信念学会#emph[连在一起]的标志；当我们在下一节再次考虑表征学习时，将看到这一点的进一步表现。

在继续之前，我们应处理实践问题。实践上，计算贝叶斯学习的有限宽预测 @eq:posterior-mean-at-finite-width 比无限宽时在计算上更不可行。特别地，计算四次耦合涉及先#emph[表示]四点顶点——一个 $N_(cal(A)) times N_(cal(A)) times N_(cal(A)) times N_(cal(A))$ 维张量——然后与逆核作乘法收缩。因此，贝叶斯学习的计算代价和内存需求都随观测——即数据集 $cal(A)$ 大小——可怕地快速增长。不过请#emph[别恐慌]：我们越来越接近可以向你展示基于梯度学习如何在有限宽下解决所有这些实践困难。

=== 表征学习的存在
<subsec:presence-RL-Bayes>
有限宽后验均值预测的各分量可以纳入来自我们对其他分量观测的信息，这一事实提示这些观测也可能被用来在隐藏层中建立表征。这里我们将展示，这种#emph[表征学习]确实在有限宽下发生，是非零#emph[层间]相互作用的直接后果。

与无限宽下的平行小节（@subsec:absence-RL-Bayes）类似，我们可以通过考虑给定观测 $y_(cal(A))$ 时倒数第二层 $ell = L - 1$ 在整个样本集 $cal(D)$ 上的后验分布来研究表征学习。特别地，为展示倒数第二层表征的#emph[特征]如何演化，我们的目标是计算倒数第二层可观测量 $cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))$ 关于后验的期望相对于关于先验的期望的变化：

$ overline(macron(d) cal(O)) equiv integral d z_(cal(D))^(\( L - 1 \)) p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) - integral d z_(cal(D))^(\( L - 1 \)) p #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) thin \, $<eq:posterior-minus-prior>

其中 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))$ 和 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A)))$ 分别是先验和后验分布。这个期望差在无限宽极限下严格为零，因为倒数第二层后验恰好等于倒数第二层先验 @eq:infinite-width-penultimate-posterior-equals-prior。反之，非零差将意味着倒数第二层预激活在作出观测 $y_(cal(A))$ 后被更新。这样的#emph[更新]是表征学习的直接化身。

和之前一样，由贝叶斯规则，我们可以把给定观测 $y_(cal(A))$ 时倒数第二层预激活 $z_(cal(D))^(\( L - 1 \))$ 的后验分布写成

$ p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) = frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))) p #h(-0.17em) (z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A)))) thin . $<eq:Bayes-posterior-general-reprint>

和之前一样，似然 $p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \)))$ 是条件分布 $p #h(-0.17em) (z_(cal(A))^(\( L \)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \)))$ 在观测集 $z_(cal(A))^(\( L \)) arrow.r y_(cal(A))$ 上求值。借助后验表达式 @eq:Bayes-posterior-general-reprint，我们可以把贝叶斯学习后的更新 $overline(macron(d) cal(O))$ 表达为

$ overline(macron(d) cal(O)) = bb(E) [frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A)))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] - bb(E) [cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] thin . $<eq:different-of-expectations>

一如既往，完整期望 $bb(E) [thin dot.op thin]$ 是关于#emph[先验]或初始化分布 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))$ 求值的；所有学习总是通过像上面那样插入其他因子来显式表示。

现在让我们确定这个插入——似然与证据之比

$ frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A)))) thin \, $<eq:likelihood-to-evidence-ratio>

——如何依赖预激活 $z_(cal(D))^(\( L - 1 \))$。正如在无限宽例子中所指出的，我们已经在 @eq:general-layer-conditional 中算出了这个似然的形式，即层间条件分布。在当前语境和记号中，似然读作

$ p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))) = 1 / sqrt(lr(|2 pi hat(G)^(\( L \))|)^(n_L)) exp #h(-0.17em) (- 1 / 2 sum_(i = 1)^(n_L) sum_(tilde(alpha)_1 \, tilde(alpha)_2 in cal(A)) hat(G)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_2) y_(i \; tilde(alpha)_1) y_(i \; tilde(alpha)_2)) thin \, $<eq:general-layer-conditional-reprint>

其中提醒一下，#emph[随机度规] $hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) = hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) #h(-0.17em) (z_(cal(A))^(\( L - 1 \)))$ 显式依赖倒数第二层中的预激活 $z_(i \; cal(A))^(\( L - 1 \))$。#footnote[严格来说，这里我们应把随机度标记作 $hat(tilde(G))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$，以表明我们聚焦于 $cal(D)$ 上完整随机度规的 $N_(cal(A))$ 乘 $N_(cal(A))$ 子矩阵 $hat(G)_(delta_1 delta_2)^(\( L \))$。出现在 @eq:general-layer-conditional-reprint 中的是这个子矩阵 $hat(tilde(G))_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 的矩阵逆——而不是完整矩阵 $hat(G)_(delta_1 delta_2)^(\( L \))$ 之逆的 $\( tilde(alpha)_1 \, tilde(alpha)_2 \)$ 块。由于这个带帽子的波浪号看起来荒唐——而且我们在记号方面已经负担过重——如果你答应记住这个告诫，我们就为大家行个方便，暂时省略这个波浪号。] <foot:gross-tilde-hat> 因此，随机度规在这里充当耦合，诱导第 $\( L - 1 \)$ 层预激活与观测 $y_(cal(A))$ 之间的层间相互作用。正如我们将看到的，这赋予 $z_(cal(D))^(\( L - 1 \))$ 上更新后的分布对 $y_(cal(A))$ 的依赖。

到现在应当相当熟悉，我们可以把随机度规分解为均值与涨落：

$ hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) equiv G_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) + accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) thin \, $

借此，似然 @eq:general-layer-conditional-reprint 可以像我们先前在 @eq:second-layer-stochastic-exponential 和 @eq:second-layer-stochastic-determinant 中那样按 Schwinger-Dyson 作泰勒展开。在第一个非平凡阶，我们得到似然与证据之比 @eq:likelihood-to-evidence-ratio 为

$  & frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A))))\
= & frac(1, p #h(-0.17em) (y_(cal(A))) sqrt(lr(|2 pi G^(\( L \))|)^(n_L))) [1 #h(-0.17em) + 1 / 2 #h(-0.17em) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) G_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) G_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) #h(-0.17em) sum_(i = 1)^(n_L) #h(-0.17em) (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) #h(-0.17em) - #h(-0.17em) G_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (Delta^2) #h(-0.17em)] thin #h(-0.17em) . $<eq:SD-for-likelihood-to-evidence-ratio>

这里方括号前的预因子相对于变量 $z_(cal(D))^(\( L - 1 \))$ 是常数，因此计算更新 $overline(macron(d) cal(O))$（@eq:different-of-expectations）所需的全部相关依赖隐含地包含在度规涨落 $accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))$ 中。于是，我们可以通过对方括号中的量积分来计算任意可观测量的后验期望——即 @eq:different-of-expectations 中的第一个期望——只要我们同时除以“$1$”对同一量的积分以正确归一化。带着这个现已熟悉的技巧，我们可以把后验期望改写为

$  & frac(bb(E) {cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) #h(-0.17em) [1 + 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) #h(-0.17em) accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) G_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) G_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) G_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (Delta^2)]}, bb(E) [1 + 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4) #h(-0.17em) accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) G_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) G_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) G_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) #h(-0.17em) + #h(-0.17em) O #h(-0.17em) (Delta^2)]) thin\
= & bb(E) [cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] thin\
 & + 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) bb(E) [accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] G_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) G_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) G_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) + O #h(-0.17em) (1 / n^2) thin \, $

其中我们实际所做细节藏在这个脚注里。#footnote[我们把额外 $O #h(-0.17em) (Delta^2)$ 部分当作 $O #h(-0.17em) (1 \/ n^2)$ 处理的原因藏在正文地毯下。要掀开地毯，先让我们示意地把似然与证据之比 @eq:SD-for-likelihood-to-evidence-ratio 表示为 $"常数" times [1 + sharp_1 Delta G + sharp_2 \( Delta G \)^2 + O #h(-0.17em) (Delta^3)]$。那么后验期望变为

$  & frac(bb(E) {cal(O) [1 + sharp_1 Delta G + sharp_2 \( Delta G \)^2 + O #h(-0.17em) (Delta^3)]}, bb(E) [1 + sharp_1 Delta G + sharp_2 \( Delta G \)^2 + O #h(-0.17em) (Delta^3)]) = frac(bb(E) [cal(O)] + sharp_1 bb(E) [cal(O) Delta G] + sharp_2 bb(E) [(Delta G)^2 cal(O)] + O #h(-0.17em) (1 \/ n^2), 1 + sharp_2 bb(E) [\( Delta G \)^2] + O #h(-0.17em) (1 \/ n^2)) thin\
= & bb(E) [cal(O)] + sharp_1 bb(E) [cal(O) Delta G] + sharp_2 {bb(E) [(Delta G)^2 cal(O)] - bb(E) [(Delta G)^2] bb(E) [cal(O)]} + O #h(-0.17em) (1 \/ n^2) thin . $

把可观测量分解为均值与涨落 $cal(O) = bb(E) [cal(O)] + Delta cal(O)$，我们看到正比于系数 $sharp_2$ 的项为 $bb(E) [O #h(-0.17em) (Delta^3)] = O #h(-0.17em) (1 \/ n^2)$，因而可以忽略，而领头有限宽修正不能忽略：

$sharp_1 bb(E) [cal(O) Delta G] = sharp_1 bb(E) [Delta cal(O) Delta G] = O #h(-0.17em) (1 \/ n)$。] 我们看到第一项只是先验期望，而第二项表达更新 $overline(macron(d) cal(O))$（@eq:posterior-minus-prior）。最后，只取 $1 \/ n$ 阶的领头有限宽修正并恢复波浪号以正确表示仅在 $cal(A)$ 上的子矩阵，我们可以写出在 $1 \/ n$ 领头非平凡阶对任意倒数第二层可观测量的更新的非常一般的表达式：

$ overline(macron(d) cal(O)) = 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) bb(E) [accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] tilde(K)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) tilde(K)_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i^(n_L) (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) tilde(K)_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) thin . $<eq:update-bayes-penultimate-formula>

再次请小心，记住 @eq:update-bayes-penultimate-formula 中的 $bb(E) [thin dot.op thin]$ 是关于先验分布 $p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))$ 求值的。还要注意更新 @eq:update-bayes-penultimate-formula 中唯一的期望正是随机度规与可观测量的协方差：

$ bb(E) [accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] = bb(E) [hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] - bb(E) [hat(G)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))] bb(E) [cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] thin . $

正如我们在那个藏在地毯下的脚注中处理的，对一般一阶可观测量，这个协方差被 $1 \/ n$ 压低但非零。因此我们看到，在大但有限宽 $\( 1 lt.double n < oo \)$ 下，这类可观测量被更新：表征被学习了。

为看清这如何运作，考虑一个具体例子。最简单的可观测量原来是激活的平均范数

$ cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) equiv 1 / n_(L - 1) sum_(j = 1)^(n_(L - 1)) sigma_(j \; delta_1)^(\( L - 1 \)) sigma_(j \; delta_2)^(\( L - 1 \)) thin \, $

如果我们也回忆度规涨落的显式形式 @eq:metric-fluctuation-general-layer

$ accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) = C_W^(\( L \)) 1 / n_(L - 1) sum_(j = 1)^(n_(L - 1)) (sigma_(j \; tilde(alpha)_1)^(\( L - 1 \)) sigma_(j \; tilde(alpha)_2)^(\( L - 1 \)) - bb(E) [sigma_(j \; tilde(alpha)_1)^(\( L - 1 \)) sigma_(j \; tilde(alpha)_2)^(\( L - 1 \))]) thin . $

我们可以把它分解为均值与涨落：

$ cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) = bb(E) [cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 1 \)))] + 1 / C_W^(\( L \)) accent(Delta G, ̂)_(delta_1 delta_2)^(\( L \)) thin \, $

然后代入领头阶有限宽更新表达式 @eq:update-bayes-penultimate-formula，我们得到

$ overline(macron(d) cal(O)) = & frac(1, 2 C_W^(\( L \))) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) bb(E) [accent(Delta G, ̂)_(delta_1 delta_2)^(\( L \)) accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \))] tilde(K)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) tilde(K)_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) tilde(K)_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) thin\
= & frac(1, 2 n_(L - 1) C_W^(\( L \))) sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) V_(\( delta_1 delta_2 \) \( tilde(alpha)_1 tilde(alpha)_2 \))^(\( L \)) tilde(K)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) tilde(K)_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) tilde(K)_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) thin \, $

其中第二行用了四点顶点用度规涨落两点函数给出的定义 @eq:vertex-in-terms-of-metric-fluctuation。由于这个顶点刻画输出分布的非高斯性，我们在这里显式看到相互作用如何介导对倒数第二层激活的更新。此外，领头因子 $1 \/ n_(L - 1)$ 清楚表明这个更新是有限宽效应。进一步，最后一个括号中的项表明更新显式依赖我们对输出的观测 $y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4)$ 与我们对它们的先验期望 $bb(E) [z_(i \; tilde(alpha)_3)^(\( L \)) z_(i \; tilde(alpha)_4)^(\( L \))] equiv tilde(K)_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \)) + O #h(-0.17em) (1 \/ n)$ 之间的差。这意味着观测实际上在#emph[向后]传播，以诱导隐藏层表征的变化。#footnote[这种向后传播或#emph[反向传播]也会继续进入更浅的隐藏层。然而在第 $\( L - 2 \)$ 层，后验更新原来是 $O #h(-0.17em) (1 \/ n^2)$ 阶。直观上这合理，因为倒数第二层 $\( L - 1 \)$ 中表征的变化已经低了一个 $1 \/ n$ 因子，而在回到第 $\( L - 2 \)$ 层时又因层间相互作用的 $1 \/ n$ 压低而进一步被压低。

数学上，我们可以把对第 $\( L - 2 \)$ 层可观测量 $cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 2 \)))$ 的更新视为

$ overline(macron(d) cal(O)) equiv integral d z_(cal(D))^(\( L - 2 \)) p #h(-0.17em) (z_(cal(D))^(\( L - 2 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 2 \))) - integral d z_(cal(D))^(\( L - 2 \)) p #h(-0.17em) (z_(cal(D))^(\( L - 2 \))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 2 \))) thin . $<eq:posterior-minus-prior-two-layers-back>

通过贝叶斯、求和与乘积规则的链条，这个公式中的后验插入由如下边缘化给出：

$ p #h(-0.17em) (z_(cal(D))^(\( L - 2 \)) #scale(x: 180%, y: 180%)[\|] y_(cal(A))) = frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 2 \))) p #h(-0.17em) (z_(cal(D))^(\( L - 2 \))), p #h(-0.17em) (y_(cal(A)))) = integral d z_(cal(D))^(\( L - 1 \)) frac(p #h(-0.17em) (y_(cal(A)) #scale(x: 180%, y: 180%)[\|] z_(cal(D))^(\( L - 1 \))), p #h(-0.17em) (y_(cal(A)))) p #h(-0.17em) (z_(cal(D))^(\( L - 1 \)) \, z_(cal(D))^(\( L - 2 \))) thin . $

从这里，通过与导出倒数第二层更新方程 @eq:update-bayes-penultimate-formula 相同的一组操作，我们得到

$ overline(macron(d) cal(O)) = 1 / 2 sum_(tilde(alpha)_1 \, dots.h \, tilde(alpha)_4 in cal(A)) bb(E) [accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 2 \)))] tilde(K)_(\( L \))^(tilde(alpha)_1 tilde(alpha)_3) tilde(K)_(\( L \))^(tilde(alpha)_2 tilde(alpha)_4) sum_i^(n_L) (y_(i \; tilde(alpha)_3) y_(i \; tilde(alpha)_4) #h(-0.17em) - #h(-0.17em) tilde(K)_(tilde(alpha)_3 tilde(alpha)_4)^(\( L \))) + O #h(-0.17em) (1 / n^2) thin . $<eq:update-bayes-two-layers-back-formula>

因此，为展示这个变化是 $O #h(-0.17em) (1 \/ n^2)$ 阶，我们需要展示#emph[层间关联]

$ bb(E) [accent(Delta G, ̂)_(tilde(alpha)_1 tilde(alpha)_2)^(\( L \)) #h(-0.17em) (z_(cal(D))^(\( L - 1 \))) cal(O) #h(-0.17em) (z_(cal(D))^(\( L - 2 \)))] thin \, $<eq:interlayer-next-layer>

是 $O #h(-0.17em) (1 \/ n^2)$ 阶。这在以后最迅速完成，先用公式 @eq:no-weight-insertion-general（$ell = L - 2$），再用相关技巧 @eq:SD-again。如果你愿意接受挑战，请翻到前面，在 @eq:SD-again 旁写个注记提醒自己回到 @subsec:presence-RL-Bayes 中的脚注 @foot:come-back-to-me。#emph[剧透警告：] 你实际上应该发现 @eq:interlayer-next-layer 是 $O #h(-0.17em) (1 \/ n^2)$ 阶。] <foot:come-back-to-me>

虽然也许在实践中不太有用，这个对有限宽下表征学习的贝叶斯分析，将作为研究 @ch:features 中有限宽下基于梯度学习发生的类似表征学习的理论蓝图。现在，既然这些关于基于梯度学习的暗示已经积累了利息，你一定非常兴奋想翻到下一章了！
