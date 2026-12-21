#import "../template.typ": *

= 第 3 章　估计理论

本章介绍决策与估计理论。该介绍基于 Lehmann \[243, 244\] 的著作、Künsch \[229\] 的讲义以及 Van der Vaart \[363\] 的著作。本章呈现经典统计估计理论，将估计置于历史背景之中，并为现代数据科学与预测建模提供重要方面和直觉。进一步阅读推荐 Barndorff-Nielsen \[23\]、Berger \[31\]、Bickel–Doksum \[33\] 和 Efron–Hastie \[117\] 的著作。

== 3.1　决策理论导论

我们从取值于可测空间$bb(Y) subset bb(R)^n$的观测向量出发，其中$n in bb(N)$表示 Y 中分量 Y#sub[i];（1 ≤ i ≤ n）的个数。假设该观测向量 Y 由属于族$cal(P) = { P \( dot.op \; theta \) \; theta in bold(Theta) }$的分布生成，该族由参数集 Θ 参数化。

注 3.1. 我们将使用的记号中有一些微妙之处。我们用 P(⋅;θ) 表示观测向量 Y 的分布，而若考虑 Y 的特定分量 Y#sub[i];，则使用记号 Y#sub[i]; ∼ F(⋅;θ)。我们作此区分，是因为在估计理论中人们常考虑独立同分布观测 Y#sub[i]; ∼ F(⋅;θ)，1 ≤ i ≤ n，其（在此情形下）联合乘积分布为 Y ∼ P(⋅;θ)。随后该分布用于最大似然估计等目的。族$cal(P)$由 θ ∈ Θ 参数化；若想强调该参数是 k 维向量，我们使用粗体记号 θ，这类似于第 2 章引入的 EF，但本章不限于 EF。最后，我们假设可识别性，即不同的参数 θ 给出不同的分布$P \( dot.op \; theta \) in cal(P)$。

为明确思路，假设我们想确定 Θ 上给定泛函 γ(⋅) 的 γ(θ)。通常真值 θ ∈ Θ 未知，且我们无法显式确定 γ(θ)。因此，我们尝试从数据 Y ∼ P(⋅;θ) 估计 γ(θ)，该数据属于同一 θ ∈ Θ。例如，可设想在第 2 章的 EDF 中工作，并关注 Y 的均值$mu = bb(E)_theta \[ Y \] = kappa' \( theta \)$。因此，我们的目标是确定 γ(θ) = κ#super[′];(θ)。若真 θ 未知，且我们有来自该模型的一个观测 Y，则可尝试从 Y 估计 γ(θ) = κ#super[′];(θ)。这一动机基于对 γ(θ) 的估计，但以下决策框架更为一般，例如，它也可用于统计假设检验。

将可能决策（行动）的动作空间记为$bb(A)$。在决策理论中，我们寻找一个决策规则（行动规则）

#eqn("3.1", $ A : bb(Y) arrow.r bb(A) \, #h(2em) bold(Y) mapsto A \( bold(Y) \) \, $)

应将其理解为基于观测 Y 对 γ(θ) 的有根据猜测。决策规则依据（给定的）损失函数来评价

#eqn("3.2", $ L : bold(Theta) times bb(A) arrow.r bb(R)_(+) \, #h(2em) \( theta \, a \) mapsto L \( theta \, a \) gt.eq 0 . $)

L(θ, a) 描述行动$a in bb(A)$相对于真实参数选择 θ ∈ Θ 的损失。决策规则 A 对由 Y ∼ P(⋅;θ) 生成的数据的风险函数定义为

#eqn("3.3", $ theta med mapsto med cal(R) \( theta \, A \) = bb(E)_theta \[ L \( theta \, A \( bold(Y) \) \) \] = integral_(bb(Y)) L (theta \, A \( bold(y) \)) d P \( bold(y) \; theta \) \, $)

其中$bb(E)_theta$是关于概率分布 P(⋅;θ) 的期望。风险函数 (3.3) 描述了使用决策规则 A 的长期平均损失。作为一个例子，我们可以设想通过决策规则 Y ↦A(Y) 来估计未知（真实）参数 θ 的 γ(θ)。那么，若考虑 γ(θ) 与其估计 A(Y) 之间的差异，损失函数 L(θ, A(Y)) 应描述这种估计损失，而风险函数$cal(R) \( theta \, A \)$则是该情形下的平均估计损失。

好的决策规则 A 应具有较小的风险$cal(R) \( theta \, A \)$。遗憾的是，这一说法颇具理论性，因为一般而言，真实的数据生成参数 θ 是未知的，决策规则相对于真实参数的优劣无法显式评估，而风险只能被估计（例如，使用自助法）。此外，通常并不存在在一切 θ ∈ Θ 上一致最优的决策规则 A。出于这些原因，我们（只能）尝试剔除那些明显不好的决策规则。下面给出两个入门示例。

例 3.2（极小极大决策规则）。若对于所有备选决策规则$tilde(A) : bb(Y) arrow.r bb(A)$，均有

#dmath($ sup_(theta in bold(Theta)) cal(R) \( theta \, A \) lt.eq sup_(theta in bold(Theta)) cal(R) \( theta \, tilde(A) \) . $)

极小极大决策规则是真实 θ 在最坏情况下的最佳选择，即它使最坏情况风险最小化。$square.filled.medium$

例 3.3（贝叶斯决策规则）。假设给定 Θ 上的分布 π。若决策规则 A 满足

#dmath($ A = arg min_(tilde(A)) integral_Theta cal(R) \( theta \, tilde(A) \) d pi \( theta \) . $)

分布 π 称为 Θ 上的先验分布。$square.filled.medium$

上述示例给出了决策规则的两种可能选择。第一种试图使最坏情况风险最小化，而第二种则利用以 Θ 上的先验分布 π 形式给出的附加知识。这意味着在第二种情形中我们施加了更强的假设，以获得更强的结论。实践中的困难在于证明这些更强的假设，从而验证更强的结论。下面，我们将介绍好的决策规则应满足的其他准则；在估计中，一个重要的准则是无偏性。

== 3.2　参数估计

本节重点在于从观测 Y ∼ P(⋅;θ) 估计（未知）参数 θ ∈ Θ。为此，我们考虑以 A(Y) 估计 θ 的决策规则$A : bb(Y) arrow.r bb(A) = bold(Theta)$。我们假设相对于$bb(Y) subset bb(R)^n$上的固定 σ-有限测度 ν，存在密度 p(⋅;θ)，

#dmath($ d P \( bold(y) \; theta \) = p \( bold(y) \; theta \) d nu \( bold(y) \) \, $)

对所有分布$P \( dot.op \; theta \) in cal(P)$，即对所有 θ ∈ Θ。

#overview[定义 3.4［最大似然估计量，MLE］ 对于给定观测$bold(Y) in bb(Y)$，θ 的最大似然估计量（MLE）由下式给出（在存在且唯一的条件下）]

#dmath($ hat(theta)^(upright("MLE")) = arg max_(tilde(theta) in Theta) p \( bold(Y) \; tilde(theta) \) = arg max_(tilde(theta) in Theta) ell_(bold(Y)) \( tilde(theta) \) \, $)

#overview[其中 p(Y;θ) 的对数似然函数定义为$theta mapsto ell_(bold(Y)) \( theta \) = log p \( bold(Y) \; theta \)$。]

MLE $bold(Y) mapsto hat(theta)^(upright(M L E)) = hat(theta)^(upright(M L E)) \( bold(Y) \) = A \( bold(Y) \)$无非是一个用于估计 θ 的特定决策规则，其行动空间为$bb(A) = bold(Theta)$。现在我们可以开始探讨该决策规则在给定损失函数 L 下的风险函数$cal(R) \( theta \, hat(theta)^(upright(M L E)) \)$。

例 3.5（EDF 中的 MLE）。我们强调，本例贯穿本讲义使用。假设（独立的）各分量服从给定的 EDF 分布。也就是说，我们假设 Y#sub[1];，…，Y#sub[n]; 相互独立，且关于$bb(R)$上的 σ-有限测度具有由下式给出的密度，见 (2.14)，

#dmath($ Y_i med tilde.op med f \( y_i \; theta \, v_i \/ phi \) = exp {frac(y_i theta - kappa \( theta \), phi \/ v_i) + a \( y_i \; v_i \/ phi \)} \, $)

对于 1 ≤ i ≤ n。注意这些随机变量并非独立同分布，因为它们的风险暴露 v#sub[i]; \> 0 可能不同。全文始终假设假设 2.6 得到满足，且累积量函数 κ 是陡峭的，见定理 2.19。关于后一点，我们还可参见注 2.20：支撑$frak(T)_(v_i \/ phi)$（即 Y#sub[i]; 的支撑）可能不同；然而，这些支撑具有相同的凸闭包。

Y#sub[i]; 之间的独立性意味着联合概率 P(⋅;θ) 是个体分布 F(⋅;θ, v#sub[i];∕φ)（1 ≤ i ≤ n）的乘积分布。因此，EDF 中 θ 的 MLE 可通过求解下式得到

#dmath($ hat(theta)^(upright("MLE")) = arg max_(tilde(theta) in Theta) ell_(bold(Y)) \( tilde(theta) \) = arg max_(tilde(theta) in Theta) sum_(i = 1)^n frac(Y_i tilde(theta) - kappa \( tilde(theta) \), phi \/ v_i) . $)

#overview[由于累积量函数 κ 严格凸，我们得到 MLE（在存在的前提下）]

#dmath($ hat(theta)^(upright(M L E)) = hat(theta)^(upright(M L E)) \( bold(Y) \) = \( kappa' \)^(- 1) (frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i)) = h (frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i)) . $)

因此，通过应用典范连接 h = (κ#super[′];)#super[−1]; 可得到 MLE，见定义 2.8；κ 的严格凸性意味着 MLE 唯一。然而，存在性需要更仔细地分析！可能发生 MLE $hat(theta)^(upright(M L E))$是有效域 Θ 的边界点，而该边界点可能不存在（若 Θ 是开集）。我们给出一个例子。假设我们在第 2.1.2 节给出的泊松模型中分析。泊松模型中的典范连接是对数连接$mu mapsto h \( mu \) = log \( mu \)$，对 μ \> 0。在泊松情形下，以正概率有$sum_(i = 1)^n v_i Y_i = 0$。因此，以正概率 MLE $hat(theta)^(upright(M L E))$不存在（此时为退化泊松模型）。

由于典范连接严格递增，我们也可以在对偶（均值）参数化中进行 MLE。对偶参数空间由下式给出，见注 2.9，其均值参数为$mu = kappa' \( theta \) in cal(M)$。这促使我们

#eqn("3.4", $ hat(mu)^(upright("MLE")) = arg max_(tilde(mu) in cal(M)) ell_(bold(Y)) \( h \( tilde(mu) \) \) = arg max_(tilde(mu) in cal(M)) sum_(i = 1)^n frac(Y_i h \( tilde(mu) \) - kappa \( h \( tilde(mu) \) \), phi \/ v_i) . $)

#overview[在存在的前提下，这给出了唯一的 MLE]

#eqn("3.5", $ hat(mu)^(upright(M L E)) med = med hat(mu)^(upright(M L E)) \( bold(Y) \) med = med frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i) . $)

此外，该对偶 MLE 也未必存在（在对偶参数空间$cal(M)$中）。在累积量函数 κ 为陡峭的假设下，我们知道对偶参数空间$overline(cal(M))$的闭包包含支撑$frak(T)_(v_i \/ phi)$（即 Y#sub[i]; 的支撑），见定理 2.19 和注 2.20。因此，在这种情况下，我们可以对偶参数空间取闭包，并得到 MLE $hat(mu)^(upright(M L E)) in overline(cal(M))$（在可能退化的模型中）。在上述退化泊松情形中，我们得到$hat(mu)^(upright(M L E)) = 0$，它位于对偶参数空间的边界$partial cal(M)$上。$square.filled.medium$

#envblock([定义 3.6], [
\[贝叶斯估计量\] 对于给定观测$bold(Y) in bb(Y)$和 Θ 上的给定先验分布 π，θ 的贝叶斯估计量由下式给出（在存在的前提下）

#dmath($ hat(theta)^(upright(B a y e s)) med = med hat(theta)^(upright(B a y e s)) \( bold(Y) \) med = med bb(E)_pi \[ theta \| bold(Y) \] \, $)

其中右侧的条件期望是在给定观测 Y = y 下，按后验分布 π(θ|y) ∝ p(y;θ)π(θ) 计算的。
])

例 3.7（贝叶斯估计量）。假设$bb(A) = bold(Theta) = bb(R)$，并选择平方损失函数 L(θ, a) = (θ − a)#super[2];。假设对 ν-几乎处处（ν-a.e.）的$bold(y) in bb(Y)$，下述决策规则$A : bb(Y) arrow.r bb(A)$存在

#eqn("3.6", $ A \( bold(y) \) = arg min_(a in cal(A)) bb(E)_pi [\( theta - a \)^2 divides bold(Y) = bold(y)] \, $)

其中期望关于后验分布 π(θ|y) 计算。此处，A 是关于 π 和 L(θ, a) = (θ − a)#super[2]; 的贝叶斯决策规则：由假设 (3.6)，对任意其他决策规则$tilde(A) : bb(Y) arrow.r bb(A)$，ν-几乎必然（ν-a.s.）地有

#dmath($ bb(E)_pi \[ \( theta - A \( bold(Y) \) \)^2 \| bold(Y) = bold(y) \] lt.eq bb(E)_pi \[ \( theta - tilde(A) \( bold(Y) \) \)^2 \| bold(Y) = bold(y) \] . $)

应用塔性质，对任意其他决策规则$tilde(A)$，可得

#dmath($ integral_(bold(Theta)) cal(R) \( theta \, A \) d pi \( theta \) = bb(E) \[ \( theta - A \( bold(Y) \) \)^2 \] lt.eq bb(E) \[ \( theta - tilde(A) \( bold(Y) \) \)^2 \] = integral_(bold(Theta)) cal(R) \( theta \, tilde(A) \) d pi \( theta \) \, $)

其中期望$bb(E)$是关于 Y 与 θ 的联合分布计算的。这证明 A 是关于 π 和 L(θ, a) = (θ − a)#super[2]; 的贝叶斯决策规则，见例 3.3。最后注意，定义 3.2 中给出的条件期望是 (3.6) 的极小化者。这为定义 3.2 中（针对平方损失函数）使用贝叶斯估计量这一名称提供了依据。一般损失函数 L 下的贝叶斯估计量情形见 Lehmann \[244\] 的定理 4.1.1。$square.filled.medium$

#envblock([定义 3.8], [
［矩估计量］假设$bold(Theta) subset.eq bb(R)^k$，且 Y 的分量 Y#sub[i]; 独立同分布（i.i.d.），服从 F(⋅;θ)，并对所有 θ ∈ Θ 具有有限的 k 阶矩。大数定律表明，对所有 1 ≤ l ≤ k，几乎必然（a.s.）有

#dmath($ lim_(n arrow.r oo) 1 / n sum_(i = 1)^n Y_i^l = bb(E)_(bold(theta)) \[ Y_1^l \] . $)

假设下述映射可逆（在 (3.7)–(3.8) 的适当值域定义下）

#eqn("3.7", $ bold(gamma) : Theta arrow.r bb(R)^k \, #h(2em) bold(theta) mapsto bold(gamma) \( bold(theta) \) = \( bb(E)_(bold(theta)) \[ Y_1 \] \, dots.h \, bb(E)_(bold(theta)) \[ Y_1^k \] \)^top . $)

θ 的矩估计量定义为

#eqn("3.8", $ hat(bold(theta))^(upright("MM")) = hat(bold(theta))^(upright("MM")) \( bold(Y) \) = bold(gamma)^(- 1) (1 / n sum_(i = 1)^n Y_i \, dots.h \, 1 / n sum_(i = 1)^n Y_i^k)^top . $)
])

最大似然估计量（MLE）、贝叶斯估计量和矩估计量是最常用的参数估计量。在某些假设下，它们可能具有我们将在下文探讨的附加性质。在本节余下部分，我们基于观测 Y 的经验分布，给出关于估计量的另一种视角。

假设 Y 的分量 Y#sub[i]; 为实值且独立同分布（i.i.d.），服从 F。由观测诱导的经验分布为

#eqn("3.9", $ hat(F)_n \( y \) = 1 / n sum_(i = 1)^n upright(bold(1))_({ Y_i lt.eq y }) #h(2em) upright("对所有 ") y in bb(R) \, $)

还可参见图 1.2（左侧）。Glivenko–Cantelli 定理\[64, 159\] 表明，当 n →∞ 时，经验分布$hat(F)_n$几乎必然（a.s.）一致收敛于 F。

#envblock([定义 3.9], [
\[Fisher 相合性\] 用$frak(P)$表示给定概率空间上所有分布函数构成的集合。令$Q : frak(P) arrow.r bold(Theta)$为具有如下性质的泛函

#dmath($ Q \( F \( dot.op \; theta \) \) = theta #h(2em) upright("对所有 ") F \( dot.op \; theta \) in cal(F) = { F \( dot.op \; theta \) \; theta in bold(Theta) } subset frak(P) . $)

这样的泛函分别称为关于$cal(F)$和 θ ∈ Θ 的 Fisher 相合泛函。
])

给定的 Fisher 相合泛函 Q 引出估计量$hat(theta) = Q \( hat(F)_n \) in bold(Theta)$。这正是我们在矩估计量 (3.8) 中所采用的做法，其中 Fisher 相合泛函由 (3.7) 的逆诱导得到。下一个例子表明，这对 MLE 同样适用。

例 3.10（MLE 与 Kullback–Leibler (KL) 散度）。MLE 可由一个 Fisher 相合泛函得到。对$F in frak(P)$，考虑泛函

#dmath($ Q \( F \) = arg max_(tilde(theta)) integral log f \( y \; tilde(theta) \) d F \( y \) \, $)

假定$f \( dot.op \; tilde(theta) \)$是关于$bb(R)$上某个 σ-有限测度的密度。假定 F 关于$bb(R)$上的 σ-有限测度 ν 具有密度 f。那么，我们可以将上式改写为

#dmath($ Q \( F \) = arg min_(tilde(theta)) integral log (frac(f \( y \), f \( y \; tilde(theta) \))) f \( y \) d nu \( y \) = arg min_(tilde(theta)) D_(K L) \( f parallel f \( dot.op \; tilde(theta) \) \) . $)

后者就是我们在第 2.3 节中遇到的 Kullback–Leibler (KL) 散度。引理 2.21 表明，KL 散度非负，并且当且仅当两个密度 f 和$f \( dot.op \; tilde(theta) \)$在 ν-a.s. 意义下相同时它为零。这意味着 Q(F(⋅;θ)) = θ。因此，在假定可识别性的情况下，Q 对 θ ∈ Θ 是 Fisher 相合的，参见注 3.1。

接下来，我们使用这个 Fisher 相合泛函（KL 散度）来得到 MLE。将未知分布 F 替换为经验分布，得到

#dmath($ Q \( hat(F)_n \) & = arg min_(tilde(theta)) D_(K L) \( hat(f)_n parallel f \( dot.op \; tilde(theta) \) \)\
 & = arg max_(tilde(theta)) 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \) = hat(theta)^(upright("MLE")) \, $)

其中我们使用了经验密度$hat(f)_n$将大小为 1∕n 的点质量分配给 i.i.d. 观测 Y#sub[1];，…，Y#sub[n];。因此，θ 的 MLE $hat(theta)^(upright(M L E))$可通过选择模型$f \( dot.op \; tilde(theta) \)$、$tilde(theta) in bold(Theta)$得到，该模型在 KL 散度意义下最接近 i.i.d. 观测 Y#sub[i]; ∼ F 的经验分布$hat(F)_n$。注意，在此构造中，我们并不假定真实分布 F 属于$cal(F)$，参见定义 3.2。$square.filled.medium$

注 3.11。

#bullist((
[
θ 的估计量的许多性质都基于 Fisher 相合泛函 Q 的性质（在它们存在的情形下）。例如，当 n →∞ 时的渐近性质可由 Fisher 相合泛函 Q 的光滑性性质得到，或者利用影响函数，我们可以分析单个观测 Y#sub[i]; 对决策规则$hat(theta) = hat(theta) \( bold(Y) \) = Q \( hat(F)_n \)$的影响。后者是稳健统计的基础，参见 Huber \[194\] 和 Hampel 等\[180\]。由于 Fisher 相合泛函并不要求真实分布属于$cal(F)$，因此需要仔细考虑待估计的量。
],
[
关于参数估计的讨论隐含地假定了真实数据生成模型属于族$cal(P) = { P \( dot.op \; theta \) \; theta in bold(Theta) }$，唯一的问题是在 Θ 中找到真实参数。更一般地，还应当考虑相对于所选族$cal(P)$的模型不确定性，即数据生成模型可能不属于该族。当然，这个问题要困难得多。我们将在下文第 11.1.4 节中更详细地探讨这一问题。
]
,))

== 3.3　无偏估计量

本节我们引入决策规则的一致最小方差无偏（UMVU）性质。这在保险定价中是非常有吸引力的性质，因为它为决策规则（以及由此得到的价格）提供了一种质量说明。现阶段尚不清楚无偏性如何与例如 θ 的 MLE 相关联。

=== 3.3.1　Cramér–Rao 信息界

上文我们已经陈述了决策规则的一些质量标准，例如极小极大性质。在金融应用中一个至关重要的性质是所谓的无偏性（针对均值估计），因为它保证了总体（价格）水平得到正确设定。

#overview[定义 3.12 \[一致最小方差无偏，UMVU\] 如果对所有 Y ∼ P(⋅;θ)，θ ∈ Θ，都有，则决策规则$A : bb(Y) arrow.r bb(A) = bb(R)$对$gamma : bold(Theta) arrow.r bb(R)$是无偏的]

#eqn("3.10", $ bb(E)_theta \[ A \( bold(Y) \) \] = gamma \( theta \) . $)

#overview[如果除无偏性(3.10)之外，我们还有，则决策规则 A 称为 γ 的 UMVU]

#dmath($ upright(V a r)_theta \( A \( bold(Y) \) \) lt.eq upright(V a r)_theta \( tilde(A) \( bold(Y) \) \) \, $)

#overview[对所有 θ ∈ Θ，且对任何其他对 γ 无偏的决策规则$tilde(A) : bb(Y) arrow.r bb(R)$。]

注意，无偏性在变换下不具有不变性，即，如果 A(Y) 对 γ(θ) 无偏，那么一般而言，b(A(Y)) 对 b(γ(θ)) 不是无偏的。例如，如果 b 是严格凸的，那么只需应用 Jensen 不等式即可得到一个反例。

我们的第一步是推导 Var#sub[θ];(A(Y)) 的一个一般下界。如果对 γ 的无偏决策规则 A 达到了这个一般下界，那么我们就知道它是 γ 的 UMVU。我们从 Lehmann \[244\] 第 2.6 节给出的一维情形开始。

#overview[定理 3.13 \[Cramér–Rao 信息界\] 假设分布 P(⋅;θ)，θ ∈ Θ，关于$bb(Y)$上给定的 σ-有限测度 ν 具有密度 p(⋅;θ)，并且$bold(Theta) subset bb(R)$是一个开区间，使得集合 {y; p(y;θ) \> 0} 不依赖于 θ ∈ Θ。令 A(Y) 对$gamma : bold(Theta) arrow.r bb(R)$无偏且具有有限二阶矩。如果极限]

#dmath($ frac(partial, partial theta) log p \( bold(y) \; theta \) = lim_(Delta arrow.r 0) 1 / Delta frac(p \( bold(y) \; theta + Delta \) - p \( bold(y) \; theta \), p \( bold(y) \; theta \)) $)

#overview[在 L#super[2];(P(⋅;θ)) 中存在，且如果]

#dmath($ cal(I) \( theta \) = bb(E)_theta [(frac(partial, partial theta) log p \( bold(Y) \; theta \))^2] med in med \( 0 \, oo \) \, $)

#overview[那么函数 θ↦γ(θ) 可微，$bb(E)_theta \[ frac(partial, partial theta) log p \( bold(Y) \; theta \) \] = 0$，并且我们有信息界]

#dmath($ upright(V a r)_theta \( A \( bold(Y) \) \) gt.eq frac(gamma' \( theta \)^2, cal(I) \( theta \)) . $)

证明。我们从任意函数$psi : bold(Theta) times bb(Y) arrow.r bb(R)$开始，其对所有 θ ∈ Θ 均具有有限方差 Var#sub[θ];(ψ(θ, Y)) ∈ (0, ∞)。Cauchy–Schwarz 不等式蕴含

#eqn("3.11", $ upright(V a r)_theta \( A \( bold(Y) \) \) gt.eq frac(upright(C o v)_theta \( A \( bold(Y) \) \, psi \( theta \, bold(Y) \) \)^2, upright(V a r)_theta \( psi \( theta \, bold(Y) \) \)) . $)

如果我们能使 (3.11) 的右端与决策规则 A(⋅) 无关，就得到了一个一般下界；我们也可参见 Lehmann \[244\] 中的定理 2.6.1。

柯西–施瓦茨不等式意味着，对任意 U ∈ L#super[2];(P(⋅;θ))，下述极限存在且等于

#eqn("3.12", $ lim_(Delta arrow.r 0) bb(E)_theta [1 / Delta frac(p \( bold(Y) \; theta + Delta \) - p \( bold(Y) \; theta \), p \( bold(Y) \; theta \)) U] = bb(E)_theta [frac(partial, partial theta) log p \( bold(Y) \; theta \) U] . $)

令 U ≡ 1 可得平均得分$bb(E)_theta \[ frac(partial, partial theta) log p \( bold(Y) \; theta \) \] = 0$，因为对充分小的 Δ

#dmath($ bb(E)_theta [frac(p \( bold(Y) \; theta + Delta \) - p \( bold(Y) \; theta \), p \( bold(Y) \; theta \))] = integral_(bb(Y)) frac(p \( bold(y) \; theta + Delta \) - p \( bold(y) \; theta \), p \( bold(y) \; theta \)) p \( bold(y) \; theta \) d nu \( bold(y) \) = 0 \, $)

其中我们利用了随机变量的支撑不依赖于 θ，且 θ 的定义域 Θ 是开集。

其次，在 (3.12) 中令 U = A(Y)。与上文类似，利用关于 γ 的无偏性，我们有

#dmath($ upright(C o v)_theta (A \( bold(Y) \) \, frac(p \( bold(Y) \; theta + Delta \) - p \( bold(Y) \; theta \), p \( bold(Y) \; theta \))) & = integral_(bb(Y)) A \( bold(y) \) frac(p \( bold(y) \; theta + Delta \) - p \( bold(y) \; theta \), p \( bold(y) \; theta \)) p \( bold(y) \; theta \) d nu \( bold(y) \)\
 & = gamma \( theta + Delta \) - gamma \( theta \) . $)

极限 (3.12) 的存在性保证了 γ 的可微性。最后，由 (3.11) 可得

#eqn("3.13", $ upright(V a r)_theta \( A \( bold(Y) \) \) gt.eq lim_(Delta arrow.r 0) frac(upright(C o v)_theta (A \( bold(Y) \) \, frac(p \( bold(Y) \; theta + Delta \) - p \( bold(Y) \; theta \), p \( bold(Y) \; theta \)))^2, upright(V a r)_theta (frac(p \( bold(Y) \; theta + Delta \) - p \( bold(Y) \; theta \), p \( bold(Y) \; theta \)))) = frac(gamma' \( theta \)^2, cal(I) \( theta \)) . $)

这就完成了证明。□

注记 3.14（Fisher 信息与得分）。

#bullist((
[
$cal(I) \( theta \)$称为 Fisher 信息或 Fisher 度量。
],
[
$s \( theta \, bold(Y) \) = frac(partial, partial theta) log p \( bold(Y) \; theta \)$称为得分，而定理 3.3.1 中的$bb(E)_theta \[ s \( bold(Y) \; theta \) \] = 0$表明，在该定理的假设下平均得分为零。
],
[
在 Lehmann \[244\] 第 2.6 节引理 6.1 的正则条件下
#eqn("3.14", $ cal(I) \( theta \) = bb(E)_theta [(frac(partial, partial theta) log p \( bold(Y) \; theta \))^2] = - bb(E)_theta [frac(partial^2, partial theta^2) log p \( bold(Y) \; theta \)] . $)
Fisher 信息$cal(I) \( theta \)$表示得分 s(θ, Y) 的方差。恒等式 (3.14) 说明了第 2.3 节中针对 EF 的 Fisher 信息概念的合理性。
],
[
为了确定未知 θ 的 Cramér–Rao 信息界，我们需要从可用数据估计 Fisher 信息$cal(I) \( theta \)$。有两种不同方法：或者我们选择
#dmath($ cal(I) \( hat(theta) \) = bb(E)_(hat(theta)) [(frac(partial, partial theta) log p \( bold(Y) \; theta \))^2] \, $)
或者我们选择观测 Fisher 信息
#dmath($ hat(cal(I)) \( hat(theta) \) = (frac(partial, partial theta) log p \( bold(Y) \; theta \))^2\| zws_(theta = hat(theta)) \, $)
对于给定数据 Y，其中$hat(theta) = hat(theta) \( bold(Y) \)$。估计的 Fisher 信息$cal(I) \( hat(theta) \)$和$hat(cal(I)) \( hat(theta) \)$在广义线性模型 (GLMs) 的 MLE 中均起核心作用。它们用于 Fisher 得分法、迭代重加权最小二乘 (IRLS) 算法和 Newton–Raphson 算法以确定 MLE。
],
[
定理 3.3.1 中的 Cramér–Rao 信息界以观测 Y ∼ p(⋅;θ) 表述。假设 Y 的分量 Y#sub[i]; 独立同分布于 f(⋅;θ)。在这种情况下，Fisher 信息按如下方式缩放：
#eqn("3.15", $ cal(I) \( theta \) = cal(I)_n \( theta \) = n cal(I)_1 \( theta \) \, $)
其中单个风险的 Fisher 信息（贡献）为
#dmath($ cal(I)_1 \( theta \) = bb(E)_theta [(frac(partial, partial theta) log f \( Y_1 \; theta \))^2] . $)
一般而言，Fisher 信息对独立随机变量具有可加性，因为密度的乘积取对数后具有可加性，且平均得分为零。
]
,))

#overview[命题 3.15 \[\] 对于 γ 的无偏决策规则 A 达到 Cramér–Rao 信息界，当且仅当密度具有形式$p \( bold(y) \; theta \) = exp {delta \( theta \) T \( bold(y) \) - beta \( theta \) + a \( bold(y) \)}$且 T = A。在这种情况下，我们有 γ(θ) = β#super[′];(θ)∕δ#super[′];(θ)。]

命题 3.3.1 的证明。Cauchy–Schwarz 不等式在 (3.13) 中取等号，当且仅当$frac(partial, partial theta) log p \( bold(y) \; theta \) = delta' \( theta \) A \( bold(y) \) - beta' \( theta \)$，ν-a.s.，对 Θ 上的某些函数 δ#super[′];(θ) 和 β#super[′];(θ) 成立。积分以及 p(⋅;θ) 是一个支撑不依赖于 θ ∈ Θ 的显式选择的密度这一事实，给出了蕴含“⇒”。对于蕴含“⇐”，我们考察 A = T 的情形

#dmath($ 0 = bb(E)_theta [frac(partial, partial theta) log p \( bold(Y) \; theta \)] = integral_(bb(Y)) \( delta' \( theta \) A \( bold(y) \) - beta' \( theta \) \) p \( bold(y) \; theta \) d nu \( bold(y) \) = delta' \( theta \) bb(E)_theta \[ A \( bold(Y) \) \] - beta' \( theta \) . $)

在这种情况下，我们有$gamma \( theta \) = bb(E)_theta \[ A \( bold(Y) \) \] = beta' \( theta \) \/ delta' \( theta \)$。此外，Cauchy–Schwarz 不等式取等号。证明完毕。□

单参数指数族 EF 满足命题 3.3.1 的性质，其中 δ(θ) = θ 且 β(θ) = κ(θ)，并且决策规则 A(y) = T(y) 达到 γ(θ) = κ#super[′];(θ) 的 Cramér–Rao 信息界。

我们给出 Cramér–Rao 信息界的多维版本。

#overview[定理 3.16 \[Cramér–Rao 信息界的多维版本，无证明\] 假设分布 P(⋅;θ)（θ ∈ Θ）关于$bb(Y)$上给定的 σ-有限测度 ν 具有密度 p(⋅;θ)，并且$bold(Theta) subset.eq bb(R)^k$是一个开凸集，使得集合 {y; p(y;θ) \> 0} 不依赖于 θ ∈ Θ。令 A(Y) 为$gamma : bold(Theta) arrow.r bb(R)$的无偏估计，且具有有限二阶矩。在附加正则条件下，见 Lehmann \[244\] 第 2.7 节的定理 7.3，我们有]

#dmath($ "Var"_theta \( A \( bold(Y) \) \) gt.eq \( nabla_(bold(theta)) bold(gamma) \( bold(theta) \) \)^top cal(I) \( bold(theta) \)^(- 1) nabla_(bold(theta)) bold(gamma) \( bold(theta) \) \, $)

#overview[其中（正定）Fisher 信息矩阵$cal(I) \( bold(theta) \) = \( cal(I)_(l \, j) \( bold(theta) \) \)_(1 lt.eq l \, j lt.eq k)$由下式给出]

#dmath($ cal(I)_(l \, j) \( bold(theta) \) = bb(E)_(bold(theta)) [frac(partial, partial theta_l) log p \( bold(Y) \; bold(theta) \) frac(partial, partial theta_j) log p \( bold(Y) \; bold(theta) \)] \, $)

#overview[对于 1 ≤ l, j ≤ k。]

注 3.17。

#bullist((
[
每当 γ(θ) 的无偏决策规则 A(Y) 达到 Cramér–Rao 信息界时，它就是 UMVU。因此，它在所有无偏决策规则中使风险函数$cal(R) \( bold(theta) \, A \)$最小化，而该风险函数基于平方损失 L(θ, a) = (γ(θ) − a)#super[2];，因为对 γ(θ) 的无偏性给出$cal(R) \( bold(theta) \, A \) = upright(V a r)_(bold(theta)) \( A \( bold(Y) \) \)$。
],
[
定理 3.3.1 中的正则条件包括 Fisher 信息矩阵$cal(I) \( bold(theta) \)$为正定矩阵。
],
[
在附加正则条件下，Fisher 信息矩阵满足如下恒等式
#dmath($ cal(I) \( bold(theta) \) = bb(E)_(bold(theta)) [\( nabla_(bold(theta)) log p \( bold(Y) \; bold(theta) \) \) \( nabla_(bold(theta)) log p \( bold(Y) \; bold(theta) \) \)^top] = - bb(E)_(bold(theta)) [nabla_(bold(theta))^2 log p \( bold(Y) \; bold(theta) \)] in bb(R)^(k times k) . $)
因此，Fisher 信息矩阵既可由得分$s \( bold(theta) \, bold(Y) \) = nabla_(bold(theta)) log p \( bold(Y) \; bold(theta) \)$的二次型计算，也可由对数似然$ell_(bold(Y)) \( bold(theta) \) = log p \( bold(Y) \; bold(theta) \)$的 Hessian $nabla_(bold(theta))^2$计算。由于得分的均值为零，Fisher 信息矩阵等于得分 s(θ, Y) 的协方差矩阵。
]
,))

在许多情形下，我们并不在典范参数化 θ 下工作。此时需要考虑变量变换。假设

#dmath($ bold(zeta) in bb(R)^r med mapsto med bold(theta) = bold(theta) \( bold(zeta) \) in bb(R)^k \, $)

使得所有导数 ∂θ#sub[l];(ζ)∕∂ζ#sub[j]; 对 1 ≤ l ≤ k 和 1 ≤ j ≤ r 均存在。雅可比矩阵由下式给出

#dmath($ J \( bold(zeta) \) = (frac(partial, partial zeta_j) theta_l \( bold(zeta) \))_(1 lt.eq l lt.eq k \, 1 lt.eq j lt.eq r) med in bb(R)^(k times r) . $)

关于 ζ 的 Fisher 信息矩阵由下式给出

#dmath($ cal(I)^(*) \( bold(zeta) \) = (bb(E)_(bold(theta) \( bold(zeta) \)) [frac(partial, partial zeta_l) log p \( bold(Y) \; bold(theta) \( bold(zeta) \) \) frac(partial, partial zeta_j) log p \( bold(Y) \; bold(theta) \( bold(zeta) \) \)])_(1 lt.eq l \, j lt.eq r) med in med bb(R)^(r times r) \, $)

并且有恒等式

#eqn("3.16", $ cal(I)^(*) \( bold(zeta) \) = J \( bold(zeta) \)^top cal(I) \( bold(theta) \( bold(zeta) \) \) J \( bold(zeta) \) . $)

该公式相当常用，例如在广义线性模型中改变模型的参数化时。

=== 3.3.2　指数族情形下的信息界

本节旨在总结指数族（EF）和指数离散族（EDF）的 Cramér–Rao 信息界结果，因为这些族在统计建模与精算建模中具有特殊作用。

==== 指数族情形下的 Cramér–Rao 信息界

我们从指数族情形开始。假设有独立同分布观测 Y#sub[1];，…，Y#sub[n];，其关于$bb(R)$上 σ-有限测度 ν 的密度由指数族给出，见 (2.2)，

#dmath($ d F \( y \; bold(theta) \) = f \( y \; bold(theta) \) d nu \( y \) = exp {bold(theta)^top T \( y \) - kappa \( bold(theta) \) + a \( y \)} d nu \( y \) \, $)

其中典范参数为$bold(theta) in bold(Theta) subset.eq bb(R)^k$。我们假设采用最小表示，这意味着累积量函数 κ 在内部严格凸，见假设 2.6。此外，我们假设累积量函数 κ 在定理 2.19 的意义下是陡峭的。考虑联合指数族$cal(P) = { P \( dot.op \; theta \) \; theta in bold(Theta) }$的（聚合）统计量

#eqn("3.17", $ bold(y) mapsto S \( bold(y) \) =^(upright("def.")) (sum_(i = 1)^n T_1 \( y_i \) \, dots.h \, sum_(i = 1)^n T_k \( y_i \))^top in bb(R)^k . $)

我们计算该指数族的得分函数

#dmath($ s \( bold(theta) \, bold(Y) \) = nabla_(bold(theta)) log p \( bold(Y) \; bold(theta) \) = nabla_(bold(theta)) (bold(theta)^top sum_(i = 1)^n T \( Y_i \) - n kappa \( bold(theta) \)) = S \( bold(Y) \) - n nabla_(bold(theta)) kappa \( bold(theta) \) . $)

推论 2.5 的一个直接结果是，得分函数的期望值对任意值均为零。于是这可写为

#eqn("3.18", $ mu = bb(E)_theta [T \( Y_1 \)] = bb(E)_theta [S \( bold(Y) \) \/ n] = nabla_(bold(theta)) kappa \( bold(theta) \) med in med bb(R)^k . $)

因此，统计量 S(Y)∕n 是均值 μ = ∇#sub[θ]; κ(θ) 的无偏决策规则，我们可以研究其 Cramér–Rao 信息界。Fisher 信息矩阵由正定矩阵给出

#dmath($ cal(I) \( bold(theta) \) = cal(I)_n \( bold(theta) \) = bb(E)_(bold(theta)) [s \( bold(theta) \, bold(Y) \) s \( bold(theta) \, bold(Y) \)^top] = - bb(E)_(bold(theta)) [nabla_(bold(theta))^2 log p \( bold(Y) \; bold(theta) \)] = n nabla_(bold(theta))^2 kappa \( bold(theta) \) in bb(R)^(k times k) . $)

注意，定理 3.3.1 中多维扩展的 Cramér–Rao 信息界适用于向量$mu = nabla_(bold(theta)) kappa \( bold(theta) \) in bb(R)^k$的各个分量。假设我们希望估计其第 j 个分量，令 γ#sub[j];(θ) = μ#sub[j]; = (∇#sub[θ]; κ(θ))#sub[j]; = ∂κ(θ)∕∂θ#sub[j];，其中 1 ≤ j ≤ k。这对应于统计量 S(Y) 的第 j 个分量 S#sub[j];(Y)。对于 γ#sub[j];(θ) = μ#sub[j]; = (∇#sub[θ]; κ(θ))#sub[j];，S#sub[j];(Y)∕n 具有无偏性，且该无偏统计量达到 Cramér–Rao 信息界

#eqn("3.19", $ "Var"_(bold(theta)) \( S_j \( bold(Y) \) \/ n \) = 1 / n (nabla_(bold(theta))^2 kappa \( bold(theta) \))_(j \, j) = \( nabla_(bold(theta)) gamma_j \( bold(theta) \) \)^top cal(I) \( bold(theta) \)^(- 1) \( nabla_(bold(theta)) gamma_j \( bold(theta) \) \) . $)

回忆，$cal(I) \( bold(theta) \)^(- 1)$按 n#super[−1]; 缩放，见 (3.15)。这为我们提供了以下推论。

#overview[推论 3.18 \[\] 假设 Y#sub[1];，…，Y#sub[n]; 独立同分布且服从指数族（在最小表示下）。统计量 S(Y)∕n 的各分量是 γ#sub[j];(θ) = ∂κ(θ)∕∂θ#sub[j]; 的 UMVU，其中 1 ≤ j ≤ k，并且，有]

#dmath($ upright(V a r)_(bold(theta)) (1 / n S_j \( bold(Y) \)) = 1 / n med frac(partial^2, partial theta_j^2) kappa \( bold(theta) \) . $)

#overview[当 1 ≤ j, l ≤ k 时，相应的协方差项由下式给出]

#dmath($ upright(C o v)_(bold(theta)) (1 / n S_j \( bold(Y) \) \, 1 / n S_l \( bold(Y) \)) = 1 / n med frac(partial^2, partial theta_j partial theta_l) kappa \( bold(theta) \) . $)

推论3.3.2中所述的UMVU性质一般与MLE无关，但在EF内存在以下联系。我们有（在存在的前提下）

#eqn("3.20", $ hat(bold(theta))^(upright("MLE")) = arg max_(tilde(bold(theta)) in Theta) p \( bold(Y) \; tilde(bold(theta)) \) = arg max_(tilde(bold(theta)) in Theta) (tilde(bold(theta))^top S \( bold(Y) \) - n kappa \( tilde(bold(theta)) \)) = h (1 / n S \( bold(Y) \)) \, $)

其中 h = (∇#sub[θ]; κ)#super[−1]; 是该 EF 的典范连接，见定义2.8；并且这里需要确保（3.20）的解存在；例如，（3.20）的解可能位于 Θ 的边界上，这可能会引发问题，见例3.5。#footnote[另一个不存在 MLE 问题 (3.20) 的适当解的例子，例如可在二维高斯指数族(EF)中得到，前提是我们仅有一个观测 Y#sub[1];。直观上这很清楚，因为我们无法从一个观测$T \( Y_1 \) = \( Y_1 \, Y_1^2 \)$估计两个参数。]由于累积量函数 κ 是严格凸的（在最小表示中），我们得到均值参数$mu = bb(E)_theta [T \( Y_1 \)]$的 MLE

#dmath($ hat(mu)^(upright("MLE")) = arg max_(tilde(mu) in cal(M)) (h \( tilde(mu) \)^top S \( bold(Y) \) - n kappa \( h \( tilde(mu) \) \)) = 1 / n S \( bold(Y) \) \, $)

对偶参数空间$cal(M) = nabla_(bold(theta)) kappa \( bold(Theta) \) subset.eq bb(R)^k$已在注2.9中引入。如果 S(Y)∕n 包含于$cal(M)$，则该 MLE 是恰当解；否则，由于我们已假设累积量函数 κ 是陡峭的，MLE 存在于闭包$overline(cal(M))$中，见定理2.19，并且它对 μ 是 UMVU，见推论3.3.2。

#overview[推论3.19［平衡性质］假设 Y#sub[1];，…，Y#sub[n]; 独立同分布，并且几乎必然服从一个 EF，且$T \( Y_i \) in overline(cal(M))$。MLE $hat(mu)^(upright(M L E)) in overline(cal(M))$对 μ 是 UMVU，并且在组合层面满足平衡性质，即，]

#dmath($ sum_(i = 1)^n bb(E)_(hat(mu)^(upright(M L E))) [T \( Y_i \)] = n hat(mu)^(upright(M L E)) = S \( bold(Y) \) . $)

注3.20。

#bullist((
[
平衡性质在保险定价中是一项非常重要的性质，因为它意味着组合的定价处于正确水平：我们有无偏性
#eqn("3.21", $ bb(E)_(bold(theta)) [sum_(i = 1)^n bb(E)_(hat(mu)^(upright(M L E))) [T \( Y_i \)]] = bb(E)_(bold(theta)) [S \( bold(Y) \)] = n mu . $)
],
[
我们强调，平衡性质远比无偏性（3.21）强；请注意，即使 Y 服从完全不同的模型，即即使所选的 EF $cal(P)$被完全误设，平衡性质仍可保证无偏性。
],
[
一般而言，MLE $hat(bold(theta))^(upright(M L E))$对 θ 不是无偏的。例如，如果典范连接 h = (∇#sub[θ]; κ)#super[−1]; 是严格凹的，则由 Jensen 不等式，在 Θ 的边界处存在的前提下，
#eqn("3.22", $ bb(E)_(bold(theta)) [hat(bold(theta))^(upright(M L E))] = bb(E)_(bold(theta)) [h (1 / n S \( bold(Y)_n \))] med < med h (bb(E)_(bold(theta)) [1 / n S \( bold(Y)_n \)]) = h (mu) = bold(bold(theta)) . $)
],
[
统计量 S(Y) 是 Y 的充分统计量，这由因子分解准则可得；见 Lehmann \[244\] 的定理1.5.2。
]
,))

==== EDF 情形下的 Cramér–Rao 信息界

单参数线性 EDF 情形与上述向量值参数 EF 情形非常相似。我们简要总结 EDF 情形的主要结果。

回顾例3.5：假设 Y#sub[1];，…，Y#sub[n]; 相互独立，其关于$bb(R)$上某个 σ-有限测度的密度（不集中于单个点）由下式给出，见（2.14），

#eqn("3.23", $ Y_i med tilde.op med f \( y_i \; theta \, v_i \/ phi \) = exp {frac(y_i theta - kappa \( theta \), phi \/ v_i) + a \( y_i \; v_i \/ phi \)} \, $)

对于 1 ≤ i ≤ n。注意，这些随机变量不是 i.i.d.，因为它们的风险暴露 v#sub[i]; \> 0 可能不同。μ = κ′(θ) 的 MLE 通过下式求得，参见 (3.5)，

#eqn("3.24", $ hat(mu)^(upright("MLE")) = arg max_(tilde(mu) in cal(M)) sum_(i = 1)^n frac(Y_i h \( tilde(mu) \) - kappa \( h \( tilde(mu) \) \), phi \/ v_i) = frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i) \, $)

我们假设 κ 是陡峭的，以确保$hat(mu)^(upright(M L E)) in overline(cal(M))$。推论 2.15 的卷积公式表明，MLE $hat(mu)^(upright(M L E)) = Y_(+)$属于同一 EDF，具有相同的典范参数 θ 和相同的离散参数 φ，仅权重变为$v_(+) = sum_(i = 1)^n v_i$。

#overview[推论 3.21 \[平衡性质\] 假设 Y#sub[1];, …, Y#sub[n]; 相互独立，服从 EDF 分布 (3.23)，对于 ... 和$Y_i in overline(cal(M))$，a.s.。MLE $hat(mu)^(upright(M L E)) in overline(cal(M))$是 μ = κ#super[′];(θ) 的 UMVU，并且在组合层面上满足平衡性质，即，]

#dmath($ sum_(i = 1)^n bb(E)_(hat(mu)^(upright(M L E))) [v_i Y_i] = sum_(i = 1)^n v_i hat(mu)^(upright(M L E)) = sum_(i = 1)^n v_i Y_i . $)

此 EDF 中的得分由下式给出

#dmath($ s \( theta \, bold(Y) \) = frac(partial, partial theta) log p \( bold(Y) \; theta \) = frac(partial, partial theta) sum_(i = 1)^n v_i / phi (theta Y_i - kappa \( theta \)) = sum_(i = 1)^n v_i / phi (Y_i - kappa' \( theta \)) . $)

当然，我们有$bb(E)_theta \[ s \( theta \, bold(Y) \) \] = 0$，并且我们得到 Fisher 信息，对于

#eqn("3.25", $ cal(I) \( theta \) = - bb(E)_theta [frac(partial^2, partial theta^2) log p \( bold(Y) \; theta \)] = sum_(i = 1)^n v_i / phi kappa^('') \( theta \) med > med 0 . $)

推论 2.15 给出了 MLE 的方差

#dmath($ upright(V a r)_theta (hat(mu)^(upright(M L E))) = frac(phi, sum_(i = 1)^n v_i) kappa^('') \( theta \) = frac(\( kappa^('') \( theta \) \)^2, cal(I) \( theta \)) = frac(\( partial mu \( theta \) \/ partial theta \)^2, cal(I) \( theta \)) . $)

这验证了$hat(mu)^(upright(M L E))$达到 Cramér–Rao 信息界，并且是均值 μ = κ#super[′];(θ) 的 UMVU。

例 3.22（泊松情形）。在此例中，我们考虑独立的泊松随机变量 N#sub[i]; ∼ Poi(v#sub[i]; λ)。在第 2.2.2 节中我们已经看到，Y#sub[i]; = N#sub[i];∕v#sub[i]; 可以在单参数线性 EDF 框架内建模，使用指数函数 κ(θ) = e#super[θ]; 作为累积量函数，并设定 ω#sub[i]; = v#sub[i]; 和 φ = 1。因此，单个观测 Y#sub[i]; 的概率权重由下式给出，参见 (2.15)，

#dmath($ f \( y_i \; theta \, v_i \) = exp {v_i (theta y_i - e^theta) + a \( y_i \; v_i \)} \, $)

其典范参数为$theta = log \( lambda \) in bold(Theta) = bb(R)$。均值参数化下的 MLE 由下式给出，参见 (3.24)，

#dmath($ hat(lambda)^(upright(M L E)) = frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i) = frac(sum_(i = 1)^n N_i, sum_(i = 1)^n v_i) med in med overline(cal(M)) = \[ 0 \, oo \) . $)

该估计量是 λ 的无偏估计。由于具有独立的泊松随机变量，我们可以计算该估计量的方差如下

#dmath($ upright(V a r) (hat(lambda)^(upright(M L E))) = frac(lambda, sum_(i = 1)^n v_i) . $)

此外，由推论 3.3.2 可知，该估计量是 λ 的 UMVU，这一点很容易看出，并且使用具有离散参数 φ = 1 的 Fisher 信息 (3.25)

#dmath($ cal(I) \( theta \) = - bb(E)_theta [frac(partial^2, partial theta^2) log p \( bold(Y) \; theta \)] = sum_(i = 1)^n v_i kappa^('') \( theta \) = lambda sum_(i = 1)^n v_i . $)

$square.filled.medium$

人们可以研究决策规则（及相应估计量）的许多其他性质，例如可容许性或一致最小风险同变性（UMRE），并且还可以研究其他分布函数族，如群族。我们不这样做，因为我们的目的不需要这些。

== 3.4　估计量的渐近行为

上述所有结果均基于有限样本；我们为 Y#sub[n]; 添加下标 n，以表示有限样本量$n in bb(N)$。本节旨在分析样本量 n 趋于无穷时决策规则的性质。

=== 3.4.1　相合性

假设我们有一个无限观测序列 Y#sub[i];，i ≥ 1，由此可以构造无限决策规则序列 A#sub[n]; = A#sub[n];(Y#sub[n];)，n ≥ 1，其中 A#sub[n]; 始终考虑前 n 个观测，且 θ ∈ Θ 不依赖于 n。为便于理解，可以设想 Y#sub[i]; 为 i.i.d. 随机变量。

#envblock([定义 3.23], [
\[相合性\] 序列$A_n = A_n \( bold(Y)_n \) in bb(R)^r$，n ≥ 1，对$gamma : bold(Theta) arrow.r bb(R)^r$是相合的，如果对所有 θ ∈ Θ 及所有 ε \> 0，有

#dmath($ lim_(n arrow.r oo) bb(P)_theta [∥A_n \( bold(Y)_n \) - gamma \( theta \)∥ zws_2 > epsilon] = 0 . $)
])

定义 3.4.1 表明，当 n →∞ 时，A#sub[n];(Y#sub[n];) 依概率收敛到 γ(θ)。若（甚至）具有 a.s. 收敛，则称 A#sub[n];，n ≥ 1，对$gamma : bold(Theta) arrow.r bb(R)^r$是强相合的。相合性是决策规则应满足的最低性质。通常，在应用中这还不够，我们关心（快速）收敛速率，即我们希望了解当 n →∞ 时 A#sub[n];(Y#sub[n];) 与 γ(θ) 之间的误差率。

例 3.24（EF 中 MLE 的相合性）。我们重新审视推论 3.3.2，考虑属于一个 EF 的 i.i.d. 随机变量序列 Y#sub[i];，i ≥ 1，并假设在最小表示下工作，且具有陡峭的累积量函数 κ。μ 的 MLE 由统计量给出

#dmath($ hat(mu)_n^(upright("MLE")) = 1 / n S \( bold(Y)_n \) = 1 / n sum_(i = 1)^n \( T_1 \( Y_i \) \, dots.h \, T_k \( Y_i \) \)^top in overline(cal(M)) . $)

我们为 MLE 添加下标 n 以表示样本量。Y#sub[i];，i ≥ 1，的 i.i.d. 性质意味着我们可以应用强大数定律，该定律表明对所有 θ ∈ Θ，有$lim_(n arrow.r oo) hat(mu)_n^(upright(M L E)) = bb(E)_(bold(theta)) [T \( Y_1 \)] = nabla_(bold(theta)) kappa \( bold(theta) \) = mu$，a.s.。这意味着 MLEs 序列$hat(mu)_n^(upright(M L E))$，n ≥ 1，对 μ 是强相合的。

我们已经看到，这些 MLEs 对 μ 也是 UMVU，但如果将它们变换到典范尺度$hat(bold(theta))_n^(upright(M L E))$，则它们对 θ 一般是有偏的，见 (3.22)。然而，由于累积量函数 κ 是严格凸的（在最小表示下），我们得到$lim_(n arrow.r oo) hat(bold(theta))_n^(upright(M L E)) = bold(theta)$，a.s.，这也在典范尺度上提供了强相合性。$square.filled.medium$

#envblock([命题 3.25], [
\[\] 假设实值随机变量 Y#sub[i];，i ≥ 1，是 i.i.d. 且服从 F(⋅;θ) 分布，其中 θ ∈ Θ 固定。由此得到的经验分布$hat(F)_n$，n ≥ 1，由 (3.9) 给出。假设 Q 是关于 γ(θ) 的 Fisher 相合泛函，即对所有 θ ∈ Θ，有 Q(F(⋅;θ)) = γ(θ)。此外，假设对所有 θ ∈ Θ，Q 关于上确界范数在 F(⋅;θ) 处连续。泛函$Q \( hat(F)_n \)$，n ≥ 1，对 γ(θ) 是相合的。
])

证明概要。Glivenko–Cantelli 定理\[64, 159\] 表明，当 n →∞ 时，经验分布$hat(F)_n$几乎必然一致收敛到 F(⋅;θ)。利用所作假设，可以交换相应的极限，从而给出相合性。□

鉴于命题 3.4.1，我们讨论 θ ∈ Θ 的 MLE 情形。在例 3.10 中我们已经看到，θ ∈ Θ 的 MLE 由概率分布集合$frak(P)$上关于 θ 的 Fisher 相合泛函 Q 得到，其中该集合由下式给出

#dmath($ Q \( F \) = arg max_(tilde(theta)) integral log f \( y \; tilde(theta) \) d F \( y \) = arg min_(tilde(theta)) D_(K L) \( f parallel f \( dot.op \; tilde(theta) \) \) \, $)

在第二步中，我们假设 F 关于$bb(R)$上的 σ-有限测度 ν 具有密度 f。

假设我们拥有 i.i.d. 数据 Y#sub[i]; ∼ f(⋅;θ)，i ≥ 1。因此，真实的数据生成分布由参数 θ ∈ Θ 描述。MLE 需要研究对数似然函数（我们按样本量 n 进行缩放）

#dmath($ tilde(theta) med mapsto med 1 / n ell_(bold(Y)_n) \( tilde(theta) \) = 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \) . $)

大数定律几乎必然给出：

#eqn("3.26", $ lim_(n arrow.r oo) 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \) = bb(E)_theta [log f \( Y \; tilde(theta) \)] . $)

因此，若能交换$arg max$运算与 n →∞ 时的极限，则几乎必然得到：

#eqn("3.27", $ lim_(n arrow.r oo) hat(theta)_n^(upright("MLE")) & = lim_(n arrow.r oo) (arg max_(tilde(theta)) 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \))\
 & =^(?) arg max_(tilde(theta)) (lim_(n arrow.r oo) 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \))\
 & = arg max_(tilde(theta)) bb(E)_(bold(theta)) \[ log f \( Y \; tilde(theta) \) \] = Q \( F \( dot.op \; theta \) \) = theta . $)

也就是说，若能交换$arg max$运算与 n →∞ 时的极限，则得到 θ 的 MLE 的相合性。这要求对所考虑分布族$cal(F) = { F \( dot.op \; theta \) \; theta in bold(Theta) }$施加正则性条件。有限参数空间 Θ = {θ#sub[1];, …, θ#sub[J];} 的情形很简单，这是 Wald \[374\] 相合性证明的简化版本，

#dmath($ bb(P)_(theta_j) [theta_j in.not arg max_(theta_k) 1 / n sum_(i = 1)^n log f \( Y_i \; theta_k \)] lt.eq sum_(k eq.not j) bb(P)_(theta_j) [1 / n sum_(i = 1)^n log f \( Y_i \; theta_k \) > 1 / n sum_(i = 1)^n log f \( Y_i \; theta_j \)] . $)

当 n →∞ 时，右端对所有 θ#sub[k]; ≠ θ#sub[j]; 收敛到 0，从而给出相合性。对于更一般参数空间上的正则性条件，我们参考 Van der Vaart \[363\] 第 5.2 节。基本上，需要使 (3.26) 右端所给极限函数的$arg max$与该函数的其他大值充分分离，参见 Van der Vaart \[363\] 定理 5.7。

注 3.26。

#bullist((
[
由 (3.27) 中$arg max$运算得到的估计量也称为 M-估计量，而$\( y \, a \) mapsto log \( f \( y \; a \) \)$充当评分函数（类似于损失函数）。(3.27) 的最后一行表明，该评分函数对泛函$Q : cal(F) arrow.r bold(Theta)$是严格相合的，并且该泛函 Q 的 Fisher 相合性蕴含
#dmath($ bb(E)_theta [log f \( Y \; tilde(theta) \)] lt.eq bb(E)_theta [log f \( Y \; Q \( F \( dot.op \; theta \) \) \)] = bb(E)_theta [log f \( Y \; theta \)] \, $)
对所有$tilde(theta) in bold(Theta)$。损失函数与评分函数的严格相合性将在下文第 4.1.3 节正式定义，而我们刚刚看到，这对于定义 3.4.1 意义下的 M-估计量的相合性起着重要作用。
],
[
相合性 (3.27) 假设数据生成模型 Y ∼ F 属于指定分布族$cal(F) = { F \( dot.op \; theta \) \; theta in bold(Theta) }$。模型不确定性可能意味着数据生成模型不属于$cal(F)$。在这种情况下，并且若能交换 (3.27) 中的$arg max$运算与关于 n 的极限，则 MLE 将提供$cal(F)$中在 KL 散度意义下最接近真实模型 F 的模型。我们将在下文第 11.1.4 节回到这一点。
]
,))

=== 3.4.2　渐近正态性

如上所述，通常我们希望得到比相合性更强的结果。我们给出一个基于指数族(EF)的引例。

例3.27（EF中MLE的渐近正态性）。我们采用与例3.24相同的EF。该例已给出最大似然估计序列$hat(mu)_n^(upright(M L E))$（n ≥ 1）对μ的相合性。注意，独立同分布性质连同有限方差性质立即蕴含如下依分布收敛

#dmath($ sqrt(n) (hat(mu)_n^(upright("MLE")) - mu) arrow.r.double cal(N) (0 \, nabla_(bold(theta))^2 kappa \( bold(theta) \)) =^(upright("d")) cal(N) \( 0 \, cal(I)_1 \( bold(theta) \) \) #h(2em) upright("当 ") n arrow.r oo \, $)

其中对于$mu in cal(M)$，θ = θ(μ) = (∇#sub[θ]; κ)#super[−1];(μ) ∈ Θ，且$cal(N)$表示高斯分布。这是中心极限定理(CLT)的多变量版本，并告诉我们收敛速率是。该渐近结果是在参数化θ下用Fisher信息矩阵表述的。我们将其变换到对偶均值参数化，并把对偶均值参数化下的Fisher信息矩阵称为$cal(I)_1^(*) \( mu \)$。这涉及变量变换μ↦θ = θ(μ) = (∇#sub[θ]; κ)#super[−1];(μ)。该变量变换的雅可比矩阵由$J \( mu \) = cal(I)_1 \( bold(theta) \( mu \) \)^(- 1)$给出，因此Fisher信息矩阵的变换给出（另见(3.16)），

#dmath($ mu mapsto cal(I)_1^(*) \( mu \) = J \( mu \)^top cal(I)_1 \( bold(theta) \( mu \) \) J \( mu \) = cal(I)_1 \( bold(theta) \( mu \) \)^(- 1) . $)

这使我们能够关于与μ对应的Fisher信息矩阵来表达上述CLT，并得到

#eqn("3.28", $ sqrt(n) (hat(mu)_n^(upright("MLE")) - mu) arrow.r.double cal(N) (0 \, cal(I)_1^(*) \( mu \)^(- 1)) #h(2em) upright("当 ") n arrow.r oo . $)

我们得出结论：适当归一化的最大似然估计$hat(mu)_n^(upright(M L E))$依分布收敛于以Fisher信息矩阵$cal(I)_1^(*) \( mu \)$的逆为协方差矩阵的中心化高斯分布，且收敛速率为。

假设有效域Θ是开集，且θ = θ(μ) ∈ Θ。这使我们能够将渐近正态性(3.28)变换到典范尺度。再次考虑变量变换μ↦θ = θ(μ) = (∇#sub[θ]; κ)#super[−1];(μ)，其雅可比矩阵为$J \( mu \) = cal(I)_1 \( bold(theta) \( mu \) \)^(- 1) = cal(I)_1^(*) \( mu \)$。Lehmann \[244\]第5.2节中的定理1.9告诉我们CLT在此类变量变换下如何变换，即

#eqn("3.29", $ sqrt(n) (hat(bold(theta))_n^(upright("MLE")) - bold(theta)) & = sqrt(n) (\( nabla_(bold(theta)) kappa \)^(- 1) \( hat(mu)_n^(upright("MLE")) \) - \( nabla_(bold(theta)) kappa \)^(- 1) \( mu \))\
 & arrow.r.double cal(N) (0 \, J \( mu \) cal(I)_1^(*) \( mu \)^(- 1) J \( mu \)) =^(upright("d")) cal(N) (0 \, cal(I)_1 \( bold(theta) \)^(- 1)) #h(2em) upright("当 ") n arrow.r oo . $)

我们在两个渐近结果(3.28)和(3.29)中具有完全相同的结构形式。主要区别在于，$hat(mu)_n^(upright(M L E))$对μ是无偏的，而一般而言，$hat(bold(theta))_n^(upright(M L E))$对θ不是无偏的，但我们得到相同的渐近行为。$square.filled.medium$

存在许多与(3.28)和(3.29)类似的不同版本的渐近正态性结果，而主要困难通常在于验证所作假设。例如，可以基于Fisher相合泛函Q来证明渐近正态性。所作假设除其他内容外，还包括Q需要关于P(⋅;θ)是Fréchet可微的，但遗憾的是这相当难以验证。我们在此列出一组更易检验的假设，然后给出Lehmann \[244\]中所述的一个渐近正态性结果版本。一维情形$bold(Theta) subset.eq bb(R)$下的这组假设如下：

#numlist((
[
(i)
$bold(Theta) subset.eq bb(R)$是开区间（可能是无限的）。
],
[
(ii)
实值随机变量Y#sub[i]; ∼ F(⋅;θ)，i ≥ 1，具有共同支撑$frak(T) = { y in bb(R) \; med f \( y \; theta \) > 0 }$，且该支撑与θ ∈ Θ无关。
],
[
(iii)
对于每个$y in frak(T)$，密度 f(y;θ) 关于 θ 三次连续可微。
],
[
(iv)
积分$integral f \( y \; theta \) d nu \( y \)$可在积分号下二次求导。
],
[
(v)
Fisher 信息满足$cal(I)_1 \( theta \) = bb(E)_theta \[ \( partial log f \( Y_1 \; theta \) \/ partial theta \)^2 \] in \( 0 \, oo \)$。
],
[
(vi)
对于每个 θ#sub[0]; ∈ Θ，存在正常数 c 和函数 M(y)（二者均可依赖于 θ#sub[0];），使得$bb(E)_(theta_0) \[ M \( Y_1 \) \] < oo$且
#dmath($ lr(|frac(partial^3, partial theta^3) log f \( y \; theta \)|) lt.eq M \( y \) #h(2em) upright("对所有 ") y in frak(T) med upright("且") med theta in \( theta_0 - c \, theta_0 + c \) . $)
]
,))

#overview[定理 3.28［Lehmann \[244\] 第 6.2 节定理 2.3］假设 Y#sub[i];，i ≥ 1，为 i.i.d. 且服从 F(⋅;θ)，满足上述 (i)–(vi)。假设$hat(theta)_n = hat(theta)_n \( bold(Y)_n \)$，n ≥ 1，是一列求解得分方程的根，]

#dmath($ frac(partial, partial tilde(theta)) sum_(i = 1)^n log f \( Y_i \; tilde(theta) \) = frac(partial, partial tilde(theta)) ell_(bold(Y)_n) \( tilde(theta) \) = 0 \, $)

#overview[且该序列对 θ 相合，即该根序列$hat(theta)_n \( bold(Y)_n \)$依概率收敛到真实参数 θ。则我们有渐近正态性]

#eqn("3.30", $ sqrt(n) (hat(theta)_n - theta) arrow.r.double cal(N) (0 \, cal(I)_1 \( theta \)^(- 1)) #h(2em) upright("当 ") n arrow.r oo . $)

证明概要。固定 θ ∈ Θ，并考虑得分$ell'_(bold(Y)_n) \( dot.op \)$关于 θ 在$hat(theta)_n$处的泰勒展开。其表达式为

#dmath($ ell'_(bold(Y)_n) \( hat(theta)_n \) = ell'_(bold(Y)_n) \( theta \) + ell_(bold(Y)_n)^('') \( theta \) (hat(theta)_n - theta) + 1 / 2 ell_(bold(Y)_n)^(''') \( theta_n \) (hat(theta)_n - theta)^2 \, $)

其中$theta_n in \[ theta \, hat(theta)_n \]$。由于$hat(theta)_n$是得分方程的一个根，左端等于零。这使我们能够将上述泰勒展开重新整理如下

#dmath($ sqrt(n) \( hat(theta)_n - theta \) = frac(1 / sqrt(n) ell'_(bold(Y)_n) \( theta \), - 1 / n ell''_(bold(Y)_n) \( theta \) - frac(1, 2 n) ell'''_(bold(Y)_n) \( theta_n \) \( hat(theta)_n - theta \)) . $)

右端的分子依分布收敛到$cal(N) \( 0 \, cal(I)_1 \( theta \) \)$，见\[244\] 第 6.2 节 (18)；分母中的第一项依概率收敛到$cal(I)_1 \( theta \)$，见\[244\] 第 6.2 节 (19)；分母的第二项中我们有$frac(1, 2 n) ell_(bold(Y)_n)^(''') \( theta_n \)$，它依概率有界，见\[244\] 第 6.2 节 (20)。结论随即由 Slutsky 定理得出。□

注 3.29。

#bullist((
[
满足定理 3.4.2 的序列$\( hat(theta)_n \)_(n gt.eq 1)$称为 θ 的有效似然估计量（ELE）。通常，MLEs 序列$hat(theta)_n^(upright(M L E))$给出这样的 ELE 序列，但也存在并非如此的反例，见 Lehmann \[244\] 第 6.2 节中的例 3.1。在该例中，$hat(theta)_n^(upright(M L E))$对所有 n ≥ 1 都存在，但无论真实参数 θ 的取值如何，它都依概率收敛到 ∞。
],
[
满足(3.30)的任意估计量序列称为渐近有效的，因为与定理 3.3.1 的 Cramér–Rao 信息界类似，它达到$cal(I)_1 \( theta \)^(- 1)$（在某些假设下，除 Lebesgue 测度为零的集合外，这是一个下方方差界，见 Lehmann \[244\] 第 6.1 节定理 1.1）。然而，这里有两个重要区别：(1) Cramér–Rao 信息界陈述需要决策规则具有无偏性，而(3.30)只要求相合性（既不要求无偏性，也不要求偏差渐近消失）；(2) Cramér–Rao 陈述中的下界是有效方差（有限样本下），而(3.30)中的量仅为渐近方差。此外，任何与渐近有效序列在概率上差异更小的其他序列，也同样渐近有效。
],
[
若考虑可微函数 θ↦γ(θ)，则定理 3.4.2 蕴含
#eqn("3.31", $ sqrt(n) (gamma \( hat(theta)_n \) - gamma \( theta \)) arrow.r.double cal(N) (0 \, frac(\( gamma' \( theta \) \)^2, cal(I)_1 \( theta \))) #h(2em) upright("当 ") n arrow.r oo . $)
这由渐近正态性、相合性以及围绕 θ 的 Taylor 展开得到。
],
[
我们从 MLE 问题出发
#eqn("3.32", $ hat(theta)_n^(upright("MLE")) = arg max_(tilde(theta)) 1 / n sum_(i = 1)^n log f \( Y_i \; tilde(theta) \) . $)
在统计理论中，通过最大化操作得到的参数估计量称为 M-估计量（用于最大化或最小化），另见注 3.26。若对数似然关于$tilde(theta)$可微，则可将上述问题转化为关于$tilde(theta)$的求根问题。
#eqn("3.33", $ 1 / n sum_(i = 1)^n frac(partial, partial tilde(theta)) log f \( Y_i \; tilde(theta) \) = 0 . $)
若参数估计量通过求根问题得到，则称为 Z-估计量（用于令其等于零）。Z-估计量(3.33)不要求原函数取得最大值，而只要求临界点；这正是我们在定理 3.4.2 中所探讨的内容。更一般地，对于充分良好的函数 ψ(⋅;θ)，θ 的 Z-估计量$hat(theta)_n^(upright(Z))$可通过求解关于$tilde(theta)$的如下方程得到
#eqn("3.34", $ 1 / n sum_(i = 1)^n psi \( Y_i \; tilde(theta) \) = 0 \, $)
对于独立同分布数据 Y#sub[i]; ∼ F(⋅;θ)。假设$psi \( Y_i \; tilde(theta) \)$的一阶矩存在。大数定律几乎必然地给出，另见(3.26)，
#eqn("3.35", $ lim_(n arrow.r oo) 1 / n sum_(i = 1)^n psi \( Y_i \; tilde(theta) \) = bb(E)_theta [psi \( Y \; tilde(theta) \)] . $)
Z-估计量$hat(theta)_n^(upright(Z))$（n ≥ 1）对 θ 的相合性，与(3.35)右端在$tilde(theta) = theta$处为零有关。在附加正则性条件（以及相合性）下，则成立渐近正态性
#eqn("3.36", $ sqrt(n) (hat(theta)_n^Z - theta) arrow.r.double cal(N) (0 \, frac(bb(E)_theta [psi \( Y \; theta \)^2], bb(E)_theta [frac(partial, partial theta) psi \( Y \; theta \)]^2)) #h(2em) upright("当 ") n arrow.r oo . $)
严格的陈述参见 Van der Vaart \[363\] 中的定理 5.21 和 5.41。回归情形的修改见下文定理 11.6。
]
,))

例3.30. 我们考虑给定严格凸且陡峭的累积量函数 κ 的单参数线性指数族(EF)，且关于$bb(R)$上的 σ-有限测度 ν。得分方程给出要求

#eqn("3.37", $ 1 / n S \( bold(Y)_n \) =^(!) kappa' \( theta \) = bb(E)_theta \[ Y_1 \] . $)

严格凸性意味着右侧随 θ 严格递增。因此，此处得分方程至多有一个解。我们假设有效域$bold(Theta) subset.eq bb(R)$是开的。容易验证假设 (ii)–(vi) 成立，特别是 (vi) 所述三阶导数应具有一致有界的可积界这一条成立，因为三阶导数与 y 无关且在 θ 上连续。以趋于 1 的概率，(3.37) 有解$hat(theta)_n$，该解唯一、相合，且定理 3.4.2 成立。注意，在例 3.5 中我们提到了可能退化的泊松情形。对于此处使用的渐近正态性结果，我们利用这种退化以趋于 1 的概率渐近消失。$square.filled.medium$

注3.31（多维推广）。对于将定理 3.4.2 推广到多维情形$bold(Theta) subset.eq bb(R)^k$，我们参见 Lehmann \[244\] 的第 6.4 节。多维情形中所作的假设与一维情形中的假设没有本质差别。
