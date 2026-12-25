#import "../template.typ": *

= 第 6 章　贝叶斯方法、正则化与期望最大化

上一章重点讨论了 GLM 中回归参数的 MLE。或者，我们也可以在贝叶斯框架下处理参数估计问题。本章旨在讨论贝叶斯估计方法。这将引出 GLM 中的正则化概念。贝叶斯方法还用于期望最大化(EM)算法，以在不完全数据情形下进行 MLE。关于贝叶斯理论的文献，我们推荐 Gelman 等\[157\]、Congdon \[79\]、Robert \[319\]、Bühlmann–Gisler \[58\] 和 Gilks 等\[158\]。McGrayne \[266\] 对贝叶斯方法作了很好的历史性（非数学）综述。正则化在 Hastie 等\[184\] 的书中讨论，EM 算法的一个良好参考文献是 McLachlan–Krishnan \[267\]。

== 6.1　贝叶斯参数估计

贝叶斯估计量已在定义 3.6 中引入。假设观测 Y 具有相互独立的分量 Y#sub[i];，且可由具有连接函数 g 和回归参数$bold(beta) in bb(R)^(q + 1)$的 GLM 描述，即随机变量 Y#sub[i]; 的密度为

#dmath($ Y_i tilde.op^(upright("ind.")) f \( y \; bold(beta) \, bold(x)_i \, v_i \/ phi \) = exp {frac(y \( h compose g^(- 1) \) chevron.l bold(beta) \, bold(x)_i chevron.r - \( kappa compose h compose g^(- 1) \) chevron.l bold(beta) \, bold(x)_i chevron.r, phi \/ v_i) + a \( y \; v_i \/ phi \)} \, $)

其中典范连接为 h = (κ#super[′];)#super[−1];。在贝叶斯方法中，我们用参数空间$bb(R)^(q + 1)$上的先验分布#footnote[在贝叶斯论证中，分布与密度常被互换使用（且并不完全精确），而 π 的正确含义则留给读者判断。] π(β) 对回归参数 β 建模；并且 Y 各分量之间的独立性假设需要理解为在给定回归参数 β 的条件意义下成立。换言之，所有观测 Y#sub[i]; 共享同一个回归参数 β，而该参数本身由先验分布 π 建模。

Y 与 β 的联合密度由下式给出

#eqn("6.1", $ p \( bold(y) \, bold(beta) \) = (product_(i = 1)^n f \( y_i \; bold(beta) \, bold(x)_i \, v_i \/ phi \)) pi \( bold(beta) \) = exp {ell_(bold(Y) = bold(y)) \( bold(beta) \) + log pi \( bold(beta) \)} . $)

对于给定观测 Y，这使我们能够利用贝叶斯法则计算 β 的后验密度

#eqn("6.2", $ pi \( bold(beta) \| bold(Y) \) med = med frac(p \( bold(Y) \, bold(beta) \), integral p \( bold(Y) \, tilde(bold(beta)) \) d tilde(bold(beta))) med prop med (product_(i = 1)^n f \( Y_i \; bold(beta) \, bold(x)_i \, v_i \/ phi \)) pi \( bold(beta) \) \, $)

其中比例符号 ∝ 表示我们已略去不依赖于 β 的项。因此，后验密度 π(β|Y) 关于 β 的函数形式完全由联合密度 p(Y, β) 决定，剩余项是使其成为恰当概率分布的归一化项。在许多情形下，知道后验密度关于 β 的函数形式就足以进行贝叶斯参数估计，至少在数值上如此。我们将在下文给出一些参考文献。

β 的贝叶斯估计量由后验均值给出（假定其存在）

#dmath($ hat(bold(beta))^(upright(B a y e s)) = bb(E)_pi [bold(beta)\| bold(Y)] = integral bold(beta) med pi \( bold(beta) \| bold(Y) \) d nu \( bold(beta) \) . $)

如果我们想要计算一个新随机变量 Y#sub[n+1]; 的期望，该变量在给定 β 的条件下与 Y 独立，并服从与 Y 相同的 GLM，那么利用塔性质和条件独立性，我们可以直接计算#footnote[注意，对于给定的 β，我们将概率识别为$bb(P)_(bold(beta)) \[ dot.op \] = bb(P) \[ dot.op \| bold(beta) \]$。]

#dmath($ bb(E)_pi [Y_(n + 1)\| bold(Y)] &= bb(E)_pi [bb(E) [Y_(n + 1)\| bold(beta) \, bold(Y)]\| bold(Y)] med = med bb(E)_pi [bb(E) [Y_(n + 1)\| bold(beta)]\| bold(Y)]\
 &= bb(E)_pi [g^(- 1) chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r\| bold(Y)] med = med integral g^(- 1) chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r med pi \( bold(beta) \| bold(Y) \) d nu \( bold(beta) \) \, $)

假定该一阶矩存在，且 x#sub[n+1]; 是 Y#sub[n+1]; 的特征。我们看到，这一切都归结为对 (6.2) 中给出的后验密度 π(β|Y) 有足够显式的了解。

#envblock([注 6.1（条件 MSEP）], [
基于后验分布 π(β|Y) 可以确定的假设，我们可以分析 GL。在贝叶斯设定中，通常不计算定理 4.1 所描述的 MSEP，而是研究条件 MSEP，即恰好以收集到的信息 Y 为条件。也就是说，

#dmath($ bb(E)_pi [\( Y_(n + 1) - bb(E)_pi \[ Y_(n + 1) divides bold(Y) \] \)^2\| bold(Y)] & = "Var"_pi \( Y_(n + 1) divides bold(Y) \)\
 & = "Var"_pi \( bb(E) \[ Y_(n + 1) divides bold(beta) \, bold(Y) \] divides bold(Y) \) + bb(E)_pi \[ "Var" \( Y_(n + 1) divides bold(beta) \, bold(Y) \) divides bold(Y) \]\
 & = "Var"_pi (g^(- 1) \( chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r \)\| bold(Y)) + phi / v_(n + 1) bb(E)_pi [\( kappa'' compose h compose g^(- 1) \) chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r divides bold(Y)]\
 & = "Var"_pi (g^(- 1) \( chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r \)\| bold(Y)) + phi / v_(n + 1) bb(E)_pi [V \( g^(- 1) \( chevron.l bold(beta) \, bold(x)_(n + 1) chevron.r \) \)\| bold(Y)] \, $)

其中需要假设二阶矩存在。与定理 4.1 类似，第一项是估计方差（在贝叶斯设定下），第二项是平均过程方差（使用 EDF 方差函数 μ↦V (μ)）。
])

剩余的困难在于基于后验密度 (6.2) 计算 β 的函数的后验期望。在设计非常好的实验中，后验密度 π(β|Y) 可以显式确定，例如在具有所谓共轭先验的齐次 EDF 情形中，参见 Bühlmann–Gisler \[58\] 第 2 章。但在大多数情况下，后验分布没有闭式解。随着马尔可夫链蒙特卡洛 (MCMC) 方法、吉布斯采样、Metropolis–Hastings (MH) 算法\[185, 274\]、序贯蒙特卡洛 (SMC) 采样、非线性粒子滤波器以及哈密顿蒙特卡洛 (HMC) 算法等计算方法的出现，贝叶斯建模取得了重大进展。这些方法帮助我们在不同的建模设定下经验地近似后验密度 π(β|Y)。这些方法的共同点是，不需要显式知道 (6.2) 中的归一化常数，只需知道后验密度 π(β|Y) 关于 β 的函数形式即可。

关于 MCMC 方法（一般包括吉布斯采样和 MH 算法）的详细描述，我们参见 Gilks et al. \[158\]、Green \[169, 170\]、Johansen et al. \[199\]；SMC 采样和非线性粒子滤波器在 Del Moral et al. \[92, 93\]、Johansen–Evers \[199\]、Doucet–Johansen \[111\]、Creal \[85\] 和 Wüthrich \[389\] 中有所解释；HMC 算法在 Neal \[281\] 中描述。我们在此不介绍这些算法，但关于最常用算法的描述，我们参见 Wüthrich–Buser \[392\] 第 4.4 节。此处不介绍这些算法的原因是它们仍然面临维度灾难，这使得在大模型中对高维数据集使用贝叶斯方法变得困难；我们在下文第 11.6.3 节中再作简短讨论。

== 6.2　正则化

=== 6.2.1　最大后验估计量

在上一节中，我们提出使用 MCMC 方法近似给定 Y 时回归参数 β 的后验密度 π(β|Y)。贝叶斯 GLM 中的后验对数似然由下式给出，参见 (6.2)，

#dmath($ log pi \( bold(beta) \| bold(Y) \) & prop & ell_(bold(Y)) \( bold(beta) \) + log pi \( bold(beta) \)\
 & prop & sum_(i = 1)^n frac(Y_i \( h compose g^(- 1) \) chevron.l bold(beta) \, bold(x)_i chevron.r - \( kappa compose h compose g^(- 1) \) chevron.l bold(beta) \, bold(x)_i chevron.r, phi \/ v_i) + log pi \( bold(beta) \) . $)

与用于 MLE 的经典对数似然函数 ℓ#sub[Y];(β) 相比，存在一个额外的对数密度项$log pi \( bold(beta) \)$，它来自 β 的先验分布。因此，后验对数似然是数据 Y 的对数似然 ℓ#sub[Y];(β) 与回归参数 β 的先验对数密度$log pi \( bold(beta) \)$的平衡版本。我们将其解释为正则化，因为先验 π 平滑了观测 Y 的对数似然中的极端值。这促使采用所谓的最大后验（MAP）估计量来估计回归参数 β

#eqn("6.3", $ hat(bold(beta))^(upright("MAP")) = arg max_(bold(beta) in bb(R)^(q + 1)) log pi \( bold(beta) divides bold(Y) \) = arg max_(bold(beta) in bb(R)^(q + 1)) ell_(bold(Y)) \( bold(beta) \) + log pi \( bold(beta) \) . $)

这种 π 正则化（MAP）参数估计已广受欢迎，因为在合适的先验选择下，它是防止模型过拟合的有用工具。此外，在特定选择下，它能够进行参数选择。这在高维问题中尤其有用；参考文献可参见 Hastie et al. \[184\]。

π 的常见选择是来自某 p ≥ 1 的 L#super[p]; 范数的先验密度，即当 λ \> 0 时的$pi \( bold(beta) \) prop exp { - lambda parallel bold(beta) parallel zws_p^p }$。于是优化问题 (6.3) 变为

#dmath($ hat(bold(beta))^(upright("MAP")) = arg max_(bold(beta) in bb(R)^(q + 1)) ell_(bold(Y)) \( bold(beta) \) - lambda parallel bold(beta) parallel_p^p \, $)

对于固定的正则化参数 λ \> 0（也称为调优参数）。在实际应用中，我们应将截距参数$beta_0 in bb(R)$排除在正则化之外：若我们在 GLM 框架内使用典范连接，则具有平衡性质，该性质蕴含无偏性，见推论 5.7。若将 β#sub[0]; 包含在正则化项中，该性质就会丧失。为此，我们进行设定，并让正则化仅作用于这些分量

#eqn("6.4", $ hat(bold(beta))^(upright("MAP")) = hat(bold(beta))^(upright("MAP")) \( lambda \) = arg max_(bold(beta) in bb(R)^(q + 1)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda parallel bold(beta)_(-) parallel_p^p \, $)

我们还按样本量 n 进行缩放，以使调优参数 λ 的单位与样本量 n 无关。

#envblock([注记 6.2], [
#bullist((
[
正则化项$lambda parallel bold(beta)_(-) parallel zws_p^p$使回归参数 β#sub[−]; 的各分量接近零，因此，它通过让参数仅取适中的值来防止过拟合。参数值的量级由作为超参数的正则化参数 λ \> 0 控制。最优超参数通过交叉验证确定。
],
[
在 (6.4) 中，β#sub[−]; 的所有分量被同等对待。若 x 的特征分量处于不同尺度，这可能并不合适。这种不同尺度的问题可以通过将 x 的各分量缩放到单位尺度，或通过引入一个对角重要性矩阵 T = diag(t#sub[1];, …, t#sub[q];) 来解决，其中 t#sub[j]; \> 0 描述 x 各分量的尺度。这使我们能够正则化$parallel T^(- 1) bold(beta)_(-) parallel zws_p^p$而不是$parallel bold(beta)_(-) parallel zws_p^p$。因此，在后一种情况下，我们将 (6.4) 替换为加权版本
#dmath($ hat(bold(beta))^(upright("MAP")) = arg max_(bold(beta)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda sum_(j = 1)^q t_j^(- p) \| beta_j \|^p . $)
],
[
通常，特征具有自然的分组结构 x = (x#sub[0];, x#sub[1];, …, x#sub[K];)，例如，$bold(x)_k in { 0 \, 1 }^(q_k)$可表示具有 q#sub[k]; + 1 个水平的分类特征分量的哑变量编码。在这种情况下，正则化应同等作用于$bold(beta)_k in bb(R)^(q_k)$的所有分量（这些分量对应于 x#sub[k];），因为这些分量描述相同的系统性效应。Yuan–Lin \[398\] 针对此问题提出了如下形式的分组惩罚
#eqn("6.5", $ hat(bold(beta))^(upright("MAP")) = arg max_(bold(beta)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda sum_(k = 1)^K parallel bold(beta)_k parallel_2 . $)
这一提议导致稀疏性，即对于较大的正则化参数 λ，整个 β#sub[k]; 可能被（精确地）收缩为零；下文第 6.2.5 节将讨论这一点。我们还参考 Hastie 等人\[184\] 的第 4.3 节，并且 Devriendt 等人\[104\] 在精算文献中提出了这种方法。
],
[
正则化还有更多版本，例如，在融合 LASSO 方法中，我们确保一阶差分 β#sub[j]; − β#sub[j−1]; 保持较小。
]
,))
])

我们考虑正则化的动机受到贝叶斯理论的启发，但我们也可以从完全不同的角度出发，即可以考虑具有给定预算约束 c \> 0 的约束优化问题。也就是说，我们可以考虑

#eqn("6.6", $ arg max_(bold(beta) in bb(R)^(q + 1)) 1 / n ell_(bold(Y)) \( bold(beta) \) #h(2em) upright("满足约束 ") parallel bold(beta)_(-) parallel_p^p lt.eq c . $)

该优化问题可以用 Karush、Kuhn 和 Tucker（KKT）方法\[208, 228\] 处理。优化问题 (6.4) 通过拉格朗日对偶对应于约束优化问题 (6.6)。对于每个使 (6.6) 中的预算约束为紧的 c $parallel bold(beta)_(-) parallel zws_p^p = c$，都存在相应的正则化参数 λ = λ(c)；反过来，(6.4) 的解也是 (6.6) 在$c = parallel hat(bold(beta))_(-)^(upright(M A P)) \( lambda \) parallel zws_p^p$下的解。

=== 6.2.2　岭正则化与 LASSO 正则化

本节比较 p = 1, 2 的两种特殊情况，并在随后的第 6.2.3 节和第 6.2.4 节中讨论如何数值求解这两种情况。

#envblock([岭正则化 p = 2], [
对于 p = 2，(6.4) 中的先验分布 π 是中心高斯分布。这种 L#super[2]; 正则化称为岭正则化或 Tikhonov 正则化\[353\]，并且我们有

#eqn("6.7", $ hat(bold(beta))^(upright("ridge")) = hat(bold(beta))^(upright("ridge")) \( lambda \) = arg max_(bold(beta) in bb(R)^(q + 1)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda sum_(j = 1)^q beta_j^2 . $)
])

#envblock([LASSO 正则化 p = 1], [
对于 p = 1，(6.4) 中的先验分布 π 是拉普拉斯分布。这种 L#super[1]; 正则化称为 LASSO 正则化（最小绝对收缩和选择算子），参见 Tibshirani \[352\]，并且我们有

#eqn("6.8", $ hat(bold(beta))^(upright("LASSO")) = hat(bold(beta))^(upright("LASSO")) \( lambda \) = arg max_(bold(beta) in bb(R)^(q + 1)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda sum_(j = 1)^q \| beta_j \| . $)

LASSO 正则化的优点是它可以将（不重要的）回归分量精确收缩为零，即 LASSO 正则化可用于参数剔除和模型约简。这将在接下来的段落中讨论。
])

#envblock([岭正则化与 LASSO 正则化], [
岭正则化（p = 2）与 LASSO 正则化（p = 1）的表现截然不同。最好借助预算约束（6.6）的解释来理解这一点，这种解释能为我们提供良好的几何图示。关键在于，该侧约束所给出的是预算约束$parallel bold(beta)_(-) parallel zws_2^2 = sum_(j = 1)^q beta_j^2 lt.eq c$（平方欧几里得范数）或$parallel bold(beta)_(-) parallel zws_1 = sum_(j = 1)^q \| beta_j \| lt.eq c$（曼哈顿范数）。在图 6.1 中，我们图示了这两种情形：左侧显示二维情形下的蓝色欧几里得球，右侧显示相应的蓝色曼哈顿方形；该图类似于 Hastie 等\[184\] 中的图 2.2。

#fig("6.1", [预算约束下优化问题（6.6）的示意图：（左侧）p = 2（欧几里得范数）与（右侧）p = 1（曼哈顿范数）], [#image("../figures/fig_ch06_6_1.svg", width: 100%)])

无约束 MLE $hat(bold(beta))^(upright(M L E))$由图 6.1 中的红点表示。如果红点位于蓝色区域内，则预算约束不会成为紧约束。在图 6.1 中，红点（MLE）并不位于蓝色预算约束内，因此我们必须在 MLE 的最优性上作出折中。假设对数似然 β↦ℓ#sub[Y];(β) 是关于 β 的凹函数，则我们得到围绕 MLE $hat(bold(beta))^(upright(M L E))$的凸水平集 {β; ℓ#sub[Y];(β) ≥ γ#sub[0];}。使该水平集与蓝色预算约束相切的临界常数 γ#sub[0]; 恰好给出（6.6）的解；该解对应于图 6.1 中的黄点。岭正则化与 LASSO 正则化的关键差异在于，在后一种情形中，如果我们将预算约束 c 收缩到零，黄点最终会落在曼哈顿方形的角点上。换言之，当 c 较小或 λ 较大时，β 的某些分量会被精确地设为零；在图 6.1（右侧）中，在给定的预算约束 c 下，这种情况发生在$hat(bold(beta))^(upright(L A S S O))$的第一个分量上。在岭正则化中，除红点 MLE 的位置所涉及的特殊情形外，情况并非如此。因此，岭回归通常会使参数估计的各分量更小，而 LASSO 会将其中一些分量精确收缩到零（这也解释了 LASSO 这一名称的由来）。
])

#envblock([注记 6.3（弹性网）], [
LASSO 正则化在处理特征分量间的共线性时会遇到困难。特别是，当我们有一组高度相关的特征分量时，LASSO 无法进行分组选择，而是选择一个分量并忽略其余分量。另一方面，岭正则化可以处理这一问题。为此，Zou–Hastie \[409\] 提出了弹性网正则化，它使用组合正则化项

#dmath($ hat(bold(beta))^(upright("elastic net")) = arg max_(bold(beta) in bb(R)^(q + 1)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda [\( 1 - alpha \) parallel bold(beta) parallel_2^2 + alpha parallel bold(beta) parallel_1] \, $)

对某个 α ∈ (0, 1)。L#super[1]; 项带来稀疏性，二次项消除了对所选变量数量的限制，从而实现分组选择。在图 6.2 中，我们将弹性网正则化（橙色）与岭正则化和 LASSO 正则化（黑色和蓝色）进行比较。岭正则化给出光滑的严格凸边界（黑色），而 LASSO 给出的边界在角点处不可微（蓝色）。弹性网在角点处仍不可微，这是变量选择所需要的；同时，它在角点之间严格凸，这是分组所需要的。

#fig("6.2", [弹性网正则化], [#image("../figures/fig_ch06_6_2.svg", width: 76%)])
])

=== 6.2.3　岭回归

在本节中，我们更详细地讨论岭回归（p = 2），并给出一个示例。(6.7) 中的岭估计量$hat(bold(beta))^(upright(r i d g e))$通过求解得分方程得到

#eqn("6.9", $ tilde(s) \( bold(beta) \, bold(Y) \) = nabla_(bold(beta)) (ell_(bold(Y)) \( bold(beta) \) - n lambda parallel bold(beta)_(-) parallel_2^2) = frak(X)^top W \( bold(beta) \) bold(R) \( bold(Y) \, bold(beta) \) - 2 n lambda bold(beta)_(-) = 0 \, $)

注意，我们将截距 β#sub[0]; 排除在正则化之外（这里稍微滥用了记号），并且我们还参考命题 5.1。该优化问题的负期望 Hessian 矩阵由下式给出

#dmath($ cal(J) \( bold(beta) \) = - bb(E)_(bold(beta)) [nabla_(bold(beta))^2 (ell_(bold(Y)) \( bold(beta) \) - n lambda parallel bold(beta)_(-) parallel zws_2^2)] = cal(I) \( bold(beta) \) + 2 n lambda upright(d i a g) \( 0 \, 1 \, dots.h \, 1 \) med in med bb(R)^(\( q + 1 \) times \( q + 1 \)) \, $)

其中是未约束 MLE 问题的 Fisher 信息矩阵。这为我们提供了 t ≥ 0 时的 Fisher 评分更新，见 (5.13)，

#eqn("6.10", $ hat(bold(beta))^(\( t \)) med mapsto med hat(bold(beta))^(\( t + 1 \)) = hat(bold(beta))^(\( t \)) + cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) med tilde(s) \( hat(bold(beta))^(\( t \)) \, bold(Y) \) . $)

#envblock([引理 6.4], [
Fisher 评分更新 (6.10) 可以改写如下

#dmath($ hat(bold(beta))^(\( t \)) mapsto hat(bold(beta))^(\( t + 1 \)) = cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) frak(X)^top W \( hat(bold(beta))^(\( t \)) \) (frak(X) hat(bold(beta))^(\( t \)) + bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \)) . $)
])

#envblock([证明], [
直接计算可得

#dmath($ hat(bold(beta))^(\( t + 1 \)) & = hat(bold(beta))^(\( t \)) + cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) tilde(s) \( hat(bold(beta))^(\( t \)) \, bold(Y) \)\
 & = cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) (cal(J) \( hat(bold(beta))^(\( t \)) \) hat(bold(beta))^(\( t \)) + frak(X)^top W \( hat(bold(beta))^(\( t \)) \) bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \) - 2 n lambda hat(bold(beta))_(-)^(\( t \)))\
 & = cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) (cal(I) \( hat(bold(beta))^(\( t \)) \) hat(bold(beta))^(\( t \)) + frak(X)^top W \( hat(bold(beta))^(\( t \)) \) bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \))\
 & = cal(J) \( hat(bold(beta))^(\( t \)) \)^(- 1) frak(X)^top W \( hat(bold(beta))^(\( t \)) \) (frak(X) hat(bold(beta))^(\( t \)) + bold(R) \( bold(Y) \, hat(bold(beta))^(\( t \)) \)) . $)

这证明了该结论。□
])

引理 6.4 使我们能够拟合岭正则化 GLM。为了确定最优正则化参数 λ ≥ 0，可使用交叉验证；特别地，可使用广义交叉验证来获得高效的交叉验证方法，见 (5.67)。

#envblock([例 6.5（岭回归）], [
我们重新审视第5.3.7节的伽马索赔额示例，并选择模型 Gamma GLM1，见代码清单5.11。该示例不考虑任何分类特征，仅考虑连续特征。我们直接应用 Fisher 评分更新 (6.10)。#footnote[R 命令 glmnet \[142\] 可用于正则化最大似然估计，但当前版本不包含伽马分布。因此，我们实现了自己的例程。] 在此分析中，我们对设计矩阵的各列进行中心化和归一化（至单位方差）（编码截距的$frak(X)$初始列除外）。

图6.3（左）显示了所得样本内偏差损失随 λ \> 0 的变化。正则化参数 λ 使我们能够连续连接零模型（2.085）与模型 Gamma GLM1（1.717）的样本内偏差损失，见表5.13。图6.3（右）显示了回归参数估计$hat(beta)_j^(upright(r i d g e)) \( lambda \)$，1 ≤ j ≤ q = 8，随 λ \> 0 的变化。总体而言，它们会减小，因为随着 λ 增大，预算约束变得更紧；然而，各个参数不必是单调的，因为一个参数可能（更好地）补偿另一个参数的减小（通过特征分量之间的相关性）。

#fig("6.3", [模型 Gamma GLM1 中的岭正则化 MLE：（左）样本内偏差损失随正则化参数 λ \> 0 的变化；（右）所得的$hat(beta)_j^(upright(r i d g e)) \( lambda \)$，1 ≤ j ≤ q = 8], [#image("../figures/fig_ch06_6_3.svg", width: 100%)])

最后，我们需要选择最优正则化参数 λ \> 0。这通过交叉验证完成。我们采用广义交叉验证损失，见 (5.67)，而此岭正则化情形下的帽子矩阵由下式给出

#dmath($ H_lambda = W \( hat(bold(beta))^(upright("ridge")) \)^(1 \/ 2) frak(X) cal(J) \( hat(bold(beta))^(upright("ridge")) \)^(- 1) frak(X)^top W \( hat(bold(beta))^(upright("ridge")) \)^(1 \/ 2) . $)

与 (5.66) 不同，该帽子矩阵 H#sub[λ]; 不是投影；但我们需要在增广模型中工作，以获得投影性质（计入正则化部分）。

图6.4 绘制了广义交叉验证损失随 λ \> 0 的变化。我们观察到最小值出现在参数 λ = e#super[−9.4]; 处。所得广义交叉验证损失为 1.76742。这大于模型 Gamma GLM2 中得到的值，见表5.16，因此，与最优岭正则化的模型 GLM1 相比，我们仍更偏好模型 Gamma GLM2。注意，对于模型 Gamma GLM2，我们进行了变量选择，而岭回归只是总体上收缩回归参数。更多解释请参见下文的例6.8，该例考虑 LASSO 正则化。$square.filled.medium$

#fig("6.4", [广义交叉验证损失$hat(frak(D))^(upright(G C V)) \( lambda \)$随 λ \> 0 的变化], [#image("../figures/fig_ch06_6_4.svg", width: 76%)])
])

=== 6.2.4　LASSO 正则化

本节考虑 LASSO 正则化（p = 1）。由于预算约束的不可微性，它比岭正则化更具挑战性，见图6.1（右）。本节遵循 Hastie 等\[184\] 和 Parikh–Boyd \[292\] 的第2章与第5章。

==== 高斯情形

我们从具有单位方差 σ#super[2]; = 1 的同方差高斯模型开始。第一步，回归模型仅涉及一个特征分量 q = 1。因此，我们旨在求解 LASSO 优化

#dmath($ hat(bold(beta))^(upright("LASSO")) = arg max_(bold(beta) in bb(R)^2) - frac(1, 2 n) sum_(i = 1)^n \( Y_i - beta_0 - beta_1 x_i \)^2 - lambda \| beta_1 \| . $)

我们标准化观测值和特征 (Y#sub[i];, x#sub[i];)#sub[1≤i≤n];，使得我们有$sum_(i = 1)^n Y_i = 0$、$sum_(i = 1)^n x_i = 0$和$n^(- 1) sum_(i = 1)^n x_i^2 = 1$。这意味着我们可以省略截距参数 β#sub[0];，因为对于该标准化数据（以及任意$beta_1 in bb(R)$），最优截距满足

#eqn("6.11", $ hat(beta)_0 = 1 / n sum_(i = 1)^n Y_i - beta_1 x_i = 0 . $)

因此，不失一般性，我们假设本节中使用标准化数据，这给出优化问题（我们省略 β#sub[1]; 的下标，因为我们只有一个分量）

#eqn("6.12", $ hat(beta)^(upright("LASSO")) = hat(beta)^(upright("LASSO")) \( lambda \) = arg max_(beta in bb(R)) - frac(1, 2 n) sum_(i = 1)^n \( Y_i - beta x_i \)^2 - lambda \| beta \| . $)

困难在于正则化项在零点不可微。由于该项是凸的，我们可以用次梯度$frak(s)$来表示其导数。这给出得分

#dmath($ frac(partial, partial beta) (- frac(1, 2 n) sum_(i = 1)^n (Y_i - beta x_i)^2 - lambda \| beta \|) = 1 / n sum_(i = 1)^n (Y_i - beta x_i) x_i - lambda frak(s) = 1 / n chevron.l bold(Y) \, bold(x) chevron.r - beta - lambda frak(s) \, $)

其中第二步我们使用标准化$n^(- 1) sum_(i = 1)^n x_i^2 = 1$，〈Y, x〉 是标量积，并且我们考虑次梯度

#dmath($ frak(s) = frak(s) \( beta \) = cases(delim: "{", + 1 & quad upright(" 若 ") beta > 0 \,, - 1 & quad upright(" 若 ") beta < 0 \,, in \[ - 1 \, 1 \] & quad upright(" 否则") .) $)

由此，我们得到 β ≠ 0 时的得分方程

#dmath($ n^(- 1) chevron.l bold(Y) \, bold(x) chevron.r - beta - lambda s = n^(- 1) chevron.l bold(Y) \, bold(x) chevron.r - beta - "sign" \( beta \) lambda =^(!) 0 . $)

当 n#super[−1];〈Y, x〉 \> λ 时，该得分方程有恰当解$hat(beta) > 0$；当 n#super[−1];〈Y, x〉 \< −λ 时，它有恰当解$hat(beta) < 0$。在其他任何情况下，我们的最大化问题 (6.12) 有边界解$hat(beta) = 0$。

#overview[该解可用以下针对 λ ≥ 0 的软阈值算子表示]

#eqn("6.13", $ hat(beta)^(upright(L A S S O)) = cal(S)_lambda (n^(- 1) chevron.l bold(Y) \, bold(x) chevron.r) #h(2em) upright(" 满足 ") quad cal(S)_lambda \( x \) = upright(s i g n) \( x \) \( \| x \| - lambda \)_(+) . $)

图 6.5 展示了 λ = 4 时的该软阈值算子。

#fig("6.5", [λ = 4 时的软阈值算子$x mapsto cal(S)_lambda \( x \)$（红色虚线）], [#image("../figures/fig_ch06_6_5.svg", width: 76%)])

该方法可以推广到多个特征分量$bold(x) in bb(R)^q$。对所有 1 ≤ j ≤ q，我们标准化观测值和特征$sum_(i = 1)^n Y_i = 0$、$sum_(i = 1)^n x_(i \, j) = 0$和$n^(- 1) sum_(i = 1)^n x_(i \, j)^2 = 1$。这再次使我们能够去掉截距项并直接考虑

#dmath($ hat(bold(beta))^(upright("LASSO")) = hat(bold(beta))^(upright("LASSO")) \( lambda \) = arg max_(bold(beta) in bb(R)^q) - frac(1, 2 n) sum_(i = 1)^n (Y_i - sum_(j = 1)^q beta_j x_(i \, j))^2 - lambda parallel bold(beta) parallel_1 . $)

由于这是一个带有可分离（凸）惩罚项的凹（二次）最大化问题，我们可以应用循环坐标下降法，该方法迭代进行循环的逐坐标最大化直至收敛。因此，如果我们要在第 t 次迭代中最大化回归参数的第 j 个坐标，我们递归地考虑

#dmath($ hat(beta)_j^(\( t \)) = arg max_(beta_j in bb(R)) - frac(1, 2 n) sum_(i = 1)^n (Y_i - sum_(l = 1)^(j - 1) beta_l^(\( t \)) x_(i \, l) - sum_(l = j + 1)^q beta_l^(\( t - 1 \)) x_(i \, l) - beta_j x_(i \, j))^2 - lambda \| beta_j \| . $)

利用软阈值算子 (6.13)，我们求得最优解

#dmath($ hat(beta)_j^(\( t \)) = cal(S)_lambda (n^(- 1) ⟨bold(Y) - sum_(l = 1)^(j - 1) beta_l^(\( t \)) bold(x)_l - sum_(l = j + 1)^q beta_l^(\( t - 1 \)) bold(x)_l \, med bold(x)_j⟩) \, $)

对于 1 ≤ l ≤ q 的向量。迭代至收敛可得到给定正则化参数 λ \> 0 下的 LASSO 正则化估计量$hat(bold(beta))^(upright(L A S S O)) \( lambda \)$。

通常，我们希望针对多个 λ 值探索$hat(bold(beta))^(upright(L A S S O)) \( lambda \)$。为此，运行路径式循环坐标下降法。我们从 λ 的较大值开始，即定义

#dmath($ lambda^(upright(m a x)) = max_(1 lt.eq j lt.eq q) n^(- 1) lr(|chevron.l bold(Y) \, bold(x)_j chevron.r|) . $)

对于 λ ≥ λ#super[max];，有$hat(bold(beta))^(upright(L A S S O)) \( lambda \) = 0$，即得到零模型。路径式循环坐标下降法以 λ#sub[0]; = λ#super[max]; 时的该解为起点。下一步，略微减小 λ#sub[0];，并以$hat(bold(beta))^(upright(L A S S O)) \( lambda_0 \)$为起始值，针对这个略小的 λ#sub[1]; \< λ#sub[0]; 运行循环坐标下降算法直至收敛。随后对 λ#sub[t+1]; \< λ#sub[t];、t ≥ 0 迭代此过程，从而沿路径 (λ#sub[t];)#sub[t≥0]; 给出一系列 LASSO 正则化估计量$hat(bold(beta))^(upright(L A S S O)) \( lambda_t \)$。

进一步说明参见 Hastie 等\[184\] 的第 2.6 节。这涉及一般设计矩阵下的唯一性结论，也涉及 q \> n 的情形，即参数数量多于观测数量的情形。此外，Hastie 等\[184\] 的第 2.7 节给出了收敛结果的参考文献。至此结束高斯情形。

==== LASSO 正则化的梯度下降算法

在第 7.2.3 节中，我们将讨论用于网络拟合的梯度下降方法。本节给出关于梯度下降方法的初步考虑，因为这些方法也可用于在 GLMs 内拟合 LASSO 正则化参数（不同于高斯 GLMs）。注意，下文中我们进行符号切换，目标是极小化目标函数 g。

选择凸且可微函数$g : bb(R)^(q + 1) arrow.r bb(R)$。假设 g 的全局最小值能够达到，则在此凸设定下，$bold(beta)^(*) in bb(R)^(q + 1)$最优的充要条件是$nabla_(bold(beta)) g \( bold(beta) \) \| zws_(bold(beta) = bold(beta)^(*)) = 0$。梯度下降算法通过针对 t ≥ 0 迭代来找到该最优点

#eqn("6.14", $ bold(beta)^(\( t \)) med mapsto med bold(beta)^(\( t + 1 \)) = bold(beta)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \) \, $)

对于调节后的学习率 ϱ#sub[t+1]; \> 0。该算法由一阶 Taylor 展开启发，该展开在假设当前位置为 β 时确定目标函数 g 局部下降最大的方向，即

#dmath($ g \( tilde(bold(beta)) \) = g \( bold(beta) \) + nabla_(bold(beta)) g \( bold(beta) \)^top \( tilde(bold(beta)) - bold(beta) \) + o \( parallel tilde(bold(beta)) - bold(beta) parallel_2 \) #h(2em) upright("当 ") parallel tilde(bold(beta)) - bold(beta) parallel_2 arrow.r 0 . $)

梯度下降算法 (6.14) 在收敛时得到目标函数 g 的（无约束）最小值。诸如 (6.6) 的预算约束会产生凸约束$bold(beta) in cal(C) subset bb(R)^(q + 1)$。考虑这样的凸约束要求我们重新表述梯度下降算法 (6.14)。对于给定的学习率 ϱ#sub[t+1];，梯度下降步 (6.14) 也可通过求解关于 g 的如下线性化问题得到，其中对过大的梯度下降步采用欧氏平方距离惩罚项（岭正则化）。

#eqn("6.15", $ arg min_(bold(beta) in bb(R)^(q + 1)) {g \( bold(beta)^(\( t \)) \) + nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)^top \( bold(beta) - bold(beta)^(\( t \)) \) + frac(1, 2 𝜚_(t + 1)) parallel bold(beta) - bold(beta)^(\( t \)) parallel_2^2} . $)

该优化问题的解恰好给出梯度下降步 (6.14)。现在将其调整为针对凸约束$cal(C)$的约束梯度下降更新：

#eqn("6.16", $ bold(beta)^(\( t + 1 \)) = arg min_(bold(beta) in cal(C)) {g \( bold(beta)^(\( t \)) \) + nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)^top \( bold(beta) - bold(beta)^(\( t \)) \) + frac(1, 2 𝜚_(t + 1)) parallel bold(beta) - bold(beta)^(\( t \)) parallel_2^2} . $)

该约束凸优化问题的解可通过如下方式获得：首先，采取一个无约束梯度下降步 β#super[(t)];↦β#super[(t)]; − ϱ#sub[t+1];∇#sub[β]; g(β#super[(t)];)；其次，若该步不在凸集$cal(C)$内，则将其投影回$cal(C)$；图 6.6 对此进行了说明，且该方法称为投影梯度下降步（论证见下文引理 6.6）。因此，应用该投影梯度下降步的唯一困难在于找到一种有效方法，将无约束解 (6.14)–(6.15) 投影回凸约束集$cal(C)$。

#fig("6.6", [投影梯度下降步：首先，将 β#super[(t)]; 映射到 (6.15) 的无约束解 β#super[(t)]; − ϱ#sub[t+1];∇#sub[β]; g(β#super[(t)];)；其次，将该无约束解投影回凸集$cal(C)$，得到 β#super[(t+1)];；另见 Hastie et al. \[184\] 中的图 5.5。], [#image("../figures/fig_ch06_6_6.svg", width: 76%)])

假设凸约束集$cal(C)$由凸函数 h 表示（不一定可微）。为求解 (6.16) 并阐明投影梯度下降步的动机，我们使用 Hastie et al. \[184\] 第 5.3.3 节讨论的近端梯度法。近端梯度法有助于我们在投影梯度下降步中完成投影。对于$bold(z) in bb(R)^(q + 1)$，我们引入广义投影算子。

#eqn("6.17", $ "prox"_h \( bold(z) \) = arg min_(bold(beta) in bb(R)^(q + 1)) {1 / 2 parallel bold(z) - bold(beta) parallel_2^2 + h \( bold(beta) \)} . $)

该广义投影算子应解释为凸集$cal(C)$上的平方最小化问题$∥bold(z) - bold(beta)∥ zws_2^2 \/ 2$，其中该凸集由正则化项 h(β) 所描述的对偶拉格朗日形式表示。下述引理表明，广义投影算子求解的是 (6.16) 的拉格朗日形式。

#envblock([引理 6.6], [
假设凸约束$cal(C)$由凸函数 h 表示。广义投影算子求解

#eqn("6.18", $ bold(beta)^(\( t + 1 \)) & = "prox"_(𝜚_(t + 1) h) (bold(beta)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \))\
 & = arg min_(bold(beta) in bb(R)^(q + 1)) {g \( bold(beta)^(\( t \)) \) + nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)^top \( bold(beta) - bold(beta)^(\( t \)) \) + frac(1, 2 𝜚_(t + 1)) parallel bold(beta) - bold(beta)^(\( t \)) parallel_2^2 + h \( bold(beta) \)} . $)
])

#envblock([引理 6.6 的证明], [
只需考虑以下计算

#dmath($ & 1 / 2 ∥bold(beta)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \) - bold(beta)∥_2^2 + 𝜚_(t + 1) h \( bold(beta) \)\
 & = 1 / 2 𝜚_(t + 1)^2 ∥nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)∥_2^2 - 𝜚_(t + 1) ⟨nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \) \, bold(beta)^(\( t \)) - bold(beta)⟩ + 1 / 2 ∥bold(beta)^(\( t \)) - bold(beta)∥_2^2 + 𝜚_(t + 1) h \( bold(beta) \)\
 & = 1 / 2 𝜚_(t + 1)^2 ∥nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)∥_2^2 + 𝜚_(t + 1) (nabla_(bold(beta)) g \( bold(beta)^(\( t \)) \)^top \( bold(beta) - bold(beta)^(\( t \)) \) + frac(1, 2 𝜚_(t + 1)) parallel bold(beta)^(\( t \)) - bold(beta) parallel_2^2 + h \( bold(beta) \)) . $)

若忽略所有与 β 无关的项，这正是（圆括号内的）正确目标函数。这就证明了该引理。□
])

因此，为求解约束优化问题 (6.16)，我们将其化为对偶拉格朗日形式 (6.18)。然后，我们将广义投影算子应用于无约束解，以求得约束解，见引理 6.6。若我们能显式计算广义投影算子 prox#sub[h];(⋅)，该方法就会成功。

#envblock([引理 6.7], [
对于 LASSO 约束 h(β) = λ∥β#sub[−];∥#sub[1];，广义投影算子 (6.17) 满足

#dmath($ "prox"_h \( bold(z) \) = cal(S)_lambda^(upright("LASSO")) \( bold(z) \) =^(upright("def.")) (z_0 \, "sign" \( z_1 \) \( \| z_1 \| - lambda \)_(+) \, dots.h \, "sign" \( z_q \) \( \| z_q \| - lambda \)_(+))^top \, $)

对于$bold(z) in bb(R)^(q + 1)$。
])

#envblock([引理 6.7 的证明], [
我们需要求解函数 β↦h(β)=λ∥β#sub[−];∥#sub[1];

#dmath($ "prox"_(lambda parallel dot.op parallel_1) \( bold(z) \) = arg min_(bold(beta) in bb(R)^(q + 1)) {1 / 2 parallel bold(z) - bold(beta) parallel_2^2 + lambda parallel bold(beta) parallel_1} = arg min_(bold(beta) in bb(R)^(q + 1)) {1 / 2 sum_(j = 0)^q \( z_j - beta_j \)^2 + lambda sum_(j = 1)^q \| beta_j \|} $)

该问题解耦为 q+1 个独立的优化问题。第一个由 β#sub[0];=z#sub[0]; 求解，其余由软阈值算子 (6.13) 求解。证明完毕。□
])

我们得出结论，对于（凸）LASSO 约束$cal(C) = { bold(beta) \; parallel bold(beta)_(-) parallel zws_1 lt.eq c }$，约束优化问题 (6.16) 被转化为引理 6.6 的对偶拉格朗日形式 (6.18)，其中 h(β)=λ∥β#sub[−];∥#sub[1];，λ=λ(c) 取适当值。随后，LASSO 正则化参数估计的求解方式是：先执行无约束梯度下降步骤 β#super[(t)];↦β#super[(t)];−ϱ#sub[t+1];∇#sub[β];g(β#super[(t)];)，再利用引理 6.7 的广义投影算子将该更新参数投影回$cal(C)$，其中 h(β)=ϱ#sub[t+1];λ∥β#sub[−];∥#sub[1];。

#block(breakable: false, align(center, image("../figures/fig_ch06_x01.svg", width: 100%)))

若梯度 ∇#sub[β];g(⋅) 是 Lipschitz 连续的，且 Lipschitz 常数 L\>0，则近端梯度下降算法在固定步长 0\<ϱ=ϱ#sub[t+1];≤L 下将以 O(1∕t) 的速率收敛，参见 Parikh–Boyd \[292\] 第 4.2 节。

#envblock([例 6.8（LASSO 回归）], [
我们重访例 6.5，该例使用模型 Gamma GLM1 进行索赔额建模。为将近端梯度下降算法应用于 LASSO 正则化，需要计算负对数似然的梯度。在采用对数连接的 Gamma 情形下，其由下式给出，参见例 5.5，

#dmath($ - nabla_(bold(beta)) ell_(bold(Y)) \( bold(beta) \) & = - frak(X)^top W \( bold(beta) \) bold(R) \( bold(Y) \, bold(beta) \)\
 & = - frak(X)^top "diag" (n_1 / phi \, dots.h \, n_m / phi) (Y_1 / mu_1 - 1 \, dots.h \, Y_m / mu_m - 1)^top \, $)

其中$m in bb(N)$为有索赔的保单数，且$mu_i = mu_i \( bold(beta) \) = exp chevron.l bold(beta) \, bold(x)_i chevron.r$。我们令 φ=1，因为该常数可以并入学习率 ϱ#sub[t+1];。

我们自己实现了近端梯度下降算法，使用正则化参数 λ\>0 的等距网格、固定学习率 ϱ#sub[t+1];=0.05 和归一化特征。由于这一做法相当直接穷举，图 6.7 中呈现的结果看起来有些起伏。这些结果应与图 6.3 比较。我们看到，与岭正则化不同，在 LASSO 正则化中较不重要的回归参数会被精确收缩到零。下面给出参数被收缩到零的顺序：β#sub[1];（OwnerAge）、β#sub[4];（RiskClass）、β#sub[6];（VehAge#super[2];）、β#sub[8];（BonusClass）、β#sub[7];（GenderMale）、β#sub[2];（OwnerAge#super[2];）、β#sub[3];（AreaGLM）和 β#sub[5];（VehAge）。鉴于清单 5.11，这一顺序似乎有些出人意料。造成这一出人意料的顺序的原因是我们在此对特征进行了分组，显然这些特征应联合考虑。特别是，我们首先剔除 OwnerAge，因为这也可由 OwnerAge#super[2]; 部分解释，因此我们不应将这两个变量单独处理。意识到这一弱点，支持了清单 5.11 中 Wald 检验所得出的结论，我们将在下文例 6.10 中再讨论这一点。

#fig("6.7", [模型 Gamma GLM1 中 LASSO 正则化 MLEs：（左）样本内损失随正则化参数 λ\>0 的变化；（右）所得的$hat(beta)_j^(upright(L A S S O)) \( lambda \)$，其中 1≤j≤q], [#image("../figures/fig_ch06_6_7.svg", width: 100%)])

$square.filled.medium$
])

==== 神谕性质

一个有趣的问题是，所选正则化是否满足所谓的 oracle 性质。为简单起见，我们假设在归一化高斯情形下工作，这使我们能够排除截距 β#sub[0];，见 (6.11)。因此，我们使用回归参数$bold(beta) in bb(R)^q$。假设存在一个可由（真实）回归参数$bold(beta)^(*) in bb(R)^q$描述的真实数据模型。记$cal(A)^(*) = { j in { 1 \, dots.h \, q } \; beta_j^(*) eq.not 0 }$为$bold(x) in bb(R)^q$中决定真实回归函数的特征分量集合，并假设$\| cal(A)^(*) \| < q$。记$hat(bold(beta))_n \( lambda \)$为在给定正则化参数 λ ≥ 0 且基于样本量为 n 的独立同分布数据时，通过正则化 MAP 估计得到的参数估计。我们称$\( hat(bold(beta))_n \( lambda_n \) \)_(n in bb(N))$满足 oracle 性质，如果存在正则化参数 λ#sub[n]; ≥ 0 的序列$\( lambda_n \)_(n in bb(N))$，使得

#eqn("6.19", $ lim_(n arrow.r oo) bb(P) \[ hat(cal(A))_n = cal(A)^(*) \] &= 1 \, $)

#eqn("6.20", $ sqrt(n) (hat(bold(beta))_(n \, A^(*)) \( lambda_n \) - bold(beta)_(A^(*))^(*)) arrow.r.double cal(N) (0 \, cal(I)_(A^(*))^(- 1)) #h(2em) upright("当 ") n arrow.r oo \, $)

其中$hat(cal(A))_n = { j in { 1 \, dots.h \, q } \; \( hat(bold(beta))_n \( lambda_n \) \)_j eq.not 0 }$，$bold(beta)_(cal(A))$仅考虑$cal(A) subset { 1 \, dots.h \, q }$中的分量，且$cal(I)_(cal(A)^(*))$是真实特征分量上的 Fisher 信息矩阵。第一个 oracle 性质 (6.19) 告诉我们，渐近地我们选择了正确的特征分量；第二个 oracle 性质 (6.20) 告诉我们具有渐近正态性，特别是对正确特征分量的相合性。

Zou \[408\] 指出，LASSO 正则化一般而言不满足 oracle 性质。LASSO 正则化可以执行变量选择，然而，正如 Zou \[408\] 所论证的，存在相合性被违反的情形，因此 oracle 性质一般而言不能成立。因此，Zou \[408\] 提出了一种自适应 LASSO 正则化方法。另外，Fan–Li \[124\] 引入了平滑裁剪绝对偏差 (SCAD) 正则化，它是一种具有 oracle 性质的非凸正则化。β 的 SCAD 正则化通过惩罚得到

#dmath($ J_lambda \( bold(beta) \) = sum_(j = 1)^q lambda \| beta_j \| upright(bold(1))_({ \| beta_j \| lt.eq lambda }) - frac(\| beta_j \|^2 - 2 a lambda \| beta_j \| + lambda^2, 2 \( a - 1 \)) upright(bold(1))_({ lambda < \| beta_j \| lt.eq a lambda }) + frac(\( a + 1 \) lambda^2, 2) upright(bold(1))_({ \| beta_j \| > a lambda }) \, $)

其中超参数 a \> 2。该函数连续且可微，但在 β#sub[j]; = 0 处除外；对于 β \> 0，其偏导数为

#dmath($ lambda (upright(bold(1))_({ beta lt.eq lambda }) + frac(\( a lambda - beta \)_(+), lambda \( a - 1 \)) upright(bold(1))_({ beta > lambda })) . $)

因此，对于 0 \< β ≤ λ，我们有恒定的类 LASSO 斜率 λ \> 0，将某些分量精确收缩至零。对于 β \> aλ，斜率为 0，从而去除正则化，并在两种情形之间拼接。SCAD 正则化的阈值算子由下式给出，见 Fan–Li \[124\]：

#dmath($ cal(S)_lambda^(upright(S C A D)) \( x \) = cases(delim: "{", upright(s i g n) \( x \) \( \| x \| - lambda \)_(+) & upright("对所有 ") \| x \| lt.eq 2 lambda \,, frac(\( a - 1 \) x - upright(s i g n) \( x \) a lambda, a - 2) & upright("对所有 ") 2 lambda < \| x \| lt.eq a lambda \,, x & upright("对所有 ") \| x \| > a lambda .) $)

图 6.8 比较了 LASSO 与 SCAD 的两种阈值算子。

#fig("6.8", [（左）λ = 4 时 LASSO 软阈值算子$x mapsto cal(S)_lambda \( x \)$（红色点线），（右）λ = 4 且 a = 3 时 SCAD 阈值算子$x mapsto cal(S)_lambda^(upright(S C A D)) \( x \)$], [#image("../figures/fig_ch06_6_8.svg", width: 100%)])

另外，我们建议在第一步中使用 LASSO 正则化进行变量选择。由于所得的 LASSO 正则化估计量可能不相合，应当探索第二个回归步骤，在该步骤中对 LASSO 选出的分量使用无惩罚回归模型；我们也可参考 Lee 等\[237\]。

=== 6.2.5　分组 LASSO 正则化

在例 6.8 中我们已经看到，如果特征分量内存在自然分组，则应同时处理这些分组。假设我们有一个分组结构 x = (x#sub[0];, x#sub[1];, …, x#sub[K];)，其分组为$bold(x)_k in bb(R)^(q_k)$，这些分组应同时处理。这促使了 Yuan–Lin \[398\] 提出的分组惩罚，见 (6.5)，

#eqn("6.21", $ hat(bold(beta))^(upright("group")) = hat(bold(beta))^(upright("group")) \( lambda \) = arg max_(bold(beta) = \( beta_0 \, bold(beta)_1 \, dots.h \, bold(beta)_K \)) 1 / n ell_(bold(Y)) \( bold(beta) \) - lambda sum_(k = 1)^K parallel bold(beta)_k parallel_2 \, $)

其中假设线性预测项具有分组结构，从而给出

#dmath($ bold(x) med mapsto med eta \( bold(x) \) = chevron.l bold(beta) \, bold(x) chevron.r = beta_0 + sum_(k = 1)^K chevron.l bold(beta)_k \, bold(x)_k chevron.r . $)

LASSO 正则化是这种分组正则化的一个特例，即，如果所有分组 1 ≤ k ≤ K 都只包含单个分量，也就是 K = q，则我们有$hat(bold(beta))^(upright(g r o u p)) = hat(bold(beta))^(upright(L A S S O))$。

(6.21) 中的边约束是凸的，优化问题 (6.21) 仍可由近端梯度下降算法求解。也就是说，鉴于引理 6.6，唯一的困难在于计算正则化项$h \( bold(beta) \) = lambda sum_(k = 1)^K parallel bold(beta)_k parallel zws_2$的广义投影算子。因此，我们需要求解 z = (z#sub[0];, z#sub[1];, …, z#sub[K];)，$bold(z)_k in bb(R)^(q_k)$，

#dmath($ "prox"_h \( bold(z) \) & = arg min_(bold(beta) = \( beta_0 \, bold(beta)_1 \, dots.h \, bold(beta)_K \)) {1 / 2 parallel bold(z) - bold(beta) parallel_2^2 + lambda sum_(k = 1)^K parallel bold(beta)_k parallel_2}\
 & = (z_0 \, (arg min_(bold(beta)_k in bb(R)^(q_k)) {1 / 2 parallel bold(z)_k - bold(beta)_k parallel_2^2 + lambda parallel bold(beta)_k parallel_2})_(1 lt.eq k lt.eq K)) . $)

后者表明该问题可解耦为 K 个独立问题。因此，我们需要对所有 1 ≤ k ≤ K 求解优化问题

#dmath($ arg min_(bold(beta)_k in bb(R)^(q_k)) {1 / 2 parallel bold(z)_k - bold(beta)_k parallel_2^2 + lambda parallel bold(beta)_k parallel_2} . $)

#envblock([引理 6.9], [
对于$bold(z)_k in bb(R)^(q_k)$，分组 LASSO 广义软阈值算子满足

#dmath($ cal(S)_lambda^(q_k) \( bold(z)_k \) = arg min_(bold(beta)_k in bb(R)^(q_k)) {1 / 2 parallel bold(z)_k - bold(beta)_k parallel_2^2 + lambda parallel bold(beta)_k parallel_2} = bold(z)_k (1 - frac(lambda, parallel bold(z)_k parallel_2))_(+) in bb(R)^(q_k) \, $)

并且对于$h \( bold(beta) \) = lambda sum_(k = 1)^K parallel bold(beta)_k parallel zws_2$的广义投影算子，我们有

#dmath($ "prox"_h \( bold(z) \) = cal(S)_lambda^(upright("group")) \( bold(z) \) =^(upright("def.")) (z_0 \, cal(S)_lambda^(q_1) \( bold(z)_1 \) \, dots.h \, cal(S)_lambda^(q_K) \( bold(z)_K \)) \, $)

对于 z = (z#sub[0];, z#sub[1];, …, z#sub[K];)，其中$bold(z)_k in bb(R)^(q_k)$。
])

#envblock([证明], [
我们证明该引理。第一步，我们有

#dmath($ arg min_(bold(beta)_k) {1 / 2 parallel bold(z)_k - bold(beta)_k parallel_2^2 + lambda parallel bold(beta)_k parallel_2} = arg min_(bold(beta)_k = 𝜚 bold(z)_k \/ parallel bold(z)_k parallel_2 \, med 𝜚 gt.eq 0) {1 / 2 parallel bold(z)_k parallel_2^2 (1 - frac(𝜚, parallel bold(z)_k parallel_2))^2 + lambda 𝜚} \, $)

这是因为当 z#sub[k]; 和 β#sub[k]; 指向相同方向时，平方距离$∥bold(z)_k - bold(beta)_k∥ zws_2^2 = ∥bold(z)_k∥ zws_2^2 - 2 chevron.l bold(z)_k \, bold(beta)_k chevron.r + ∥bold(beta)_k∥ zws_2^2$达到最小。因此，仍需在 ϱ ≥ 0 下对目标函数进行最小化。一阶导数由下式给出

#dmath($ frac(partial, partial 𝜚) (1 / 2 ∥bold(z)_k∥ zws_2^2 (1 - frac(𝜚, parallel bold(z)_k parallel zws_2))^2 + lambda 𝜚) = - ∥bold(z)_k∥ zws_2 (1 - frac(𝜚, parallel bold(z)_k parallel zws_2)) + lambda = lambda - ∥bold(z)_k∥ zws_2 + 𝜚 . $)

若$∥bold(z)_k∥ zws_2 > lambda$，则有$𝜚 = ∥bold(z)_k∥ zws_2 - lambda > 0$；否则需设 ϱ = 0。这意味着

#dmath($ cal(S)_lambda^(q_k) \( bold(z)_k \) = (∥bold(z)_k∥ zws_2 - lambda)_(+) thin bold(z)_k \/ parallel bold(z)_k parallel zws_2 . $)

至此证明完毕。□
])

#block(breakable: false, align(center, image("../figures/fig_ch06_x02.svg", width: 100%)))

#envblock([例 6.10（分组 LASSO 回归）], [
我们重新审视例 6.8，该例使用模型 Gamma GLM1 进行索赔额建模。这次我们将变量 OwnerAge 和 OwnerAge#super[2];（β#sub[1];，β#sub[2];）以及 VehAge 和 VehAge#super[2];（β#sub[5];，β#sub[6];）分组。结果见图 6.9。

#fig("6.9", [模型 Gamma GLM1 中分组 LASSO 正则化 MLE：左侧为样本内损失作为正则化参数 λ \> 0 的函数，右侧为 1 ≤ j ≤ q 时所得的$hat(beta)_j^(upright(g r o u p)) \( lambda \)$], [#image("../figures/fig_ch06_6_9.svg", width: 100%)])

参数被正则化至零的顺序为：β#sub[4];（RiskClass）、β#sub[8];（BonusClass）、β#sub[7];（GenderMale）、（β#sub[1];，β#sub[2];）（OwnerAge，OwnerAge#super[2];）、β#sub[3];（AreaGLM）以及（β#sub[5];，β#sub[6];）（VehAge，VehAge#super[2];）。这一顺序现在更多地反映了由清单 5.11 的 Wald 统计量所得到的变量重要性，并表明为确定分组特征的重要性，应对其进行联合正则化。$square.filled.medium$
])

== 6.3　期望最大化算法

=== 6.3.1　混合分布

在许多应用问题中，并不存在一个简单的现成分布适合对观测值的整个范围进行建模。可以设想索赔额建模，其范围可能从小额索赔到非常大额索赔；数据的主体可能看起来像，比如服从伽马分布，但数据的尾部却呈正则变化。另一个相关问题是，索赔可能来自不同的保险保单模块。例如，在财产保险中，可以在同一张保险保单上承保水损、火灾、玻璃和盗窃索赔，而有关索赔类型的特征信息未必总是可得。在这种情况下，选择不同分布的混合或复合看起来很有吸引力。本节我们重点讨论混合分布。

选择一个大于 1 的固定整数 K，并定义排除边缘的 (K − 1) 单位单纯形为

#eqn("6.22", $ Delta_K = {bold(p) in \( 0 \, 1 \)^K \; med sum_(k = 1)^K p_k = 1} . $)

Δ#sub[K]; 定义了具有 K 个水平的分类分布族（所有水平均具有严格正概率）。这些分布属于向量值参数指数族（EF），我们已在第 2.1.4 节和第 5.7 节中见过该族。

混合分布背后的思想是用混合概率 p ∈ Δ#sub[K]; 混合 K 个不同的分布。例如，我们可以通过考虑如下内容来混合 K 个不同的 EDF 密度 f#sub[k];

#eqn("6.23", $ Y med tilde.op med sum_(k = 1)^K p_k f_k \( y \; theta_k \, v \/ phi_k \) = sum_(k = 1)^K p_k exp {frac(y theta_k - kappa_k \( theta_k \), phi_k \/ v) + a_k \( y \; v \/ phi_k \)} \, $)

具有累积量函数 θ#sub[k]; ∈ Θ#sub[k];↦κ#sub[k];(θ#sub[k];)、风险暴露 v \> 0 和离散参数 φ#sub[k]; \> 0，其中 1 ≤ k ≤ K。

乍看之下，这并不显得很引人注目，参数估计似乎也很直接。若考虑服从混合密度 (6.23) 的 n 个独立随机变量的对数似然，则得到对数似然函数

#eqn("6.24", $ \( bold(theta) \, bold(p) \) med mapsto med ell_(bold(Y)) \( bold(theta) \, bold(p) \) = sum_(i = 1)^n ell_(Y_i) \( bold(theta) \, bold(p) \) = sum_(i = 1)^n log (sum_(k = 1)^K p_k f_k \( Y_i \; theta_k \, v_i \/ phi_k \)) \, $)

对于典范参数和混合概率 p ∈ Δ#sub[K];。遗憾的是，(6.24) 中 (θ, p) 的 MLE 并非如此简单。注意，对 1 ≤ k ≤ K 的求和位于对数函数内部，使用 Newton–Raphson 算法可能相当繁琐。下文第 6.3.3 节给出的期望最大化 (EM) 算法使参数估计变得可行。简而言之，EM 算法产生 (θ, p) 的参数估计序列，该序列在算法的每次迭代中单调增加对数似然。因此，我们可以得到 (θ, p) 的 MLE 的近似值。

然而，模型拟合仍可能因以下原因而困难。首先，混合分布的对数似然函数未必有界，我们将在下文例 6.13 中强调这一点。在这种情况下，MLE 并不是一个定义良好的问题。其次，即使在非常简单的情形下，对数似然函数 (6.24) 也可能有多个局部最大值。当数据聚集成簇且各簇分离良好时，通常会出现这种情况。在存在多个局部最大值的情况下，EM 算法的收敛并不能保证我们找到了全局最大值。第三，通过 EM 算法使对数似然函数收敛，并不能保证 (θ, p) 的参数估计序列也收敛。后者需要额外的考察和正则性条件。

图 6.10 (lhs) 显示了混合分布的密度，该混合分布混合了 K = 3 个伽马密度，其形状参数为 α#sub[k]; = 1, 20, 40（橙色、绿色和蓝色），并带有混合概率；混合分量已经乘以 p。所得红色混合密度是连续的。图 6.10 (rhs) 将左侧图中的蓝色伽马分量替换为 Pareto 分量（蓝色）。因此我们观察到，所得红色混合密度不再连续。这个例子在实践中经常使用，然而不连续性在应用中可能是一个严重问题，可以改用 Lomax（Pareto II 型）分量，参见第 2.2.5 节。

#fig("6.10", [(lhs) 混合三个伽马密度的混合分布，以及 (rhs) 混合两个伽马分量和一个 Pareto 分量的混合分布，并带有橙色、绿色和蓝色分量的混合概率（密度分量已乘以 p）], [#image("../figures/fig_ch06_6_10.svg", width: 100%)])

=== 6.3.2　不完全对数似然与完全对数似然

混合分布可以通过直接定义如(6.23)所示的混合密度来（暴力地）定义。或者，我们可以用更具构造性的方式定义混合分布。下面我们讨论这种构造性推导，它将使我们能够高效地将混合分布拟合到数据 Y。我们的概述聚焦于(6.23)，但下文给出的所有结果在更一般的情形下同样成立。

选择具有 K ≥ 2 个水平、概率为$bb(P) \[ Z = k \] = p_k > 0$（1 ≤ k ≤ K）的分类随机变量 Z，即 p ∈ Δ#sub[K];。其主要思想是：第一步抽样水平 Z = k ∈{1, …, K}，第二步基于所选水平 Z = k 抽样$Y\| zws_({ Z = k }) tilde.op f_k \( y \; theta_k \, v \/ phi_k \)$。随机元组 (Y, Z) 具有联合密度

#dmath($ \( Y \, Z \) med tilde.op med f_(bold(theta) \, bold(p)) \( y \, k \) = p_k f_k \( y \; theta_k \, v \/ phi_k \) \, $)

且 Y 的边缘密度恰好由(6.23)给出。在这种解释下，我们有一个分层模型 (Y, Z)。如果只有 Y 可用于参数估计，那么由于第一层 Z 的信息缺失，我们处于不完全信息情形。如果 Y 和 Z 都可用，我们称具有完全信息。

对于后续推导，我们使用分类随机变量 Z 的另一种编码，即 Z 可以表示为以下独热编码形式

#eqn("6.25", $ bold(Z) = \( Z_1 \, dots.h \, Z_K \)^top = \( upright(bold(1))_({ Z = 1 }) \, dots.h \, upright(bold(1))_({ Z = K }) \)^top \, $)

这些是 (K − 1) 单位单纯形 Δ#sub[K]; 的 K 个角点。独热编码不同于哑变量编码(5.21)。独热编码不会得到满秩设计矩阵，因为存在冗余，即我们可以去掉 Z 的一个分量而仍具有相同信息。Z 的独热编码 Z 使我们能够如下将不完全（数据）对数似然 ℓ#sub[Y];(θ, p)（见(6.23)–(6.24)）扩展到完全信息 (Y, Z) 下

#eqn("6.26", $ ell_(\( Y \, bold(Z) \)) \( bold(theta) \, bold(p) \) &= log (product_(k = 1)^K (p_k f_k \( Y \; theta_k \, v \/ phi_k \))^(Z_k))\
 &= log (product_(k = 1)^K (p_k exp {frac(Y theta_k - kappa_k \( theta_k \), phi_k \/ v) + a_k \( Y \; v \/ phi_k \)})^(Z_k)) #h(2em) \
 &= sum_(k = 1)^K Z_k (log \( p_k \) + frac(Y theta_k - kappa_k \( theta_k \), phi_k \/ v) + a_k \( Y \; v \/ phi_k \)) . $)

ℓ#sub[(Y,Z)];(θ, p) 称为完全（数据）对数似然。由最后一个表达式，我们观察到在完全信息 (Y#sub[i];, Z#sub[i];)#sub[1≤i≤n]; 下，θ 和 p 的 MLE 可以完全类似于上文确定。即，θ#sub[k]; 由所有满足 Z#sub[i]; 属于水平 k 的观测 Y#sub[i]; 估计，而水平指示变量 (Z#sub[i];)#sub[1≤i≤n]; 用于估计混合概率 p。因此，目标函数在完全信息下很好地解耦为分别估计 θ#sub[k]; 和 p 的独立部分。仍存在一个问题：如何在不完全信息 Y 下拟合该模型。下一节将讨论这个问题。

=== 6.3.3　混合模型的期望最大化(EM)算法

EM算法是不完全信息下参数估计的通用工具。EM算法由 Sundberg \[348, 349\] 引入指数族(EF)框架。Sundberg 的研究基于统计量为$S \( bold(Y) \) in bb(R)^k$的向量值参数指数族，见(3.17)，并在 S(Y) 未被完全已知的假设下解决了估计问题。这些结果在 Dempster 等\[96\] 和 Wu \[385\] 的著名工作中被推广至不完全数据下的最大似然估计(MLE)。McLachlan–Krishnan \[267\] 的专著阐述了EM算法背后的理论，并在第1.8节提供了历史回顾。在精算学中，EM算法越来越多地用于解决各种不完全数据问题。Erlang 分布的混合模型在 Lee–Lin \[240\]、Yin–Lin \[396\] 和 Fung 等\[146, 147\] 中得到考虑；一般 Erlang 混合（在弱收敛意义下）是正分布的通用逼近器，并且使用EM算法确定正则化 Erlang 混合与专家混合模型，以获得对真实底层模型的近似。Miljkovic–Grün \[278\]、Parodi \[295\] 和 Fung 等\[148\] 考虑用于一般分布混合的EM算法，特别是小额与大额索赔分布的混合。Verbelen 等\[371\]、Blostein–Miljkovic \[40\]、Grün–Miljkovic \[173\] 和 Fung 等\[147\] 将EM算法用于删失和/或截断观测，Tzougas–Karlis \[359\] 使用EM算法进行离散度建模。Asmussen 等\[14\]、Albrecher 等\[8\] 和 Bladt \[37\] 使用EM算法拟合（非齐次）相位型分布和矩阵 Mittag–Leffler 分布，Delong 等\[95\] 使用EM算法拟合混合密度网络(MDNs)。O’Hagan 等\[289\] 使用自助法研究参数不确定性。本节主要基于 McLachlan–Krishnan \[267\]。

如上所述，EM算法是不完全数据下参数估计的通用工具，我们描述适用于(6.26)中给出的混合分布设置的EM算法变体。下文说明其有效性依据。EM算法是一种迭代算法：在给定模型参数和 Y 的情况下，执行贝叶斯期望步骤（E-step）以推断潜变量 Z；随后，在给定观测 Y 和估计的潜变量$hat(bold(Z))$的情况下，执行最大化步骤（M-step），以求得参数的最大似然估计(MLE)。更具体地，E步（E-step）和M步（M-step）如下。

#bullist((
[
E步（E-step）。计算给定观测 Y 由混合分布第 k 个分量生成这一事件的后验概率。贝叶斯法则使我们能够根据(6.26)推断该后验概率（对于给定的 θ 和 p）。
#dmath($ bb(P)_(bold(theta) \, bold(p)) \[ Z_k = 1 \| Y \] med = med frac(p_k f_k \( Y \; theta_k \, v \/ phi_k \), sum_(l = 1)^K p_l f_l \( Y \; theta_l \, v \/ phi_l \)) . $)
观测到 Y 后，Z#sub[k]; 的后验（贝叶斯）估计由下式给出
#eqn("6.27", $ hat(Z)_k \( bold(theta) \, bold(p) divides bold(Y) \) =^(upright("def.")) bb(E)_(bold(theta) \, bold(p)) \[ Z_k divides bold(Y) \] = bb(P)_(bold(theta) \, bold(p)) \[ Z_k = 1 divides bold(Y) \] #h(2em) upright("对所有 ") 1 lt.eq k lt.eq K . $)
该后验均值被用作（不可观测的）潜变量 Z 的估计；注意，该后验均值依赖于未知参数 (θ, p)。
],
[
M 步。基于 Y 和$hat(bold(Z))$，用最大似然估计（MLE）估计参数 θ 和 p。
]
,))

这两个步骤交替进行，得到以下递归算法。我们假设有独立响应 (Y#sub[i];, Z#sub[i];)，1 ≤ i ≤ n，服从混合分布 (6.26)，其中为简便起见，我们假设只有风险暴露量 v#sub[i]; \> 0 依赖于 i。

#block(breakable: false, align(center, image("../figures/fig_ch06_x03.svg", width: 57%)))

#envblock([注 6.11], [
#bullist((
[
E 步使用贝叶斯法则。这促使我们在这一贝叶斯章节中考虑 EM 算法；它同样也适用于 MLE 章节。
],
[
我们以一般方式在 (6.29)–(6.30) 中表述了 M 步，因为典范参数 θ 和混合概率 p 可以由 GLM 建模，从而它们可能依赖于特征 x#sub[i];。此外，(6.29) 是针对单参数 EDF 分布的混合而表述的，当然，这在更一般的情形下也成立。
],
[
方程 (6.29)–(6.30) 是由 (6.26) 得到的得分方程。这里有一个微妙之处，即 (6.26) 中的 Z#sub[k]; ∈{0, 1} 是观测值，而 (6.29)–(6.30) 中的$hat(Z)_(i \, k)^(\( t \)) in \( 0 \, 1 \)$是它们的估计值。因此，在 EM 算法中，未知潜变量被其估计值替代；在我们的设定中，这导致两类取值范围不相交的变量。这在软件实现中可能很重要，例如，分类 GLM 可能要求一个分类随机变量 Z ∈{1, …, K}（因子类型），而$hat(bold(Z))$位于单位单纯形 Δ#sub[K]; 的内部。
],
[
对于混合分布，可以用潜变量 Z#sub[i]; 的条件期望值$hat(bold(Z))_i$替代它们，见 (6.29)–(6.30)。一般而言，这在 EM 算法应用中并不成立：在我们的情形中，我们得益于 Z#sub[k]; 线性影响完全对数似然这一事实，见 (6.26)。在 EM 算法应用的一般（非线性）情形中，与混合分布问题不同，需要计算对数似然函数的条件期望。
],
[
若逐元素计算得分，我们得到
#dmath($ frac(partial, partial theta_k) sum_(i = 1)^n frac(Y_i theta_k - kappa_k \( theta_k \), phi_k \/ \( v_i hat(Z)_(i \, k)^(\( t \)) \)) &= 0 \, #h(2em) #h(2em)\
frac(partial, partial p_k) sum_(i = 1)^n (hat(Z)_(i \, k)^(\( t \)) log \( p_k \) + hat(Z)_(i \, K)^(\( t \)) log \( p_K \)) &= 0 \, $)
回顾归一化$p_K = 1 - sum_(k = 1)^(K - 1) p_k in \( 0 \, 1 \)$。
由第一个得分方程可见，我们得到经典的 MLE/GLM 框架，上文为参数估计引入的所有工具都可直接使用。唯一变化的部分是权重$v_i mapsto v_i hat(Z)_(i \, k)^(\( t \))$。在齐次情形，即零模型中，经过 EM 算法第 t 次迭代后，我们得到最大似然估计
#dmath($ hat(theta)_k^(\( t \)) = h_k (frac(sum_(i = 1)^n v_i hat(Z)_(i \, k)^(\( t \)) Y_i, sum_(i = 1)^n v_i hat(Z)_(i \, k)^(\( t \)))) \, $)
其中 h#sub[k]; 是对应于累积量函数 κ#sub[k]; 的典范连接。
如果我们为混合概率选择零模型，则得到MLEs
#eqn("6.31", $ hat(p)_k^(\( t \)) = 1 / n sum_(i = 1)^n hat(Z)_(i \, k)^(\( t \)) #h(2em) upright("对所有 ") 1 lt.eq k lt.eq K . $)
在下文第6.3.4节中，我们将给出一个对混合概率 p 使用零模型的例子，并给出另一个对这些混合概率使用逻辑分类GLM的例子。
]
,))
])

#envblock([EM算法的合理性论证], [
到目前为止，我们既没有给出任何论证说明为何EM算法适用于参数估计是合理的，也没有讨论收敛性。本段的目的是为上述EM算法提供合理性论证。我们旨在求解不完全对数似然最大化问题，见(6.24)，

#dmath($ \( hat(bold(theta))^(upright("MLE")) \, hat(bold(p))^(upright("MLE")) \) = arg max_(\( bold(theta) \, bold(p) \)) ell_(bold(Y)) \( bold(theta) \, bold(p) \) = arg max_(\( bold(theta) \, bold(p) \)) sum_(i = 1)^n log (sum_(k = 1)^K p_k f_k \( Y_i \; theta_k \, v_i \/ phi_k \)) \, $)

在存在性和唯一性条件下。我们引入一些记号。令$f \( y \, bold(z) \; bold(theta) \, bold(p) \) = exp { ell_(\( y \, bold(z) \)) \( bold(theta) \, bold(p) \) }$为 (Y, Z) 的联合密度，令$f \( y \; bold(theta) \, bold(p) \) = exp { ell_y \( bold(theta) \, bold(p) \) }$为 Y 的边缘密度。这使我们能够对任意 z 值将不完全对数似然重写如下

#dmath($ ell_Y \( bold(theta) \, bold(p) \) = log f \( Y \; bold(theta) \, bold(p) \) = log (frac(f \( Y \, bold(z) \; bold(theta) \, bold(p) \), f \( bold(z) \| Y \; bold(theta) \, bold(p) \))) \, $)

因此，我们利用贝叶斯法则引入完全对数似然。选择具有 K 个类别的任意分类分布 π ∈ Δ#sub[K];。利用上一步，我们有

#eqn("6.32", $ ell_Y \( bold(theta) \, bold(p) \) &= log f \( Y \; bold(theta) \, bold(p) \) med = med sum_(bold(z)) pi \( bold(z) \) log f \( Y \; bold(theta) \, bold(p) \)\
 &= sum_(bold(z)) pi \( bold(z) \) log (frac(f \( Y \, bold(z) \; bold(theta) \, bold(p) \) \/ pi \( bold(z) \), f \( bold(z) \| Y \; bold(theta) \, bold(p) \) \/ pi \( bold(z) \)))\
 &= sum_(bold(z)) pi \( bold(z) \) log (frac(f \( Y \, bold(z) \; bold(theta) \, bold(p) \), pi \( bold(z) \))) + sum_(bold(z)) pi \( bold(z) \) log (frac(pi \( bold(z) \), f \( bold(z) \| Y \; bold(theta) \, bold(p) \))) #h(2em)\
 &= sum_(bold(z)) pi \( bold(z) \) log (frac(f \( Y \, bold(z) \; bold(theta) \, bold(p) \), pi \( bold(z) \))) + D_(upright(K L)) (pi \| \| f \( dot.op \| Y \; bold(theta) \, bold(p) \)) \
 & gt.eq & sum_(bold(z)) pi \( bold(z) \) log (frac(f \( Y \, bold(z) \; bold(theta) \, bold(p) \), pi \( bold(z) \))) \, $)

该不等式成立是因为KL散度始终非负，见引理2.21。对于任意分类分布 π ∈ Δ#sub[K]; 和任意 (θ, p) ∈ Θ× Δ#sub[K];，这给出了不完全对数似然 ℓ#sub[Y];(θ, p) 的一个下界：

#eqn("6.33", $ ell_(bold(Y)) \( bold(theta) \, bold(p) \) & gt.eq sum_z pi \( z \) log (frac(f \( Y \, z \; bold(theta) \, bold(p) \), pi \( z \)))\
 & = bb(E)_(bold(Z) tilde.op pi) [ell_(\( bold(Y) \, bold(Z) \)) \( bold(theta) \, bold(p) \) divides bold(Y)] - sum_z pi \( z \) log \( pi \( z \) \) =^(upright("def.")) cal(Q) \( bold(theta) \, bold(p) \; pi \) . $)

因此，我们得到不完全对数似然 ℓ#sub[Y];(θ, p) 的一个下界$cal(Q) \( bold(theta) \, bold(p) \; pi \)$。该下界基于在给定 Y 以及对 Z 的任意选择 π 的条件下，完全对数似然 ℓ#sub[(Y,Z)];(θ, p) 的条件期望。这个任意 π 与真实条件后验分布之间的差异由KL散度$D_(upright(K L)) (pi \| \| f \( dot.op \| Y \; bold(theta) \, bold(p) \))$给出，见(6.32)。

EM算法的一般思想是，通过迭代以下两个交替步骤（t ≥ 1），使该下界$cal(Q) \( bold(theta) \, bold(p) \; pi \)$关于 θ、p 和 π 尽可能大：

#eqn("6.34", $ hat(pi)^(\( t \)) = arg max_pi cal(Q) \( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \; pi \) \, $)

#eqn("6.35", $ \( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \) = arg max_(bold(theta) \, bold(p)) cal(Q) \( bold(theta) \, bold(p) \; hat(pi)^(\( t \)) \) . $)

第一步(6.34)可以显式求解，并得到E步。也就是说，由(6.32)可见，关于 π 最大化$cal(Q) \( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \; pi \)$等价于关于 π 最小化KL散度$D_(upright(K L)) \( pi \| \| f \( dot.op \| Y \; hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \) \)$，因为(6.32)的左端与 π 无关。因此，我们必须求解

#dmath($ hat(pi)^(\( t \)) = arg max_pi cal(Q) \( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \; pi \) = arg min_pi D_(K L) (pi mid(parallel) f \( dot.op divides bold(Y) \; hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \)) . $)

该优化通过选择密度$hat(pi)^(\( t \)) = f \( dot.op \| Y \; hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \)$求解，见引理2.21；并且，如果我们计算潜变量 Z 相应的条件期望，就恰好得到(6.28)。此外，重要的是，这一步给出了(6.33)中的一个恒等式：

#eqn("6.36", $ ell_Y \( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \) med = med cal(Q) (hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \; hat(pi)^(\( t \))) . $)

第二步(6.35)随后增大(6.36)的右端。第二步等价于

#eqn("6.37", $ \( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \) = arg max_(bold(theta) \, bold(p)) cal(Q) \( bold(theta) \, bold(p) \; hat(pi)^(\( t \)) \) = arg max_(bold(theta) \, bold(p)) bb(E)_(bold(Z) tilde.op hat(pi)^(\( t \))) [ell_(\( bold(Y) \, bold(Z) \)) \( bold(theta) \, bold(p) \) divides bold(Y)] \, $)

并且该最大化可通过求解 M 步的得分方程 (6.29)–(6.30) 来完成。在此步骤中，我们明确利用对数似然 ℓ#sub[(Y,Z)]; 关于 Z 的线性性，这使我们能够显式计算 (6.37) 中的目标函数，从而将 Z 替换为$hat(bold(Z))^(\( t \))$。对于不具备这种线性性的其他不完全数据问题，该步骤将更为复杂。

综上所述，交替进行 (6.34) 和 (6.35) 的优化，得到参数序列$\( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \)_(t gt.eq 0)$，使不完全对数似然单调递增。

#eqn("6.38", $ dots.h med lt.eq med ell_Y \( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \) med lt.eq med ell_Y \( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \) med lt.eq med ell_Y \( hat(bold(theta))^(\( t + 1 \)) \, hat(bold(p))^(\( t + 1 \)) \) med lt.eq med dots.h . $)

因此，假定不完全对数似然 ℓ#sub[Y];(θ, p) 是有界函数，则 EM 算法收敛。
])

#envblock([注记 6.12], [
#bullist((
[
一般而言，对数似然函数 (θ, p)↦ℓ#sub[Y];(θ, p) 不必有界。在这种情况下，EM 算法可能不收敛（除非它收敛到一个局部最大值）。下文例 6.13 给出了一个说明性例子，展示了混合分布的 MLE 中可能出现的问题。
],
[
即使对数似然函数 (θ, p)↦ℓ#sub[Y];(θ, p) 有界，也不能期望 EM 算法能为参数估计问题给出唯一解。首先，单调递增序列 (6.38) 仅保证该序列收敛。但该序列可能不收敛到全局最大值，因此需要探索算法的不同起点。其次，序列 (6.38) 的收敛并不必然意味着当 t→∞ 时参数$\( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \)$收敛。一方面，混合分布的成分 f#sub[k]; 可能可交换，从而可能存在可识别性问题；另一方面，需要更强的条件来确保不仅对数似然收敛，而且其自变量（参数）$\( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \)$也收敛。这正是 Wu \[385\] 所研究的问题。
],
[
即使在非常简单的混合分布例子中，我们也可能有多个局部最大值。在这种情况下，起点的作用至关重要。有利的是，在初始配置中，每个成分 k 用于初始估计$\( hat(bold(theta))^(\( 0 \)) \, hat(bold(p))^(\( 0 \)) \)$和$hat(bold(Z))^(\( 1 \))$的观测数量大致相同；否则可能从所谓的虚假配置开始，其中仅有少量观测几乎完全决定了混合分布的一个成分 k。这可能导致与下文例 6.13 类似的奇异性。因此，确定 EM 算法初始配置有三种常见方式，参见 Miljkovic–Grün \[278\]：(a) 基于欧氏距离的初始化：随机选取聚类中心，并根据最短欧氏距离将所有观测分配到这些中心；(b) K 均值聚类分配；或 (c) 完全随机分配到 K 个箱。使用这三种选项之一，对 f#sub[k]; 和 p 进行初始化。
],
[
我们已在同质情形中表述了 EM 算法。然而，例如通过假定典范参数 θ#sub[k]; 由线性预测器 〈β#sub[k];, x〉 建模，和/或以类似方式对混合概率 p 建模，我们可以很容易地将其扩展到 GLMs。在这种设定下，E 步不会改变。对于 M 步，我们将求解一个不同的最大化问题，不过该最大化问题满足单调性 (6.38)，因此上述 EM 算法的修正版本适用。我们强调，关键之处在于单调性 (6.38)，它使 EM 算法成为有效程序。
]
,))
])

=== 6.3.4　实验：混合分布应用

在本节中，我们将给出使用 EM 算法进行参数估计的不同混合分布示例。一方面，这说明了 EM 算法的运行方式；另一方面，也突出了需要避免的陷阱。

#envblock([例 6.13（高斯混合）], [
我们直接对观测拟合一个混合模型。假定 Y 的对数似然由两个高斯分布的混合给出

#dmath($ ell_(bold(Y)) \( bold(theta) \, bold(sigma) \, bold(p) \) = sum_(i = 1)^n log (sum_(k = 1)^2 p_k frac(1, sqrt(2 pi) sigma_k) exp {- frac(1, 2 sigma_k^2) \( Y_i - theta_k \)^2}) \, $)

其中 p ∈ Δ#sub[2];，均值向量和标准差。选取估计$hat(theta)_1 = Y_1$，则有

#dmath($ lim_(sigma_1 arrow.r 0) frac(1, sqrt(2 pi) sigma_1) exp {- frac(1, 2 sigma_1^2) \( Y_1 - hat(theta)_1 \)^2} = lim_(sigma_1 arrow.r 0) frac(1, sqrt(2 pi) sigma_1) = oo . $)

对于任意 i ≠ 1，我们有$Y_i eq.not hat(theta)_1$（注意，高斯分布是绝对连续的，并且观测值几乎必然互不相同）。由此，对于 i ≠ 1

#dmath($ lim_(sigma_1 arrow.r 0) frac(1, sqrt(2 pi) sigma_1) exp {- frac(1, 2 sigma_1^2) \( Y_i - hat(theta)_1 \)^2} = lim_(sigma_1 arrow.r 0) 1 / sqrt(2 pi) exp {- frac(1, 2 sigma_1^2) \( Y_i - hat(theta)_1 \)^2 - log sigma_1} = 0 . $)

如果选择任意$hat(theta)_2 in bb(R)$、p ∈ Δ#sub[2]; 和 σ#sub[2]; \> 0，则对于$hat(theta)_1 = Y_1$，我们得到

#dmath($ lim_(sigma_1 arrow.r 0) ell_(bold(Y)) \( hat(bold(theta)) \, bold(sigma) \, bold(p) \) & = lim_(sigma_1 arrow.r 0) log (sum_(k = 1)^2 p_k frac(1, sqrt(2 pi) sigma_k) exp {- frac(1, 2 sigma_k^2) \( Y_1 - hat(theta)_k \)^2})\
 & quad + sum_(i = 2)^n log (frac(p_2, sqrt(2 pi) sigma_2)) - frac(1, 2 sigma_2^2) \( Y_i - hat(theta)_2 \)^2 = oo . $)

因此，通过在一个混合成分中对一个观测值拟合退化高斯模型，并让其余观测值由另一个混合成分描述，我们可以使该高斯混合模型的对数似然任意大。这表明，对于混合分布，MLE 问题可能不适定，因为对数似然可能是无界的。

如果数据具有分离良好的簇，则高斯混合分布的对数似然将具有多个局部最大值。对于任意给定的数目$B in bb(N)$，都可以构造一个数据集 Y，使得局部最大值的数量超过该数目 B，参见 Améndola 等\[11\] 中的定理 3。$square.filled.medium$
])

#envblock([例 6.14（伽马索赔额建模）], [
在本例中，我们考虑第 13.1 节给出的法国 MTPL 示例的索赔额建模。鉴于图 13.15，这似乎相当困难，因为存在三个众数和重尾性。我们选择一个由 5 个分布函数组成的混合，选择四个伽马分布和 Lomax 分布

#eqn("6.39", $ Y & tilde.op & sum_(k = 1)^4 (p_k med frac(beta_k^(alpha_k), Gamma \( alpha_k \)) y^(alpha_k - 1) exp {- beta_k y}) + p_5 med beta_5 / M (frac(y + M, M))^(- \( beta_5 + 1 \)) \, $)

对于伽马密度，形状参数为 α#sub[k];、尺度参数为 β#sub[k];，1 ≤ k ≤ 4；对于 Lomax 密度，尺度参数为 M、尾部参数为 β#sub[5];；混合概率为 p ∈ Δ#sub[5];。这一选择的思路是：三个伽马分布处理经验密度的三个众数，见图 13.15；第四个伽马分布对分布主体中的其余索赔建模；Lomax 分布处理数据的正则变化尾部。关于伽马分布，参见第 2.1.3 节；关于 Lomax 分布，参见第 2.2.5 节。

我们为混合概率 p ∈ Δ#sub[5]; 和密度 f#sub[k];（1 ≤ k ≤ 5）选择零模型。该模型可直接用上文给出的期望最大化(EM)算法拟合，特别地，我们可以通过(6.31)估计混合概率。其余形状参数、尺度参数和尾部参数直接由最大似然估计(MLE)估计。为初始化 EM 算法，我们使用上文解释的各分量含义。我们根据索赔额 Y#sub[i]; 落在 (0, 300\]、(300, 1#super[′];000\]、(1#super[′];000, 1#super[′];200\]、(1#super[′];200, 5#super[′];000\] 或 (5#super[′];000, ∞) 中，将全部数据划分为 K = 5 个区间。前三个区间将初始化经验密度的三个众数，见图 13.15（左侧）。这将对应于取值为 Z = 1, 2, 3 的分类变量；第四个区间将对应于 Z = 4，并对索赔主体建模；最后一个区间将对应于 Z = 5，对索赔的 Lomax 尾部建模。这些选择给出了表 6.1 中带上标#super[(0)];的初始化。我们指出，我们为 Lomax 分布选择了固定阈值 M = 2#super[′];000；这一选择将在下文进一步讨论。

#tab("6.1", [混合模型(6.39)中的参数选择], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 1]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 2]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 3]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 4]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 5]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(p)_k^(\( 0 \))$]],
  table.cell(align: left + horizon)[0.13],
  table.cell(align: left + horizon)[0.18],
  table.cell(align: left + horizon)[0.25],
  table.cell(align: left + horizon)[0.39],
  table.cell(align: left + horizon)[0.05],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_k^(\( 0 \))$]],
  table.cell(align: left + horizon)[2.43],
  table.cell(align: left + horizon)[11.24],
  table.cell(align: left + horizon)[1’299.44],
  table.cell(align: left + horizon)[5.63],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(beta)_k^(\( 0 \))$]],
  table.cell(align: left + horizon)[0.019],
  table.cell(align: left + horizon)[0.018],
  table.cell(align: left + horizon)[1.141],
  table.cell(align: left + horizon)[0.003],
  table.cell(align: left + horizon)[0.517],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(mu)_k^(\( 0 \)) = hat(alpha)_k^(\( 0 \)) \/ hat(beta)_k^(\( 0 \))$]],
  table.cell(align: left + horizon)[125],
  table.cell(align: left + horizon)[623],
  table.cell(align: left + horizon)[1’138],
  table.cell(align: left + horizon)[1’763],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(p)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[0.42],
  table.cell(align: left + horizon)[0.25],
  table.cell(align: left + horizon)[0.26],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(alpha)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[93.05],
  table.cell(align: left + horizon)[650.94],
  table.cell(align: left + horizon)[1’040.37],
  table.cell(align: left + horizon)[1.34],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[1.207],
  table.cell(align: left + horizon)[1.108],
  table.cell(align: left + horizon)[0.888],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[1.416],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(mu)_k^(\( 100 \)) = hat(alpha)_k^(\( 100 \)) \/ hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[77],
  table.cell(align: left + horizon)[588],
  table.cell(align: left + horizon)[1’172],
  table.cell(align: left + horizon)[1’304],
  table.cell(align: left + horizon)[–]
)
]])

基于这些选择，我们运行用于混合分布的 EM 算法。我们观察到大约 80 次迭代后收敛，100 次迭代后得到的参数见表 6.1。我们观察到前三个分量 k = 1, 2, 3 的形状参数$hat(alpha)_k^(\( 100 \))$相当大。这表明这三个分量对经验密度的三个众数建模，且这三个众数几乎汇集了全部索赔的$hat(p)_1^(\( 100 \)) + hat(p)_2^(\( 100 \)) + hat(p)_3^(\( 100 \)) approx 50 %$。其余索赔由均值为 1’304 的伽马密度 k = 4 和尾部参数为$hat(beta)_5^(\( 100 \)) = 1.416$的 Lomax 分布建模；因此，该尾部具有有限的一阶矩$M \/ \( hat(beta)_5^(\( 100 \)) - 1 \) = 4' 812$和无限二阶矩。

图6.11给出了所得的估计混合分布。它分别给出了各个混合分量（左上）、所得的混合密度（右上）、QQ 图（左下）和双对数图（右下）。总体而言，我们发现拟合相当好；也许第一个众数有点过于尖峭。然而，该图也可能具有误导性，因为经验密度图依赖于具有给定带宽的核平滑。因此，真实观测值可能比图中所显示的更加尖峭。第三个众数表明，观测值在 1’100 附近存在两个不同的取值，这一点在 QQ 图中也可见。尽管如此，总体结果似乎令人满意。这些结果（基于 13 个估计参数）也汇总在表 6.2 中。

#fig("6.11", [混合零模型：（左上）各个估计的 Gamma 分量$f_k \( dot.op \; hat(alpha)_k^(\( 100 \)) \, hat(beta)_k^(\( 100 \)) \)$，1 ≤ k ≤ K，以及 Lomax 分量$f_5 \( dot.op \; hat(beta)_5^(\( 100 \)) \)$，（右上）估计的混合密度$sum_(k = 1)^4 hat(p)_k^(\( 100 \)) f_k \( dot.op \; hat(alpha)_k^(\( 100 \)) \, hat(beta)_k^(\( 100 \)) \) + hat(p)_5^(\( 100 \)) f_5 \( dot.op \; hat(beta)_5^(\( 100 \)) \)$，（左下）估计模型的 QQ 图，（右下）估计模型的双对数图], [#image("../figures/fig_ch06_6_11.svg", width: 76%)])

#tab("6.2", [用于法国 MTPL 索赔额建模的混合模型], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\# 参数个数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$ell_(bold(Y)) \( hat(bold(theta)) \, hat(bold(p)) \)$]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(mu) = bb(E)_(hat(bold(theta)) \, hat(bold(p))) \[ Y \]$]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[经验分布]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[2’266],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型（M = 2000）]],
  table.cell(align: left + horizon)[13],
  table.cell(align: left + horizon)[−199’306],
  table.cell(align: left + horizon)[398’637],
  table.cell(align: left + horizon)[2’381],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逻辑斯蒂 GLM（M = 2000）]],
  table.cell(align: left + horizon)[193],
  table.cell(align: left + horizon)[−198’404],
  table.cell(align: left + horizon)[397’193],
  table.cell(align: left + horizon)[2’176]
)
]])

我们提及这些结果的若干局限性。首先，该混合模型的对数似然无界；类似于例6.13，我们可以将一个退化的 Gamma 混合分量精确拟合至单个观测 Y#sub[i];，从而得到无穷大的对数似然值。因此，所找到的解对应于对数似然函数的一个局部最大值，我们不应在表 6.2 中报告 AIC 值，另见注 4.28。其次，将三个分量初始化为三个众数是至关重要的；如果我们将所有索赔随机分配到 5 个分箱中作为初始配置，EM 算法只会找到众数 Z = 3，而不一定能找到前两个众数，至少在我们特别选择的随机初始化中情况如此。事实上，我们后一种解的对数似然值比第一次校准更差，这表明我们最终陷入了一个更差的局部最大值。

我们可能会倾向于也用 MLE 估计 Lomax 阈值 M。在图 6.12 中，我们绘制了最大对数似然作为 M 的函数（如果我们始终按表 6.1 给出的相同配置启动 EM 算法）。从该图看，阈值 M = 1#super[′];600 似乎最优。选择该阈值 M = 1#super[′];600 会得到略大的对数似然值 −199’304 和略小的尾部参数$hat(beta)_5^(\( 100 \)) = 1.318$。然而，总体而言，该模型与 M = 2#super[′];000 的模型非常相似。一般而言，我们不建议用 MLE 估计 M，而应将其视为由建模者选择的超参数。提出这一建议的原因是，该阈值对于确定大额索赔建模至关重要，而根据数据对其进行估计通常并不十分稳健；另请参见下文注 6.15。

#fig("6.12", [Lomax 阈值 M 的选择], [#image("../figures/fig_ch06_6_12.svg", width: 76%)])

下一步，我们通过纳入特征信息 x#sub[i]; 来解释响应 Y#sub[i];，从而增强混合建模。鉴于图 13.17，我们决定仅对混合概率 p = p(x) 建立依赖于特征的模型，因为特征信息似乎主要影响峰值的高度。我们不考虑特征 VehPower 和 VehGas，因为这些特征似乎没有贡献；也不考虑 Density，因为其与 Area 高度共线，见图 13.12（右侧）。因此，我们剩下特征 Area、VehAge、DrivAge、BonusMalus、VehBrand 和 Region。这些特征的预处理按清单 5.1 进行，只是我们将 Area 保留为分类变量。利用这些特征$bold(x) in cal(X) subset { 1 } times bb(R)^q$，我们为混合概率选择 logistic 分类 GLM。

#eqn("6.40", $ bold(x) mapsto \( p_1 \( bold(x) \) \, dots.h \, p_(K - 1) \( bold(x) \) \)^top = frac(exp { bold(X) bold(gamma) }, 1 + sum_(l = 1)^4 exp chevron.l bold(gamma)_l \, bold(x) chevron.r) \, $)

也就是说，我们选择 K = 5 作为参考水平，特征矩阵$bold(X) in bb(R)^(\( K - 1 \) times \( K - 1 \) \( q + 1 \))$由 (5.71) 定义，并采用回归参数；该回归参数 γ 不应与伽马分量的形状参数 β#sub[1];、…、β#sub[4]; 以及 Lomax 分量的尾部参数 β#sub[5]; 混淆，见 (6.39)。注意，本节的记号与关于 logistic 分类 GLM 的第 5.7 节略有不同。在本节中，我们考虑混合概率 p(x) ∈ Δ#sub[K=5];（对应独热编码），而在第 5.7 节中，我们使用分类 GLM 建模（对应哑变量编码），归一化给出$p_K \( bold(x) \) = 1 - sum_(l = 1)^(K - 1) p_l \( bold(x) \) in \( 0 \, 1 \)$。

该 logistic 分类 GLM 要求我们在 M 步中按照第 5.7.2 节所述，用 GLM 的 Fisher 评分法替换概率估计 (6.31)，但这与该节有一个小差异。在工作残差 (5.74) 中，我们对分类变量 Z 使用哑变量编码 T(Z) ∈{0, 1}#super[K−1];，现在需要将其替换为估计向量，该向量用作潜变量 T(Z) 的估计。除此之外，所有操作均按第 5.7.2 节所述进行；在 R 中，这可以通过程序包 nnet \[368\] 中的过程 multinom 完成。我们恰好从估计的混合零模型的最终配置开始运行 EM 算法，并运行该算法 20 次迭代（可达到收敛）。

所得参数见表 6.3 下半部分。我们观察到，所得参数基本保持不变，第二个模态 Z = 2 的尖峰程度略低，尾部参数略小。该模型的摘要见表 6.2 的最后一行。回归建模为模型增加了另外 4 ⋅ 45 = 180 个参数，因为 x 中有 q = 45 个特征分量（与截距分量不同）。从 AIC 来看，我们更倾向于 logistic 混合概率的情形（不过此处必须谨慎解释 AIC，因为我们考虑的并非 MLE，而是局部极大值）。

#tab("6.3", [混合模型中的参数选择：上半部分为零模型，下半部分为估计混合概率$hat(bold(p)) \( bold(x)_i \)$的 GLM], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 1]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 2]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 3]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 4]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[k = 5]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型：$hat(p)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[0.42],
  table.cell(align: left + horizon)[0.25],
  table.cell(align: left + horizon)[0.26],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[空模型：$hat(alpha)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[93.05],
  table.cell(align: left + horizon)[650.94],
  table.cell(align: left + horizon)[1’040.37],
  table.cell(align: left + horizon)[1.34],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[空模型：$hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[1.207],
  table.cell(align: left + horizon)[1.108],
  table.cell(align: left + horizon)[0.888],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[1.416],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[空模型：$hat(mu)_k^(\( 100 \)) = hat(alpha)_k^(\( 100 \)) \/ hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[77],
  table.cell(align: left + horizon)[588],
  table.cell(align: left + horizon)[1’172],
  table.cell(align: left + horizon)[1’304],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GLM：平均混合概率]],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[0.42],
  table.cell(align: left + horizon)[0.25],
  table.cell(align: left + horizon)[0.26],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GLM：$hat(alpha)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[94.03],
  table.cell(align: left + horizon)[597.20],
  table.cell(align: left + horizon)[1’043.38],
  table.cell(align: left + horizon)[1.28],
  table.cell(align: left + horizon)[–],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GLM：$hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[1.223],
  table.cell(align: left + horizon)[1.019],
  table.cell(align: left + horizon)[0.891],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[1.365],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GLM：$hat(mu)_k^(\( 100 \)) = hat(alpha)_k^(\( 100 \)) \/ hat(beta)_k^(\( 100 \))$]],
  table.cell(align: left + horizon)[77],
  table.cell(align: left + horizon)[586],
  table.cell(align: left + horizon)[1’172],
  table.cell(align: left + horizon)[1’268],
  table.cell(align: left + horizon)[–]
)
]])

图 6.13 绘制了保险保单 1 ≤ i ≤ n 上各个估计的混合概率$bold(x)_i mapsto hat(bold(p)) \( bold(x)_i \) in Delta_5$；这些图受到 Frei \[138\] 学位论文的启发。上方的图将这些概率与估计的索赔额$hat(mu) \( bold(x)_i \) = sum_(k = 1)^5 hat(p)_k \( bold(x)_i \) hat(mu)_k$对照，下方的图则与$hat(mu) \( bold(x)_i \)$的秩对照；后者由于索赔额的重尾性而在 x 轴上给出了不同的尺度。左侧的图显示所有个别的保单 1 ≤ i ≤ n，右侧的图显示对这些观测拟合的二次样条。不出所料，我们观察到索赔额估计$hat(mu) \( bold(x)_i \)$主要受描述 Lomax 贡献的大额索赔概率$hat(p)_5 \( bold(x)_i \)$驱动。

#fig("6.13", [个别保单 1 ≤ i ≤ n 上的混合概率$bold(x)_i mapsto hat(bold(p)) \( bold(x)_i \)$：（上）与估计均值$hat(mu) \( bold(x)_i \)$对照，（下）与估计均值$hat(mu) \( bold(x)_i \)$的秩对照；（左）对保单 1 ≤ i ≤ n，（右）二次样条拟合], [#image("../figures/fig_ch06_6_13.svg", width: 76%)])

在图 6.14 中，我们比较混合空模型的 QQ 图以及用逻辑斯谛分类 GLM 对混合概率建模的模型的 QQ 图。我们看到，后者（更复杂的模型）明显优于更简单的模型；事实上，对于法国 MTPL 索赔额数据，这个 QQ 图看起来相当令人信服。最后，我们进行 Wald 检验（5.32）。我们同时处理属于同一特征变量的所有参数（类似于 ANOVA 分析）；例如，对于 22 个 Regions，回归参数 γ 的相应部分包含 4 ⋅ 21 = 84 个分量。删除此类分量所得的 p 值都接近 0，这表明我们不应剔除任何一个特征变量。本示例到此结束。$square.filled.medium$

#fig("6.14", [混合模型的 QQ 图：（左）空模型，（右）用于混合概率的逻辑斯谛分类 GLM], [#image("../figures/fig_ch06_6_14.svg", width: 100%)])
])

#envblock([注 6.15], [
#bullist((
[
在例6.14中，我们选择了一个包含四个gamma分量和一个Lomax分量的混合分布。选择Lomax分量的原因有两个方面。首先，我们需要一个正则变化尾部来建模数据的重尾性质。其次，我们更偏好Lomax分布而非Pareto分布，因为它能在(6.39)中为我们提供连续密度。例6.14中的结果令人满意。然而，在大多数实际方法中，即使固定Lomax分量的阈值M，这种方法也往往行不通。通常，数据的性质使得所选的gamma混合分布无法充分解释分布主体中的小额数据，在这种情况下，Lomax尾部将协助拟合小额索赔。典型结果是，Lomax部分随后会更关注小额索赔（通过大量小额索赔的对数似然函数），而尾部的拟合结果却很差（因为少数大额索赔对对数似然的贡献不足）。解决这一困境有两种方法。要么使用复合分布，见下文(6.56)，并放弃密度的连续性；这是Fung等\[148\]采用的方法。要么在第一步仅对大的观测拟合Lomax分布，然后在第二步将所有数据拟合完整模型时固定Lomax分布的参数，这是Frei\[138\]采用的方法。这两种方法在真实保险数据上都取得了良好结果。
],
[
关于混合分量数量的最优选择，存在一种渐近理论，我们参考Khalili–Chen\[214\]和Khalili\[213\]。Fung等\[148\]将这种混合分量选择的渐近理论与在这些混合分量内使用LASSO和SCAD正则化进行特征选择相结合。
],
[
在例6.14中，我们仅将混合概率建模为特征依赖的，但没有对gamma混合分量的参数建模。为gamma混合分量引入回归需要在拟合时加以注意。对于与保单无关的形状参数α#sub[1];，…，α#sub[4];，我们可以估计混合分量均值的回归函数，而无需显式指定α#sub[k];，因为这些形状参数在得分方程中消去。然而，这些形状参数在E步中需要用到，该步还要求α#sub[k];的MLE。关于形状参数估计的更多讨论，我们参考第5.3.7节（具有常数形状参数的GLM）和第5.5.4节（双重GLM）。
]
,))
])

== 6.4　截断与删失数据

=== 6.4.1　下截断与右删失

保险中的一个常见问题是我们经常拥有截断或删失的观测值。截断自然发生在我们销售具有免赔额 d \> 0 的保险产品时，因为在这种情况下，只有保险索赔 (Y − d)#sub[+]; 会得到赔付，而低于免赔额 d 的索赔通常不会报告给保险公司。这种情况称为下截断，因为低于免赔额的索赔未被观测到。如果我们对原始索赔 Y ∼ f(⋅;θ) 以下截断点$tau in bb(R)$进行下截断，则得到密度

#eqn("6.41", $ f_(\( tau \, oo \)) \( y \; theta \) = frac(f \( y \; theta \) upright(bold(1))_({ y > tau }), 1 - F \( tau \, theta \)) \, $)

其中 F(⋅;θ) 是与密度 f(⋅;θ) 对应的分布函数。下截断密度 f#sub[(τ,∞)];(y;θ) 仅考虑落入区间 (τ, ∞) 的索赔。显然，我们可以通过改为考虑区间 (−∞, τ\] 来完全类似地定义上截断。图6.15（左图）给出了一个下截断密度的例子，图6.15（右图）给出了一个下截断和上截断密度的例子。

#fig("6.15", [（左图）截断点 τ = 2′000 的下截断伽马密度，以及（右图）截断点为 2′000 和 6′000 的下截断和上截断伽马密度], [#image("../figures/fig_ch06_6_15.svg", width: 100%)])

删失发生在销售具有最高保额 M \> 0 的保险产品时，因为在这种情况下，只有保险索赔$Y and M = min { Y \, M }$会得到赔付，而超过最高保额 M 的确切索赔额可能无法获得。这种情况称为右删失，因为超过 M 的确切索赔额未知。对原始索赔 Y ∼ F(⋅;θ) 以删失点$M in bb(R)$进行右删失，得到分布

#dmath($ F_(Y and M) \( y \; theta \) = F \( y \; theta \) upright(bold(1))_({ y < M }) + upright(bold(1))_({ y gt.eq M }) \, $)

即在删失点 M 处有一个点质量。类似地，通过考虑索赔$Y or M = max { Y \, M }$可以定义左删失。图6.16（左图）展示了删失点 M = 6′000 的右删失伽马分布，图6.16（右图）展示了一个删失点为 2′000 和 6′000 的左删失和右删失示例。

#fig("6.16", [（左图）M = 6′000 的右删失伽马分布，以及（右图）删失点为 2′000 和 6′000 的左删失和右删失伽马分布], [#image("../figures/fig_ch06_6_16.svg", width: 100%)])

在再保险中，通常会将免赔额（也称为自留额）与最高保额结合使用，例如，在自留额 d \> 0 之上、规模为 u \> 0 的超额赔款（XL）保险保障承保索赔

#dmath($ \( Y - d \)_(+) and u = \( Y - d \) upright(bold(1))_({ d lt.eq Y < d + u }) + u upright(bold(1))_({ Y gt.eq d + u }) = \( Y - d \)_(+) - \( Y - \( d + u \) \)_(+) . $)

显然，截断和删失给回归建模带来了一些挑战，因为同时需要考虑密度 f(⋅;θ) 和分布函数 F(⋅;θ) 来估计参数 θ。这两种情况都可理解为缺失数据问题：删失给出了索赔次数，但不一定给出确切的索赔额；截断则还使索赔次数未知。Fung 等\[147\] 使用 EM 算法的一种变体，在专家混合模型中研究了这两种情况。我们在 EDF 框架内将其技术用于右删失或下截断数据。这将在接下来的各节中完成。

=== 6.4.2　右删失下的参数估计

假设有一个固定的删失点 M \> 0，适用于服从 EDF 密度 f(⋅;θ#sub[i];, v#sub[i];∕φ) 的独立观测 Y#sub[i];；为简单起见，本节假设采用绝对连续的 EDF。典范参数 θ = (θ#sub[i];)#sub[1≤i≤n]; 关于观测 Y ∧ M 的（不完全）对数似然函数由下式给出

#eqn("6.42", $ ell_(bold(Y) and M) \( bold(theta) \) = sum_(i : med Y_i < M) log f \( Y_i \; theta_i \, v_i \/ phi \) + sum_(i : med Y_i and M = M) log (1 - F \( M \; theta_i \, v_i \/ phi \)) . $)

我们将其解释为不完全数据问题，因为超过删失点 M 的索赔额 Y#sub[i]; 未知。完全对数似然由下式给出

#dmath($ ell_(bold(Y)) \( bold(theta) \) = sum_(i = 1)^n log f \( Y_i \; theta_i \, v_i \/ phi \) . $)

与 (6.32) 类似，我们计算不完全对数似然的一个下界。我们聚焦于 Y 的一个分量，并在这一考虑中省略 Y#sub[i]; 的下标 i。首先，若 Y ∧ M \< M，则处于索赔额信息完全的情形；显然，在 Y \< M 的情况下，我们有对数似然

#eqn("6.43", $ ell_(Y and M) \( theta \) = ell_Y \( theta \) = frac(Y theta - kappa \( theta \), phi \/ v) + a \( Y \; v \/ phi \) . $)

在第二种情形 Y ∧ M = M 下，我们没有精确的索赔额信息。此时，我们有 M 以上的索赔 Y |#sub[{Y ∧M=M}]; = Y |#sub[{Y ≥M}]; 的条件密度

#eqn("6.44", $ f \( z divides Y gt.eq M \; theta \, v \/ phi \) = frac(f \( z \; theta \, v \/ phi \) upright(bold(1))_({ z gt.eq M }), 1 - F \( M \; theta \, v \/ phi \)) = frac(f \( z \; theta \, v \/ phi \) upright(bold(1))_({ z gt.eq M }), exp { ell_(Y and M) \( theta \) }) \, $)

后者成立，是因为 Y ∧ M = M 在删失点 M 处具有相应的点质量（这里采用绝对连续的 EDF）。选择任意一个与 Y |#sub[{Y ≥M}]; 具有相同支撑的密度 π，并考虑随机变量 Z ∼ π。利用 (6.44) 和最后一行的 EDF 结构，对于 Y ≥ M，我们有

#dmath($ ell_(Y and M) \( theta \) & = integral pi \( z \) log f \( z \; theta \, v \/ phi \) d nu \( z \)\
 & = integral pi \( z \) log (frac(f \( z \; theta \, v \/ phi \) \/ pi \( z \), f \( z divides Y gt.eq M \; theta \, v \/ phi \) \/ pi \( z \))) d nu \( z \)\
 & = integral pi \( z \) log (frac(f \( z \; theta \, v \/ phi \), pi \( z \))) d nu \( z \) + D_(K L) (pi parallel f \( dot.op divides Y gt.eq M \; theta \, v \/ phi \))\
 & gt.eq integral pi \( z \) log (frac(f \( z \; theta \, v \/ phi \), pi \( z \))) d nu \( z \)\
 & = frac(bb(E)_pi \[ Z \] theta - kappa \( theta \), phi \/ v) + bb(E)_pi \[ a \( Z \; v \/ phi \) \] - bb(E)_pi \[ log pi \( Z \) \] =^(upright("def.")) cal(Q) \( theta \; pi \) . $)

这使我们能够仿照 (6.34) 和 (6.35) 考察 E 步和 M 步。

在给定典范参数估计$hat(theta)^(\( t - 1 \))$的情况下，Y ≥ M 时的 E 步表示为

#dmath($ hat(pi)^(\( t \)) & = arg max_pi cal(Q) \( hat(theta)^(\( t - 1 \)) \; pi \) = arg min_pi D_(K L) (pi parallel f \( dot.op divides Y gt.eq M \; hat(theta)^(\( t - 1 \)) \, v \/ phi \))\
 & = f \( dot.op divides Y gt.eq M \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) . $)

这使我们能够计算超过 M 的索赔额的估计，即在$hat(pi)^(\( t \))$下

#eqn("6.45", $ hat(Y)^(\( t \)) = bb(E)_(hat(pi)^(\( t \))) [Z] = integral z thin f \( z \| Y gt.eq M \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) thin d nu \( z \) . $)

注意，这是对删失索赔 Y |#sub[{Y ≥M}]; 的估计。至此完成 E 步。

在 EDF 情形下，M 步考虑删失索赔额 Y ≥ M

#eqn("6.46", $ hat(theta)^(\( t \)) & = arg max_theta cal(Q) \( theta \; hat(pi)^(\( t \)) \) = arg max_theta frac(bb(E)_(hat(pi)^(\( t \))) \[ Z \] theta - kappa \( theta \), phi \/ v)\
 & = arg max_theta ell_(hat(Y)^(\( t \))) \( theta \) \, $)

后者利用了归一化项 a(⋅;v∕φ) 与 θ 的 MLE 无关这一事实。也就是说，(6.46) 描述了在删失观测 Y ≥ M 时、观测$hat(Y)^(\( t \))$下的常规 MLE 步；而若 Y \< M，我们只需使用对数似然 (6.43)。

#block(breakable: false, align(center, image("../figures/fig_ch06_x04.svg", width: 86%)))

注意，上述 EM 算法利用了 EDF 的对数似然 ℓ#sub[Y];(θ) 关于与参数 θ 相互作用的观测呈线性这一性质。我们重新审视第 5.3.7 节的伽马索赔额示例。

#envblock([例 6.16（右删失伽马索赔额）], [
我们重新审视第 5.3.7 节引入的伽马索赔额 GLM。索赔额见图 13.22。共有 n = 656 个观测 Y#sub[i];，取值范围为 16 SEK 至 211’254 SEK。我们在 M = 50′000 处对该数据进行右删失，得到 545 个未删失观测和 111 个等于 M 的删失观测。因此，对于最大的 17% 索赔，我们假设不知道其确切索赔额。我们使用针对右删失数据的 EM 算法为此问题拟合 GLM。

为计算 E 步，我们需要在伽马模型下计算条件期望 (6.45)

#eqn("6.47", $ hat(Y)^(\( t \)) &= integral z thin f \( z \| Y gt.eq M \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) thin d nu \( z \)\
 &= integral_M^oo z thin frac(frac(beta^alpha, Gamma \( alpha \)) z^(alpha - 1) exp { - beta z }, 1 - cal(G) \( alpha \, beta M \)) thin d z med = med alpha / beta frac(1 - cal(G) \( alpha + 1 \, beta M \), 1 - cal(G) \( alpha \, beta M \)) \, $)

其中形状参数 α = v∕φ，尺度参数$beta = - hat(theta)^(\( t - 1 \)) v \/ phi$，见 (5.45)，以及缩放不完全伽马函数

#eqn("6.48", $ cal(G) \( alpha \, y \) = frac(1, Gamma \( alpha \)) integral_0^y z^(alpha - 1) exp { - z } thin d z med in med \( 0 \, 1 \) #h(2em) #h(2em) upright("对所有 ") y in \( 0 \, oo \) . $)

因此，我们得到一个简单公式，可高效计算 E 步；而 M 步正是第 5.3.7 节针对（估计的）数据$hat(bold(Y))^(\( t \))$所解释的伽马 GLM。

建模时，我们完全选用模型 Gamma GLM2 所用的特征，这给出 q + 1 = 7 个回归参数分量；此外，我们将离散参数设为$hat(phi)^(upright(M L E)) = 1.427$，这是模型 Gamma GLM2 中的 MLE。在本例所研究的所有模型中，我们都保持该离散参数固定。第一步，我们仅对右删失数据 Y#sub[i]; ∧ M 拟合一个伽马 GLM。我们称该模型为“crude GLM2”，它低估经验索赔额 28%，因为它忽略了数据存在右删失这一事实。

为初始化针对右删失数据的 EM 算法，我们使用模型 crude GLM2。随后迭代该算法 15 步，达到收敛。结果见表 6.4。我们观察到，对删失数据拟合的模型在完整数据上评估所得的对数似然 ℓ#sub[Y];（此处可获得）与在完整数据上估计的模型 Gamma GLM2 几乎相同。此外，该右删失 EM 算法拟合的模型略微高估了平均索赔额。

#tab("6.4", [完整对数似然与不完全对数似然（右删失 M = 50′000）结果比较], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[对数似然]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散参数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均值]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[相对]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$ell_(bold(Y)) \( hat(theta)^(upright(M L E)) \, hat(phi)^(upright(M L E)) \)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[估计值$hat(phi)^(upright(M L E))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[变化]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM2（完整数据）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];129],
  table.cell(align: left + horizon)[1.427],
  table.cell(align: left + horizon)[25’130],
  table.cell(align: left + horizon)[],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[粗略 GLM2（右删失）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];158],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[18’068],
  table.cell(align: left + horizon)[− 28%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[EM 估计 GLM2（右删失）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];132],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[26’687],
  table.cell(align: left + horizon)[+ 6%]
)
]])

图 6.17 展示了单个索赔层面的估计均值$hat(mu)_i$。x 轴始终给出完整对数似然模型 Gamma GLM2 的估计值。左侧 y 轴显示粗略 GLM 的估计值，右侧显示 EM 算法拟合对应模型（基于右删失数据拟合）的估计值。我们观察到，粗略模型低估了索赔（位于对角线下方），并且在我们示例中最大估计值低于 M = 50#super[′];000（水平虚线）。EM 算法拟合的模型考虑了数据存在右删失这一事实，对删失进行了校正，所得估计值与完整对数似然模型的估计值相当接近。事实上，此处我们在右删失下可能略有高估。请注意，所有这些讨论都是在相同的离散参数估计值$hat(phi)^(upright(M L E))$下进行的。对于完整对数似然情形，均值估计实际上并不需要它，因为它在均值估计的得分方程中相消。然而，合理的离散参数估计对于不完整情形至关重要，因为它会在 E 步中进入$hat(Y)^(\( t \))$，见 (6.47)；因此，这里的注意事项是，我们需要从右删失数据中得到合理的离散参数估计（我们在此未讨论这一点，且这需要进一步研究）。$square.filled.medium$

#fig("6.17", [模型 Gamma GLM2 中估计均值$hat(mu)_i$与（左侧）粗略 GLM 及（右侧）EM 拟合的右删失模型的比较；两个坐标轴均为对数尺度，虚线表示删失点$log \( M \)$], [#image("../figures/fig_ch06_6_17.svg", width: 100%)])
])

=== 6.4.3　下截断下的参数估计

与删失相比，截断下我们拥有的信息更少，因为不仅低于下截断点的索赔额未知，而且我们也不知道在该截断点 τ 以下有多少索赔。假设我们处理的是属于指数离散族（EDF）的响应变量。不完整对数似然由下式给出：

#dmath($ ell_(bold(Y) > tau) \( bold(theta) \) = sum_(i = 1)^n log f \( Y_i \; theta_i \, v_i \/ phi \) - log (1 - F \( tau \; theta_i \, v_i \/ phi \)) \, $)

假设 Y = (Y#sub[i];)#sub[1≤i≤n]; \> τ 汇集了截断点 Y#sub[i]; \> τ 以上的所有索赔，见 (6.41)。我们按照 Fung 等\[147\] 的方法构造完全对数似然；构造方法有多种，但该方案便于参数估计。首先，我们为每个观测到的索赔 Y#sub[i]; \> τ 配上一个独立的计数随机变量 K#sub[i]; ∼ p(⋅;θ#sub[i];, v#sub[i];∕φ)，它确定与截断点以上的索赔 i 相对应的截断点以下索赔数。其次，我们假设这些索赔由独立观测$Z_(i \, 1) \, dots.h \, Z_(i \, K_i) lt.eq tau$几乎处处给出，其分布由 Y#sub[i]; 的未截断版本得到，即我们考虑 Z#sub[i,j]; 的 f(⋅;θ#sub[i];, v#sub[i];∕φ) 的上截断版本。由此得到完全对数似然

#eqn("6.49", $ ell_(\( bold(Y) \, K \, bold(Z) \)) \( theta \) & = sum_(i = 1)^n \(log (frac(f \( Y_i \; theta_i \, v_i \/ phi \), 1 - F \( tau \; theta_i \, v_i \/ phi \)))\
 & quad + log p \( K_i \; theta_i \, v_i \/ phi \) + sum_(j = 1)^(K_i) log (frac(f \( Z_(i \, j) \; theta_i \, v_i \/ phi \), F \( tau \; theta_i \, v_i \/ phi \)))\) \, $)

其中 K = (K#sub[i];)#sub[1≤i≤n];，Z 汇集所有（潜在）索赔 Z#sub[i,j]; ≤ τ，空和设为零。接下来，我们假设 K#sub[i]; 服从几何分布

#eqn("6.50", $ bb(P)_(theta_i) \[ K_i = k \] med = med p \( k \; theta_i \, v_i \/ phi \) med = med F \( tau \; theta_i \, v_i \/ phi \)^k (1 - F \( tau \; theta_i \, v_i \/ phi \)) . $)

正如 Fung 等\[147\] 所强调的，该完全对数似然是一种人工构造，用于支持下截断数据的参数估计。它并不声称真实的未截断数据服从该模型 (6.49)，而是提供了截断点 τ \> 0 以下的一种分布延拓，便于参数估计。也就是说，将此几何分布假设代入 (6.49) 就得到完全对数似然

#eqn("6.51", $ ell_(\( bold(Y) \, bold(K) \, bold(Z) \)) \( bold(theta) \) = sum_(i = 1)^n (log f \( Y_i \; theta_i \, v_i \/ phi \) + sum_(j = 1)^(K_i) log f \( Z_(i \, j) \; theta_i \, v_i \/ phi \)) . $)

在 EDF 内，这使我们能够进行与上文相同的 EM 算法讨论；注意该表达式不再涉及分布函数。我们考虑一个观测 Y#sub[i]; \> τ，并去掉下标 i。由此得到完全观测 (Y, K, Z = (Z#sub[j];)#sub[1≤j≤K];) 和条件密度

#dmath($ f \( k \, z \| y \; theta \, v \/ phi \) = frac(f \( y \, k \, z \; theta \, v \/ phi \), f_(\( tau \, oo \)) \( y \; theta \, v \/ phi \)) = frac(f \( y \, k \, z \; theta \, v \/ phi \), exp { ell_(Y = y > tau) \( theta \) }) \, $)

其中 ℓ#sub[Y \>τ];(θ) 是下截断数据 Y \> τ 的对数似然。选择任意密度 π 对截断点 τ 以下的随机向量 (K, Z) 建模。对于随机向量 (K, Z) ∼ π，我们得到

#dmath($ ell_(Y > tau) \( theta \) & = integral pi \( k \, z \) ell_(Y > tau) \( theta \) d nu \( k \, z \)\
 & = integral pi \( k \, z \) log (frac(f \( Y \, k \, z \; theta \, v \/ phi \) \/ pi \( k \, z \), f \( k \, z divides Y \; theta \, v \/ phi \) \/ pi \( k \, z \))) d nu \( k \, z \)\
 & = integral pi \( k \, z \) log (frac(f \( Y \, k \, z \; theta \, v \/ phi \), pi \( k \, z \))) d nu \( k \, z \) + D_(K L) \( pi parallel f \( dot.op divides Y \; theta \, v \/ phi \) \)\
 & gt.eq integral pi \( k \, z \) log (frac(f \( Y \, k \, z \; theta \, v \/ phi \), pi \( k \, z \))) d nu \( k \, z \)\
 & = bb(E)_pi [ell_(\( bold(Y) \, K \, bold(Z) \)) \( theta \) divides Y] - bb(E)_pi \[ log pi \( K \, Z \) \]\
 & = log f \( Y \; theta \, v \/ phi \) + bb(E)_pi [sum_(j = 1)^K log f \( Z_j \; theta \, v \/ phi \)] - bb(E)_pi \[ log pi \( K \, Z \) \]\
 & =^(upright("def.")) cal(Q) \( theta \; pi \) \, $)

其中倒数第二个等式利用了以下事实：在针对 K 所选的几何分布下，对数似然 (6.51) 具有简单形式；这正是我们从截断点以下概率延拓的这一特定选择中获益的步骤。这里有一个微妙之处。即，ℓ#sub[Y \>τ];(θ) 是下截断数据 Y \> τ 的对数似然，而$log f \( Y \; theta \, v \/ phi \)$是不使用任何下截断的对数似然。

给定典范参数估计$hat(theta)^(\( t - 1 \))$的 E 步为

#dmath($ hat(pi)^(\( t \)) & = arg max_pi cal(Q) \( hat(theta)^(\( t - 1 \)) \; pi \) = arg min_pi D_(K L) (pi parallel f \( dot.op divides Y \; hat(theta)^(\( t - 1 \)) \, v \/ phi \))\
 & = f \( dot.op divides Y \; hat(theta)^(\( t - 1 \)) \, v \/ phi \)\
 & = p \( dot.op \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) product_(j = 1)^K frac(f \( dot.op \; hat(theta)^(\( t - 1 \)) \, v \/ phi \), F \( tau \; hat(theta)^(\( t - 1 \)) \, v \/ phi \)) . $)

后者描述了$sum_(j = 1)^K Z_j$的复合分布，其中计数随机变量 K 服从几何分布，且独立同分布随机变量 Z#sub[1];, Z#sub[2];, … 具有上截断密度$f_(\( - oo \, tau \]) \( dot.op \; hat(theta)^(\( t - 1 \)) \, v \/ phi \)$。这使我们能够计算截断点以下的期望复合索赔

#dmath($ hat(Y)_(lt.eq tau)^(\( t \)) &= bb(E)_(hat(pi)^(\( t \))) [sum_(j = 1)^K Z_j] med = med bb(E)_(hat(pi)^(\( t \))) [K] med bb(E)_(hat(pi)^(\( t \))) [Z_1]\
 &= frac(F \( tau \; hat(theta)^(\( t - 1 \)) \, v \/ phi \), 1 - F \( tau \; hat(theta)^(\( t - 1 \)) \, v \/ phi \)) med integral z thin f_(\( - oo \, tau \]) \( z \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) thin d nu \( z \) . $)

至此完成 E 步。

M 步在 EDF 内考虑

#dmath($ hat(theta)^(\( t \)) & = arg max_theta cal(Q) \( theta \; hat(pi)^(\( t \)) \)\
 & = arg max_theta frac((Y + bb(E)_(hat(pi)^(\( t \))) [sum_(j = 1)^K Z_j]) theta - \( 1 + bb(E)_(hat(pi)^(\( t \))) \[ K \] \) kappa \( theta \), phi \/ v)\
 & = arg max_theta frac(v \( 1 + bb(E)_(hat(pi)^(\( t \))) \[ K \] \), phi) [(frac(Y + hat(Y)_(lt.eq tau)^(\( t \)), 1 + bb(E)_(hat(pi)^(\( t \))) \[ K \])) theta - kappa \( theta \)] . $)

也就是说，M 步应用经典的 MLE 步骤，我们只需改变权重和观测值

#dmath($ v & mapsto & v^(\( t \)) med = med v (1 + bb(E)_(hat(pi)^(\( t \))) [K]) med = med frac(v, 1 - F \( tau \; hat(theta)^(\( t - 1 \)) \, v \/ phi \)) \,\
Y & mapsto & hat(Y)^(\( t \)) med = med frac(Y + hat(Y)_(lt.eq tau)^(\( t \)), 1 + bb(E)_(hat(pi)^(\( t \))) [K]) med = med frac(Y + bb(E)_(hat(pi)^(\( t \))) [K] bb(E)_(hat(pi)^(\( t \))) [Z_1], 1 + bb(E)_(hat(pi)^(\( t \))) [K]) . $)

注意，这里利用了 EDF 的特定结构，特别是我们在此受益于线性性，从而可以得到闭式解。

#block(breakable: false, align(center, image("../figures/fig_ch06_x05.svg", height: 12.4cm)))

#envblock([注记 6.17], [
本质上，上述算法利用了 EDF 中的 MLE 基于观测的充分统计量这一点，而在我们的情形中，该充分统计量为$hat(Y)_i^(\( t \))$。
])

#envblock([例 6.18（下截断索赔额）], [
我们重新审视第 5.3.7 节中引入的伽马索赔额 GLM，另见例 6.16 关于右删失索赔的讨论。我们选择 τ = 1#super[′];000 作为下截断点，即去掉那些主要产生管理费用而索赔补偿相当小的极小索赔。在这一截断点以下有 70 笔索赔，截断点以上剩余 n = 586 笔索赔，可用于下截断情形下的模型拟合。我们使用针对下截断数据的 EM 算法来对此问题拟合 GLM。

为了计算 E 步，我们需要在伽马模型下评估截断概率的条件期望 (6.52)

#dmath($ F \( tau \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) = integral_0^tau frac(beta^alpha, Gamma \( alpha \)) z^(alpha - 1) exp { - beta z } thin d z = cal(G) \( alpha \, beta tau \) \, $)

其中形状参数 α = v∕φ，尺度参数为$beta = - hat(theta)^(\( t - 1 \)) v \/ phi$。与 (6.47) 完全类似，我们有

#dmath($ hat(Z)_1^(\( t \)) &= integral z thin f_(\( oo \, tau \]) \( z \; hat(theta)^(\( t - 1 \)) \, v \/ phi \) thin d nu \( z \) med = med alpha / beta frac(cal(G) \( alpha + 1 \, beta tau \), cal(G) \( alpha \, beta tau \)) . $)

建模时，我们再次选择模型 Gamma GLM2 所使用的特征，这给出 q + 1 = 7 个回归参数分量，此外我们将离散参数设为$hat(phi)^(upright(M L E)) = 1.427$。在本例研究的所有模型中，我们都保持该离散参数固定。第一步，我们仅对下截断数据 Y#sub[i]; \> τ 拟合一个伽马 GLM。我们称该模型为“crude GLM2”，它会高估真实索赔额，因为它忽略了下截断数据这一事实。

为了初始化针对下截断数据的 EM 算法，我们使用模型 crude GLM2。随后我们对该算法迭代 10 步，达到收敛。结果在表 6.5 中给出。我们观察到，在下截断数据上拟合并在完整数据 ℓ#sub[Y]; 上评估所得的对数似然（完整数据在此可用）与在完整数据上估计的模型 Gamma GLM2 相同。此外，这个由下截断 EM 算法拟合的模型略微低估了平均索赔额。

#tab("6.5", [完整对数似然与不完全对数似然（下截断 τ = 1#super[′];000）结果的比较], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[对数似然]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散参数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[相对]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$ell_(bold(Y)) \( hat(theta)^(upright(M L E)) \, hat(phi)^(upright(M L E)) \)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[估计$hat(phi)^(upright(M L E))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[变化]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma GLM2（完整数据）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];129],
  table.cell(align: left + horizon)[1.427],
  table.cell(align: left + horizon)[25’130],
  table.cell(align: left + horizon)[],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[粗略 GLM2（下截断）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];133],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[26’879],
  table.cell(align: left + horizon)[+ 7%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[EM 估计的 GLM2（下截断）]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[− 7#super[′];129],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[24’900],
  table.cell(align: left + horizon)[− 1%]
)
]])

图 6.18 展示了个体索赔层面上的估计均值$hat(mu)_i$。x 轴始终给出完全对数似然模型 Gamma GLM2 的估计值。左侧 y 轴显示粗略 GLM 的估计值，右侧显示 EM 算法拟合对应模型的估计值（基于下截断数据拟合）。我们观察到，粗略模型高估了索赔额（位于橙色对角线上方），尤其是预期索赔额较低的索赔。考虑到我们拥有下截断数据这一事实，EM 算法拟合的模型对截断进行了校正，所得估计值与完全对数似然模型的估计值几乎完全一致。我们再次指出，我们使用相同的离散参数估计$hat(phi)^(upright(M L E))$，而从下截断数据中选择一个合理值仍是一个有待解决的问题。$square.filled.medium$

#fig("6.18", [Gamma GLM2 模型中的估计均值$hat(mu)_i$与（lhs）粗略 GLM 及（rhs）EM 拟合的下截断模型的比较；两坐标轴均采用对数刻度], [#image("../figures/fig_ch06_6_18.svg", width: 100%)])
])

#envblock([例 6.19（零截断索赔次数与障碍 Poisson 模型）], [
在第5.3.6节中，我们一直在研究 ZIP 模型，该模型为零索赔事件 {N = 0} 分配了额外的概率权重。该模型可以理解为一个分层模型，其中潜变量 Z 表示是否存在额外零索赔，见(5.41)。在这种情况下，我们得到泊松分布与退化分布的混合分布。例5.25中的拟合是通过使用通用优化器以暴力方式完成的，但我们也可以对混合分布使用 EM 算法。

对额外零建模的另一种方法是障碍方法，它将下截断计数分布与零点处的点质量结合起来。对于泊松情形，这可写为，见(5.42)，

#eqn("6.54", $ f_(upright("hurdle Poisson")) \( k \; lambda \, v \, pi_0 \) = cases(delim: "{", pi_0 & upright("对所有 ") k = 0 \,, \( 1 - pi_0 \) frac(e^(- v lambda) frac(\( v lambda \)^k, k !), 1 - e^(- v lambda)) & upright("对所有 ") k in bb(N) \,) $)

其中 π#sub[0]; ∈ (0, 1) 且 λ, v \> 0。如果忽略任何观测 {N = 0}，我们得到下截断泊松模型，也称为零截断泊松（ZTP）模型。该 ZTP 模型可以用针对下截断数据的 EM 算法进行拟合。下面我们仅考虑满足 N#sub[i]; \> 0 的保险保单 i。ZTP 模型 N \> 0 的对数似然由下式给出（我们仅考虑单个成分，并省略记号中的下标）

#eqn("6.54", $ theta med mapsto med ell_(N > 0) \( theta \) = N theta - v e^theta - log \( N ! \) + N log \( v \) - log \( 1 - e^(- v e^theta) \) \, $)

其中风险暴露 v \> 0 且典范参数$theta in bold(Theta) = bb(R)$满足$lambda = exp { theta }$。ZTP 模型为随机变量 K 提供如下几何分布（针对截断点以下的索赔次数），见(6.50)，

#dmath($ bb(P)_theta \[ K = k \] med = med bb(P)_theta \[ N = 0 \]^k med bb(P)_theta \[ N > 0 \] med = med e^(- k v e^theta) (1 - e^(- v e^theta)) . $)

根据(6.51)，这给出我们的完全对数似然（注意对所有 j，Z#sub[j]; = 0）

#dmath($ ell_(\( N \, K \, Z \)) \( theta \) &= N theta - v e^theta - log \( N ! \) + N log \( v \) + sum_(j = 1)^K (Z_j theta - v e^theta - log \( Z_j ! \) + Z_j log \( v \))\
 &= N theta - (1 + K) v e^theta - log \( N ! \) + N log \( v \) . $)

现在我们可以直接应用针对下截断数据的简化版 EM 算法。对于 E 步，在给定参数$hat(theta)^(\( t - 1 \))$时，我们有

#dmath($ hat(K)^(\( t \)) = frac(bb(P)_(hat(theta)^(\( t - 1 \))) \[ N = 0 \], 1 - bb(P)_(hat(theta)^(\( t - 1 \))) \[ N = 0 \]) = frac(e^(- v e^(hat(theta)^(\( t - 1 \)))), 1 - e^(- v e^(hat(theta)^(\( t - 1 \))))) #h(2em) upright(" 且 ") #h(2em) hat(Z)_1^(\( t \)) = 0 . $)

这为我们提供了估计权重和观测值（令 Y = N∕v）

#eqn("6.55", $ v^(\( t \)) = v (1 + hat(K)^(\( t \))) = frac(v, 1 - e^(- v e^(hat(theta)^(\( t - 1 \))))) #h(2em) upright(" 且 ") #h(2em) hat(Y)^(\( t \)) = frac(Y, 1 + hat(K)^(\( t \))) = N / v^(\( t \)) . $)

因此，EM 算法迭代泊松 MLEs，且 E 步在循环的每一步相应地修改权重 v#super[(t)];。我们注意到，ZTP 模型具有 EF 表示，使得可以直接估计相应参数而无需使用 EM 算法，见下文注6.20。

我们重新考察法国 MTPL 索赔频率数据，特别地，我们使用模型 Poisson GLM3 作为基准，参见表5.5和表5.10。特征工程完全按照模型 Poisson GLM3 进行。然后，我们从学习数据$cal(L)$中仅选择已发生至少一次索赔的保险保单，即 N#sub[i]; \> 0。在 n = 610#super[′];206 份保险保单中，这些保单为 m = 22#super[′];434 份。因此，我们仅考虑全部保险保单的 m∕n = 3.68%，并对这些数据拟合下截断对数似然（ZTP 模型）

#dmath($ ell_(bold(N) > 0) \( bold(beta) \) = sum_(i = 1)^m N_i theta_i - v_i e^(theta_i) - log \( N_i ! \) + N_i log \( v_i \) - log \( 1 - e^(- v_i e^(theta_i)) \) \, $)

其中 1 ≤ i ≤ m 遍历所有至少有一次索赔的保险单，且典范参数 θ#sub[i]; 由线性预测器 θ#sub[i]; = 〈β, x#sub[i];〉 给出。我们使用针对下截断数据的 EM 算法拟合该模型。在每次循环中，这要求按照 (6.55) 调整偏移项$o_i^(\( t \)) = log \( v_i^(\( t \)) \)$；关于偏移项的讨论参见第 5.2.3 节。EM 算法经过约 75 次迭代后收敛，见图 6.19（左侧）。

#fig("6.19", [（左侧）泊松障碍情形下下截断数据的 EM 算法收敛性；（右侧）在所有数据$cal(L)$上拟合的泊松 GLM 与仅在 N#sub[i]; \> 0 的保单上拟合的泊松 GLM 的典范参数。], [#image("../figures/fig_ch06_6_19.svg", width: 100%)])

在第一次分析中，我们不考虑泊松障碍模型，而只是考虑泊松 GLM3 模型。然而，这个含回归参数 β 的泊松模型仅对数据 N#sub[i]; \> 0 进行拟合（确切地说，是使用针对下截断数据 N#sub[i]; \> 0 的 EM 算法结果）。所得的预测模型见表 6.7。我们观察到，仅在数据 N#sub[i]; \> 0 上拟合的泊松 GLM3 模型显然不具竞争力，即我们不能简单地将该估计模型外推到 {N#sub[i]; = 0}。这种外推得到的泊松 GLM 具有过大的平均频率 15.11%，见表 6.7 的最后一列；这一偏误在图 6.19（右侧）中清晰可见，其中比较了两种拟合。由此我们得出结论：要么泊松模型假设总体上与数据不符，要么我们存在超额零（若仅考虑至少有一次索赔的保单，这些超额零不会影响估计程序）。让我们仅在至少有一次索赔的保单上（ZTP 模型）比较样本外下截断对数似然 ℓ#sub[N\>0];。我们观察到，EM 拟合模型对数据提供了更好的描述，因为与在所有数据$cal(L)$上拟合的模型相比，我们得到了更大的对数似然（即 ZTP 对数似然为 − 0.2195 对 − 0.2278）。因此，当仅在这些下截断索赔次数上拟合时，下截断拟合程序在 {N#sub[i]; \> 0} 上找到了更好的模型。

该分析得出结论：我们需要拟合完整的障碍泊松模型 (6.53)。也就是说，我们不能简单外推在零截断泊松对数似然 ℓ#sub[N\>0]; 上拟合的模型，因为通常$pi_0 \( bold(x)_i \) eq.not exp { - v_i e^(chevron.l bold(beta) \, bold(x)_i chevron.r) }$，后者来自回归参数为 β 的泊松 GLM。我们用指示是否有索赔的逻辑伯努利 GLM 对零索赔概率 π#sub[0];(x#sub[i];) 建模。我们针对描述是否有索赔的指示变量，建立 p(x#sub[i];) = 1 − π#sub[0];(x#sub[i];) 的逻辑 GLM。与泊松模型相比的困难在于，我们不能像泊松情形那样容易地把时间风险暴露 v#sub[i]; 作为按时间比例变量纳入。因此我们作如下考虑。逻辑伯努利 GLM 中的典范连接是 p ∈ (0, 1) 上的 logit 函数$p mapsto upright(l o g i t) \( p \) = log \( p \/ \( 1 - p \) \) = log \( p \) - log \( 1 - p \)$。通常，在我们的应用中，由于索赔是稀有事件，p ≪ 1 相当小。这意味着$log \( p \/ \( 1 - p \) \) approx log \( p \)$，即对于较小的发生概率 p，logit 连接的表现与对数连接相似。这促使我们将对数风险暴露$log v_i$作为偏移项纳入逻辑概率。即我们作出如下模型假设

#dmath($ \( bold(x) \, v \) med mapsto med upright(l o g i t) \( p \( bold(x)_i \, v_i \) \) = log \( v_i \) + chevron.l tilde(bold(beta)) \, bold(x)_i chevron.r \, $)

带有偏移项$o_i = log \( v_i \)$和回归参数$tilde(bold(beta)) in bb(R)^(q + 1)$。我们使用 R 命令 glm，并设定 family=binomial() 来拟合该模型。所得结果使我们能够按如下方式定义估计的障碍泊松模型；回忆 p(x#sub[i];, v#sub[i];) = 1 − π#sub[0];(x#sub[i];, v#sub[i];)，

#dmath($ f_(upright("hurdle Poisson")) \( k \; bold(x)_i \, v_i \) = cases(delim: "{", 1 - p \( bold(x)_i \, v_i \) = (1 + exp { log \( v_i \) + chevron.l tilde(bold(beta)) \, bold(x)_i chevron.r })^(- 1) & upright("对所有 ") k = 0 \,, frac(p \( bold(x)_i \, v_i \), 1 - e^(- mu \( bold(x)_i \, v_i \))) thin e^(- mu \( bold(x)_i \, v_i \)) frac(mu \( bold(x)_i \, v_i \)^k, k !) & upright("对所有 ") k in bb(N) \,) $)

其中$tilde(bold(beta)) in bb(R)^(q + 1)$是来自逻辑伯努利 GLM 的回归参数，而$mu \( bold(x)_i \, v_i \) = v_i exp chevron.l bold(beta) \, bold(x)_i chevron.r$是在下截断数据 N#sub[i]; \> 0 上使用 EM 算法估计的泊松 GLM（ZTP 模型）。结果列于表 6.6。

#tab("6.6", [运行时间、参数个数、AIC、样本内与样本外偏差损失（单位为 10#super[−2];），以及泊松零模型和泊松、负二项、ZIP 与障碍泊松 GLM 的样本内平均频率], [#tablebody[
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
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[NB GLM3 $hat(alpha)_(upright(N B))^(upright(M L E)) = 1.810$]],
  table.cell(align: left + horizon)[85 s],
  table.cell(align: left + horizon)[51],
  table.cell(align: left + horizon)[192’113],
  table.cell(align: left + horizon)[20.722],
  table.cell(align: left + horizon)[20.674],
  table.cell(align: left + horizon)[7.38%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP GLM3（零模型 π#sub[0];）]],
  table.cell(align: left + horizon)[270 s],
  table.cell(align: left + horizon)[51],
  table.cell(align: left + horizon)[192’393],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[7.37%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[障碍泊松 GLM3]],
  table.cell(align: left + horizon)[300 s],
  table.cell(align: left + horizon)[100],
  table.cell(align: left + horizon)[191’851],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[7.39%]
)
]])

#tab("6.7", [参数个数、全部数据上的样本内和样本外偏差损失（单位为 10#super[−2];）、样本外下截断对数似然 ℓ#sub[N\>0];，以及泊松零模型、全部数据上拟合的泊松 GLM3 模型$cal(L)$和仅在 N#sub[i]; \> 0 的数据上拟合的模型的样本内平均频率], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(colspan: 2, fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ℓ #sub[N\>0];]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于全部数据拟合的泊松 GLM3]],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[− 0.2278],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 N#sub[i]; \> 0 拟合的泊松 GLM3]],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[28.064],
  table.cell(align: left + horizon)[28.211],
  table.cell(align: left + horizon)[− 0.2195],
  table.cell(align: left + horizon)[15.11%]
)
]])

表 6.6 将障碍泊松模型与表 5.10 中研究的方法进行比较。首先，拟合障碍泊松模型更耗时，EM 算法需要一些时间，而且我们需要拟合伯努利逻辑 GLM，其复杂度与拟合 Poisson GLM3 模型相似。从 AIC 来看，结果令人信服。障碍泊松模型为是否发生索赔的指示变量提供了极好的模型（此处优于 ZIP GLM3 模型）。它还尝试对所有至少有一次索赔的保险保单最优地拟合一个 ZTP 模型。这也可以从表 6.8 中看出，该表确定了发生不同索赔次数的保单的期望数量。

#tab("6.8", [按给定索赔次数 ClaimNb 列出的观察保单数量与预测保单数量的列联表（样本内）], [#tablebody[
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
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[观察到的保单数量]],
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
  table.cell(align: left + horizon)[4],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[ZIP 预测的保单数量]],
  table.cell(align: left + horizon)[587’829],
  table.cell(align: left + horizon)[21’094],
  table.cell(align: left + horizon)[1’191],
  table.cell(align: left + horizon)[79],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[4],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Hurdle Poisson 预测的保单数量]],
  table.cell(align: left + horizon)[587’772],
  table.cell(align: left + horizon)[21’119],
  table.cell(align: left + horizon)[1’233],
  table.cell(align: left + horizon)[76],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[1]
)
]])

我们通过得出以下结论来结束本示例：Hurdle Poisson 模型提供了最佳描述，代价是使用了更多参数。ZIP 模型也可以提升到类似水平，然而，我们认为拟合 Hurdle 方法更为方便，另见下文注 6.20。特别地，Hurdle 方法中的特征工程似乎更简单，因为不同效应被清晰分离，而在 ZIP 方法中，对超额零进行恰当建模更为困难，另见代码清单 5.10。本示例到此结束。$square.filled.medium$
])

#envblock([注 6.20], [
在 (6.54) 中，我们考虑了针对不同风险暴露 v \> 0 的 ZTP 模型。若将这些风险暴露设为 v = 1，则得到 ZTP 对数似然

#dmath($ ell_(N > 0) \( theta \) = N theta - (e^theta + log \( 1 - e^(- e^theta) \)) - log \( N ! \) . $)

注意，这描述了一个单参数线性指数族，其累积量函数为

#dmath($ kappa \( theta \) = e^theta + log \( 1 - e^(- e^theta) \) \, $)

其中典范参数位于有效域$theta in bold(Theta) = bb(R)$内。该指数族模型的均值由下式给出

#dmath($ mu = bb(E)_theta \[ N \] = kappa' \( theta \) = frac(e^theta, 1 - e^(- e^theta)) = frac(lambda, 1 - e^(- lambda)) \, $)

其中令 λ = e#super[θ];。方差由下式给出

#dmath($ upright(V a r)_theta \( N \) med = med kappa^('') \( theta \) med = med mu (frac(e^lambda - (1 + lambda), e^lambda - 1)) med = med mu (1 - mu e^(- lambda)) med > med 0 . $)

注意，方括号中的项为正但小于 1。后者意味着 ZTP 模型具有欠离散性。除 EM 算法之外，我们也可以直接为这个 ZTP 模型拟合 GLM。唯一困难是我们需要适当地纳入时间风险暴露。原始 Poisson 模型表明，如果我们选择典范参数等于线性预测变量，就应当将对数化的风险暴露作为偏移项纳入线性预测变量。沿着这一思路，如果我们选择 ZTP 模型的典范连接 h = (κ#super[′];)#super[−1];，则得到典范参数 θ 等于线性预测变量 〈β, x〉，并且可以直接将对数化的风险暴露作为偏移项纳入典范参数，见 (5.25)。这使我们能够使用 Fisher 得分法直接拟合带有风险暴露的该 ZTP 模型。在对数似然函数为凹函数的情形下，结果将与例 6.19 中得到的 EM 算法解完全相同；事实上，这种直接方法更直接且更节省时间。对其他 Hurdle 模型也可进行类似考虑。
])

=== 6.4.4　复合模型

在数据无法由单个 EDF 分布建模的情形下，我们在第 6.3.1 节中提倡使用混合分布。或者，也可以考虑对密度进行复合，从而得到所谓的复合模型（也称为拼接模型）。这一思想由 Cooray–Ananda \[81\] 和 Scollnik \[332\] 引入精算文献。假设我们有两个绝对连续密度 f#super[(i)];(⋅;θ#sub[i];)，其对应的分布函数为 F#super[(i)];(⋅;θ#sub[i];)，i = 1, 2。通过考虑以下复合密度，可以在拼接值 τ 处并以权重 p ∈ (0, 1) 轻松地将这两个密度复合起来

#eqn("6.56", $ f \( y \; p \, theta_1 \, theta_2 \) = p frac(f^(\( 1 \)) \( y \; theta_1 \) upright(bold(1))_({ y lt.eq tau }), F^(\( 1 \)) \( tau \; theta_1 \)) + \( 1 - p \) frac(f^(\( 2 \)) \( y \; theta_2 \) upright(bold(1))_({ y > tau }), 1 - F^(\( 2 \)) \( tau \; theta_2 \)) \, $)

假设两个分母均非零。在此记号下，我们将拼接值 τ 视为由建模者选择的超参数，而不是由数据估计。鉴于 (6.41)，我们可以用下截断密度和上截断密度将其改写为

#dmath($ f \( y \; p \, theta_1 \, theta_2 \) med = med p med f_(\( - oo \, tau \])^(\( 1 \)) \( y \; theta_1 \) + \( 1 - p \) med f_(\( tau \, oo \))^(\( 2 \)) \( y \; theta_2 \) . $)

在此记号下，我们看到复合模型也可以解释为混合模型：其混合概率为 p ∈ (0, 1)，混合密度$f_(\( - oo \, tau \])^(\( 1 \))$和$f_(\( tau \, oo \))^(\( 2 \))$的支集分别为 (∞, τ\] 和 (τ, ∞)，且互不相交。

这些互不相交的支集使 MLE 更为简单，即我们无需依赖“混合分布的 EM 算法”来拟合该模型。Y ∼ f(y;p, θ#sub[1];, θ#sub[2];) 的对数似然为

#dmath($ ell_(bold(Y)) \( p \, theta_1 \, theta_2 \) & = (log \( p \) + log f_(\( - oo \, tau \])^(\( 1 \)) \( Y \; theta_1 \)) upright(bold(1))_({ Y lt.eq tau })\
 & quad + (log \( 1 - p \) + log f_(\( tau \, oo \))^(\( 2 \)) \( Y \; theta_2 \)) upright(bold(1))_({ Y > tau }) . $)

这表明，在复合情形下，对数似然能够很好地解耦，所有参数都可以直接用 MLE 估计：参数 θ#sub[1]; 使用所有小于或等于 τ 的观测，参数 θ#sub[2]; 使用所有大于 τ 的观测，而 p 则通过拼接点 τ 以下和以上的索赔比例来估计。这一点对零模型成立，对针对 θ#sub[1];、θ#sub[2]; 和 p 的 GLM 方法也同样成立。

尽管如此，EM 算法仍可用于参数估计，即截断情形可能需要使用“截断数据的 EM 算法”。或者，我们也可以使用“删失数据的 EM 算法”来估计截断密度，因为我们知道拼接点 τ 以上和以下的索赔次数，因此可以对这些索赔进行右删失或左删失。后者可能使估计过程更加稳定，因为我们在参数估计中使用了更多信息，即两个截断密度将不再相互独立，因为它们同时考虑了所有索赔次数（但由于删失，索赔额并不相同）。

对于复合模型，有时要求密度具有更强的正则性；例如，我们可能要求在拼接点处密度连续，由此给出混合概率

#dmath($ p med = med frac(f^(\( 2 \)) \( tau \; theta_2 \) F^(\( 1 \)) \( tau \; theta_1 \), f^(\( 1 \)) \( tau \; theta_1 \) \( 1 - F^(\( 2 \)) \( tau \; theta_2 \) \) + f^(\( 2 \)) \( tau \; theta_2 \) F^(\( 1 \)) \( tau \; theta_1 \)) . $)

这会减少待估计参数的数量，但会使得分方程更加复杂。如果对 τ 提出微分条件，则得到如下要求

#dmath($ p med = med frac(f_y^(\( 2 \)) \( tau \; theta_2 \) F^(\( 1 \)) \( tau \; theta_1 \), f_y^(\( 1 \)) \( tau \; theta_1 \) \( 1 - F^(\( 2 \)) \( tau \; theta_2 \) \) + f_y^(\( 2 \)) \( tau \; theta_2 \) F^(\( 1 \)) \( tau \; theta_1 \)) \, $)

其中$f_y^(\( i \)) \( y \; theta_i \)$表示关于 y 的一阶导数。结合连续性，这给出了在 τ 处可微的要求

#dmath($ frac(f^(\( 2 \)) \( tau \; theta_2 \), f^(\( 1 \)) \( tau \; theta_1 \)) = frac(f_y^(\( 2 \)) \( tau \; theta_2 \), f_y^(\( 1 \)) \( tau \; theta_1 \)) . $)

这同样会减少参数估计中的自由度，但会使得分方程更加复杂。此处不再给出示例，并结束本节；我们将在下文第 11.3.2 节中考虑深度复合回归模型，其中用一个固定分位数水平所对应的分位数来替代固定的拼接点。
