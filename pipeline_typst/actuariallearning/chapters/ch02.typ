#import "../template.typ": *

= 第 2 章　指数离散族

本章介绍指数族（EF）和指数离散族（EDF）。单参数指数族由英国统计学家 Fisher 爵士于1934年提出\[128\]，并在1935年至1936年间由 Darmois \[88\]、Koopman \[223\] 和 Pitman \[306\] 推广到向量值参数。它是统计建模中最常用的分布函数族；其中包括高斯分布、伽马分布、二项分布和泊松分布。其参数化采用一种便于统计建模的特殊形式。指数族（EF）可以通过构造性方式引入，从而给出该分布函数族的主要性质。本章遵循 Jørgensen \[201–203\] 和 Barndorff-Nielsen \[23\]，并基于这一构造性引入陈述最重要的结果。这为我们提供了一个统一的记号，将有助于我们的目的。

== 2.1　指数族

=== 2.1.1　定义与性质

我们关于$bb(R)$上的 σ有限测度 ν 定义指数族（EF）。本节结果可推广到$bb(R)^m$上的 σ有限测度，但就我们的目的而言这种推广并非必要。选取整数$k in bb(N)$，并选择可测函数$a : bb(R) arrow.r bb(R)$和$T : bb(R) arrow.r bb(R)^k$。#footnote[我们也可以对 T 使用粗体记号，因为$T \( y \) in bb(R)^k$是向量值的，但我们更倾向于不对（向量值）函数使用粗体记号。] 对于典范参数$bold(theta) in bb(R)^k$，考虑拉普拉斯变换

#dmath($ frak(L) \( bold(theta) \) = integral_(bb(R)) exp {bold(theta)^top T \( y \) + a \( y \)} d nu \( y \) . $)

假设该拉普拉斯变换不恒等于 + ∞。有效域定义为

#eqn("2.1", $ bold(Theta) = {bold(theta) in bb(R)^k \; med frak(L) \( bold(theta) \) < oo} med subset.eq med bb(R)^k . $)

引理2.1. 有效域$bold(Theta) subset.eq bb(R)^k$是凸集。

有效域 Θ 不一定是开集，但在许多应用中它是开的。反例见 Lehmann \[244\] 第1章问题4.1，以及下文第2.1.3节中的逆高斯例子。

引理2.1的证明。选择$bold(theta)_i in bb(R)^k$，i = 1, 2，满足$frak(L) \( bold(theta)_i \) < oo$。设定 θ = c θ#sub[1]; + (1 − c)θ#sub[2];，其中 c ∈ (0, 1)。我们对范数 p = 1∕c 和 q = 1∕(1 − c) 应用 Hölder 不等式，

#dmath($ frak(L) \( bold(theta) \) & = integral_(bb(R)) exp {\( c bold(theta)_1 + \( 1 - c \) bold(theta)_2 \)^top T \( y \) + a \( y \)} d nu \( y \)\
 & = integral_(bb(R)) exp {bold(theta)_1^top T \( y \) + a \( y \)}^c exp {bold(theta)_2^top T \( y \) + a \( y \)}^(1 - c) d nu \( y \)\
 & lt.eq frak(L) \( bold(theta)_1 \)^c frak(L) \( bold(theta)_2 \)^(1 - c) < oo . $)

这意味着 θ ∈ Θ，并证明了结论。□

我们在有效域 Θ 上定义累积量函数

#dmath($ kappa : bold(Theta) arrow.r bb(R) \, #h(2em) bold(theta) mapsto kappa \( bold(theta) \) = upright("log") frak(L) \( bold(theta) \) . $)

#overview[定义2.2. 关于$bb(R)$上的 σ有限测度 ν 且累积量函数为$kappa : bold(Theta) arrow.r bb(R)$的指数族（EF），由$bb(R)$上具有如下形式的分布函数 F 给出]

#eqn("2.2", $ d F \( y \; bold(theta) \) = f \( y \; bold(theta) \) d nu \( y \) = exp {bold(theta)^top T \( y \) - kappa \( bold(theta) \) + a \( y \)} d nu \( y \) \, $)

#overview[对于典范参数$bold(theta) in bold(Theta) subset.eq bb(R)^k$。]

注 2.3。

#bullist((
[
指数族(EF) (2.2) 的定义假定：有效域$bold(Theta) subset.eq bb(R)^k$已按 (2.1) 所述，由$a : bb(R) arrow.r bb(R)$和$T : bb(R) arrow.r bb(R)^k$的选择构造得到。这在 (2.2) 的上下文文字中并未明确说明。
],
[
该 EF 的任意随机变量 Y ∼ F(⋅;θ) 的支撑集不依赖于典范参数 θ ∈ Θ 的显式选择，而仅依赖于$bb(R)$上 σ-有限测度 ν 的选择；并且分布函数 F(⋅;θ) 关于 ν 相互绝对连续（等价）。
],
[
在统计学中，主要关注对象是典范参数 θ。对参数估计而言重要的是，函数 a(⋅) 不涉及典范参数。因此，它对参数估计无关紧要，而（仅）起到归一化作用，使 (2.2) 中的 F 成为正规的分布函数。事实上，这是统计与精算文献中常用来引入 EF 的方式，但在后一种引入方式中，我们失去了对累积量函数 κ 的更深层解释，也无法立即看出它具有哪些性质。
],
[
k ≥ 2 的情形给出向量值典范参数 θ。k = 1 的情形给出单参数 EF；若进一步有 T(y) = y，则称为单参数线性 EF。
]
,))

定理 2.4。假定有效域 Θ 具有非空内部。对固定的 θ 选择 Y ∼ F(⋅;θ)。对于充分小的$bold(r) in bb(R)^k$，T(Y) 的矩母函数为

#dmath($ M_(T \( Y \)) \( bold(r) \) = bb(E)_(bold(theta)) [exp {bold(r)^top T \( Y \)}] = exp {kappa \( bold(theta) + bold(r) \) - kappa \( bold(theta) \)} \, $)

其中期望算子$bb(E)_(bold(theta))$标示出为 Y 选定的典范参数 θ。

证明。选择……和$bold(r) in bb(R)^k$，使其足够小，从而……。我们得到

#dmath($ M_(T \( Y \)) \( bold(r) \) & = integral_(bb(R)) exp {\( bold(theta) + bold(r) \)^top T \( y \) - kappa \( bold(theta) \) + a \( y \)} d nu \( y \)\
 & = exp {kappa \( bold(theta) + bold(r) \) - kappa \( bold(theta) \)} integral_(bb(R)) exp {\( bold(theta) + bold(r) \)^top T \( y \) - kappa \( bold(theta) + bold(r) \) + a \( y \)} d nu \( y \)\
 & = exp {kappa \( bold(theta) + bold(r) \) - kappa \( bold(theta) \)} \, $)

其中最后一个恒等式源于 EF 的支撑集不依赖于典范参数的显式选择这一事实。□

定理 2.4 有几个直接推论。首先，在任一内点处，矩母函数 r↦M#sub[T(Y )];(r)（在原点邻域内）和累积量函数 θ↦κ(θ) 都具有任意阶导数；并且与第 1.2 节类似，T(Y) 的各阶矩均存在，另见 (1.1)。各阶矩的存在意味着 T(Y) 的分布函数不可能具有正则变化尾部。

#overview[推论 2.5。假设其非空。累积量函数 θ↦κ(θ) 是凸的，并且对于 Y ∼ F(⋅;θ)，其中]

#dmath($ mu = bb(E)_(bold(theta)) [T \( Y \)] = nabla_(bold(theta)) kappa \( bold(theta) \) #h(2em) upright(" 且 ") #h(2em) upright("Var")_(bold(theta)) (T \( Y \)) = nabla_(bold(theta))^2 kappa \( bold(theta) \) \, $)

#overview[其中 ∇#sub[θ]; 是梯度，$nabla_(bold(theta))^2$是关于向量 θ 的 Hessian 矩阵。]

与$T : bb(R) arrow.r bb(R)^k$类似，我们不会对（多维）均值使用粗体记号，因为后文我们将把均值$mu = mu \( bold(theta) \) in bb(R)^k$理解为典范参数 θ 的函数；关于粗体记号，参见第 1 页脚注 1。

证明。对于原点附近所有充分小的$bold(r) in bb(R)^k$，矩母函数的存在蕴含一阶矩和二阶矩存在。对于一阶矩，我们得到

#dmath($ mu = bb(E)_(bold(theta)) [T \( Y \)] = nabla_(bold(r)) M_(T \( Y \)) \( bold(r) \)\| zws_(bold(r) = 0) = exp {kappa \( bold(theta) + bold(r) \) - kappa \( bold(theta) \)} nabla_(bold(r)) kappa \( bold(theta) + bold(r) \)\| zws_(bold(r) = 0) = nabla_(bold(theta)) kappa \( bold(theta) \) . $)

将$T \( Y \) in bb(R)^k$的第 j 个分量记为 T#sub[j];(Y)。对于 1 ≤ j, l ≤ k，我们有

#dmath($ bb(E)_(bold(theta)) [T_j \( Y \) T_l \( Y \)] & = & frac(partial^2, partial r_j partial r_l) M_(T \( Y \)) \( bold(r) \)\| zws_(bold(r) = 0)\
 & = & exp {kappa \( bold(theta) + bold(r) \) - kappa \( bold(theta) \)} (frac(partial^2, partial r_j partial r_l) kappa \( bold(theta) + bold(r) \) + frac(partial, partial r_j) kappa \( bold(theta) + bold(r) \) frac(partial, partial r_l) kappa \( bold(theta) + bold(r) \))\| zws_(bold(r) = 0)\
 & = & (frac(partial^2, partial theta_j partial theta_l) kappa \( bold(theta) \) + frac(partial, partial theta_j) kappa \( bold(theta) \) frac(partial, partial theta_l) kappa \( bold(theta) \)) . $)

这意味着协方差

#dmath($ upright("Cov")_(bold(theta)) \( T_j \( Y \) \, T_l \( Y \) \) = frac(partial^2, partial theta_j partial theta_l) kappa \( bold(theta) \) . $)

κ 的凸性可由以下事实推出：$nabla_(bold(theta))^2 kappa \( bold(theta) \)$是 T(Y) 的半正定协方差矩阵（对所有情形）。证明完毕。□

#overview[假设 2.6（最小表示）。我们假设有效域 Θ 的内部非空，且累积量函数 κ 在该内部上严格凸。]

注记 2.7。

#bullist((
[
在本讲义中，我们将始终在假设 2.6 下工作，而不作明确说明。该假设将累积量函数 κ 的性质由凸性（见推论 2.5）加强为严格凸性。这一加强意味着均值函数 θ↦μ = μ(θ) = ∇#sub[θ]; κ(θ) 可逆；这是典范连接所需要的，见下文定义 2.8。
],
[
κ 的严格凸性意味着 T(Y) 的协方差矩阵$nabla_(bold(theta))^2 kappa \( bold(theta) \)$是正定的，并且对所有情形均具有满秩 k，见推论 2.5。这一性质很重要，否则典范参数 θ 不具有可识别性，因为 T(Y) 的各分量之间存在线性相关性。
],
[
在数学上，这一严格凸性并非限制，因为可以通过在所谓的最小表示下工作而得到它。如果协方差矩阵$nabla_(bold(theta))^2 kappa \( bold(theta) \)$不具有满秩 k，则选择 k 是“非最优的”，因为问题位于更小的维数中。因此，不失一般性，我们可以且将会假设在这一称为最小表示的更小维数中工作；关于最小表示的严格推导，参见 Barndorff-Nielsen \[23\] 第 8.1 节。
]
,))

定义 2.8。典范连接由 h = (∇#sub[θ]; κ)#super[−1]; 定义。

将典范连接 h 应用于均值，在假设 2.6 下意味着

#dmath($ h (mu) = h (bb(E)_(bold(theta)) [T \( Y \)]) = bold(theta) \, $)

对于 Y ∼ F(⋅;θ) 的均值$mu = bb(E)_(bold(theta)) \[ T \( Y \) \]$，具有。

#overview[注 2.9（对偶参数空间）。假设 2.6 保证典范连接 h 定义良好，并且我们既可采用典范参数表示，也可采用其对偶（均值）参数表示$mu = bb(E)_(bold(theta)) [T \( Y \)] in cal(M)$，其中]

#eqn("2.3", $ cal(M) =^(upright("def.")) nabla_(bold(theta)) kappa \( circle(bold(Theta)) \) = {nabla_(bold(theta)) kappa \( bold(theta) \) \; med bold(theta) in circle(bold(Theta))} subset.eq bb(R)^k . $)

#overview[κ 的严格凸性意味着这两种参数化之间存在一一对应关系。Θ 称为有效域，$cal(M)$称为对偶参数空间或均值参数空间。]

在下文第 2.2.4 节中，我们引入累积量函数 κ 应满足的另一个性质，称为陡峭性。这一附加性质给出了给定 EF 的随机变量 T(Y) 的支撑$frak(T)$与对偶参数空间$cal(M)$的边界之间的关系。该陡峭性性质对参数估计很重要。

=== 2.1.2　单参数线性 EF：计数变量示例

我们首先给出基于$bb(N)_0$上计数测度的单参数离散线性 EF 示例。由于我们在维度 k = 1 下工作，本节将粗体 θ 替换为标量$theta in bold(Theta) subset.eq bb(R)$。

==== 伯努利分布作为单参数线性 EF

对于参数 p ∈ (0, 1) 的伯努利分布，我们选取 {0, 1} 上的计数测度作为 ν。我们作如下选择：T(y) = y，

#dmath($ a \( y \) = 0 \, quad kappa \( theta \) = upright("log") \( 1 + e^theta \) \, quad p = kappa' \( theta \) = frac(e^theta, 1 + e^theta) \, quad theta = h \( p \) = upright("log") (frac(p, 1 - p)) \, $)

对于有效域$bold(Theta) = bb(R)$、对偶参数空间$cal(M) = \( 0 \, 1 \)$以及 Y = T(Y) 的支撑$frak(T) = { 0 \, 1 }$。通过上述选择，我们有

#dmath($ d F \( y \; theta \) = exp {theta y - upright("log") \( 1 + e^theta \)} d nu \( y \) = (frac(e^theta, 1 + e^theta))^y (frac(1, 1 + e^theta))^(1 - y) d nu \( y \) . $)

θ↦κ′(θ) 是 logistic 或 sigmoid 函数，典范连接 p↦h(p) 是 logit 函数。均值和方差由下式给出

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) = p quad upright(" 且 ") quad upright("Var")_theta (Y) = kappa'' \( theta \) = frac(e^theta, \( 1 + e^theta \)^2) = p \( 1 - p \) \, $)

并且概率权重对于$y in frak(T) = { 0 \, 1 }$满足

#dmath($ bb(P)_theta \[ Y = y \] = p^y \( 1 - p \)^(1 - y) . $)

==== 作为单参数线性指数族的二项分布

对于参数为$n in bb(N)$和 p ∈ (0, 1) 的二项分布，我们选择 {0, …, n} 上的计数测度作为 ν。我们作如下选择：T(y) = y，

#dmath($ a \( y \) = upright("log") binom(n, y) \, #h(-1em) quad kappa \( theta \) = n upright("log") \( 1 + e^theta \) \, #h(-1em) quad mu = kappa' \( theta \) = frac(n e^theta, 1 + e^theta) \, #h(-1em) quad theta = h \( mu \) = upright("log") (frac(mu, n - mu)) \, $)

对于有效域$bold(Theta) = bb(R)$、对偶参数空间$cal(M) = \( 0 \, n \)$以及 Y = T(Y) 的支撑$frak(T) = { 0 \, dots.h \, n }$。作出这些选择后，我们有

#dmath($ d F \( y \; theta \) = binom(n, y) exp {theta y - n upright("log") \( 1 + e^theta \)} d nu \( y \) = binom(n, y) (frac(e^theta, 1 + e^theta))^y (frac(1, 1 + e^theta))^(n - y) d nu \( y \) . $)

均值和方差由下式给出

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) = n p #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (Y) = kappa'' \( theta \) = n frac(e^theta, \( 1 + e^theta \)^2) = n p \( 1 - p \) \, $)

其中我们令 p = e#super[θ];∕(1 + e#super[θ];)。对于$y in frak(T) = { 0 \, dots.h \, n }$，概率权重满足

#dmath($ bb(P)_theta \[ Y = y \] = binom(n, y) p^y \( 1 - p \)^(n - y) . $)

==== 作为单参数线性指数族的泊松分布

对于参数为 λ \> 0 的泊松分布，我们选择$bb(N)_0$上的计数测度作为 ν。我们作如下选择：T(y) = y，

#dmath($ a \( y \) = upright("log") (frac(1, y !)) \, quad kappa \( theta \) = e^theta \, quad mu = kappa' \( theta \) = e^theta \, quad theta = h \( mu \) = upright("log") \( mu \) \, $)

对于有效域$bold(Theta) = bb(R)$、对偶参数空间$cal(M) = \( 0 \, oo \)$以及 Y = T(Y) 的支撑$frak(T) = bb(N)_0$。作出这些选择后，我们有

#eqn("2.4", $ d F \( y \; theta \) = frac(1, y !) exp {theta y - e^theta} d nu \( y \) = e^(- mu) frac(mu^y, y !) d nu \( y \) . $)

典范连接 μ↦h(μ) 是对数连接。均值和方差由下式给出

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) = lambda #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (Y) = kappa'' \( theta \) = lambda = mu = bb(E)_theta [Y] \, $)

其中我们令 λ = e#super[θ];。泊松情形下的概率权重对于$y in frak(T) = bb(N)_0$满足

#dmath($ bb(P)_theta \[ Y = y \] = e^(- lambda) frac(lambda^y, y !) . $)

==== 作为单参数线性指数族的负二项（Pólya）分布

对于参数为 α \> 0 和 p ∈ (0, 1) 的负二项分布，我们选择$bb(N)_0$上的计数测度作为 ν；α 起干扰参数或超参数的作用。我们作如下选择：T(y) = y，

#dmath($ a \( y \) = upright("log") binom(y + alpha - 1, y) \, &  & kappa \( theta \) = - alpha upright("log") \( 1 - e^theta \) \,\
mu = kappa' \( theta \) = alpha frac(e^theta, 1 - e^theta) \, &  & theta = h \( mu \) = upright("log") (frac(mu, mu + alpha)) \, $)

对于有效域 Θ = (−∞, 0)、对偶参数空间$cal(M) = \( 0 \, oo \)$以及 Y = T(Y) 的支撑$frak(T) = bb(N)_0$。作出这些选择后，我们有

#dmath($ d F \( y \; theta \) & = & binom(y + alpha - 1, y) exp {theta y + alpha upright("log") \( 1 - e^theta \)} d nu \( y \)\
 & = & binom(y + alpha - 1, y) p^y (1 - p)^alpha d nu \( y \) \, $)

其中 p = e#super[θ];。参数 α \> 0 被视为冗余参数，否则我们将脱离 EF 框架。我们首先得到两个矩

#dmath($ mu = bb(E)_theta \[ Y \] = alpha frac(e^theta, 1 - e^theta) = alpha frac(p, 1 - p) quad upright(" 且 ") quad upright("Var")_theta \( Y \) = bb(E)_theta \[ Y \] (1 + frac(e^theta, 1 - e^theta)) > bb(E)_theta \[ Y \] . $)

与泊松模型相比，该模型使我们能够对过度离散进行建模。事实上，负二项模型是一个具有伽马混合分布的混合泊松模型，详见下文第 5.3.5 节。通常，人们使用不同的参数化。令 e#super[θ]; = λ∕(α + λ)，其中 λ \> 0。这意味着

#dmath($ mu = bb(E)_theta \[ Y \] = lambda #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta \( Y \) = lambda (1 + lambda / alpha) > lambda . $)

对于$alpha in bb(N)$，该模型也可解释为在 i.i.d. 试验中等待观察到 α 次成功的时间；例如，当 α = 1 时，我们得到几何分布（经过一个小的重新参数化）。

负二项模型的概率权重在$y in frak(T) = bb(N)_0$下满足

#eqn("2.5", $ bb(P)_theta \[ Y = y \] = binom(y + alpha - 1, y) p^y (1 - p)^alpha . $)

=== 2.1.3　向量值参数 EF：绝对连续示例

本节给出 k = 2 且基于$bb(R)$（的子集）上的勒贝格测度的向量值参数绝对连续 EF 示例。

==== 高斯分布作为向量值参数 EF

对于参数为$mu in bb(R)$且 σ#super[2]; \> 0 的高斯分布，我们选择 ν 为$bb(R)$上的勒贝格测度，并作如下选择：

#dmath($ a \( y \) & = - 1 / 2 log \( 2 pi \) \, #h(2em) kappa \( bold(theta) \) = - frac(theta_1^2, 4 theta_2) - 1 / 2 log \( - 2 theta_2 \) \,\
\( mu \, sigma^2 + mu^2 \)^top & = nabla_(bold(theta)) kappa \( bold(theta) \) = (frac(theta_1, - 2 theta_2) \, med \( - 2 theta_2 \)^(- 1) + frac(theta_1^2, 4 theta_2^2))^top \, $)

对于有效域$bold(Theta) = bb(R) times \( - oo \, 0 \)$、对偶参数空间$cal(M) = bb(R) times \( 0 \, oo \)$以及支撑$frak(T) = bb(R) times \[ 0 \, oo \)$。作出这些选择后，我们有

#dmath($ d F \( y \; bold(theta) \) & = 1 / sqrt(2 pi) exp {bold(theta)^top T \( y \) + frac(theta_1^2, 4 theta_2) + 1 / 2 log \( - 2 theta_2 \)} d nu \( y \)\
 & = frac(1, sqrt(2 pi) \( - 2 theta_2 \)^(- 1 \/ 2)) exp {- 1 / 2 frac(1, \( - 2 theta_2 \)^(- 1)) (y - frac(theta_1, - 2 theta_2))^2} d nu \( y \) . $)

这就是均值为 μ = θ#sub[1];∕(−2θ#sub[2];)、方差为 σ#super[2]; = (−2θ#sub[2];)#super[−1]; 的高斯模型。

如果把 σ \> 0 视为冗余参数，我们得到作为单参数 EF 的高斯模型。这是 EF 最常见的例子。令 T(y) = y∕σ，并且

#dmath($ a \( y \) = - 1 / 2 upright("log") \( 2 pi sigma^2 \) - y^2 \/ \( 2 sigma^2 \) \, quad kappa \( theta \) = theta^2 \/ 2 \, quad mu = kappa' \( theta \) = theta \, quad theta = h \( mu \) = mu \, $)

对于 T(Y) = Y∕σ 的有效域$bold(Theta) = bb(R)$、对偶参数空间$cal(M) = bb(R)$和支撑集$frak(T) = bb(R)$。作出这些选择后，我们有

#dmath($ d F \( y \; bold(theta) \) & = 1 / sqrt(2 pi sigma) exp {theta y \/ sigma - y^2 \/ \( 2 sigma^2 \) - theta^2 \/ 2} d nu \( y \)\
 & = 1 / sqrt(2 pi sigma) exp {- frac(1, 2 sigma^2) \( y - sigma theta \)^2} d nu \( y \) \, $)

特别地，在这个单参数指数族示例中，典范连接是恒等连接 μ↦θ = h(μ) = μ。

==== 作为向量值参数指数族的伽马分布

对于参数为 α, β \> 0 的伽马分布，我们选择$bb(R)_(+)$上的勒贝格测度作为 ν。然后我们作出以下选择：

#dmath($ a \( y \) & = - log y \, #h(2em) kappa \( bold(theta) \) = log Gamma \( theta_2 \) - theta_2 log \( - theta_1 \) \,\
\( alpha \/ beta \, med Gamma' \( alpha \) \/ Gamma \( alpha \) - log \( beta \) \)^top & = nabla_(bold(theta)) kappa \( bold(theta) \) = (frac(theta_2, - theta_1) \, med frac(Gamma' \( theta_2 \), Gamma \( theta_2 \)) - log \( - theta_1 \))^top \, $)

对于有效域 Θ = (−∞, 0) × (0, ∞)，并令 β = −θ#sub[1]; \> 0 和 α = θ#sub[2]; \> 0。对偶参数空间为$cal(M) = \( 0 \, oo \) times bb(R)$，并且我们有支撑集$frak(T) = \( 0 \, oo \) times bb(R)$。作出这些选择后，我们得到

#dmath($ d F \( y \; bold(theta) \) & = exp {bold(theta)^top T \( y \) - log Gamma \( theta_2 \) + theta_2 log \( - theta_1 \) - log y} d nu \( y \)\
 & = frac(\( - theta_1 \)^(theta_2), Gamma \( theta_2 \)) y^(theta_2 - 1) exp {- \( - theta_1 \) y} d nu \( y \)\
 & = frac(beta^alpha, Gamma \( alpha \)) y^(alpha - 1) exp {- beta y} d nu \( y \) . $)

这是一个 k = 2 的向量值参数指数族，其一阶矩由下式给出

#dmath($ bb(E)_(bold(theta)) [\( Y \, log Y \)^top] = nabla_(bold(theta)) kappa \( bold(theta) \) = (alpha \/ beta \, med frac(Gamma' \( alpha \), Gamma \( alpha \)) - log \( beta \))^top . $)

参数 α 称为形状参数，参数 β 称为尺度参数。#footnote[函数$Psi \( x \) = frac(d, d x) upright("log") Gamma \( x \) = Gamma' \( x \) \/ Gamma \( x \)$称为 digamma 函数。]

如果将形状参数 α \> 0 视为多余参数，则可将伽马分布转化为单参数线性指数族。令 T(y) = y，并

#dmath($ a \( y \) = \( alpha - 1 \) upright("log") y - upright("log") Gamma \( alpha \) \, med kappa \( theta \) = - alpha upright("log") \( - theta \) \, med mu = kappa' \( theta \) = frac(alpha, - theta) \, med theta = h \( mu \) = - alpha / mu \, $)

对于有效域 Θ = (−∞, 0)、对偶参数空间$cal(M) = \( 0 \, oo \)$和支撑集$frak(T) = \( 0 \, oo \)$。作出这些选择后，对于 β = −θ \> 0，我们有

#eqn("2.6", $ d F \( y \; theta \) = frac(\( - theta \)^alpha, Gamma \( alpha \)) y^(alpha - 1) exp {- \( - theta \) y} d nu \( y \) . $)

由此得到均值和方差

#dmath($ mu = bb(E)_theta \[ Y \] = alpha / beta #h(2em) upright(" 且 ") #h(2em) sigma^2 = upright("Var")_theta \( Y \) = alpha / beta^2 = 1 / alpha mu^2 . $)

在参数估计中，通常需要反解这些恒等式，从而得到

#dmath($ alpha = mu^2 / sigma^2 #h(2em) upright(" 且 ") #h(2em) beta = mu / sigma^2 . $)

注 2.10。

#bullist((
[
伽马分布包含作为特例的指数分布（当 α = θ#sub[2]; = 1 且 β = −θ#sub[1]; \> 0 时），以及自由度为 r 的$chi_r^2$分布（当 α = θ#sub[2]; = r∕2 且 β = −θ#sub[1]; = 1∕2 时）。
],
[
指数族（EF）的分布均为轻尾分布，即 T(Y) 的所有矩均存在。因此，EF 不允许正则变化生存函数，见 (1.3)。若 Y 服从伽马分布，则$Z = exp { Y }$服从对数伽马分布（在指数情形 α = θ#sub[2]; = 1 下为 Pareto 分布这一特例）。示例见第 2.2.5 节。然而，这种对数变换并非总是推荐，因为它在变换后的对数尺度上可能提供精确模型，但反变换回原始尺度后未必能在该原始尺度上提供良好的预测模型。
],
[
伽马密度 (2.6) 在应用中可能有些棘手，因为有效域 Θ = (−∞, 0) 是单侧有界的（下文将回到这一点）。因此，实践中常使用不同于典范连接 h(μ) = −α∕μ 的连接函数。例如，对$theta.alt in bb(R)$采用参数化$theta = - exp { - theta.alt }$，参见 Ohlsson–Johansson \[290\]，可得到如下模型
#eqn("2.7", $ d F \( y \; theta.alt \) = frac(y^(alpha - 1), Gamma \( alpha \)) exp {- e^(- theta.alt) y - alpha theta.alt} d nu \( y \) . $)
下文将更深入地研究伽马模型，参数化 (2.7) 将对应于对数连接选择，见下文例 5.5。
]
,))

图 2.1 给出了形状参数 α ∈{1∕2, 1, 3∕2, 2} 和尺度参数 β ∈{1∕2, 1, 3∕2, 2} 的伽马密度示例，其中 α = β 均给出相同的均值$mu = bb(E)_theta \[ Y \] = alpha \/ beta = 1$。关键观察是，这些伽马密度可以有两种不同形状：当 α ≤ 1 时呈严格递减形状，当 α \> 1 时为单峰密度，众数位于 (α − 1)∕β。

#fig("2.1", [形状参数 α ∈{1∕2, 1, 3∕2, 2} 和尺度参数 β ∈{1∕2, 1, 3∕2, 2} 的伽马密度，均给出相同的均值 μ = α∕β = 1], [#image("../figures/fig_ch02_2_1.png", width: 76%)])

==== 作为向量值参数 EF 的逆高斯分布

对于参数 α, β \> 0 的逆高斯分布，我们取 ν 为$bb(R)_(+)$上的勒贝格测度。然后作如下选择：

#dmath($ a \( y \) & = - 1 / 2 log \( 2 pi y^3 \) \, #h(2em) kappa \( bold(theta) \) = - 2 \( theta_1 theta_2 \)^(1 \/ 2) - 1 / 2 log \( - 2 theta_2 \) \,\
\( alpha \/ beta \, med beta \/ alpha + 1 \/ alpha^2 \)^top & = nabla_(bold(theta)) kappa \( bold(theta) \) = ((frac(- 2 theta_2, - 2 theta_1))^(1 \/ 2) \, med (frac(- 2 theta_1, - 2 theta_2))^(1 \/ 2) + frac(1, - 2 theta_2))^top \, $)

其中，并设 β = (−2θ#sub[1];)#super[1∕2]; 且 α = (−2θ#sub[2];)#super[1∕2];。对偶参数空间为$cal(M) = \( 0 \, oo \)^2$，并且我们有$frak(T) = \( 0 \, oo \)^2$的支撑。通过这些选择，我们得到

#eqn("2.8", $ d F \( y \; bold(theta) \) & = exp {bold(theta)^top T \( y \) + 2 \( theta_1 theta_2 \)^(1 \/ 2) + 1 / 2 log \( - 2 theta_2 \) - 1 / 2 log \( 2 pi y^3 \)} d nu \( y \)\
 & = frac(1, \( 2 pi y^3 \)^(1 \/ 2) \( - 2 theta_2 \)^(1 \/ 2)) exp {- frac(1, 2 y) (\( - 2 theta_1 \) y^2 + \( - 2 theta_2 \) - 4 \( theta_1 theta_2 \)^(1 \/ 2) y)} d nu \( y \)\
 & = frac(alpha, \( 2 pi y^3 \)^(1 \/ 2)) exp {- frac(alpha^2, 2 y) (1 - beta / alpha y)^2} d nu \( y \) . $)

这是一个向量值参数 EF，其中 k = 2，且其一阶矩为

#dmath($ bb(E)_(bold(theta)) [\( Y \, 1 \/ Y \)^top] = nabla_(bold(theta)) kappa \( bold(theta) \) = \( alpha \/ beta \, med beta \/ alpha + 1 \/ alpha^2 \)^top . $)

为得到 (2.8)，我们选择了典范参数。有趣的是，我们可以对该参数空间在 θ#sub[1]; = 0 处进行闭化，即在此例中有效域 Θ 不是开集。选择 θ#sub[1]; = 0 给出累积量函数$kappa \( bold(theta) \) = - 1 / 2 upright("log") \( - 2 theta_2 \)$和边界情形

#eqn("2.9", $ d F \( y \; bold(theta) \) & = exp {bold(theta)^top T \( y \) + 1 / 2 log \( - 2 theta_2 \) - 1 / 2 log \( 2 pi y^3 \)} d nu \( y \)\
 & = frac(1, \( 2 pi y^3 \)^(1 \/ 2) \( - 2 theta_2 \)^(1 \/ 2)) exp {- frac(- 2 theta_2, 2 y)} d nu \( y \)\
 & = frac(alpha, \( 2 pi y^3 \)^(1 \/ 2)) exp {- frac(alpha^2, 2 y)} d nu \( y \) . $)

这是标准布朗运动首次到达水平 α \> 0 的首达时间分布，见 Bachelier \[20\]；该分布也称为 Lévy 分布。

如果我们将 α \> 0 视为干扰参数，则可通过设 T(y) = y 将逆高斯分布转化为单参数线性指数族（EF），

#dmath($ a \( y \) = upright("log") (frac(alpha, \( 2 pi y^3 \)^(1 \/ 2))) - frac(alpha^2, 2 y) \, &  & kappa \( theta \) = - alpha \( - 2 theta \)^(1 \/ 2) \,\
mu = kappa' \( theta \) = frac(alpha, \( - 2 theta \)^(1 \/ 2)) \, &  & theta = h \( mu \) = - 1 / 2 alpha^2 / mu^2 \, $)

对于 θ ∈ (−∞, 0)，对偶参数空间为$cal(M) = \( 0 \, oo \)$，支撑为$frak(T) = \( 0 \, oo \)$。作出这些选择后，我们得到 β = (−2θ)#super[1∕2]; \> 0 的逆高斯模型

#dmath($ d F \( y \; theta \) & = & exp { a \( y \) } exp {- frac(1, 2 y) (\( - 2 theta \) y^2 - 2 alpha \( - 2 theta \)^(1 \/ 2) y)} d nu \( y \)\
 & = & frac(alpha, \( 2 pi y^3 \)^(1 \/ 2)) exp {- frac(alpha^2, 2 y) (1 - beta / alpha y)^2} d nu \( y \) . $)

这为我们提供了均值和方差

#dmath($ mu = bb(E)_theta \[ Y \] = alpha / beta #h(2em) upright(" 且 ") #h(2em) sigma^2 = upright("Var")_theta \( Y \) = alpha / beta^3 = 1 / alpha^2 mu^3 . $)

对于参数估计，通常需要反演这些恒等式，由此得到

#dmath($ alpha = mu^(3 \/ 2) / sigma #h(2em) upright(" 且 ") #h(2em) beta = mu^(1 \/ 2) / sigma . $)

图 2.2 给出了参数选择 α = β ∈{1∕2, 1, 3∕2, 2} 时的逆高斯密度示例，这些参数选择均给出相同的均值$mu = bb(E)_theta \[ Y \] = alpha \/ beta = 1$。

#fig("2.2", [参数 α = β ∈{1∕2, 1, 3∕2, 2} 的逆高斯密度，均给出相同的均值 μ = α∕β = 1], [#image("../figures/fig_ch02_2_2.png", width: 76%)])

==== 作为向量值参数指数族（EF）的广义逆高斯分布

对于参数 α, β \> 0 和$gamma in bb(R)$的广义逆高斯分布，我们选取$bb(R)_(+)$上的勒贝格测度作为 ν。我们将伽马模型和逆高斯模型的项组合为向量值选择：其中 k = 3。此外，我们选择 a(y) = −logy 和累积量函数

#dmath($ kappa \( bold(theta) \) = log (2 K_(theta_2) \( 2 sqrt(theta_1 theta_3) \)) - theta_2 / 2 log \( theta_1 \/ theta_3 \) \, $)

对于该累积量函数，且其中$K_(theta_2)$表示指标为$gamma = theta_2 in bb(R)$的第二类修正贝塞尔函数。作出这些选择后，我们得到广义逆高斯密度

#eqn("2.10", $ d F \( y \; bold(theta) \) & = exp {bold(theta)^top T \( y \) - log (2 K_(theta_2) \( 2 sqrt(theta_1 theta_3) \)) + theta_2 / 2 log \( theta_1 \/ theta_3 \) - log y} d nu \( y \)\
 & = frac(\( alpha \/ beta \)^(gamma \/ 2), 2 K_gamma \( sqrt(alpha beta) \)) y^(gamma - 1) exp {- 1 / 2 \( alpha y + beta y^(- 1) \)} d nu \( y \) \, $)

设定 α = −2θ#sub[1]; 和 β = −2θ#sub[3];。这是 k = 3 的向量值参数指数族（EF），且一阶矩由下式给出

#dmath($ bb(E)_(bold(theta)) [(Y \, log Y \, 1 / Y)^top] & = nabla_(bold(theta)) kappa \( bold(theta) \)\
 & = (frac(K_(gamma + 1) \( sqrt(alpha beta) \), K_gamma \( sqrt(alpha beta) \)) sqrt(beta / alpha) \, med log sqrt(beta / alpha) + frac(partial, partial gamma) log K_gamma \( sqrt(alpha beta) \) \, med frac(K_(gamma + 1) \( sqrt(alpha beta) \), K_gamma \( sqrt(alpha beta) \)) sqrt(alpha / beta) - frac(2 gamma, beta))^top . $)

有效域 Θ 略显复杂，因为 (θ#sub[1];, θ#sub[3];) 的可能选择取决于$theta_2 in bb(R)$，即：当 θ#sub[2]; \< 0 时，对于 θ#sub[1];，负半直线 (−∞, 0\] 可在原点处闭合；当 θ#sub[2]; \> 0 时，对于 θ#sub[3];，它可在原点处闭合。逆高斯模型在 θ#sub[2]; = −1∕2 时得到，伽马模型在 θ#sub[3]; = 0 时得到。关于广义逆高斯分布的更多性质，请参阅 Jørgensen \[200\] 的教材。

=== 2.1.4　向量值参数指数族（EF）：计数变量示例

我们以一个具有向量值参数的离散示例来结束 EF 示例。

==== 作为向量值参数指数族的分类分布

对于具有$k in bb(N)$且 p ∈ (0, 1)#super[k]; 满足$sum_(i = 1)^k p_i < 1$的分类分布，我们取 ν 为有限集 {1, …, k + 1} 上的计数测度。然后我们作如下选择：，，和

#dmath($ a \( y \) = 0 \, #h(2em) kappa \( bold(theta) \) = upright("log") (1 + sum_(i = 1)^k e^(theta_i)) \, #h(2em) bold(p) = nabla_(bold(theta)) kappa \( bold(theta) \) = frac(e^(bold(theta)), 1 + sum_(i = 1)^k e^(theta_i)) \, $)

其中有效域为$bold(Theta) = bb(R)^k$，对偶参数空间为$cal(M) = \( 0 \, 1 \)^k$，而 T(Y) 的支撑$frak(T)$是$bb(R)^k$中单位单纯形的 k + 1 个顶点。这一表示是极小的，见假设 2.6。作这些选择后，我们有（令 θ#sub[k+1]; = 0）

#dmath($ d F \( y \; bold(theta) \) = exp {bold(theta)^top T \( y \) - log (1 + sum_(i = 1)^k e^(theta_i))} d nu \( y \) = product_(j = 1)^(k + 1) (frac(e^(theta_j), sum_(i = 1)^(k + 1) e^(theta_i)))^(upright(bold(1))_({ y = j })) d nu \( y \) . $)

这是一个具有$k in bb(N)$的向量值参数 EF。典范连接稍复杂一些。设向量$bold(v) = exp { bold(theta) } in bb(R)^k$和。这给出。设矩阵，后者给出 p = A#sub[p]; v，且由于 A#sub[p]; 具有满秩 k，我们得到典范连接

#dmath($ bold(p) mapsto bold(theta) = h \( bold(p) \) = log (A_p^(- 1) bold(p)) = log (frac(bold(p), 1 - bold(w)^top bold(p))) . $)

最后一个恒等式可通过显式计算验证。

#dmath($ log (frac(bold(p), 1 - bold(w)^top bold(p))) = log (frac(e^(bold(theta)) \/ \( 1 + sum_(j = 1)^k e^(theta_j) \), 1 - sum_(i = 1)^k e^(theta_i) \/ \( 1 + sum_(j = 1)^k e^(theta_j) \))) = log \( e^(bold(theta)) \) = bold(theta) . $)

注记 2.11。

#bullist((
[
还有更多属于 EF 的示例。由定理 2.4 可知，EF 的所有示例都是轻尾的，即 T(Y) 的所有矩都存在。若要在 EF 内对重尾分布建模，我们首先需要施加合适的变换。我们可以利用变换 T(y) = logy 对 Pareto 分布建模，并假设变换后的随机变量服从指数分布。通过例如对 Weibull 分布或 beta 分布使用变换 T(y) = y#super[τ];，可获得不同的轻尾示例。我们不再给出这些示例或其他示例的显式公式。
],
[
注意到在上述所有示例中均有$frak(T) subset overline(cal(M))$，即 T(Y) 的支撑包含于对偶参数空间$cal(M)$的闭包中；我们将在下文第 2.2.4 节回到这一观察。
]
,))

== 2.2　指数离散族

在上一节中，我们介绍了 EF，并明确研究了高斯模型、伽马模型和逆高斯模型的向量值参数 EF 示例。我们强调，通过将一个参数声明为不建模的冗余参数（并充当超参数），这三个向量值参数 EF 可以转化为单参数 EF。这将这三个模型变为单参数 EF。这三个带有冗余参数的单参数 EF 也可以解释为 EDF 模型。在本节中，我们讨论单参数 EDF；这足以满足我们的目的，而向量值参数扩展可以按典范方式获得。

=== 2.2.1　定义与性质

第 2.1 节的指数族可推广为指数离散族。在单参数情形下，这通过变换 Y = X∕ω 实现，其中 ω \> 0 是尺度参数，X 属于单参数线性指数族，即 T(x) = x。本节始终限定为单参数情形 k = 1。选取$bb(R)$上的 σ-有限测度 ν#sub[1]; 和可测函数$a_1 : bb(R) arrow.r bb(R)$。这些选择给出一个单参数线性指数族，直接对实值随机变量 T(X) = X 建模。由 (2.2)，对于单参数线性指数族随机变量 X，我们有分布

#dmath($ d F \( x \; theta \, 1 \) = f \( x \; theta \, 1 \) d nu_1 \( x \) = exp #scale(x: 180%, y: 180%)[{] theta x - kappa \( theta \) + a_1 \( x \) #scale(x: 180%, y: 180%)[}] d nu_1 \( x \) \, $)

在有效域上

#eqn("2.11", $ bold(Theta) = {theta in bb(R) \; med integral_(bb(R)) exp {theta x + a_1 \( x \)} d nu_1 \( x \) < oo} \, $)

并具有累积量函数

#eqn("2.12", $ theta in bold(Theta) med mapsto med kappa \( theta \) = upright("log") (integral_(bb(R)) exp {theta x + a_1 \( x \)} d nu_1 \( x \)) . $)

贯穿全文，我们假设有效域 Θ 具有非空内部。因此，由于 Θ 是凸的，我们假设其内部是$bb(R)$中的一个非空（可能无穷）开区间。

遵循 Jørgensen \[201, 202\]，我们按如下方式将该线性指数族推广为指数离散族。对于给定的指标集$cal(W) in.rev omega$，其中${ 1 } subset cal(W) subset bb(R)_(+)$，选取$bb(R)$上的一族 σ-有限测度 ν#sub[ω]; 以及可测函数$a_omega : bb(R) arrow.r bb(R)$。假设在该指标集$cal(W)$上有一个与 ω 无关的缩放累积量函数 κ，即，

#dmath($ theta in bold(Theta) med mapsto med kappa \( theta \) = 1 / omega (upright("log") integral_(bb(R)) exp {theta x + a_omega \( x \)} d nu_omega \( x \)) #h(2em) upright("对所有 ") omega in cal(W) \, $)

其有效域 Θ 由 (2.11) 定义，即在 ω = 1 时。这使我们能够考虑分布函数

#eqn("2.13", $ d F \( x \; theta \, omega \) & = & f \( x \; theta \, omega \) d nu_omega \( x \) med = med exp #scale(x: 180%, y: 180%)[{] theta x - omega kappa \( theta \) + a_omega \( x \) #scale(x: 180%, y: 180%)[}] d nu_omega \( x \)\
 & = & exp #scale(x: 180%, y: 180%)[{] omega (theta y - kappa \( theta \)) + a_omega \( omega y \) #scale(x: 180%, y: 180%)[}] d nu_omega \( omega y \) \, $)

在第三个等式中，我们作了变量替换 x↦y = x∕ω。通过根据所选 σ-有限测度的具体结构，对函数 a#sub[ω];(ω ⋅) 和 σ-有限测度 ν#sub[ω];(ω ⋅) 稍作不同的重新参数化，我们得到以下单参数指数离散族。

#overview[定义 2.12。 （单参数）指数离散族由如下形式的密度给出]

#eqn("2.14", $ Y med tilde.op med f \( y \; theta \, v \/ phi \) = exp {frac(y theta - kappa \( theta \), phi \/ v) + a \( y \; v \/ phi \)} \, $)

#overview[其中]

#dmath($ & kappa : bold(Theta) arrow.r bb(R) & upright("是累积量函数 (2.12)，")\
 & theta in bold(Theta) & upright("是有效域 (2.11) 中的典范参数，")\
 & v > 0 & upright("是给定的权重（风险暴露、体积），")\
 & phi > 0 & upright("是离散参数，")\
 & a \( dot.op \; dot.op \) & upright("是归一化项，不依赖于典范参数 ") theta . $)

注 2.13。

#bullist((
[
风险暴露 v \> 0 和离散参数 φ \> 0 提供了通常用于$omega = v \/ phi in cal(W)$的参数化。它们的含义和解释将在下文变得清楚，并且它们总是以比值 ω = v∕φ 的形式出现。
],
[
这些指数离散族分布的支撑集不依赖于典范参数 θ ∈ Θ 的显式选择，但它可能通过 σ-有限测度 ν#sub[ω]; 的选择而依赖于$omega = v \/ phi in cal(W)$，其中$omega in cal(W)$。因此，a(y;ω) 是一个归一化因子，使得 f(y;θ, ω) 关于所选 σ-有限测度 ν#sub[ω]; 积分为 1，从而得到一个恰当的概率分布模型。
],
[
在 (2.13) 中的变换 x↦y = x∕ω 称为对偶变换，见 Jørgensen \[203\] 第 3.1 节。它提供了 EDF 的加性形式（在 (2.13) 中的变量 x 下）与再生形式（在 (2.13) 中的变量 y 下）之间的对偶性；定义 2.12 是再生形式。
],
[
引理 2.1 告诉我们 Θ 是凸的，因此它是$bb(R)$中一个可能无限的区间。为排除平凡情形，我们始终假设 σ-有限测度 ν#sub[1]; 不集中在单个点上（这与线性 EF 情形中 k = 1 的最小表示有关，见假设 2.6），并且有效域 Θ 的内部非空。
]
,))

#overview[推论 2.14. 假设非空，且 ν#sub[1]; 不集中于单个点。对固定的值选取 Y ∼ F(⋅;θ, v∕φ)。对于较小的$r in bb(R)$，Y 的矩母函数满足]

#dmath($ M_Y \( r \) = bb(E)_theta [exp {r Y}] = exp {v / phi [kappa \( theta + r phi \/ v \) - kappa \( theta \)]} . $)

#overview[Y 的前两阶矩由下式给出]

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (Y) = phi / v kappa'' \( theta \) > 0 . $)

#overview[累积量函数 κ 光滑且严格凸，典范连接为 h = (κ′)#super[−1];。方差函数定义为 μ↦V (μ) = (κ″ ∘ h)(μ)，因此，Y 的方差在$mu in cal(M)$时为$upright("Var")_mu (Y) = phi / v V \( mu \)$。]

证明。这类似地由定理 2.4 推出。线性情形 T(y) = y 且 ν#sub[1]; 不集中于单个点，保证最小维数为 k = 1，从而在该维数下给出最小表示，见假设 2.6。□

在给出具体例子之前，我们陈述所谓的卷积公式。推论 2.15（卷积公式）。假设非空，且 ν#sub[1]; 不集中于单个点。假设 Y#sub[i]; ∼ F(⋅;θ, v#sub[i];∕φ) 相互独立，1 ≤ i ≤ n，且在参数固定时成立。令$v_(+) = sum_(i = 1)^n v_i$。则

#dmath($ Y_(+) = 1 / v_(+) sum_(i = 1)^n v_i Y_i med tilde.op med F \( dot.op \; theta \, v_(+) \/ phi \) . $)

证明。证明可由计算矩母函数$M_(Y_(+)) \( r \)$以及利用 Y#sub[i]; 之间的独立性直接得到。□

=== 2.2.2　指数离散族示例

上面介绍的单参数线性 EF 示例可以重新表述为 EDF 示例。

==== 二项分布作为单参数 EDF

对于参数为 p ∈ (0, 1) 与$n in bb(N)$的二项分布，我们在 {0, 1∕n, …, 1} 上选择计数测度，并取 ω = n。然后我们作如下选择

#dmath($ a \( y \) = upright("log") binom(n, n y) \, #h(-1em) quad kappa \( theta \) = upright("log") \( 1 + e^theta \) \, #h(-1em) quad p = kappa' \( theta \) = frac(e^theta, 1 + e^theta) \, #h(-1em) quad theta = h \( p \) = upright("log") (frac(p, 1 - p)) \, $)

对于有效域$bold(Theta) = bb(R)$和对偶参数空间$cal(M) = \( 0 \, 1 \)$。在这些选择下，我们有

#dmath($ f \( y \; theta \, n \) = binom(n, n y) exp {n (theta y - upright("log") \( 1 + e^theta \))} = binom(n, n y) (frac(e^theta, 1 + e^theta))^(n y) (frac(1, 1 + e^theta))^(n - n y) . $)

这是一个单参数指数离散族。典范连接 p↦h(p) 给出 logit 函数。均值和方差由下式给出

#dmath($ p = bb(E)_theta [Y] = kappa' \( theta \) = frac(e^theta, 1 + e^theta) quad upright(" 且 ") quad upright("Var")_theta (Y) = 1 / n kappa'' \( theta \) = 1 / n frac(e^theta, \( 1 + e^theta \)^2) = 1 / n p \( 1 - p \) \, $)

方差函数由 V(μ) = μ(1 − μ) 给出。二项随机变量通过设定 X = nY ∼Binom(n, p) 得到。

==== 作为单参数指数离散族的泊松分布

对于参数 λ \> 0 和 v \> 0 的泊松分布，我们为风险暴露 ω = v 选择$bb(N)_0 \/ v$上的计数测度。然后我们作出以下选择：

#dmath($ a \( y \) = upright("log") (frac(v^(v y), \( v y \) !)) \, quad kappa \( theta \) = e^theta \, quad lambda = kappa' \( theta \) = e^theta \, quad theta = h \( lambda \) = upright("log") \( lambda \) \, $)

对于有效域$bold(Theta) = bb(R)$和对偶参数空间$cal(M) = \( 0 \, oo \)$。在这些选择下，我们有

#eqn("2.15", $ f \( y \; theta \, v \) = frac(v^(v y), \( v y \) !) exp {v (theta y - e^theta)} = e^(- v lambda) frac(\( v lambda \)^(v y), \( v y \) !) . $)

这是一个单参数指数离散族。典范连接 λ↦h(λ) 是对数连接。均值和方差由下式给出

#dmath($ lambda = bb(E)_theta [Y] = kappa' \( theta \) = e^theta #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (Y) = 1 / v kappa'' \( theta \) = 1 / v e^theta = 1 / v lambda \, $)

方差函数由 V(λ) = λ 给出，也就是说，方差函数关于均值参数 λ 是线性的。泊松随机变量通过设定 X = vY ∼Poi(vλ) 得到。这里我们选择 φ = 1，这意味着我们既无欠离散也无过度离散。因此，ω = v∕φ 中的 v 和 φ 分别解释为风险暴露和离散参数。这一解释将在下文索赔次数建模中十分重要。

==== 作为单参数指数离散族的伽马分布

对于参数 α、β \> 0 的伽马分布，我们选择$bb(R)_(+)$上的勒贝格测度，并选择形状参数 ω = v∕φ = α。我们作出以下选择：

#dmath($ a \( y \) = \( alpha - 1 \) upright("log") y + alpha upright("log") alpha - upright("log") Gamma \( alpha \) \, &  & kappa \( theta \) = - upright("log") \( - theta \) \,\
mu = kappa' \( theta \) = - 1 \/ theta \, &  & theta = h \( mu \) = - 1 \/ mu \, $)

对于有效域 Θ = (−∞, 0) 和对偶参数空间$cal(M) = \( 0 \, oo \)$。在这些选择下，我们有

#dmath($ f \( y \; theta \, alpha \) & = & frac(alpha^alpha, Gamma \( alpha \)) y^(alpha - 1) exp {alpha (y theta + upright("log") \( - theta \))} med = med frac(\( - theta alpha \)^alpha, Gamma \( alpha \)) y^(alpha - 1) exp {- \( - theta alpha \) y} . $)

这与 (2.6) 类似，具有形状参数 α \> 0 和尺度参数 β = −θ \> 0。均值和方差由下式给出

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) = - theta^(- 1) #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (Y) = 1 / alpha kappa'' \( theta \) = 1 / alpha theta^(- 2) \, $)

且方差函数由 V (μ) = μ#super[2]; 给出，即方差函数关于均值参数 μ 是二次的。通过令 X = αY ∼ Γ(α, β) 得到伽马随机变量。由此得到 X 的前两阶矩

#dmath($ mu_X = bb(E)_theta [X] = alpha / beta #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (X) = alpha / beta^2 = 1 / alpha mu_X^2 . $)

假设 v = 1，当形状参数 α \> 1 时，有欠离散 φ = 1∕α \< 1，且伽马密度是单峰的；当形状参数 α \< 1 时，有过度离散 φ = 1∕α \> 1，且伽马密度严格递减，参见图 2.1。

==== 逆高斯分布作为单参数 EDF

对于参数为 α, β \> 0 的逆高斯分布，我们在$bb(R)_(+)$上选择勒贝格测度，并令 ω = v∕φ = α。我们作如下选择

#dmath($ a \( y \) = upright("log") (frac(alpha^(1 \/ 2), \( 2 pi y^3 \)^(1 \/ 2))) - frac(alpha, 2 y) \, &  & kappa \( theta \) = - \( - 2 theta \)^(1 \/ 2) \,\
mu = kappa' \( theta \) = frac(1, \( - 2 theta \)^(1 \/ 2)) \, &  & theta = h \( mu \) = - frac(1, 2 mu^2) \, $)

对于 θ ∈ (−∞, 0) 以及对偶参数空间$cal(M) = \( 0 \, oo \)$。在这些选择下，我们有

#dmath($ f \( y \; theta \, alpha \) d y & = & frac(alpha^(1 \/ 2), \( 2 pi y^3 \)^(1 \/ 2)) exp {alpha (theta y + \( - 2 theta \)^(1 \/ 2)) - frac(alpha, 2 y)} d y\
 & = & frac(alpha^(1 \/ 2), \( 2 pi y^3 \)^(1 \/ 2)) exp {- frac(alpha, 2 y) (1 - \( - 2 theta \)^(1 \/ 2) y)^2} d y\
 & = & frac(alpha, \( 2 pi x^3 \)^(1 \/ 2)) exp {- frac(alpha^2, 2 x) (1 - frac(\( - 2 theta \)^(1 \/ 2), alpha) x)^2} d x \, $)

其中在最后一步作了变量替换 y↦x = αy。这正是 (2.8)。均值和方差由下式给出

#dmath($ mu = bb(E)_theta [Y] = kappa' \( theta \) = \( - 2 theta \)^(- 1 \/ 2) quad upright(" 且 ") quad upright("Var")_theta (Y) = 1 / alpha kappa'' \( theta \) = 1 / alpha \( - 2 theta \)^(- 3 \/ 2) \, $)

且方差函数由 V (μ) = μ#super[3]; 给出，即方差函数关于均值参数 μ 是三次的。通过令 X = αY 得到逆高斯随机变量。X 的均值和方差由下式给出，令 β = (−2θ)#super[1∕2]; \> 0，

#dmath($ mu_X = bb(E)_theta [X] = alpha / beta #h(2em) upright(" 且 ") #h(2em) upright("Var")_theta (X) = alpha / beta^3 = 1 / alpha^2 mu_X^3 . $)

该逆高斯密度如图 2.2 所示。

与 (2.9) 类似，我们可以将逆高斯模型扩展到边界情形 θ = 0，即有效域 Θ = (−∞, 0\] 不是开集。由此得到密度

#eqn("2.16", $ f \( y \; theta = 0 \, alpha \) d y = frac(alpha, \( 2 pi x^3 \)^(1 \/ 2)) exp {- frac(alpha^2, 2 x)} d x \, $)

如上文那样使用变量替换 y↦x = αy。再作变换 x↦1∕x，便得到形状参数为 1/2、尺度参数为 α#super[2];∕2 的伽马分布。

注 2.16。逆高斯情形给出了非开有效域 Θ = (−∞, 0\] 的一个例子。值得注意的是，对于边界参数 θ = 0，一阶矩不存在，即推论 2.14 仅对有效域 Θ 的内部作出陈述。这也与关于对偶参数空间$cal(M)$的注 2.9 有关。

=== 2.2.3　Tweedie 分布

Tweedie 的复合 Poisson（CP）模型由 Tweedie 于 1984 年引入\[358\]，并已在 Jørgensen \[202\]、Jørgensen–de Souza \[204\]、Smyth–Jørgensen \[342\] 以及 Delong et al. \[94\] 的综述论文中得到详细研究。Tweedie 的 CP 模型属于 EDF。我们花更多篇幅解释 Tweedie 的 CP 模型，因为它在精算建模中起着重要作用。

Tweedie 的 CP 模型通过选择 σ-有限测度 ν#sub[1]; 为 (0, ∞) 上的 Lebesgue 测度与 0 处点测度的混合而得到。此外，我们选择幂方差参数 p ∈ (1, 2) 和累积量函数

#eqn("2.17", $ kappa \( theta \) = kappa_p \( theta \) = frac(1, 2 - p) (\( 1 - p \) theta)^(frac(2 - p, 1 - p)) \, $)

在有效域 θ ∈ Θ = (−∞, 0) 上。由此得到 Tweedie 的 CP 模型

#dmath($ Y med tilde.op med f \( y \; theta \, v \/ phi \) = exp {frac(y theta - kappa_p \( theta \), phi \/ v) + a \( y \; v \/ phi \)} \, $)

其中风险暴露 v \> 0，离散参数 φ \> 0；归一化函数 a(⋅;v∕φ) 没有简单的闭式形式，参见 Jørgensen–de Souza \[204\] 中的第 2.1 节以及 Jørgensen \[203\] 中的第 4.2 节。

#overview[Tweedie 的 CP 随机变量 Y 的前两阶矩由下式给出]

#eqn("2.18", $ mu & = & bb(E)_theta [Y] = kappa'_p \( theta \) = (\( 1 - p \) theta)^(frac(1, 1 - p)) med in med cal(M) = \( 0 \, oo \) \, $)

#eqn("2.19", $ upright("Var")_theta (Y) & = & phi / v kappa_p^('') \( theta \) = phi / v (\( 1 - p \) theta)^(frac(p, 1 - p)) = phi / v mu^p > 0 . $)

#overview[参数 p ∈ (1, 2) 决定了 Poisson 情形 p = 1 与 gamma 情形 p = 2 之间的幂方差函数 V (μ) = μ#super[p];，参见第 2.2.2 节。]

Tweedie 的 CP 随机变量 X = vY∕φ = ωY 的加性形式矩母函数由下式给出，我们使用推论 2.14，

#dmath($ M_X \( r \) = M_(v Y \/ phi) \( r \) = exp {v / phi med kappa_p \( theta \) ((frac(- theta, - theta - r))^(frac(2 - p, p - 1)) - 1)} #h(2em) upright("对所有 ") r < - theta . $)

一些读者会注意到，这是一个具有 i.i.d. gamma 索赔额的 CP 分布的矩母函数。这正是下一个命题的陈述，例如可在 Smyth–Jørgensen \[342\] 中找到。

命题 2.17. 假设$S = sum_(i = 1)^N Z_i$服从 CP 分布，其 Poisson 索赔次数为 N ∼Poi(λv)，且 i.i.d. gamma 索赔额 Z#sub[i]; ∼ Γ(α, β) 与 N 独立。通过如下参数识别，我们有

#dmath($ p = frac(alpha + 2, alpha + 1) med in med \( 1 \, 2 \) \, #h(2em) beta = - theta > 0 #h(2em) upright(" 且") #h(2em) lambda = 1 / phi med kappa_p \( theta \) > 0 . $)

命题 2.17 的证明。假设 S 服从具有 i.i.d. gamma 索赔额的 CP 分布。由命题 2.11 以及 Wüthrich \[387\] 中的第 3.2.1 节，我们得到 S 的矩母函数由下式给出

#dmath($ M_S \( r \) = exp {lambda v ((frac(beta, beta - r))^alpha - 1)} #h(2em) upright("对所有 ") r < beta . $)

利用所提出的参数识别，结论立即得证。□

命题 2.17 为上文以 EDF 方式引入的 Tweedie 的 CP 模型提供了第二种解释。第二种解释阐明了该 EDF 模型的名称，解释了 Lebesgue 测度与 0 处点测度的混合，并突出了为什么 Poisson 模型和 gamma 模型就幂方差函数而言是边界情形。

一个有趣的问题是，EDF 能否扩展到幂方差函数 V (μ) = μ#super[p];（其中 p ∈ \[1, 2\]）之外。这个问题的答案是肯定的，完整答案在 Jørgensen \[202\] 的定理 2 中给出：

定理 2.18（Jørgensen \[202\]，未给出证明）。只有幂方差参数 p ∈ (0, 1) 不允许 EDF 模型。

表 2.1 给出了具有幂方差函数的 EDF 分布。这些分布称为 Tweedie 分布，其中 p ∈ (1, 2) 的特殊情形为 Tweedie 的 CP 分布。p ∈ {0, 1, 2, 3} 时的密度具有闭式，但其他 Tweedie 分布没有闭式密度。因此，它们不能按第 2.2.1 节所建议的方式显式构造。除了上面给出的构造性方法之外，还有一个唯一性定理表明，定义域$cal(M)$上的方差函数 V (⋅) 刻画了单参数线性 EF，见 Jørgensen \[203\] 中的定理 2.11。该唯一性定理是定理 2.18 证明的基础。对于 p∉\[0, 1\] ∪{2, 3} 的 Tweedie 分布，其归一化$exp { a \( dot.op \, dot.op \) }$涉及无穷和，我们参考 Jørgensen \[203\] 中的公式 (4.19)、(4.20) 和 (4.31)，这就是必须通过唯一性定理来证明定理 2.18 的原因。Dunn–Smyth \[112\] 提供了快速计算其中一些无穷和的方法；在下文第 5.5.2 节中，我们给出一种近似（鞍点近似）。唯一性定理还可用于在 EF 内构造新的例子，例如见 Awad 等\[15\] 的第 2 节。

#tab("2.1", [EDF 内的幂方差函数模型 V (μ) = μ#super[p];（取自 Jørgensen \[203\] 中的表 4.1）], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[分布]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Y 的支撑集]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Θ]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(M)$]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p \< 0]],
  table.cell(align: left + horizon)[由极端稳定分布生成],
  table.cell(align: left + horizon)[$bb(R)$],
  table.cell(align: left + horizon)[\[0, ∞)],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 0]],
  table.cell(align: left + horizon)[高斯分布],
  table.cell(align: left + horizon)[$bb(R)$],
  table.cell(align: left + horizon)[$bb(R)$],
  table.cell(align: left + horizon)[$bb(R)$],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 1]],
  table.cell(align: left + horizon)[泊松分布],
  table.cell(align: left + horizon)[$bb(N)_0$],
  table.cell(align: left + horizon)[$bb(R)$],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1 \< p \< 2]],
  table.cell(align: left + horizon)[Tweedie 的 CP 分布],
  table.cell(align: left + horizon)[\[0, ∞)],
  table.cell(align: left + horizon)[(−∞, 0)],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2]],
  table.cell(align: left + horizon)[Gamma 分布],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(align: left + horizon)[(−∞, 0)],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p \> 2]],
  table.cell(align: left + horizon)[由正稳定分布生成],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(align: left + horizon)[(−∞, 0\]],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 3]],
  table.cell(align: left + horizon)[逆高斯分布],
  table.cell(align: left + horizon)[(0, ∞)],
  table.cell(align: left + horizon)[(−∞, 0\]],
  table.cell(align: left + horizon)[(0, ∞)]
)
]])

=== 2.2.4　累积量函数的陡峭性

假设有一个满足假设2.6的固定指数族(EF)。属于该指数族的所有随机变量 T(Y) 具有相同的支撑，不依赖于典范参数 θ∈Θ 的具体选择。我们将 T(Y) 的这一支撑记为$frak(T)$。

下面，我们将使用最大似然估计从数据中估计典范参数 θ∈Θ。为此，具有性质$frak(T) subset cal(M)$是有利的，因为直观上，对于给定的观测值$T \( Y \) in frak(T)$，这允许我们在对偶参数空间$cal(M)$中直接将$hat(mu) = T \( Y \)$选为参数估计。随后，利用典范连接 h，将其转换为典范参数$hat(bold(theta)) = h \( hat(mu) \) = h \( T \( Y \) \) in bold(Theta)$；这一估计方法将在下文第3章得到更好的动机说明。遗憾的是，EF 的许多示例并不满足这一性质$frak(T) subset cal(M)$。例如，在泊松模型中，观测值 T(Y)=Y=0 未包含在$cal(M)$中，见表2.1。这给参数估计带来一些挑战，而这一简短讨论的目的是为应对这些挑战做好准备。

若对所有……以及 Θ 边界中的所有$tilde(bold(theta))$，则称累积量函数 κ 是陡峭的

#eqn("2.20", $ \( tilde(bold(theta)) - bold(theta) \)^top nabla_(bold(theta)) kappa \( alpha bold(theta) + \( 1 - alpha \) tilde(bold(theta)) \) arrow.r oo #h(2em) upright("对所有 ") alpha arrow.b 0 \, $)

我们参见 Barndorff-Nielsen \[23\] 第8.1节中的公式(20)。将支撑$frak(T)$的凸闭包定义为$frak(C) = overline(upright("conv")) \( frak(T) \)$。

定理2.19（Barndorff-Nielsen \[23\] 中的定理9.2，未予证明）。假设有一个满足假设2.6的固定 EF。累积量函数 κ 是陡峭的，当且仅当。

定理2.19告诉我们，对于陡峭的累积量函数，我们有。在这种情况下，参数估计可以扩展到观测值$T \( Y \) in.not cal(M)$，从而可在$cal(M)$的边界处得到一个退化模型。回到上面我们的泊松示例，在这种情况下我们设$hat(mu) = 0$，这给出一个退化的泊松模型。

在本书中，我们都将在 κ 为陡峭的这一假设下展开工作。经典示例满足这一假设：幂方差参数 p∈{0}∪\[1,∞) 的示例满足定理2.19；这包括高斯、泊松、伽马、逆高斯和 Tweedie 的 CP 模型，见表2.1。此外，我们在第2.1节遇到的示例也满足这一假设；这些示例包括伯努利分布、二项分布和负二项分布的单参数线性 EF 模型，以及高斯、伽马和逆高斯模型以及分类分布的向量值参数示例。我们见过的仅有的不具有陡峭累积量函数的模型是 p\<0 的幂方差模型，见表2.1。

注2.20. 在指数离散族(EDF)内工作还需要一些额外的考虑，因为单参数线性 EDF 随机变量 Y=T(Y) 的支撑$frak(T) = frak(T)_omega$可能通过 σ-有限测度 dν#sub[ω];(ω ⋅) 依赖于离散参数$omega in cal(W) supset { 1 }$的具体选择，见(2.13)。例如，在二项情形中，Y 的支撑由$frak(T)_omega = { 0 \, 1 \/ n \, dots.h \, 1 }$给出，其中 ω=n，见第2.2.2节。

假设累积量函数 κ 对于与 ω = 1 的单参数 EDF 相对应的单参数线性 EF 是陡峭的。定理 2.19 随后表明，对于这一选择，我们有凸闭包$frak(C)_(omega = 1) = overline(upright("conv")) \( frak(T)_(omega = 1) \)$。

考虑$omega in cal(W) \\ { 1 }$，它对应于在$bb(R)$上对 σ-有限测度 ν#sub[ω]; 的选择。这一选择属于加性形式（(2.13) 中的 x 参数化）下的累积量函数 θ↦ωκ(θ)。由于对任意 ω \> 0 陡峭性 (2.20) 成立，我们得到，在 (2.13) 的 x 参数化下，该分布支撑的凸闭包由下式给出。对偶变换 x↦y = x∕ω 导致测度变换 dν#sub[ω];(x)↦dν#sub[ω];(ωy) 以及相应的支撑变换，见 (2.13)。后者意味着，在再生形式（y 参数化）下，支撑的凸闭包不依赖于$omega in cal(W)$的具体选择。由于 (2.14) 中给出的 EDF 表示对应于 y 参数化（再生形式），我们也可以不受限制地将定理 2.19 用于 (2.14) 给出的单参数线性 EDF，并且$frak(C)$不依赖于$omega in cal(W)$。

=== 2.2.5　实验：大额索赔建模

由推论 2.14 可知，对于属于 EDF 的所有例子，矩母函数在原点附近存在。这意味着所有阶矩都存在，并且对于某个 ϱ \> 0，当 y →∞ 时，我们有指数衰减的生存函数$bb(P)_theta \[ Y > y \] = 1 - F \( y \; theta \, omega \) tilde.op exp { - 𝜚 y }$，见 (1.2)。在许多应用情形中，数据具有更重的尾部，因此不能用这种指数衰减的生存函数建模。在这种情况下，人们通常选择具有正则变化生存函数的分布函数；尾部指数 β \> 0 的正则变化已在 (1.3) 中引入。一个流行的选择是对数伽马分布，它可以由伽马分布（属于 EDF）得到。我们简要说明如何做到这一点，以及它与 Pareto 分布和 Lomax \[256\] 分布的关系。

我们从伽马密度 (2.6) 出发。若 log(Z) = Y 服从具有这些参数的伽马分布，则随机变量 Z 具有形状参数 α \> 0、尺度参数 β = −θ \> 0 的对数伽马分布。因此，Y = log(Z) 的伽马密度为

#dmath($ f \( y \; beta \, alpha \) d y = frac(beta^alpha, Gamma \( alpha \)) y^(alpha - 1) exp {- beta y} d y #h(2em) upright("对所有 ") y > 0 . $)

我们做变量变换$y mapsto z = exp { y }$，得到对数伽马分布随机变量$Z = exp { Y }$的密度

#dmath($ f \( z \; beta \, alpha \) d z = frac(beta^alpha, Gamma \( alpha \)) \( upright("log") z \)^(alpha - 1) z^(- \( beta + 1 \)) d z #h(2em) upright("对所有 ") z > 1 . $)

该对数伽马密度的支撑为 (1, ∞)。该对数伽马分布随机变量的分布函数需要数值计算，并且其生存函数以尾部指数 β \> 0 正则变化。

对数伽马分布的一个特例是 Pareto 分布。Pareto 分布更易处理，它通过在对数伽马密度中令形状参数 α = 1 得到。这给出 Pareto 密度

#dmath($ f \( z \; beta \) d z = f \( z \; beta \, alpha = 1 \) d z = beta z^(- \( beta + 1 \)) d z #h(2em) upright("对所有 ") z > 1 . $)

对于 z ≥ 1，该 Pareto 情形下的分布函数为

#dmath($ F \( z \; beta \) = 1 - z^(- beta) . $)

显然，这提供了一个尾指数为 β \> 0 的正则变化生存函数；事实上，在这种情况下，我们不需要在 (1.3) 中取极限，因为我们有一个精确恒等式。Pareto 分布具有良好的性质：它在以 M 进行阈值化（下截断）下是封闭的，也就是说，通过考虑下截断的索赔，我们仍处于具有相同尾指数 β 的 Pareto 分布族内：对于 1 ≤ M ≤ z，我们有

#dmath($ F \( z \; beta \, M \) = bb(P) [Z lt.eq z\| Z > M] = frac(bb(P) [M < Z lt.eq z], bb(P) [Z > M]) = 1 - (z / M)^(- beta) . $)

这是 Pareto 分布的经典定义，它使得在阈值 M \> 0 的选择上可以保持充分的灵活性。

Pareto 分布的缺点是，由于阈值 M 处存在不连续，它不能在$bb(R)_(+)$上提供连续密度。出于这一原因，人们有时会对服从 Pareto 分布的随机变量 Z ∼ F(⋅;β, M) 探索另一种变量变换 Z↦X = Z − M。这给出了 Lomax 分布，也称为 Pareto II 型分布。X 在 (0, ∞) 上具有如下分布函数

#dmath($ bb(P) [X lt.eq x] = 1 - (frac(x + M, M))^(- beta) #h(2em) upright("对所有 ") x gt.eq 0 . $)

该分布同样具有尾指数为 β \> 0 的正则变化生存函数。此外，我们有

#dmath($ lim_(x arrow.r oo) (frac(x + M, M))^(- beta) / (x / M)^(- beta) = lim_(x arrow.r oo) (1 + M / x)^(- beta) = 1 . $)

这表明，为获得相同的渐近尾部行为，我们应对 Pareto 分布和 Lomax 分布选择相同的阈值 M \> 0，这也量化了两个生存函数之间的收敛速率。图 2.3 通过选取尾指数 β = 2 和阈值 M = 1′000′000 的双对数图说明了这一收敛。

#fig("2.3", [尾指数 β = 2、阈值 M = 1′000′000 的 Pareto 分布与 Lomax 分布的双对数图], [#image("../figures/fig_ch02_2_3.png", width: 76%)])

为完整起见，我们给出 Pareto 分布的密度

#dmath($ f \( z \; beta \, M \) = beta / M (z / M)^(- \( beta + 1 \)) #h(2em) upright("对所有 ") z gt.eq M \, $)

以及 Lomax 分布的密度

#dmath($ f \( x \; beta \, M \) = beta / M (frac(x + M, M))^(- \( beta + 1 \)) #h(2em) upright("对所有 ") x gt.eq 0 . $)

== 2.3　指数族中的信息几何

我们对信息几何作一简短探讨。这一探讨看似与迄今所做内容有些脱节，但它为预测评估一章提供了重要背景信息，见下文第 4 章。

=== 2.3.1　Kullback–Leibler 散度

信息几何领域已有文献运用微分几何技术，将 EF 作为黎曼流形进行研究，其中各点对应于由其典范参数 θ ∈ Θ 参数化的 EF 密度；关于这些数学概念的扩展阐述，我们参见 Amari \[10\]、Ay 等\[16\] 和 Nielsen \[285\]。

选择固定的指数族 (EF) (2.2)，其累积量函数 κ 定义在有效域$bold(Theta) subset.eq bb(R)^k$上，且 σ-有限测度 ν 定义在$bb(R)$上。我们在此指数族内定义从模型 θ#sub[1]; ∈ Θ 到模型 θ#sub[0]; ∈ Θ 的 Kullback–Leibler (KL) 散度（相对熵）为

#dmath($ D_(upright(K L)) \( f \( dot.op \; bold(theta)_0 \) \| \| f \( dot.op \; bold(theta)_1 \) \) = integral_(bb(R)) f \( y \; bold(theta)_0 \) upright("log") (frac(f \( y \; bold(theta)_0 \), f \( y \; bold(theta)_1 \))) d nu \( y \) med gt.eq med 0 . $)

回顾指数族 (EF) 的支撑集不依赖于典范参数 θ ∈ Θ 的具体选择，见注 2.3；这意味着 KL 散度在此定义良好。KL 散度的非负性由 Jensen 不等式得到；这将在下文引理 2.21 中证明。

KL 散度的解释是：有一个由分布 f(⋅;θ#sub[0];) 刻画的数据模型，而我们希望度量另一个模型 f(⋅;θ#sub[1];) 与数据模型的接近程度。注意，KL 散度不是距离函数，因为它既不对称，也不满足三角不等式。

我们在选定的指数族 (EF) 内计算 KL 散度

#eqn("2.21", $ D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \) & = integral_(bb(R)) f \( y \; bold(theta)_0 \) [\( bold(theta)_0 - bold(theta)_1 \)^top T \( y \) - kappa \( bold(theta)_0 \) + kappa \( bold(theta)_1 \)] d nu \( y \)\
 & = \( bold(theta)_0 - bold(theta)_1 \)^top nabla_(bold(theta)) kappa \( bold(theta)_0 \) - kappa \( bold(theta)_0 \) + kappa \( bold(theta)_1 \) gt.eq 0 \, $)

其中我们使用了推论 2.5，而 KL 散度的非负性可由 κ 的凸性看出。这使我们能够考虑如下（Taylor）展开

#eqn("2.22", $ kappa \( bold(theta)_1 \) = kappa \( bold(theta)_0 \) + nabla_(bold(theta)) kappa \( bold(theta)_0 \)^top \( bold(theta)_1 - bold(theta)_0 \) + D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \) . $)

这说明 KL 散度对应于累积量值 κ(θ#sub[0];) 与另一个累积量值 κ(θ#sub[1];) 之间的二阶及更高阶差异。KL 散度关于 θ#sub[1]; 在 θ#sub[1]; = θ#sub[0]; 处的梯度，以及关于 θ#sub[0]; 在 θ#sub[0]; = θ#sub[1]; 处的梯度，由下式给出

#eqn("2.23", $ nabla_(bold(theta)_1) D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \)\|_(bold(theta)_1 = bold(theta)_0) = nabla_(bold(theta)_0) D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \)\|_(bold(theta)_0 = bold(theta)_1) = bold(0) . $)

这强调 KL 散度反映了累积量函数 κ 中的二阶及更高阶项；并且，数据模型 θ#sub[0]; 使该 KL 散度（作为 θ#sub[1]; 的函数）达到最小值，正如我们将马上看到的。我们计算关于 θ#sub[1]; 在 θ#sub[1]; = θ#sub[0]; 处的 Hessian（二阶项）

#dmath($ nabla_(bold(theta)_1)^2 D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \)\|_(bold(theta)_1 = bold(theta)_0) = nabla_(bold(theta))^2 kappa \( bold(theta) \)\|_(bold(theta) = bold(theta)_0) =^(upright("def.")) cal(I) \( bold(theta)_0 \) . $)

正定矩阵$cal(I) \( bold(theta)_0 \)$（在极小表示中）称为 Fisher 信息。Fisher 信息是统计学中的一个重要工具，我们将在下文第 3.3 节的定理 3.13 中遇到它。满足 (2.21)（当且仅当 θ#sub[0]; = θ#sub[1]; 时为零）、满足 (2.23) 且具有正定 Fisher 信息的函数称为散度，见 Nielsen \[285\] 中的定义 5。Fisher 信息$cal(I) \( bold(theta)_0 \)$度量 KL 散度关于 θ#sub[0]; 的曲率，并且我们有二阶 Taylor 近似

#dmath($ kappa \( bold(theta)_1 \) approx kappa \( bold(theta)_0 \) + nabla_(bold(theta)) kappa \( bold(theta)_0 \)^top \( bold(theta)_1 - bold(theta)_0 \) + 1 / 2 \( bold(theta)_1 - bold(theta)_0 \)^top cal(I) \( bold(theta)_0 \) \( bold(theta)_1 - bold(theta)_0 \) . $)

更高阶项由所谓的 Amari–Chentsov 张量得到，见 Amari \[10\] 以及 Ay 等\[16\] 中的第 4.2 节。在信息几何中，人们研究由 Fisher 信息在有效域 Θ 上诱导的（可能退化的）黎曼度量；我们参见 Nielsen \[285\] 中的第 3.7 节。

引理 2.21。考虑关于给定 σ-有限测度 ν 的两个密度 p 和 q。我们有 D#sub[KL];(p||q) ≥ 0，且 D#sub[KL];(p||q) = 0 当且仅当 p = q，ν-a.s.

证明。假设 Y ∼ pdν，则利用 Jensen 不等式，我们可以将 KL 散度改写为

#eqn("2.24", $ D_(upright(K L)) \( p \| \| q \) & = & integral p \( y \) upright("log") (frac(p \( y \), q \( y \))) d nu \( y \) med = med - bb(E)_p [upright("log") (frac(q \( Y \), p \( Y \)))]\
 & gt.eq & - upright("log") bb(E)_p [frac(q \( Y \), p \( Y \))] med = med - upright("log") integral q \( y \) d nu \( y \) med gt.eq med 0 . $)

等号成立当且仅当 p = q，ν-a.s.。(2.24) 的最后一个不等式考虑到 q 不一定需要是关于 ν 的密度，即我们也可以有$integral q \( y \) d nu \( y \) < 1$。□

=== 2.3.2　单位偏差与 Bregman 散度

下一章将介绍参数的最大似然估计，见下文定义 3.4。最大似然估计量通过最大化（在观测值处求值的）似然函数得到。在 EDF 内最大化似然函数等价于最小化偏差损失函数。偏差损失函数基于单位偏差，而单位偏差又对应于 KL 散度。本小节旨在讨论这一关系。这应被视为第 4 章的预备内容。

假设我们在单参数线性 EDF 内工作，即 T(y) = y。使用典范连接 h，我们由均值参数$mu in cal(M)$得到典范参数$theta = h \( mu \) in bold(Theta) subset.eq bb(R)$。若用观测值 Y（假定$Y in cal(M)$）替换（通常未知的）均值参数 μ，便得到与该观测值恰好校准的特定模型。这为我们提供了 θ 的典范参数估计$hat(theta)_Y = h \( Y \)$。现在，我们可以度量从由 θ 表示的任意模型到校准至观测值的模型$hat(theta)_Y = h \( Y \)$的 KL 散度。该 KL 散度由下式给出（我们使用 (2.21)，并令 ω = v∕φ = 1）

#dmath($ D_(upright(K L)) (f \( dot.op \; h \( Y \) \, 1 \)\| \| f \( dot.op \; theta \, 1 \)) & = & integral_(bb(R)) f \( y \; hat(theta)_Y \, 1 \) upright("log") (frac(f \( y \; hat(theta)_Y \, 1 \), f \( y \; theta \, 1 \))) d nu \( y \)\
 & = & (h \( Y \) - theta) Y - kappa \( h \( Y \) \) + kappa \( theta \) med gt.eq med 0 . $)

后一对象是所选 EDF 的单位偏差（相差因子 2）。它在预测建模中起着关键作用。

#overview[在 κ 为陡峭的假设下，我们如下定义单位偏差：]

#eqn("2.25", $ frak(D) : circle(frak(C)) times cal(M) arrow.r bb(R)_(+) \, #h(2em) \( y \, mu \) mapsto frak(D) \( y \, mu \) = 2 (y h \( y \) - kappa \( h \( y \) \) - y h \( mu \) + kappa \( h \( mu \) \)) gt.eq 0 \, $)

其中$frak(C)$是 Y 的支撑$frak(T)$的凸闭包，而$cal(M)$是所选 EDF 的对偶参数空间。κ 的陡峭性所蕴含的结论见定理 2.19。

该单位偏差$frak(d)$由 KL 散度得到，它是两个对数似然函数之差（的两倍），其中一个使用典范参数 h(y)，另一个具有任意典范参数。即，对于 μ = κ′(θ)，

#eqn("2.26", $ frak(d) \( y \, mu \) & = & 2 med D_(upright(K L)) \( f \( dot.op \; h \( y \) \, 1 \) \| \| f \( dot.op \; theta \, 1 \) \) \
 & = & 2 med phi / v med (upright("log") f \( y \; h \( y \) \, v \/ phi \) - upright("log") f \( y \; theta \, v \/ phi \)) \, $)

对于一般的$omega = v \/ phi in cal(W)$。后者可改写为

#eqn("2.27", $ f \( y \; theta \, v \/ phi \) = f \( y \; h \( y \) \, v \/ phi \) med exp {- frac(1, 2 phi \/ v) frak(d) \( y \, kappa' \( theta \) \)} . $)

这看起来像高斯分布的推广，其中指数中的平方差 (y − μ)#super[2]; 被单位偏差$frak(d) \( y \, mu \)$（其中 μ = κ′(θ)）替换。以下引理进一步支持了这一解释。

引理 2.22。在假设 2.6 以及累积量函数 κ 为陡峭的假设下，所选 EDF 的单位偏差$frak(d) (y \, mu) gt.eq 0$为零当且仅当 y = μ。此外，单位偏差$frak(d) (y \, mu)$关于 (y, μ) 在内部二次连续可微，并且

#dmath($ frac(partial^2 frak(d) (y \, mu), partial mu^2)\| zws_(y = mu) = frac(partial^2 frak(d) (y \, mu), partial y^2)\| zws_(y = mu) = - frac(partial^2 frak(d) (y \, mu), partial mu partial y)\| zws_(y = mu) = 2 \/ V \( mu \) > 0 . $)

证明。正性以及“当且仅当”的陈述由引理 2.21 和 κ 的严格凸性推出。连续可微性由 κ 在 Θ 内部的平滑性推出。此外，我们有

#dmath($ frac(partial^2 frak(d) (y \, mu), partial mu^2)\| zws_(y = mu) = frac(partial, partial mu) 2 (- y h' \( mu \) + mu h' \( mu \))\| zws_(y = mu) = 2 h' \( mu \) = 2 \/ kappa'' \( h \( mu \) \) = 2 \/ V \( mu \) > 0 \, $)

其中 V (μ) 是推论 2.14 中引入的所选 EDF 的方差函数。其余二阶导数可通过类似的（直接的）计算得到。□

注 2.23。

#bullist((
[
引理 2.22 表明，$frak(d) \( y \, mu \)$的单位偏差定义依据 Jørgensen \[203\] 中的定义 1.1 提供了所谓的正则单位偏差。此外，任何能够针对（正则）单位偏差化为形式 (2.27) 的模型都称为（正则）再生离散模型，见 Jørgensen \[203\] 的定义 1.2。
],
[
一般而言，单位偏差$frak(d) \( y \, mu \)$在其两个自变量 y 和 μ 上并不对称，我们将在下文图 11.1 中回到这一点。
]
,))

更一般地，KL 散度和单位偏差可以嵌入 Bregman 损失函数\[50\] 的框架中。我们限定于单参数 EDF 情形。假设 ψ 是严格凸函数。y 与 μ 之间关于 ψ 的 Bregman 散度定义为

#eqn("2.28", $ D_psi \( y \, mu \) = psi \( y \) - psi \( mu \) - psi' \( mu \) (y - mu) med gt.eq med 0 \, $)

其中 ψ′ 是 ψ 的（次）梯度。下界由 ψ 的凸性成立。考虑针对所选 EDF 的具体选择 ψ(μ) = μh(μ) − κ(h(μ))。与引理 2.22 类似，我们有 ψ″(μ) = h′(μ) = 1∕V (μ) \> 0，这说明该选择是严格凸的。对 ψ 使用这一选择可得到单位偏差（相差因子 1∕2）

#eqn("2.29", $ D_psi \( y \, mu \) = y h \( y \) - kappa \( h \( y \) \) + kappa \( h \( mu \) \) - h \( mu \) y = 1 / 2 frak(d) \( y \, mu \) . $)

#overview[因此，单位偏差$frak(d)$可以理解为对数似然之差 (2.26)，也可以理解为 KL 散度 D#sub[KL]; 和 Bregman 散度 D#sub[ψ];。]

例 2.24（泊松模型）。我们从一个单参数 EF 例子开始。考虑累积量函数$kappa \( theta \) = exp { theta }$，其典范参数为$theta in bold(Theta) = bb(R)$，这给出泊松模型。对于从模型 θ#sub[1]; 到模型 θ#sub[0]; 的 KL 散度，我们得到

#dmath($ D_(upright(K L)) \( f \( dot.op \; theta_0 \) \| \| f \( dot.op \; theta_1 \) \) = exp { theta_1 } - exp { theta_0 } - (theta_1 - theta_0) exp { theta_0 } med gt.eq med 0 \, $)

当且仅当 θ#sub[0]; = θ#sub[1]; 时其为零。Fisher 信息由下式给出

#dmath($ cal(I) \( theta \) = kappa'' \( theta \) = exp { theta } > 0 . $)

若观测到 Y \> 0，我们得到由典范参数$hat(theta)_Y = h \( Y \) = upright("log") \( Y \)$描述的模型。这给出单位偏差，见 (2.26)，

#dmath($ frak(d) \( Y \, mu \) & = & 2 D_(upright(K L)) \( f \( dot.op \; h \( Y \) \, 1 \) \| \| f \( dot.op \; theta \, 1 \) \)\
 & = & 2 (e^theta - Y - \( theta - upright("log") \( Y \) \) Y)\
 & = & 2 (mu - Y - Y upright("log") (mu / Y)) med gt.eq med 0 \, $)

其中$mu = kappa' \( theta \) = exp { theta }$。该泊松单位偏差通常用于模型拟合和预测评估，例如见 (5.28)。$square.filled.medium$

例 2.25（伽马模型）。第二个例子考虑向量值参数的 EF 例子。我们考虑累积量函数 κ(θ) = log Γ(θ#sub[2];) − θ#sub[2];log(−θ#sub[1];)；这给出伽马模型，见第 2.1.3 节。对于从模型 θ#sub[1]; 到模型 θ#sub[0]; 的 KL 散度，我们得到

#dmath($ D_(upright(K L)) \( f \( dot.op \; bold(theta)_0 \) \| \| f \( dot.op \; bold(theta)_1 \) \) & = & (theta_(0 \, 2) - theta_(1 \, 2)) frac(Gamma' \( theta_(0 \, 2) \), Gamma \( theta_(0 \, 2) \)) - upright("log") (frac(Gamma \( theta_(0 \, 2) \), Gamma \( theta_(1 \, 2) \)))\
 &  & + med theta_(1 \, 2) upright("log") (frac(- theta_(0 \, 1), - theta_(1 \, 1))) + theta_(0 \, 2) (frac(- theta_(1 \, 1), - theta_(0 \, 1)) - 1) med gt.eq med 0 . $)

Fisher 信息矩阵由下式给出

#dmath($ cal(I) \( bold(theta) \) = nabla_(bold(theta))^2 kappa \( bold(theta) \) = mat(delim: "(", frac(theta_2, \( - theta_1 \)^2), frac(1, - theta_1); frac(1, - theta_1), frac(Gamma'' \( theta_2 \) Gamma \( theta_2 \) - Gamma' \( theta_2 \)^2, Gamma \( theta_2 \)^2)) . $)

Fisher 信息矩阵$cal(I) \( bold(theta) \)$中的非对角项非零，这意味着典范参数 θ 的两个分量相互作用。选择不同的参数化 μ = θ#sub[2];∕(−θ#sub[1];)（对偶均值参数化）和 α = θ#sub[2];，我们得到 (μ, α) 中的对角 Fisher 信息

#eqn("2.30", $ cal(I) \( mu \, alpha \) = mat(delim: "(", alpha / mu^2, 0; 0, frac(Gamma'' \( alpha \) Gamma \( alpha \) - Gamma' \( alpha \)^2, Gamma \( alpha \)^2) - 1 / alpha) = mat(delim: "(", alpha / mu^2, 0; 0, Psi' \( alpha \) - 1 / alpha) \, $)

其中 Ψ 是 digamma 函数，见第 10 页的脚注 2。该变换是通过使用变量变换的相应雅可比矩阵得到的；更多细节在下面的 (3.16) 中给出。在这种新表示中，参数 μ 和 α 是正交的；项$Psi' \( alpha \) - 1 / alpha$将在下面的注 5.26 和注 5.28 中进一步讨论。

使用这种基于均值 μ 和离散度 1∕α 的第二种参数化，我们得到 gamma 模型的 EDF 表示。这使我们能够计算相应的单位偏差（在 EDF 内），在 gamma 情形下它由下式给出

#dmath($ frak(d) \( Y \, mu \) = 2 (Y / mu - 1 + upright("log") (mu / Y)) med gt.eq med 0 . $)

$square.filled.medium$

例 2.26（逆高斯模型）。我们的最后一个例子考虑逆高斯向量值参数 EF 情形。我们考虑累积量函数$kappa \( bold(theta) \) = - 2 \( theta_1 theta_2 \)^(1 \/ 2) - 1 / 2 upright("log") \( - 2 theta_2 \)$，见第 2.1.3 节。对于从模型 θ#sub[1]; 到模型 θ#sub[0]; 的 KL 散度，我们得到

#dmath($ D_(K L) \( f \( dot.op \; bold(theta)_0 \) parallel f \( dot.op \; bold(theta)_1 \) \) & = - theta_(1 \, 1) sqrt(frac(- theta_(0 \, 2), - theta_(0 \, 1))) - theta_(1 \, 2) sqrt(frac(- theta_(0 \, 1), - theta_(0 \, 2))) - 2 sqrt(theta_(1 \, 1) theta_(1 \, 2))\
 & quad + frac(theta_(0 \, 2) - theta_(1 \, 2), - 2 theta_(0 \, 2)) + 1 / 2 log (frac(- theta_(0 \, 2), - theta_(1 \, 2))) gt.eq 0 . $)

Fisher 信息矩阵由下式给出

#dmath($ cal(I) \( bold(theta) \) = nabla_(bold(theta))^2 kappa \( bold(theta) \) = mat(delim: "(", frac(\( - 2 theta_2 \)^(1 \/ 2), \( - 2 theta_1 \)^(3 \/ 2)), - frac(1, 2 \( theta_1 theta_2 \)^(1 \/ 2)); - frac(1, 2 \( theta_1 theta_2 \)^(1 \/ 2)), frac(\( - 2 theta_1 \)^(1 \/ 2), \( - 2 theta_2 \)^(3 \/ 2)) + frac(2, \( - 2 theta_2 \)^2)) . $)

同样，Fisher 信息矩阵$cal(I) \( bold(theta) \)$中的非对角项在典范参数化中非零。我们通过设置 μ = (−2θ#sub[2];∕(−2θ#sub[1];))#super[1∕2]; 和 α = −2θ#sub[2]; 切换到均值参数化。这为我们提供了对角 Fisher 信息

#eqn("2.31", $ cal(I) \( mu \, alpha \) = mat(delim: "(", alpha / mu^3, 0; 0, frac(1, 2 alpha^2)) . $)

该变换同样是通过使用变量变换的相应雅可比矩阵得到的，见下面的 (3.16)。我们比较 (2.30) 和 (2.31) 的右下角元素。注意我们有 digamma 函数的一阶近似

#dmath($ Psi \( alpha \) med approx med upright("log") alpha - frac(1, 2 alpha) \, $)

并且求导表明这些 Fisher 信息元素在一阶意义下等价；这也用于下面第 5.5.2 节中的鞍点近似。使用这种基于均值 μ 和离散度 1∕α 的第二种参数化，我们得到逆高斯模型的 EDF 表示，其单位偏差为

#dmath($ frak(d) \( Y \, mu \) = frac(\( Y - mu \)^2, mu^2 Y) med gt.eq med 0 . $)

$square.filled.medium$

更多例子将在下面的第 4 章中给出。
