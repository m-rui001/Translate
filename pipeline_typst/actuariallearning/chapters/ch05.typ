#import "../template.typ": *

= 第 5 章　广义线性模型

前几章的大部分理论都基于不同观测之间具有相似性（或同质性）这一假设。这通过对观测值作独立同分布（i.i.d.）假设来表达，例如参见第 3.3.2 节。在许多实际应用中，这种同质性假设并不合理，例如可以想到汽车保险定价，其中不同汽车驾驶员具有不同的驾驶经验，并且驾驶不同的汽车；或者健康保险，其中投保人可能具有不同的性别和年龄。图 5.1 展示了一个健康保险示例，其中索赔额取决于投保人的性别和年龄。能够处理此类异质数据的最常用统计模型是广义线性模型（GLMs）。GLMs 的概念由 Nelder–Wedderburn \[283\] 于 1972 年的开创性工作中引入。他们的工作提出了一个统一程序，用于对含有可由解释变量描述的系统性差异（效应）的数据，在指数离散族（EDF）内对分布进行建模与拟合。如今，GLMs 已成为包括统计学、精算学和经济学在内的许多应用领域中最先进的统计模型。然而，GLMs 在不同领域中的具体用途可能大相径庭。在精算学等领域，这些模型主要用于预测建模；而在经济学或社会科学等其他领域，GLMs 已成为探索和解释（希望是）因果关系的主要工具。关于“预测”与“解释”的讨论，参见 Shmueli \[338\]。

#fig("5.1", [健康保险中的索赔额随投保人年龄变化的关系，并按性别分组], [#image("../figures/fig_ch05_5_1.png", width: 76%)])

很难为 GLMs 给出一个完善的参考文献列表，因为 GLMs 及其衍生模型几乎出现在每一部统计建模出版物和每一门统计学课程中。经典的统计学参考文献包括 McCullagh–Nelder \[265\]、Fahrmeir–Tutz \[123\] 和 Dobson \[107\] 的著作；在精算文献中，我们提及 Charpentier \[67\]、De Jong–Heller \[89\]、Denuit 等 \[99–101\]、Frees \[134\] 和 Ohlsson–Johansson \[290\] 的教科书（按字母顺序），但这份列表远非完整。

在本章中，我们在精算建模的背景下介绍并讨论 GLMs。我们以这样的方式展开讨论：将 GLMs 视为网络回归模型的一个构建模块，而网络回归模型将是关于深度学习的第 7 章的主要主题。

== 5.1　广义线性模型与对数似然

=== 5.1.1　回归建模

我们首先假设有相互独立的随机变量 Y#sub[1];，…，Y#sub[n];，它们由指数离散族（EDF）中的一个固定成员所描述。即，我们假设所有 Y#sub[i]; 相互独立，并且关于$bb(R)$上的 σ-有限测度 ν 的密度由下式给出：

#eqn("5.1", $ Y_i med tilde.op med f \( y_i \; theta_i \, v_i \/ phi \) = exp {frac(y_i theta_i - kappa \( theta_i \), phi \/ v_i) + a \( y_i \; v_i \/ phi \)} #h(2em) upright("对所有 ") 1 lt.eq i lt.eq n \, $)

具有典范参数、风险暴露 v#sub[i]; \> 0 和离散参数 φ \> 0。全文假定有效域 Θ 具有非空内部。(5.1) 与例 3.5 之间存在根本差异。现在允许每个随机变量 Y#sub[i]; 具有其自身的典范参数。我们称这种情况为异质情形，因为观测值可以通过不同的典范参数以系统性的方式表现出差异。图 5.1 的健康保险示例中的线条突出了这一点，其中（期望）索赔额因投保人的性别和年龄而异。

在第 4.1.2 节中，我们引入了饱和模型，其中每个观测 Y#sub[i]; 都有其自身的参数 θ#sub[i];。一般而言，若有 n 个观测，最多可估计 n 个参数。另一种极端情形是齐次情形，即对所有 1 ≤ i ≤ n。在后一种情形中，我们恰好只需估计一个参数，并称该模型为零模型、截距模型或齐次模型，因为假定 Y 的所有分量都服从由单一公共参数 θ 表达的同一分布律。饱和模型和零模型在预测新观测时都可能表现很差。通常，饱和模型完全反映了数据 Y，包括噪声部分（随机分量、不可约风险，见备注 4.2），因此对预测没有用处。我们还称该模型（样本内）对数据 Y 过拟合，且不能（样本外）泛化到新数据。零模型通常预测性能较差，因为如果数据存在系统性效应，零模型无法捕捉这些效应。GLM 试图在这两种极端情形之间找到良好平衡，即试图（仅）从含噪数据 Y 中提取系统性效应。因此，我们将典范参数 θ#sub[i]; 建模为解释变量的低维函数，这些解释变量捕捉数据中的系统性效应。在图 5.1 中，投保人的性别和年龄就扮演了此类解释变量的角色。

假定每个观测 Y#sub[i]; 都配备一个特征（解释变量、协变量）x#sub[i];，其属于给定的固定特征空间$cal(X)$。假定这些特征 x#sub[i]; 描述观测 Y#sub[i]; 中的系统性效应，即假定这些特征是对观测之间异质性的恰当描述。简言之，我们于是假定存在一个合适的回归函数

#dmath($ theta : cal(X) arrow.r Theta \, #h(2em) bold(x) mapsto theta \( bold(x) \) \, $)

使得我们可以恰当地通过下式描述观测：

#eqn("5.2", $ Y_i tilde.op^(upright("ind.")) f \( y_i \; theta_i = theta \( bold(x)_i \) \, v_i \/ phi \) = exp {frac(y_i theta \( bold(x)_i \) - kappa \( theta \( bold(x)_i \) \), phi \/ v_i) + a \( y_i \; v_i \/ phi \)} \, $)

对 1 ≤ i ≤ n。由此，我们得到 Y#sub[i]; 的一阶矩，见推论 2.14，

#eqn("5.3", $ mu_i = mu \( bold(x)_i \) = bb(E)_(theta \( bold(x)_i \)) [Y_i] = kappa' \( theta \( bold(x)_i \) \) . $)

因此，假定回归函数描述随机变量 Y#sub[1];, …, Y#sub[n]; 之间的系统性差异（效应），这些差异由特征 x#sub[1];, …, x#sub[n]; 对应的均值 μ(x#sub[i];) 表达。在 GLM 中，该回归函数经过适当变换后呈线性形式，这正是“广义线性模型”这一术语的由来。

=== 5.1.2　广义线性模型的定义

我们从讨论特征$bold(x) in cal(X)$开始。特征也称为解释变量、协变量、自变量或回归元。全文假定特征包含第一个分量 x#sub[0]; = 1，并选择特征空间$cal(X) subset { 1 } times bb(R)^q$。包含这第一个分量 x#sub[0]; = 1 在后续内容中是有用的。我们称这第一个分量为截距分量或偏置分量，因为它将对回归模型的截距建模。零模型（齐次模型）的特征仅由这个截距分量组成。为后续目的，引入设计矩阵$frak(X)$是有用的，它汇集了所有响应 Y#sub[1];、…、Y#sub[n]; 的特征$bold(x)_1 \, dots.h \, bold(x)_n in cal(X)$。设计矩阵定义为

#eqn("5.4", $ frak(X) = \( bold(x)_1 \, dots.h \, bold(x)_n \)^top = mat(delim: "(", 1, x_(1 \, 1), dots.h.c, x_(1 \, q); dots.v, dots.v, dots.down, dots.v; 1, x_(n \, 1), dots.h.c, x_(n \, q)) in bb(R)^(n times \( q + 1 \)) . $)

基于这些选择，我们假定存在回归参数$bold(beta) in bb(R)^(q + 1)$以及严格单调且光滑的连接函数$g : cal(M) arrow.r bb(R)$，使得我们可以用以下函数表达 (5.3)（省略索引 i）

#eqn("5.5", $ bold(x) med mapsto med g \( mu \( bold(x) \) \) = g (bb(E)_(theta \( bold(x) \)) [Y]) = eta \( bold(x) \) = chevron.l bold(beta) \, bold(x) chevron.r = beta_0 + sum_(j = 1)^q beta_j x_j . $)

这里，〈⋅, ⋅〉 表示欧几里得空间$bb(R)^(q + 1)$中的标量积，θ(x) = h(μ(x)) 是所得典范参数（使用典范连接 h = (κ#super[′];)#super[−1];），而 η(x) 是所谓的线性预测子。在应用合适的连接函数 g 之后，具有特征 x 的随机变量 Y 的系统效应可以由线性预测子 η(x) = 〈β, x〉 描述，它关于$bold(x) in cal(X)$的分量是线性的。这赋予 (5.3) 一种特定的函数形式，并且随机变量 Y#sub[1];、…、Y#sub[n]; 共享一个共同回归参数$bold(beta) in bb(R)^(q + 1)$。注意，(5.5) 中使用的连接函数 g 可以不同于用于计算 θ(x) = h(μ(x)) 的典范连接 h。下文会回到这一区别。

#overview[(5.5) 的总结]

#numlist((
[
1\.
独立随机变量 Y#sub[i]; 服从 EDF (5.1) 的一个固定成员，具有各自的典范参数，对所有 1 ≤ i ≤ n。
],
[
2\.
典范参数 θ#sub[i]; 与相应的均值参数 μ#sub[i]; 通过典范连接 h = (κ#super[′];)#super[−1]; 相联系，如下所示：h(μ#sub[i];) = θ#sub[i];，其中 κ 是所选 EDF 的累积量函数，见推论 2.14。
],
[
3\.
我们假定随机变量 Y#sub[i]; 中的系统效应可以由线性预测子 η#sub[i]; = η(x#sub[i];) = 〈β, x#sub[i];〉 以及严格单调且光滑的连接函数 g 描述，使得对所有 1 ≤ i ≤ n，有 g(μ#sub[i];) = η#sub[i]; = 〈β, x#sub[i];〉，并具有共同回归参数$bold(beta) in bb(R)^(q + 1)$。
]
,))

我们既可以在对偶（均值）参数空间$cal(M)$中表达这一 GLM 回归结构，也可以在有效域中表达，见注 2.9，

#dmath($ bold(x) & mapsto mu \( bold(x) \) = g^(- 1) \( eta \( bold(x) \) \) = g^(- 1) \( chevron.l bold(beta) \, bold(x) chevron.r \) in cal(M) #h(2em) upright("or")\
bold(x) & mapsto theta \( bold(x) \) = \( h compose g^(- 1) \) \( eta \( bold(x) \) \) = \( h compose g^(- 1) \) \( chevron.l bold(beta) \, bold(x) chevron.r \) in circle(Theta) \, $)

其中(h ∘ g#super[−1];)是逆连接g#super[−1];与典范连接h的复合。目前，连接函数g相当一般。在实践中，显式选择需要谨慎。若x的至少一个分量双向无界，则(5.5)的右侧定义在整个实数线上。另一方面，$cal(M)$且可能是有界集。因此，连接函数g可能需要某些限制，以使定义域和值域满足必要约束。β的维数应满足1 ≤ 1 + q ≤ n；下界将给出零模型，上界将给出饱和模型。

=== 5.1.3　连接函数与特征工程

作为连接函数，我们选择严格单调且光滑的函数$g : cal(M) arrow.r bb(R)$，以使定义域和值域不存在任何冲突。除这些要求外，我们可能还希望连接函数g和特征x具有进一步的性质。由(5.5)可得

#eqn("5.6", $ mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = g^(- 1) chevron.l bold(beta) \, bold(x) chevron.r . $)

当然，基本要求是所选特征x能够通过(5.6)中的函数恰当地描述Y的均值，另见图5.1。这可能需要对x进行所谓的特征工程，例如，我们可能希望将原始特征x的第一个分量x#sub[1];替换为预处理特征中的，比如，$x_1^2$。例如，若该第一个分量描述投保人的年龄，则在某些回归问题中，考虑age#super[2];而非age可能更合适，以使预测问题纳入结构(5.6)。也可能我们希望强制原始特征各分量之间具有某种类型的交互作用。例如，我们可以在预处理特征中包含一个分量$x_1 \/ x_2^2$，若投保人的体重为x#sub[1];且身高为x#sub[2];，该分量可能对应于weight∕height#super[2];。事实上，该预处理特征正是投保人的身体质量指数。我们将在下文第5.2.2节再次讨论特征工程。

另一个重要要求是模型解释能力。在保险定价问题中，人们通常偏好特征分量中的加性效应和乘性效应。选择恒等连接g(m) = m，我们得到一个具有加性效应的模型

#dmath($ mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = chevron.l bold(beta) \, bold(x) chevron.r = beta_0 + sum_(j = 1)^q beta_j x_j \, $)

而选择对数连接$g \( m \) = log \( m \)$，我们得到一个具有乘性效应的模型

#dmath($ mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = exp chevron.l bold(beta) \, bold(x) chevron.r = e^(beta_0) product_(j = 1)^q e^(beta_j x_j) . $)

后者可能是保险定价中最常用的GLM，因为它产生可解释的费率表，其中特征值直接与以基础保费$exp { beta_0 }$的百分比表示的价格增减相关。

另一个非常流行的选择是典范（自然）连接，即g = h = (κ#super[′];)#super[−1];。典范连接极大地简化了分析，并具有非常有利的统计性质（如下文所示）。然而，在某些应用中，实际需求会压过良好的统计性质。在典范连接g = h下，我们分别在对偶均值参数空间$cal(M)$和有效域Θ中有，

#dmath($ bold(x) mapsto mu \( bold(x) \) = kappa' \( eta \( bold(x) \) \) = kappa' chevron.l bold(beta) \, bold(x) chevron.r #h(2em) upright(" 且 ") #h(2em) bold(x) mapsto theta \( bold(x) \) = eta \( bold(x) \) = chevron.l bold(beta) \, bold(x) chevron.r . $)

因此，在典范连接选择 g = h = (κ#super[′];)#super[−1]; 下，线性预测变量 η 与典范参数 θ 重合。

=== 5.1.4　对数似然函数与最大似然估计

在 EDF 内完整设定 GLM 后，仍需估计回归参数$bold(beta) in bb(R)^(q + 1)$。该估计在 MLE 框架下完成。

#overview[回归参数$bold(beta) in bb(R)^(q + 1)$的对数似然函数由（5.2）给出，并利用各 Y#sub[i]; 之间的独立性，]

#eqn("5.7", $ bold(beta) med mapsto med ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\[] Y_i h \( mu \( bold(x)_i \) \) - kappa (h \( mu \( bold(x)_i \) \)) #scale(x: 180%, y: 180%)[\]] + a \( Y_i \; v_i \/ phi \) \, $)

#overview[其中令 μ(x#sub[i];) = g#super[−1];〈β, x#sub[i];〉。对于典范连接 g = h = (κ#super[′];)#super[−1];，这可简化为]

#eqn("5.8", $ bold(beta) med mapsto med ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\[] Y_i chevron.l bold(beta) \, bold(x)_i chevron.r - kappa chevron.l bold(beta) \, bold(x)_i chevron.r #scale(x: 180%, y: 180%)[\]] + a \( Y_i \; v_i \/ phi \) . $)

β 的 MLE 需要分别最大化对数似然（5.7）和（5.8）；它们是对应于第 3.3.2 节所处理的同质情形的 GLM 版本。我们计算得分，令 η#sub[i]; = 〈β, x#sub[i];〉 且 μ#sub[i]; = μ(x#sub[i];) = g#super[−1];〈β, x#sub[i];〉，

#eqn("5.9", $ s \( bold(beta) \, bold(Y) \) med = med nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) & = & sum_(i = 1)^n v_i / phi [Y_i - mu_i] nabla_(bold(beta)) h \( mu \( bold(x)_i \) \)\
 & = & sum_(i = 1)^n v_i / phi [Y_i - mu_i] frac(partial h \( mu_i \), partial mu_i) frac(partial mu_i, partial eta_i) nabla_(bold(beta)) eta \( bold(x)_i \) \
 & = & sum_(i = 1)^n v_i / phi frac(Y_i - mu_i, V \( mu_i \)) (frac(partial g \( mu_i \), partial mu_i))^(- 1) bold(x)_i \, $)

其中使用方差函数 V (μ) = (κ#super[′′];∘ h)(μ) 的定义，见推论 2.14。我们定义对角工作权重矩阵，其通常通过均值 μ#sub[i]; = g#super[−1];〈β, x#sub[i];〉 依赖于 β，

#dmath($ W \( bold(beta) \) = upright(d i a g) ((frac(partial g \( mu_i \), partial mu_i))^(- 2) v_i / phi med frac(1, V \( mu_i \)))_(1 lt.eq i lt.eq n) med in med bb(R)^(n times n) \, $)

以及工作残差

#dmath($ bold(R) = bold(R) \( bold(Y) \, bold(beta) \) = (frac(partial g \( mu_i \), partial mu_i) \( Y_i - mu_i \))_(1 lt.eq i lt.eq n)^top in bb(R)^n . $)

这使我们能够以紧凑形式写出得分方程，从而得到如下命题。

#overview[命题 5.1 通过求解得分方程可求得 β 的 MLE。]

#dmath($ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = frak(X)^top W \( bold(beta) \) bold(R) \( bold(Y) \, bold(beta) \) = 0 . $)

#overview[对于典范连接 g = h = (κ#super[′];)#super[−1];，得分方程简化为]

#dmath($ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = frak(X)^top "diag" (v_i / phi)_(1 lt.eq i lt.eq n) \( bold(Y) - kappa' \( frak(X) bold(beta) \) \) = 0 \, $)

#overview[其中$kappa' \( frak(X) bold(beta) \) in bb(R)^n$按元素理解。]

#envblock([注记 5.2], [
#bullist((
[
一般而言，β 的 MLE 不是通过最大化对数似然函数 ℓ#sub[Y];(β) 计算得到的，而是通过求解得分方程 s(β, Y) = 0 得到的；我们还可参见关于 M 估计量和 Z 估计量的注记 3.29。得分方程给出了 β 的临界点；若对数似然函数的全局最大值存在，则可据此确定该全局最大值。
],
[
β 的 MLE 并非总是存在；与例 3.5 类似，我们可能面临这样的问题：解位于参数空间的边界上（参数空间本身可能是一个开集）。
],
[
若对数似然函数 β↦ℓ#sub[Y];(β) 严格凹，则只要得分方程 s(β, Y) = 0 的临界点存在，它就是唯一的，因此，我们得到 β 的唯一 MLE $hat(bold(beta))^(upright(M L E))$。下面给出对数似然严格凹成立的情形。
],
[
一般而言，除具有典范连接的高斯情形外，β 的 MLE 没有闭式解；因此，我们需要数值求解得分方程。
]
,))
])

与注记 3.17 类似，我们可以通过 ℓ#sub[Y];(β) 的负期望 Hessian 矩阵计算关于 β 的 Fisher 信息矩阵。

#overview[我们得到关于 β 的 Fisher 信息矩阵]

#eqn("5.10", $ cal(I) \( bold(beta) \) = bb(E)_(bold(beta)) [nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) \( nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) \)^top] = - bb(E)_(bold(beta)) [nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \)] = frak(X)^top W \( bold(beta) \) frak(X) . $)

#overview[若设计矩阵$frak(X) in bb(R)^(n times \( q + 1 \))$具有满秩 q + 1 ≤ n，则 Fisher 信息矩阵$cal(I) \( bold(beta) \)$为正定的。]

离散参数 φ \> 0 在上述内容中一直被视为冗余参数。其显式指定不影响 β 的 MLE，因为它会在得分方程中消去。如有必要，我们也可以用 MLE 估计该离散参数。这需要求解额外的得分方程

#eqn("5.11", $ frac(partial, partial phi) ell_(bold(Y)) \( bold(beta) \, phi \) = sum_(i = 1)^n - v_i / phi^2 #scale(x: 180%, y: 180%)[\[] Y_i h \( mu \( bold(x)_i \) \) - kappa (h \( mu \( bold(x)_i \) \)) #scale(x: 180%, y: 180%)[\]] + frac(partial, partial phi) a \( Y_i \; v_i \/ phi \) = 0 \, $)

并且我们可以代入 β 的 MLE（其可独立于 φ 进行估计）。在此扩展框架下，Fisher 信息矩阵由下式给出

#dmath($ cal(I) \( bold(beta) \, phi \) = - bb(E)_(bold(beta)) [nabla_(\( bold(beta) \, phi \))^2 ell_(bold(Y)) \( bold(beta) \, phi \)] = mat(delim: "(", frak(X)^top W \( bold(beta) \) frak(X), 0; 0, - bb(E)_(bold(beta)) [partial^2 ell_(bold(Y)) \( bold(beta) \, phi \) \/ partial phi^2]) \, $)

也就是说，β 与 φ 之间的非对角项为零。

鉴于命题 5.1，我们需要一种求根搜索算法来获得 β 的 MLE。通常，使用 Fisher 评分法或迭代重加权最小二乘法（IRLS）算法来求解该求根搜索问题。这是 Nelder–Wedderburn \[283\] 的开创性工作中推导出的一个主要结果，也解释了 GLM 的流行，即 GLM 可由该算法高效求解。Fisher 评分法/IRLS 算法对 t ≥ 0 进行更新迭代，直至收敛

#eqn("5.12", $ hat(bold(beta))^(\( t \)) mapsto hat(bold(beta))^(\( t + 1 \)) = (frak(X)^top W \( hat(bold(beta))^(\( t \)) \) frak(X))^(- 1) frak(X)^top W \( hat(bold(beta))^(\( t \)) \) (frak(X) hat(bold(beta))^(\( t \)) + bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \)) \, $)

其中右侧所有项均在算法时间 t 处取值。若有 n 个观测，我们至多能估计 n 个参数。因此，在我们的 GLM 中，假设有一个维数为 q + 1 ≤ n 的回归参数$bold(beta) in bb(R)^(q + 1)$。此外，我们要求设计矩阵$frak(X)$具有满秩 q + 1 ≤ n。否则回归参数不可唯一识别，因为$frak(X)$各列之间的线性相关性使我们能够将参数空间的维数降至更小的表示。这也是计算 (5.12) 中逆矩阵所需要的。这促使我们作出如下假设。

#overview[假设 5.3 全文始终假设设计矩阵$frak(X) in bb(R)^(n times \( q + 1 \))$具有满秩 q + 1 ≤ n。]

#envblock([注 5.4（Fisher 评分法/IRLS 算法的依据）], [
#bullist((
[
我们对 Fisher 评分法/IRLS 算法作简要论证，更详细的处理参见 McCullagh–Nelder \[265\] 第 2.5 节和 Fahrmeir–Tutz \[123\] 第 2.2 节。
Newton–Raphson 算法提供了一种求解得分方程的数值方案。它要求对 t ≥ 0 进行迭代
#dmath($ hat(bold(beta))^(\( t \)) med mapsto med hat(bold(beta))^(\( t + 1 \)) = hat(bold(beta))^(\( t \)) + hat(cal(I)) \( hat(bold(beta))^(\( t \)) \)^(- 1) med s \( hat(bold(beta))^(\( t \)) \, bold(Y) \) \, $)
其中$hat(cal(I)) \( bold(beta) \) = - nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \)$表示$bold(beta) in bb(R)^(q + 1)$中的观测信息矩阵。观测信息矩阵$\( hat(cal(I)) \( hat(bold(beta))^(\( t \)) \) \)^(- 1)$的逆矩阵计算可能耗时且不稳定，因为需要计算二阶导数，并且观测信息矩阵的特征值可能接近零。将观测信息矩阵$hat(cal(I)) \( bold(beta) \)$替换为在假设 5.3 下为正定的 Fisher 信息矩阵$cal(I) \( bold(beta) \) = bb(E)_(bold(beta)) \[ hat(cal(I)) \( bold(beta) \) \]$，可得到一种稳定方案；这提供了一种拟牛顿法。因此，对于 Fisher 评分法，我们对 t ≥ 0 迭代
#eqn("5.13", $ hat(bold(beta))^(\( t \)) med mapsto med hat(bold(beta))^(\( t + 1 \)) = hat(bold(beta))^(\( t \)) + cal(I) \( hat(bold(beta))^(\( t \)) \)^(- 1) med s \( hat(bold(beta))^(\( t \)) \, bold(Y) \) \, $)
将其重写即恰好得到 (5.12)。后者也可解释为一种 IRLS 方案，其中响应 g(Y#sub[i];) 被替换为调整后的线性化版本$Z_i = g \( mu_i \) + frac(partial g \( mu_i \), partial mu_i) \( Y_i - mu_i \)$。这对应于 (5.12) 中的最后一个括号，并采用相应的权重。
],
[
在典范连接选择下，Fisher 信息矩阵与观测信息矩阵重合，即$cal(I) \( bold(beta) \) = hat(cal(I)) \( bold(beta) \)$，并且 Newton–Raphson 算法、Fisher 评分法和 IRLS 算法相同。这可由命题 5.1 容易看出。在典范连接选择下，我们得到
#eqn("5.14", $ nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \) & = - hat(cal(I)) \( bold(beta) \) = - frak(X)^top "diag" (v_i / phi V \( mu_i \))_(1 lt.eq i lt.eq n) frak(X)\
 & = - frak(X)^top W \( bold(beta) \) frak(X) = - cal(I) \( bold(beta) \) . $)
设计矩阵$frak(X)$的满秩假设 q + 1 ≤ n 意味着 Fisher 信息矩阵$cal(I) \( bold(beta) \)$为正定。这反过来意味着对数似然函数 ℓ#sub[Y];(β) 严格凹，从而保证临界点（假定其存在）的唯一性。这表明典范连接对于 MLE 具有非常有利的性质。例 5.5 和例 5.6 给出了两个不使用典范连接的例子，第一个是凹最大化问题，第二个在 p \> 2 时则不是凹最大化问题。
]
,))
])

#envblock([例 5.5（采用对数连接的 Gamma 模型）], [
我们将伽马分布作为单参数指数离散族（EDF）模型进行研究，选择形状参数 α = 1∕φ 作为离散参数的倒数，见第 2.2.2 节。累积量函数$kappa \( theta \) = - log \( - theta \)$给出典范连接 θ = h(μ) = −1∕μ。此外，我们为广义线性模型（GLM）选择对数连接$eta = g \( mu \) = log \( mu \)$。这给出典范参数$theta = - exp { - eta }$。我们得到得分函数

#dmath($ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n v_i / phi [Y_i / mu_i - 1] bold(x)_i = frak(X)^top "diag" (v_i / phi)_(1 lt.eq i lt.eq n) bold(R) \( bold(Y) \, bold(beta) \) . $)

与其他非典范连接的例子不同，我们在这里得到一个有利的表达式，因为方括号中只有一项依赖于回归参数 β，或者等价地，工作权重矩阵 W 不依赖于 β。我们计算负 Hessian（观测信息矩阵）

#dmath($ hat(cal(I)) \( bold(beta) \) = - nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \) = frak(X)^top "diag" (v_i / phi Y_i / mu_i)_(1 lt.eq i lt.eq n) frak(X) . $)

在伽马模型中，所有观测 Y#sub[i]; 几乎必然严格为正；在满秩假设 q + 1 ≤ n 下，观测信息矩阵$hat(cal(I)) \( bold(beta) \)$是正定的，因此，在对数连接下的伽马情形中，我们具有严格凹的对数似然函数。$square.filled.medium$
])

#envblock([例 5.6（带对数连接的 Tweedie 模型）], [
我们将幂方差参数 p \> 1 的 Tweedie 模型作为单参数指数离散族（EDF）模型进行研究，见第 2.2.3 节。累积量函数 κ#sub[p]; 由表 4.1 给出。这给出典范连接 θ = h#sub[p];(μ) = μ#super[1−p];∕(1 − p) \< 0，适用于 μ \> 0 且 p \> 1。此外，我们为广义线性模型（GLM）选择对数连接$eta = g \( mu \) = log \( mu \)$。对于 p \> 1，这意味着$theta = exp { \( 1 - p \) eta } \/ \( 1 - p \) < 0$。我们得到得分函数

#dmath($ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n v_i / phi frac(Y_i - mu_i, mu_i^(p - 1)) bold(x)_i = frak(X)^top "diag" (v_i / phi 1 / mu_i^(p - 2))_(1 lt.eq i lt.eq n) bold(R) \( bold(Y) \, bold(beta) \) . $)

我们针对 μ#sub[i]; \> 0 计算负 Hessian（观测信息矩阵）

#dmath($ hat(cal(I)) \( bold(beta) \) = - nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \) = frak(X)^top "diag" (v_i / phi frac(\( p - 1 \) Y_i - \( p - 2 \) mu_i, mu_i^(p - 1)))_(1 lt.eq i lt.eq n) frak(X) . $)

该矩阵在 p ∈ \[1, 2\] 时是正定的；当 p \> 2 时不是正定的，因为若让 μ#sub[i]; \> 0 在其定义域$cal(M)$内变化，(p − 1)Y#sub[i]; − (p − 2)μ#sub[i]; 可能取正值或负值。因此，对于幂方差参数 p \> 2 的 Tweedie GLM，在选择对数连接时，优化问题不具有凹性。这尤其适用于带对数连接的逆高斯 GLM。$square.filled.medium$
])

=== 5.1.5　典范连接选择下的平衡性质

在本节中，我们始终在典范连接选择 g = h = (κ#super[′];)#super[−1]; 下工作。这一选择具有非常有利的统计性质。我们已在注 5.4 中看到，在典范连接选择下，β 的 MLE 的推导变得特别容易，并且在这种情况下，观测信息矩阵$hat(cal(I)) \( bold(beta) \)$与 Fisher 信息矩阵$cal(I) \( bold(beta) \)$重合，见 (5.14)。

对于保险定价，典范连接还具有另一个非常显著的性质，即所估计的模型自动满足平衡性质，从而是无偏的。这在保险定价中尤为重要，因为它告诉我们，保险价格（在整个保单组合上）处于正确的水平。我们已在推论 3.19 中遇到过平衡性质。

#overview[推论 5.7（平衡性质）假定 Y 的各分量相互独立，并在典范连接选择 g = h = (κ#super[′];)#super[−1]; 下由 GLM 建模。假定回归参数$bold(beta) in bb(R)^(q + 1)$的 MLE 存在，并将其记为$hat(bold(beta))^(upright(M L E))$。在组合层面（对于常数离散度 φ），我们有平衡性质]

#dmath($ sum_(i = 1)^n bb(E)_(hat(bold(beta))^(upright(M L E))) [v_i Y_i] = sum_(i = 1)^n v_i kappa' chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r = sum_(i = 1)^n v_i Y_i . $)

#envblock([证明], [
设计矩阵$frak(X)$的第一列恒等于 1，表示截距，见 (5.4)。命题 5.1 的第二部分随后针对$frak(X)$的第一列给出，我们消去（常数）离散度 φ，

#dmath($ \( 1 \, dots.h \, 1 \) thin upright(d i a g) \( v_1 \, dots.h \, v_n \) thin kappa' \( frak(X) hat(bold(beta))^(upright(M L E)) \) = \( 1 \, dots.h \, 1 \) thin upright(d i a g) \( v_1 \, dots.h \, v_n \) thin bold(Y) . $)

这证明了该断言。□
])

#envblock([注 5.8], [
我们再次指出，这一平衡性质非常强且有用，另见注 3.20。特别地，即使所选 GLM 可能完全设定错误，平衡性质仍然成立。设定错误可能包括分布模型不正确、连接函数选择不当，或特征未得到适当预处理等。此类设定错误意味着我们在保单层面（观测层面）的模型较差。然而，对整个组合收取的总保费将处于正确水平（假定组合结构不变），因为它与观测值相匹配，因此，我们对组合均值具有无偏性。
])

由对数似然函数 (5.8) 可见，在典范连接选择下，我们考虑该统计量，并且为证明平衡性质，我们使用了该统计量的第一个分量。考虑所有分量，S(Y) 是以下量的无偏估计量（决策规则）：

#eqn("5.15", $ bb(E)_(bold(beta)) \[ S \( bold(Y) \) \] = frak(X)^top "diag" \( v_i \/ phi \)_(1 lt.eq i lt.eq n) kappa' \( frak(X) bold(beta) \) = (sum_(i = 1)^n v_i / phi kappa' \( chevron.l bold(beta) \, bold(x)_i chevron.r \) x_(i \, j))_(0 lt.eq j lt.eq q)^top . $)

这一无偏估计量 S(Y) 达到 Cramér–Rao 信息界，因此它是 UMVU：对前一表达式取偏导数得到$nabla_(bold(beta)) bb(E)_(bold(beta)) [S \( bold(Y) \)] = cal(I) \( bold(beta) \)$，后者也是 (5.15) 的无偏决策规则 S(Y) 的多变量 Cramér–Rao 信息界。关注第一个分量，我们有

#eqn("5.16", $ upright(V a r)_(bold(beta)) (sum_(i = 1)^n bb(E)_(hat(bold(beta))^(upright(M L E))) [v_i Y_i]) = upright(V a r)_(bold(beta)) (sum_(i = 1)^n v_i Y_i) = sum_(i = 1)^n phi v_i V \( mu_i \) = phi^2 thin \( cal(I) \( bold(beta) \) \)_(0 \, 0) \, $)

其中最后一个表达式中的分量 (0, 0) 是典范连接选择下 Fisher 信息矩阵$cal(I) \( bold(beta) \)$的左上角元素。

=== 5.1.6　渐近正态性

公式 (5.16) 量化了在使用（在典范连接选择下）MLE 估计模型时保险保单保费计算中的不确定性。也就是说，它通过所得方差来量化对偶均值参数化中的不确定性。我们也可以关注 MLE $hat(bold(beta))^(upright(M L E))$本身（对于一般连接函数 g）。一般而言，该 MLE 不是无偏的，但我们具有类似于定理 3.28 的相合性和渐近正态性。在“某些正则条件”#footnote[渐近正态性结果的正则性条件将取决于所研究的具体回归问题，我们参考 Fahrmeir–Tutz \[123\] 的第 43–44 页。] 下，对于较大的 n，我们有

#eqn("5.17", $ hat(bold(beta))_n^(upright("MLE")) approx^(upright("(d)")) cal(N) (bold(beta) \, cal(I)_n \( bold(beta) \)^(- 1)) \, $)

其中$hat(bold(beta))_n^(upright(M L E))$是基于观测值的 MLE，而$cal(I)_n \( bold(beta) \)$是 Y#sub[n]; 的 Fisher 信息矩阵；在齐次 EF 情形下，它随 n 线性缩放，见注 3.14；在齐次 EDF 情形下，它按$sum_(i = 1)^n v_i$缩放，见 (3.25)。

=== 5.1.7　最大似然估计与单位偏差

由公式 (5.7) 可推出，$bold(beta) in bb(R)^(q + 1)$的 MLE $hat(bold(beta))^(upright(M L E))$可通过求解下式得到（在解存在的前提下）

#dmath($ hat(bold(beta))^(upright("MLE")) = arg max_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = arg max_(bold(beta)) sum_(i = 1)^n v_i / phi [Y_i h \( mu \( bold(x)_i \) \) - kappa \( h \( mu \( bold(x)_i \) \) \)] \, $)

其中在连接选择 g 下为$mu_i = mu \( bold(x)_i \) = bb(E)_(theta \( bold(x)_i \)) [Y] = g^(- 1) chevron.l bold(beta) \, bold(x)_i chevron.r$。如果我们更倾向于使用体现损失函数概念的目标函数，则可在第 4.1.2 节所研究的单位偏差$frak(d) \( Y_i \, mu_i \)$下进行。此时 MLE 由下式获得，见 (4.20)–(4.21)，

#eqn("5.18", $ hat(bold(beta))^(upright("MLE")) = arg max_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = arg min_(bold(beta)) sum_(i = 1)^n v_i / phi frak(d) \( Y_i \, mu_i \) \, $)

后者对所有 1 ≤ i ≤ n 满足$frak(d) \( Y_i \, mu_i \) gt.eq 0$，并且当且仅当 Y#sub[i]; = μ#sub[i]; 时为零，见引理 2.22。因此，利用单位偏差，我们得到一个下界为零的损失函数，并确定回归参数 β，使该损失（样本内）最小化。这也可以从更几何的角度解释。考虑由 GLM 函数张成的 (q + 1) 维流形$frak(M) subset bb(R)^n$

#eqn("5.19", $ bold(beta) mapsto bold(mu) \( bold(beta) \) = g^(- 1) \( frak(X) bold(beta) \) = (g^(- 1) \( chevron.l bold(beta) \, bold(x)_1 chevron.r \) \, dots.h \, g^(- 1) \( chevron.l bold(beta) \, bold(x)_n chevron.r \))^top in bb(R)^n . $)

最小化 (5.18) 于是试图在这个流形$frak(M) subset bb(R)^n$中找到点 μ(β)，使其关于观测同时最小化所有单位偏差$frak(d) \( Y_i \, dot.op \)$。换言之，最优参数 β 是通过将观测 Y “投影”到该流形$frak(M)$上得到的，其中“投影”理解为损失函数$sum_(i = 1)^n v_i / phi med frak(d) \( Y_i \, mu_i \)$的同时最小化，见图 5.2。在未加权的高斯情形下，这对应于通常的正交投影，如下一例所示；而在非高斯情形下，则按公式 (4.11) 所展示的 KL 散度最小化意义来理解。

#fig("5.2", [观测的二维流形$frak(M) subset bb(R)^3$；直线示出将 Y 投影到$frak(M)$上（关于单位偏差距离$frak(d)$）的过程，该投影给出满足$bold(mu) \( hat(bold(beta))^(upright(M L E)) \) in frak(M)$的 MLE $hat(bold(beta))^(upright(M L E))$], [#image("../figures/fig_ch05_5_2.png", width: 76%)])

#envblock([例 5.9（高斯情形）], [
假设我们处于高斯 EDF 情形 κ(θ) = θ#super[2];∕2，其典范连接为 g(μ) = h(μ) = μ。在这种情况下，流形 (5.19) 是由设计矩阵$frak(X)$的各列张成的线性空间

#dmath($ bold(beta) mapsto bold(mu) \( bold(beta) \) = frak(X) bold(beta) = (chevron.l bold(beta) \, bold(x)_1 chevron.r \, dots.h \, chevron.l bold(beta) \, bold(x)_n chevron.r)^top in bb(R)^n . $)

如果进一步假设对所有 1 ≤ i ≤ n 有 v#sub[i];∕φ = c \> 0，则最小化问题 (5.18) 可写为

#dmath($ hat(bold(beta))^(upright("MLE")) = arg min_(bold(beta)) sum_(i = 1)^n v_i / phi frak(d) \( Y_i \, mu_i \) = arg min_(bold(beta)) parallel bold(Y) - frak(X) bold(beta) parallel_2^2 \, $)

其中我们使用了高斯情形下的单位偏差由平方损失函数给出这一事实，见例 4.12。因此，MLE $hat(bold(beta))^(upright(M L E))$是通过将 Y 正交投影到$frak(M) = { frak(X) bold(beta) \| thin bold(beta) in bb(R)^(q + 1) } subset bb(R)^n$上得到的，而该正交投影由$frak(X) hat(bold(beta))^(upright(M L E)) in frak(M)$给出。$square.filled.medium$
])

== 5.2　广义线性模型的精算应用

本节旨在说明 GLM 的概念如何用于精算建模。因此，我们探讨索赔次数和索赔额建模这两个典型的精算示例。

=== 5.2.1　广义线性模型的选择

在GLM中选择用于解决应用精算问题的预测模型，需要作出以下选择。

#envblock([指数离散族成员的选择], [
选择一个适合建模问题的指数离散族成员。在这一选择之前，首先应设法了解数据 Y 的性质，例如，我们面对的是计数数据、分类问题，还是连续观测值？

指数离散族的所有成员都是轻尾的，因为其矩母函数在原点附近存在，见推论2.14；因此，指数离散族不适合对重尾数据建模，例如具有正则变化尾部的情形。因此，有时会先对数据 Y 进行变换，再用指数离散族的某个成员建模。一种常用的变换是对正观测值取对数。经过这一变换后，可以选择指数离散族的一个成员对$log \( Y \)$建模。例如，若为$log \( Y \)$选择高斯分布，则 Y 服从对数正态分布；若为$log \( Y \)$选择指数分布，则 Y 服从帕累托分布，见第2.2.5节。随后就可以用GLM对变换后的数据建模。这通常能提供非常精确的模型，比如在对数变换后的数据的对数尺度上。这种方法有一个问题，即如果模型在变换尺度上无偏，那么它在原始观测尺度上通常是有偏的；若变换是凹的，这一点很容易由詹森不等式推出。现在棘手之处在于，偏差校正本身往往具有系统性效应，这意味着变换（或其中涉及的干扰参数）也应通过回归模型来建模，见第5.3.9节。遗憾的是，在许多情况下这并不容易实现。因此，如果可能，应明确优先在原始观测尺度上对数据建模（如果无偏性是核心要求）。
])

#envblock([连接函数的选择], [
从统计角度看，应选择典范连接 g = h 将模型的均值 μ 与线性预测器 η 连接起来，因为这会带来许多有利的数学性质。然而，如前所述，有时我们会有不同的需求。实际原因可能要求我们使用具有加性或乘性效应的模型，这分别更倾向于恒等连接或对数连接。另一个要求是，所得的典范参数 θ = (h ∘ g#super[−1];)(η) 需要位于有效域 Θ 内。如果该有效域有界，例如像伽马模型那样覆盖负实轴，那么（经变换的）对数连接可能比典范连接更合适，因为$g^(- 1) \( dot.op \) = - exp \( dot.op \)$的值域严格为负，见例5.5。
])

#envblock([特征选择与特征工程], [
假设我们已经选定了指数离散族成员和连接函数 g。这给出了均值 μ 与线性预测器 η 之间的关系，见(5.5)，

#eqn("5.20", $ mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = g^(- 1) \( eta \( bold(x) \) \) = g^(- 1) chevron.l bold(beta) \, bold(x) chevron.r . $)

因此，特征$bold(x) in cal(X) subset bb(R)^(q + 1)$需要具有正确的函数形式，以便它们能够通过函数 (5.20) 适当地描述系统性效应。我们区分以下特征类型：

#bullist((
[
连续实值特征分量，例如投保人年龄、汽车重量、体重指数等。
],
[
有序分类特征分量，例如良好—中等—差或 A-B-C-D-E 这样的评级。
],
[
名义分类特征分量，例如车辆品牌、投保人职业、投保人居住地所在省份等。分类特征分量可能取的值称为水平。
],
[
二元特征分量是仅有两个水平的特殊分类特征，例如女—男、开—闭。由于二元变量在建模中通常具有特殊作用，因此将其与通常假定具有两个以上水平的分类变量区分开来。
]
,))

所有这些分量都需要化为合适的形式，以便用于线性预测器 η(x) = 〈β, x〉，见 (5.20)。这需要考虑以下几点：(1) 连续分量的变换，使其能够以线性形式描述系统性效应；(2) 分类分量到实值分量的变换；(3) 线性预测器中超出可加结构的分量交互作用；以及 (4) 所得设计矩阵$frak(X)$应具有满秩 q + 1 ≤ n。我们将在下一节描述这些要点 (1)–(4)。
])

=== 5.2.2　特征工程

==== 分类特征分量：虚拟编码

分类变量需要嵌入到欧几里得空间中。这种嵌入需要使所得设计矩阵$frak(X)$具有满秩 q + 1 ≤ n。实现这一点有许多不同方式，具体选择取决于建模目的。最流行的方式是虚拟编码。我们在这里只描述虚拟编码，因为它足以满足我们的目的，但需要指出还有效应编码或 Helmert 对比编码等其他编码方式。#footnote[讲义\[392\] 的注释 2.7 中有一个 Helmert 对比编码的示例；更多示例请参见 UCLA 统计咨询网站：https://stats.idre.ucla.edu/r/library/r-library-contrast-coding-systems-for-categorical-variables/。] 编码的选择不会影响预测模型（如果我们使用满秩设计矩阵），但可能影响参数选择、参数缩减和模型解释。例如，在试图理解某些疗法之间效应的医学研究中，编码的选择（更为）重要。

假设原始特征分量$tilde(x)_j$是一个取 K 个不同水平 {a#sub[1];, …, a#sub[K];} 的分类变量。对于虚拟编码，我们声明一个水平，比如 a#sub[K];，为参考水平，所有其他水平均相对于该参考水平进行描述。形式上，这可以由一个嵌入映射来描述

#eqn("5.21", $ tilde(x)_j mapsto bold(x)_j = (upright(bold(1))_({ tilde(x)_j = a_1 }) \, dots.h \, upright(bold(1))_({ tilde(x)_j = a_(K - 1) }))^top in bb(R)^(K - 1) . $)

这与第 2.1.4 节中的分类分布密切相关。表 5.1 给出了一个具体例子。

#tab("5.1", [虚拟编码示例：将 K = 11 个水平（颜色）映射到 10 维欧氏空间$bb(R)^10$的单位向量，选择最后一个水平 a#sub[11];（棕色）作为参考水平，并将所得虚拟向量显示为行向量], [#tablebody[
#table(
  columns: 11,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[1]; = 白色]],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[2]; = 黄色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[3]; = 橙色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[4]; = 红色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[5]; = 品红色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[6]; = 紫罗兰色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[7]; = 蓝色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[8]; = 青色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[9]; = 绿色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[10]; = 米色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[11]; = 棕色]],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0]
)
]])

#envblock([例5.10（乘法模型）], [
如果我们选择对数连接函数$eta = g \( mu \) = log \( mu \)$，则得到表5.1分类示例的回归函数

#eqn("5.22", $ tilde(x)_j mapsto exp chevron.l bold(beta) \, bold(x)_j chevron.r = exp { beta_0 } product_(k = 1)^(K - 1) exp {beta_k upright(bold(1))_({ tilde(x)_j = a_k })} \, $)

其中包括一个截距分量。因此，基准值$exp { beta_0 }$由参考水平 a#sub[11]; = brown 确定，任何不同于 brown 的颜色相对于基准值的偏差由乘法修正项描述。$square.filled.medium$
])

#envblock([注5.11], [
#bullist((
[
重要的是，哑变量编码会得到满秩设计矩阵$frak(X)$，从而满足假设5.3。
],
[
哑变量编码不同于下文第7.3.1节将介绍的独热编码。
],
[
当分类特征分量具有许多水平时，哑变量编码需要谨慎处理；例如，考虑汽车品牌和汽车型号时，可能会得到数百个水平。在这种情况下，所得设计矩阵将具有稀疏性。这可能导致计算问题，并且如下例所示，还可能导致参数估计具有很高的不确定性。特别地，非常稀有水平对应的设计矩阵$frak(X)$的列将几乎共线，这意味着在 Fisher 评分法 (5.12) 中无法得到条件数很好的矩阵。因此，建议将水平合并为更大的类别。下文第7.3.1节将介绍一种不同的处理方式。分类变量被嵌入低维空间，从而使这些空间中的邻近性对当前回归任务具有合理意义。
]
,))
])

#envblock([例5.12（平衡性质与哑变量编码）], [
使用典范连接函数的一个主要理由一直是满足平衡性质，见推论5.7。如果我们有分类特征分量，并且对其应用哑变量编码，那么平衡性质会投影到该分类变量的各个水平上。假设设计矩阵$frak(X)$的第2至第K列根据(5.21)用于建模具有K个水平的原始分类特征$tilde(x)_1$。在这种情况下，第2 ≤ k ≤ K列将指示属于水平 a#sub[k−1]; 的所有观测 Y#sub[i];。与推论5.7的证明类似，我们得到（求和指标 i 遍历不同实例/保单）

#eqn("5.23", $ sum_(i : med tilde(x)_(i \, 1) = a_(k - 1)) bb(E)_(hat(bold(beta))^(upright(M L E))) [v_i Y_i] = sum_(i = 1)^n x_(i \, k) bb(E)_(hat(bold(beta))^(upright(M L E))) [v_i Y_i] = sum_(i = 1)^n x_(i \, k) v_i Y_i = sum_(i : med tilde(x)_(i \, 1) = a_(k - 1)) v_i Y_i . $)

因此，对于属于水平 a#sub[k−1]; 的所有保单 1 ≤ i ≤ n，我们得到平衡性质。

如果水平很多，那么会出现某些水平只有极少观测的情况，并且上述求和(5.23)仅遍历极少数具有$tilde(x)_(i \, 1) = a_(k - 1)$的保险保单。再假设风险暴露 v#sub[i]; 很小。这可能导致相当大的估计不确定性，因为(5.23)左侧的估计价格将过多地基于具有相应水平的个别观测 Y#sub[i];，而我们并未处于能够平衡这些观测的大数定律情形。

因此，这种由虚拟编码产生的平衡性质在典范连接选择下是一种自然性质。精算定价对这类性质非常熟悉。早期无分布方法假定了这一性质，从而形成了总边际和法，参见 Bailey and Jung \[22, 206\]；该方法在参数估计中强制所有分类水平的边际和满足平衡性质。然而，如果分类变量中存在稀缺水平，该方法需要审慎考虑。$square.filled.medium$
])

==== 二元特征分量

二元特征分量不需要与分类特征分量不同的处理，它们是伯努利变量，可编码为 0 或 1。这恰好是 K = 2 个水平时的虚拟编码。

==== 连续特征分量

连续特征分量本身已经是实值的。因此，从“变量类型”的角度看，连续特征分量不需要任何预处理，因为它们已经具有可纳入标量积的正确格式。

然而，在许多情况下，连续特征分量也需要特征工程，因为只有在少数情况下它们直接符合函数形式 (5.20)。我们给出一个例子。考虑具有不同驾驶经验和不同驾驶技能的汽车驾驶员。为了解释经验和技能，我们通常选择驾驶员年龄作为解释变量。将索赔频率建模为驾驶员年龄的函数时，我们经常观察到 U 形函数，即关于驾驶员年龄变量非单调的函数。由于连接函数 g 必须严格单调，该回归问题不能通过直接纳入驾驶员年龄作为特征来由 (5.20) 建模，因为这会导致回归函数关于驾驶员年龄变量单调。

通常，在这种情况下，连续变量被离散化为分类类别。在驾驶员年龄示例中，我们构建年龄类别。然后使用虚拟编码 (5.21) 将这些年龄类别作为分类变量处理。我们将在下文给出示例。这些年龄类别应满足充分同质性的要求，即归入同一类别的保险单应具有相似的索赔倾向。这意味着我们希望有许多小的同质类别。然而，类别应足够大，否则参数估计会涉及高度不确定性，另见例 5.12。因此，为了充分满足这两项要求，存在一种权衡。

这种离散化方法的一个缺点是，回归函数无法识别相邻年龄组，因为本质上，虚拟编码基于名义变量，而名义变量不具有任何拓扑结构。这一点也可由以下事实说明：根据嵌入 (5.21)，所有类别水平（参考水平除外）具有相同的相互欧氏距离。因此，在某些应用中，人们更倾向于采用另一种方法，即尝试寻找合适的函数形式。例如，我们可以将一个严格为正的原始特征分量$tilde(x)_l$预处理为更高维的函数形式

#eqn("5.24", $ tilde(x)_l med mapsto med beta_1 tilde(x)_l + beta_2 tilde(x)_l^2 + beta_3 tilde(x)_l^3 + beta_4 log \( tilde(x)_l \) \, $)

带有回归参数，即在这种选择下，我们得到一个三次多项式函数加上一个对数项。如果不想选择特定的函数形式，人们通常选择自然三次样条。这与正则化相结合，形成了广义可加模型（GAMs）框架，它是除 GLMs 之外的一类流行回归模型；关于 GAMs 的文献，我们参考 Hastie–Tibshirani \[182\]、Wood \[384\]、Ohlsson–Johansson \[290\]、Denuit 等\[99\] 以及 Wüthrich–Buser \[392\]。在本讲义中，我们将不再进一步讨论 GAMs。

#envblock([例 5.13（乘法模型）], [
如果我们选择对数连接函数$eta = g \( mu \) = log \( mu \)$，则得到乘法回归函数

#dmath($ bold(x) med mapsto med mu \( bold(x) \) = exp chevron.l bold(beta) \, bold(x) chevron.r = exp { beta_0 } product_(j = 1)^q exp {beta_j x_j} . $)

也就是说，所有特征分量 x#sub[j]; 都以指数形式进入回归函数。在一般保险中，可能存在一些特定变量，明确已知它们应以幂函数形式进入回归函数。对于原始特征$tilde(x)_l$，我们可以将其预处理为$tilde(x)_l mapsto x_l = log \( tilde(x)_l \)$。这意味着

#dmath($ mu \( bold(x) \) = exp chevron.l bold(beta) \, bold(x) chevron.r = exp { beta_0 } med tilde(x)_l^(beta_l) product_(j = 1 \, j eq.not l)^q exp {beta_j x_j} \, $)

这给出阶数为 β#sub[l]; 的幂项。在这种情况下，GLM 估计应针对$tilde(x)_l$使用的幂参数。如果幂参数已知，则甚至可以将该分量作为偏移项纳入；偏移项将在下文第 5.2.3 节讨论。$square.filled.medium$
])

==== 交互作用

自然，GLMs 在线性预测器中仅允许加性结构。与连续特征分量类似，这种加性结构并不总是适用，人们可能希望建模更复杂的交互项。此类交互作用需要由建模者手动添加；例如，如果我们有两个原始特征分量$tilde(x)_l$和$tilde(x)_k$，我们可能希望考虑一种函数形式

#dmath($ \( tilde(x)_l \, tilde(x)_k \) med mapsto med beta_1 tilde(x)_l + beta_2 tilde(x)_k + beta_3 tilde(x)_l tilde(x)_k + beta_4 tilde(x)_l^2 tilde(x)_k \, $)

带有回归参数。

更一般地，这种通过添加交互作用和指定函数形式 (5.24) 来进行的手动特征工程，可以理解为原始特征的一种新表示。与深度学习相关的表示学习将在第 7.1 节讨论，这一讨论也与 Mercer 核相关。

=== 5.2.3　偏移项

在许多带观测的异质组合问题中，个体风险 Y#sub[i]; 之间存在已知的先验差异，例如，不同保单 i 的时间风险暴露有所不同。此类已知先验差异可以纳入预测变量，而且这种纳入通常不涉及任何额外的模型参数。一种简单的方法是在广义线性模型(GLM)的线性预测变量中使用偏移项（常数）。假设每个观测 Y#sub[i]; 都配备一个特征$bold(x)_i in cal(X)$和一个已知偏移项$o_i in bb(R)$，使得线性预测变量 η#sub[i]; 具有如下形式

#eqn("5.25", $ \( bold(x)_i \, o_i \) med mapsto med g \( mu_i \) = eta_i = eta \( bold(x)_i \, o_i \) = o_i + chevron.l bold(beta) \, bold(x)_i chevron.r \, $)

对所有 1 ≤ i ≤ n。从结构角度看，偏移项 o#sub[i]; 不会带来任何改变；事实上，它可以借助一个恒等于 1 的回归参数并入特征 x#sub[i];。

在索赔频率建模中，带（典范）对数连接的泊松模型经常使用偏移项来对乘性时间风险暴露建模。在对数连接选择下，由 (5.25) 我们得到如下均值函数

#dmath($ \( bold(x)_i \, o_i \) med mapsto med mu \( bold(x)_i \, o_i \) = exp { eta \( bold(x)_i \, o_i \) } = exp { o_i + chevron.l bold(beta) \, bold(x)_i chevron.r } = exp { o_i } exp chevron.l bold(beta) \, bold(x)_i chevron.r . $)

在这一版本中，偏移项 o#sub[i]; 为我们提供一个风险暴露$exp { o_i }$，它以乘性方式作用于回归函数。如果$w_i = exp { o_i }$度量时间，那么 w#sub[i]; 就是所谓的 pro-rata temporis（时间上成比例）风险暴露。

#envblock([注 5.14（提升法）], [
统计建模中一种流行的机器学习技术是提升法。提升法试图逐步自适应地改进回归模型。偏移项 (5.25) 是构建提升模型的一种简单方式。假设我们已经使用任意统计模型构建了一个预测模型，并将 Y#sub[i]; 的所得估计均值记为$hat(mu_i)^(\( 0 \))$。提升法的思想是，我们选择另一个统计模型，并尝试考察这第二个模型是否仍能在数据中发现第一个模型尚未发现的系统结构。根据 (5.25)，我们将第一个模型纳入偏移项，并围绕该偏移项构建第二个模型，也就是说，我们可以探索一个广义线性模型(GLM)

#dmath($ hat(mu_i)^(\( 1 \)) = g^(- 1) (g \( hat(mu_i)^(\( 0 \)) \) + chevron.l bold(beta) \, bold(x)_i chevron.r) . $)

如果第一个模型是完美的，我们得到回归参数 β = 0；否则，第二个模型的线性预测变量 〈β, x#sub[i];〉 就会开始补偿$hat(mu_i)^(\( 0 \))$中的不足。当然，这一提升过程随后可以迭代进行，并且应在所得模型开始对数据过拟合之前停止提升。通常，这种方法应用于回归树而非 GLM，参见 Ferrario–Hämmerli \[125\]、Wüthrich–Buser \[392\] 中的第 7.4 节、Lee–Lin \[241\] 以及 Denuit 等\[100\]。
])

=== 5.2.4　实验：汽车保险频率的泊松 GLM

我们给出第一个GLM示例。该示例基于法国机动车第三者责任（MTPL）保险的索赔次数数据。这些数据在第 13.1 节中有详细描述；可用MTPL数据的一个摘录见清单13.2。目前我们仅考虑索赔频率建模。我们使用以下数据：N#sub[i];表示索赔次数，v#sub[i]; ∈ (0, 1\]表示保险单的持续时间，$tilde(bold(x))_i$表示保险单i的可用原始特征信息，见清单13.2。

我们将使用Poisson模型的典范连接函数，以Poisson GLM对索赔次数N#sub[i];建模。在Poisson方法中，考虑保险单持续时间有两种不同方式。要么用EDF的Poisson模型对Y#sub[i]; = N#sub[i];∕v#sub[i];建模，见2.2.2节和注2.13（再生形式）；要么直接用EF的Poisson分布对N#sub[i];建模，并将对数持续时间作为偏移项$o_i = log v_i$。在第一种方法中，对于对数连接选择，我们有$g \( dot.op \) = h \( dot.op \) = log \( dot.op \)$，且离散参数φ = 1

#eqn("5.26", $ Y_i = N_i \/ v_i med tilde.op med f \( y_i \; theta_i \, v_i \) = exp {frac(y_i chevron.l bold(beta) \, bold(x)_i chevron.r - e^(chevron.l bold(beta) \, bold(x)_i chevron.r), 1 \/ v_i) + a \( y_i \; v_i \)} \, $)

其中$bold(x)_i in cal(X)$是保险单i经过适当预处理的特征信息，且典范参数为θ#sub[i]; = η(x#sub[i];) = 〈β, x#sub[i];〉。在第二种方法中，我们将对数持续时间作为偏移项纳入回归函数，并用EF的Poisson分布对N#sub[i];建模。采用记号(2.2)，这给出

#eqn("5.27", $ N_i med tilde.op med f \( n_i \; theta_i \) & = & exp {n_i (log v_i + chevron.l bold(beta) \, bold(x)_i chevron.r) - e^(log v_i + chevron.l bold(beta) \, bold(x)_i chevron.r) + a \( n_i \)}\
 & = & exp {frac(n_i / v_i chevron.l bold(beta) \, bold(x)_i chevron.r - e^(chevron.l bold(beta) \, bold(x)_i chevron.r), 1 \/ v_i) + a \( n_i \) + n_i log v_i} \, $)

对于观测n#sub[i]; = v#sub[i]; y#sub[i];，其典范参数为$theta_i = eta \( bold(x)_i \, o_i \) = o_i + chevron.l bold(beta) \, bold(x)_i chevron.r = log v_i + chevron.l bold(beta) \, bold(x)_i chevron.r$。也就是说，在Poisson GLM的典范对数连接选择下，我们在情形(5.26)和(5.27)中得到相同的模型。

最后，我们假设所有观测N#sub[i];相互独立。剩下的是将原始特征$tilde(bold(x))_i$预处理为特征x#sub[i];，以便它们能以合理的方式用于线性预测子η#sub[i]; = η(x#sub[i];, o#sub[i];) = o#sub[i]; + 〈β, x#sub[i];〉。

==== 特征工程

===== 分类变量与二元变量：虚拟变量编码

对于分类变量和二元变量，我们使用5.2.2节所述的虚拟变量编码。我们有两个分类变量VehBrand和Region，以及一个二元变量VehGas，见清单13.2。我们选择第一个水平作为参考水平，其余水平由(K − 1)维嵌入(5.21)刻画。这为我们提供了VehBrand的K − 1 = 10个参数、Region的K − 1 = 21个参数以及VehGas的K − 1 = 1个参数。

#fig("5.3", [分类变量（左）VehBrand、（中）Region和（右）VehGas各水平上的经验边际频率], [#image("../figures/fig_ch05_5_3.png", width: 100%)])

图5.3显示了分类特征分量VehBrand、Region和VehGas所有水平上的经验边际频率$overline(lambda) = sum N_i \/ sum v_i$。此外，蓝色区域（彩色版本中）给出了（在Poisson假设下的）置信界限，见例3.22。这些置信界限越窄，这些经验边际估计背后的业务量$sum v_i$就越大。

===== 连续变量

我们考虑对连续变量 Area、VehPower、VehAge、DrivAge、BonusMalus 和 log-Density（对数尺度上的 Density）进行特征工程；注意我们将 Area 代码 (A, …, F)↦(1, …, 6) 进行映射。这些变量中的一些在经验边际频率图中既不显示单调性也不显示对数线性，见图 5.4。

#fig("5.4", [连续变量的经验边际频率：顶行（左）Area，（中）VehPower，（右）VehAge，底行（左）DrivAge，（中）BonusMalus，（右）log-Density，即对数尺度上的 Density；注意 DrivAge 和 BonusMalus 在这些图中具有不同的 y 轴尺度。], [#image("../figures/fig_ch05_5_4.png", width: 90%)])

这些非单调性和非对数线性表明，第一步应为这些特征分量构建同质类别，并对所得类别使用哑变量编码。我们在此做出以下选择（受图 5.4 的边际图启发）：

#bullist((
[
Area：针对 {A, …, F}↦{1, …, 6} 的连续对数线性特征分量；
],
[
VehPower：离散化为分类类别，其中我们将大于等于 9 的车辆功率组进行合并（共 K = 6 个水平）；
],
[
VehAge：我们构建分类类别 \[0, 6)、\[6, 13)、\[13, ∞)（共 K = 3 个水平）；
],
[
DrivAge：我们构建分类类别 \[18, 21)、\[21, 26)、\[26, 31)、\[31, 41)、\[41, 51)、\[51, 71)、\[71, ∞)（共 K = 7 个水平）；
],
[
BonusMalus：连续对数线性特征分量（我们在 150 处删失）；
],
[
Density：选择对数密度作为连续对数线性特征分量。
]
,))

这种编码与 Noll et al. \[287\] 略有不同，原因是数据清洗方式不同。离散化是通过仅观察经验图相当临时地选择的；正如 Wüthrich–Buser \[392\] 第 6.1.6 节所说明的，回归树可能提供一种选择具有足够数据量的同质类别的算法化方式。这为我们提供了一个特征空间（初始分量代表截距 x#sub[i,0]; = 1，且各项的顺序与代码清单 13.2 中相同）

#dmath($ cal(X) subset { 1 } times bb(R) times { 0 \, 1 }^5 times { 0 \, 1 }^2 times { 0 \, 1 }^6 times bb(R) times { 0 \, 1 }^10 times { 0 \, 1 } times bb(R) times { 0 \, 1 }^21 \, $)

维度为 q + 1 = 1 + 1 + 5 + 2 + 6 + 1 + 10 + 1 + 1 + 21 = 49。用于连续变量预处理的 R 代码\[307\] 显示在代码清单 5.1 中；分类变量不需要任何特殊处理，因为因子类型的变量在 R 内部通过哑变量编码进行处理；我们将该模型称为 Poisson GLM1。

#envblock([代码清单 5.1 模型 Poisson GLM1 在 R 中的特征预处理], [
#align(center)[#image("../figures/fig_ch05_x01.png", width: 100%)]
], listing: true)

==== 学习样本与测试样本的选择

为衡量预测性能，我们遵循第4章提出的泛化方法。这要求我们将全部数据划分为学习样本$cal(L)$和测试样本$cal(T)$，见图4.1。模型选择与模型拟合仅在学习样本$cal(L)$上进行，而测试样本$cal(T)$用于分析拟合模型对未见数据的泛化能力。我们按9:1的比例对数据进行随机（非分层）划分，并且在本专著中每次研究该示例时都将保持相同的划分。所用R代码见代码清单5.2。

#tab("5.2", [学习数据集$cal(L)$与测试数据集$cal(T)$的选择；两个数据集上的经验频率相近（最后一列），并且就索赔次数而言，保单的划分也相当相似], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 6, fill: luma(238), align: center + horizon)[#text(weight: "bold")[观测到的索赔次数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[经验]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[0]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[2]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[3]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[4]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[5]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[学习样本$cal(L)$]],
  table.cell(align: left + horizon)[96.32%],
  table.cell(align: left + horizon)[3.47%],
  table.cell(align: left + horizon)[0.19%],
  table.cell(align: left + horizon)[0.01%],
  table.cell(align: left + horizon)[0.0006%],
  table.cell(align: left + horizon)[0.0002%],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[测试样本$cal(T)$]],
  table.cell(align: left + horizon)[96.31%],
  table.cell(align: left + horizon)[3.50%],
  table.cell(align: left + horizon)[0.18%],
  table.cell(align: left + horizon)[0.01%],
  table.cell(align: left + horizon)[0.0015%],
  table.cell(align: left + horizon)[0.0015%],
  table.cell(align: left + horizon)[7.35%]
)
]])

表5.2给出了所选学习样本与测试样本划分的汇总

#dmath($ cal(L) = {\( Y_i = N_i \/ v_i \, bold(x)_i \, v_i \) : med i = 1 \, dots.h \, n = 610' 206} \, $)

以及

#dmath($ cal(T) = {\( Y_t^dagger = N_t^dagger \/ v_t^dagger \, bold(x)_t^dagger \, v_t^dagger \) : med t = 1 \, dots.h \, T = 67' 801} . $)

与第4.2节不同，我们还将特征信息和风险暴露信息纳入$cal(L)$和$cal(T)$。

#envblock([代码清单5.2 将数据划分为学习样本$cal(L)$和测试样本$cal(T)$], [
#align(center)[#image("../figures/fig_ch05_x02.png", width: 100%)]
], listing: true)

==== 最大似然估计与结果

剩余步骤是执行最大似然估计以估计回归参数$bold(beta) in bb(R)^(q + 1)$。这既可以通过最大化泊松对数似然函数来完成，也可以通过最小化泊松偏差损失来完成。根据 (4.9) 和例 4.27，学习数据$cal(L)$上的泊松偏差损失为

#eqn("5.28", $ bold(beta) med mapsto med frak(D) \( cal(L) \, bold(beta) \) = 2 / n sum_(i = 1)^n v_i (mu \( bold(x)_i \) - Y_i - Y_i log (frac(mu \( bold(x)_i \), Y_i))) med gt.eq med 0 \, $)

其中当 Y#sub[i]; = 0 时，求和项中的各项设为等于 v#sub[i]; μ(x#sub[i];)，参见 (4.8)，并且我们有广义线性模型(GLM)回归函数

#dmath($ bold(x) med mapsto med mu \( bold(x) \) = mu_(bold(beta)) \( bold(x) \) = exp chevron.l bold(beta) \, bold(x) chevron.r . $)

也就是说，我们在典范连接下工作，典范参数等于线性预测项。通过最小化 (5.28) 求得 β 的最大似然估计。这是用 Fisher 评分法完成的。为获得非退化解，我们需要确保有足够多的索赔 Y#sub[i]; \> 0，否则最大似然估计可能会在有效域 Θ 的边界处给出（退化的）解。我们将该最大似然估计记为$hat(bold(beta))_(cal(L))^(upright(M L E)) = hat(bold(beta))^(upright(M L E))$，因为它仅在学习数据$cal(L)$上估计得到。由此得到估计的回归函数

#dmath($ bold(x) med mapsto med hat(mu) \( bold(x) \) = mu_(hat(bold(beta))_(cal(L))^(upright(M L E))) \( bold(x) \) = exp chevron.l hat(bold(beta))_(cal(L))^(upright(M L E)) \, bold(x) chevron.r . $)

我们强调，本模型拟合仅使用学习数据$cal(L)$。根据定义 4.24，我们得到样本内和样本外的泊松偏差损失

#dmath($ frak(D) \( cal(L) \, hat(bold(beta))_(cal(L))^(upright(M L E)) \) & = & 2 / n sum_(i = 1)^n v_i (hat(mu) \( bold(x)_i \) - Y_i - Y_i log (frac(hat(mu) \( bold(x)_i \), Y_i))) med gt.eq med 0 \,\
frak(D) \( cal(T) \, hat(bold(beta))_(cal(L))^(upright(M L E)) \) & = & 2 / T sum_(t = 1)^T v_t^dagger (hat(mu) \( bold(x)_t^dagger \) - Y_t^dagger - Y_t^dagger log (frac(hat(mu) \( bold(x)_t^dagger \), Y_t^dagger))) med gt.eq med 0 . $)

#envblock([清单 5.3 使用 R 命令 glm 得到的模型 Poisson GLM1 的结果], [
#align(center)[#image("../figures/fig_ch05_x03.png", width: 86%)]
], listing: true)

我们在 R 中使用函数 glm \[307\] 将该广义线性模型实现于清单 5.1 的数据（并包括分类特征），结果的简要概览见清单 5.3。该概览展示了所实现的回归模型、参数估计$hat(bold(beta))_(cal(L))^(upright(M L E))$的摘录、由估计的 Fisher 信息矩阵$cal(I)_n \( hat(bold(beta))_(cal(L))^(upright(M L E)) \)$之逆的对角线元素取平方根得到的标准误，参见 (5.17)；其余各列将在第 5.3.2 节关于 Wald 检验 (5.33) 的内容中描述。输出的最后一行表明 Fisher 评分算法经 6 次迭代收敛，给出称为残差偏差的样本内偏差损失$n frak(D) \( cal(L) \, hat(bold(beta))_(cal(L))^(upright(M L E)) \)$（未按观测数缩放），以及赤池信息准则(AIC)，关于 AIC 参见第 4.2.3 节。注意，我们实现了泊松版本 (5.27)，其中风险暴露进入偏移项，见清单 5.3 的第 2–4 行；这对于理解 AIC 是基于（未缩放的）索赔次数 N#sub[i]; 计算得到的很重要。

#tab("5.3", [运行时间、参数个数、AIC、样本内和样本外偏差损失、括号中给出经验标准差的十折交叉验证损失，另见 (4.36)，（单位为 10#super[−2];），以及零模型（泊松截距模型，见例 4.27）和模型 Poisson GLM1 的样本内平均频率], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[运行],
  table.cell(align: left + horizon)[\#],
  table.cell(align: left + horizon)[AIC],
  table.cell(align: left + horizon)[样本内],
  table.cell(align: left + horizon)[样本外],
  table.cell(align: left + horizon)[十折交叉验证],
  table.cell(align: left + horizon)[平均],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[时间],
  table.cell(align: left + horizon)[参数],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[在$cal(L)$上的损失],
  table.cell(align: left + horizon)[在$cal(T)$上的损失],
  table.cell(align: left + horizon)[损失$hat(frak(D))^(upright(C V))$],
  table.cell(align: left + horizon)[频率],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[199’506],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[25.213(0.234)],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM1]],
  table.cell(align: left + horizon)[16 s],
  table.cell(align: left + horizon)[49],
  table.cell(align: left + horizon)[192’818],
  table.cell(align: left + horizon)[24.101],
  table.cell(align: left + horizon)[24.146],
  table.cell(align: left + horizon)[24.121(0.245)],
  table.cell(align: left + horizon)[7.36%]
)
]])

表5.3总结了泊松 GLM1 模型的结果，并将其数值与零模型（仅含截距 β#sub[0];）进行比较；零模型已在例4.27中介绍。我们给出拟合该模型所需的运行时间，#footnote[所有运行时间均在一台个人笔记本电脑上测得，其配置为 Intel(R) Core(TM) i7-8550U CPU \@ 1.80 GHz 1.99 GHz、16 GB RAM；这些运行时间仅对应将模型（或相应步骤）拟合一次，即未计入多次运行，例如 K 折交叉验证。] $bold(beta) in bb(R)^(q + 1)$中的回归参数数目 q + 1，AIC，样本内与样本外偏差损失，以及在$cal(L)$学习数据上的十折交叉验证损失。对于十折交叉验证，我们始终使用$cal(L)$的同一（非分层）划分（本专著中的所有示例均如此），并在括号中给出由(4.36)得到的经验标准差。在这种情况下，十折交叉验证并非必要，因为我们有测试数据$cal(T)$，可在其上评估样本外偏差 GL。我们同时给出这两个数值，以回测十折交叉验证在我们的示例中是否正常工作。我们观察到，样本外偏差损失$frak(D) \( cal(T) \, hat(bold(beta))_(cal(L))^(upright(M L E)) \)$与十折交叉验证损失$hat(frak(D))^(upright(C V))$相差不超过一个经验标准差，这支持这种模型比较方法。

由表5.3可得出结论：我们应优先选择泊松 GLM1 模型而非零模型；这一决定得到更小的 AIC、更小的样本外偏差损失$frak(D) \( cal(T) \, hat(bold(beta))_(cal(L))^(upright(M L E)) \)$以及更小的交叉验证损失$hat(frak(D))^(upright(C V))$的支持。表5.3的最后一列确认所估计模型满足平衡性质（此处我们使用典范连接）。注意，满足这一平衡性质有两个原因。首先，我们希望总体组合价格处于正确水平；其次，偏差损失只应在相同的总体频率上进行比较，见例4.10。

在继续引入更多模型来挑战模型 Poisson GLM1 之前，我们将讨论用于模型评估的统计工具。当然，我们希望知道模型 Poisson GLM1 对该数据而言是否是一个好模型，还是它只是两个糟糕选项中的较好模型。

#envblock([注 5.15（先验信息与后验信息）], [
定价文献区分先验特征信息与后验特征信息，参见 Verschuren \[372\]。先验特征信息在（新）保险合同起始时、尚无任何索赔历史时即可获得。例如，这包括驾驶人年龄、车辆品牌等。对于保单续保，过去索赔历史是可获得的，续保保单的价格也可以基于此类后验信息。过去索赔历史促成了所谓奖惩系统（BMS）的发展，这类系统通常采用基础保费的乘性因子形式，分别奖励和惩罚良好与不良的过往经验。一类文献研究 BMS 的最优设计，我们参考 Loimaranta \[255\]、De Pril \[91\]、Lemaire \[245\]、Denuit 等\[102\]、Brouhns 等\[57\]、Pinquet \[304\]、Pinquet 等\[305\]、Tzougas 等\[360\] 或 Ágoston–Gyetvai \[4\]。另一类文献研究如何从现有 BMS 中最优提取预测信息，参见 Boucher–Inoussa \[46\]、Boucher–Pigeon \[47\] 和 Verschuren \[372\]。

后者基本上也是我们在上述示例中所做的事情：注意我们将变量 BonusMalus 纳入特征信息，因此使用过去索赔信息来预测未来索赔。对于新保单，奖惩水平为 100%，而对于以后验信息体现为奖惩水平 100% 的驾驶人，我们的信息无法清楚区分新保单与保单续保。由于年轻驾驶人更可能是新客户，我们预期驾驶人年龄变量与奖惩水平之间存在交互作用；这一直觉得到图 13.12（左侧）的支持。为改进模型，我们需要关于过去索赔历史的更详细信息。需注意，这里我们并未严格区分先验信息与后验信息。如果我们转向时间序列视角，其中单个驾驶人的索赔经验会越来越多，我们就应清楚区分不同信息集，否则在先前与后验定价因子中可能会对同一因子重复校正两次；一篇有趣的论文是 Corradin 等\[82\]。

我们还要提到，一种新的后验信息来源正在通过远程信息处理汽车驾驶数据的收集而出现。远程信息处理汽车驾驶数据带来了一种全新的后验信息费率厘定（经验费率）方式，我们参考 Ayuso 等 \[17–19\]、Boucher 等\[42\]、Lemaire 等\[246\] 和 Denuit 等\[98\]。我们提到 Gao 等\[152, 154\] 和 Meng 等\[271\] 的论文，他们直接从远程信息处理汽车驾驶数据中提取后验特征信息，以改进费率厘定。该方法将泊松 GLM 与用于远程信息处理汽车驾驶数据的网络提取器相结合。
])

== 5.3　模型验证

第4章的目的之一是描述用于分析拟合模型对未见数据的泛化程度的度量。在恰当的泛化分析中，这需要用于样本内模型拟合的学习数据$cal(L)$和用于样本外泛化分析的测试样本$cal(T)$。在许多情况下，我们并非处于拥有测试样本的有利情形。在这种情况下，可以使用 AIC，它试图针对模型复杂度对样本内数值进行校正；或者也可以使用表5.3中使用的 K 折交叉验证。

本节目的是介绍拟合模型的诊断工具；这些工具通常基于单位偏差$frak(d) \( Y_i \, mu_i \)$，它们在经典线性回归中起到平方残差的作用。此外，我们讨论参数和模型选择，例如通过使用方差分析（ANOVA）或似然比检验（LRT）进行逐步向后剔除或向前选择。

=== 5.3.1　残差与离散度

在 EDF 中，我们区分两类不同的残差。第一类残差基于在 (4.7) 中研究的单位偏差$frak(d) \( Y_i \, mu_i \)$。偏差残差由下式给出

#dmath($ r_i^D = "sign" \( Y_i - mu_i \) sqrt(v_i / phi frak(d) \( Y_i \, mu_i \)) . $)

其次，Pearson 残差由下式给出，另见 (4.12)，

#dmath($ r_i^P = sqrt(v_i / phi) frac(Y_i - mu_i, sqrt(V \( mu_i \))) . $)

在高斯情形下，这两种残差一致。这表明 Pearson 残差在高斯情形下最为合适，因为它们在该情形下遵循分布性质。对于其他分布，Pearson 残差可能明显偏斜，如 McCullagh–Nelder \[265\] 第 2.4.2 节所述，因此可能不具有类似于高斯残差的性质。Pearson 残差的另一个问题出现在分母涉及估计标准差时，例如，如果我们在小频率泊松问题中工作。Pearson 残差小分母中的估计不确定性可能显著扭曲估计的残差。因此，我们通常使用（更稳健的）偏差残差；这与第4章关于 MSEPs 与期望偏差 GLs（泛化损失）的讨论有关，见注 4.6。

平方残差分别给出单位偏差和加权平方损失，

#dmath($ \( r_i^(upright(D)) \)^2 = v_i / phi med frak(d) (Y_i \, mu_i) #h(2em) upright(" 且 ") #h(2em) \( r_i^(upright(P)) \)^2 = v_i / phi frac((Y_i - mu_i)^2, V \( mu_i \)) \, $)

后者对应于 Pearson 的 χ#super[2]; 统计量，见 (4.12)。

#envblock([例 5.16（泊松情形下的残差）], [
在泊松情形下，当 v#sub[i]; = φ = 1 时，Pearson χ#super[2]; 统计量为

#dmath($ \( r_i^(upright(P)) \)^2 = (Y_i - mu_i)^2 / mu_i \, $)

这是因为方差函数为 V(μ) = μ。在尺度$mu_i^(1 \/ 3)$上围绕 Y#sub[i]; 的二阶泰勒展开（针对 μ#sub[i];）给出了泊松情形下单位偏差的近似，参见 McCullagh–Nelder \[265\] 中的公式 (6.4) 和图 6.2，

#eqn("5.29", $ frak(d) (Y_i \, mu_i) med approx med 9 Y_i^(1 \/ 3) (Y_i^(1 \/ 3) - mu_i^(1 \/ 3))^2 . $)

这强调了泊松情形下两类残差在观测值 Y#sub[i]; 附近的不同行为。尺度$mu_i^(1 \/ 3)$在 McCullagh–Nelder \[265\] 中的动机在于，使所得对数似然函数在 Y#sub[i]; = 1 处围绕众数呈现对称行为，见图 5.5（左图）。

#fig("5.5", [在 Y = 1 时，对数似然 ℓ#sub[Y];(μ) 作为 μ 的函数，分别以（左图）泊松情形下的 μ#super[1∕3];、（中图）形状参数 α = 1 的伽马情形下的 μ#super[−1∕3]; 和（右图）α = 1 的逆高斯情形下的 μ#super[−1]; 为横轴绘制], [#image("../figures/fig_ch05_5_5.png", width: 100%)])

$square.filled.medium$
])

残差的显式计算需要知道离散参数 φ \> 0。在泊松例 5.16 中，该离散参数被设为 1，因为泊松模型既不允许欠离散也不允许过度离散。通常，其他模型并非如此，并且如果我们想从这些其他模型进行模拟，就需要确定离散参数。到目前为止，该离散参数一直被当作冗余参数处理，并且事实上在 MLE 中消去了（因为假定其为常数），见命题 5.1。

如果需要估计离散参数，我们既可以在 MLE 内进行，见注 5.2，也可以分别使用 Pearson 估计或偏差估计，

#eqn("5.30", $ hat(phi)^(upright(P)) = frac(1, n - \( q + 1 \)) sum_(i = 1)^n frac(\( Y_i - hat(mu)_i \)^2, V \( hat(mu)_i \) \/ v_i) quad upright(" 且 ") quad hat(phi)^(upright(D)) = frac(1, n - \( q + 1 \)) sum_(i = 1)^n v_i frak(d) (Y_i \, hat(mu)_i) \, $)

其中$hat(mu)_i = hat(mu) \( bold(x)_i \)$是涉及 q + 1 个估计参数$hat(bold(beta))^(upright(M L E)) in bb(R)^(q + 1)$的 MLE 估计均值。我们简要说明这些选择的动机。首先，Pearson 估计$hat(phi)^(upright(P))$对 φ 是相合的。注意，在高斯情形下，这恰好是方差参数的标准估计。偏差离散估计的合理性论证更具挑战性。考虑未缩放偏差，参见 (4.9)，

#dmath($ n phi frak(D) \( bold(Y)_n \, hat(bold(mu))_n \) = sum_(i = 1)^n v_i frak(d) (Y_i \, hat(mu)_i) . $)

在若干假设下，该统计量渐近服从$phi chi_(n - \( q + 1 \))^2$分布，其中$chi_(n - \( q + 1 \))^2$表示自由度为 n − (q + 1) 的 χ#super[2]; 分布。因此，该近似给出的期望值为 φ(n − (q + 1))。在这些情形下，这恰好为偏差离散估计 (5.30) 提供了依据。然而，正如 McCullagh–Nelder \[265\] 第 2.3 节最后一段所述，即使当 n → ∞ 时，χ#super[2]; 近似也常常并不适用。我们给出一个例子。

#envblock([例 5.17（泊松单位偏差）], [
泊松模型中含均值的偏差统计量由下式给出

#dmath($ frak(D) \( bold(Y)_n \, bold(mu)_n \) = 1 / n sum_(i = 1)^n v_i frak(d) (Y_i \, mu_i) = 1 / n sum_(i = 1)^n 2 v_i (mu_i - Y_i - Y_i log (mu_i / Y_i)) \, $)

注意，在泊松模型中（按定义）有 φ = 1。我们计算该偏差统计量的期望值。其由下式给出

#dmath($ bb(E)_(bold(mu)_n) [frak(D) \( bold(Y)_n \, bold(mu)_n \)] = 1 / n sum_(i = 1)^n 2 v_i bb(E)_(mu_i) [mu_i - Y_i - Y_i log (mu_i / Y_i)] = 1 / n sum_(i = 1)^n 2 bb(E)_(mu_i) [N_i log (frac(N_i, v_i mu_i))] \, $)

其中。

#fig("5.6", [泊松情形下，期望单位偏差$v bb(E)_mu \[ frak(d) \( Y \, mu \) \]$作为$bb(E) \[ N \] = bb(E) \[ v Y \] = v mu$的函数；两幅图仅在 x 轴尺度上不同。], [#image("../figures/fig_ch05_5_6.png", width: 100%)])

在图 5.6 中，我们绘制了泊松模型中的期望单位偏差$v mu mapsto v bb(E)_mu \[ frak(d) \( Y \, mu \) \]$。在表 5.3 的例子中，我们有$bb(E)_mu \[ v Y \] = v mu approx 3.89 %$，这导致期望单位偏差为$v bb(E)_mu \[ frak(d) \( Y \, mu \) \] approx 25.52 dot.op 10^(- 2) < 1$。这与表 5.3 中的损失一致。因此，期望偏差为$n bb(E)_(bold(mu)_n) [frak(D) \( bold(Y)_n \, bold(mu)_n \)] approx n \/ 4 < n$。所以它显著小于 n。但这意味着$n frak(D) \( bold(Y)_n \, bold(mu)_n \)$不能渐近服从$chi_(n - \( q + 1 \))^2$分布，因为后者的期望值为 n − (q + 1) ≈ n（当 n →∞ 时）。事实上，在这个例子中偏差离散度估计不是相合的，而若要得到相合估计，应当依赖 Pearson 偏差估计。

为了得到渐近 χ#super[2]; 分布，我们需要较大的体积 v，因为此时鞍点近似成立，从而可以用 χ#super[2]; 分布来近似（缩放后的）单位偏差，见下文第 5.5.2 节。$square.filled.medium$
])

=== 5.3.2　假设检验

考虑 GLM 参数$bold(beta) in bb(R)^(q + 1)$的一个子向量$bold(beta)_r in bb(R)^r$，其中 r \< q + 1。我们希望理解是否可以将该子向量设为 β#sub[r]; = 0，同时不损失任何泛化能力。因此，我们考察是否存在一个更简单的嵌套 GLM，能够提供相似的预测精度。如果存在，应优先选择更简单的模型，因为较大的模型似乎过参数化（存在冗余，不够简约）。本节基于 Fahrmeir–Tutz \[123\] 的第 2.2.2 节。

#envblock([几何解释], [
我们首先给出几何解释。我们从由设计矩阵$frak(X) in bb(R)^(n times \( q + 1 \))$表达的全模型开始。该设计矩阵连同连接函数 g 生成一个 (q + 1) 维流形$frak(M) subset bb(R)^n$，其由下式给出，见 (5.19) 和图 5.2，

#dmath($ frak(M) = {bold(mu) = g^(- 1) \( frak(X) bold(beta) \) = \( g^(- 1) chevron.l bold(beta) \, bold(x)_1 chevron.r \, dots.h \, g^(- 1) chevron.l bold(beta) \, bold(x)_n chevron.r \)^top in bb(R)^n med mid(bar.v) med bold(beta) in bb(R)^(q + 1)} subset bb(R)^n . $)

MLE $hat(bold(beta))^(upright(M L E))$由$frak(M)$中使到 Y 的距离最小的点确定，其中 Y 与$frak(M)$之间的距离按分量由$v_i / phi frak(d) \( Y_i \, mu_i \)$度量，且$bold(mu) in frak(M)$，即关于 KL 散度。

现在假设我们希望去掉 β 中的分量 β#sub[r];，即希望从设计矩阵中去掉这些列，从而得到一个较小的设计矩阵$frak(X)_r in bb(R)^(n times \( q + 1 - r \))$。这生成一个 (q + 1 − r) 维嵌套流形$frak(M)_r subset frak(M)$，其描述为

#dmath($ frak(M)_r = lr(\{bold(mu) = g^(- 1) \( frak(X)_r bold(beta) \) in bb(R)^n|) med bold(beta) in bb(R)^(q + 1 - r)} med subset med frak(M) . $)

如果 Y 到$frak(M)_r$与$frak(M)$的距离大致相同，我们应选择较小的模型。在例 5.9 的高斯情形中，这可以用应用于逐次正交投影的勾股定理来解释。在一般单位偏差情形中，需要从信息几何的角度考虑 KL 散度来研究这一点，见第 2.3 节。
])

#envblock([似然比检验（LRT）], [
我们考虑原假设 H#sub[0]; 对备择假设 H#sub[1]; 的检验问题。

#eqn("5.31", $ H_0 : bold(beta)_r = 0 #h(2em) upright(" 对 ") #h(2em) H_1 : bold(beta)_r eq.not 0 . $)

用$hat(bold(beta))^(upright(M L E))$表示全模型下的 MLE，用$hat(bold(beta))_(\( - r \))^(upright(M L E))$表示原假设模型下的 MLE。定义（对数）似然比检验（LRT）统计量

#dmath($ Lambda = - 2 (ell_(bold(Y)) \( hat(bold(beta))_(\( - r \))^(upright(M L E)) \) - ell_(bold(Y)) \( hat(bold(beta))^(upright(M L E)) \)) med gt.eq med 0 . $)

该不等式成立是因为原假设模型嵌套于全模型，因此后者在 MLE 处必须具有更大的对数似然值。如果 LRT 统计量 Λ 很大，则应拒绝原假设，因为简化模型与全模型相比不具竞争力。更数学地，在与 (5.17) 中 β 的 MLE 渐近正态性结果相似的条件下，我们有：在原假设 H#sub[0]; 下，LRT 统计量 Λ 渐近服从自由度为 r 的 χ#super[2]; 分布。因此，如果 Λ 在$chi_r^2$分布下所得的 p 值过小，则应拒绝原假设而支持全模型。若将未知离散参数 φ 替换为相合估计量$hat(phi)$，例如（来自较大模型的）Pearson 离散参数估计$hat(phi)^(upright(P))$，这些结果仍然成立。

在分布假设未被完全指定的过度离散情形下，例如在过度离散 Poisson 模型中，LRT 统计量 Λ 可能无法被恰当定义。在这种情况下，通常将（Poisson 模型的）对数似然除以估计的过度离散参数，然后使用所得的缩放 LRT 统计量 Λ 作为对未指定模型的近似。
])

#envblock([Wald 检验], [
或者，我们可以使用 Wald 统计量。Wald 统计量使用对数似然的二阶近似，因此仅基于前两阶矩（而非整个分布）。定义矩阵$I_r in bb(R)^(r times \( q + 1 \))$，使得 β#sub[r]; = I#sub[r]; β，即矩阵 I#sub[r]; 恰好选出 β 中包含在 β#sub[r]; 内的分量（这些分量在 (5.31) 给出的原假设 H#sub[0]; 下被设为 0）。

渐近正态性 (5.17) 促使我们考虑 Wald 统计量

#eqn("5.32", $ W = \( I_r hat(bold(beta))^(upright("MLE")) - bold(0) \)^top (I_r cal(I) \( hat(bold(beta))^(upright("MLE")) \)^(- 1) I_r^top)^(- 1) \( I_r hat(bold(beta))^(upright("MLE")) - bold(0) \) . $)

Wald 统计量度量全模型中的 MLE $I_r hat(bold(beta))^(upright(M L E))$（限制到 β#sub[r]; 的分量）与原假设 H#sub[0];（即 β#sub[r]; = 0）之间的距离。估计的 Fisher 信息矩阵$cal(I) \( hat(bold(beta))^(upright(M L E)) \)$用于将所有分量置于同一单位尺度（并考虑共线性）。在与 (5.17) 成立相同的假设下，Wald 统计量 W 渐近服从$chi_r^2$分布。因此，如果 W 在$chi_r^2$分布下所得的 p 值过小，则应拒绝原假设 H#sub[0];。注意，该检验不需要计算原假设模型中的 MLE，即该检验在计算上比 LRT 更有吸引力，因为我们只需拟合一个模型。同样，Fisher 信息矩阵$cal(I) \( bold(beta) \)$中的未知离散参数 φ 由相合估计量$hat(phi)$（来自较大模型）替代。

在仅考虑 β 的一个分量的特殊情形下，即若 β#sub[r]; = β#sub[k];，其中 r = 1 且针对一个选定的分量 0 ≤ k ≤ q，则 Wald 统计量简化为

#eqn("5.33", $ W_k = frac(\( hat(beta)_k^(upright(M L E)) \)^2, hat(sigma)_k^2) #h(2em) upright(" 或 ") #h(2em) T_k = W_k^(1 \/ 2) = hat(beta)_k^(upright(M L E)) / hat(sigma)_k \, $)

其中估计的 Fisher 信息矩阵之逆的对角元素由$hat(sigma)_k^2 = \( cal(I) \( hat(bold(beta))^(upright(M L E)) \)^(- 1) \)_(k \, k)$给出，0 ≤ k ≤ q。这些估计值的平方根列于清单 5.3 的 R 输出中的 Std. Error 列。

在该情形下，Wald 统计量 W#sub[k]; 等于 t 统计量 T#sub[k]; 的平方；该 t 统计量列于清单 5.3 的 R 输出中的 z value 列。注意，Fisher 信息矩阵涉及离散参数 φ。若该离散参数由相合估计量$hat(phi)$估计，则得到 t 统计量。对于已知离散参数，t 统计量简化为 z 统计量，即相应的 p 值可由正态分布而非 t 分布计算。在泊松情形下，离散参数 φ = 1 已知，因此，我们在清单 5.3 的最后一列执行 z 检验（而非 t 检验）；并且在该情形下将 T#sub[k]; 称为 z 统计量。
])

=== 5.3.3　方差分析

上一节中，我们给出了可在嵌套模型情形下进行模型选择的检验。更一般地，若有一个完整模型，例如基于回归参数$bold(beta) in bb(R)^(q + 1)$，我们希望根据某种选择准则选出“最佳”子模型。在大多数情况下，若 q 很大，拟合所有子模型在计算上不可行，因此这不是一种实用的解决方案。对于大模型和大数据集，逐步程序是一种可行的工具。向后消元从完整模型开始，然后递归地剔除在相应 Wald 统计量 (5.32) 和 (5.33) 中具有高 p 值的特征分量。递归执行这一过程将为我们提供嵌套模型的层级结构。向前选择的方向恰好相反，即从零模型开始，并依次纳入在相应 Wald 统计量中具有低 p 值的特征分量。

#envblock([注记 5.18], [
#bullist((
[
特征分量纳入/剔除的顺序在这些选择算法中很重要，因为该选择过程不具有可加性。因此，向后消元和向前选择常常以交替方式结合使用。
],
[
该过程以及第 5.3.2 节中的检验均基于对特征的固定预处理。若采用不同的特征预处理，则需针对这一新模型重复全部分析。此外，在两个不同模型之间（若它们不是嵌套的），我们需要应用不同的模型选择工具，例如 AIC、交叉验证或样本外泛化分析。
],
[
对于采用哑变量编码的分类变量，我们应当对整个哑变量编码向量同时应用前向选择或后向剔除。这会纳入或剔除该变量；如果仅对哑变量向量的一个分量应用 Wald 检验，那么检验的是该水平是否应与参考水平合并。
]
,))
])

在实践中，通常会考察所谓的方差分析（ANOVA）表。ANOVA 表主要源于具有正交数据的高斯模型。高斯假设意味着偏差损失等于平方损失，而正交性意味着平方损失关于各特征分量以可加方式解耦。这意味着可以明确研究每个特征分量对平方损失减少的贡献；一个例子见 McCullagh–Nelder \[265\] 的第 2.3.2 节。在非高斯和非正交情形下，会失去这种可加性；并且如注 5.18 所述，纳入顺序很重要。因此，对于 ANOVA 表，我们预先指定各分量的纳入顺序，然后分析纳入额外分量所导致的偏差损失减少量。

#envblock([例 5.19（泊松 GLM1 再探）], [
我们重新考察第 5.2.4 节的 MTPL 索赔频率例子，以说明变量选择过程。基于代码清单 5.3 中给出的模型，我们使用 R 命令 anova 运行 ANOVA 分析，结果见代码清单 5.4。

代码清单 5.4 模型泊松 GLM1 的 ANOVA 表

#align(center)[#image("../figures/fig_ch05_x04.png", width: 100%)]

代码清单 5.4 展示了从零模型开始、逐一依次纳入特征分量所形成的模型层级。Df 列给出所涉及的回归参数个数，偏差列给出纳入该特征分量所导致的偏差损失减少量。最大的模型改进来自奖惩等级和驾驶员年龄，鉴于图 5.3 和图 5.4 以及第 13.1 节中的实证分析，这并不令人意外。另一端是 Area 代码，它似乎仅能边际地改进模型。然而，这尚不意味着该变量应被剔除。有两点需要考虑：（1）也许对 Area 的特征预处理尚未以适当方式进行，并且该变量对于所选连接函数不具有正确的函数形式；（2）Area 是代码清单 5.4 模型中最后纳入的变量，而且也许在较小模型中已有其他变量承担了 Area 的作用；如果特征分量之间存在相关性，这是可能的。在我们的数据中，Area 与 Density 高度相关。因此，我们交换这两个分量的顺序并再次运行相同的分析；我们将该模型称为泊松 GLM1B（它当然提供与泊松 GLM1 相同的预测模型）。

代码清单 5.5 模型泊松 GLM1B 的 ANOVA 表

#align(center)[#image("../figures/fig_ch05_x05.png", width: 100%)]

清单 5.5 展示了交换这两个变量的顺序后的方差分析表。我们观察到，两个变量之间偏差损失减少量的相对大小发生了对调。总体而言，Density 似乎略更具预测性，并且我们可以考虑从模型中剔除 Area，还因为 Density 与 Area 之间的相关性非常高。

如果我们想进行向后剔除（逐个依次剔除变量），可以使用 R 命令 drop1。对于小模型这是可行的，而对于较大的模型则计算要求较高。

清单 5.6 模型 Poisson GLM1 的 drop1 分析

#align(center)[#image("../figures/fig_ch05_x06.png", width: 100%)]

在清单 5.6 中，我们给出了这一 drop1 分析的结果。无论依据 AIC 还是依据 LRT，我们都应保留模型中的所有变量。同样，Area 和 Density 给出的 LRT 统计量 Λ 最小，这说明了这两个变量之间存在高度共线性（注意，清单 5.6 中的值分别与清单 5.4 和 5.5 中的值相同）。

我们得出结论：在模型 Poisson GLM1 中，应保留所有特征分量，而模型改进只能通过不同的特征预处理、不同的回归函数或不同的分布模型来获得。$square.filled.medium$
])

=== 5.3.4　实验：重新审视用于汽车保险索赔频率的 Poisson GLM

==== 非单调特征分量的连续编码

我们重新审视第 5.2.4 节中为 MTPL 索赔频率建模所研究的模型 Poisson GLM1，并通过不同的特征预处理考虑其他竞争模型。根据上文例 5.19，我们得出结论：如果采用模型 Poisson GLM1，就应保留模型中的所有变量。

我们计算 Pearson 离散度估计值，其给出$hat(phi)^(upright(P)) = 1.6697 > 1$。这表明该模型并不完全适合我们的数据，因为在 Poisson 模型中，离散参数应等于 1。这种过度离散可能有两个原因：(1) Poisson 假设不适当，例如，观测值的尾部更厚；或 (2) Poisson 假设适当，但回归函数的选择并不完全合适（也可能由于特征信息缺失）。

我们认为，在我们的例子中，观测到的过度离散是原因 (1) 和 (2) 的混合。当然，回归结构可以改进，因为我们的特征预处理并非最优，而且所选的回归函数仅考虑了特征分量之间的乘性交互作用（我们选择了对数连接回归函数，而未在回归函数中添加交互项）。

表 5.4 给出了一个列联表。我们观察到，与拟合模型的预测相比，索赔次数超过 1 次的保单要多得多。因此，χ#super[2];-检验拒绝了该 Poisson 模型，因为所得的 p 值接近 0。

#tab("5.4", [给定索赔次数 ClaimNb 时观测保单数与预测保单数的列联表], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 6, fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔次数 ClaimNb]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[0]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[2]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[3]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[4]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[5]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[观测保单数]],
  table.cell(align: left + horizon)[587’772],
  table.cell(align: left + horizon)[21’198],
  table.cell(align: left + horizon)[1’174],
  table.cell(align: left + horizon)[57],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[1],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[预测保单数]],
  table.cell(align: left + horizon)[587’325],
  table.cell(align: left + horizon)[22’064],
  table.cell(align: left + horizon)[779],
  table.cell(align: left + horizon)[34],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3]
)
]])

在我们的数据中，风险暴露 v#sub[i]; 较短的保单数量相当多，进一步分析表明，这些短风险暴露并未得到恰当建模。我们不再投入更多时间改进风险暴露建模。正如附录所述，这些数据在风险暴露的显示方式以及保单续保的计入方式上似乎存在若干问题。然而，若没有关于数据收集过程的更详细信息，就很难（几乎不可能）清洗数据以获得更好的风险暴露度量。

我们的下一个目标是对连续特征分量采用不同的建模方式，如果其原始形式不符合线性预测器假设。在 Poisson GLM1 中，我们将这类分量划分为类别，然后对所得类别使用虚拟编码，见第 5.2.4 节。或者，我们可以使用不同的函数形式，例如，对 DrivAge 可以采用以下预处理

#eqn("5.34", $ mono(D r i v A g e) med mapsto med beta_l med mono(D r i v A g e) + beta_(l + 1) log \( mono(D r i v A g e) \) + sum_(j = 2)^4 beta_(l + j) \( mono(D r i v A g e) \)^j . $)

这用变量 DrivAge 的 5 个连续函数替换了模型 Poisson GLM1 的 K = 7 个分类年龄组，并将回归参数个数从 K − 1 = 6 减少到 5。我们称该模型为 Poisson GLM2。

除了改进特征分量的建模之外，我们还可以开始添加乘性交互之外的交互作用。例如，第 13 章的图 13.12 可能表明 BonusMalus 与 DrivAge 之间存在交互作用项。新的年轻驾驶员以等级 100 进入奖惩系统，并且需要若干年无事故才能达到最低奖惩等级 50。而对于年长驾驶员，奖惩等级 100 可能表明其索赔经验较差，因为否则他们本应处于最低奖惩等级，另见注 5.15。我们向 Poisson GLM2 添加以下交互作用，并将所得模型称为 Poisson GLM3

#eqn("5.35", $ beta_(l') med mono(B o n u s M a l u s) dot.op mono(D r i v A g e) + beta_(l' + 1) mono(B o n u s M a l u s) dot.op \( mono(D r i v A g e) \)^2 . $)

从表 5.5 可以观察到，这带来了模型的小幅进一步改进。我们指出，这种模型改进也可以从 Pearson 离散度估计降至$hat(phi)^P = 1.6644$中观察到。值得注意的是，在本例中，所有模型选择准则 AIC、样本外泛化损失和交叉验证都得出相同结论。

#tab("5.5", [运行时间、参数个数、AICs、样本内和样本外偏差损失、十折交叉验证损失（单位为 10#super[−2];），以及零模型（截距模型）和不同 Poisson GLM 的样本内平均频率], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折交叉验证]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(frak(D))^(upright(C V))$的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[199’506],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM1]],
  table.cell(align: left + horizon)[16s],
  table.cell(align: left + horizon)[49],
  table.cell(align: left + horizon)[192’818],
  table.cell(align: left + horizon)[24.101],
  table.cell(align: left + horizon)[24.146],
  table.cell(align: left + horizon)[24.121],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM2]],
  table.cell(align: left + horizon)[15s],
  table.cell(align: left + horizon)[48],
  table.cell(align: left + horizon)[192’753],
  table.cell(align: left + horizon)[24.091],
  table.cell(align: left + horizon)[24.113],
  table.cell(align: left + horizon)[24.110],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[192’716],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[24.104],
  table.cell(align: left + horizon)[7.36%]
)
]])

#envblock([清单 5.7 模型泊松 GLM2 的 drop1 分析], [
#align(center)[#image("../figures/fig_ch05_x07.png", width: 100%)]
], listing: true)

建模者现在繁琐的任务是找出所有这些系统性效应，并以适当形式将其纳入模型。这里仍然可行，因为模型相对较小。然而，如果有数百个特征分量，这种人工分析就变得难以处理。其他回归模型，如网络回归模型，应优先考虑，或至少应用于发现系统性效应。但是也应牢记，最终选定的模型应尽可能简单（简约）。

#envblock([注记 5.20], [
#bullist((
[
GLM 的一个优点是这些回归模型能够处理特征分量中的共线性。不过，如果特征分量中的共线性很高，则应仔细检查结果。若两个特征分量之间存在高度共线性，则相应回归参数中可能出现符号相反的大数值，彼此抵消。所得的 GLM 不会很稳健，观测值的轻微变化可能使这些回归参数完全改变。在这种情况下，应剔除两个高度共线特征分量中的一个。如果在函数形式中纳入过多项，如 (5.34) 中那样，也可能出现此问题。
],
[
寻找连续特征分量中回归函数合适函数形式的一种工具是 Cook–Croos-Dabrera \[80\] 的偏残差图。如果要分析 x 的第一个特征分量 x#sub[1];，我们可以使用整个特征向量 x 对数据拟合 GLM。分量 x#sub[1]; 的偏残差由下式定义，参见 Cook–Croos-Dabrera \[80\] 中的公式 (8)，
#dmath($ r_i^(upright(p a r t i a l)) = \( Y_i - mu \( bold(x)_i \) \) g' \( mu \( bold(x)_i \) \) + beta_1 x_(i \, 1) #h(2em) upright("对所有 ") 1 lt.eq i lt.eq n \, $)
其中 g 为所选连接函数，且 g(μ(x#sub[i];)) = 〈β, x#sub[i];〉。这些偏残差消除了特征分量 x#sub[1]; 的效应。偏残差图显示$r_i^(upright(p a r t i a l))$相对于 x#sub[i,1]; 的图形。如果该图呈现线性结构，则将 x#sub[1]; 线性纳入模型是合理的，并且可以从该图识别任何其他函数形式。
]
,))
])

==== 欠采样与过采样

在模型拟合中，运行时间常常是个问题，尤其是当我们想尝试不同模型、不同特征编码等时。欠采样是一种有趣的方法，可应用于不平衡情形（例如我们的索赔频率数据情形）以加快计算，同时仍获得准确的近似。我们在本小节简要描述欠采样。

欠采样基于这样一种思想：我们不需要考虑全部 n = 610#super[′];206 份保险保单来拟合模型，仍能获得准确结果。为此，我们选择所有至少有1次索赔的保险保单；在我们的数据中，这些保单有22’434份，我们称该数据集为$cal(L)_(gt.eq 1)^(*)$。选择这些保单的动机在于，这些保单恰好包含有关导致索赔的驾驶人的信息。这些选出的保单需要由不产生任何索赔的保单加以补充。我们随机选择（欠采样）22’434份无索赔驾驶人的保险保单，称该数据集为$cal(L)_0^(*)$。合并两个集合后，得到包含44’868份保险保单的数据$cal(L)^(*) = cal(L)_0^(*) union cal(L)_(gt.eq 1)^(*)$。从产生索赔的保单角度看，该数据是平衡的，因为$cal(L)^(*)$中恰好一半保单发生索赔，另一半未发生索赔。现在的思路是仅在这个学习数据$cal(L)^(*)$上拟合GLM，并且由于我们只考虑44’868份保险保单，拟合应当很快。

还有一点需要考虑，即在新学习数据$cal(L)^(*)$中，有索赔的保单比例过高（因为我们处理的是低频问题）。这促使我们按如下方式相乘，以相应调整$cal(L)_0^(*)$中的时间风险暴露 v#sub[i];

#dmath($ v_i mapsto v_i^(*) = v_i frac(sum_(j = 1)^n v_j upright(bold(1))_({ N_j = 0 }), sum_(v_j in cal(L)_0^(*)) v_j) . $)

因此，我们扩大$cal(L)^(*)$中无索赔保单的风险暴露；对于我们的数据，该因子为26.17。这样便得到$cal(L)^(*)$上的经验频率7.36%，它与整个学习数据$cal(L)$上的观测频率相同。

#tab("5.6", [运行时间、参数个数、AIC、样本内和样本外偏差损失、十折交叉验证损失（单位为 10#super[−2];），以及零模型（截距模型）和不同泊松GLM的样本内平均频率；最后一行在 Poisson GLM3 模型中使用了欠采样], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折交叉验证]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失$hat(frak(D))^(upright(C V))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[199’506],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM1]],
  table.cell(align: left + horizon)[16 s],
  table.cell(align: left + horizon)[49],
  table.cell(align: left + horizon)[192’818],
  table.cell(align: left + horizon)[24.101],
  table.cell(align: left + horizon)[24.146],
  table.cell(align: left + horizon)[24.121],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM2]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[48],
  table.cell(align: left + horizon)[192’753],
  table.cell(align: left + horizon)[24.091],
  table.cell(align: left + horizon)[24.113],
  table.cell(align: left + horizon)[24.110],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[192’716],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[24.104],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[欠采样]],
  table.cell(align: left + horizon)[1 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[24.098],
  table.cell(align: left + horizon)[24.108],
  table.cell(align: left + horizon)[24.120],
  table.cell(align: left + horizon)[7.36%]
)
]])

我们将泊松 GLM3 模型拟合于这一缩减后（并经风险暴露调整）的学习数据$cal(L)^(*)$，结果列于表 5.6 的最后一行。该模型可在 1 秒内完成拟合，并且依构造满足平衡性质。所得的样本内和样本外损失（在完整数据$cal(L)$和$cal(T)$上评估）与泊松 GLM3 模型非常接近，这验证了仅在上述学习数据$cal(L)^(*)$上拟合的模型给出了良好近似。我们未提供 AIC，因为所用数据与拟合其他模型所用数据并不相同。十折交叉验证损失略大，这似乎是将非分层版本仅应用于 44’868 份保险保单的结果，即较高的交叉验证损失表明我们在更少的数据上拟合模型，这会导致模型拟合的不确定性更高。本示例到此结束。

所述方法称为欠采样，因为我们对无索赔的保险保单进行欠采样，以使两个类别（有索赔的保单和无索赔的保单）规模相等。或者，为实现类别平衡，我们也可以通过复制保单对少数类进行过采样。这具有类似效果，但会增加运行时间。重要的是，如果我们进行欠采样或过采样，就必须相应调整风险暴露。否则，我们会得到一个有偏的模型，该模型不适用于定价；这同样适用于合成少数类过采样技术（SMOTE）及类似技术等方法。

作为欠采样的替代方案，我们还可以对数据拟合所谓的零截断泊松（ZTP）模型，即仅对至少发生一次索赔的保险保单拟合模型，并根据观测值$N_i \| zws_({ N_i gt.eq 1 })$调整分布。这与障碍泊松模型相当相似，我们将在下文例 6.19 中再次讨论。

=== 5.3.5　索赔次数建模中的过度离散

==== 混合泊松分布

在前面的例子中我们已经看到，所考虑的泊松 GLM 不能充分拟合我们的数据，至少在使用所选特征工程时不能充分拟合，因为数据中（相对于所选模型）存在过度离散。这可能促使我们考虑允许过度离散的模型。通常，此类过度离散模型从泊松模型出发构造，因为泊松模型具有如上文所述的许多良好性质。一个自然的扩展是引入混合泊松模型族，其中频率不是用单一参数建模，而是用由底层混合分布所描述的一整族参数来建模。

在对偶均值参数化下，Y = N∕v 的泊松分布表示为

#dmath($ Y med tilde.op med f \( y \; lambda \, v \) = e^(- v lambda) frac(\( v lambda \)^(v y), \( v y \) !) #h(2em) upright("对所有 ") y in bb(N)_0 \/ v \, $)

其中均值参数由$lambda = kappa' \( theta \) = exp { theta }$给出，θ 表示典范参数；这里我们有意对均值采用记号 λ 而不是 μ，其原因将在下文变得清楚。该模型对 N = vY 的前两阶矩满足

#dmath($ bb(E)_lambda [N] = v kappa' \( theta \) = v lambda #h(2em) upright(" 且 ") #h(2em) upright(V a r)_lambda (N) = v kappa^('') \( theta \) = v lambda = bb(E)_lambda [N] \, $)

其中离散参数 φ = 1。混合泊松分布是通过对不同频率参数 λ \> 0 进行混合/积分得到的。我们在$bb(R)_(+)$上选择一个分布 π（严格正支撑），并定义新的分布

#eqn("5.36", $ Y = N \/ v med tilde.op med f_pi \( y \; v \) = integral_(bb(R)_(+)) f \( y \; lambda \, v \) med d pi \( lambda \) = integral_(bb(R)_(+)) e^(- v lambda) frac(\( v lambda \)^(v y), \( v y \) !) med d pi \( lambda \) . $)

如果 π 不集中于单一点，则塔性质立即推出

#eqn("5.37", $ bb(E)_pi [N] < upright(V a r)_pi (N) \, $)

假定矩存在，我们参阅 Wüthrich \[387\] 中的引理 2.18。因此，对不同频率参数进行混合使我们能够获得过度离散。当然，这一概念也可应用于在指数族（EF）中对典范参数 θ 进行混合（而不是对均值参数进行混合）。

这引出了贝叶斯信度模型框架，该框架在精算科学中被广泛使用和研究；我们参见 Bühlmann–Gisler \[58\] 的教材。我们已在例 3.3 的贝叶斯决策规则中遇到过这一思想，该决策规则引出了定义 3.6 中的贝叶斯估计量。

==== 负二项模型

在泊松模型情形下，伽马分布是对 λ 而言特别有吸引力的混合分布，因为它使 (5.36) 具有闭式解，且 f#sub[π= Γ];(y;v) 将是负二项分布。#footnote[伽马分布是泊松分布的共轭先验。因此，在给定观测数据的条件下，后验分布仍将是一个具有后验参数的伽马分布，参见 Wüthrich \[387\] 第 8.1 节。该贝叶斯模型由 Bichsel \[32\] 引入精算文献。] 可以对该混合分布选择不同的参数化，它们会在所得负二项分布中产生不同的尺度变换。我们对均值参数 μ \> 0 和形状参数 vα \> 0 选择如下参数化。这意味着，参见 (5.36)，

#dmath($ f_(upright(N B)) \( y \; mu \, v \, alpha \) & = & integral_(bb(R)_(+)) e^(- v lambda) frac(\( v lambda \)^(v y), \( v y \) !) med frac(\( v alpha \/ mu \)^(v alpha), Gamma \( v alpha \)) lambda^(v alpha - 1) e^(- v alpha lambda \/ mu) d lambda\
 & = & frac(Gamma \( v y + v alpha \), \( v y \) ! Gamma \( v alpha \)) frac(v^(v y) \( v alpha \/ mu \)^(v alpha), \( v + v alpha \/ mu \)^(v y + v alpha))\
 & = & binom(v y + v alpha - 1, v y) (e^theta)^(v y) (1 - e^theta)^(v alpha) \, $)

对典范参数设置$theta = log \( mu \/ \( mu + alpha \) \) < 0$。这就是我们已在 (2.5) 中遇到过的负二项分布。单参数线性 EDF 表示由下式给出：我们设单位离散参数 φ = 1，

#eqn("5.38", $ Y med tilde.op med f_(upright(N B)) \( y \; theta \, v \, alpha \) = exp {frac(y theta + alpha log \( 1 - e^theta \), 1 \/ v) + log binom(v y + v alpha - 1, v y)} \, $)

其中这是关于$bb(N)_0 \/ v$上计数测度的密度。累积量函数和典范连接分别由下式给出：

#dmath($ kappa \( theta \) = - alpha log \( 1 - e^theta \) quad upright(" 且 ") quad theta = h \( mu \) = log (frac(mu, mu + alpha)) med in med bold(Theta) = \( - oo \, 0 \) . $)

注意，α \> 0 被视为干扰参数（此处它是累积量函数的固定组成部分）。索赔次数 N = vY 的前两阶矩由下式给出：

#eqn("5.39", $ v mu & = & bb(E)_theta \[ N \] med = med v alpha frac(e^theta, 1 - e^theta) \, $)

#eqn("5.40", $ upright(V a r)_theta \( N \) & = & bb(E)_theta \[ N \] (1 + frac(e^theta, 1 - e^theta)) = bb(E)_theta \[ N \] (1 + mu / alpha) med > med bb(E)_theta \[ N \] . $)

这表明我们得到大小为 μ∕α 的固定过度离散，且（在此参数化下）它不依赖于风险暴露 v；这正是选择混合分布的原因。这种参数化称为 NB2 参数化。

#envblock([注 5.21], [
#bullist((
[
我们强调，有效域 Θ = (−∞, 0) 是单侧有界的。因此，线性预测器的典范连接通常不可行，因为在 GLM 设定中线性预测器 x↦η(x) 可以双侧无界。相反，我们在下例中对 g(⋅) 使用对数连接，其缺点是会失去平衡性质。
],
[
该负二项 EDF 模型中的单位偏差由下式给出：
#dmath($ \( y \, mu \) med mapsto med frak(d) \( y \, mu \) = 2 [y log (y / mu) - \( y + alpha \) log (frac(y + alpha, mu + alpha))] \, $)
对于 α = 1，我们还可参见表 4.1。我们强调，这是单参数线性 EDF 中的单位偏差，我们仅旨在分别估计典范参数 θ ∈ Θ 和均值参数$mu in cal(M)$，而 α \> 0 被视为给定的干扰参数。这一点很重要，因为单位偏差依赖于饱和模型，而饱和模型一般从一维观测 Y 分别估计一维参数 θ 和 μ。干扰参数不受饱和模型考虑的影响，它被视为累积量函数的固定部分，在此阶段不作估计。其重要推论是，使用偏差残差的模型比较仅对相同的干扰参数有效。
],
[
我们提到，尽管在 (5.38) 中离散参数 φ = 1，我们在 (5.40) 中仍得到过度离散。或者，我们可以对干扰参数 α \> 0 作对偶变换$y mapsto tilde(y) = y \/ alpha$；这给出负二项模型 NB2 的可再生形式，另见注 2.13。这为我们提供了$bb(N)_0 \/ \( v alpha \)$上的密度，令$tilde(phi) = 1 \/ alpha$，
#dmath($ tilde(Y) med tilde.op med f_(upright(N B)) \( tilde(y) \; theta \, v \/ tilde(phi) \) = exp {frac(tilde(y) theta + log \( 1 - e^theta \), 1 \/ \( v alpha \)) + log binom(v alpha tilde(y) + v alpha - 1, v alpha tilde(y))} . $)
累积量函数和典范连接现在分别由下式给出：
#dmath($ kappa \( theta \) = - log \( 1 - e^theta \) quad upright(" 且 ") quad theta = h \( tilde(mu) \) = log (frac(tilde(mu), tilde(mu) + 1)) med in med bold(Theta) = \( - oo \, 0 \) . $)
当 θ ∈ Θ 时，前两阶矩由下式给出：
#dmath($ tilde(mu) & = & bb(E)_theta \[ tilde(Y) \] med = med frac(e^theta, 1 - e^theta) \,\
upright(V a r)_theta \( tilde(Y) \) & = & tilde(phi) / v med kappa^('') \( theta \) med = med frac(1, v alpha) med tilde(mu) (1 + tilde(mu)) . $)
因此，我们得到具有离散参数$tilde(phi) = 1 \/ alpha$和方差函数$V \( tilde(mu) \) = tilde(mu) \( 1 + tilde(mu) \)$的可再生 EDF 表示。此外，$N = v Y = v alpha tilde(Y)$。
],
[
采用 NB1 参数化的负二项模型使用了混合分布。这导致均值为$bb(E)_theta \[ N \] = v mu$、方差为$upright(V a r)_theta \( N \) = bb(E)_theta \[ N \] \( 1 + alpha \)$。在该参数化下，μ 以 Γ(μv∕α) 的形式进入 gamma 密度中的 gamma 函数，这无法给出 EDF 表示。该参数化被 Cameron–Trivedi \[63\] 称为 NB1，因为方差 Var#sub[θ];(N) = vμ + vμα 中的两项都关于 μ 线性。相比之下，在 NB2 参数化中，第二项含有关于 μ 的平方项 vμ#super[2];∕α，见 (5.40)。进一步讨论见 Greene \[171\]。
]
,))
])

===== 冗余参数估计

此前所有陈述均基于 α \> 0 为给定冗余参数的假设。如果 α 也需要估计，那么我们就脱离了 EF。此时，对 EDF 表示 (5.38) 应用迭代估计程序。先从固定的冗余参数 α#super[(0)]; 开始，并用 MLE 拟合负二项 GLM，得到第一组 MLE $hat(bold(beta))^(\( 1 \)) = hat(bold(beta))^(\( 1 \)) \( alpha^(\( 0 \)) \)$。基于该估计，通过针对给定的$hat(bold(beta))^(\( 1 \))$最大化关于 α 的对数似然，将冗余参数更新为 α#super[(0)];↦α#super[(1)];。对该程序进行迭代，便可得到回归参数 β 与冗余参数 α 的联合估计。该算法中的两个 MLE 步骤都会提高联合对数似然。

#envblock([注 5.22（负二项 GLM 在 R 中的实现）], [
负二项模型的实现需要注意一些细节。R 中有两个过程 glm 和 glm.nb 可用于拟合负二项 GLM，后者建立在前者之上。过程 glm 正是通常用于在 EDF 内拟合 GLM 的经典 R 过程\[307\]，它需要设置

#dmath($ mono("family=negative.binomial(theta, link=\"log\")"). $)

该参数化考虑$bb(N)$上的单参数线性 EF（均值为$mu in cal(M)$）

#dmath($ f_(upright(N B)) \( n \; mu \, mono(t h e t a) \) = binom(n + mono(t h e t a) - 1, n) (frac(mu, mu + mono(t h e t a)))^n (1 - frac(mu, mu + mono(t h e t a)))^(mono(t h e t a)) \, $)

其中 theta \> 0 表示冗余参数。现在的棘手之处在于，我们必须引入所有保单 1 ≤ i ≤ n 的不同风险暴露 v#sub[i];。也就是说，对于索赔次数，我们希望有 n#sub[i]; = v#sub[i]; y#sub[i];，见 (5.38)，

#dmath($ f_(upright(N B)) \( y_i \; mu_i \, v_i \, alpha \) & = & binom(v_i y_i + v_i alpha - 1, v_i y_i) (frac(v_i mu_i, v_i mu_i + v_i alpha))^(v_i y_i) (1 - frac(v_i mu_i, v_i mu_i + v_i alpha))^(v_i alpha)\
 & = & binom(v_i y_i + v_i alpha - 1, v_i y_i) [(frac(mu_i, mu_i + alpha))^(y_i) (1 - frac(mu_i, mu_i + alpha))^alpha]^(v_i) . $)

方括号可在 glm 中作为缩放加权回归问题实现，见 Listing 5.8，其中 theta = α。该方法在给定 α 时提供正确的 GLM 参数估计$hat(bold(beta))^(upright(M L E))$，然而输出的 AIC 值不能与泊松情形比较。注意，表 5.5 的泊松情形考虑观测值 N#sub[i];，而 Listing 5.8 使用 Y#sub[i]; = N#sub[i];∕v#sub[i];。因此，我们通过自行实现来计算对数似然和 AIC。

同样的说明也适用于 glm.nb，而且在不同的风险暴露 v#sub[i]; 下，该例程也无法执行冗余参数估计。因此，我们自己实现了迭代估计算法，在给定 α 时交替使用 Listing 5.8 中的 glm，以及使用优化例程 optimize，根据 (5.38) 为给定 β 寻找最优 α。我们已在下面的例 5.23 中应用该迭代，它在 5 次迭代后收敛。
])

#envblock([清单 5.8 模型 NB GLM3 的实现], [
#align(center)[#image("../figures/fig_ch05_x08.png", width: 100%)]
], listing: true)

#envblock([例 5.23（索赔次数的负二项分布）], [
我们重新审视第 5.3.4 节的 MTPL 索赔频率 GLM 示例，但将泊松分布替换为负二项分布。我们从负二项（NB）零模型开始。NB 零模型有两个参数：齐次（总体）频率和冗余参数。齐次总体频率的 MLE 与泊松零模型中的相同，冗余参数的 MLE 给出$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$。该值显著小于无穷大，表明存在过度离散。结果列于表 5.7 的第三行。我们观察到 NB 零模型的 AIC 小于泊松零模型，这表明应允许过度离散。

我们现在关注 NB GLM。特征预处理与模型 Poisson GLM3 中完全相同，并且我们为 g 选择对数连接。我们称此模型为 NB GLM3。上述迭代估计过程给出冗余参数估计值$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$。它大于 NB 零模型中的值，因为回归结构解释了部分过度离散；然而，它仍显著小于无穷大，这证明纳入该过度离散参数是合理的。

表 5.7 的最后一行给出了模型 NB GLM3 的结果。根据 AIC，我们得出结论：我们更倾向于负二项 GLM 而非泊松 GLM，因为 AIC 从 192’716 降至 192’113。样本内和样本外偏差损失只能在相同模型之间比较，即具有相同累积量函数的模型。这也适用于具有累积量函数$kappa \( theta \) = - alpha log \( 1 - e^theta \)$的负二项模型。因此，为比较 NB 零模型和模型 NB GLM3，我们需要选择相同的冗余参数 α。为此，我们在表 5.7 中加入了第二个 NB 零模型。第二个 NB 零模型不再使用 MLE $hat(alpha)_(upright(n u l l))^(upright(M L E))$，因此相应的 AIC 仅包含一个估计参数。

#tab("5.7", [运行时间、参数个数、AIC、样本内和样本外偏差损失（单位为 10#super[−2];），以及零模型（泊松和负二项）与泊松和负二项 GLM 的样本内平均频率。最优模型以粗体突出显示], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[199’506],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[192’716],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 零模型$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[198’466],
  table.cell(align: left + horizon)[20.357],
  table.cell(align: left + horizon)[20.489],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 零模型$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[198’564],
  table.cell(align: left + horizon)[21.796],
  table.cell(align: left + horizon)[21.948],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB GLM3 $hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[85s],
  table.cell(align: left + horizon)[51],
  table.cell(align: left + horizon)[192’113],
  table.cell(align: left + horizon)[20.722],
  table.cell(align: left + horizon)[20.674],
  table.cell(align: left + horizon)[7.38%]
)
]])

#fig("5.7", [泊松对数预测变量与负二项对数预测变量], [#image("../figures/fig_ch05_5_7.png", width: 76%)])

#tab("5.8", [样本外偏差损失：预测占优。最优模型以粗体突出显示], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项偏差]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项偏差]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[模型]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[20.489],
  table.cell(align: left + horizon)[21.948],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[19.266],
  table.cell(align: left + horizon)[20.678],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项 GLM3 $hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[24.100],
  table.cell(align: left + horizon)[19.262],
  table.cell(align: left + horizon)[20.674]
)
]])

如上所述，偏差损失只能在完全相同的累积量函数（包括相同的干扰参数）下进行比较。若希望进行更稳健的模型选择，可以考虑根据定义4.20 的预测支配。此处不作过高要求，这里仅针对所考虑的三种累积量函数——泊松、参数为$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$的负二项以及参数为$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$的负二项——考虑预测支配。不同列给出了样本外偏差损失，见表5.8。根据这一预测支配分析，我们也更偏好模型 NB GLM3，但模型 Poisson GLM3 与之相当接近。

图5.7 比较了模型 Poisson GLM3 和 NB GLM3 的对数预测变量$log \( hat(mu)_i \)$，1 ≤ i ≤ n。这些预测变量高度相似，仅高频保单被负二项模型评价得与泊松模型略有不同。

表5.9 给出了预测索赔次数与观察索赔次数的对比。我们观察到，模型 NB GLM3 对索赔次数不超过2次的保单数量的预测更准确，但高估了索赔次数超过2次的保单数量。这也可能与模型 NB GLM3 中估计的样本内频率存在正偏差有关，见表5.7。也就是说，由于未使用典范连接，模型不具有平衡性质。

#tab("5.9", [给定索赔次数 ClaimNb 下观察保单数与预测保单数的列联表], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 6, fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔次数 ClaimNb]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[0]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[2]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[3]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[4]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[5]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[观测到的保单数量]],
  table.cell(align: left + horizon)[587’772],
  table.cell(align: left + horizon)[21’198],
  table.cell(align: left + horizon)[1’174],
  table.cell(align: left + horizon)[57],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[1],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松预测的保单数量]],
  table.cell(align: left + horizon)[587’325],
  table.cell(align: left + horizon)[22’064],
  table.cell(align: left + horizon)[779],
  table.cell(align: left + horizon)[34],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 预测的保单数量]],
  table.cell(align: left + horizon)[587’902],
  table.cell(align: left + horizon)[20’982],
  table.cell(align: left + horizon)[1’200],
  table.cell(align: left + horizon)[100],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[4]
)
]])

代码清单 5.9：模型 NB GLM3 的 drop1 分析

#align(center)[#image("../figures/fig_ch05_x09.png", width: 100%)]

我们通过给出代码清单 5.9 中的 drop1 分析来结束本示例。由该分析我们得出结论：特征分量 Area 应被剔除。当然，这证实了 Density 与 Area 之间存在高度共线性，意味着模型中不需要同时保留这两个变量。我们指出，代码清单 5.9 中的 AIC 值并不采用我们的标度，正如备注 5.22 所述。$square.filled.medium$
])

=== 5.3.6　零膨胀泊松模型

在许多应用中，泊松分布并不能完全拟合索赔次数数据，因为与泊松假设相比，零索赔保单，即 Y = 0 的保单，过多。这一问题在近期的精算文献中已受到一定关注，例如参见 Boucher 等 \[43–45\]、Frees 等\[137\]、Calderín-Ojeda 等\[62\] 和 Lee \[239\]。该问题的一个明显解决方案是相较于泊松模型“人为地”提高零索赔的概率，这正是 Lambert \[232\] 提出的方案。若 Y 的概率权重由下式给出（令 v = 1），则 Y 服从零膨胀泊松（ZIP）分布

#dmath($ f_(upright(Z I P)) \( y \; theta \, pi_0 \) = cases(delim: "{", pi_0 + \( 1 - pi_0 \) e^(- mu) & upright("对所有 ") y = 0 \,, \( 1 - pi_0 \) e^(- mu) frac(mu^y, y !) & upright("对所有 ") y in bb(N) \,) $)

其中 π#sub[0]; ∈ (0, 1)，μ = e#super[θ]; \> 0；泊松概率权重参见 (2.4)。当 π#sub[0]; \> 0 时，与原始泊松分布相比，零索赔 Y = 0 的权重被增大（膨胀）。

#envblock([备注 5.24], [
#bullist((
[
ZIP 分布具有不同的解释。它可以解释为一个分层模型，其中有一个潜变量 Z：它以概率 π#sub[0]; 表示存在一个超额零，并以概率 1 − π#sub[0]; 表示服从普通泊松分布，即对于$y in bb(N)_0$
#eqn("5.41", $ bb(P)_theta \[ Y = y divides Z = z \] = cases(delim: "{", upright(bold(1))_({ y = 0 }) & upright("对所有 ") z = 0 \,, e^(- mu) frac(mu^y, y !) & upright("对所有 ") z = 1 \,) $)
其中$bb(P) \[ Z = 0 \] = 1 - bb(P) \[ Z = 1 \] = pi_0$。
后者表明，我们也可以将其理解为两个分布的混合，即泊松分布与位于 y = 0 处的单点测度的混合，混合概率为 π#sub[0];。混合分布将在下文第 6.3.1 节讨论。在这个意义上，我们还可以将该模型解释为混合泊松模型，其混合分布 π(λ) 是一个取值为 0 和 μ 的伯努利分布，相应的概率分别为 π#sub[0]; 和 1 − π#sub[0];，参见 (5.36)，而前一个取值 λ = 0 会导致退化的泊松模型。
],
[
我们已经介绍了 ZIP 模型，但这种方法既不仅限于泊松模型，也不仅限于零值。例如，我们还可以考虑膨胀负二项模型，其中零和一均以概率 π#sub[0];、π#sub[1]; \> 0 被膨胀，且 π#sub[0]; + π#sub[1]; \< 1。
],
[
障碍模型是建模过多零值的一种替代方法。障碍模型由 Cragg \[83\] 提出，它们也允许零值过少。障碍（泊松）模型将一个下截断（泊松）计数分布与位于零处的点质量混合。
#eqn("5.42", $ f_(upright("hurdle Poisson")) \( y \; theta \, pi_0 \) = cases(delim: "{", pi_0 & upright("对所有 ") y = 0 \,, \( 1 - pi_0 \) frac(e^(- mu) frac(mu^y, y !), 1 - e^(- mu)) & upright("对所有 ") y in bb(N) \,) $)
对于 π#sub[0]; ∈ (0, 1) 且 μ \> 0。对于 π#sub[0]; \> e#super[−μ];，零索赔的权重增加；对于 π#sub[0]; \< e#super[−μ];，其权重降低。该分布称为障碍分布，因为必须先越过零处的障碍，才能进入泊松模型。下截断分布将在下文第6.4节研究，混合分布将在第6.3.1节讨论。一般而言，拟合下截断分布具有挑战性，因为密度和分布函数都应具有易处理的形式，以便对截断分布进行 MLE。期望最大化(EM)算法是在截断条件下进行模型拟合的有用工具。我们将在下文例6.19中再次讨论障碍泊松模型，并且它与注6.20中讨论的零截断泊松(ZTP)模型也密切相关。
]
,))
])

ZIP 随机变量 Y ∼ f#sub[ZIP];(⋅;θ, π#sub[0];) 的前两阶矩为

#dmath($ bb(E)_(theta \, pi_0) \[ Y \] & = & \( 1 - pi_0 \) mu \,\
upright(V a r)_(theta \, pi_0) \( Y \) & = & \( 1 - pi_0 \) mu + \( pi_0 - pi_0^2 \) mu^2 med = med bb(E)_(theta \, pi_0) \[ Y \] (1 + pi_0 mu) \, $)

借助上文的潜变量 Z 解释，这些计算很容易得到。因此，我们得到一个过度离散模型，其过度离散度为 π#sub[0]; μ（后者也可由以下事实得到：我们考虑的是混合泊松分布，其伯努利混合分布在 0 处的权重为 π#sub[0];，在 μ \> 0 处的权重为 1 − π#sub[0];，见(5.37)）。

遗憾的是，该模型中的 MLE 不能得到显式解。得分方程为

#dmath($ nabla_(\( pi_0 \, mu \)) ell_(bold(Y)) \( pi_0 \, mu \) & = nabla_(\( pi_0 \, mu \)) sum_(i = 1)^n log (pi_0 + \( 1 - pi_0 \) e^(- mu)) upright(bold(1))_({ Y_i = 0 })\
 & quad + nabla_(\( pi_0 \, mu \)) sum_(i = 1)^n log (\( 1 - pi_0 \) e^(- mu) frac(mu^y, y !)) upright(bold(1))_({ Y_i > 0 }) = 0 . $)

R 软件包 pscl \[401\] 有一个名为 zeroinfl 的函数，它使用通用优化器 optim 来寻找 ZIP 模型中的 MLE。或者，我们也可以探索下文第6.3节介绍的用于混合分布的 EM 算法。

在保险应用中，如果不同保险单 i 具有不同的风险暴露 v#sub[i]; \> 0，ZIP 的应用可能会出现问题。在采用典范连接的泊松 GLM 情形中，我们通常将不同的风险暴露纳入偏移项，见(5.27)。然而，是否以及如何将不同的风险暴露纳入零膨胀概率 π#sub[0]; 尚不明确。自然可以认为较短的风险暴露应提高 π#sub[0];，但这种提高的显式函数形式仍有争议；Lee \[239\] 的第5节讨论了一些选项。在接下来的应用中，我们简单地选择与风险暴露无关的 π#sub[0];，但这当然不是最佳的建模选择。

#envblock([代码清单 5.10 模型 ZIP GLM3 的实现], [
#align(center)[#image("../figures/fig_ch05_x10.png", width: 100%)]
], listing: true)

#tab("5.10", [运行时间、参数个数、AIC、样本内和样本外偏差损失（单位为 10#super[−2];），以及零模型（Poisson、负二项和 ZIP）与 Poisson、负二项和 ZIP GLM 的样本内平均频率。最优模型以粗体突出显示], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数个数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[199’506],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[192’716],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 零模型$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[198’466],
  table.cell(align: left + horizon)[20.357],
  table.cell(align: left + horizon)[20.489],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 零模型$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[198’564],
  table.cell(align: left + horizon)[21.796],
  table.cell(align: left + horizon)[21.948],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB GLM3 $hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[85 s],
  table.cell(align: left + horizon)[51],
  table.cell(align: left + horizon)[192’113],
  table.cell(align: left + horizon)[20.722],
  table.cell(align: left + horizon)[20.674],
  table.cell(align: left + horizon)[7.38%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP 零模型]],
  table.cell(align: left + horizon)[20 s],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[198’638],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[7.43%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP GLM3（零模型 π#sub[0];）]],
  table.cell(align: left + horizon)[270 s],
  table.cell(align: left + horizon)[51],
  table.cell(align: left + horizon)[192’393],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[7.37%]
)
]])

#envblock([例 5.25（索赔次数的 ZIP 模型）], [
我们重新审视第 5.3.4 节的 MTPL 索赔频率示例，但这次拟合 ZIP 模型。对于泊松部分，我们使用与模型泊松 GLM3 完全相同的 GLM 回归函数，特别是对于保险单的不同风险暴露 v#sub[i];，我们使用偏移项$o_i = log v_i$，见代码清单 5.10 第 6 行。该偏移项仅作用于 ZIP GLM 的泊松部分。零膨胀概率 π#sub[0]; 采用逻辑斯谛伯努利模型建模，见第 2.1.2 节。出于计算原因，对于建模零膨胀 π#sub[0]; 的伯努利部分，我们选择零模型。这在代码清单 5.10 第 5 行的“1”中表明。如果我们还想为零膨胀概率 π#sub[0]; 考虑回归模型，尤其如果希望纳入风险暴露的偏移项，就应将该 1 展开。我们可以将该项设为 offset(f)，其中 f 是风险暴露的适当变换。此外，成功的校准需要合理的初始值，否则 zeroinfl 将找不到 MLEs。我们以模型泊松 GLM3 的参数启动算法，见代码清单 5.10 第 7 行。结果列于表 5.10。

首先，我们看到，在该实现中运行时间并不完全具有竞争力，即使我们为零膨胀概率 π#sub[0]; 选择零模型，即确定 π#sub[0]; 仅涉及一个截距参数。其次，在该模型中我们无法计算偏差损失，因为饱和模型对每个观测有两个参数。第三，尽管泊松部分和伯努利部分均采用典范连接，该模型仍不满足平衡性质；然而，在将这两个模型部分组合后，该性质会丧失。

最令人感兴趣的是 AIC 值。我们观察到 ZIP GLM 改进了泊松 GLM，但其 AIC 值大于负二项 GLM。由此我们得出结论：在本案例中更倾向于负二项模型。

#tab("5.11", [样本外偏差损失：预测优势。最优模型以粗体突出显示], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项偏差]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项偏差]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[模型]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_(upright(n u l l))^(upright(M L E)) = 1.059$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[20.489],
  table.cell(align: left + horizon)[21.948],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[19.266],
  table.cell(align: left + horizon)[20.678],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项 GLM3 $hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[24.100],
  table.cell(align: left + horizon)[19.262],
  table.cell(align: left + horizon)[20.674],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP 零模型]],
  table.cell(align: left + horizon)[25.446],
  table.cell(align: left + horizon)[20.490],
  table.cell(align: left + horizon)[21.949],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP GLM3]],
  table.cell(align: left + horizon)[24.103],
  table.cell(align: left + horizon)[19.267],
  table.cell(align: left + horizon)[20.679]
)
]])

按照定义4.20考虑预测占优性，但仅限于例5.23中研究的三个偏差损失，我们得到表5.11。该表也更倾向于负二项 GLM。然而，如果我们考虑观测保单数量与预测索赔次数的表，见表5.12，我们更倾向于 ZIP GLM，因为它的 χ#super[2]; 值最低，即在样本内最能反映我们的观测结果。

#tab("5.12", [给定索赔次数 ClaimNb 下观测保单数量与预测保单数量的列联表], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 6, fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔次数 ClaimNb]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[0]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[2]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[3]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[4]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[5]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[观测到的保单数]],
  table.cell(align: left + horizon)[587’772],
  table.cell(align: left + horizon)[21’198],
  table.cell(align: left + horizon)[1’174],
  table.cell(align: left + horizon)[57],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[1],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松预测的保单数]],
  table.cell(align: left + horizon)[587’325],
  table.cell(align: left + horizon)[22’064],
  table.cell(align: left + horizon)[779],
  table.cell(align: left + horizon)[34],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB 预测的保单数]],
  table.cell(align: left + horizon)[587’902],
  table.cell(align: left + horizon)[20’982],
  table.cell(align: left + horizon)[1’200],
  table.cell(align: left + horizon)[100],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[4],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP 预测的保单数]],
  table.cell(align: left + horizon)[587’829],
  table.cell(align: left + horizon)[21’094],
  table.cell(align: left + horizon)[1’191],
  table.cell(align: left + horizon)[79],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[4]
)
]])

#fig("5.8", [NB 和 ZIP GLM 的线性预测变量与泊松 GLM 的线性预测变量的比较], [#image("../figures/fig_ch05_5_8.png", width: 76%)])

图 5.8 在对数尺度上比较了所得的预测变量。从该图我们得出结论：在我们的示例中，ZIP GLM 的预测变量比 NB GLM 的预测变量更接近泊松模型的预测变量。下一步，可以通过纳入风险暴露和更多特征信息来改进零膨胀概率 π#sub[0]; 的建模。这将带来模型的进一步改进。这里我们暂不这样做，并结束本示例；在下文例 6.19 中，我们将研究 hurdle 泊松模型。$square.filled.medium$
])

=== 5.3.7　实验：索赔额的 Gamma GLM

作为第二个示例，我们考虑 GLM 中的索赔额建模。对于本例，我们不使用法国 MTPL 索赔数据，因为图 13.15 中的经验密度图表明 GLM 将无法拟合该数据。法国 MTPL 数据似乎有三个明显不同的峰，这表明应使用混合分布。此外，双对数图表明尾部呈正则变化，而原始观测尺度上的 EDF 无法捕捉这种尾部；我们将在下文例 6.14 中研究该数据。这里，我们使用瑞典摩托车数据，该数据曾在 Ohlsson–Johansson \[290\] 的教材中使用，并在第 13.2 节中描述。从图 5.9 我们看到，经验密度只有一个峰，且双对数图支持轻尾，即 Gamma 模型可能是该数据的合适选择。因此，我们选择带有对数连接 g 的 Gamma GLM。如上所述，对数连接并非 Gamma EDF 分布的典范连接，但它确保相对于线性预测变量 η#sub[i]; = 〈β, x#sub[i];〉 具有正确的符号。在 Gamma 模型中使用对数连接将意味着平衡性质无法得到满足。

#fig("5.9", [（左）经验密度、（中）经验分布和（右）第 13.2 节所示瑞典摩托车数据的索赔额的双对数图], [#image("../figures/fig_ch05_5_9.png", width: 100%)])

==== 特征工程

我们有 4 个连续特征分量 OwnerAge、RiskClass、VehAge 和 BonusClass，一个二元特征分量 Gender 和一个分类分量 Area，见清单 13.4。我们决定采用最小化的特征工程；描述性图可参见图 13.19（右）和图 13.20（右）。我们以对数线性方式直接使用连续变量，为 OwnerAge 和 VehAge 添加二次项，合并 RiskClass 6 和 7，并在 20 处对 VehAge 进行删失。Area 是分类变量，但我们可以将 Zone 的各水平解释为有序分类，将其映射为整数便允许我们以连续方式使用它们；图 13.19（中间行，右）表明这是一个合理的选择。此外，由于样本量小且行为相似，我们合并 Zone 5、6 和 7。

==== Gamma 广义线性模型

瑞典摩托车索赔额数据带来了一个特殊困难：我们没有个体索赔观测 Z#sub[i,j];，而只知道每张保险保单上的总索赔额$S_i = sum_(j = 1)^(N_i) Z_(i \, j)$和索赔次数 N#sub[i];；图 5.9 显示了 N#sub[i]; \> 0 的保险保单 i 的平均索赔额 S#sub[i];∕N#sub[i];。一般来说，这在统计建模中是一个问题，但在 gamma 模型中，这个问题可以得到处理，因为 gamma 分布在独立同分布的 gamma 索赔额 Z#sub[i,j]; 的聚合下是封闭的。在本节接下来的所有内容中，我们只研究 N#sub[i]; \> 0 的保险保单，并相应地用 i 标记这些保险保单。

假设 Z#sub[i,j]; 独立同分布且服从形状参数为 α#sub[i];、尺度参数为 c#sub[i]; 的 gamma 分布，参见 (2.6)。Z#sub[i,j]; 的均值、方差和矩母函数由下式给出

#eqn("5.43", $ bb(E) \[ Z_(i \, j) \] = alpha_i / c_i \, #h(2em) upright(V a r) \( Z_(i \, j) \) = alpha_i / c_i^2 #h(2em) upright(" 且 ") #h(2em) M_(Z_(i \, j)) \( r \) = (frac(c_i, c_i - r))^(alpha_i) \, $)

其中矩母函数要求 r \< c#sub[i]; 以保证有限。假设索赔次数 N#sub[i]; 是已知正整数$n_i in bb(N)$，由矩母函数可知，$S_i = sum_(j = 1)^(N_i) Z_(i \, j)$仍服从 gamma 分布，其形状参数为 n#sub[i]; α#sub[i];，尺度参数为 c#sub[i];。我们将记号从 N#sub[i]; 改为 n#sub[i];，以强调索赔次数被视为已知常数（此处也是为了避免使用条件概率的记号）。最后，我们缩放 Y#sub[i]; = S#sub[i];∕(n#sub[i]; α#sub[i];) ∼ Γ(n#sub[i]; α#sub[i];, n#sub[i]; α#sub[i]; c#sub[i];)。该随机变量 Y#sub[i]; 具有单参数 EDF gamma 分布，权重为 v#sub[i]; = n#sub[i];，离散参数为 φ#sub[i]; = 1∕α#sub[i];，累积量函数为$kappa \( theta_i \) = - log \( - theta_i \)$，其中 θ#sub[i]; ∈ Θ = (−∞, 0)，

#eqn("5.44", $ Y_i med tilde.op med f \( y \; theta_i \, v_i \/ phi_i \) & = & exp {frac(y theta_i - kappa \( theta_i \), phi_i \/ v_i) + a \( y \; v_i \/ phi_i \)}\
 & = & frac(\( - theta_i alpha_i v_i \)^(v_i alpha_i), Gamma \( v_i alpha_i \)) y^(v_i alpha_i - 1) exp {- \( - theta_i alpha_i v_i \) y} \, $)

且典范参数为 θ#sub[i]; = −c#sub[i];。在我们的 GLM 分析中，我们将形状参数 α#sub[i]; ≡ α \> 0 视为不依赖于具体保单 i 的冗余参数，即令离散参数 φ = 1∕α 为常数，而只有尺度参数 c#sub[i]; 通过 θ#sub[i]; = −c#sub[i]; 随保单变化。

随机变量 Y#sub[i]; = S#sub[i];∕(n#sub[i]; α) ∼ Γ(n#sub[i]; α, n#sub[i]; αc#sub[i];) 给出了 gamma EDF 的再生形式，参见注 2.13。在应用中，这种形式并非直接有用，因为在形状参数 α 未知时，我们无法计算观测 Y#sub[i]; = S#sub[i];∕(n#sub[i]; α)。因此，我们在这里采用不同的模型参数化。我们转而考虑

#eqn("5.45", $ Y_i = S_i \/ n_i tilde.op Gamma \( n_i alpha \, n_i c_i \) . $)

这个（新的）随机变量具有相同的 gamma EDF (5.44)，我们只需将典范参数重新解释为 θ#sub[i]; = −c#sub[i];∕α。然后，我们为 g 选择对数连接，这意味着

#dmath($ mu_i = bb(E)_(theta_i) \[ Y_i \] = kappa' \( theta_i \) = - 1 / theta_i = exp { eta_i } = exp chevron.l bold(beta) \, bold(x)_i chevron.r \, $)

如果$bold(x)_i in cal(X) subset bb(R)^(q + 1)$描述了保单 i 的预处理特征。gamma GLM 现在已完全指定，并可拟合数据；由例 5.5 可知，我们面对的是一个凹最大化问题。我们称该模型为 Gamma GLM1（采用上述特征预处理）。注意，（常数）离散参数 φ 在得分方程中相消，因此，我们不需要显式指定冗余参数 α 来估计回归参数$bold(beta) in bb(R)^(q + 1)$。

==== 最大似然估计与模型选择

由于在这个瑞典摩托车示例中我们只有很少的索赔数据（仅有 m = 656 份保险单发生索赔），因此我们不使用学习样本和测试样本进行泛化分析。在这种情况下，我们需要使用全部数据进行模型拟合，并通过 AIC 和十折交叉验证分析模型性能。

伽马 GLM 中的样本内偏差损失由下式给出：

#eqn("5.46", $ frak(D) \( cal(L) \, hat(mu) \( dot.op \) \) = 2 / m sum_(i = 1)^m n_i / phi (frac(Y_i - hat(mu) \( bold(x)_i \), hat(mu) \( bold(x)_i \)) - log (frac(Y_i, hat(mu) \( bold(x)_i \)))) \, $)

其中 i 遍历具有正索赔额 Y#sub[i]; = S#sub[i];∕n#sub[i]; \> 0 的保单 i = 1, …, m，而$hat(mu) \( bold(x)_i \) = exp chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r$是 MLE 估计的回归函数。与泊松情形 (5.29) 类似，McCullagh–Nelder \[265\] 推导了伽马单位偏差在其众数附近的如下性质，参见 McCullagh–Nelder \[265\] 的第 7.2 节和图 7.2，

#eqn("5.47", $ frak(d) (Y_i \, mu_i) med approx med 9 Y_i^(2 \/ 3) (Y_i^(- 1 \/ 3) - mu_i^(- 1 \/ 3))^2 \, $)

这里利用了尺度参数为$mu_i^(- 1 \/ 3)$时对数似然在其众数附近对称这一事实，参见图 5.5（中图）。这表明，与平方损失函数相比，伽马偏差在 Y#sub[i]; 附近的缩放方式不同。由此我们得到偏差残差的一个近似（对于 v∕φ = 1）

#eqn("5.48", $ r_i^D = "sign" \( Y_i - mu_i \) sqrt(frak(d) \( Y_i \, mu_i \)) approx 3 ((Y_i / mu_i)^(1 \/ 3) - 1) = 3 frac(Y_i^(1 \/ 3) - mu_i^(1 \/ 3), mu_i^(1 \/ 3)) . $)

这就是 Wilson–Hilferty \[383\] 推导出的立方根变换。这表明，如果$Y_i^(1 \/ 3)$的经验分布看起来大致为高斯分布，我们就可以使用伽马分布。图 5.10 左侧给出了 Y#sub[i]; 的经验密度，右侧给出了$Y_i^(1 \/ 3)$的经验密度。后者看起来大致为高斯分布（接近 4 的第二个众数除外），这支持使用伽马模型。

#fig("5.10", [（左图）Y#sub[i]; 的经验密度与（右图）$Y_i^(1 \/ 3)$的经验密度], [#image("../figures/fig_ch05_5_10.png", width: 100%)])

#envblock([代码清单 5.11 使用 R 命令 glm 得到的模型 Gamma GLM1 的结果], [
#align(center)[#image("../figures/fig_ch05_x11.png", width: 86%)]
], listing: true)

代码清单 5.11 给出了拟合模型 Gamma GLM1 的汇总统计量；注意，我们通过缩放将索赔次数 n#sub[i]; 纳入权重。我们有 q + 1 = 9 个回归参数，从这些汇总统计量可以观察到并非所有变量都应保留在模型中。如果我们在每一步使用 drop1 进行向后剔除，参见第 5.3.3 节，我们首先剔除 BonusClass，然后剔除 Gender，从而得到一个具有 7 个参数的简化模型。我们将这个简化模型称为 Gamma GLM2。

#tab("5.13", [零模型（伽马截距模型）和伽马 GLM 的运行时间、参数个数、AIC、Pearson 离散度估计、样本内损失、十折交叉验证损失以及样本内平均索赔额], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散度]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折交叉验证]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均值]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[估计$hat(phi)^(upright(P))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失$hat(frak(D))^(upright(C V))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma 零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1 + 1],
  table.cell(align: left + horizon)[14’416],
  table.cell(align: left + horizon)[2.057],
  table.cell(align: left + horizon)[2.085],
  table.cell(align: left + horizon)[2.091],
  table.cell(align: left + horizon)[24’641],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM1]],
  table.cell(align: left + horizon)[1s],
  table.cell(align: left + horizon)[9 + 1],
  table.cell(align: left + horizon)[14’277],
  table.cell(align: left + horizon)[1.537],
  table.cell(align: left + horizon)[1.717],
  table.cell(align: left + horizon)[1.752],
  table.cell(align: left + horizon)[25’105],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM2]],
  table.cell(align: left + horizon)[1s],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[14’274],
  table.cell(align: left + horizon)[1.544],
  table.cell(align: left + horizon)[1.719],
  table.cell(align: left + horizon)[1.747],
  table.cell(align: left + horizon)[25’130]
)
]])

模型 Gamma GLM1 与 Gamma GLM2 的结果见表 5.13。我们给出了 AIC 值、Pearson 离散度估计、全部可用数据上的样本内偏差损失、相应的十倍交叉验证损失以及平均索赔额。

首先，我们观察到这些 GLM 不满足平衡性质。这一点可由以下事实推出：我们未使用典范连接，以避免处理单侧有界有效域 Θ = (−∞, 0) 时出现的任何困难。在定价中，截距参数$hat(beta)_0^(upright(M L E))$应进行平移以消除这一偏差，即对于模型 Gamma GLM2，在对数连接下我们需要将该参数平移$- log \( 25' 130 \/ 24' 641 \)$。

其次，样本内损失和十倍交叉验证损失不能与 AIC 直接比较。请注意，为了计算这两个统计量，我们需要知道离散参数 φ。对于样本内损失和交叉验证损失，我们设定了 φ = 1，因此所有这些数值都可以直接比较。对于 AIC，我们用 MLE 估计了离散参数 φ。这就是表 5.13 中参数个数增加 + 1 的原因。此外，所得的 AIC 值不同于由 R 命令 glm 得到的结果，例如见代码清单 5.11。代码清单 5.11 中的 AIC 值由于包含权重而未能恰当地考虑所有项，这与注记 5.22 类似；它使用了偏差离散度估计$hat(phi)^(upright(D))$，即不是 MLE，并且（仍然）将参数个数增加 1，因为离散参数是估计得到的。由于这些原因，我们实现了自己的代码来计算 AIC。AIC 与十倍交叉验证损失均表明，我们应优先选择模型 Gamma GLM2。

代码清单 5.11 中的离散度估计对应于 Pearson 估计

#eqn("5.49", $ hat(phi)^(upright(P)) = frac(1, m - \( q + 1 \)) sum_(i = 1)^m n_i frac(\( Y_i - hat(mu)_i \)^2, hat(mu)_i^2) . $)

我们观察到，离散度估计约为 1.5，由此得到形状参数 α = 1∕φ 的估计为 2∕3。形状参数小于 1 意味着 Gamma 分布密度严格递减，见图 2.1。这通常是模型未能充分拟合数据的一个迹象；如果我们用该模型进行模拟，与真实数据相比，可能会得到过多接近零的观测值。形状参数小于 1 可能源于数据中的异质性高于所选 Gamma GLM 所允许的程度，或源于无法由当前 Gamma 密度结构解释的大额索赔。因此，这里有一些迹象表明，数据的尾部比我们所选模型所暗示的更重。另一方面，可能还需要用回归模型对形状参数建模；这可以通过 Gamma 模型的向量值参数 EF 表示来实现，见第 2.1.3 节。鉴于图 5.10（rhs），也可能是因为特征信息不足以描述 4 中的第二个众数，因此我们可能需要更多的解释性信息来降低离散度。

#fig("5.11", [（lhs）拟合模型 Gamma GLM2 的 Tukey–Anscombe 图，以及（rhs）拟合模型 Gamma GLM2 的 QQ 图], [#image("../figures/fig_ch05_5_11.png", width: 100%)])

在图5.11中，我们给出了Tukey–Anscombe图和QQ图。注意，n#sub[i]; = 1 的观测服从形状参数为 α、尺度参数为 c#sub[i]; = α∕μ#sub[i]; = −αθ#sub[i]; 的伽马分布。因此，如果我们对 Y#sub[i];∕μ#sub[i]; 进行缩放，就得到独立同分布的伽马随机变量，其形状参数和尺度参数均等于 α。这进而使我们能够对 n#sub[i]; = 1，在QQ图中将$Y_i \/ hat(mu)_i$的经验分布与 Γ(α, α) 对照绘图，其中我们用Pearson离散度估计来估计 1∕α。Tukey–Anscombe图看起来合理，但QQ图表明伽马模型并不能完全拟合数据。从这个图中，我们无法判断是伽马分布导致了问题，还是回归结构中缺失了某项。我们只能看到数据过度离散，导致观测的尾部比理论伽马模型所能解释的更重，并由过多的小观测进行补偿（这由过度离散引起，即形状参数小于1）。在网络章节中，我们将改进回归函数，同时保留伽马假设，以理解是建模的哪一部分造成了困难。

#envblock([注 5.26], [
在表5.13中计算AIC时，我们使用了离散参数 φ 的MLE。这通过求解伽马情形下的得分方程(5.11)得到。其计算方式为：令 α = 1∕φ，转而计算 α 的MLE，

#dmath($ frac(partial, partial alpha) ell_(bold(Y)) \( bold(beta) \, alpha \) = sum_(i = 1)^n v_i #scale(x: 180%, y: 180%)[\[] Y_i h \( mu \( bold(x)_i \) \) - kappa (h \( mu \( bold(x)_i \) \)) + log Y_i + log \( alpha v_i \) + 1 - Psi \( alpha v_i \) #scale(x: 180%, y: 180%)[\]] = 0 \, $)

其中 Ψ(α) = Γ#super[′];(α)∕ Γ(α) 为双伽马函数。我们计算关于 α 的二阶导数，另见(2.30)，

#dmath($ frac(partial^2, partial alpha^2) ell_(bold(Y)) \( bold(beta) \, alpha \) = sum_(i = 1)^n v_i [1 / alpha - v_i Psi' \( alpha v_i \)] = sum_(i = 1)^n v_i^2 [frac(1, alpha v_i) - Psi' \( alpha v_i \)] < 0 #h(2em) upright("对所有 ") alpha > 0 \, $)

其负性由 Alzner \[9\] 中的定理1得出。事实上，函数$log alpha - Psi \( alpha \)$在 α \> 0 时是严格完全单调的。这说明对数似然 ℓ#sub[Y];(β, α) 在 α \> 0 上是凹函数，并且得分方程的解唯一，分别给出 α 和 φ 的MLE。
])

=== 5.3.8　实验：索赔额的逆高斯GLM

在本节中，我们给出逆高斯GLM，作为上一节所研究伽马GLM的竞争模型。

==== 无限可分性

在上述伽马模型中，我们使用了如下事实：给定索赔次数 N = n \> 0 以及独立同分布的伽马索赔额 Z#sub[j];，总索赔额$S = sum_(j = 1)^n Z_j$服从伽马分布。这一性质与可分性密切相关。随机变量 S 称为可被$n in bb(N)$整除，若存在独立同分布的随机变量 Z#sub[1];, …, Z#sub[n]; 使得

#dmath($ S =^(upright("(d)")) sum_(j = 1)^n Z_j \, $)

并且，如果对所有$n in bb(N)$，S 都可被 n 整除，则称 S 为无限可分。EDF 基于参数$\( theta \, omega \) in bold(Theta) times cal(W)$。Jørgensen \[203\] 给出了以下有趣结果。

#envblock([定理 5.27（Jørgensen \[203\] 中的定理 3.7，无证明）], [
选择参数集为$bold(Theta) times cal(W)$的 EDF 成员。则
])

#bullist((
[
指标集$cal(W)$是一个加法半群，且$bb(N) subset.eq cal(W) subset.eq bb(R)_(+)$，并且
],
[
所选指数离散族（EDF）的成员是无限可分的，当且仅当$cal(W) = bb(R)_(+)$。
]
,))

该定理告诉我们如何在 EDF 内进行聚合与分解，例如，泊松、伽马和逆高斯模型是无限可分的，而二项分布可按 n 分解，其分解后的随机变量属于同一 EDF 且具有同一典范参数，见第 2.2.2 节。特别地，我们还可参见关于卷积性质的推论 2.15。

==== 逆高斯广义线性模型

除了伽马 GLM 之外，人们还常研究具有三次方差函数 V (μ) = μ#super[3]; 的逆高斯 GLM。我们将该逆高斯模型化为与第 5.3.7 节伽马模型相同的形式，以便在保单内聚合索赔。参数为 α#sub[i];、c#sub[i]; \> 0 的逆高斯随机变量 Z#sub[i,j]; 的均值、方差和矩母函数由下式给出

#dmath($ bb(E) \[ Z_(i \, j) \] = alpha_i / c_i \, #h(2em) "Var" \( Z_(i \, j) \) = alpha_i / c_i^3 #h(2em) upright("且") #h(2em) M_(Z_(i \, j)) \( r \) = exp {alpha_i [c_i - sqrt(c_i^2 - 2 r)]} \, $)

其中矩母函数要求$r < c_i^2 \/ 2$有限。由矩母函数可知，$S_i = sum_(j = 1)^(N_i) Z_(i \, j)$服从参数为 n#sub[i]; α#sub[i]; 和 c#sub[i]; 的逆高斯分布。最后，我们缩放 Y#sub[i]; = S#sub[i];∕(n#sub[i]; α#sub[i];)，这为我们提供了参数为$n_i^(1 \/ 2) alpha_i^(1 \/ 2)$和$n_i^(1 \/ 2) alpha_i^(1 \/ 2) c_i$的逆高斯分布。该随机变量 Y#sub[i]; 具有再生形式的单参数 EDF 逆高斯分布，即，

#eqn("5.50", $ Y_i & tilde.op f \( y \; theta_i \, v_i \/ phi_i \) = exp {frac(y theta_i - kappa \( theta_i \), phi_i \/ v_i) + a \( y \; v_i \/ phi_i \)}\
 & = alpha_i^(1 \/ 2) / sqrt(frac(2 pi, v_i) y^3) exp {- frac(alpha_i, 2 y \/ v_i) (1 - sqrt(- 2 theta_i y))^2} \, $)

其累积量函数定义于 θ ∈ Θ = (−∞, 0\]，权重 v#sub[i]; = n#sub[i];，离散参数 φ#sub[i]; = 1∕α#sub[i];，典范参数为$theta_i = - c_i^2 \/ 2$。

与伽马情形类似，若参数 α#sub[i]; 未知，则该表示不能直接使用。因此，我们对该模型进行不同的参数化。具体而言，我们考虑

#eqn("5.51", $ Y_i = S_i \/ n_i med tilde.op med upright(I n v G a u s s) (n_i^(1 \/ 2) alpha_i \, n_i^(1 \/ 2) c_i) . $)

该重新缩放的随机变量具有相同的逆高斯 EDF (5.50)，但我们需要重新解释这些参数。其离散参数为$phi_i = 1 \/ alpha_i^2$，典范参数为$theta_i = - c_i^2 \/ \( 2 alpha_i^2 \)$。在我们的 GLM 分析中，我们将参数 α#sub[i]; ≡ α \> 0 视为不依赖于具体保单 i 的冗余参数。因此，离散度为常数 φ = 1∕α#super[2];，并且仅假定尺度参数 c#sub[i]; 通过典范参数$theta_i = - c_i^2 \/ \( 2 alpha^2 \)$依赖于保单。

现在我们的情形与第 5.3.7 节的伽马情形相同。我们为 g 选择对数连接，这意味着

#dmath($ mu_i = bb(E)_(theta_i) \[ Y_i \] = kappa' \( theta_i \) = 1 / sqrt(- 2 theta_i) = exp { eta_i } = exp chevron.l bold(beta) \, bold(x)_i chevron.r \, $)

对于描述保单 i 的预处理特征的$bold(x)_i in cal(X) subset bb(R)^(q + 1)$。我们采用与模型 Gamma GLM2 相同的特征预处理，并将所得模型称为 IG GLM2。同样，常数离散参数 φ = 1∕α#super[2]; 在得分方程中消去，因此，我们无需显式指定干扰参数 α 即可估计回归参数$bold(beta) in bb(R)^(q + 1)$。然而，与 gamma GLM 存在一个重要差异，即如例 5.6 所述，我们面对的并非凹最大化问题，且 Fisher 评分法需要合适的初值。我们以模型 Gamma GLM2 的参数作为拟合算法的起点。

逆高斯 GLM 的样本内偏差损失由下式给出

#eqn("5.52", $ frak(D) \( cal(L) \, hat(mu) \( dot.op \) \) = 1 / m sum_(i = 1)^m n_i / phi frac((Y_i - hat(mu) \( bold(x)_i \))^2, hat(mu) \( bold(x)_i \)^2 med Y_i) \, $)

其中 i 遍历保单 i = 1, …, m，这些保单具有正索赔额 Y#sub[i]; = S#sub[i];∕n#sub[i]; \> 0，且$hat(mu) \( bold(x)_i \) = exp chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r$是 MLE 估计的回归函数。单位偏差表现为

#eqn("5.53", $ frak(d) (Y_i \, mu_i) = Y_i (Y_i^(- 1) - mu_i^(- 1))^2 \, $)

注意，对于尺度$mu_i^(- 1)$，对数似然关于其众数对称，见图 5.5（右）。由此我们得到偏差残差（对于 v∕φ = 1）

#dmath($ r_i^D = "sign" \( Y_i - mu_i \) sqrt(frak(d) \( Y_i \, mu_i \)) = Y_i^(1 \/ 2) (mu_i^(- 1) - Y_i^(- 1)) . $)

因此，当 Y#sub[i]; →∞（且$mu_i^(- 1)$固定）时，这些残差表现为$Y_i^(1 \/ 2)$，这比 gamma 情形下的立方根行为$Y_i^(1 \/ 3)$具有更厚的尾部，见 (5.48)。与 gamma 情形的另一个差异是，偏差损失 (5.52) 不是尺度不变的，另见下文 (11.4)。

#tab("5.14", [零 gamma 模型、模型 Gamma GLM2、零逆高斯模型和模型逆高斯 GLM2 的运行时间、参数个数、AICs、样本内损失、十折交叉验证损失以及样本内平均索赔额；偏差损失使用单位离散度 φ = 1], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折 CV]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[关于$cal(L)$的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失$hat(frak(D))^(upright(C V))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1 + 1],
  table.cell(align: left + horizon)[14’416],
  table.cell(align: left + horizon)[2.085],
  table.cell(align: left + horizon)[2.091],
  table.cell(align: left + horizon)[24’641],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 GLM2]],
  table.cell(align: left + horizon)[1 s],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[14’274],
  table.cell(align: left + horizon)[1.719],
  table.cell(align: left + horizon)[1.747],
  table.cell(align: left + horizon)[25’130],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1 + 1],
  table.cell(align: left + horizon)[14’715],
  table.cell(align: left + horizon)[5.012 ⋅ 10#super[−4];],
  table.cell(align: left + horizon)[5.016 ⋅ 10#super[−4];],
  table.cell(align: left + horizon)[24’641],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG GLM2]],
  table.cell(align: left + horizon)[1 s],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[14’686],
  table.cell(align: left + horizon)[4.793 ⋅ 10#super[−4];],
  table.cell(align: left + horizon)[4.820 ⋅ 10#super[−4];],
  table.cell(align: left + horizon)[32’268]
)
]])

我们重新审视表 5.13 中的例子，但将伽马分布替换为逆高斯分布。表 5.14 中的结果表明，逆高斯模型在该数据集上并不完全具有竞争力。根据 (5.43)，我们注意到，伽马模型中的变异系数（标准差除以均值）为，因此，在伽马模型中，该变异系数与期望索赔额 μ#sub[i]; 无关，而仅取决于形状参数 α。在逆高斯模型中，变异系数为

#dmath($ "Vco" \( Z_(i \, j) \) = frac(sqrt("Var" \( Z_(i \, j) \)), bb(E) \[ Z_(i \, j) \]) = sqrt(mu_i) / alpha \, $)

因此，它随期望索赔额 μ#sub[i]; 单调递增。似乎这种结构并不完全适合该数据集，即没有迹象表明变异系数随期望索赔额递增。我们将在下文第 11.1 节回到伽马模型与逆高斯模型的比较。

=== 5.3.9　索赔额的对数正态模型：简要讨论

改进第 5.3.7 节伽马模型的另一种方法可能是改用对数正态分布。在上述情形中，这行不通，因为观测数据格式不正确。如果索赔观测值 Z#sub[i,j]; 服从对数正态分布，那么$log \( Z_(i \, j) \)$服从正态分布。遗憾的是，在我们的瑞典摩托车数据集中，我们没有单笔索赔观测值 Z#sub[i,j];，所提供的信息是按每份保险单的所有索赔汇总后的数据，即$S_i = sum_(j = 1)^(N_i) Z_(i \, j)$。因此，这里无法用相应的对数正态框架来挑战第 5.3.7 节的伽马框架，因为对数正态框架在独立同分布的对数正态随机变量求和下不封闭。

我们想就对数尺度上的计算（或对原始数据的任何其他严格递增且凹的变换）给出一些说明。对于对数正态分布，以及类似的对数伽马分布情形，人们使用取对数后的观测值$Y_i = log \( Z_i \)$。这是一个严格单调变换，基于观测值 Z#sub[i]; 的对数正态模型中的 MLEs 与基于观测值$Y_i = log \( Z_i \)$的正态模型中的 MLEs 一致。这可以从以下计算看出。我们从$bb(R)_(+)$上的对数正态密度出发，并作变量变换$z > 0 mapsto y = log \( z \) in bb(R)$，其中 dy = dz∕z

#dmath($ f_(L N) \( z \; mu \, sigma^2 \) d z & = 1 / sqrt(2 pi sigma^2) 1 / z exp {- frac(1, 2 sigma^2) \( log \( z \) - mu \)^2} d z\
 & = 1 / sqrt(2 pi sigma^2) exp {- frac(1, 2 sigma^2) \( y - mu \)^2} d y = f_Phi \( y \; mu \, sigma^2 \) d y . $)

由此可以看出，MLEs 将一致。

在许多情形下，假设 σ#super[2]; \> 0 是给定的干扰参数，并在单参数 EDF 内用 GLM 对 x↦μ(x) 建模。在对数正态/高斯情形下，通常在对数尺度上选择典范连接，即恒等函数。这样就可以使用取对数后的观测值对 μ(x) = 〈β, x〉 进行经典线性回归，相应的 MLE 由下式给出

#eqn("5.54", $ hat(bold(beta))^(upright("MLE")) = \( frak(X)^top frak(X) \)^(- 1) frak(X)^top bold(Y) \, $)

其中设计矩阵$frak(X)$满秩且满足 q + 1 ≤ n。注意，在这种情况下，β 的 MLE 具有闭式解。这被称为同方差情形，因为假设所有观测值 Y#sub[i]; 具有相同的方差 σ#super[2];；否则，在异方差情形下，我们仍须纳入协方差矩阵。

由于我们在对数尺度上使用典范连接，因此在对数尺度上具有平衡性质，见推论 5.7。于是，我们得到无偏性

#eqn("5.55", $ sum_(i = 1)^n bb(E)_(bold(beta)) [bb(E)_(hat(bold(beta))^(upright(M L E))) \[ Y_i \]] = sum_(i = 1)^n bb(E)_(bold(beta)) [chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r] = sum_(i = 1)^n bb(E)_(bold(beta)) [Y_i] = sum_(i = 1)^n mu \( bold(x)_i \) . $)

如果我们回到观测值 Z#sub[i]; 的原始尺度，则由对数正态假设得到

#dmath($ bb(E)_(\( hat(bold(beta))^(upright(M L E)) \, sigma^2 \)) \[ Z_i \] = exp {chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r + sigma^2 \/ 2} . $)

因此，为了逆变换回原始观测尺度，我们需要用干扰参数 σ#super[2]; 进行调整。此时通常就是困难的开始。良好的逆变换往往涉及依赖于特征的方差参数 σ#super[2];(x#sub[i];)；因此，在许多实际应用中，同方差假设并不成立，而选择常数方差参数会导致原始观测尺度上的模型较差。

#fig("5.12", [(lhs) 拟合高斯模型$hat(mu) \( bold(x)_i \)$对取对数后的索赔额$Y_i = log \( Z_i \)$的 Tukey–Anscombe 图，(rhs) 估计均值$hat(mu)_(Z_i)$作为$hat(mu) \( bold(x)_i \)$的函数，且考虑异方差$hat(sigma) \( bold(x)_i \)$], [#image("../figures/fig_ch05_5_12.png", width: 100%)])

对 σ#super[2];(x#sub[i];) 的合适估计可能相当困难。图 5.12 说明了这一点。该图的左侧展示了同方差情形的 Tukey–Anscombe 图，给出了对数尺度上未缩放（σ#super[2]; ≡ 1）的 Pearson 残差

#dmath($ r_i^(upright(P)) = log \( Z_i \) - hat(mu) \( bold(x)_i \) = Y_i - hat(mu) \( bold(x)_i \) . $)

浅蓝色表示依赖于保险保单的标准差估计$hat(sigma) \( bold(x)_i \)$。在我们的情形中，该估计关于$hat(mu) \( bold(x)_i \)$是非单调的（这在真实数据中相当常见）。利用该估计，我们可以通过下式估计对数正态随机变量的均值

#dmath($ hat(mu)_(Z_i) = hat(bb(E)) \[ Z_i \] = exp {hat(mu) \( bold(x)_i \) + hat(sigma) \( bold(x)_i \)^2 \/ 2} . $)

图 5.12 的右侧在对数尺度上绘制了这些估计均值$hat(mu)_(Z_i)$相对于估计均值$hat(mu) \( bold(x)_i \)$的图。我们观察到一个非单调的图形，这源于标准差估计$hat(sigma) \( bold(x)_i \)$作为$hat(mu) \( bold(x)_i \)$的函数所具有的非单调性。这种非单调性本身并不坏，因为我们仍然拥有一个适当的统计模型；然而，它可能相当反直觉且难以解释。因此，宜直接用单一函数对期望值建模，而不是将其分解为不同的回归函数。

另一个需要考虑的重要点是，使用 AIC 进行模型选择时，我们必须对所有模型在同一尺度上处理。因此，如果我们使用伽马模型对 Z#sub[i]; 建模，那么在进行 AIC 选择时，也需要在该尺度上评估对数正态模型。这一点可从第 4.2.3 节的论证中看出。

最后，我们关注无偏性。注意，在对数尺度上，通过平衡性质，我们具有无偏性（5.55）。遗憾的是，这一点并不能延续到原始尺度。我们给出一个小例子，其中假设分布模型和干扰参数均不存在任何不确定性。也就是说，假设 Z#sub[i]; 是独立同分布的对数正态分布，参数为 μ 和 σ#super[2];，其中只有 μ 未知。μ 的 MLE 由下式给出

#dmath($ hat(mu)^(upright(M L E)) = 1 / n sum_(i = 1)^n log \( Z_i \) med tilde.op med cal(N) \( mu \, sigma^2 \/ n \) . $)

在这种情况下，我们有

#dmath($ 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [bb(E)_(\( hat(mu)^(upright(M L E)) \, sigma^2 \)) \[ Z_i \]] & = & 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [exp { hat(mu)^(upright(M L E)) }] exp { sigma^2 \/ 2 }\
 & = & exp {mu + \( 1 + n^(- 1) \) sigma^2 \/ 2}\
 & > & exp {mu + sigma^2 \/ 2} med = med 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [Z_i] . $)

在这种情况下，参数估计$hat(mu)^(upright(M L E))$的波动会导致正偏差。注意，在此计算中，我们假设完全了解分布模型（独立同分布对数正态）和干扰参数 σ#super[2];。例如，如果我们不知道真实的干扰参数，而是使用（确定性的）$tilde(sigma)^2 lt.double sigma^2$且 n \> 1，则可能得到负偏差

#dmath($ 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [bb(E)_(\( hat(mu)^(upright(M L E)) \, tilde(sigma)^2 \)) \[ Z_i \]] & = & 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [exp { hat(mu)^(upright(M L E)) }] exp { tilde(sigma)^2 \/ 2 }\
 & = & exp {mu + sigma^2 \/ \( 2 n \) + tilde(sigma)^2 \/ 2}\
 & < & exp {mu + sigma^2 \/ 2} med = med 1 / n sum_(i = 1)^n bb(E)_(\( mu \, sigma^2 \)) [Z_i] . $)

这表明在对数尺度上工作相当困难，因为反变换远非平凡；而且当干扰参数未知时，连偏差的符号都不明确。对于 χ ≠ 1，常用的 Box–Cox 变换\[48\] 也适用类似的考虑。

#dmath($ Z_i med mapsto med Y_i = frac(Z_i^chi - 1, chi) . $)

因此，如果无偏性是核心要求（如保险定价中那样），则使用非线性变换时应格外谨慎（且仅在必要时使用）。

== 5.4　拟似然

上文我们一直在提及过度离散泊松模型的概念。这自然引出了所谓的拟泊松模型和拟似然。拟似然框架由 Wedderburn \[376\] 引入。本节给出拟似然背后的主要思想；更详细的论述和数学结果请参见 McCullagh–Nelder \[265\] 的第 8 章。

在第5.1.4节中，我们讨论了GLM的估计。这基于对给定数据Y的完整对数似然函数ℓ#sub[Y];(β)的显式知识。这使我们能够计算得分方程s(β, Y) = ∇#sub[β]; ℓ#sub[Y];(β) = 0，其解（Z估计量）包含β的MLE。使用Fisher评分法，得分方程本身的解不再需要对数似然的显式函数形式，而仅基于一阶和二阶矩，见(5.9)和注5.4。因此，所有这两个矩相同的模型将为回归参数β提供相同的MLE；这也是IRLS算法背后的解释。此外，前两阶矩足以用于基于均方误差的预测和不确定性量化，也足以量化渐近正态性。这正是拟似然考虑动机所在，这些考虑也与拟广义伪最大似然估计量（QPMLE）相关，我们将在下文定理11.8中讨论。

假设Y是一个随机向量，具有一阶矩$bold(mu) in bb(R)^n$、正定方差函数$V \( bold(mu) \) in bb(R)^(n times n)$和离散参数φ。拟（对数）似然函数ℓ#sub[Y];(μ)假设其梯度由下式给出

#dmath($ nabla_(bold(mu)) ell_(bold(Y)) \( bold(mu) \) = 1 / phi V \( bold(mu) \)^(- 1) (bold(Y) - bold(mu)) . $)

当方差函数V(μ)为对角情形时，这与得分(5.9)相关。剩余步骤是将均值参数$bold(mu) = bold(mu) \( bold(beta) \) in bb(R)^n$建模为较低维回归参数$bold(beta) in bb(R)^(q + 1)$的函数，我们也参见图5.2。对于最后这一步，我们假设d μ∕d β的雅可比$B in bb(R)^(n times \( q + 1 \))$具有满秩q + 1。对于β和给定观测Y的得分方程则为

#dmath($ 1 / phi bold(B)^top V \( bold(mu) \( bold(beta) \) \)^(- 1) \( bold(Y) - bold(mu) \( bold(beta) \) \) = 0 . $)

这与命题5.1中的得分方程具有完全相同的结构，其根通过使用针对t ≥ 0的IRLS算法求得，见(5.12)，

#dmath($ hat(bold(beta))^(\( t \)) mapsto hat(bold(beta))^(\( t + 1 \)) = (bold(B)^top V \( hat(bold(mu))^(\( t \)) \)^(- 1) bold(B))^(- 1) bold(B)^top V \( hat(bold(mu))^(\( t \)) \)^(- 1) (bold(B) hat(bold(beta))^(\( t \)) + bold(Y) - hat(bold(mu))^(\( t \))) \, $)

其中$hat(bold(mu))^(\( t \)) = bold(mu) \( hat(bold(beta))^(\( t \)) \)$。

我们以关于拟似然的以下几点作结：

#bullist((
[
在拟似然框架内进行回归参数估计，只需知道前两阶矩$bold(mu) \( bold(beta) \) in bb(R)^n$和$V \( bold(mu) \) in bb(R)^(n times n)$的结构以及得分方程即可。因此，我们不需要为观测Y显式指定分布族。于是，前两阶矩的这种结构足以使用IRLS算法进行其估计，即我们在该框架内获得预测变量。
],
[
由于我们没有指定Y的完整分布，我们既不能从该模型进行模拟，也不能计算那些需要知道模型完整对数似然的量。例如，在拟似然模型中无法计算AIC。
],
[
拟似然模型由μ(β)和V(μ)的函数形式刻画。前者在GLM中起连接函数和线性预测器的作用，后者在EDF中起方差函数的作用，而EDF通过累积量函数κ刻画。例如，如果我们假设有一个对角矩阵
#dmath($ V \( bold(mu) \) = upright(d i a g) \( V \( mu_1 \) \, dots.h \, V \( mu_n \) \) \, $)
然后，方差函数 μ↦V(μ) 的选择描述了拟似然模型的显式选择。如果我们选择幂方差函数 V(μ)=μ#super[p];，p∉(0, 1)，就得到拟 Tweedie 模型。
],
[
为了评估预测不确定性，我们还需要离散参数 φ\>0 的估计。由于在这种方法中我们不知道完整的似然，Pearson 估计$hat(phi)^(upright(P))$是我们估计 φ 的唯一选择。
],
[
对于拟似然框架内的渐近正态性结果和假设检验，我们参考 McCullagh–Nelder \[265\] 的第 8.4 节。
]
,))

== 5.5　双广义线性模型

在上面的推导中，我们把 GLM 中的离散参数 φ 视为多余参数。在同质离散参数的情形下，它可以在 MLE 的得分方程中抵消，见 (5.9)。因此，它不影响 MLE，并且在后续步骤中仍可使用 Pearson 残差或偏差残差等来估计这个多余参数，见第 5.3.1 节和注 5.26。在一些例子中，离散参数也可能存在系统性效应。在这种情况下，上述方法将不再适用，因为异质离散参数不再在得分方程中抵消。Smyth \[341\] 和 Smyth–Verbyla \[343\] 已对此进行了考虑。异质离散情形对 GLM 具有普遍意义，而且如果我们把 Tweedie 分布\[358\] 解释为具有独立同分布伽马索赔额的 CP 模型（见命题 2.17），那么它对 Tweedie 的 CP GLM 尤其重要；我们还参考 Jørgensen–de Souza \[204\]、Smyth–Jørgensen \[342\] 和 Delong 等\[94\]。

=== 5.5.1　离散子模型

我们扩展模型假设 (5.1)，假设离散参数 φ#sub[i]; 也依赖于保单 i。假设所有随机变量 Y#sub[i]; 相互独立，并且关于$bb(R)$上的 σ-有限测度 ν 的密度由下式给出

#dmath($ Y_i med tilde.op med f \( y_i \; theta_i \, v_i \/ phi_i \) = exp {frac(y_i theta_i - kappa \( theta_i \), phi_i \/ v_i) + a \( y_i \; v_i \/ phi_i \)} \, $)

对于 1 ≤ i ≤ n，其中典范参数、风险暴露 v#sub[i]; \> 0 和离散参数 φ#sub[i]; \> 0。如同 (5.5) 中那样，我们假设每个保单 i 都配备特征信息$bold(x)_i in cal(X)$，使得对于给定的连接函数$g : cal(M) arrow.r bb(R)$，我们可以将其均值建模为

#eqn("5.56", $ bold(x)_i med mapsto med g \( mu_i \) = g \( mu \( bold(x)_i \) \) = g (bb(E)_(theta \( bold(x)_i \)) [Y_i]) = eta_i = eta \( bold(x)_i \) = chevron.l bold(beta) \, bold(x)_i chevron.r . $)

这为我们提供了观测的对数似然函数

#dmath($ bold(beta) med mapsto med ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n v_i / phi_i #scale(x: 180%, y: 180%)[\[] Y_i h \( mu \( bold(x)_i \) \) - kappa (h \( mu \( bold(x)_i \) \)) #scale(x: 180%, y: 180%)[\]] + a \( Y_i \; v_i \/ phi_i \) \, $)

其中典范连接 h = (κ#super[′];)#super[−1];。与 (5.7) 的不同之处在于，离散参数 φ#sub[i]; 现在依赖于保单，这需要额外建模。我们选择第二个严格单调且光滑的连接函数$g_phi : bb(R)_(+) arrow.r bb(R)$，并将保单 1 ≤ i ≤ n 的离散度表示为

#eqn("5.57", $ g_phi \( phi_i \) = g_phi \( phi \( bold(z)_i \) \) = chevron.l bold(gamma) \, bold(z)_i chevron.r \, $)

其中 z#sub[i]; 是保单 i 的特征，它可能与 x#sub[i]; 不同。采用这一不同特征的理由在于，不同信息可能与离散参数建模相关，或者与响应 Y#sub[i]; 相比，特征信息可能经过了不同的预处理。我们现在需要在该方法中，基于保单 i 的可能经过不同预处理的特征信息 x#sub[i]; 和 z#sub[i];，估计两个回归参数 β 和 γ。一般而言，这并不容易做到，因为 Y#sub[i]; 的对数似然中的项 a(Y#sub[i];;v#sub[i];∕φ#sub[i];) 可能具有复杂结构（或者可能无法像 Tweedie 的 CP 模型那样以闭式形式获得）。

=== 5.5.2　鞍点近似

我们使用 (2.25) 中定义的单位偏差$frak(d) \( Y \, mu \)$重新表述 EDF 密度；暂时省略下标 i。对典范连接 h 作设定，则

#eqn("5.58", $ f \( y \; theta \, v \/ phi \) & = exp {v / phi [y h \( mu \) - kappa \( h \( mu \) \)] + a \( y \; v \/ phi \)}\
 & = exp {v / phi [y h \( y \) - kappa \( h \( y \) \)] + a \( y \; v \/ phi \)} exp {- frac(1, 2 phi \/ v) frak(d) \( y \, mu \)}\
 & =^(upright("def.")) a^(*) \( y \; omega \) exp {- omega / 2 frak(d) \( y \, mu \)} \, $)

其中$omega = v \/ phi in cal(W)$。这对应于 (2.27)，并将 EDF 密度转化为类似高斯的形式。一个普遍困难是项 a#super[∗];(y;ω) 可能具有复杂结构，或者可能不以闭式给出。因此，我们考虑其鞍点近似；这基于 Jørgensen \[203\] 的第 3.5 节。

假设我们处于绝对连续的 EDF 情形，且 κ 是陡峭的。在该情形下，$Y in cal(M)$，a.s.，并且方差函数 y↦V(y) 对所有观测 Y=y，a.s.，均有良好定义。基于 Daniels \[87\]，Barndorff-Nielsen–Cox \[24\] 证明了以下命题，见 Jørgensen \[203\] 中的定理 3.10：假设存在$omega_0 in cal(W)$，使得对所有 ω \> ω#sub[0];，密度 (5.58) 有界。那么，以下鞍点近似在 Y 的支撑集$frak(T)$的紧子集上一致

#eqn("5.59", $ f \( y \; theta \, v \/ phi \) = (frac(2 pi phi, v) V \( y \))^(- 1 \/ 2) exp {- frac(1, 2 phi \/ v) med frak(d) \( y \, mu \)} (1 + O \( phi \/ v \)) \, $)

当 φ∕v → 0 时。这一鞍点近似之所以有吸引力，在于对于足够大的量 v，我们可以借助一个简洁的近似$\( frac(2 pi phi, v) V \( y \) \)^(- 1 \/ 2)$消除复杂函数 a#super[∗];(y;ω)，同时这不会影响单位偏差$frak(d) \( y \, mu \)$，从而保留 μ 的估计性质。其离散对应形式见 Jørgensen \[203\] 的定理 3.11。

使用鞍点近似 (5.59)，我们得到一个近似对数似然函数

#dmath($ ell_Y \( mu \, phi \) med approx med 1 / 2 [- phi^(- 1) v frak(d) \( Y \, mu \) - log (phi)] - 1 / 2 log (frac(2 pi, v) V \( Y \)) . $)

该近似对于离散参数估计具有有吸引力的形式，因为对于给定的 μ，它为观测给出一个近似的 EDF。也就是说，对于典范参数 ϕ = −φ#super[−1]; \< 0，我们有近似

#eqn("5.60", $ ell_Y \( mu \, phi.alt \) med approx med frac(frak(d) phi.alt - (- log (- phi.alt)), 2) - 1 / 2 log (frac(2 pi, v) V \( Y \)) . $)

右侧具有针对观测$frak(d)$的 gamma EDF 结构，其典范参数为 ϕ \< 0、累积量函数为$kappa_phi \( phi.alt \) = - log \( - phi.alt \)$、离散参数为 2。因此，对于给定的 μ，我们在 (5.60) 的右侧具有近似 gamma 模型的结构，

#eqn("5.61", $ bb(E)_phi.alt \[ frak(d) \| mu \] & approx & kappa'_phi \( phi.alt \) med = med - 1 / phi.alt med = med phi \, $)

#eqn("5.62", $ upright(V a r)_phi.alt \( frak(d) \| mu \) & approx & 2 kappa_phi^('') \( phi.alt \) med = med 2 1 / phi.alt^2 med = med 2 phi^2 . $)

这些陈述表明，对于给定的 μ，并假设鞍点近似足够准确，$frak(d)$近似服从伽马分布，其形状参数为 1/2，典范参数为 ϕ（它与均值参数化中的离散度 φ 相关）。因此，对于给定的均值参数 μ，我们可以分别利用由 (5.60) 得到的（第二个）GLM 来估计 ϕ 和 φ。

#envblock([注 5.28], [
#bullist((
[
鞍点近似的精度在 Smyth–Verbyla \[343\] 的第 3.2 节中讨论。鞍点近似在高斯情形和逆高斯情形下是精确的。在高斯情形下，我们有对数似然
#dmath($ ell_Y \( mu \, phi.alt \) = frac(frak(d) phi.alt - (- log (- phi.alt)), 2) - 1 / 2 log (frac(2 pi, v)) \, $)
其方差函数为 V (Y) = 1。在逆高斯情形下，我们有对数似然
#dmath($ ell_Y \( mu \, phi.alt \) = frac(frak(d) phi.alt - (- log (- phi.alt)), 2) - 1 / 2 log (frac(2 pi, v) Y^3) \, $)
其方差函数为 V (Y) = Y#super[3];。因此，在高斯情形和逆高斯情形下，对于给定的 μ，$frak(d)$具有均值为 φ、形状参数为 1∕2 的伽马模型；相关结果还可参见 Blæsild–Jensen \[38\] 的定理 3。对于 p ≥ 1 的 Tweedie 模型，可以证明鞍点近似的相对误差是变异系数平方$tau = phi / v V \( y \) \/ y^2 = phi / v y^(p - 2)$的非增函数，因此当 φ∕v 足够小时近似误差较小；通常要求 τ \< 1∕3，参见 Smyth–Verbyla \[343\] 的第 3.2 节。
],
[
鞍点近似本身并不能给出密度，因为一般而言 (5.59) 中的 O(φ∕v) 项非零。Nelder–Pregibon \[282\] 将鞍点近似重新归一化为一个恰当密度，并研究了其性质。
],
[
在伽马 EDF 情形下，鞍点近似并非必要，因为该情形仍可求得闭式解。事实上，在伽马 EDF 情形下，我们有对数似然，令 ϕ = −v∕φ \< 0，
#eqn("5.63", $ ell_Y \( mu \, phi.alt \) = frac(phi.alt frak(d) \( Y \, mu \) - chi \( phi.alt \), 2) - log Y \, $)
其中$chi \( phi.alt \) = 2 \( log Gamma \( - phi.alt \) + phi.alt log \( - phi.alt \) - phi.alt \)$。对于给定的 μ，这是关于$frak(d) \( Y \, mu \)$的 EDF，其累积量函数为 χ，有效域为 (−∞, 0)。这为我们给出了期望值和方差
#dmath($ bb(E)_phi.alt \[ frak(d) \( Y \, mu \) \| mu \] & = & chi' \( phi.alt \) med = med 2 (- Psi \( - phi.alt \) + log \( - phi.alt \)) med approx med - 1 / phi.alt \,\
upright(V a r)_phi.alt \( frak(d) \( Y \, mu \) \| mu \) & = & 2 chi^('') \( phi.alt \) med = med 4 (Psi' \( - phi.alt \) - frac(1, - phi.alt)) \, $)
其中 Ψ 为 digamma 函数，且该近似恰好对应鞍点近似；关于方差的陈述还可参见 Fisher 信息 (2.30)。为获得更精确的均值近似，可以考虑高阶项，例如二阶近似为 χ#super[′];(ϕ) ≈−1∕ϕ + 1∕(6ϕ#super[2];)。事实上，由鞍点近似 (5.60) 和精确公式 (5.63)，我们在伽马情形下得到 Stirling 公式
#dmath($ Gamma \( gamma \) approx sqrt(2 pi) gamma^(gamma - 1 \/ 2) e^(- gamma) . $)
在后续示例中，我们将在伽马 EDF 情形下也直接使用鞍点近似。
]
,))
])

=== 5.5.3　残差最大似然估计

鞍点近似 (5.60) 提出交替进行均值模型 (5.56) 中 β 的 MLE 和离散度模型 (5.57) 中 γ 的 MLE。鞍点近似 (5.60) 关于典范参数 θ 和 ϕ 的 Fisher 信息矩阵为

#dmath($ cal(I) \( theta \, phi.alt \) = - bb(E)_(theta \, phi.alt) mat(delim: "(", phi.alt v kappa^('') \( theta \), - v (Y - kappa' \( theta \)); - v (Y - kappa' \( theta \)), - 1 / 2 1 / phi.alt^2) = mat(delim: "(", frac(v, phi \( phi.alt \)) V \( mu \( theta \) \), 0; 0, 1 / 2 V_phi \( phi \( phi.alt \) \)) \, $)

其方差函数为 V#sub[φ];(φ) = φ#super[2];，并强调我们采用典范参数化 (θ, ϕ)。这是一个正定对角矩阵，表明交替估计 β 和 γ 的算法将具有快速收敛性。对于固定估计$hat(bold(gamma))$，我们计算保单 1 ≤ i ≤ n 的估计离散参数$hat(phi)_i = g_phi^(- 1) chevron.l hat(bold(gamma)) \, bold(z)_i chevron.r$，见 (5.57)。这些参数进而使我们能够计算对角工作权重矩阵

#dmath($ W \( bold(beta) \) = upright(d i a g) ((frac(partial g \( mu_i \), partial mu_i))^(- 2) v_i / hat(phi)_i med frac(1, V \( mu_i \)))_(1 lt.eq i lt.eq n) med in med bb(R)^(n times n) \, $)

该矩阵用于 Fisher 得分法/IRLS 算法 (5.12)，在给定估计$\( hat(phi)_i \)_i$的情况下得到 MLE $hat(bold(beta))$。这些 MLE 使我们能够估计均值参数$hat(mu)_i = g^(- 1) chevron.l hat(bold(beta)) \, bold(x)_i chevron.r$，并计算偏差

#dmath($ frak(d)_i = v_i frak(d) (Y_i \, hat(mu)_i) = 2 v_i #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (hat(mu)_i) + kappa (h (hat(mu)_i)) #scale(x: 180%, y: 180%)[\)] med gt.eq med 0 . $)

利用 (5.60) 可知，这些偏差可以用 gamma 分布 Γ(1∕2, 1∕(2φ#sub[i];)) 近似。这是一个单参数 EDF，其离散参数为 2（作为干扰参数），均值参数为 φ#sub[i];。这促使我们定义工作权重矩阵（基于 gamma EDF 模型）

#dmath($ W_phi \( bold(gamma) \) = upright(d i a g) ((frac(partial g_phi \( phi_i \), partial phi_i))^(- 2) med 1 / 2 frac(1, V_phi \( phi_i \)))_(1 lt.eq i lt.eq n) med in med bb(R)^(n times n) \, $)

以及工作残差

#dmath($ bold(R)_phi \( bold(theta.alt) \, bold(gamma) \) = (frac(partial g_phi \( phi_i \), partial phi_i) \( theta.alt_i - phi_i \))_(1 lt.eq i lt.eq n)^top in bb(R)^n . $)

Fisher 得分法 (5.12) 对 s ≥ 0 迭代以下递推式以得到$hat(bold(gamma))$

#eqn("5.64", $ hat(bold(gamma))^(\( s \)) mapsto hat(bold(gamma))^(\( s + 1 \)) = (frak(Z)^top W_phi \( hat(bold(gamma))^(\( s \)) \) frak(Z))^(- 1) frak(Z)^top W_phi \( hat(bold(gamma))^(\( s \)) \) (frak(Z) hat(bold(gamma))^(\( s \)) + bold(R)_phi \( bold(theta.alt) \, hat(bold(gamma))^(\( s \)) \)) \, $)

其中，设计矩阵用于估计离散参数。

=== 5.5.4　实验：Gamma 索赔额的双重 GLM 算法

我们重新考察第 5.3.7 节中研究过的瑞典摩托车索赔额数据。我们将 gamma 索赔额 GLM 扩展为双重 GLM，同时对离散参数中的系统效应建模。第一步需要改变第 5.3.7 节 gamma 模型的参数化。在前一节中，我们对平均索赔额 S#sub[i];∕n#sub[i]; ∼ Γ(n#sub[i]; α#sub[i];, n#sub[i]; c#sub[i];) 建模，但为应用鞍点近似，我们应使用 gamma 模型的再生形式 (5.44)。因此我们设定

#eqn("5.65", $ Y_i = S_i \/ \( n_i alpha_i \) tilde.op Gamma \( n_i alpha_i \, n_i alpha_i c_i \) . $)

第 5.3.7 节采用不同参数化的原因是：当 α#sub[i]; 未知时，(5.65) 不能直接使用，因为此时无法计算观测值 Y#sub[i];。在本节中，我们估计 φ#sub[i]; = 1∕α#sub[i];，这使我们能够对 (5.65) 建模；Tweedie 族内的另一种处理方式在第 11.1.3 节中给出。唯一的困难在于初始化双重 GLM 算法。我们按如下步骤进行。

#numlist((
[
(0)
在初始步骤中，我们假定离散参数为常数 φ#sub[i]; = 1∕α#sub[i]; ≡ 1∕α = 1。这恰好给出第 5.3.7 节中针对 S#sub[i];∕n#sub[i]; ∼ Γ(n#sub[i]; α, n#sub[i]; c#sub[i];) 的均值估计；注意，对于常数形状参数 α，S#sub[i];∕n#sub[i]; 的均值可以在不显式知道 α 的情况下估计（因为它在得分方程中消去）。利用这些均值估计，我们计算（常数）形状参数 α 的 MLE $hat(alpha)^(\( 0 \))$，见注 5.26。这进而使我们能够确定（缩放后的）观测值$Y_i^(\( 1 \)) = S_i \/ \( n_i hat(alpha)^(\( 0 \)) \)$，并初始化$hat(phi)_i^(\( 0 \)) = 1 \/ hat(alpha)^(\( 0 \))$。
],
[
(1)
对 t ≥ 1 迭代：
#bullist((
[
基于观测值$Y_i^(\( t \))$和离散参数估计$hat(phi)_i^(\( t - 1 \))$，使用均值 GLM (5.56) 估计 Y#sub[i]; 的均值 μ#sub[i];。由此得到$hat(mu)_i^(\( t \))$；
],
[
基于偏差$frak(d)_i^(\( t \)) = v_i frak(d) \( Y_i^(\( t \)) \, hat(mu)_i^(\( t \)) \)$，使用离散度 GLM (5.57) 和采用鞍点近似的残差 MLE 迭代 (5.64)，计算更新后的离散度估计$hat(phi)_i^(\( t \))$。对更新后的观测$Y_i^(\( t + 1 \)) = S_i hat(phi)_i^(\( t \)) \/ n_i$进行设定。
]
,))
]
,))

在初始双重 GLM 分析中，我们使用特征信息 z#sub[i]; = x#sub[i]; 对离散度 φ#sub[i]; 建模 (5.57)。我们为两个 GLM 选择对数连接，这会带来凹最大化问题，见例 5.5。运行上述双重 GLM 算法在 4 次迭代后收敛，分析所得模型时我们观察到应从特征 z#sub[i]; 中剔除变量 RiskClass。然后我们再次使用特征信息 x#sub[i]; 和新的 z#sub[i]; 运行相同的双重 GLM 算法，结果呈现在表 5.15 中。

#tab("5.15", [参数数量、AIC、Pearson 离散度估计、样本内损失、十折交叉验证损失以及零模型（伽马截距模型）和（双重）伽马 GLM 的样本内平均索赔额], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散度]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折交叉验证]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[估计$hat(phi)^(upright(P))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[损失$hat(frak(D))^(upright(C V))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma 零模型]],
  table.cell(align: left + horizon)[1 + 1],
  table.cell(align: left + horizon)[14’416],
  table.cell(align: left + horizon)[2.057],
  table.cell(align: left + horizon)[2.085],
  table.cell(align: left + horizon)[2.091],
  table.cell(align: left + horizon)[24’641],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM2]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[14’274],
  table.cell(align: left + horizon)[1.544],
  table.cell(align: left + horizon)[1.719],
  table.cell(align: left + horizon)[1.747],
  table.cell(align: left + horizon)[25’130],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[双 Gamma GLM]],
  table.cell(align: left + horizon)[7 + 6],
  table.cell(align: left + horizon)[14’258],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[(1.721)],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[26’413]
)
]])

所考虑的双 GLM 的参数维数分别为$bold(beta) in bb(R)^7$和$bold(gamma) in bb(R)^6$。为了与第 5.3.7 节的 AIC 具有可比性，我们在观测值 S#sub[i];∕n#sub[i]; 中评估双 GLM 的 AIC（而非在 Y#sub[i]; 中；即与 Gamma GLM 类似）。我们观察到，与模型 Gamma GLM2 相比，它的 AIC 值有所改善。因此，在此示例中（在 GLM2 回归结构下），离散度建模确实似乎是必要的。我们不在双 GLM 中计算样本内损失和交叉验证损失，因为在表 5.15 的其他两个模型中，我们在这些统计量中设 φ = 1。然而，φ = 1 的模型 Gamma GLM2 的样本内损失对应于（齐次的）偏差离散估计（相差缩放因子 n∕(n − (q + 1))），并且该样本内损失 1.719 可直接与平均估计离散度$m^(- 1) sum_(i = 1)^m hat(phi)_i = 1.721$（表 5.15 圆括号中的值）比较。不利的一面是，双 GLM 具有更大的偏差，需要进行调整。

#fig("5.13", [（左图）拟合模型 Gamma GLM2 和双 GLM 的正态图，（右图）估计离散参数$hat(phi)_i$对对数估计均值$log \( hat(mu)_i \)$的图（橙线给出模型 Gamma GLM2 的样本内损失）], [#image("../figures/fig_ch05_5_13.png", width: 100%)])

在图 5.13（左图）中，我们给出模型 Gamma GLM2 和双 Gamma GLM 模型的正态图。该图是通过使用相应的估计 Gamma 模型将观测值变换为正态分位数而得到的。我们看到两个估计 Gamma 模型之间有相当大的相似性。两个模型似乎具有类似的不足，即离散度建模改善了对观测值的解释，然而，要么回归函数，要么 Gamma 分布假设未能充分拟合数据，尤其是对于小额索赔。最后，在图 5.13（右图）中，我们将估计离散参数$hat(phi)_i$对对数估计均值$log \( hat(mu)_i \)$（线性预测项）绘图。我们观察到，估计离散度作为期望索赔额的函数呈（弱的）U 形，这表明尾部无法被我们的模型完全捕捉。本示例到此结束。

#envblock([注 5.29], [
对于离散度估计$hat(phi)_i$，我们使用偏差$frak(d)_i = v_i frak(d) (Y_i \, hat(mu)_i)$（1 ≤ i ≤ n）作为观测值。在有限样本上，由于使用了估计均值$hat(mu)_i$，这些偏差通常是有偏的。Smyth–Verbyla \[343\] 提出以下偏差校正。考虑由下式定义的估计帽子矩阵：

#dmath($ H = W \( hat(bold(beta)) \, hat(bold(gamma)) \)^(1 \/ 2) frak(X) (frak(X)^top W \( hat(bold(beta)) \, hat(bold(gamma)) \) frak(X))^(- 1) frak(X)^top W \( hat(bold(beta)) \, hat(bold(gamma)) \)^(1 \/ 2) \, $)

其中对角工作权重矩阵$W \( hat(bold(beta)) \, hat(bold(gamma)) \)$通过 μ 和 φ 依赖于估计的回归参数$hat(bold(beta))$和$hat(bold(gamma))$。将帽子矩阵的对角元素记为 (h#sub[i,i];)#sub[1≤i≤n];。通过考虑观测值$\( 1 - h_(i \, i) \)^(- 1) frak(d)_i = \( 1 - h_(i \, i) \)^(- 1) v_i frak(d) (Y_i \, hat(mu)_i)$（1 ≤ i ≤ n），可得到经偏差校正的偏差版本。我们将在下文第 5.6.1 节再次讨论帽子矩阵 H。
])

=== 5.5.5　Tweedie 的复合泊松 GLM

应用双重 GLM 框架的一个常见情形是第 2.2.3 节介绍的 Tweedie 的 CP 模型，特别地，相应参数化参见命题 2.17。由于涉及索赔频率和索赔额，这样的模型很难用单个回归函数和常数离散参数进行校准。一个显而易见的选择是双重 GLM，这就是 Smyth–Jørgensen \[342\] 提出的方案。在大多数情况下，两个连接函数 g 和 g#sub[φ]; 都选择对数连接，因为需要保证正性。这意味着双重 GLM 的两个工作权重矩阵

#dmath($ W \( bold(beta) \) & = & upright(d i a g) (mu_i^2 v_i / phi_i med frac(1, V \( mu_i \)))_(1 lt.eq i lt.eq n) = med upright(d i a g) (mu_i^(2 - p) v_i / phi_i)_(1 lt.eq i lt.eq n) \,\
W_phi \( bold(gamma) \) & = & upright(d i a g) (phi_i^2 med 1 / 2 frac(1, V_phi \( phi_i \)))_(1 lt.eq i lt.eq n) = med upright(d i a g) \( 1 \/ 2 \, dots.h \, 1 \/ 2 \) . $)

Tweedie 的 CP 模型中的偏差由下式给出，见 (4.18)，

#dmath($ frak(d)_i = v_i frak(d) (Y_i \, hat(mu)_i) = 2 v_i (Y_i frac(Y_i^(1 - p) - hat(mu_i)^(1 - p), 1 - p) - frac(Y_i^(2 - p) - hat(mu_i)^(2 - p), 2 - p)) med gt.eq med 0 \, $)

并且这些偏差仍可进行去偏，见注 5.29。两个 GLM 的工作响应为

#dmath($ bold(R) = \( Y_i \/ mu_i - 1 \)_(1 lt.eq i lt.eq n)^top #h(2em) upright("且") #h(2em) bold(R)_phi = \( theta.alt_i \/ phi_i - 1 \)_(1 lt.eq i lt.eq n)^top . $)

这种方法的缺点是它只将（缩放后的）总索赔额 Y#sub[i]; = S#sub[i]; φ#sub[i];∕v#sub[i]; 视为观测值，见命题 2.17。这些总索赔额由索赔次数 N#sub[i]; 和独立同分布的个体索赔额 Z#sub[i,j]; ∼ Γ(α, c#sub[i];) 组成，假设 N#sub[i]; ≥ 1。同时拥有索赔额 S#sub[i]; 和索赔次数 N#sub[i]; 的观测值，可以分别建立用于索赔次数的泊松 GLM 和用于索赔额的伽马 GLM，并可分别估计。这也是 Smyth–Jørgensen \[342\] 在其第 4 节中针对已知索赔次数改进 Tweedie 模型估计的原因。此外，Delong 等\[94\] 的定理 4 证明了在对数连接选择下，这两种 GLM 方法可以识别。

== 5.6　诊断工具

在我们的示例中，我们研究了若干指标（如 AIC、交叉验证损失等）用于模型和参数选择。此外，我们还绘制了结果，例如使用 Tukey–Anscombe 图或 QQ 图。当然，还有许多其他图和工具可以帮助我们分析结果并改进所得模型。我们在本节介绍其中一些。

=== 5.6.1　帽子矩阵

MLE $hat(bold(beta))^(upright(M L E))$在 IRLS 算法收敛时满足，见 (5.12)，

#dmath($ hat(bold(beta))^(upright("MLE")) = (frak(X)^top W \( hat(bold(beta))^(upright("MLE")) \) frak(X))^(- 1) frak(X)^top W \( hat(bold(beta))^(upright("MLE")) \) (frak(X) hat(bold(beta))^(upright("MLE")) + bold(R) \( bold(Y) \, hat(bold(beta))^(upright("MLE")) \)) \, $)

其中$bold(beta) in bb(R)^(q + 1)$的工作残差为

#dmath($ bold(R) \( bold(Y) \, bold(beta) \) = (frac(partial g \( mu_i \), partial mu_i)\|_(mu_i = mu_i \( bold(beta) \)) \( Y_i - mu_i \( bold(beta) \) \))_(1 lt.eq i lt.eq n)^top in bb(R)^n . $)

按照 Fahrmeir–Tutz \[123\] 的第 4.2.2 节，这使我们能够定义所谓的帽子矩阵，另见注 5.29，

#eqn("5.66", $ H = H \( hat(bold(beta))^(upright("MLE")) \) = W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) frak(X) (frak(X)^top W \( hat(bold(beta))^(upright("MLE")) \) frak(X))^(- 1) frak(X)^top W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) in bb(R)^(n times n) \, $)

回想一下，工作权重矩阵 W(β) 是对角矩阵。帽子矩阵 H 是对称且幂等的，即 H#super[2]; = H，且 trace(H) = rank(H) = q + 1。因此，H 作为一个投影，将观测值$tilde(bold(Y))$映射到拟合值

#dmath($ tilde(bold(Y)) =^(upright("def.")) W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) (frak(X) hat(bold(beta))^(upright("MLE")) + bold(R) \( bold(Y) \, hat(bold(beta))^(upright("MLE")) \)) & mapsto H tilde(bold(Y)) = W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) frak(X) hat(bold(beta))^(upright("MLE"))\
 & = W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) hat(bold(eta)) \, $)

后者是拟合线性预测器。该帽子矩阵 H 的对角元素 h#sub[i,i]; 满足 0 ≤ h#sub[i,i]; ≤ 1，接近 1 的值对应于极端数据点 i；特别地，当 h#sub[i,i]; = 1 时，只有观测$tilde(Y)_i$影响$hat(eta)_i$，而当 h#sub[i,i]; = 0 时，观测$tilde(Y)_i$对$hat(eta)_i$没有影响。

#fig("5.14", [第5.5.4节示例中两个帽子矩阵的对角元素 h#sub[i,i];：（左）针对均值$hat(mu)_i$和响应 Y#sub[i];，（右）针对离散度$hat(phi)_i$和响应$frak(d)_i$], [#image("../figures/fig_ch05_5_14.png", width: 100%)])

图5.14给出了第5.5.4节双伽马 GLM 所得的帽子矩阵。左侧展示索赔额响应 Y#sub[i]; 的对角元素 h#sub[i,i];（用于估计 μ#sub[i];），右侧展示偏差响应$frak(d)_i$的相应图形（用于估计 φ#sub[i];）。这些对角元素 h#sub[i,i]; 在 x 轴上按线性预测变量$hat(eta)_i$排序。由此图我们可以得出结论：在我们的示例中，对于非常小的响应，帽子矩阵的对角元素更大，并且离散度图中有几个更特殊的观测值可能需要进一步分析。

=== 5.6.2　个案删除与广义交叉验证

作为上一小节的延续，我们可以分析单个观测 Y#sub[i]; 对回归参数 β 估计的影响。这种影响自然可以通过分别基于全部数据$cal(D)$和仅基于观测$cal(L)_(\( - i \)) = cal(D) \\ { Y_i }$拟合回归参数来衡量；我们也参见第4.2.2节中的留一交叉验证。然后通过比较$hat(bold(beta))^(upright(M L E))$和$hat(bold(beta))_(\( - i \))^(upright(M L E))$得到观测 Y#sub[i]; 的影响。由于逐个剔除每个观测 Y#sub[i]; 来拟合 n 个不同模型代价过高，人们只探索从$hat(bold(beta))^(upright(M L E))$开始的一步 Fisher 评分更新，它给出$hat(bold(beta))_(\( - i \))^(upright(M L E))$的近似，即，

#dmath($ hat(bold(beta))_(\( - i \))^(\( 1 \)) & = (frak(X)_(\( - i \))^top W_(\( - i \)) \( hat(bold(beta))^(upright("MLE")) \) frak(X)_(\( - i \)))^(- 1) frak(X)_(\( - i \))^top W_(\( - i \)) \( hat(bold(beta))^(upright("MLE")) \) (frak(X) hat(bold(beta))^(upright("MLE")) + bold(R) \( bold(Y) \, hat(bold(beta))^(upright("MLE")) \))_(\( - i \))\
 & = (frak(X)_(\( - i \))^top W_(\( - i \)) \( hat(bold(beta))^(upright("MLE")) \) frak(X)_(\( - i \)))^(- 1) frak(X)_(\( - i \))^top W_(\( - i \)) \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) tilde(bold(Y))_(\( - i \)) \, $)

其中所有下指标#sub[(−i)]; 表示从矩阵和向量中删去相应的行和/或列，并且$tilde(bold(Y))$已在上一小节中定义。这使我们能够比较$hat(bold(beta))^(upright(M L E))$和$hat(bold(beta))_(\( - i \))^(\( 1 \))$，以分析观测 Y#sub[i]; 的影响。

为了重新表述这一近似，我们回到式(5.66)中定义的帽子矩阵$H = H \( hat(bold(beta))^(upright(M L E)) \) = \( h_(i \, j) \)_(1 lt.eq i \, j lt.eq n)$。它满足

#dmath($ W \( hat(bold(beta))^(upright("MLE")) \)^(1 \/ 2) frak(X) hat(bold(beta))^(upright("MLE")) = H tilde(bold(Y)) = (sum_(j = 1)^n h_(1 \, j) tilde(Y)_j \, dots.h \, sum_(j = 1)^n h_(n \, j) tilde(Y)_j)^top in bb(R)^n . $)

因此，为了预测 Y#sub[i];，我们可以考虑线性预测变量（针对所选连接 g）

#dmath($ hat(eta)_i = g \( hat(mu)_i \) = chevron.l hat(bold(beta))^(upright(M L E)) \, bold(x)_i chevron.r = \( frak(X) hat(bold(beta))^(upright(M L E)) \)_i = W_(i \, i) \( hat(bold(beta))^(upright(M L E)) \)^(- 1 \/ 2) med sum_(j = 1)^n h_(i \, j) tilde(Y)_j . $)

使用留一近似$hat(bold(beta))_(\( - i \))^(\( 1 \))$计算 Y#sub[i]; 的线性预测变量可得

#dmath($ hat(eta)_i^(\( - i \, 1 \)) = chevron.l hat(bold(beta))_(\( - i \))^(\( 1 \)) \, bold(x)_i chevron.r = frac(1, 1 - h_(i \, i)) hat(eta)_i - W_(i \, i) \( hat(bold(beta))^(upright(M L E)) \)^(- 1 \/ 2) frac(h_(i \, i), 1 - h_(i \, i)) tilde(Y)_i . $)

这允许使用帽子矩阵 H 高效地计算留一预测。这也促使我们研究广义交叉验证（GCV）损失，它是对留一交叉验证的一种近似，参见第4.2.2节，

#eqn("5.67", $ hat(frak(D))^(upright(G C V)) & = & 1 / n sum_(i = 1)^n v_i / phi med frak(d) (Y_i \, g^(- 1) \( hat(eta)_i^(\( - i \, 1 \)) \))\
 & = & 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\[] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (g^(- 1) \( hat(eta)_i^(\( - i \, 1 \)) \)) + kappa (h (g^(- 1) \( hat(eta)_i^(\( - i \, 1 \)) \))) #scale(x: 180%, y: 180%)[\]] . $)

#envblock([例5.30（高斯情形下的广义交叉验证损失）], [
我们研究同方差高斯情形下的广义交叉验证损失$hat(frak(D))^(upright(G C V))$，其中 v#sub[i];∕φ ≡ 1∕σ#super[2];，累积量函数为 κ(θ) = θ#super[2];∕2，典范连接为 g(μ) = h(μ) = μ。高斯情形下的广义交叉验证损失由下式给出：

#dmath($ hat(frak(D))^(upright(G C V)) = 1 / n sum_(i = 1)^n 1 / sigma^2 (Y_i - hat(eta)_i^(\( - i \, 1 \)))^2 \, $)

其中（线性）留一预测变量为

#dmath($ hat(eta)_i^(\( - i \, 1 \)) = chevron.l hat(bold(beta))_(\( - i \))^(\( 1 \)) \, bold(x)_i chevron.r = sum_(j = 1 \, j eq.not i)^n frac(h_(i \, j), 1 - h_(i \, i)) Y_j = frac(1, 1 - h_(i \, i)) hat(eta)_i - frac(h_(i \, i), 1 - h_(i \, i)) Y_i . $)

这给出了高斯情形下的广义交叉验证损失

#dmath($ hat(frak(D))^(upright(G C V)) = 1 / n sum_(i = 1)^n 1 / sigma^2 (frac(Y_i - hat(eta)_i, 1 - h_(i \, i)))^2 \, $)

其中帽子矩阵与 β 无关

#dmath($ H = frak(X) (frak(X)^top frak(X))^(- 1) frak(X)^top . $)

广义交叉验证损失可用于例如广义加性模型（GAM）拟合，其中需要一种高效且快速的交叉验证方法来选择正则化参数。广义交叉验证由 Craven–Wahba \[84\] 引入，但这些作者用$sum_(j = 1)^n h_(j \, j) \/ n$替换了 h#sub[i,i];。有$sum_(j = 1)^n h_(j \, j) = upright(t r a c e) \( H \) = q + 1$成立，因此，使用该近似我们得到

#dmath($ hat(frak(D))^(upright(G C V)) & approx & 1 / n sum_(i = 1)^n 1 / sigma^2 (frac(Y_i - hat(eta)_i, 1 - sum_(j = 1)^n h_(j \, j) \/ n))^2 = n / (n - \( q + 1 \))^2 sum_(i = 1)^n (Y_i - hat(eta)_i)^2 / sigma^2\
 & = & frac(n, n - \( q + 1 \)) hat(phi)^(upright(P)) / sigma^2 \, $)

其中$hat(phi)^(upright(P))$为高斯模型中的 Pearson 离散度估计，见 (5.30)。$square.filled.medium$
])

我们基于第 5.3.7 节所研究的索赔额的 Gamma GLM，给出一个数值例子。

#envblock([例 5.31（留一交叉验证）], [
本示例的目的是将广义交叉验证损失$hat(frak(D))^(upright(G C V))$与留一交叉验证损失$hat(frak(D))^(upright(l o o))$进行比较，见 (4.34)，前者是后者的一个近似。我们针对第 5.3.7 节所研究的 Gamma 索赔额模型进行这一比较。在本例中，可以精确计算留一交叉验证损失，因为我们只有 656 个索赔。

#tab("5.16", [模型 Gamma GLM2 的不同交叉验证损失比较], [#tablebody[
#table(
  columns: 2,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM2]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内损失$frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright(M L E)) \)$]],
  table.cell(align: left + horizon)[1.719],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折 CV 损失$hat(frak(D))^(upright(C V))$]],
  table.cell(align: left + horizon)[1.747],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[留一 CV 损失$hat(frak(D))^(upright(l o o))$]],
  table.cell(align: left + horizon)[1.756],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[广义交叉验证损失$hat(frak(D))^(upright(G C V))$]],
  table.cell(align: left + horizon)[1.758]
)
]])

结果见表5.16。首先，不同的交叉验证损失证实模型对数据存在轻微的（样本内）过拟合，这在基于656个观测估计7个回归参数时并不令人意外。其次，交叉验证损失给出的数值相近，此处留一交叉验证略大于十折交叉验证。第三，广义交叉验证损失$hat(frak(D))^(upright(G C V))$在本例中能够很好地近似留一交叉验证损失$hat(frak(D))^(upright(l o o))$。

表5.17给出了第5.2.4节模型Poisson GLM1的相应结果。首先，在这个包含610’206个观测的示例中，由于计算原因，计算留一交叉验证损失不可行。因此，我们依赖广义交叉验证损失作为近似。从表5.17的结果看，与十折交叉验证相比，这种近似似乎（相当）低估了损失。事实上，我们在其他示例中也观察到了这一点。$square.filled.medium$
])

#tab("5.17", [模型Poisson GLM1不同交叉验证损失的比较], [#tablebody[
#table(
  columns: 2,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Poisson GLM1]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内损失$frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright(M L E)) \)$]],
  table.cell(align: left + horizon)[24.101],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[十折交叉验证损失$hat(frak(D))^(upright(C V))$]],
  table.cell(align: left + horizon)[24.121],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[留一交叉验证损失$hat(frak(D))^(upright(l o o))$]],
  table.cell(align: left + horizon)[N/A],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[广义交叉验证损失$hat(frak(D))^(upright(G C V))$]],
  table.cell(align: left + horizon)[24.105]
)
]])

== 5.7　分类响应广义线性模型

读者会注意到，本章对广义线性模型（GLM）的讨论一直聚焦于单参数线性指数离散族（EDF）情形（5.1）。在许多精算应用中，我们还希望研究向量值参数指数族（EF）的例子（2.2）。我们简要讨论分类情形，因为该情形经常被使用。

=== 5.7.1　逻辑斯谛分类广义线性模型

我们回顾第 2.1.4 节中研究的分类分布的 EF 表示。我们取 ν 为有限集$cal(Y) = { 1 \, dots.h \, k + 1 }$上的计数测度。取值于$cal(Y)$的随机变量 Y 称为分类随机变量，水平$y in cal(Y)$可以是有序的或名义的。这促使我们对分类随机变量 Y 采用哑变量编码，从而得到

#eqn("5.68", $ T \( Y \) = \( upright(bold(1))_({ Y = 1 }) \, dots.h \, upright(bold(1))_({ Y = k }) \)^top in { 0 \, 1 }^k \, $)

因此，已选择 k + 1 作为参考水平。对于典范参数，其累积量函数和均值泛函分别为

#dmath($ kappa \( bold(theta) \) = log (1 + sum_(j = 1)^k e^(theta_j)) \, #h(2em) bold(p) = bb(E)_(bold(theta)) \[ T \( Y \) \] = nabla_(bold(theta)) kappa \( bold(theta) \) = frac(e^(bold(theta)), 1 + sum_(j = 1)^k e^(theta_j)) . $)

通过这些选择，我们得到分类分布的 EF 表示（令 θ#sub[k+1]; = 0）

#dmath($ d F \( y \; bold(theta) \) = exp {bold(theta)^top T \( y \) - log (1 + sum_(j = 1)^k e^(theta_j))} d nu \( y \) = product_(l = 1)^(k + 1) (frac(e^(theta_l), sum_(j = 1)^(k + 1) e^(theta_j)))^(upright(bold(1))_({ y = l })) d nu \( y \) . $)

T(Y) 的协方差矩阵为

#dmath($ Sigma \( bold(theta) \) = "Var"_(bold(theta)) \( T \( Y \) \) = nabla_(bold(theta))^2 kappa \( bold(theta) \) = "diag" \( bold(p) \) - bold(p) bold(p)^top in bb(R)^(k times k) . $)

假设对于响应变量 Y，我们具有特征信息$bold(x) in cal(X) subset { 1 } times bb(R)^q$。这使我们能够将该分类模型提升为 GLM。逻辑斯谛 GLM 对回归函数（1 ≤ l ≤ k）作如下假设：

#eqn("5.69", $ bold(x) med mapsto med p_l = p_l \( bold(x) \) = bb(P)_(bold(beta)) \[ Y = l \] = frac(exp chevron.l bold(beta)_l \, bold(x) chevron.r, 1 + sum_(j = 1)^k exp chevron.l bold(beta)_j \, bold(x) chevron.r) \, $)

对于回归参数。等价地，我们可以相对于参考水平重写这些回归概率，也就是说，我们考虑 1 ≤ l ≤ k 的线性预测器

#eqn("5.70", $ eta_l \( bold(x) \) = log (frac(bb(P)_(bold(beta)) \[ Y = l \], bb(P)_(bold(beta)) \[ Y = k + 1 \])) = chevron.l bold(beta)_l \, bold(x) chevron.r . $)

注意，这自然给出了典范连接 h，我们已在第 2.1.4 节中推导过它。定义特征$bold(x) in cal(X) subset { 1 } times bb(R)^q$对应的矩阵

#eqn("5.71", $ cal(X) = mat(delim: "(", bold(x)^top, 0, 0, dots.h.c, 0; 0, bold(x)^top, 0, dots.h.c, 0; 0, 0, bold(x)^top, dots.h.c, 0; dots.v, dots.v, dots.v, dots.down, dots.v; 0, 0, 0, dots.h.c, bold(x)^top) in bb(R)^(k times k \( q + 1 \)) . $)

在典范连接 h 下，这分别给出线性预测器和典范参数

#eqn("5.72", $ bold(theta) = h \( bold(p) \( bold(x) \) \) = bold(eta) \( bold(x) \) = cal(X) bold(beta) = \( chevron.l bold(beta)_1 \, bold(x) chevron.r \, dots.h \, chevron.l bold(beta)_k \, bold(x) chevron.r \)^top in Theta = bb(R)^k . $)

=== 5.7.2　分类模型中的最大似然估计

假设我们有 n 个独立观测 Y#sub[i];，它们分别具有特征$bold(x)_i in bb(R)^(q + 1)$和$bold(X)_i in bb(R)^(k times k \( q + 1 \))$，并服从逻辑斯谛分类 GLM（5.69），其中 1 ≤ i ≤ n。联合对数似然函数由下式给出，我们使用（5.72），

#dmath($ bold(beta) mapsto ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n [\( cal(X)_i bold(beta) \)^top T \( Y_i \) - kappa \( cal(X)_i bold(beta) \)] . $)

这为我们提供了得分方程

#dmath($ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = sum_(i = 1)^n cal(X)_i^top [T \( Y_i \) - nabla_(bold(theta)) kappa \( cal(X)_i bold(beta) \)] = sum_(i = 1)^n cal(X)_i^top [T \( Y_i \) - bold(p) \( bold(x)_i \)] = 0 \, $)

其中 p(x) 采用逻辑斯谛回归函数（5.69）。对于采用典范连接的得分方程，我们还可参考命题 5.1 中的第二种情形。接下来，我们计算 Fisher 信息矩阵，也可参考（3.16），

#dmath($ cal(I)_n \( bold(beta) \) = - bb(E)_(bold(beta)) [nabla_(bold(beta))^2 ell_(bold(Y)) \( bold(beta) \)] = sum_(i = 1)^n cal(X)_i^top Sigma_i \( bold(beta) \) cal(X)_i \, $)

以及 T(Y#sub[i];) 的协方差矩阵

#dmath($ Sigma_i \( bold(beta) \) = nabla_(bold(theta))^2 kappa \( cal(X)_i bold(beta) \) = "diag" \( bold(p) \( bold(x)_i \) \) - bold(p) \( bold(x)_i \) bold(p) \( bold(x)_i \)^top . $)

我们以与第5.1.4节类似的方式重写得分。对于一般连接 g(p) = η 和逆连接 p = g#super[−1];(η)，这分别需要以下分块对角矩阵

#eqn("5.73", $ W \( bold(beta) \) & = "diag" ((nabla_(bold(eta)) g^(- 1) \( bold(eta) \)\|_(bold(eta) = cal(X)_i bold(beta)))^top Sigma_i \( bold(beta) \)^(- 1) (nabla_(bold(eta)) g^(- 1) \( bold(eta) \)\|_(bold(eta) = cal(X)_i bold(beta))))_(1 lt.eq i lt.eq n)\
 & = "diag" ((nabla_(bold(p)) g \( bold(p) \)\|_(bold(p) = g^(- 1) \( cal(X)_i bold(beta) \)))^top Sigma_i \( bold(beta) \) (nabla_(bold(p)) g \( bold(p) \)\|_(bold(p) = g^(- 1) \( cal(X)_i bold(beta) \))))_(1 lt.eq i lt.eq n) \, $)

以及工作残差

#eqn("5.74", $ bold(R) \( bold(Y) \, bold(beta) \) = ((nabla_(bold(p)) g \( bold(p) \)\|_(bold(p) = g^(- 1) \( cal(X)_i bold(beta) \)))^top \( T \( Y_i \) - bold(p) \( bold(x)_i \) \))_(1 lt.eq i lt.eq n) . $)

由于我们采用典范连接 g = h 和 g#super[−1]; = ∇#sub[θ]; κ，可以使用简化的分块对角矩阵

#dmath($ W \( bold(beta) \) = upright(d i a g) (Sigma_1 \( bold(beta) \) \, dots.h \, Sigma_n \( bold(beta) \)) med in med bb(R)^(k n times k n) \, $)

以及工作残差

#dmath($ bold(R) \( bold(Y) \, bold(beta) \) = (Sigma_i \( bold(beta) \)^(- 1) (T \( Y_i \) - bold(p) \( bold(x)_i \)))_(1 lt.eq i lt.eq n) med in med bb(R)^(k n) . $)

最后，我们定义设计矩阵

#dmath($ frak(X) = vec(bold(X)_1, bold(X)_2, dots.v, bold(X)_n) med in med bb(R)^(k n times k \( q + 1 \)) . $)

综合以上内容，我们得到得分方程

#eqn("5.75", $ s \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) = frak(X)^top W \( bold(beta) \) bold(R) \( bold(Y) \, bold(beta) \) = 0 . $)

现在它与命题 5.1 中的形式完全相同。于是，Fisher 评分法/IRLS 算法使我们能够通过下式递推计算$bold(beta) in bb(R)^(k \( q + 1 \))$的 MLE

#dmath($ hat(bold(beta))^(\( t \)) mapsto hat(bold(beta))^(\( t + 1 \)) = (frak(X)^top W \( hat(bold(beta))^(\( t \)) \) frak(X))^(- 1) frak(X)^top W \( hat(bold(beta))^(\( t \)) \) (frak(X) hat(bold(beta))^(\( t \)) + bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \)) . $)

在适当的正则条件下，MLE 具有渐近正态性

#dmath($ hat(bold(beta))_n^(upright("MLE")) approx^(upright("(d)")) cal(N) (bold(beta) \, cal(I)_n \( bold(beta) \)^(- 1)) \, $)

当样本量 n 较大时。这使我们能够应用 Wald 检验 (5.32) 进行参数向后剔除。此外，可以利用来自分类交叉熵损失函数 (4.19) 的单位偏差来分析样本内和样本外损失。

#envblock([注 5.32], [
上述推导是在典范连接选择下针对分类分布完成的。然而，这些考虑对向量值参数指数族（EF）内更一般的连接 g 同样成立。也就是说，式 (5.73) 中的分块对角矩阵 W(β) 与式 (5.74) 中的工作残差 R(Y, β) 为一般向量值参数指数族（EF）示例提供了得分方程 (5.75)，其中将分类概率 p 替换为均值$mu = bb(E)_(bold(beta)) \[ T \( Y \) \]$。
])

== 5.8　回归建模的进一步专题

回归建模中还有一些我们尚未讨论的专题和工具。其中一些将在下文选定的章节中考虑，另一些要点仅在此提及，不作详细展开。

=== 5.8.1　纵向数据与随机效应

上文研究的 GLM 一直在考虑横截面数据，这意味着我们固定一个时间期 t，并以孤立的方式研究该时间期。依赖时间的扩展称为纵向数据或面板数据。考虑保单 1 ≤ i ≤ n 和时间点 t ≥ 1 的数据时间序列 (Y#sub[i,t];, x#sub[i,t];)。于是，对于响应变量 Y#sub[i,t]; 的预测，我们可以对保单 i 的个体过去历史进行回归，该历史由数据给出

#dmath($ cal(D)_(i \, t) = {Y_(i \, 1) \, dots.h \, Y_(i \, t - 1) \, bold(x)_(i \, 1) \, dots.h \, bold(x)_(i \, t)} . $)

特别地，我们可以考察 Y#sub[i,t]; 在给定$cal(D)_(i \, t)$的条件下的分布，

#dmath($ Y_(i \, t) \| zws_(cal(D)_(i \, t)) med tilde.op med F \( dot.op \| cal(D)_(i \, t) \; theta \) \, $)

其中典范参数 θ ∈ Θ，且$F \( dot.op \| cal(D)_(i \, t) \; theta \)$是指数离散族（EDF）的成员。对于 GLM，我们选择连接函数 g 并作如下假设

#eqn("5.76", $ g (bb(E)_(bold(beta)) \[ Y_(i \, t) \| cal(D)_(i \, t) \]) = chevron.l bold(beta) \, bold(z)_(i \, t) chevron.r \, $)

其中$bold(z)_(i \, t) in bb(R)^(q + 1)$是一个 (q + 1) 维且$sigma \( cal(D)_(i \, t) \)$-可测的特征向量，回归参数$bold(beta) in bb(R)^(q + 1)$描述跨所有保单 1 ≤ i ≤ n 的共同系统效应。这给出一个广义自回归模型，并且如果我们具有马尔可夫性质

#dmath($ F \( dot.op divides cal(D)_(i \, t) \; theta \) =^(upright("(d)")) F \( dot.op divides Y_(i \, t - 1) \, bold(x)_(i \, t) \; theta \) #h(2em) upright("对所有 ") t gt.eq 2 upright(" 且 ") theta in Theta \, $)

我们得到一阶广义自回归模型。这些纵向模型使人们能够对经验费率进行建模，例如在汽车保险中，过去的索赔历史直接影响未来的保险价格；我们参见关于奖惩系统（BMS）的注 5.15。

下一层次的复杂性是通过用保单 i 特有的随机效应 B#sub[i]; 扩展回归结构 (5.76) 而得到的，从而我们可以假设

#eqn("5.77", $ g (bb(E)_(bold(beta)) \[ Y_(i \, t) \| cal(D)_(i \, t) \, bold(B)_i \]) = chevron.l bold(beta) \, bold(z)_(i \, t) chevron.r + chevron.l bold(B)_i \, bold(w)_(i \, t) chevron.r \, $)

其中 w#sub[i,t]; 是$sigma \( cal(D)_(i \, t) \)$-可测的特征向量。回归参数 β 于是描述在整个保单组合 1 ≤ i ≤ n 上共同的固定系统效应，而 B#sub[i]; 描述依赖保单的随机效应（假定已归一化到$bb(E) \[ bold(B)_i \] = 0$）。通常假定 B#sub[1];, …, B#sub[n]; 是中心化的且为 i.i.d.。此类效应称为静态随机效应，因为它们不依赖于时间，并且也可以在贝叶斯意义下解释。

最后，将这些静态随机效应扩展为动态随机效应 B#sub[i,t];（t ≥ 1），可得到所谓的状态空间模型，其中线性状态空间模型是最流行的例子，并使用卡尔曼滤波\[207\] 进行拟合。

=== 5.8.2　GLM 框架之外的回归模型

GLM框架有若干种修改方式。

==== 广义线性回归函数的同类方法

GLM最常见的修改涉及回归结构，即线性预测器中的内积

#dmath($ bold(x) med mapsto med g \( mu \) = eta = chevron.l bold(beta) \, bold(x) chevron.r \, $)

由另一个回归函数替换。一种流行的替代方案是广义可加模型(GAMs)框架。GAMs可追溯至Hastie–Tirshirani \[181, 182\]，标准参考文献为Wood \[384\]。GAMs考虑回归函数

#eqn("5.78", $ bold(x) med mapsto med g \( mu \) = eta = beta_0 + sum_j beta_j s_j \( x_j \) \, $)

其中$s_j : bb(R) arrow.r bb(R)$为自然三次样条。自然三次样条s#sub[j];是通过在所谓节点处拼接三次函数得到的。一个GAM在每个三次样条s#sub[j];中可拥有的节点数，与数据1 ≤ i ≤ n中不同水平x#sub[i,j];的数量一样多。一般而言，这会引出非常灵活的回归模型；为控制样本内过拟合需应用正则化，关于正则化我们还可参考 Sect. 6.2。正则化需要设定调优参数，而有效确定该调优参数可使用广义交叉验证，见 Sect. 5.6。然而，拟合GAMs的计算量可能很大；对于包含100万份保单且涉及20个特征分量的保单组合，校准可能已经非常缓慢。此外，回归函数(5.78)并不（直接）允许采用数据驱动方法寻找特征分量之间的交互作用。出于这些原因，本专著不再进一步研究GAMs。

分类与回归树(CARTs)框架是对回归函数的一种修改，能够考虑特征分量之间的交互作用。CARTs由Breiman等人\[54\]于1984年提出，如今仍以其原始形式使用。回归树旨在将特征空间$cal(X)$划分为有限个互不相交的子集$cal(X)_t$，1 ≤ t ≤ T，使得同一子集$bold(x)_i in cal(X)_t$中的所有保单(Y#sub[i];, x#sub[i];)关于回归任务（以及所选的损失函数）满足某种同质性。于是CART回归函数定义为

#dmath($ bold(x) mapsto mu \( bold(x) \) = sum_(t = 1)^T hat(mu)_t upright(bold(1))_({ bold(x) in cal(X)_t }) \, $)

其中$hat(mu)_t$是$cal(X)_t$上的同质均值估计量。这些CART是集成方法中常用的构建模块，集成方法将不同回归函数组合起来；我们提及主要依赖CART的随机森林和提升算法。随机森林由Breiman \[52\]提出，提升算法由Valiant \[362\]、Kearns–Valiant \[209, 210\]、Schapire \[328\]、Freund \[139\]以及Freund–Schapire \[140\]推广。如今提升算法属于最强大的预测回归方法之一，我们提及Chen–Guestrin \[71\]的XGBoost算法，该算法已在许多竞赛中获胜。我们在本讲义中不再进一步研究CART和提升算法，因为这些方法也有一些缺点。例如，所得回归函数不连续，也不便于将数据外推到（观测到的）特征空间之外，比如当存在时间成分时。此外，它们在处理文本数据等非结构化数据时更为困难。关于精算学中CART和提升算法的更多内容，我们参考Denuit等\[100\]以及Ferrario–Hämmerli \[125\]。

==== 其他分布模型

上述理论一直依赖EDF，但当然我们也可以研究任何其他分布函数族。EDF的一个明显缺点是它只考虑轻尾分布函数，即矩母函数在原点附近存在的分布函数。如果数据重尾性更强，可能需要先变换数据，再对变换后的数据使用EDF（缺点是会失去平衡性质），或者选择另一个分布函数族。变换已在注2.11和第5.3.9节中讨论。精算文献中研究过的另外两个分布族是广义第二类贝塔（GB2）分布，见Venter \[369\]、Frees等\[137\]和Chan等\[66\]，以及非齐次相位型（IHP）分布，见Albrecher等\[8\]和Bladt \[37\]。GB2族是一个4参数族，它嵌套了若干例子，如伽马分布、Weibull分布、Pareto分布和Lomax分布，见Chan等\[66\]中的表B1。GB2分布在y \> 0时的密度为

#eqn("5.79", $ f \( y \; a \, b \, alpha_1 \, alpha_2 \) & = & frac(frac(\| a \|, b) (y / b)^(a alpha_1 - 1), B \( alpha_1 \, alpha_2 \) (1 + (y / b)^a)^(alpha_1 + alpha_2))\
 & = & frac(frac(\| a \|, y), B \( alpha_1 \, alpha_2 \)) (frac((y / b)^a, 1 + (y / b)^a))^(alpha_1) (frac(1, 1 + (y / b)^a))^(alpha_2) \, $)

其中尺度参数b \> 0，形状参数$a in bb(R)$以及α#sub[1];、α#sub[2]; \> 0，贝塔函数为

#dmath($ B \( alpha_1 \, alpha_2 \) = frac(Gamma \( alpha_1 \) Gamma \( alpha_2 \), Gamma \( alpha_1 + alpha_2 \)) . $)

考虑变量y↦z = (y∕b)#super[a];∕(1 + (y∕b)#super[a];) ∈ (0, 1)的修正逻辑斯谛变换。由此得到贝塔密度

#dmath($ f \( z \; alpha_1 \, alpha_2 \) = frac(z^(alpha_1 - 1) \( 1 - z \)^(alpha_2 - 1), B \( alpha_1 \, alpha_2 \)) . $)

因此，GB2分布可以通过贝塔分布的变换得到。后者使得我们可以由Z ∼Beta(α#sub[1];, α#sub[2];)模拟服从GB2分布的随机变量Y。

服从GB2分布的随机变量Y的一阶矩为

#dmath($ bb(E)_(a \, b \, alpha_1 \, alpha_2) \[ Y \] med = med frac(B \( alpha_1 + 1 \/ a \, alpha_2 - 1 \/ a \), B \( alpha_1 \, alpha_2 \)) med b \, $)

其中− α#sub[1]; a \< 1 \< α#sub[2]; a。注意，当a \> 0时，Y的生存函数是正则变化的，尾部指数为α#sub[2]; a \> 0。因此，我们可以用GB2族建模类Pareto尾部；关于正则变化，我们参考(1.3)。

如 Frees 等人\[137\] 所提出的，可以为 b \> 0 引入回归结构，方法是选择对数连接并设定

#dmath($ log (bb(E)_(a \, b \, alpha_1 \, alpha_2) \[ Y \]) = log (frac(B \( alpha_1 + 1 \/ a \, alpha_2 - 1 \/ a \), B \( alpha_1 \, alpha_2 \))) + chevron.l bold(beta) \, bold(x) chevron.r . $)

β 的 MLE 可能带来一些挑战，因为它依赖于冗余参数 a、α#sub[1];、α#sub[2];。在最近的一篇论文 Li 等人\[251\] 中，有人提出将这种 GB2 回归扩展为复合回归模型；复合模型将在下文第 6.4.4 节讨论。本节到此结束，更多示例请参阅文献。

=== 5.8.3　分位数回归

==== 弹球损失函数

上文引入的 GLM 旨在估计由特征 x 解释的随机变量 Y 的均值$mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) \[ Y \]$。由于在出现大额索赔的情形下均值估计可能相当敏感，更为稳健的分位数回归近来受到了一定关注。分位数回归由 Koenker–Bassett \[220\] 引入。其思想是，不再估计随机变量 Y 的均值 μ，而是尝试估计其在给定 τ ∈ (0, 1) 下的 τ-分位数。τ-分位数由 Y 的分布函数 F 的广义逆 F#super[−1];(τ) 给出，即

#eqn("5.80", $ F^(- 1) \( tau \) = inf {y in bb(R) \; med F \( y \) gt.eq tau} . $)

考虑针对$y in frak(C)$（Y 的支撑集的凸闭包）和行动$a in bb(A) = bb(R)$的弹球损失函数

#eqn("5.81", $ \( y \, a \) mapsto L_tau \( y \, a \) = \( y - a \) (tau - upright(bold(1))_({ y - a < 0 })) gt.eq 0 . $)

这为我们提供了在 Y ∼ F 和行动$a in bb(A)$下的期望损失

#dmath($ bb(E)_F \[ L_tau \( Y \, a \) \] & = bb(E)_F [\( Y - a \) (tau - upright(bold(1))_({ Y < a }))]\
 & = \( tau - 1 \) bb(E)_F [\( Y - a \) upright(bold(1))_({ Y < a })] + tau bb(E)_F [\( Y - a \) upright(bold(1))_({ Y gt.eq a })]\
 & = \( tau - 1 \) integral_(- oo)^a \( y - a \) d F \( y \) + tau integral_a^oo \( y - a \) d F \( y \) . $)

目标是找到使该期望损失最小化的最优行动$hat(a) \( F \)$，见 (4.24)，

#dmath($ a \( F \) in frak(A) \( F \) = arg min_(a in cal(A)) bb(E)_F \[ L_tau \( Y \, a \) \] . $)

注意，目前我们尚不知道这个最小化问题的解是否为单点。出于这个原因，我们（在存在的前提下）将解表述为集值泛函$frak(A)$，见 (4.25)。

我们使用莱布尼茨法则计算期望损失的得分方程

#dmath($ frac(partial, partial a) bb(E)_F \[ L_tau \( Y \, a \) \] & = - \( tau - 1 \) integral_(- oo)^a d F \( y \) - tau integral_a^oo d F \( y \)\
 & = - \( tau - 1 \) F \( a \) - tau \( 1 - F \( a \) \) = F \( a \) - tau =^(!) 0 . $)

假设分布 F 是连续的。这意味着 F(F#super[−1];(τ)) = τ，并且我们有

#dmath($ F^(- 1) \( tau \) in frak(A) \( F \) = arg min_(a in cal(A)) bb(E)_F \[ L_tau \( Y \, a \) \] . $)

事实上，使用弹球损失，我们刚刚看到 τ-分位数在连续分布类中是可诱发的，见定义 4.18。

为了得到更一般的结果，我们需要对（集值）τ-分位数给出更一般的定义。

#eqn("5.82", $ Q_tau \( F \) = {y in bb(R) \; med lim_(z arrow.t y) F \( z \) lt.eq tau lt.eq F \( y \)} . $)

这定义了一个闭区间，其下端点对应于 (5.80) 中给出的广义逆 F#super[−1];(τ)。完全类似于关于均值泛函可引出性的定理 4.19，我们对 τ-分位数有如下结论；该结果可追溯到 Thomson \[351\] 和 Saerens \[326\]。

#envblock([定理 5.33（Gneiting \[162, 定理 9\]，无证明）], [
设$cal(F)$为区间$frak(C) subset.eq bb(R)$上的一类分布函数，并选择分位数水平 τ ∈ (0, 1)。
])

#bullist((
[
τ-分位数 (5.82) 相对于$cal(F)$是可引出的。
],
[
假设损失函数$L : frak(C) times bb(A) arrow.r bb(R)_(+)$对区间$frak(C) = bb(A) subset.eq bb(R)$满足第 92 页的 (L0)-(L2)。L 相对于$frak(C)$上的紧支撑分布类$cal(F)$对 τ-分位数 (5.82) 是相合的，当且仅当 L 具有如下形式
#dmath($ L \( y \, a \) = \( G \( y \) - G \( a \) \) \( tau - upright(bold(1))_({ y - a < 0 }) \) \, $)
其中 G 是$frak(C)$上的非减函数。
],
[
如果 G 在$frak(C)$上严格递增，并且对所有$F in cal(F)$，$bb(E)_F \[ G \( Y \) \]$存在且有限，则上述损失函数 L 相对于类$cal(F)$对 τ-分位数 (5.82) 是严格相合的。
]
,))

定理 5.33 刻画了分位数估计的严格相合损失函数，弹球损失是 G(y) = y 的特殊情形。

==== 分位数回归

分位数回归的思想是为 τ-分位数建立回归模型。假设有一个数据 (Y, x)，其给定$bold(x) in { 1 } times bb(R)^q$的条件 τ-分位数可由回归函数描述

#dmath($ bold(x) med mapsto med g (F_(Y \| bold(x))^(- 1) \( tau \)) = chevron.l bold(beta)_tau \, bold(x) chevron.r \, $)

其中$g : frak(C) arrow.r bb(R)$是严格单调且光滑的连接函数，$bold(beta)_tau in bb(R)^(q + 1)$是回归参数。现在的目标是根据独立数据 (Y#sub[i];, x#sub[i];)，1 ≤ i ≤ n，估计该回归参数。由 (5.81) 给出的弹球损失 L#sub[τ]; 为我们提供了如下优化问题

#dmath($ hat(bold(beta))_tau = arg min_(bold(beta) in bb(R)^(q + 1)) sum_(i = 1)^n L_tau (Y_i \, g^(- 1) chevron.l bold(beta) \, bold(x)_i chevron.r) . $)

这进而使我们能够将相应的 τ-分位数估计为特征信息 x 的函数。对于 τ = 1∕2，我们通过下式估计中位数

#dmath($ hat(F)_(Y \| bold(x))^(- 1) \( 1 \/ 2 \) = g^(- 1) ⟨hat(bold(beta))_(1 \/ 2) \, bold(x)⟩ . $)

从这个简短的小节可以得出结论：我们可以对任何可引出的量 a(F) 进行回归，即存在一个损失函数，该损失函数在$F in cal(F)$上对 a(F) 是严格一致的。关于分位数回归的更多内容，我们参考 Uribe–Guillén \[361\] 的专著，一篇有趣的论文是 Dimitriades 等\[106\]。我们将在下文第 11.2 节研究深度网络中的分位数回归。
