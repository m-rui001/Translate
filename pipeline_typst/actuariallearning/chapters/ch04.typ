#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 4 章　预测建模与预测评估

在上一章中，我们完全聚焦于参数估计 θ ∈ Θ，以及通过利用决策规则 A 分别估计$bold(Y)_n mapsto hat(theta) = A \( bold(Y)_n \)$或$bold(Y)_n mapsto hat(gamma) \( theta \) = A \( bold(Y)_n \)$来估计函数 θ↦γ(θ)。该章中的推导通过损失函数分析了决策规则的质量，例如将行动$hat(theta) = A \( bold(Y)_n \)$与真实参数 θ 进行比较。Cramér–Rao 信息界以平方损失函数的形式考虑了这一点。在精算建模中，参数估计只是问题的一部分，第二部分是预测新的随机变量 Y。这些新的随机变量应被视为未来的索赔，我们试图利用基于过去信息开发的决策规则来预测（并定价）它们。在这种情况下，我们希望研究决策规则 A(Y#sub[n];) 如何泛化到新数据 Y，此时我们更确切地将该决策规则称为 Y 的预测器。合适决策规则泛化到新的（未见）数据的能力在第4.1节中分析。此类分析通常依赖于（数值）技术，例如第4.2节考察的交叉验证，或下文第4.3节介绍的自助法技术。在本章中，我们用支集为$bb(Y)$的观测值表示过去观测值，并将待预测的（实值）随机变量记为 Y，其支集为$cal(Y) subset bb(R)$。通常有$bb(Y) = cal(Y) times dots.h.c times cal(Y)$。

== 4.1　泛化损失

我们首先考虑最常用的期望泛化损失（GL），即预测均方误差（MSEP）。MSEP 基于平方损失函数，可视为一种度量期望泛化损失的无分布方法。在后续各节中，我们将研究适应分布的泛化损失方法。用 MSEP 度量期望泛化损失被视为常识，本节不给出具体参考文献。适应分布的版本主要基于 Gneiting–Raftery \[163\] 和 Gneiting \[162\] 的严格一致评分框架。特别地，我们将在第4.1.2节讨论偏差损失，它们是用于均值估计的严格一致评分函数，因而提供恰当评分规则。

=== 4.1.1　预测均方误差

我们将预测器和决策规则$A : bb(Y) arrow.r bb(A)$所依据的（过去）观测值记为（过去）观测值。我们希望预测的新观测值记为 Y，其支集为$cal(Y) subset bb(R)$。在上一章中，我们使用决策规则 A(Y#sub[n];) 来估计未知量 γ(θ)。在本节中，我们将使用该决策规则直接预测新的（未见）观测值 Y。

#overview[定理4.1（预测均方误差，MSEP）。假设 Y#sub[n]; 与 Y 独立。假设预测器$A : bb(Y) arrow.r bb(A) subset.eq bb(R)$，Y#sub[n];↦A(Y#sub[n];) 具有有限二阶矩，且实值随机变量 Y 也具有有限二阶矩。预测器 A 预测 Y 的 MSEP 由下式给出]

#eqn("4.1", $ bb(E) [(Y - A \( bold(Y)_n \))^2] = (bb(E) [Y] - bb(E) [A \( bold(Y)_n \)])^2 + upright("Var") \( A \( bold(Y)_n \) \) + upright("Var") \( Y \) . $)

定理4.1的证明。我们计算

#dmath($ bb(E) [(A \( bold(Y)_n \) - Y)^2] & = & bb(E) [(A \( bold(Y)_n \) - bb(E) \[ Y \] + bb(E) \[ Y \] - Y)^2]\
 & = & bb(E) [(A \( bold(Y)_n \) - bb(E) \[ Y \])^2] + bb(E) [(bb(E) \[ Y \] - Y)^2]\
 &  & quad + 2 med bb(E) [(A \( bold(Y)_n \) - bb(E) \[ Y \]) (bb(E) \[ Y \] - Y)]\
 & = & bb(E) [(bb(E) [Y] - bb(E) [A \( bold(Y)_n \)] + bb(E) [A \( bold(Y)_n \)] - A \( bold(Y)_n \))^2] + upright("Var") \( Y \)\
 & = & (bb(E) [Y] - bb(E) [A \( bold(Y)_n \)])^2 + upright("Var") \( A \( bold(Y)_n \) \) + upright("Var") \( Y \) \, $)

其中在倒数第二行我们利用了 Y#sub[n]; 与 Y 之间的独立性。证毕。□

注 4.2（期望泛化损失）。

#bullist((
[
量$bb(E) \[ \( Y - A \( bold(Y)_n \) \)^2 \]$是期望泛化损失（GL），因为它衡量决策规则（预测器）A(Y#sub[n];) 对新（未见过的）数据 Y 的泛化效果。作为损失函数，我们使用平方损失函数
#eqn("4.2", $ L : cal(Y) times bb(A) arrow.r bb(R)_(+) \, #h(2em) \( y \, a \) mapsto L \( y \, a \) = \( y - a \)^2 . $)
因此，该期望泛化损失（GL）称为 MSEP。
],
[
MSEP (4.1) 称为期望泛化损失（GL）。若以 Y#sub[n]; 为条件，则称其为 GL。对于平方损失函数，GL（条件 MSEP）由下式给出
#eqn("4.3", $ bb(E) [(Y - A \( bold(Y)_n \))^2\| bold(Y)_n] = (bb(E) [Y] - A \( bold(Y)_n \))^2 + upright("Var") \( Y \) \, $)
其中我们利用了 Y 与 Y#sub[n]; 之间的独立性。
],
[
我们不区分“预测”和“预报”这两个术语。有时文献会对二者作出细微区分：后者涉及时间成分，而前者不涉及。在预测/预报语境中，损失函数 (4.2) 也称为评分规则。在预测/预报语境中，我们也交替使用这两个术语。
],
[
定理 4.1 中的 MSEP 可分解为三项：
#bullist((
[
第一项$(bb(E) [Y] - bb(E) [A \( bold(Y)_n \)])^2$是（平方）偏差。显然，在 MSEP 下，好的决策规则 A(Y#sub[n];) 应对$bb(E) \[ Y \]$无偏。若将其与前一章比较，我们注意到现在偏差是相对于新观测 Y 的均值来度量的。此外，如果 Y#sub[n]; 与 Y 不属于同一参数 θ ∈ Θ（若我们在参数化族中工作），则可能与前一章存在细微差异：（3.3）中的风险函数考虑$cal(R) \( theta \, A \) = bb(E)_theta \[ L \( theta \, A \( bold(Y)_n \) \) \]$，其中损失函数 L 的两个分量都属于同一参数值 θ。对于 MSEP，我们将 L(θ, A(Y#sub[n];)) 中的 θ 替换为新观测 Y，而该新观测可能来自不同的分布（或在贝叶斯情形下来自随机化的 θ）。
],
[
第二项 Var(A(Y#sub[n];)) 称为估计方差或统计误差。
],
[
最后一项 Var(Y) 称为过程方差或不可约风险。它反映了由于我们试图用确定性均值$bb(E) \[ Y \]$预测随机变量 Y 这一事实而产生的纯随机性。
]
,))
],
[
(4.1) 右侧的三项均为非负。Y 的 MSEP 最优预测器是其期望值$bb(E) \[ Y \]$。对于该选择，前两项（平方偏差和估计方差）为零，仅剩不可约风险。由于该 MSEP 最优预测器通常未知，故用基于过去经验 Y#sub[n]; 的决策规则 A(Y#sub[n];) 替代。该决策规则用于预测 Y，但也可视为$bb(E) \[ Y \]$的估计量。好的决策规则 A(Y#sub[n];) 对$bb(E) \[ Y \]$无偏，使 (4.1) 右侧第一项等于零，同时尽量使估计方差较小。通常，这无法同时实现，因此在大多数应用统计问题中，偏差与估计方差之间存在权衡。
],
[
我们强调，在金融应用中，我们通常追求得到$bb(E) \[ Y \]$的无偏估计量，尤其参见第7.4.2节，该节研究平稳组合假设下网络回归模型中的平衡性质。这里，这种平稳性例如可转化为对 Y#sub[1];, …, Y#sub[n];, Y 的（更强的）独立同分布假设。于是，无偏性意味着，若预测器 A(Y#sub[n];) 达到 Cramér–Rao 信息界，则它在 (4.1) 中最优，见定理3.13。
]
,))

定理4.1考察 MSEP，它隐含假设平方损失函数是所关注的目标（评分）函数。平方损失函数可被视为无分布假设的，但它分别由 Y#sub[n]; 和 Y 的高斯模型所启发；这一点将在下文注4.6中说明。若我们对非高斯观测使用平方损失函数，它可能对这些观测中的特定特征赋予过小或过大的权重，因为它们可能不太像高斯分布（例如尾部更重）。因此，我们应始终选择适合所考虑问题的评分函数；例如，若我们建模服从泊松分布的索赔次数，平方损失函数就不合适。我们以 EDF 的例子结束本节。

例4.3（EDF 内的 MSEP）。我们选择一个固定的单参数线性 EDF，它满足假设2.6并具有陡峭的累积量函数 κ，见定理2.19和注2.20。假设我们有属于该 EDF 的独立随机变量 Y#sub[1];, …, Y#sub[n];, Y，其密度为，见例3.5，

#eqn("4.4", $ Y_i med tilde.op med f \( y_i \; theta \, v_i \/ phi \) = exp {frac(y_i theta - kappa \( theta \), phi \/ v_i) + a \( y_i \; v_i \/ phi \)} \, $)

类似地，对于 Y ∼ f(y;θ, v∕φ)。注意所有随机变量共享同一个典范参数。基于上述，$mu in cal(M)$的 MLE 通过求解下式得到，见 (3.4)–(3.5)，

#eqn("4.5", $ hat(mu)^(upright("MLE")) & = hat(mu)^(upright("MLE")) \( bold(Y)_n \) = arg max_(tilde(mu) in cal(M)) ell_(bold(Y)_n) \( tilde(mu) \)\
 & = arg max_(tilde(mu) in cal(M)) sum_(i = 1)^n frac(Y_i h \( tilde(mu) \) - kappa \( h \( tilde(mu) \) \), phi \/ v_i) \, $)

其中典范连接为 h = (κ′)#super[−1];。由于累积量函数 κ 严格凸且假设为陡峭的，因此存在唯一解$hat(mu)^(upright("MLE")) in overline(cal(M))$。若$hat(mu)^(upright("MLE")) in cal(M)$，我们得到提供$hat(theta)^(upright("MLE")) = h \( hat(mu)^(upright("MLE")) \) in bold(Theta)$的恰当解；否则$hat(mu)^(upright("MLE"))$给出退化模型。这一决策规则$bold(Y)_n mapsto hat(mu)^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$现在用于预测（独立的）新随机变量 Y，并分别估计未知参数 θ 和 μ。也就是说，我们对 Y 使用以下预测器

#dmath($ bold(Y)_n med mapsto med hat(Y) = hat(bb(E))_theta \[ Y \] = bb(E)_(hat(theta)^(upright("MLE"))) \[ Y \] = hat(mu)^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \) . $)

注意，这一预测器$hat(Y)$用于预测未观测的（新）随机变量 Y，并且它本身作为（独立的）过去观测 Y#sub[n]; 的函数，也是一个随机变量。我们计算该模型中的 MSEP。利用定理4.1，我们得到

#eqn("4.6", $ bb(E)_theta [(Y - hat(mu)^(upright("MLE")))^2] & = & (bb(E)_theta [Y] - bb(E)_theta [hat(mu)^(upright("MLE"))])^2 + upright("Var")_theta (hat(mu)^(upright("MLE"))) + upright("Var")_theta \( Y \)\
 & = & (kappa' \( theta \) - kappa' \( theta \))^2 + frac(phi kappa'' \( theta \), sum_(i = 1)^n v_i) + frac(phi kappa'' \( theta \), v) \
 & = & frac(\( kappa'' \( theta \) \)^2, cal(I) \( theta \)) + frac(phi kappa'' \( theta \), v) \, $)

Fisher 信息$cal(I) \( theta \)$见 (3.25)。在该计算中，我们使用了如下事实：MLE $hat(mu)^(upright("MLE"))$是 μ = κ′(θ) 的 UMVU，并且 Y#sub[n]; 和 Y 来自具有相同典范参数的同一 EDF。因此，只剩下估计方差和过程方差；此外，随着$sum_(i = 1)^n v_i arrow.r oo$，估计方差渐近消失。$square.filled.medium$

=== 4.1.2　单位偏差与偏差泛化损失

本讲义使用的主要估计技术是定义3.4中引入的 MLE。在此阶段，MLE 与任何特定评分函数 L 无关，因为它是通过最大化对数似然函数得到的。在本节中，我们讨论偏差损失函数（作为一种评分函数），并强调其与第2.3节中引入的 Bregman 散度之间的联系。基于偏差损失函数这一选择，我们用该评分函数重新表述定理4.1。这些考虑的理论基础将在下文第4.1.3节中给出。

本节推导依赖于与例4.3相同的单参数线性 EDF，其具有陡峭的累积量函数 κ。μ = κ(θ) 的 MLE 通过求解得到，见(4.5)，

#dmath($ hat(mu)^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \) = arg max_(tilde(mu) in cal(M)) sum_(i = 1)^n frac(Y_i h \( tilde(mu) \) - kappa \( h \( tilde(mu) \) \), phi \/ v_i) in overline(cal(M)) \, $)

其中典范连接为 h = (κ′)#super[−1];。该决策规则$bold(Y)_n mapsto hat(mu)^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$现用于预测（新的）随机变量 Y，并分别估计未知参数 θ 和 μ。我们旨在研究在可能不同于平方损失函数的、适应分布的损失函数选择下的期望 GL。下面我们将更充分地论证这第二种选择。

对于饱和模型，(4.4)中独立随机变量 Y#sub[1];，…，Y#sub[n]; 的共同典范参数 θ 被各自的典范参数 θ#sub[i];（1 ≤ i ≤ n）替代。这些各自的典范参数用各自的 MLE 估计。各自的 MLE 分别由下式给出，

#dmath($ hat(theta)_i^(upright("MLE")) = \( kappa' \)^(- 1) (Y_i) = h (Y_i) #h(2em) upright(" 且 ") #h(2em) hat(mu)_i^(upright("MLE")) med = med Y_i med in med overline(cal(M)) \, $)

后者由于 κ 的严格凸性和陡峭性而总是存在。由于 MLE $hat(mu)_i^(upright("MLE")) = Y_i$最大化对数似然，对任意$mu in cal(M)$我们得到不等式

#eqn("4.7", $ 0 & lt.eq & 2 med #scale(x: 180%, y: 180%)[\(] upright("log") f (Y_i \; h (Y_i) \, v_i \/ phi) - upright("log") f (Y_i \; h \( mu \) \, v_i \/ phi) #scale(x: 180%, y: 180%)[\)]\
 & = & 2 med v_i / phi med #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (mu) + kappa (h (mu)) #scale(x: 180%, y: 180%)[\)] \
 & = & v_i / phi med frak(d) (Y_i \, mu) . $)

函数$\( y \, mu \) mapsto frak(d) \( y \, mu \) gt.eq 0$是(2.25)中引入的单位偏差，并延拓至$frak(C)$；当且仅当 y = μ 时它为零，见引理2.22。后者也是 EDF 中 MLE 唯一这一事实的直接推论。

注4.4。单位偏差$frak(d) \( y \, mu \)$在(2.25)中仅被考虑过。累积量函数 κ 具有陡峭性意味着（见定理2.19），并且在绝对连续的 EDF 情形下，我们总有$Y_i in cal(M)$，几乎必然，这使得(4.7)对所有观测 Y#sub[i]; 几乎必然有良好定义。在离散或混合 EDF 情形下，观测 Y#sub[i]; 可能位于$cal(M)$的边界上。此时(4.7)必须由下式计算

#eqn("4.8", $ frak(d) (Y_i \, mu) = 2 (sup_(tilde(theta) in bold(Theta)) [Y_i tilde(theta) - kappa (tilde(theta))] - Y_i h (mu) + kappa (h (mu))) . $)

例如，当观测 Y#sub[i]; = 0 时，这适用于泊松或伯努利情形；在这些情形下，我们分别得到单位偏差 2μ 和 −2log(1 − μ)。

前面的讨论(4.7)–(4.8)一直在研究 Y#sub[n]; 的单个观测 Y#sub[i];。对 Y#sub[n]; 中的所有观测进行汇总（并额外利用 Y#sub[n]; 各分量之间的独立性），我们得到所谓的偏差损失函数

#eqn("4.9", $ frak(D) \( bold(Y)_n \, mu \) & =^(upright("def.")) 1 / n sum_(i = 1)^n v_i / phi frak(d) \( Y_i \, mu \)\
 & = 2 / n sum_(i = 1)^n v_i / phi (Y_i h \( Y_i \) - kappa \( h \( Y_i \) \) - Y_i h \( mu \) + kappa \( h \( mu \) \)) gt.eq 0 . $)

偏差损失函数$frak(D) \( bold(Y)_n \, mu \)$从饱和模型的对数似然中减去两倍的对数似然$ell_(bold(Y)_n) \( mu \)$。因此，与(4.5)相比，它引入了一个符号反转。这立即给出以下推论。

#overview[推论4.5（偏差损失函数）。MLE 问题(4.5)等价于求解]

#eqn("4.10", $ hat(mu)^(upright("MLE")) = arg max_(tilde(mu) in cal(M)) ell_(bold(Y)_n) \( tilde(mu) \) = arg min_(tilde(mu) in cal(M)) frak(D) \( bold(Y)_n \, tilde(mu) \) . $)

注记 4.6。

#bullist((
[
公式 (4.10) 将一个最大化问题替换为一个最小化问题，其目标函数$frak(D) \( bold(Y)_n \, mu \)$以零为下界。我们可以将此偏差损失函数不仅用作参数估计的损失函数，还可用作分析 EDF 内 GLs 的评分函数（类似于定理 4.1）。
],
[
我们将其与第 2.3 节讨论的 KL 散度联系起来。在公式 (2.26) 中，我们已经表明单位偏差等于 KL 散度（仅相差因子 2 的缩放），因此，等价地，MLE 旨在最小化所有观测 Y#sub[n]; 上的平均 KL 散度
#dmath($ hat(theta)^(upright("MLE")) = arg min_(tilde(theta) in Theta) 1 / n sum_(i = 1)^n D_(K L) (f \( dot.op \; h \( Y_i \) \, v_i \/ phi \) mid(parallel) f \( dot.op \; tilde(theta) \, v_i \/ phi \)) \, $)
通过找到某个位于观测$hat(theta)_1^(upright("MLE")) = h \( Y_1 \) \, dots.h \, hat(theta)_n^(upright("MLE")) = h \( Y_n \)$“中间”的最优参数$hat(theta)^(upright("MLE"))$。由此我们得到，见 (2.27)，
#eqn("4.11", $ product_(i = 1)^n f (Y_i \; tilde(theta) \, v_i \/ phi) & = & [product_(i = 1)^n f (Y_i \; h (Y_i) \, v_i \/ phi)] e^(- 1 / 2 sum_(i = 1)^n v_i / phi frak(d) (Y_i \, kappa' \( tilde(theta) \))) \
 & prop & exp {- sum_(i = 1)^n D_(upright("KL")) #scale(x: 180%, y: 180%)[\(] f \( dot.op \; h \( Y_i \) \, v_i \/ phi \) #scale(x: 180%, y: 180%)[\|] #scale(x: 180%, y: 180%)[\|] f \( dot.op \; tilde(theta) \, v_i \/ phi \) #scale(x: 180%, y: 180%)[\)]} \, $)
其中 ∝ 强调我们舍去所有不涉及$tilde(theta)$的项。这描述了通过在其有效域 Θ 上改变典范参数$tilde(theta)$所引起的联合似然变化。(4.11) 的第一行体现了最小化加权平方损失的思想，但高斯平方被单位偏差$frak(d)$所替代。(4.11) 的第二行体现了第 2.3 节所考虑的信息几何思想，其中我们试图找到一个典范参数$tilde(theta)$，使其与由 h(Y#sub[1];)、…、h(Y#sub[n];) 参数化的 n 个个体模型具有较小的 KL 散度，因此，MLE $hat(theta)^(upright("MLE"))$相对于 KL 散度在整组（独立）观测 Y#sub[1];、…、Y#sub[n]; 上提供了最优平衡。
],
[
与平方损失函数不同，偏差损失函数$frak(D) \( bold(Y)_n \, mu \)$顾及 Y#sub[n]; 的分布性质，见 (4.11)。也就是说，如果基础分布允许更大或更小的索赔额，这一事实会在偏差损失函数中得到适当体现（假定我们已选择正确的分布族；模型不确定性将在下文第 11.1 节中研究）。
],
[
假设我们采用高斯模型。在该模型中，我们有 κ(θ) = θ#super[2];∕2 以及典范连接 h(μ) = μ，见第 2.1.3 节。这给出高斯情形下的单位偏差$frak(d) (y \, mu) = \( y - mu \)^2$，它恰好是行动空间$bb(A) = overline(cal(M))$上的平方损失函数。因此，平方损失函数在高斯情形下最为合适。
],
[
如上所述，我们使用单位偏差$frak(d) \( y \, mu \)$作为差异度量。或者，如本节引言所述，见 (4.6)，我们可以考虑 Pearson 的 χ#super[2];-统计量，它对应于加权平方损失函数
#eqn("4.12", $ X^2 \( y \, mu \) = frac(\( y - mu \)^2, V \( mu \)) \, $)
其中 μ↦V(μ) 是所选 EDF 的方差函数。与偏差损失函数 (4.9) 类似，我们可以将这些 Pearson 的 χ#super[2];-统计量 X#super[2];(Y#sub[i];, μ) 在 Y#sub[n]; 中的所有观测 Y#sub[i]; 上汇总，从而得到第二种总体差异度量。在高斯情形下，偏差损失与 Pearson 的 χ#super[2];-统计量重合，并服从 χ#super[2];-分布；对于其他分布，有可用的渐近结果。
在非高斯情形下，(4.12) 并不总是稳健的。例如，若我们采用泊松模型，则方差函数为 V(μ) = μ。我们下面的例子将具有较低的索赔频率，这意味着 μ 会较小。小 μ 出现在 (4.12) 的分母中，意味着 Pearson χ#super[2]; 统计量在低频率应用中并不十分稳健，特别是在需要从 Y#sub[n]; 估计该 μ 时。因此，我们不使用 (4.12)。
]
,))

自然地，类比定理 4.1 和推导 (4.6)，上述考虑促使我们在 EDF 内考虑单位偏差下的期望 GL。我们使用决策规则$hat(mu)^(upright("MLE")) \( bold(Y)_n \) in bb(A) = overline(cal(M))$预测新观测 Y。

#overview[期望偏差 GL 的定义如下：]

#eqn("4.13", $ &  & bb(E)_theta [frak(d) (Y \, hat(mu)^(upright("MLE")) \( bold(Y)_n \))]\
 &  & = bb(E)_theta [frak(d) (Y \, mu)] + 2 thin bb(E)_theta [Y h \( mu \) - kappa (h \( mu \)) - Y h \( hat(mu)^(upright("MLE")) \( bold(Y)_n \) \) + kappa (h \( hat(mu)^(upright("MLE")) \( bold(Y)_n \) \))]\
 &  & = bb(E)_theta [frak(d) (Y \, mu)] + cal(E) (mu \, hat(mu)^(upright("MLE")) \( bold(Y)_n \)) \, $)

#overview[最后一个恒等式利用了 Y#sub[n]; 与 Y 之间的独立性，并使用估计风险函数]

#eqn("4.14", $ cal(E) (mu \, hat(mu)^(upright("MLE")) \( bold(Y)_n \)) & = & bb(E)_theta [frak(d) (mu \, hat(mu)^(upright("MLE")) \( bold(Y)_n \))] med > med 0 \, $)

我们利用累积量函数的陡峭性$frak(C) = overline(upright("conv")) \( frak(T) \) = overline(cal(M))$以及引理 2.22 来得到估计风险函数的严格正性。因此，对于估计风险函数$cal(E)$，我们在单位偏差中将 Y 替换为 μ，而期望$bb(E)_theta$仅对观测 Y#sub[n]; 计算。这看起来是对 MSEP 的一个非常令人信服的推广，然而，需要确保 (4.13) 中的所有项都存在。

#overview[定理 4.7（期望偏差泛化损失）。假设 Y#sub[n]; 与 Y 相互独立，并且属于具有相同典范参数、且累积量函数 κ 严格凸且陡峭的同一线性 EDF。选择预测器$A : bb(Y) arrow.r bb(A) = overline(cal(M))$，Y#sub[n];↦A(Y#sub[n];)，并假设下式中的所有期望都存在。用于预测 Y 的预测器 A 的期望偏差 GL 由下式给出：]

#dmath($ bb(E)_theta [frak(d) (Y \, A \( bold(Y)_n \))] med = med bb(E)_theta [frak(d) (Y \, mu)] + cal(E) (mu \, A \( bold(Y)_n \)) med gt.eq med bb(E)_theta [frak(d) (Y \, mu)] . $)

注 4.8。

#bullist((
[
$bb(E)_theta \[ frak(d) \( Y \, mu \) \]$扮演定理 4.1 中纯过程方差（不可约风险）的角色。该项不涉及任何参数估计偏差和不确定性，因为它基于真实参数 θ 以及 μ = κ′(θ)。在下文第 4.1.3 节中，我们将论证这一对象作为预测评估工具的适当性。特别地，由于单位偏差对均值泛函是严格一致的，真实均值 μ = μ(θ) 使$bb(E)_theta \[ frak(d) \( Y \, mu \) \]$最小化，见下文 (4.28)。
],
[
第二项$cal(E) (mu \, A \( bold(Y)_n \))$度量决策规则 A(Y#sub[n];) 相对于真实参数 μ = κ′(θ) 的参数估计偏差和不确定性。第一点注记是，我们可以对任意决策规则 A 这样做，即不一定需要考虑 MLE。第二点注记是，对于并非来自高斯分布的偏差损失函数，我们不再能够清晰地区分偏差项与参数估计不确定性项。我们将在下文注 7.17 中回到这一点，并在那里对期望偏差 GL 的各个项给出更多刻画。
],
[
将定理 4.7 应用于 MLE 决策规则$A \( bold(Y)_n \) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$的一个问题是，一般而言，它不会导致有限的估计风险函数。例如，在泊松情形中，我们有$hat(mu)^(upright("MLE")) \( bold(Y)_n \) = 0$以正概率成立，从而导致无限估计风险。为了避免这一点，我们需要将决策规则分别与$cal(M)$和 Θ 的边界保持一定距离。在泊松情形中，这可以通过对固定给定的 𝜖 ∈ (0, μ = κ′(θ)) 考虑决策规则$A \( bold(Y)_n \) = max { hat(mu)^(upright("MLE")) \( bold(Y)_n \) \, epsilon.alt }$来实现。该决策规则具有一个偏差，当 n →∞ 时渐近消失。此外，相合性和渐近正态性告诉我们，对于大样本量 n，该下界（以大概率）不影响预测。
],
[
与 (4.3) 类似，给定 Y#sub[n];，我们也可以考虑偏差泛化损失。在 Y#sub[n]; 与 Y 相互独立的条件下，我们有偏差泛化损失
#eqn("4.15", $ bb(E)_theta [frak(d) (Y \, A \( bold(Y)_n \))\| bold(Y)_n] & = & bb(E)_theta [frak(d) (Y \, mu)\| bold(Y)_n] + frak(d) \( mu \, A \( bold(Y)_n \) \) \
 & gt.eq & bb(E)_theta [frak(d) (Y \, mu)] . $)
因此，这里我们直接比较 A(Y#sub[n];) 与真实参数 μ。
]
,))

例 4.9（高斯情形下的估计风险函数）。我们考虑高斯情形，其累积量函数为 κ(θ) = θ#super[2];∕2，典范连接为 h(μ) = μ。在高斯情形中，对于平方可积预测变量 A(Y#sub[n];)，估计风险函数由下式给出

#dmath($ cal(E) (mu \, A \( bold(Y)_n \)) & = & bb(E)_theta [frak(d) (mu \, A \( bold(Y)_n \))]\
 & = & 2 #scale(x: 180%, y: 180%)[\(] mu h \( mu \) - kappa (h \( mu \)) - mu bb(E)_theta [h \( A \( bold(Y)_n \) \)] + bb(E)_theta [kappa (h \( A \( bold(Y)_n \) \))] #scale(x: 180%, y: 180%)[\)]\
 & = & mu^2 - 2 mu bb(E)_theta [A \( bold(Y)_n \)] + bb(E)_theta [\( A \( bold(Y)_n \) \)^2]\
 & = & (mu - bb(E)_theta [A \( bold(Y)_n \)])^2 + upright("Var")_theta \( A \( bold(Y)_n \) \) . $)

这些恰好是偏差的平方与估计方差，见 (4.1)。因此，在高斯情形中，预测均方误差（MSEP）与期望偏差泛化损失一致。此外，假设 A(Y#sub[n];) 对 μ 无偏，则向 A(Y#sub[n];) 添加确定性偏差$c in bb(R)$会增大估计风险函数。我们强调后者，因为这是一个应具备的重要性质，并参考下一个例 4.10 来给出该性质不再成立的例子。$square.filled.medium$

例 4.10（泊松情形下的估计风险函数）。我们考虑泊松情形，其累积量函数为 κ(θ) = e#super[θ];，典范连接为 h(μ) = logμ。估计风险函数由下式给出（在存在的前提下）

#eqn("4.16", $ cal(E) (mu \, A \( bold(Y)_n \)) = 2 #scale(x: 180%, y: 180%)[\(] mu upright("log") \( mu \) - mu - mu bb(E)_theta [upright("log") \( A \( bold(Y)_n \) \)] + bb(E)_theta [A \( bold(Y)_n \)] #scale(x: 180%, y: 180%)[\)] . $)

假设决策规则 A(Y#sub[n];) 是非确定性的且对 μ 无偏。利用 Jensen 不等式，这些假设意味着对于估计风险函数

#dmath($ cal(E) (mu \, A \( bold(Y)_n \)) = 2 mu #scale(x: 180%, y: 180%)[\(] upright("log") \( mu \) - bb(E)_theta [upright("log") \( A \( bold(Y)_n \) \)] #scale(x: 180%, y: 180%)[\)] med > med 0 . $)

现在，我们向 μ 的无偏估计量 A(Y#sub[n];) 添加一个小确定性偏差$c in bb(R)$。这给出估计风险函数，见 (4.16)，且在存在的前提下，

#dmath($ cal(E) (mu \, A \( bold(Y)_n \) + c) = 2 #scale(x: 180%, y: 180%)[\(] mu upright("log") \( mu \) - mu bb(E)_theta [upright("log") \( A \( bold(Y)_n \) + c \)] + c #scale(x: 180%, y: 180%)[\)] . $)

考虑关于偏差 c 的导数在 0 处的取值，我们在最后一行使用 Jensen 不等式，

#eqn("4.17", $ frac(partial, partial c) cal(E) (mu \, A \( bold(Y)_n \) + c)\| zws_(c = 0) & = & 2 #scale(x: 300%, y: 300%)[\(] - mu bb(E)_theta [frac(1, A \( bold(Y)_n \) + c)] + 1 #scale(x: 300%, y: 300%)[\)]\| zws_(c = 0)\
 & = & - 2 mu bb(E)_theta [frac(1, A \( bold(Y)_n \))] + 2\
 & < & - 2 mu frac(1, bb(E)_theta [A \( bold(Y)_n \)]) + 2 med = med 0 . $)

因此，如果我们向（非确定性的）无偏预测变量 A(Y#sub[n];) 添加一个小偏差，估计风险反而会变小。这一问题已在 Denuit 等\[97\] 中提出。当然，这是一个非常不利的性质，并且与例 4.9 中的高斯情形相当不同。它本质上是由参数估计基于有限样本这一事实所驱动，这意味着对于有限样本估计 A(Y#sub[n];)，(4.17) 中是严格不等式。本示例的一个结论是：如果我们使用期望偏差泛化损失进行预测评估，就需要坚持使用无偏预测变量。这将对于更复杂的回归模型变得尤为重要，见下文第 7.4.2 节。

更一般地，对于任何具有幂方差函数 V(μ)=μ#super[p];（其中 p≥1）的 EDF 成员，都可以证明这一结果：较小的正偏差对应较小的估计风险函数，另见下文 (4.18)。该证明使用 Fortuin–Kasteleyn–Ginibre（FKG）不等式\[133\] 提供$bb(E)_theta \[ A \( bold(Y)_n \)^(1 - p) \] < bb(E)_theta \[ A \( bold(Y)_n \) \] bb(E)_theta \[ A \( bold(Y)_n \)^(- p) \] = mu bb(E)_theta \[ A \( bold(Y)_n \)^(- p) \]$，从而对幂方差参数 p≥1 得到 (4.17)。$square.filled.medium$

注记 4.11（由例 4.9 和例 4.10 得出的结论及进一步注记）。

#bullist((
[
使用期望偏差泛化损失（GLs）来评估预测需要谨慎，因为（有限样本）估计 A(Y#sub[n];) 中较大的偏差可能会提供较小的估计风险函数$cal(E) \( mu \, A \( bold(Y)_n \) \)$。因此，我们通常坚持采用无偏预测变量/预测值。后者在金融应用中也是一项重要要求，以保证总体价格设定在正确水平；参见推论 3.19 中的平衡性质以及下文第 7.4.2 节。
],
[
在定理 4.1 和定理 4.7 中，我们利用预测变量 A(Y#sub[n];) 与随机变量 Y 之间的独立性，将期望偏差泛化损失拆分为不可约风险和估计风险函数。在回归模型中，预测变量 A(Y#sub[n];) 与随机变量 Y 之间的这种独立性可能不再成立。在这种情况下，我们仍将使用期望偏差泛化损失（GL）$bb(E)_theta \[ frak(d) \( Y \, A \( bold(Y)_n \) \) \]$，但估计与预测之间的明确拆分将不再可能，参见下文第 4.2 节。
]
,))

下一个例子给出精算建模中最重要的单位偏差。

例 4.12（单位偏差）。我们给出单参数线性 EDF 中最突出的单位偏差示例。我们回顾单位偏差 (2.25)。

#dmath($ frak(d) \( y \, mu \) = 2 med #scale(x: 180%, y: 180%)[\(] y h \( y \) - kappa (h \( y \)) - y h \( mu \) + kappa (h \( mu \)) #scale(x: 180%, y: 180%)[\)] med gt.eq med 0 . $)

我们在第 2.2 节中已经见过表 4.1 给出的示例。

#tab("4.1", [精算学中常用的一组选定分布的单位偏差], [#tablebody[
#table(
  columns: 3,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[分布]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[累积量函数 κ(θ)]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[单位偏差$frak(d) \( y \, mu \)$]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[高斯分布]],
  table.cell(align: left + horizon)[θ #super[2];∕2],
  table.cell(align: left + horizon)[(y − μ)#super[2];],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马]],
  table.cell(align: left + horizon)[−log(−θ)],
  table.cell(align: left + horizon)[$2 (\( y - mu \) \/ mu + upright("log") \( mu \/ y \))$],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逆高斯]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[(y − μ)#super[2];∕(μ #super[2]; y)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松]],
  table.cell(align: left + horizon)[e #super[θ];],
  table.cell(align: left + horizon)[$2 (mu - y - y upright("log") \( mu \/ y \))$],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[负二项]],
  table.cell(align: left + horizon)[−log(1 − e#super[θ];)],
  table.cell(align: left + horizon)[$2 (y upright("log") (y / mu) - \( y + 1 \) upright("log") (frac(y + 1, mu + 1)))$],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Tweedie 的 CP]],
  table.cell(align: left + horizon)[$frac(\( \( 1 - p \) theta \)^(frac(2 - p, 1 - p)), 2 - p)$, p ∈ (1, 2)],
  table.cell(align: left + horizon)[$2 (y frac(y^(1 - p) - mu^(1 - p), 1 - p) - frac(y^(2 - p) - mu^(2 - p), 2 - p))$],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伯努利]],
  table.cell(align: left + horizon)[log(1 + e#super[θ];)],
  table.cell(align: left + horizon)[$2 (- y upright("log") mu - \( 1 - y \) upright("log") \( 1 - mu \))$]
)
]])

若我们关注具有幂方差函数 V(μ) = μ#super[p]; 的 Tweedie 分布，见表 2.1，则对 p ∈{0}∪ (1, 2) ∪ (2, ∞) 可得到单位偏差的统一表达式

#eqn("4.18", $ frak(d) \( y \, mu \) & = & 2 (y frac(y^(1 - p) - mu^(1 - p), 1 - p) - frac(y^(2 - p) - mu^(2 - p), 2 - p)) \
 & = & 2 (frac(y^(2 - p), \( 1 - p \) \( 2 - p \)) - frac(y mu^(1 - p), 1 - p) + frac(mu^(2 - p), 2 - p)) . $)

对于其余幂方差情形，我们有：p = 1 对应泊松情形，p = 2 给出伽马情形；p \< 0 的情形不具有陡峭的累积量函数，而且对于 p ∈ (0, 1) 不存在 EDF 模型，见定理 2.18。

伯努利情形下的单位偏差也称为二元交叉熵。这种二元交叉熵具有一种分类推广，称为多类交叉熵。假设我们有一个水平为 {1, …, k + 1} 的分类 EF，其对应概率 p#sub[1];, …, p#sub[k+1]; ∈ (0, 1) 之和为 1，见第 2.1.4 节。我们用指示变量表示分类随机变量 Y 所取的水平；Y 称为分类随机变量 Y 的独热编码。假设 y 是 Y 的一个实现，并进行设定。分类（多类）交叉熵损失函数由下式给出

#eqn("4.19", $ frak(d) \( bold(y) \, mu \) = frak(d) \( bold(y) \, bold(p) \) = - 2 sum_(j = 1)^(k + 1) y_j upright("log") p_j med gt.eq med 0 . $)

该交叉熵与定义在 {1, …, k + 1} 上的两个类别分布 p 和 q 之间的 KL 散度密切相关。从 p 到 q 的 KL 散度由下式给出：

#dmath($ D_(upright("KL")) \( bold(q) \| \| bold(p) \) = sum_(j = 1)^(k + 1) q_j upright("log") (q_j / p_j) = sum_(j = 1)^(k + 1) q_j upright("log") q_j - sum_(j = 1)^(k + 1) q_j upright("log") p_j . $)

若用观测 Y = y 替换真实（但未知的）分布 q，则得到单位偏差 (4.19)（按 2 缩放），且 MLE 通过最小化该 KL 散度获得，另见例 3.10。$square.filled.medium$

展望 4.13。在下文的回归建模中，每个响应 Y#sub[i]; 都将有其自身的均值参数 μ#sub[i]; = μ(β, x#sub[i];)，该参数是其协变量信息 x#sub[i]; 的函数，而 β 表示待用 MLE 估计的回归参数。在这种情况下，我们将偏差损失函数 (4.9) 修改为

#eqn("4.20", $ bold(beta) med mapsto med frak(D) \( bold(Y)_n \, bold(beta) \) = 1 / n sum_(i = 1)^n v_i / phi med frak(d) (Y_i \, mu_i) = 1 / n sum_(i = 1)^n v_i / phi med frak(d) (Y_i \, mu \( bold(beta) \, bold(x)_i \)) \, $)

而 β 的 MLE 可通过求解下式得到：

#eqn("4.21", $ hat(bold(beta))^(upright("MLE")) = arg min_(bold(beta)) frak(D) \( bold(Y)_n \, bold(beta) \) . $)

若 Y 是一个具有协变量信息 x 的新响应，且服从与 Y#sub[n]; 相同的 EDF，则我们将评估相应的期望缩放偏差 GL，其由下式给出：

#eqn("4.22", $ bb(E)_(bold(beta)) [v / phi frak(d) (Y \, mu \( hat(bold(beta))^(upright("MLE")) \, bold(x) \))] \, $)

其中$bb(E)_(bold(beta))$是在真实回归参数 β 下关于 Y#sub[n]; 和 Y 的期望。这将在下文第 5.1.7 节讨论。若将 (Y, x, v) 解释为描述从我们的保单组合中随机抽取的一份保险单的随机向量，并且它与 Y#sub[n];（以及相应的协变量信息 x#sub[i];，1 ≤ i ≤ n）独立，则$hat(bold(beta))^(upright("MLE"))$将与 (Y, x, v) 独立。然而，预测变量$mu \( hat(bold(beta))^(upright("MLE")) \, bold(x) \)$将通过 x 在所选择的决策规则与 Y 之间引入依赖，我们不再得到如定理 4.7 所述的期望偏差 GL 的分解；相关讨论另见下文评注 7.17。

若将 (Y, x, v) 解释为随机抽取的一份保险单，则期望 GL (4.22) 是在 (Y, x, v) 的联合（保单组合）分布下评估的，而偏差损失$frak(D) \( bold(Y)_n \, hat(bold(beta))^(upright("MLE")) \)$是 (4.22) 的（样本内）经验版本。$square.filled.medium$

=== 4.1.3　预测评估的决策论方法

我们展开一段对预测评估的决策论方法的考察。这一考察为上述单位偏差的考虑提供了理论基础。本节遵循 Gneiting \[162\]、Krüger–Ziegel \[227\] 和 Denuit 等\[97\]，且本节不给出完整证明。预测评估应涉及一致的损失/评分函数和恰当评分规则，以鼓励预测者作出审慎评估和诚实预测。一致损失函数也是获得 M 估计量相合性的必要工具，参见评注 3.26。

==== 相合性与恰当评分规则

用$frak(C) subset.eq bb(R)$表示实值随机变量 Y 的支撑集的凸闭包，并令行动空间为$bb(A) = frak(C)$，另见 (3.1)。预测依据损失/评分函数进行评估

#eqn("4.23", $ L : frak(C) times bb(A) arrow.r bb(R)_(+) \, #h(2em) \( y \, a \) mapsto L \( y \, a \) gt.eq 0 . $)

注4.14。在(4.23)中，我们假设损失函数L有下界为零。这在应用中可能是一个优势，因为它为损失函数提供了一种标定。一般而言，该下界并不是预测评估的必要条件。如果去掉该下界性质，我们仅将L称为评分函数。例如，(3.27)中的对数似然log(f(y, a))起着评分函数的作用。

预测者可以采取最小化期望损失的立场来选择其行动规则。也就是说，在存在性前提下，关于L的最优行动由下式给出：

#eqn("4.24", $ hat(a) = hat(a) \( F \) = arg min_(a in cal(A)) bb(E)_F \[ L \( Y \, a \) \] = arg min_(a in cal(A)) integral_(cal(Y)) L \( y \, a \) d F \( y \) . $)

在此设定下，评分函数L(y, a)描述了预测者在使用行动$a in bb(A)$且观测值$y in frak(C)$实现时所遭受的损失。由于我们不想坚持(4.24)中的唯一性，本节更倾向于考虑集值泛函，它们可能为诸如(4.24)的问题提供解。#footnote[事实上，对于定义 3.4 中的 MLE，我们也应当考虑集值泛函。我们决定略去这一区分，以避免任何复杂化，并且不打断阅读的流畅性。]

现在我们反转论证思路，从一般的集值泛函出发。用$cal(F)$表示支撑在$frak(C)$上的感兴趣的分布函数族。考虑集值泛函

#eqn("4.25", $ frak(A) : cal(F) arrow.r cal(P) \( bb(A) \) \, #h(2em) F mapsto frak(A) \( F \) subset bb(A) \, $)

它将每个分布$F in cal(F)$映射为行动空间$bb(A) = frak(C)$的子集$frak(A) \( F \)$，即幂集$cal(P) \( bb(A) \)$中的一个元素。本节要研究的主要问题如下：我们能否找到一个损失函数L，使得集值泛函$frak(A)$可由损失最小化(4.24)得到？这引出如下定义。定义4.15（严格一致性）。损失函数$L : frak(C) times bb(A) arrow.r bb(R)_(+)$相对于类$cal(F)$对泛函$frak(A) : cal(F) arrow.r cal(P) \( bb(A) \)$是一致的，如果

#eqn("4.26", $ bb(E)_F [L \( Y \, hat(a) \)] med lt.eq med bb(E)_F [L \( Y \, a \)] \, $)

对所有$F in cal(F)$、$hat(a) in frak(A) \( F \)$和$a in bb(A)$成立。若它一致，且(4.26)中的等号成立蕴含$a in frak(A) \( F \)$，则它是严格一致的。

正如Gneiting \[162\]的定理1所述，损失函数L相对于类$cal(F)$对泛函$frak(A)$是一致的，当且仅当：对任意给定的$F in cal(F)$，每个$hat(a) in frak(A) \( F \)$都是(4.24)意义下关于L的最优行动。

我们给出一个例子。假设从泛函$F mapsto frak(A) \( F \) = bb(E)_F \[ Y \]$出发，它把每个分布F映射为其期望值。在这种情况下，我们不需要考虑集值泛函，因为期望值是单点集（我们假设$cal(F)$只包含具有有限一阶矩的分布）。于是问题在于，我们能否找到一个损失函数L，使得该均值可以通过最小化(4.24)得到。这个问题将在下文定理4.19中得到回答。

接下来我们将一致损失函数L与恰当评分规则联系起来。恰当评分规则是一个函数$R : frak(C) times cal(F) arrow.r bb(R)$，使得

#eqn("4.27", $ bb(E)_F [R \( Y \, F \)] med lt.eq med bb(E)_F [R \( Y \, G \)] \, $)

对所有$F \, G in cal(F)$，假定期望有良好定义。评分规则 R 分析如下惩罚 R(y, G)：预测者使用分布 G，且 Y ∼ F 的一个观测 y 出现。恰当评分规则已在 Gneiting–Raftery \[163\] 和 Gneiting \[162\] 中得到倡导。它们之所以重要，是因为它们鼓励预测者作出诚实预测，即激励预测者按照其对真实分布的真实信念来最小化期望得分，因为只有这样才能最小化 (4.27) 中的期望惩罚。

定理 4.16（Gneiting \[162, Theorem 3\]）。假设 L 是关于泛函$frak(A)$相对于类$cal(F)$的相合损失函数。对每个$F in cal(F)$，令$a_F in frak(A) \( F \)$。评分规则

#dmath($ R : frak(C) times cal(F) arrow.r bb(R) \, #h(2em) \( y \, F \) mapsto R \( y \, F \) = L \( y \, a_F \) \, $)

是一个恰当评分规则。

例 4.17。考虑给定 EDF 的单位偏差$frak(d) (dot.op \, dot.op) : frak(C) times cal(M) arrow.r bb(R)_(+)$，其累积量函数为 κ。引理 2.22 表明，在适当假设下，该单位偏差$frak(d) (y \, mu)$为零当且仅当 y = μ。我们考虑$cal(F)$上的均值泛函

#dmath($ frak(A) : cal(F) arrow.r bb(A) = cal(M) \, #h(2em) F_theta = F \( dot.op \; theta \, v \/ phi \) mapsto frak(A) \( F_theta \) = mu \( theta \) \, $)

其中 μ = μ(θ) = κ′(θ) 是所选 EDF 的均值。选择单位偏差作为损失函数，对任意行动$a in bb(A)$，我们得到，见 (4.13)，

#dmath($ bb(E)_theta [frak(d) (Y \, a)] & = & bb(E)_theta [frak(d) (Y \, mu)] + 2 thin bb(E)_theta [Y h \( mu \) - kappa (h \( mu \)) - Y h \( a \) + kappa (h \( a \))]\
 & = & bb(E)_theta [frak(d) (Y \, mu)] + 2 (mu h \( mu \) - kappa (h \( mu \)) - mu h \( a \) + kappa (h \( a \)))\
 & = & bb(E)_theta [frak(d) (Y \, mu)] + frak(d) (mu \, a) . $)

该式在 a = μ 时取得最小值，这证明了单位偏差相对于所选 EDF 对均值泛函$frak(A) : F_theta mapsto frak(A) \( F_theta \) = mu \( theta \)$是严格相合的。利用定理 4.16，评分规则

#dmath($ R : frak(C) times cal(F) arrow.r bb(R) \, #h(2em) \( y \, F_theta \) mapsto R \( y \, F_theta \) = frak(d) \( y \, mu \( theta \) \) \, $)

是严格恰当评分规则，即

#dmath($ bb(E)_theta [R \( Y \, F_theta \)] = bb(E)_theta [frak(d) \( Y \, mu \( theta \) \)] med < med bb(E)_theta [frak(d) \( Y \, mu \( tilde(theta) \) \)] = bb(E)_theta [R \( Y \, F_(tilde(theta)) \)] \, $)

对任意$tilde(theta) eq.not theta$。从这个简单例子我们得出结论：单位偏差是所选 EDF 上均值泛函的严格相合损失函数，并且这为我们提供了一个严格恰当评分规则。$square.filled.medium$

#overview[在上面的例 4.17 中，我们选择了均值泛函]

#dmath($ frak(A) : cal(F) arrow.r bb(A) = cal(M) \, #h(2em) F_theta = F \( dot.op \; theta \, v \/ phi \) mapsto frak(A) \( F_theta \) = mu \( theta \) \, $)

#overview[在给定 EDF 内。我们已经看到]

#bullist((
[
单位偏差$frak(d) \( dot.op \, dot.op \)$是关于均值泛函$frak(A)$相对于 EDF $cal(F)$的严格相合损失函数；
],
[
函数$\( y \, F_theta \) mapsto R \( y \, F_theta \) = frak(d) \( y \, mu \( theta \) \)$是 EDF $cal(F)$的严格恰当评分规则，即
#dmath($ bb(E)_theta [frak(d) \( Y \, mu \( theta \) \)] med < med bb(E)_theta [frak(d) \( Y \, mu \( tilde(theta) \) \)] \, $)
对任意$tilde(theta) eq.not theta$。
]
,))

例 4.17 中对均值泛函$F mapsto frak(A) \( F \) = bb(E)_F \[ Y \]$的考虑，其动机在于我们通常用随机变量的均值进行预测。然而，更一般地，我们可能会问：相对于给定的分布族$cal(F)$，对于哪些泛函$frak(A) : cal(F) arrow.r cal(P) \( bb(A) \)$，存在严格一致的损失函数 L？

定义 4.18（可诱发性）。若存在损失函数 L，对$frak(A)$和$cal(F)$严格一致，则泛函$frak(A)$相对于给定分布集$cal(F)$是可诱发的。

上文我们已经看到，均值泛函相对于 EDF 是可诱发的，所用的是单位偏差损失；相对于具有有限二阶矩的$cal(F)$，期望值也可用平方损失函数诱发。Savage \[327\] 更一般地指出，Bregman 散度是均值泛函唯一的一致评分函数；回顾单位偏差是 Bregman 散度的特例，见 (2.29)。下面我们将陈述相应结果。

对于一般损失函数 L，我们作如下（标准）假设：(L0) L(y, a) ≥ 0，且等号成立当且仅当 y = a；(L1) L(y, a) 关于 y 可测且关于 a 连续；(L2) 偏导数 ∂L(y, a)∕∂a 存在，并且只要 a ≠ y 就关于 a 连续。

这使我们能够引用以下定理。定理 4.19（Gneiting \[162, 定理 7\]）。设$cal(F)$为区间$frak(C) subset.eq bb(R)$上具有有限一阶矩的分布类。

#bullist((
[
假设损失函数$L : frak(C) times bb(A) arrow.r bb(R)$在区间$frak(C) = bb(A) subset.eq bb(R)$上满足 (L0)–(L2)。L 相对于$frak(C)$上的紧支撑分布类$cal(F)$对均值泛函一致，当且仅当损失函数 L 具有 Bregman 散度形式
#dmath($ D_psi \( y \, a \) = psi \( y \) - psi \( a \) - psi' \( a \) \( y - a \) \, $)
其中 ψ 是$frak(C)$上具有（次）梯度 ψ′ 的凸函数。
],
[
若 ψ 在$frak(C)$上严格凸，则 Bregman 散度 D#sub[ψ]; 相对于$frak(C)$上的类$cal(F)$对均值泛函严格一致，其中$bb(E)_F \[ Y \]$和$bb(E)_F \[ psi \( Y \) \]$均存在且有限。
]
,))

定理 4.19 告诉我们，Bregman 散度是均值泛函唯一的一致损失函数（在一些附加假设下）。考虑特定选择 ψ(a) = a#super[2];∕2，它是一个严格凸函数。对于这一选择，Bregman 散度为平方损失函数 D#sub[ψ];(y, a) = (y − a)#super[2];∕2，它相对于类$cal(F) subset L^2 \( bb(P) \)$对均值泛函严格一致。我们指出，分位数也是可诱发的，相应结果将在下文定理 5.33 中陈述。

定理 4.19 的第二条立即表明，单位偏差$frak(d) \( dot.op \, dot.op \)$是所选 EDF 内均值泛函的严格一致损失函数，另见 (2.29) 和例 4.17。特别地，对于

#eqn("4.28", $ mu = mu \( theta \) = arg min_(a in cal(M)) bb(E)_theta [frak(d) \( Y \, a \)] . $)

对(4.28)的显式评估要求 Y 的真实分布 F#sub[θ]; 已知。由于通常并非如此，我们需要对其进行经验评估。假设随机变量 Y#sub[i]; 相互独立且服从 F#sub[θ]; 分布，其中 F#sub[θ]; 属于固定的指数离散族(EDF)，并提供相应的单位偏差$frak(d)$。那么，(4.28)中的目标函数几乎必然由下式近似：

#eqn("4.29", $ frak(D) \( bold(Y)_n \, a \) = 1 / n sum_(i = 1)^n v_i / phi frak(d) \( Y_i \, a \) med arrow.r med bb(E)_theta [v / phi frak(d) \( Y \, a \)] #h(2em) upright(" 作为 ") n arrow.r oo . $)

该收敛性结论源于将强大数定律应用于独立同分布(i.i.d.)随机变量 (Y#sub[i];, v#sub[i];)，i ≥ 1，并假设(4.29)的右端存在。因此，偏差损失函数(4.9)是期望偏差损失函数的经验版本；并且，如果我们能够交换(4.28)中的‘argmin’算子与(4.29)中的极限 n →∞，则该方法就是成功的。这使论证形成闭环，并把我们带回注记3.26和3.29中所考虑的 M 估计量，同时也将预测评估与 M 估计联系起来。

==== 预测占优

定理4.19的一个推论是，均值泛函存在无穷多个严格一致损失函数；原则上，我们可以选择其中任何一个用于预测评估。选择与观测 Y#sub[n]; 和 Y 的分布 F#sub[θ]; 分别匹配的单位偏差$frak(d)$，可得到最大似然估计(MLE)$hat(mu)^(upright("MLE"))$；而且我们已经看到，MLE $hat(mu)^(upright("MLE"))$不仅是 μ = κ′(θ) 的无偏估计，还达到 Cramér–Rao 信息界。也就是说，在由真实单位偏差$frak(d)$所反映的数据生成模型中，它是 UMVU。这（在有限样本情形下）为(4.29)中的$frak(d)$提供了一个自然候选，从而为（样本外）预测评估提供了一个典范的恰当评分规则。

上述陈述均是在如下假设下作出的：分别生成 Y 和 Y#sub[n]; 的潜在分布函数族不存在不确定性。不确定性仅限于真实典范参数 θ 和真实均值 μ(θ)。在模型不确定性下，这一情形会发生变化。Krüger–Ziegel \[227\] 研究了在不存在自然候选选择的情形下拥有多个严格一致损失函数的问题。不同选择可能对不同（有限样本）预测变量给出不同排序。假设我们有一个随机变量 Y 的两个预测变量$hat(mu)_1$和$hat(mu)_2$。与期望偏差 GL 的定义类似，我们将这些预测变量$hat(mu)_1$和$hat(mu)_2$理解为随机变量，并假设所有考虑的随机变量都具有有限一阶矩。重要的是，我们不假设$hat(mu)_1$、$hat(mu)_2$与 Y 之间相互独立；而在回归模型中，预测变量$hat(mu)$与随机变量 Y 之间通常通过特征（协变量）x 产生依赖关系，另见 Outlook 4.13。遵循 Krüger–Ziegel \[227\] 和 Ehm 等\[119\]，我们如下定义预测占优。定义4.20（预测占优）。预测变量$hat(mu)_1$占优于预测变量$hat(mu)_2$，如果

#dmath($ bb(E) [D_psi \( Y \, hat(mu)_1 \)] lt.eq bb(E) [D_psi \( Y \, hat(mu)_2 \)] \, $)

对于所有 Bregman 散度 D#sub[ψ];，其中（凸函数）ψ 支撑于$frak(C)$，后者为 Y、$hat(mu)_1$和$hat(mu)_2$的支撑的凸闭包。

如果我们使用 EDF 的一个固定成员，例如伽马分布，那么通常研究单一模型中用于预测评估的相应期望偏差 GL，参见定理 4.7 和 (4.29)。这种评估在决策过程中可能涉及模型风险，而预测支配提供了一个稳健的选择准则。

Krüger–Ziegel \[227\] 基于 Ehm 等\[119\] 的定理 1b 和推论 1b，证明了以下定理（该定理使人们不必考虑所有凸函数 ψ）。定理 4.21（Krüger–Ziegel \[227\] 的定理 2.1）。预测器$hat(mu)_1$支配预测器$hat(mu)_2$当且仅当对所有$tau in frak(C)$

#eqn("4.30", $ bb(E) [\( Y - tau \) upright(bold(1))_({ hat(mu)_1 > tau })] gt.eq bb(E) [\( Y - tau \) upright(bold(1))_({ hat(mu)_2 > tau })] . $)

Denuit 等\[97\] 认为，在保险中通常使用具有幂方差 V (μ) = μ#super[p]; 的 Tweedie 分布，其中幂方差参数为 p ≥ 1。这引出了以下较弱的预测支配形式。定义 4.22（Tweedie 预测支配）。预测器$hat(mu)_1$ Tweedie 支配预测器$hat(mu)_2$，若

#dmath($ bb(E) [frak(d)_p \( Y \, hat(mu)_1 \)] lt.eq bb(E) [frak(d)_p \( Y \, hat(mu)_2 \)] \, $)

对所有幂方差参数 p ≥ 1 的 Tweedie 单位偏差$frak(d)_p$，对于 p ∈ (1, ∞) ∖{2} 参见 (4.18)，对于泊松和伽马情形 p ∈{1, 2} 参见表 4.1。

回顾，Tweedie 单位偏差$frak(d)_p$是 Bregman 散度的一个子类，参见 (2.29)。对幂方差参数 p ≥ 1，定义以下函数

#dmath($ 𝛶_p \( mu \) = cases(delim: "{", upright("log") mu & upright("对所有 ") p = 2 \,, frac(mu^(2 - p), 2 - p) & upright(" otherwise.")) $)

Denuit 等\[97\] 证明了以下命题。命题 4.23（Denuit 等\[97\] 的命题 4.1）。预测器$hat(mu)_1$ Tweedie 支配预测器$hat(mu)_2$，若

#dmath($ bb(E) [𝛶_p \( hat(mu)_1 \)] lt.eq bb(E) [𝛶_p \( hat(mu)_2 \)] #h(2em) upright("对所有 ") p gt.eq 1 \, $)

且

#dmath($ bb(E) [Y upright(bold(1))_({ hat(mu)_1 > tau })] gt.eq bb(E) [Y upright(bold(1))_({ hat(mu)_2 > tau })] #h(2em) upright("对所有 ") tau in cal(C) . $)

定理 4.21 给出了具有预测支配的充要条件，命题 4.23 给出了具有较弱 Tweedie 预测支配的充分条件。在下文定理 7.15 中，我们在预测器为所谓自动校准的这一附加假设下，给出预测支配用凸序表示的另一种刻画。

== 4.2　交叉验证

本节重点讨论在典范参数 θ 未知的情况下估计期望偏差 GL (4.13)。当然，同样的概念也适用于 MSEP。在本节余下部分，我们用 v∕φ 对单位偏差进行缩放，使其与偏差损失 (4.9) 保持一致。

=== 4.2.1　样本内损失与样本外损失

预测建模的一般目标是基于过去信息 Y#sub[n];，尽可能好地预测未观测随机变量 Y。在指数离散族(EDF)中，预测性能随后在期望偏差 GL 的经验版本下进行评估

#eqn("4.31", $ bb(E)_theta [v / phi frak(d) (Y \, A \( bold(Y)_n \))] = 2 bb(E)_theta [v / phi #scale(x: 180%, y: 180%)[\(] Y h \( Y \) - kappa (h \( Y \)) - Y h \( A \( bold(Y)_n \) \) + kappa (h \( A \( bold(Y)_n \) \)) #scale(x: 180%, y: 180%)[\)]] . $)

这里，我们不再假设 Y 与 A(Y#sub[n];) 独立，而在相依情形下定理 4.7 不适用。放弃独立性假设的原因是，下文我们考虑与展望 4.13 中类似类型的回归模型。期望偏差 GL (4.31) 本身并不直接有用，因为在真实典范参数 θ 未知时无法计算它。因此，我们将解释如何对其实证估计。

我们从应用于 MLE 决策规则$hat(mu)^(upright("MLE")) \( bold(Y)_n \)$的指数离散族(EDF)中的期望偏差 GL 出发。它可以改写为

#eqn("4.32", $ bb(E)_theta [v / phi frak(d) (Y \, hat(mu)^(upright("MLE")) \( bold(Y)_n \))] =  integral bb(E)_theta lr(\[v / phi frak(d) (Y \, hat(mu)^(upright("MLE")) \( bold(Y)_n \))|) bold(Y)_n = bold(y)_n\] d P \( bold(y)_n \; theta \) \, $)

其中我们使用了条件期望的重期望性质。鉴于 (4.32)，需要做两件事：

#numlist((
[
(1)
对于给定的观测 Y#sub[n]; = y#sub[n];，我们需要估计偏差 GL，另见 (4.15)，
#eqn("4.33", $ bb(E)_theta lr(\[v / phi frak(d) (Y \, hat(mu)^(upright("MLE")) \( bold(Y)_n \))|) bold(Y)_n = bold(y)_n\] = bb(E)_theta lr(\[v / phi frak(d) (Y \, hat(mu)^(upright("MLE")) \( bold(y)_n \))|) bold(Y)_n = bold(y)_n\] . $)
这是我们将在本节中通过实证解决的部分。通常，我们假设 Y 与 Y#sub[n]; 独立，然而，Y 及其 MLE 预测器仍可能相依，因为我们可能有一个预测器$hat(mu)^(upright("MLE")) \( bold(Y)_n \) = hat(mu)^(upright("MLE")) \( bold(Y)_n \, bold(x) \)$。也就是说，该预测器常常依赖于描述 Y 的协变量信息 x，一个例子见展望 4.13 的 (4.22)，而这与 (4.15) 不同。在这种情况下，决策规则$A : bb(Y) times cal(X) arrow.r bb(A)$通过一个额外的协变量分量$bold(x) in cal(X)$进行扩展，我们参见第 5.1.1 节，其中引入并讨论了$cal(X)$。
],
[
(2)
我们必须找到一种方法，从 P(y#sub[n];;θ) 中生成更多观测 Y#sub[n];，以便对 (4.32) 中的外层积分进行实证评估。做到这一点的一种方法是自助法，下文第 4.3 节将讨论该方法。
]
,))

我们解决 (4.33) 中给出的估计偏差 GL 的第一个问题。我们在假设 Y#sub[n]; 与 Y 独立的情况下进行这一工作。为了估计 (4.33)，我们需要 Y 的观测。然而，通常没有该随机变量的可用观测，因为它只会在未来被观测到。出于这个原因，人们将过去的观测同时用于模型拟合和 GL 分析。为了以适当方式进行这种分析，一般范式是将整个数据划分为两个不相交的数据集，即所谓的学习数据集$cal(L) = { Y_1 \, dots.h \, Y_n }$和测试数据集$cal(T) = { Y_1^dagger \, dots.h \, Y_T^dagger }$。如果我们假设$cal(L) union cal(T)$中的所有观测独立，那么我们从学习数据集$cal(L)$中得到一个合适的观测 Y#sub[n];，可用于模型拟合。测试样本$cal(T)$随后可以扮演未观测随机变量 Y 的角色（按假设与 Y#sub[n]; 独立）。注意，$cal(L)$仅用于模型拟合，而$cal(T)$仅用于偏差 GL 评估，见图 4.1。

// 图 4.1 CeTZ 重绘：将整个数据集按 1:4 划分为测试集 T 与学习集 L（原图见 figures/fig_ch04_4_1.png）
#let cetz-partition() = canvas({
  import draw: *
  let w = 3.5
  let h = 8.8
  let th = h / 5
  // 学习集区域（下方紫色）
  rect((0, 0), (w, h - th), fill: rgb("#d6d8f0"), stroke: 0.6pt + rgb("#2b2b66"))
  // 测试集区域（上方粉色）
  rect((0, h - th), (w, h), fill: rgb("#f8d7da"), stroke: 0.6pt + rgb("#8b1a1a"))
  content((w / 2, h - th / 2), text(size: 14pt)[$cal(T)$])
  content((w / 2, (h - th) / 2), text(size: 14pt)[$cal(L)$])
})
#fig("4.1", [将整个数据划分为学习数据集$cal(L)$和测试数据集$cal(T)$], [#cetz-partition()])

这种设定促使我们根据推论4.5，通过最小化学习数据$cal(L)$上的偏差损失函数$mu mapsto frak(D) \( bold(Y)_n \, mu \)$，分别从学习数据$cal(L)$和Y#sub[n];中用MLE$hat(mu)_(cal(L))^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$估计均值参数μ。然后我们使用该预测器$hat(mu)_(cal(L))^(upright("MLE"))$在$cal(T)$上经验性地评估(4.33)中的条件期望。所采用的理念是：我们在$cal(L)$上（样本内）学习一个模型，并在$cal(T)$上对该模型进行样本外检验，以考察它如何泛化到与Y性质相似的未观测变量$Y_t^dagger$，1 ≤ t ≤ T。定义4.24（样本内损失与样本外损失）。学习数据$cal(L) = { Y_1 \, dots.h \, Y_n }$上的样本内偏差损失由下式给出

#dmath($ frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright("MLE")) \) = 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h \( hat(mu)_(cal(L))^(upright("MLE")) \) + kappa (h \( hat(mu)_(cal(L))^(upright("MLE")) \)) #scale(x: 180%, y: 180%)[\)] \, $)

其中MLE$hat(mu)_(cal(L))^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$是在$cal(L)$上得到的。

预测器$hat(mu)_(cal(L))^(upright("MLE"))$在测试数据$cal(T) = { Y_1^dagger \, dots.h \, Y_T^dagger }$上的样本外偏差损失为

#dmath($ frak(D) \( cal(T) \, hat(mu)_(cal(L))^(upright("MLE")) \) = 2 / T sum_(t = 1)^T v_t^dagger / phi #scale(x: 180%, y: 180%)[\(] Y_t^dagger h (Y_t^dagger) - kappa (h (Y_t^dagger)) - Y_t^dagger h \( hat(mu)_(cal(L))^(upright("MLE")) \) + kappa (h \( hat(mu)_(cal(L))^(upright("MLE")) \)) #scale(x: 180%, y: 180%)[\)] \, $)

其中求和遍历测试样本$cal(T)$，其风险暴露为$v_1^dagger \, dots.h \, v_T^dagger > 0$。

对于MLE，我们最小化目标函数(4.9)，因此，样本内偏差损失$frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright("MLE")) \) = frak(D) \( bold(Y)_n \, hat(mu)^(upright("MLE")) \( bold(Y)_n \) \)$恰好对应于在学习数据$cal(L)$上达到的最小偏差损失(4.9)，即在使用MLE$hat(mu)_(cal(L))^(upright("MLE")) = hat(mu)^(upright("MLE")) \( bold(Y)_n \)$时。我们称之为样本内，是因为同一数据$cal(L)$既用于参数估计，又用于偏差损失计算。通常，该损失是有偏的，因为它使用了最优的（样本内）参数估计；我们也可参见下文第4.2.3节。

样本外损失$frak(D) \( cal(T) \, hat(mu)_(cal(L))^(upright("MLE")) \)$随后经验性地估计(4.32)中的内层期望。这是一个恰当的样本外分析，因为测试数据$cal(T)$与用于训练决策规则$hat(mu)_(cal(L))^(upright("MLE"))$的学习数据$cal(L)$不相交。注意，该样本外数值在以下意义上反映了(4.33)。我们有一个风险组合$\( Y_t^dagger \, v_t^dagger \)$，1 ≤ t ≤ T，并且(4.33)不仅反映了给定风险的偏差GL的计算，还反映了从组合中随机抽取风险。在这个意义上，(4.33)是对给定组合的平均，而该组合的描述也包含在概率$bb(P)_theta$中。

总结4.25。定义4.24给出了预测建模中进行模型学习和泛化分析的一般原则。即，基于两个不相交且独立的数据集$cal(L)$和$cal(T)$，我们分别在$cal(L)$上进行模型校准，并在$cal(T)$上分析（条件）GL（使用样本外损失）。为使这一概念有用，学习数据$cal(L)$和测试数据$cal(T)$必须足够相似，即理想情况下来自同一模型。

该方法并不估计期望偏差GL (4.32)中的外层期望，即它仅是在给定Y#sub[n];时对偏差GL的估计，参见(4.33)。

=== 4.2.2　交叉验证技术

在许多应用中，人们并非处于拥有两个足够大的数据集$cal(L)$和$cal(T)$可用于支持模型学习和样本外泛化分析的理想情形。也就是说，我们通常只有一个中等规模的数据集，我们称其为$cal(D)$。为了计算定义4.24中的对象，我们可以（随机）将该数据集划分为两个数据集，然后在此划分上计算样本内和样本外偏差损失。这种方法的缺点是，如果可用数据很少，则信息利用效率低下。在这种情况下，我们需要（几乎）全部数据用于学习。然而，我们仍然需要足够大的数据份额用于测试，以获得(4.33)的可靠偏差泛化损失估计。这种情况下经典的方法是使用交叉验证来估计样本外损失。其概念如下：

#numlist((
[
1\.
在所有可用数据$cal(L) = cal(D)$上执行模型学习和样本内损失计算$frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright("MLE")) \)$，也就是说，这部分不受选择测试数据$cal(T)$的影响，也不受交叉验证影响。
],
[
2\.
对于样本外偏差损失计算，以高效的方式迭代使用数据$cal(D)$，使得一部分数据用于模型学习，另一部分用于样本外泛化分析。这第二步（仅）用于估计在所有数据上学习得到的模型的偏差泛化损失。也就是说，对于预测，我们使用 MLE$hat(mu)_(cal(L) = cal(D))^(upright("MLE"))$，但样本外偏差损失则以不同方式使用这些数据进行估计。
]
,))

三种最常用的方法是留一交叉验证、K折交叉验证和分层K折交叉验证。我们简要描述这三种交叉验证方法。

==== 留一交叉验证

将所有可用数据记为$cal(D) = { Y_1 \, dots.h \, Y_n }$，并假设各分量之间相互独立。对于留一（loo）交叉验证，我们选择 1 ≤ i ≤ n，并定义学习数据的划分$cal(L)_(\( - i \)) = cal(D) \\ { Y_i }$和测试数据的划分$cal(T)_i = { Y_i }$。基于学习数据$cal(L)_(\( - i \))$，我们计算 MLE

#dmath($ hat(mu)^(\( - i \)) =^(upright("def.")) hat(mu)_(cal(L)^(\( - i \)))^(upright("MLE")) \, $)

其基于除观测 Y#sub[i]; 之外的所有数据。现在使用该观测进行样本外分析，并对所有 1 ≤ i ≤ n 取平均，得到留一交叉验证损失

#eqn("4.34", $ hat(frak(D))^(upright("loo")) & = & 1 / n sum_(i = 1)^n v_i / phi med frak(d) (Y_i \, hat(mu)^(\( - i \))) med = med 1 / n sum_(i = 1)^n frak(D) (cal(T)_i \, hat(mu)^(\( - i \))) \
 & = & 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (hat(mu)^(\( - i \))) + kappa (h (hat(mu)^(\( - i \)))) #scale(x: 180%, y: 180%)[\)] \, $)

其中$frak(D) \( cal(T)_i \, hat(mu)^(\( - i \)) \)$是在$cal(T)_i = { Y_i }$上使用预测器$hat(mu)^(\( - i \))$得到的（样本外）交叉验证损失。此留一交叉验证损失$hat(frak(D))^(upright("loo"))$现被用作样本外偏差损失$frak(D) \( cal(T) \, hat(mu)_(cal(L))^(upright("MLE")) \)$的估计。留一交叉验证使用全部数据$cal(D)$进行学习和测试，即数据$cal(D)$被划分为用于（部分）学习的学习集$cal(L)_(\( - i \))$和用于样本外泛化分析的测试集$cal(T)_i = { Y_i }$。对所有实例 1 ≤ i ≤ n 都这样做，样本外损失由所得平均交叉验证损失估计。这种平均不仅使我们能够按照定义4.24的精神将(4.34)理解为条件样本外损失；(4.34)中的外层经验平均还使其适用于根据(4.32)的期望偏差GL估计。

该经验偏差GL的方差由下式给出（若存在）

#dmath($ upright("Var")_theta (hat(frak(D))^(upright("loo"))) = 1 / n^2 med sum_(i = 1)^n sum_(j = 1)^n upright("Cov")_theta (v_i / phi frak(d) (Y_i \, hat(mu)^(\( - i \))) \, v_j / phi frak(d) (Y_j \, hat(mu)^(\( - j \)))) . $)

这些协方差恰好使用$cal(D) \\ { Y_i \, Y_j }$上的相同观测，因此估计量$hat(mu)^(\( - i \))$与$hat(mu)^(\( - j \))$之间存在强相关性。此外，留一交叉验证在计算上往往不可行，因为它需要拟合模型 n 次；在复杂模型和大型保险组合的情形下，这可能要求过高。我们将在第5.6节回到这一问题，在那里给出广义线性模型（GLM）内的广义交叉验证（GCV）损失近似。

==== K折交叉验证

选择固定整数 K ≥ 2，并将整个数据$cal(D)$随机划分为 K 个大小近似相等的互不相交子集（称为折）$cal(L)_1 \, dots.h \, cal(L)_K$。对于固定的 1 ≤ k ≤ K，学习数据随后由$cal(L)_(\[ - k \]) = cal(D) \\ cal(L)_k$定义，测试数据由$cal(T)_k = cal(L)_k$定义，见图4.2。基于学习数据$cal(L)_(\[ - k \])$，我们计算 MLE

#dmath($ hat(mu)^(\[ - k \]) =^(upright("def.")) hat(mu)_(cal(L)^(\[ - k \]))^(upright("MLE")) \, $)

其基于除$cal(T)_k$之外的全部数据。

// 图 4.2 CeTZ 重绘：K = 5 折交叉验证的 5 列划分示意（原图见 figures/fig_ch04_4_2.png）
#let cetz-kfold() = canvas({
  import draw: *
  let n = 5
  let w = 2.55
  let gap = 0.35
  let h = 7.0
  let rh = h / n
  let blue-fill = rgb("#d6d8f0")
  let blue-stroke = rgb("#2b2b66")
  let red-fill = rgb("#f8d7da")
  let red-stroke = rgb("#8b1a1a")
  for k in range(1, n + 1) {
    let x0 = (k - 1) * (w + gap)
    // 整列先铺学习集底色
    rect((x0, 0), (x0 + w, h), fill: blue-fill, stroke: 0.6pt + blue-stroke)
    // 第 k 折作为测试集，位于从上往下第 k 行
    let ty0 = h - k * rh
    let ty1 = h - (k - 1) * rh
    rect((x0, ty0), (x0 + w, ty1), fill: red-fill, stroke: 0.6pt + red-stroke)
    content((x0 + w / 2, (ty0 + ty1) / 2), text(size: 11pt)[$cal(T)_#k$])
    // 测试集上方与下方的学习集块分别标注
    if k > 1 {
      content((x0 + w / 2, (ty1 + h) / 2), text(size: 11pt)[$cal(L)_([-#k])$])
    }
    if k < n {
      content((x0 + w / 2, ty0 / 2), text(size: 11pt)[$cal(L)_([-#k])$])
    }
  }
})
#fig("4.2", [K = 5 时 K 折交叉验证的划分], [#cetz-kfold()])

这些观测现用于进行（样本外）交叉验证分析，并对所有 1 ≤ k ≤ K 取平均，得到 K 折交叉验证（CV）损失。

#eqn("4.35", $ hat(frak(D))^(upright("CV")) & = & 1 / K sum_(k = 1)^K frak(D) (cal(T)_k \, hat(mu)^(\[ - k \]))\
 & = & 1 / K sum_(k = 1)^K frac(1, \| cal(T)_k \|) sum_(Y_i in cal(T)_k) v_i / phi med frak(d) (Y_i \, hat(mu)^(\[ - k \])) \
 & approx & 1 / n sum_(k = 1)^K sum_(Y_i in cal(T)_k) v_i / phi med frak(d) (Y_i \, hat(mu)^(\[ - k \])) . $)

最后一步是一种近似，因为若 n 不是 K 的倍数，并非所有$cal(T)_k$都可能具有完全相同的样本量。我们不仅能够按照定义4.24的精神将(4.35)理解为条件样本外损失估计；(4.35)中的外层经验平均还使其适用于根据(4.32)的期望偏差GL估计。该经验偏差GL的方差由下式给出（若存在）

#dmath($ upright("Var")_theta (hat(frak(D))^(upright("CV"))) approx 1 / n^2 med sum_(k \, l = 1)^K sum_(Y_i in cal(T)_k) sum_(Y_j in cal(T)_l) upright("Cov")_theta (v_i / phi frak(d) (Y_i \, hat(mu)^(\[ - k \])) \, v_j / phi frak(d) (Y_j \, hat(mu)^(\[ - l \]))) . $)

通常，在应用中采用 K = 10 的 K 折交叉验证。

==== 分层 K 折交叉验证

上述K折交叉验证的一个缺点是，数据中可能出现两个异常值，并且这两个异常值属于同一子集$cal(L)_k$的概率为正。这可能会严重扭曲K折交叉验证，因为在这种情况下，子集$cal(L)_k$（1 ≤ k ≤ K）的质量不同。分层K折交叉验证旨在将异常值更均匀地分布到划分中。将观测值Y#sub[i];（1 ≤ i ≤ n）排序如下

#dmath($ Y_(\( 1 \)) gt.eq Y_(\( 2 \)) gt.eq dots.h gt.eq Y_(\( n \)) . $)

对于分层K折交叉验证，我们随机将K个最大索赔Y#sub[(1)];, …, Y#sub[(K)];分配（划分）到子集$cal(L)_k$（1 ≤ k ≤ K），然后随机将接下来的K个最大索赔Y#sub[(K+1)];, …, Y#sub[(2K)];划分到子集$cal(L)_k$（1 ≤ k ≤ K），依此类推。这意味着，例如，两个最大索赔不能落入同一集合$cal(L)_k$。然后使用这个分层划分$cal(L)_k$（1 ≤ k ≤ K）进行K折交叉验证。

#overview[总结4.26（交叉验证）。]

#bullist((
[
模型在学习数据集$cal(L)$上通过最小化关于μ的样本内偏差损失$frak(D) \( cal(L) \, mu \)$进行校准。这给出MLE$hat(mu)_(cal(L))^(upright("MLE"))$。
],
[
该模型的质量在与$cal(L)$不相交的测试数据$cal(T)$上评估，考虑相应的样本外偏差损失$frak(D) \( cal(T) \, hat(mu)_(cal(L))^(upright("MLE")) \)$。
],
[
如果没有可用的测试数据集$cal(T)$，我们执行（分层）K折交叉验证。这给出（分层）K折交叉验证损失$hat(frak(D))^(upright("CV"))$，它是对样本外偏差损失和期望偏差GL (4.32)的估计。
]
,))

例4.27（样本外偏差损失估计）。我们考虑一个使用泊松EDF模型的索赔次数示例。所使用的索赔次数N#sub[i];和风险暴露v#sub[i]; \> 0来自第 13.1 节清单13.2中给出的法国机动车保险数据。我们用泊松EDF模型对索赔频率Y#sub[i]; = N#sub[i];∕v#sub[i];建模，该模型对所有1 ≤ i ≤ n具有累积量函数$kappa \( theta \) = exp { theta }$和离散参数φ = 1。期望频率由$mu = bb(E)_theta \[ Y_i \] = kappa' \( theta \)$给出。此外，我们假设所有索赔次数N#sub[i];（1 ≤ i ≤ n）相互独立。这为我们提供了观测值的泊松偏差损失函数，见例4.12，

#dmath($ frak(D) \( bold(Y)_n \, mu \) med = med 1 / n sum_(i = 1)^n v_i frak(d) \( Y_i \, mu \) & = & 1 / n sum_(i = 1)^n 2 v_i (mu - Y_i - Y_i upright("log") (mu / Y_i))\
 & = & 1 / n sum_(i = 1)^n 2 (v_i mu - N_i - N_i upright("log") (frac(v_i mu, N_i))) med gt.eq med 0 \, $)

其中，对于Y#sub[i]; = 0，我们设定$frak(d) \( Y_i = 0 \, mu \) = 2 mu$。最小化关于μ的泊松偏差损失函数$frak(D) \( bold(Y)_n \, mu \)$，分别得到μ和θ = h(μ)的MLE。它由下式给出，见(3.24)，

#dmath($ hat(mu)^(upright("MLE")) = hat(mu)_(cal(L))^(upright("MLE")) = frac(sum_(i = 1)^n N_i, sum_(i = 1)^n v_i) = 7.36 % \, $)

对于学习数据集$cal(L) = { Y_1 \, dots.h \, Y_n }$。这为我们提供了$frak(D) \( bold(Y)_n \, hat(mu)_(cal(L))^(upright("MLE")) \) = frak(D) \( cal(L) \, hat(mu)_(cal(L))^(upright("MLE")) \) = 25.213 dot.op 10^(- 2)$的样本内泊松偏差损失。

由于我们没有测试数据$cal(T)$，我们探索十折交叉验证。因此，我们将整个数据随机划分为K = 10个不相交集合$cal(L)_1 \, dots.h \, cal(L)_10$，并按照(4.35)所述计算十折交叉验证损失。这给出$hat(frak(D))^(upright("CV")) = 25.213 dot.op 10^(- 2)$，因此，我们得到与样本内损失相同的值，这表明这里不存在样本内过拟合。这在齐次模型$lambda = bb(E)_theta \[ Y_i \]$中并不令人惊讶。我们还可以用$cal(T)_k = cal(L)_k$相应的经验标准差来量化该估计中的不确定性。

#eqn("4.36", $ sqrt(frac(1, K - 1) sum_(k = 1)^K (frak(D) (cal(T)_k \, hat(mu)^(\[ - k \])) - hat(frak(D))^(upright("CV")))^2) = 0.234 dot.op 10^(- 2) . $)

这表明数据中存在相当大的波动，因为对$hat(frak(D))^(upright("CV")) = 25.213 dot.op 10^(- 2)$的估计存在约 1% 的不确定性。这个例子到此结束，我们将在下文第 5.2.4 节再回到它。$square.filled.medium$

=== 4.2.3　赤池信息准则

以 GLs 和交叉验证为基础的样本外分析评估在未见数据上的预测性能。另一种模型选择方法是转而研究样本内损失，但对模型复杂度进行惩罚。赤池信息准则（AIC），参见 Akaike \[5\]，是遵循此类模型选择方法的最常用工具。应用 AIC 需要满足一组假设，本节将对此进行讨论；因此我们遵循 Künsch \[229\] 的讲义。

假设我们有来自某个（未知）密度 f 的独立随机变量 Y#sub[i];。假设我们有两个候选模型，其密度分别为 h#sub[θ]; 和 g#sub[𝜗];，我们希望从中为给定数据 Y#sub[n]; = (Y#sub[1];, …, Y#sub[n];) 选择较优者。这些密度 h#sub[θ]; 和 g#sub[𝜗]; 中的两个未知参数分别称为 θ 和 𝜗。我们既不假设两个模型 h#sub[θ]; 和 g#sub[𝜗]; 中的某一个包含真实模型 f，也不假设这两个模型嵌套。也就是说，f、h#sub[θ]; 和 g#sub[𝜗]; 是关于给定 σ-有限测度 ν 的相当一般的密度。

假设所考虑的两个模型各自都有唯一的 MLE $hat(theta)^(upright("MLE")) = hat(theta)^(upright("MLE")) \( bold(Y)_n \)$和$hat(theta.alt)^(upright("MLE")) = hat(theta.alt)^(upright("MLE")) \( bold(Y)_n \)$，二者基于相同的观测 Y#sub[n];。AIC \[5\] 表明，若满足下列条件，模型$h_(hat(theta)^(upright("MLE")))$应优先于模型$g_(hat(theta.alt)^(upright("MLE")))$：

#eqn("4.37", $ - 2 sum_(i = 1)^n upright("log") (h_(hat(theta)^(upright("MLE"))) \( Y_i \)) + 2 thin upright("dim") \( theta \) med < med - 2 sum_(i = 1)^n upright("log") (g_(hat(theta.alt)^(upright("MLE"))) \( Y_i \)) + 2 thin upright("dim") \( theta.alt \) \, $)

其中 dim(⋅) 表示相应参数的维数。因此，我们计算数据 Y#sub[n]; 在相应 MLE $hat(theta)^(upright("MLE"))$和$hat(theta.alt)^(upright("MLE"))$处的对数似然，并用参数个数对所得值进行惩罚，以校正模型复杂度。我们给出一些评注。

评注 4.28。

#bullist((
[
AIC 既不是用于度量泛化精度的样本内损失，也不是样本外损失，而是考虑带惩罚的对数似然。在某些假设下可以证明，渐近地最小化 AIC 等价于最小化留一交叉验证均方误差。
],
[
这两个带惩罚的对数似然必须在同一数据 Y#sub[n]; 上评估，并且需要考虑 MLE $hat(theta)^(upright("MLE"))$和$hat(theta.alt)^(upright("MLE"))$，因为 AIC 的论证依据是 MLE 的渐近正态性；否则，就没有数学依据说明为什么 (4.37) 应是一个合理的模型选择工具。
],
[
AIC 不要求（但允许）模型 h#sub[θ]; 和 g#sub[𝜗]; 嵌套，也不要求它们为高斯模型；它仅基于渐近正态性。我们在下文给出一个启发式论证。
],
[
对 (4.37) 的评估涉及对数似然的所有项，包括那些不依赖于参数 θ 和 𝜗 的项。
],
[
两个模型都应在相同单位下考虑数据 Y#sub[n];，即若 h#sub[θ]; 是 Y#sub[i]; 的密度，而 g#sub[𝜗]; 是 cY#sub[i]; 的密度，则 AIC 不适用。此时，必须进行变量变换，以确保两个密度在相同单位下考虑数据。我们通过一个高斯例子简要说明这一点。对已知方差 σ#super[2]; \> 0，选取 i.i.d. 观测$Y_i tilde.op cal(N) \( theta \, sigma^2 \)$。取 c \> 0，有$c Y_i tilde.op cal(N) \( theta.alt = c theta \, c^2 sigma^2 \)$。我们得到 MLE $hat(theta)^(upright("MLE")) = sum_(i = 1)^n Y_i \/ n$以及 MLE 处的对数似然$hat(theta)^(upright("MLE"))$。
#dmath($ sum_(i = 1)^n upright("log") (h_(hat(theta)^(upright("MLE"))) \( Y_i \)) = - n / 2 upright("log") \( 2 pi sigma^2 \) - sum_(i = 1)^n frac(1, 2 sigma^2) (Y_i - hat(theta)^(upright("MLE")))^2 . $)
在变换后的尺度上，我们有 MLE $hat(theta.alt)^(upright("MLE")) = sum_(i = 1)^n c Y_i \/ n = c hat(theta)^(upright("MLE"))$以及 MLE 处的对数似然$hat(theta.alt)^(upright("MLE"))$。
#dmath($ sum_(i = 1)^n upright("log") (g_(hat(theta.alt)^(upright("MLE"))) \( c Y_i \)) = - n / 2 upright("log") \( 2 pi c^2 sigma^2 \) - sum_(i = 1)^n frac(1, 2 c^2 sigma^2) (c Y_i - c hat(theta)^(upright("MLE")))^2 . $)
由此可得，两个对数似然相差 − nlog(c)，但我们只是在不同数据测量单位下考虑同一模型。当我们例如使用对数正态模型或在高斯模型中使用取对数后的数据时，同样如此。
]
,))

我们给出 AIC 的启发式论证。在例 3.10 中我们看到，MLE 是通过最小化从 h#sub[θ]; 到 Y#sub[n]; 的经验分布$hat(f)_n$的 KL 散度得到的。这促使我们也用 KL 散度比较由 MLE 估计的模型与真实模型，即我们考虑差值（假定这些密度定义在相同定义域上）

#eqn("4.38", $ D_(K L) (f mid(parallel) h_(hat(theta)^(upright("MLE")) \( dot.op \))) - D_(K L) (f mid(parallel) g_(hat(theta.alt)^(upright("MLE")) \( dot.op \))) & = integral log (frac(f \( y \), h_(hat(theta)^(upright("MLE")) \( y \)))) f \( y \) d nu \( y \) - integral log (frac(f \( y \), g_(hat(theta.alt)^(upright("MLE")) \( y \)))) f \( y \) d nu \( y \)\
 & = integral log (g_(hat(theta.alt)^(upright("MLE")) \( y \))) f \( y \) d nu \( y \) - integral log (h_(hat(theta)^(upright("MLE")) \( y \))) f \( y \) d nu \( y \) . $)

若该差值为负，则模型$h_(hat(theta)^(upright("MLE")))$应优先于模型$g_(hat(theta.alt)^(upright("MLE")))$，因为它在 KL 散度意义下更接近真实模型 f。因此，我们需要计算 (4.38) 中的两个积分。由于真实密度 f 未知，这两个积分需要估计。

作为初步尝试，我们利用观测 Y#sub[n]; 对右侧积分进行经验估计；例如，第一个积分估计为

#dmath($ 1 / n sum_(i = 1)^n upright("log") (g_(hat(theta.alt)^(upright("MLE"))) \( Y_i \)) . $)

然而，这将导致有偏估计，因为 MLE $hat(theta.alt)^(upright("MLE"))$恰好最大化该经验估计（作为 𝜗 的函数）。另一方面，(4.38) 中的积分可解释为独立随机变量 Y#sub[n];（用于 MLE）与积分中使用的 Y ∼ fdν 之间的样本外计算。该偏差源于在经验估计中独立性丧失。因此，我们需要对该估计进行偏差校正，以获得 KL 散度之差的一个合理估计。在以下假设下，该偏差校正渐近由 −dim(𝜗)∕n 给出：(1) 当 n →∞ 时渐近服从正态分布$cal(N) \( 0 \, Sigma \( theta.alt_0 \)^(- 1) \)$，其中 𝜗#sub[0]; 是使从 g#sub[𝜗]; 到 f 的 KL 散度最小化的参数；我们也可参见注 3.26。(2) 真实 f 足够接近$g_(theta.alt_0)$，使得得分$nabla_theta.alt upright("log") g_(theta.alt_0)$的$bb(E)_f$-协方差矩阵接近负的$bb(E)_f$-期望 Hessian $nabla_theta.alt^2 upright("log") g_(theta.alt_0)$；另见 (3.36) 及下文第 11.1.4 节。在这种情况下，Σ(𝜗#sub[0];) 近似对应于 Fisher 信息矩阵$cal(I)_1 \( theta.alt_0 \)$，且 AIC 得到论证。

这表明，如果两个模型都在同一组观测 Y#sub[n]; 下评估，模型需要使用 MLEs，并且渐近正态性需要成立，且其极限应使真实模型接近所选模型类 {h#sub[θ];;θ} 和 {g#sub[𝜗];;𝜗} 中的某个成员，则 AIC 适用。我们指出，这并不是能够证明 AIC 合理性的唯一设定，但其他设定本质上并无不同。

贝叶斯信息准则（BIC）与 AIC 类似，但处于贝叶斯语境中。BIC 表明，若下列条件成立，则应优先选择模型$h_(hat(theta)^(upright("MLE")))$而非模型$g_(hat(theta.alt)^(upright("MLE")))$：

#dmath($ - 2 sum_(i = 1)^n upright("log") (h_(hat(theta)^(upright("MLE"))) \( Y_i \)) + upright("log") \( n \) upright("dim") \( theta \) med < med - 2 sum_(i = 1)^n upright("log") (g_(hat(theta.alt)^(upright("MLE"))) \( Y_i \)) + upright("log") \( n \) upright("dim") \( theta.alt \) \, $)

其中 n 是用于模型拟合的 Y#sub[n]; 的样本量。BIC 由 Schwarz \[331\] 推导得到。因此，它也被称为 Schwarz 信息准则（SIC）。

== 4.3　自助法

自助法由 Efron \[115\] 和 Efron–Tibshirani \[118\] 提出。自助法用于从经验分布$hat(F)_n$或从估计模型$F \( dot.op \; hat(theta) \)$中模拟新数据。例如，这允许评估期望偏差 GL (4.32) 中的外层期望，而该期望需要 Y#sub[n]; 的数据模型。本节内容基于 Bühlmann–Mächler 的讲义 \[59, 第 5 章\]。

=== 4.3.1　非参数自助法模拟

假设我们有来自未知分布函数 F(⋅;θ) 的 i.i.d. 观测 Y#sub[1];, …, Y#sub[n];。基于这些观测 Y = (Y#sub[1];, …, Y#sub[n];)，我们选择一个决策规则$A : bb(Y) arrow.r bb(A) = bold(Theta) subset.eq bb(R)$，它为我们提供 θ 的一个估计量

#eqn("4.39", $ bold(Y) med mapsto med hat(theta) = A \( bold(Y) \) . $)

通常，决策规则 A(⋅) 是已知函数，我们希望确定参数估计量 (4.39) 作为（随机）观测 Y 的函数的分布性质。例如，对于任意可测集 C，我们可能想要计算

#eqn("4.40", $ bb(P)_theta [hat(theta) in C] = bb(P)_theta [A \( bold(Y) \) in C] = integral upright(bold(1))_({ A \( bold(y) \) in C }) d P \( bold(y) \; theta \) . $)

由于真实数据生成分布 Y#sub[i]; ∼ F(⋅;θ) 通常是未知的，因此$hat(theta)$的分布性质无法确定，也无法通过蒙特卡洛模拟确定。自助法背后的思想是近似 F(⋅;θ)。选择由 i.i.d. 观测 Y 给出的经验分布作为 F(⋅;θ) 的近似，见 (3.9)，

#dmath($ hat(F)_n \( y \) = 1 / n sum_(i = 1)^n upright(bold(1))_({ Y_i lt.eq y }) #h(2em) upright("对所有") y in bb(R) . $)

Glivenko–Cantelli 定理\[64, 159\] 告诉我们，经验分布$hat(F)_n$在 n →∞ 时几乎必然（a.s.）一致收敛于 F(⋅;θ)，因此在 n 较大时它应是 F(⋅;θ) 的良好近似。现在的想法是从经验分布$hat(F)_n$中进行模拟。



#algotitle([（非参数）自助法算法])

#numlist((
[
(1)
对 m = 1, …, M 重复
#numlist((
[
(a)
从$hat(F)_n$模拟 i.i.d. 观测$Y_1^(*) \, dots.h \, Y_n^(*)$（这些观测是通过从观测 Y#sub[1];、…、Y#sub[n]; 中有放回随机抽取获得的；我们将$bold(Y)^(*) = \( Y_1^(*) \, dots.h \, Y_n^(*) \)$的这种重抽样分布记为$bb(P)^(*) = bb(P)_(bold(Y))^(*)$）；
],
[
(b)
计算估计量$hat(theta)^(\( m * \)) = A \( bold(Y)^(*) \)$。
]
,))
],
[
(2)
返回$hat(theta)^(\( 1 * \)) \, dots.h \, hat(theta)^(\( M * \))$以及所得经验自助分布
#dmath($ hat(F)_M^(*) \( theta.alt \) = 1 / M sum_(m = 1)^M upright(bold(1))_({ hat(theta)^(\( m * \)) lt.eq theta.alt }) . $)
用于$hat(theta)$的估计分布。
]
,))



我们可以将经验自助分布$hat(F)_M^(*)$用作$hat(theta)$真实分布的估计，也就是说，我们估计并近似

#eqn("4.41", $ bb(P)_theta [hat(theta) in C] approx bb(P)_(hat(theta)) [hat(theta) in C] =^(upright("def.")) bb(P)_(bold(Y))^(*) [hat(theta)^(*) in C] approx 1 / M sum_(m = 1)^M upright(bold(1))_({ hat(theta)^(\( m * \)) in C }) \, $)

其中$bb(P)_(bold(Y))^(*)$对应于上述算法步骤 (1a) 的自助分布，且我们设定$hat(theta)^(*) = A \( bold(Y)^(*) \)$。该自助分布$bb(P)_(bold(Y))^(*)$由经验自助分布$hat(F)_M^(*)$进行经验近似，以研究$hat(theta)^(*)$。

注 4.29。

#bullist((
[
(4.41) 中近似的质量取决于观测 Y = (Y#sub[1];, …, Y#sub[n];) 的丰富程度，因为自助分布
#dmath($ bb(P)_(bold(Y))^(*) [hat(theta)^(*) in C] = bb(P)_(bold(Y) = bold(y))^(*) [hat(theta)^(*) in C] \, $)
取决于数据 Y 的实现 y，我们由此生成自助样本 Y#super[∗];。它还取决于 M 以及提供经验自助分布$hat(F)_M^(*)$的显式随机抽取$Y_i^(*)$。后一种不确定性可以得到控制，因为自助分布$bb(P)_(bold(Y))^(*)$对应于多项分布，并且当 M →∞ 时，Glivenko–Cantelli 定理\[64, 159\] 适用于$hat(F)_M^(*)$和$bb(P)_(bold(Y))^(*)$。前一种不确定性承自实现 Y = y，无法减小，因为我们无法丰富观测 Y。
],
[
经验自助分布$hat(F)_M^(*)$可用于估计 (4.39) 中给出的估计量$hat(theta)$的均值
#dmath($ hat(bb(E))_theta [hat(theta)] = bb(E)_(bold(Y))^(*) [hat(theta)^(*)] med approx med 1 / M sum_(m = 1)^M hat(theta)^(\( m * \)) \, $)
及其方差
#dmath($ hat(upright("Var"))_theta (hat(theta)) = upright("Var")_(bb(P)_(bold(Y))^(*)) (hat(theta)^(*)) med approx med frac(1, M - 1) sum_(m = 1)^M (hat(theta)^(\( m * \)) - 1 / M sum_(k = 1)^M hat(theta)^(\( k * \)))^2 . $)
],
[
上一项分别讨论了对自助均值和方差的近似。覆盖比率的自助区间需要谨慎处理，且存在不同版本。仅从$hat(F)_M^(*)$计算分位数的朴素做法往往效果不佳，可能还需考虑双重自助法之类的方法。
],
[
在 (4.39) 中，我们已假设所关注的量是参数 θ，但类似的考虑同样适用于估计 γ(θ) 的一般决策规则。
],
[
上文定义的自助法直接作用于观测 Y#sub[1];, …, Y#sub[n];，其基本假设是这些观测为 i.i.d.。若情形并非如此，可能首先需要对观测进行变换，例如，可以计算残差并假设这些残差为 i.i.d.。在更复杂的情形下，甚至可以放弃 i.i.d. 假设，代之以相同均值和方差假设，即假设所有残差相互独立、中心化且具有单位方差。这有时也称为残差自助法，它可能适用于下文将介绍的回归模型。因此，在后一种情形中，我们对每个观测 Y#sub[i];估计其均值$hat(mu)_i$和标准差$hat(sigma)_i$，例如使用所选 EDF 的方差函数。这样便可计算残差$hat(epsilon)_i = \( Y_i - hat(mu)_i \) \/ hat(sigma)_i$。对于残差自助法，我们从$hat(epsilon)_1 \, dots.h \, hat(epsilon)_n$中重抽样残差$hat(epsilon)_i^(*)$。由此得到自助观测
#dmath($ Y_i^(*) = hat(mu)_i + hat(sigma)_i hat(epsilon)_i^(*) . $)
Wu \[386\] 提出的野自助法还使用一个中心化且标准化的 i.i.d. 随机变量 V#sub[i];（它也独立于$hat(epsilon)_i^(*)$），将残差自助观测修正为
#dmath($ Y_i^(*) = hat(mu)_i + hat(sigma)_i V_i hat(epsilon)_i^(*) . $)
]
,))

若对所有$z in bb(R)$，当 n →∞ 时有如下依概率收敛，则称该自助法对$hat(theta)$是一致的

#dmath($ bb(P)_theta [sqrt(n) \( hat(theta) - theta \) lt.eq z] - bb(P)_(bold(Y))^(*) [sqrt(n) \( hat(theta)^(*) - hat(theta) \) lt.eq z] arrow.r^(upright("prob.")) 0 \, $)

量$hat(theta) = hat(theta)_n$和$hat(theta)^(*) = hat(theta)_n^(*)$依赖于观测 Y = Y#sub[n];（的大小 n）；需要依概率收敛，是因为 Y = Y#sub[n]; 是随机向量。假设$hat(theta)^(upright("MLE")) = hat(theta)$是满足定理 3.28 假设的 θ 的 MLE。于是我们得到渐近正态性，见 (3.30)，

#dmath($ sqrt(n) \( hat(theta) - theta \) arrow.r.double cal(N) (0 \, cal(I)_1 \( theta \)^(- 1)) #h(2em) upright("当 ") n arrow.r oo \, $)

其中 Fisher 信息为$cal(I)_1 \( theta \)$。自助法一致性则要求

#dmath($ sqrt(n) \( hat(theta)^(*) - hat(theta) \) arrow.r^(bb(P)^(*)) cal(N) (0 \, cal(I)_1 \( theta \)^(- 1)) #h(2em) upright("依概率成立，当 ") n arrow.r oo . $)

若$hat(theta)$渐近正态（当 n →∞）且底层数据 Y#sub[i]; 为 i.i.d.，则自助法一致性通常成立。此外，自助法一致性通常意味着方差和偏差估计具有相合性

#dmath($ frac("Var"_(bb(P)_Y^(*)) \( hat(theta)^(*) \), "Var"_theta \( hat(theta) \)) arrow.r^(upright("prob.")) 1 #h(2em) upright("且") #h(2em) frac(bb(E)_(bold(Y))^(*) \[ hat(theta)^(*) \] - hat(theta), bb(E)_theta \[ hat(theta) \] - theta) arrow.r^(upright("prob.")) 1 #h(2em) upright("当 ") n arrow.r oo . $)

更多信息及自助法置信区间，请参见 Bühlmann–Mächler \[59\] 讲义的第 5 章。

=== 4.3.2　参数自助法模拟

对于参数自助法，我们假设已知参数族$cal(F) = { F \( dot.op \; theta \) \; theta in bold(Theta) }$，i.i.d. 观测 Y#sub[1];, …, Y#sub[n]; ∼ F(⋅;θ) 由该参数族生成，只是参数 θ ∈ Θ 的具体选择未知。基于这些观测，我们为未知参数 θ ∈ Θ 构造估计量$hat(theta) = A \( bold(Y) \)$。



#algotitle([（参数）自助法算法])

#numlist((
[
(1)
对 m = 1, …, M 重复
#numlist((
[
(a)
从$F \( dot.op \; hat(theta) \)$模拟独立同分布观测值$Y_1^(*) \, dots.h \, Y_n^(*)$（我们将$bold(Y)^(*) = \( Y_1^(*) \, dots.h \, Y_n^(*) \)$的重抽样分布记为$bb(P)^(*) = bb(P)_(bold(Y))^(*)$）；
],
[
(b)
计算估计量$hat(theta)^(\( m * \)) = A \( bold(Y)^(*) \)$。
]
,))
],
[
(2)
返回$hat(theta)^(\( 1 * \)) \, dots.h \, hat(theta)^(\( M * \))$以及由此得到的经验自助分布
#dmath($ hat(F)_M^(*) \( theta.alt \) = 1 / M sum_(m = 1)^M upright(bold(1))_({ hat(theta)^(\( m * \)) lt.eq theta.alt }) . $)
]
,))



然后，我们类似于 (4.41) 估计并近似$hat(theta)$的分布，并且与非参数自助法相同的说明也适用。参数自助法的优点是，它可以通过从分布$F \( dot.op \; hat(theta) \)$中抽取新观测值来丰富数据。如果族$cal(F)$被错误设定，参数自助法就会出现不足，此时自助样本 Y#super[∗]; 将只能很差地描述真实数据 Y，例如，如果数据表现出过度离散，而所选择的族$cal(F)$不允许对这种过度离散进行建模。
