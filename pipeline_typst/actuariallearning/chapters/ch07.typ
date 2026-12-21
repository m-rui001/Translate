#import "../template.typ": *

= 第 7 章　深度学习

接下来，我们介绍深度学习模型。在本章中，这些深度学习模型将基于全连接前馈神经网络。我们将这些网络呈现为 GLM 的扩展。这些网络自身执行特征工程。我们讨论网络如何实现这一点，并解释网络如何用于预测建模。关于基于网络的深度学习，文献数量正迅速增长，经典参考文献是 Goodfellow 等\[166\] 的著作，不过，围绕开源深度学习库 TensorFlow \[2\]、Keras \[77\] 或 PyTorch \[296\] 的大量教程也极好地概述了该领域的最先进技术。

== 7.1　深度学习与表示学习

在第 5 章关于 GLM 的内容中，我们一直通过如下回归函数对给定特征 x 时响应变量 Y 的均值结构进行建模，见 (5.6)，

#eqn("7.1", $ bold(x) med mapsto med mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = g^(- 1) chevron.l bold(beta) \, bold(x) chevron.r . $)

关键假设一直是，回归函数 (7.1) 为数据 (Y, x) 的期望值$bb(E)_(theta \( bold(x) \)) \[ Y \]$提供了合理的函数描述。如第 5.2.2 节所述，这通常需要对 x 进行人工特征工程，将特征信息转化为恰当的结构形式。

与人工特征工程不同，深度学习旨在通过不同变换对信息进行加工，从而在统计模型内部执行自动化特征工程。深度学习使用一个有限的函数序列 (z#super[(m)];)#sub[1≤m≤d];，称为层，

#dmath($ bold(z)^(\( m \)) : { 1 } times bb(R)^(q_(m - 1)) arrow.r { 1 } times bb(R)^(q_m) \, $)

其（固定）维度为$q_m in bb(N)$，1 ≤ m ≤ d，且初始化 q#sub[0]; = q 是（原始）特征信息$bold(x) in cal(X) subset { 1 } times bb(R)^q$的维度。这些层中的每一层都给出特征的新表示，也就是说，在第 m 层之后，我们得到原始特征$bold(x) in cal(X)$的 q#sub[m]; 维表示

#eqn("7.2", $ bold(z)^(\( m : 1 \)) \( bold(x) \) =^(upright("def.")) (bold(z)^(\( m \)) compose dots.h.c compose bold(z)^(\( 1 \))) \( bold(x) \) in { 1 } times bb(R)^(q_m) . $)

注意，第一个分量始终恒等于 1。因此，我们称 x 的表示$bold(z)^(\( m : 1 \)) \( bold(x) \) in { 1 } times bb(R)^(q_m)$为 q#sub[m]; 维。

深度学习现在假设我们有$d in bb(N)$个适当的变换（层）z#super[(m)];，1 ≤ m ≤ d，使得 z#super[(d:1)];(x) 提供原始特征$bold(x) in cal(X)$的一个合适的 q#sub[d]; 维表示，该表示随后进入 GLM

#eqn("7.3", $ mu \( bold(x) \) = bb(E)_(theta \( bold(x) \)) [Y] = g^(- 1) chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, $)

其连接函数为$g : cal(M) arrow.r bb(R)$，回归参数为$bold(beta) in bb(R)^(q_d + 1)$。这种回归架构称为深度为$d in bb(N)$的前馈网络，因为信息 x 在进入最终 GLM 之前，会沿一条有向无环（前馈）路径经过 d 层 z#super[(1)];，…，z#super[(d)];。

每一层 z#super[(m)]; 都涉及参数。成功的深度学习会同时将这些参数以及回归参数 β 拟合到可用的学习数据$cal(L)$，从而在测试数据$cal(T)$上获得最优预测模型。也就是说，学习得到的模型应当对未见数据实现最优泛化；关于预测建模，参见第4章。因此，最优表示学习的过程也是模型拟合过程的一部分。与 GLM 不同，所得对数似然函数关于其参数是非凹的，因为每一层通常都涉及非线性变换。这使模型拟合成为一项挑战。深度学习中最先进的模型拟合使用梯度下降算法的变体，我们已在第6.2.4节中见过这些算法。

注 7.1. 表示学习 x↦z#super[(d:1)];(x) 与 Mercer 核\[272\] 密切相关。如果有一个具有特征 x#sub[1];，…，x#sub[n]; 的组合，则通过考虑矩阵即可得到 Mercer 核

#eqn("7.4", $ upright(bold(K)) = (K \( bold(x)_i \, bold(x)_j \))_(1 lt.eq i \, j lt.eq n) = (⟨bold(z)^(\( d : 1 \)) \( bold(x)_i \) \, bold(z)^(\( d : 1 \)) \( bold(x)_j \)⟩)_(1 lt.eq i \, j lt.eq n) med in med bb(R)^(n times n) . $)

在许多回归问题中可以证明，可以等价地使用设计矩阵或 Mercer 核$upright(bold(K)) in bb(R)^(n times n)$进行计算。Mercer 核不需要完全知道学到的表示 z#super[(d:1)];(x#sub[i];)，而只需知道 z#super[(d:1)];(x#sub[i];) 与 z#super[(d:1)];(x#sub[j];) 之间的差异，该差异由标量积 K(x#sub[i];, x#sub[j];) 度量。这也与词嵌入中的余弦相似度密切相关，见 (10.11)。于是，该方法将寻找最优表示学习替换为针对给定数据寻找最优 Mercer 核；这在机器学习中称为核技巧。

== 7.2　通用前馈神经网络

前馈神经（FN）网络使用 (7.2)–(7.3) 中的特殊层 z#super[(m)];，其分量称为神经元。本节将详细讨论和研究这一内容。

=== 7.2.1　前馈神经网络的构建

FN 网络是类型 (7.3) 的回归函数，其中各层（1 ≤ m ≤ d）的每个神经元$z_j^(\( m \))$（1 ≤ j ≤ q#sub[m];）均具有 GLM 的结构；第一个分量$z_0^(\( m \)) = 1$始终充当截距，且无需任何建模。

第一个重要选择是激活函数$phi.alt : bb(R) arrow.r bb(R)$，它充当逆连接函数 g#super[−1]; 的角色。为了进行非线性表示学习，该激活函数也应当是非线性的。最常用的激活函数选择列于表 7.1。

#tab("7.1", [非线性激活函数及其导数的常用选择；最后两个例子不是严格单调的], [#tablebody[
#table(
  columns: 3,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[激活函数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[导数]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Sigmoid（logistic）激活函数]],
  table.cell(align: left + horizon)[ϕ(x) = (1 + e #super[−x];)#super[−1];],
  table.cell(align: left + horizon)[ϕ′ = ϕ(1 − ϕ)],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[双曲正切激活函数]],
  table.cell(align: left + horizon)[$phi.alt \( x \) = tanh \( x \)$],
  table.cell(align: left + horizon)[ϕ′ = 1 − ϕ #super[2];],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[指数激活函数]],
  table.cell(align: left + horizon)[$phi.alt \( x \) = exp \( x \)$],
  table.cell(align: left + horizon)[ϕ′ = ϕ],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[阶跃函数激活函数]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[修正线性单元（ReLU）激活函数]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[]
)
]])

表 7.1 中的前三个例子是具有简单导数的光滑函数，见表 7.1 的最后一列。导数简单是模型拟合中梯度下降算法的一个优势。ReLU 激活函数在 x ≠ 0 处的导数由阶跃函数激活给出，而在 0 处通常考虑一个次梯度。我们简要评述这些激活函数。

#bullist((
[
我们主要将使用双曲正切激活函数
#dmath($ x med mapsto med tanh \( x \) med = med frac(e^x - e^(- x), e^x + e^(- x)) med = med 2 (1 + e^(- 2 x))^(- 1) - 1 med in med \( - 1 \, 1 \) . $)
图 7.1 展示了双曲正切激活函数。
#fig("7.1", [在（固定）权重 w ∈{1∕5, 1, 5} 和 x ∈ (−10, 10) 下的双曲正切激活函数$x mapsto tanh \( w x \) in \( - 1 \, 1 \)$], [#image("../figures/fig_ch07_7_1.png", width: 76%)])
双曲正切激活函数关于原点反对称，值域为 (−1, 1)。这种反对称性和有界性在拟合深度 FN 网络架构时是一个优势。因此，我们通常相对其他激活函数更偏好双曲正切激活函数。
],
[
sigmoid 激活函数对应于 Bernoulli 和分类 EF 中使用的逻辑函数，见第 2.1.2 节和第 5.7 节。通过设置$phi.alt \( x \) = \( tanh \( x \/ 2 \) + 1 \) \/ 2$，可由双曲正切激活函数得到 sigmoid 激活函数。
],
[
阶跃函数激活在实际应用中并不真正使用。然而，它能提供良好的解释，并将 FN 网络与回归树和分类树（CARTs）理论联系起来；关于 CARTs，参见 Breiman 等\[54\]。
],
[
当值域应单侧有界时，指数激活函数是一个良好的可微选择。
],
[
ReLU 激活函数也称为铰链函数或斜坡函数。这是机器学习社区的首选。然而，我们通常不使用它，因为根据我们的经验，与双曲正切激活函数相比，它在拟合方面的稳健性较差。这可能有两个原因：首先，ReLU 激活是无界的；其次，它在 x \< 0 时恒等于零，这意味着对 x 的负取值没有敏感性。
]
,))

#overview[具有激活函数 ϕ 的 FN 层是一个映射]

#eqn("7.5", $ bold(z)^(\( m \)) & : { 1 } times bb(R)^(q_(m - 1)) arrow.r { 1 } times bb(R)^(q_m)\
bold(z) & mapsto bold(z)^(\( m \)) \( bold(z) \) = (1 \, z_1^(\( m \)) \( bold(z) \) \, dots.h \, z_(q_m)^(\( m \)) \( bold(z) \))^top \, $)

#overview[对于 1 ≤ j ≤ q#sub[m]; 具有神经元]

#eqn("7.6", $ z_j^(\( m \)) \( bold(z) \) = phi.alt chevron.l bold(w)_j^(\( m \)) \, bold(z) chevron.r = phi.alt (sum_(l = 0)^(q_(m - 1)) w_(l \, j)^(\( m \)) z_l) \, $)

#overview[具有给定的网络权重$bold(w)_j^(\( m \)) = \( w_(l \, j)^(\( m \)) \)_(0 lt.eq l lt.eq q_(m - 1)) in bb(R)^(q_(m - 1) + 1)$。]

#envblock([解释], [
每个神经元$bold(z) mapsto z_j^(\( m \)) \( bold(z) \)$描述一个 GLM 回归函数，其连接函数为 ϕ#super[−1];，回归参数为$bold(w)_j^(\( m \)) in bb(R)^(q_(m - 1) + 1)$，用于特征$bold(z) in { 1 } times bb(R)^(q_(m - 1))$。这些 GLM 回归函数可解释为数据压缩，即在每个神经元中，q#sub[m−1]; 维特征 z 被投影为一个实数$chevron.l bold(w)_j^(\( m \)) \, bold(z) chevron.r in bb(R)$，随后由 ϕ 进行（非线性）激活。由于这会导致大量信息损失，我们在 FN 层 z#super[(m)]; 中执行该数据压缩过程 q#sub[m]; 次，使得$\( z_j^(\( m \)) \( bold(z) \) \)_(1 lt.eq j lt.eq q_m)$中的每个神经元表示输入 z 的不同投影。选择合适的权重$bold(w)_j^(\( m \))$将使我们能够从 z 中提取关键特征信息，从而为当前回归任务获得良好的解释变量。
])

#overview[深度为$d in bb(N)$的 FN 网络通过组合 d 个 FN 层 z#super[(1)];、……、z#super[(d)]; 获得，从而得到映射]

#eqn("7.7", $ bold(z)^(\( d : 1 \)) : { 1 } times bb(R)^(q_0 = q) & arrow.r & { 1 } times bb(R)^(q_d) #h(2em) \
bold(x) & mapsto & bold(z)^(\( d : 1 \)) \( bold(x) \) = (bold(z)^(\( d \)) compose dots.h compose bold(z)^(\( 1 \))) \( bold(x) \) . $)

#overview[选择严格单调且光滑的连接函数 g 和回归参数$bold(beta) in bb(R)^(q_d + 1)$，可得 FN 网络回归函数]

#eqn("7.8", $ bold(x) in cal(X) med mapsto med mu \( bold(x) \) = g^(- 1) chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r . $)

该 FN 网络回归函数 (7.8) 的网络参数维数为

#dmath($ r = sum_(m = 1)^d q_m \( q_(m - 1) + 1 \) + \( q_d + 1 \) . $)

在图 7.2 中，我们展示了一个深度 d = 3 的 FN 网络，其 FN 层维度为 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)，输入维度 q#sub[0]; = 40。#footnote[图 7.2 和图 7.9 与\[122\] 中的图 1 类似，并且所有 FN 网络图均使用 R 包 neuralnet \[144\] 的绘图函数的修改版本创建。] 这给出维数为 r = 1′306 的网络参数$bold(theta.alt) in bb(R)^r$。在左侧我们有原始特征$bold(x) in cal(X) subset { 1 } times bb(R)^(q_0)$，这些特征经过三个 FN 层处理，其中黑色圆圈表示神经元$z_j^(\( m \))$。第三个 FN 层 z#super[(3)]; 的维度为 q#sub[3]; = 10，提供 x 的学习表示$bold(z)^(\( 3 : 1 \)) \( bold(x) \) in { 1 } times bb(R)^(q_3)$。这用于图 7.2 绿色框中的最终 GLM 步骤 (7.8)。

#fig("7.2", [深度 d = 3 的 FN 网络，神经元数量为 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)，输入维度 q#sub[0]; = 40。这给出维数为 r = 1′306 的网络参数$bold(theta.alt) in bb(R)^r$。], [#image("../figures/fig_ch07_7_2.png", width: 76%)])

注记 7.2。

#bullist((
[
人们区分深度 d = 1 的前馈（FN）网络（称为浅层网络）与深度 d \> 1 的前馈（FN）网络（称为深层网络）。在这个意义上，深度学习意味着我们通过多个 FN 层 d \> 1 学习合适的特征表示。我们将在下文第 7.2.2 节回到这一点。请注意，有些人只会在 d ≫ 1 时才称网络为深层；这里将选择 d \> 1 作为深层的定义（这也是一个精确的定义）。
],
[
获得 GLM 有两种方式。若有一个深度 d = 0 的（平凡）前馈（FN）网络，这自然对应一个 GLM，见图 7.2。在这种情况下，使用 (7.8) 中的原始特征$bold(x) in cal(X)$。获得 GLM 的第二种方式是选择恒等函数作为激活函数 ϕ(x) = x。这意味着对于某个矩阵$A in bb(R)^(\( q_d + 1 \) times \( q + 1 \))$，x↦z#super[(d:1)];(x) = A x 是线性函数，因此我们得到一个 GLM。
],
[
在以上对表示学习结构 (7.7) 的解释下，我们也可以为 FN 层给出一种不同的直觉。通常，我们期望最初的 FN 层将特征信息 x 分解成零碎片段，然后以适合预测任务的方式重新组合。在这个意义上，我们通常为较早的 FN 层选择较大的维度，否则我们可能从一开始就丢失过多信息。
],
[
在 (7.7) 中引入的神经网络称为 FN 网络，因为信号从一层传播到下一层（有向无环图）。如果网络有回路，则称为循环神经（RN）网络。RN 网络已非常成功地应用于图像和语音识别，例如，长短期记忆（LSTM）网络对时间序列分析非常有用。我们将在下文第 8 章研究 RN 网络。第三类神经网络是卷积神经（CN）网络，它们非常成功地应用于图像识别，因为它们能够检测图像中不同位置处的相似结构，即 CN 网络学习局部表示。我们将在下文第 9 章讨论 CN 网络架构。
],
[
通用前馈（FN）网络架构 (7.8) 可以由丢弃层、归一化层、跳跃连接、嵌入层等补充。此类层是专用层，例如用于处理过拟合。我们将在下文介绍并讨论这些层。
],
[
回归函数 (7.8) 具有用于回归建模的一维输出。当然，类别分类可以通过选择适合分类的连接函数 g 完全类似地进行，见第 5.7 节。类似方法也适用于例如我们想用二维输出函数 g#super[−1]; 同时建模数据的均值和离散度的情况。
]
,))

=== 7.2.2　普适性定理

将FN网络用于表示学习的动机来自所谓的普适性定理；这些定理表明，任何紧支撑连续（回归）函数都可以由适当大的FN网络任意好地逼近。因此，我们可以把FN网络框架理解为一个近似工具；当然，其用途远不止于统计建模。在第12章中，我们给出若干选定普适性命题的证明，以展示此类结果的风格。特别地，Cybenko \[86\]、Hornik et al. \[192\]、Hornik \[191\]、Leshno et al. \[247\]、Park–Sandberg \[293, 294\]、Petrushev \[302\] 和 Isenbeck–Rüschendorf \[198\] 已经证明（在激活函数满足温和条件时），如果允许单个FN层中神经元$q_1 in bb(N)$的数量任意，那么浅层FN网络可以任意好地逼近任何紧支撑连续函数（在上确界范数或 L#super[2]; 范数下）。粗略地说，对于浅层FN网络，此类结果成立当且仅当所选激活函数是非多项式函数，见 Leshno et al. \[247\]。此类结果要么通过 Stone–Weierstrass 型代数方法证明，要么通过 Wiener–Tauberian 稠密性型论证证明。此外，Barron \[25, 26\]、Yukich et al. \[399\]、Makavoz \[262\]、Pinkus \[303\] 和 Döhler–Rüschendorf \[108\] 也研究了近似结果。

上述普适性定理表明，从近似角度看，浅层FN网络已经足够。尽管如此，下文我们将主要使用深层（多层）FN网络。与浅层网络相比，深层网络更容易促进特征分量之间的交互，因此对给定函数类具有更好的收敛性质。例如，Elbrächter et al. \[120\]、Kidger–Lyons \[215\]、Lu et al. \[260\] 或 Cheridito et al. \[75\] 研究了此类问题。例如，Elbrächter et al. \[120\] 在选用 ReLU 激活函数时，将有限深度宽网络与有限宽度深网络进行比较，并得出结论：对于许多函数类，在相同网络参数数量下，深网络可带来指数级近似速率，而浅层网络只能提供多项式级近似速率。这促使我们考虑使用足够深的FN网络进行表示学习，因为与浅层网络相比，这类网络通常具有更好的近似能力。

我们用两个简单例子来说明这一点。为便于说明，我们使用阶跃函数激活。若采用阶跃函数激活，则每个神经元沿一个超平面划分$bb(R)^(q_(m - 1))$，即，

#eqn("7.9", $ bold(z) mapsto z_j^(\( m \)) \( bold(z) \) = phi.alt chevron.l bold(w)_j^(\( m \)) \, bold(z) chevron.r = upright(bold(1))_({sum_(l = 1)^(q_(m - 1)) w_(l \, j)^(\( m \)) z_l gt.eq - w_(0 \, j)^(\( m \))}) in { 0 \, 1 } . $)

对于浅层FN网络，我们可以研究当在单个FN层 z#super[(1)]; 中考虑 q#sub[1]; 个神经元 (7.9) 时，特征空间$cal(X) subset { 1 } times bb(R)^(q_0)$所得划分的最大复杂度问题。Zaslavsky \[400\] 证明了，q#sub[1]; 个超平面划分欧几里得空间$bb(R)^(q_0)$至多可产生

#eqn("7.10", $ sum_(j = 0)^(min { q_0 \, q_1 }) binom(q_1, j) #h(2em) upright(" disjoint sets.") $)

这个数 (7.10) 可视为具有阶跃函数激活的浅层 FN 网络的最大复杂度上界。当 q#sub[1]; ≤ q#sub[0]; 时，它呈指数增长；当 q#sub[1]; \> q#sub[0]; 时，它放缓为多项式增长。因此，当网络的宽度 q#sub[1]; 超过 q#sub[0]; 时，浅层 FN 网络的复杂度增长相对缓慢，因此我们通常需要巨大的网络才能获得良好的近似。

这一结果 (7.10) 应与 Montúfar 等人\[280\] 中的定理 4 相对照，他们给出了深度 FN 网络（在 ReLU 激活函数下）回归函数复杂度的下界。假设对所有 1 ≤ m ≤ d，均有 q#sub[m]; ≥ q#sub[0];。最大复杂度的下界为

#eqn("7.11", $ (product_(m = 1)^(d - 1) ⌊q_m / q_0⌋^(q_0)) sum_(j = 0)^(q_0) binom(q_d, j) #h(2em) upright(" disjoint linear regions.") $)

例如，如果我们选择一个对所有 m ≥ 1 固定宽度为 q#sub[m]; = 4、输入维度为 q#sub[0]; = 2 的 FN 网络，则由 (7.11) 得到下界

#dmath($ 4^(d - 1) (binom(4, 0) + binom(4, 1) + binom(4, 2)) = 11 / 4 exp { d upright("log") \( 4 \) } . $)

因此，随着深度 d →∞，我们得到指数增长。这与浅层 FN 网络的多项式复杂度增长 (7.10) 形成对比。

例 7.3（浅层网络与深层网络：划分）。我们给出第二个更明确的例子，比较浅层与深层 FN 网络。选择 q#sub[0]; = 2，并假设我们希望描述一个回归函数

#dmath($ mu : bb(R)^2 arrow.r bb(R) \, #h(2em) bold(x) mapsto mu \( bold(x) \) . $)

如果考虑用于构建回归函数 μ 的基函数工具箱，我们可能希望为任意矩形$A = \[ x_1^(-) \, x_1^(+) \) times \[ x_2^(-) \, x_2^(+) \) subset bb(R)^2$选择指示函数 x↦χ#sub[A];(x) ∈{0, 1}。我们表明，对于给定的矩形$A subset bb(R)^2$，可以借助深度 d = 2 的 FN 网络轻松构造这样的指示函数 χ#sub[A];(x)，而浅层 FN 网络则不能。

为便于说明，我们固定一个正方形$A = \[ - 1 \/ 2 \, 1 \/ 2 \) times \[ - 1 \/ 2 \, 1 \/ 2 \) subset bb(R)^2$，并希望用深度 d = 2 的网络构造 χ#sub[A];(x)。该指示函数 χ#sub[A]; 如图 7.3 所示。

#fig("7.3", [正方形$A = \[ - 1 \/ 2 \, 1 \/ 2 \) times \[ - 1 \/ 2 \, 1 \/ 2 \) subset bb(R)^2$的指示函数 χ#sub[A];(x)], [#image("../figures/fig_ch07_7_3.png", width: 76%)])

#fig("7.4", [q#sub[1]; = 4（lhs，左侧）、q#sub[1]; = 8（中间）和 q#sub[1]; = 64（rhs，右侧）的浅层 FN 网络], [#image("../figures/fig_ch07_7_4.png", width: 100%)])

我们为 ϕ 选择阶跃函数激活，并选择一个具有 q#sub[1]; = 4 个神经元的第一 FN 层

#dmath($ bold(x) mapsto bold(z)^(\( 1 \)) \( bold(x) \) & = (1 \, z_1^(\( 1 \)) \( bold(x) \) \, dots.h \, z_4^(\( 1 \)) \( bold(x) \))^top\
 & = (1 \, upright(bold(1))_({ x_1 gt.eq - 1 \/ 2 }) \, upright(bold(1))_({ x_2 gt.eq - 1 \/ 2 }) \, upright(bold(1))_({ x_1 gt.eq 1 \/ 2 }) \, upright(bold(1))_({ x_2 gt.eq 1 \/ 2 }))^top in { 1 } times { 0 \, 1 }^4 . $)

该 FN 层具有一个网络参数，另见 (7.9)，

#eqn("7.12", $ (bold(w)_1^(\( 1 \)) \, dots.h \, bold(w)_4^(\( 1 \))) = (vec(1 \/ 2, 1, 0) \, vec(1 \/ 2, 0, 1) \, vec(- 1 \/ 2, 1, 0) \, vec(- 1 \/ 2, 0, 1)) \, $)

其维度为 q#sub[1];(q#sub[0]; + 1) = 12。对于具有 q#sub[2]; = 4 个神经元的第二 FN 层，我们选择阶跃函数激活，并且

#dmath($ bold(z) mapsto bold(z)^(\( 2 \)) \( bold(z) \) & = (1 \, z_1^(\( 2 \)) \( bold(z) \) \, dots.h \, z_4^(\( 2 \)) \( bold(z) \))^top\
 & = (1 \, upright(bold(1))_({ z_1 + z_2 gt.eq 3 \/ 2 }) \, upright(bold(1))_({ z_2 + z_3 gt.eq 3 \/ 2 }) \, upright(bold(1))_({ z_1 + z_4 gt.eq 3 \/ 2 }) \, upright(bold(1))_({ z_3 + z_4 gt.eq 3 \/ 2 }))^top . $)

该 FN 层具有一个网络参数

#dmath($ (bold(w)_1^(\( 2 \)) \, dots.h \, bold(w)_4^(\( 2 \))) = (vec(- 3 \/ 2, 1, 1, 0, 0) \, vec(- 3 \/ 2, 0, 1, 1, 0) \, vec(- 3 \/ 2, 1, 0, 0, 1) \, vec(- 3 \/ 2, 0, 0, 1, 1)) \, $)

其维度为 q#sub[2];(q#sub[1]; + 1) = 20。对于输出层，我们选择恒等连接 g(x) = x，以及回归参数。因此，我们得到

#eqn("7.13", $ chi_A \( bold(x) \) = ⟨bold(beta) \, bold(z)^(\( 2 : 1 \)) \( bold(x) \)⟩ . $)

即，该深度为 d = 2、神经元数为 (q#sub[1];, q#sub[2];) = (4, 4)、采用阶跃函数激活和恒等连接的神经网络，能够完美复现正方形 A = \[−1∕2, 1∕2) × \[−1∕2, 1∕2) 的指示函数，见图 7.3。该网络有 r = 37 个参数。

我们现在考虑一个具有 q#sub[1]; 个神经元的浅层 FN 网络。采用恒等连接所得的回归函数为

#dmath($ bold(x) mapsto ⟨bold(beta) \, bold(z)^(\( 1 : 1 \)) \( bold(x) \)⟩ & = ⟨bold(beta) \, (1 \, z_1^(\( 1 \)) \( bold(x) \) \, dots.h \, z_(q_1)^(\( 1 \)) \( bold(x) \))^top⟩\
 & = ⟨bold(beta) \, (1 \, upright(bold(1))_({ \( bold(w)_1^(\( 1 \)) \, bold(x) \) gt.eq 0 }) \, dots.h \, upright(bold(1))_({ \( bold(w)_(q_1)^(\( 1 \)) \, bold(x) \) gt.eq 0 }))^top⟩ \, $)

其中我们使用了阶跃函数激活。如同 (7.9) 中那样，这些神经元中的每一个都用一条直线对空间$bb(R)^2$进行划分。重要的是，这些直线横跨整个特征空间，因此，我们无法用浅层 FN 网络精确构造图 7.3 的指示函数。这可在图 7.4（左）中清楚地看到；其中我们考虑一个具有 q#sub[1]; = 4 个神经元、权重为 (7.12) 的浅层 FN 网络，以及。

#fig("7.5", [二维参数$bold(theta.alt) in bb(R)^2$的损失曲面$bold(theta.alt) mapsto frak(D) \( bold(Y) \, bold(theta.alt) \)$从两个不同角度观察的示意图], [#image("../figures/fig_ch07_7_5.png", width: 90%)])

然而，由普适性定理可知，当 q#sub[1]; 足够大时，浅层 FN 网络能够以任意精度逼近任何紧支撑（连续）函数。在这个例子中，我们可以引入额外的神经元，并让所得超平面绕原点旋转。在图 7.4（中、右）中，我们针对 q#sub[1]; = 8 和 q#sub[1]; = 64 个神经元展示了这一点。我们观察到，这使我们能够逼近一个圆，见图 7.4（右）；而在不同位置具有不同大小的圆将使我们能够逼近上述正方形 A。然而，当然，与深层 FN 网络 (7.13) 相比，这是一种低效得多的方式。

直观地说，浅层 FN 网络的作用类似于加法，其中当 q#sub[1]; →∞ 时，我们添加越来越多的分离超平面（基函数的叠加）。与之相对，加深网络不仅允许我们使用加法，还允许我们使用乘法（基函数的复合）。这就是为什么在深层情形下（沿 A 的边界乘以零），我们能够轻松构造指示函数 χ#sub[A];，而在浅层情形下却不能的原因。$square.filled.medium$

=== 7.2.3　梯度下降方法

本节介绍梯度下降方法。这些方法用于拟合 FN 网络。梯度下降算法已在第 6.2.4 节中用于拟合 LASSO 正则化回归模型。我们将在此给出完整的方法部分，而不依赖于第 6.2.4 节。

==== 普通梯度下降算法

假设我们有独立实例 (Y#sub[i];, x#sub[i];)，1 ≤ i ≤ n，它们服从 EDF 的同一成员分布。我们选择回归函数

#dmath($ bold(x)_i med mapsto med mu \( bold(x)_i \) = mu_(bold(theta.alt)) \( bold(x)_i \) = bb(E)_(theta \( bold(x)_i \)) \[ Y_i \] = g^(- 1) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x)_i \)⟩ \, $)

对于严格单调且光滑的连接函数 g，以及具有网络参数$bold(theta.alt) in bb(R)^r$的前馈神经网络 z#super[(d:1)];。我们假设所选激活函数 ϕ 可微。我们在记号中强调均值泛函 μ#sub[𝜗];(⋅) 依赖于网络参数 𝜗。响应 Y#sub[i]; 的典范参数由 θ(x#sub[i];) = h(μ#sub[𝜗];(x#sub[i];)) ∈ Θ 给出，其中 h = (κ′)#super[−1]; 是典范连接，κ 是所选指数离散族(EDF)成员的累积量函数。在给定数据下，这给出了（在常数离散度 φ 下）对数似然函数，

#dmath($ bold(theta.alt) med mapsto med ell_(bold(Y)) \( bold(theta.alt) \) = sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\[] Y_i h \( mu_(bold(theta.alt)) \( bold(x)_i \) \) - kappa (h \( mu_(bold(theta.alt)) \( bold(x)_i \) \)) #scale(x: 180%, y: 180%)[\]] + a \( Y_i \; v_i \/ phi \) . $)

该模型中的偏差损失函数由下式给出，参见 (4.9) 和 (4.8)，

#eqn("7.14", $ frak(D) \( bold(Y) \, bold(theta.alt) \) = 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (mu_(bold(theta.alt)) \( bold(x)_i \)) + kappa (h (mu_(bold(theta.alt)) \( bold(x)_i \))) #scale(x: 180%, y: 180%)[\)] med gt.eq med 0 . $)

𝜗 的 MLE 可通过最大化对数似然函数或通过最小化关于 𝜗 的偏差损失函数来求得。由于复杂性，该问题一般无法求解。通常，偏差损失函数关于 𝜗 是非凸的，并且可能具有许多局部极小值。这是我们在这一点上要求不高的原因之一，也是我们只是试图找到一个网络参数$hat(bold(theta.alt))$，使其对给定数据 Y 提供“较小”的偏差损失$frak(D) \( bold(Y) \, hat(bold(theta.alt)) \)$的原因之一。我们将在下文进一步讨论这一点；事实上，这是前馈神经网络拟合中的一个关键点，与样本内过度拟合有关，因此这一点需要更广泛的讨论。

目前，我们只是试图找到一个网络参数$hat(bold(theta.alt))$，使其对给定数据 Y 提供较小的偏差损失$frak(D) \( bold(Y) \, hat(bold(theta.alt)) \)$。梯度下降算法建议我们尝试通过将网络参数沿偏差损失函数局部下降最大的方向改变，来逐步局部改进当前位置。根据假设，我们的偏差损失函数关于 𝜗 可微。这使我们能够考虑关于 𝜗 的如下一阶 Taylor 展开

#dmath($ frak(D) \( bold(Y) \, tilde(bold(theta.alt)) \) = frak(D) \( bold(Y) \, bold(theta.alt) \) + nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt) \)^top \( tilde(bold(theta.alt)) - bold(theta.alt) \) + o \( parallel tilde(bold(theta.alt)) - bold(theta.alt) parallel_2 \) #h(2em) upright("当 ") parallel tilde(bold(theta.alt)) - bold(theta.alt) parallel_2 arrow.r 0 . $)

这表明局部最优变化$bold(theta.alt) mapsto tilde(bold(theta.alt))$指向偏差损失函数梯度的相反方向。这促使我们采用如下梯度下降步。

#overview[假设在算法时刻$t in bb(N)$我们有网络参数$bold(theta.alt)^(\( t \)) in bb(R)^r$。选择合适的学习率 ϱ#sub[t+1]; \> 0，并考虑梯度下降更新]

#eqn("7.15", $ bold(theta.alt)^(\( t \)) med mapsto med bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) . $)

该梯度下降更新给出算法时刻 t + 1 处新的（更小的）偏差损失

#dmath($ frak(D) \( bold(Y) \, bold(theta.alt)^(\( t + 1 \)) \) = frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) - 𝜚_(t + 1) ∥nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \)∥ zws_2^2 + o (𝜚_(t + 1)) #h(2em) upright("对所有 ") 𝜚_(t + 1) arrow.b 0 . $)

在适当调优的学习率 (ϱ#sub[t];)#sub[t≥1]; 下，该算法将随着 t →∞ 收敛到偏差损失函数的局部极小值（假设我们没有陷入鞍点）。

注 7.4. 我们对梯度下降算法 (7.15) 给出若干（初步）注记；更多解释、进一步推导以及梯度下降算法的变体将在下文讨论。

#bullist((
[
在应用中，我们将在梯度下降算法到达局部极小值之前提前停止它（以防止过度拟合）。这一点将在接下来的段落中讨论。
],
[
学习率（ϱ#sub[t];）#sub[t];的微调很重要，特别是较小与较大学习率之间存在权衡：它们需要足够小，以使一阶泰勒展开仍是有效近似；同时它们又应足够大，否则由于算法需要多次迭代，其收敛将非常缓慢。
],
[
梯度下降算法是一阶算法，人们自然会想到研究更高阶的近似，例如由此导出 Newton–Raphson 算法。遗憾的是，当数据规模 n 和网络参数 𝜗 的维数 r 很大时，高阶导数在计算上不可行。事实上，即使一阶导数的计算也可能颇具挑战性，因此下文考虑随机梯度下降方法。尽管如此，具备二阶项的概念仍是有益的。基于动量的方法源于对二阶项的近似，这些方法将在下文 (7.19)–(7.20) 中研究。
],
[
梯度下降步 (7.15) 求解一个无约束局部优化问题。类似于 (6.15)–(6.16)，我们可以将梯度下降算法改为约束优化问题，例如涉及一个可用广义投影算子 (6.17) 求解的 LASSO 约束。
]
,))

==== 通过反向传播计算梯度

快速梯度下降算法本质上依赖于偏差损失函数的快速梯度计算。在 EDF 框架下，我们得到关于 𝜗 的梯度

#eqn("7.16", $ nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt) \) & = & 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\(] mu_(bold(theta.alt)) \( bold(x)_i \) - Y_i #scale(x: 180%, y: 180%)[\)] h' (mu_(bold(theta.alt)) \( bold(x)_i \)) nabla_(bold(theta.alt)) mu_(bold(theta.alt)) \( bold(x)_i \) \
 & = & 2 / n sum_(i = 1)^n v_i / phi thin frac(mu_(bold(theta.alt)) \( bold(x)_i \) - Y_i, V (mu_(bold(theta.alt)) \( bold(x)_i \))) thin frac(1, g' \( mu_(bold(theta.alt)) \( bold(x)_i \) \)) nabla_(bold(theta.alt)) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x)_i \)⟩ \, $)

其中最后一步使用了所选 EDF 的方差函数 V (⋅)，我们也可参阅 (5.9)。主要困难在于计算梯度

#dmath($ nabla_(bold(theta.alt)) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \)⟩ = nabla_(bold(theta.alt)) ⟨bold(beta) \, (bold(z)^(\( d \)) compose dots.h compose bold(z)^(\( 1 \))) \( bold(x) \)⟩ \, $)

关于网络参数，并且其中每个 FN 层 z#super[(m)]; 都涉及权重$cal(W)^(\( m \)) = \( bold(w)_1^(\( m \)) \, dots.h \, bold(w)_(q_m)^(\( m \)) \) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$。这些梯度计算的主要工具是 Rumelhart 等人\[324\] 的反向传播方法。基本上，反向传播方法是对问题的一种巧妙重参数化，从而使梯度更容易计算。因此，我们通过删去包含截距参数$w_(0 \, j)^(\( m \))$的第一行来修改权重矩阵$cal(W)^(\( m \))$，其中 1 ≤ j ≤ q#sub[m];。对 1 ≤ m ≤ d + 1 定义

#dmath($ cal(W)_(\( - 0 \))^(\( m \)) = (w_(j_(m - 1) \, j_m)^(\( m \)))_(1 lt.eq j_(m - 1) lt.eq q_(m - 1) \; med 1 lt.eq j_m lt.eq q_m) med in med bb(R)^(q_(m - 1) times q_m) \, $)

其中$w_(j_(m - 1) \, j_m)^(\( m \))$表示分量 j#sub[m−1];（属于$bold(w)_(j_m)^(\( m \))$），并且我们设 q#sub[d+1]; = 1（输出维数），并对 0 ≤ j#sub[d]; ≤ q#sub[d]; 设定$w_(j_d \, 1)^(\( d + 1 \)) = beta_(j_d)$。

命题 7.5（双曲正切激活的反向传播）。选择一个深度为$d in bb(N)$且具有双曲正切激活函数$phi.alt \( x \) = tanh \( x \)$的 FN 网络。

#bullist((
[
递归地定义
#bullist((
[
初始化 q#sub[d+1]; = 1 以及$bold(delta)^(\( d + 1 \)) \( bold(x) \) = upright(bold(1)) in bb(R)^(q_(d + 1))$；
],
[
对 d ≥ m ≥ 1 迭代
#dmath($ bold(delta)^(\( m \)) \( bold(x) \) med = med upright("diag") (1 - (z_(j_m)^(\( m : 1 \)) \( bold(x) \))^2)_(1 lt.eq j_m lt.eq q_m) cal(W)_(\( - 0 \))^(\( m + 1 \)) thin bold(delta)^(\( m + 1 \)) \( bold(x) \) med in med bb(R)^(q_m) . $)
]
,))
],
[
对 0 ≤ m ≤ d，我们得到
#dmath($ (frac(partial \( bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) \), partial w_(j_m \, j_(m + 1))^(\( m + 1 \))))_(0 lt.eq j_m lt.eq q_m \; med 1 lt.eq j_(m + 1) lt.eq q_(m + 1)) = bold(z)^(\( m : 1 \)) \( bold(x) \) thin bold(delta)^(\( m + 1 \)) \( bold(x) \)^top in bb(R)^(\( q_m + 1 \) times q_(m + 1)) \, $)
其中$bold(z)^(\( 0 : 1 \)) \( bold(x) \) = bold(x) in bb(R)^(q_0 + 1)$和$bold(w)_1^(\( d + 1 \)) = bold(beta) in bb(R)^(q_d + 1)$。
]
,))

命题 7.5 的证明。选取 1 ≤ m ≤ d，并对神经元 1 ≤ j#sub[m]; ≤ q#sub[m]; 定义变量

#dmath($ zeta_(j_m)^(\( m \)) \( bold(x) \) = ⟨bold(w)_(j_m)^(\( m \)) \, bold(z)^(\( m - 1 : 1 \)) \( bold(x) \)⟩ . $)

第 m 个 FN 层中的学习表示通过激活这些变量而获得

#dmath($ bold(z)^(\( m : 1 \)) \( bold(x) \) = (1 \, phi.alt (zeta_1^(\( m \)) \( bold(x) \)) \, dots.h \, phi.alt (zeta_(q_m)^(\( m \)) \( bold(x) \)))^top in bb(R)^(q_m + 1) . $)

对于输出，我们定义

#dmath($ zeta_1^(\( d + 1 \)) \( bold(x) \) = chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r . $)

主要思想是计算 〈β, z#super[(d:1)];(x)〉 关于这些新变量$zeta_j^(\( m \)) \( bold(x) \)$的导数。

#envblock([m = d + 1 时的初始化], [
当 m = d + 1 且 1 ≤ j#sub[d+1]; ≤ q#sub[d+1]; = 1 时，这给出

#dmath($ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_1^(\( d + 1 \)) \( bold(x) \)) = 1 = delta_1^(\( d + 1 \)) \( bold(x) \) . $)
])

#envblock([m \< d + 1 时的递推], [
接下来，我们计算关于$zeta_(j_d)^(\( d \)) \( bold(x) \)$的导数，其中 m = d 且 1 ≤ j#sub[d]; ≤ q#sub[d];。它们由下式给出（注意 q#sub[d+1]; = 1）

#eqn("7.17", $ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_(j_d)^(\( d \)) \( bold(x) \)) & = & frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_1^(\( d + 1 \)) \( bold(x) \)) med frac(partial zeta_1^(\( d + 1 \)) \( bold(x) \), partial zeta_(j_d)^(\( d \)) \( bold(x) \))\
 & = & delta_1^(\( d + 1 \)) \( bold(x) \) med beta_(j_d) med phi.alt' \( zeta_(j_d)^(\( d \)) \( bold(x) \) \) \
 & = & delta_1^(\( d + 1 \)) \( bold(x) \) med w_(j_d \, 1)^(\( d + 1 \)) (1 - \( z_(j_d)^(\( d : 1 \)) \( bold(x) \) \)^2) med = med delta_(j_d)^(\( d \)) \( bold(x) \) \, $)

其中我们使用了$w_(j_d \, 1)^(\( d + 1 \)) = beta_(j_d)$，而对于双曲正切激活函数，有 ϕ′ = 1 − ϕ#super[2];。对 d \> m ≥ 1 且 1 ≤ j#sub[m]; ≤ q#sub[m]; 继续递推，我们得到

#dmath($ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_(j_m)^(\( m \)) \( bold(x) \)) & = & sum_(j_(m + 1) = 1)^(q_(m + 1)) frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \)) med frac(partial zeta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \), partial zeta_(j_m)^(\( m \)) \( bold(x) \))\
 & = & sum_(j_(m + 1) = 1)^(q_(m + 1)) delta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \) med w_(j_m \, j_(m + 1))^(\( m + 1 \)) med (1 - \( z_(j_m)^(\( m : 1 \)) \( bold(x) \) \)^2) med = med delta_(j_m)^(\( m \)) \( bold(x) \) . $)

因此，这些向量在 d ≥ m ≥ 1 上递推计算，初始化为 δ#super[(d+1)];(x) = 1，递推为

#dmath($ bold(delta)^(\( m \)) \( bold(x) \) med = med upright("diag") (1 - \( z_(j_m)^(\( m : 1 \)) \( bold(x) \) \)^2)_(1 lt.eq j_m lt.eq q_m) med cal(W)_(\( - 0 \))^(\( m + 1 \)) med bold(delta)^(\( m + 1 \)) \( bold(x) \) med in med bb(R)^(q_m) . $)
])

最后，我们需要说明这些导数如何与梯度下降法中的原始导数相关联。对于 0 ≤ j#sub[d]; ≤ q#sub[d]; 且 j#sub[d+1]; = 1，我们有

#dmath($ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial beta_(j_d)) med = med frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_1^(\( d + 1 \)) \( bold(x) \)) frac(partial zeta_1^(\( d + 1 \)) \( bold(x) \), partial beta_(j_d)) med = med delta_(j_(d + 1))^(\( d + 1 \)) \( bold(x) \) med z_(j_d)^(\( d : 1 \)) \( bold(x) \) . $)

对于 1 ≤ m \< d，以及 0 ≤ j#sub[m]; ≤ q#sub[m]; 和 1 ≤ j#sub[m+1]; ≤ q#sub[m+1];，我们有

#dmath($ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial w_(j_m \, j_(m + 1))^(\( m + 1 \))) med = med frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \)) frac(partial zeta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \), partial w_(j_m \, j_(m + 1))^(\( m + 1 \))) med = med delta_(j_(m + 1))^(\( m + 1 \)) \( bold(x) \) med z_(j_m)^(\( m : 1 \)) \( bold(x) \) . $)

对于 m = 0，以及 0 ≤ l ≤ q#sub[0]; 和 1 ≤ j#sub[1]; ≤ q#sub[1];，我们有

#dmath($ frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial w_(l \, j_1)^(\( 1 \))) med = med frac(partial chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r, partial zeta_(j_1)^(\( 1 \)) \( bold(x) \)) frac(partial zeta_(j_1)^(\( 1 \)) \( bold(x) \), partial w_(l \, j_1)^(\( 1 \))) med = med delta_(j_1)^(\( 1 \)) \( bold(x) \) med x_l . $)

这就完成了命题 7.5 的证明。□

注 7.6。命题 7.5 给出了双曲正切激活函数的反向传播方法，该函数的导数为 ϕ′ = 1 − ϕ#super[2];。这在 δ#super[(m)];(x) 的定义中变得明显，其中我们考虑对角矩阵

#dmath($ upright("diag") (1 - (z_(j_m)^(\( m : 1 \)) \( bold(x) \))^2)_(1 lt.eq j_m lt.eq q_m) . $)

对于一般的可微激活函数 ϕ，这需要替换为，见 (7.17)，

#dmath($ upright("diag") (phi.alt' ⟨bold(w)_(j_m)^(\( m \)) \, bold(z)^(\( m - 1 : 1 \)) \( bold(x) \)⟩)_(1 lt.eq j_m lt.eq q_m) . $)

在 sigmoid 激活函数的情形下，这给出（另见表 7.1），

#dmath($ upright("diag") (z_(j_m)^(\( m : 1 \)) \( bold(x) \) (1 - z_(j_m)^(\( m : 1 \)) \( bold(x) \)))_(1 lt.eq j_m lt.eq q_m) . $)



#algotitle([FN 网络的标准梯度下降算法])


#numlist((
[
1\.
选择初始网络参数$bold(theta.alt)^(\( 0 \)) in bb(R)^r$。
],
[
2\.
对 t ≥ 0 进行迭代，直到满足停止准则：
#numlist((
[
(a)
使用 (7.16) 和命题 7.5 的反向传播方法（针对双曲正切激活函数），计算网络参数 𝜗 = 𝜗#super[(t)]; 处的梯度$nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt) \)$。
],
[
(b)
以合适的学习率 ϱ#sub[t+1]; \> 0 进行梯度下降步
#dmath($ bold(theta.alt)^(\( t \)) med mapsto med bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) . $)
]
,))
]
,))



注 7.7. 梯度下降算法的初始化$bold(theta.alt)^(\( 0 \)) in bb(R)^r$需要一些谨慎处理。FN 网络具有许多对称性，例如，我们可以置换 FN 层内的神经元，而得到相同的预测模型。因此，初始网络权重$cal(W)^(\( m \)) = \( bold(w)_1^(\( m \)) \, dots.h \, bold(w)_(q_m)^(\( m \)) \) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$，1 ≤ m ≤ d，不应选取具有完全相同分量的值，因为这将导致相应目标函数出现鞍点，梯度下降将无法奏效。因此，这些权重通过均匀分布或高斯分布随机初始化。前者与 keras 中的 glorot\_uniform 初始化器有关，#footnote[我们的示例使用 R 库 keras \[77\]，它是 TensorFlow \[2\] 的 API。] 见 Glorot–Bengio \[160\] 中的 (16)。该初始化器根据由相应权重$bold(w)_j^(\( m \))$连接的 FN 层的大小来缩放均匀分布的支撑。

对于输出参数，我们通常设置初始值，其中$hat(beta)_0^(\( 0 \))$是相应零模型（不考虑任何特征）中的 MLE，并变换到所选连接 g。这一选择意味着梯度下降算法从零模型开始，偏差损失的任何下降都可视为使用 FN 网络回归结构相对于零模型所带来的样本内损失改善。

==== 随机梯度下降

(7.16) 中的梯度包含两部分。我们有一个向量

#dmath($ bold(v) \( bold(Y) \) = (v_i / phi \( mu_(bold(theta.alt)) \( bold(x)_i \) - Y_i \) frac(1, V \( mu_(bold(theta.alt)) \( bold(x)_i \) \)) frac(1, g' \( mu_(bold(theta.alt)) \( bold(x)_i \) \)))_(1 lt.eq i lt.eq n)^top in bb(R)^n \, $)

并且我们有一个矩阵

#dmath($ upright(bold(M)) = (nabla_(bold(theta.alt)) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x)_1 \)⟩ \, dots.h \, nabla_(bold(theta.alt)) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x)_n \)⟩) in bb(R)^(r times n) . $)

偏差损失函数的梯度通过矩阵乘法得到

#dmath($ nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt) \) med = med 2 / n med upright(bold(M)) med bold(v) \( bold(Y) \) . $)

当样本量 n 很大时，矩阵乘法在数值实现中可能非常慢。因此，通常使用随机梯度下降（SGD）方法，该方法不会同时考虑全部数据。

对于 SGD 方法，选择固定的批量大小$b in bb(N)$，并将整个数据 Y 随机划分为大小约为 b 的（小）批量 Y#sub[1];, …, Y#sub[⌊n∕b⌋];（在基数上至多存在差异）。每次梯度下降更新

#dmath($ bold(theta.alt)^(\( t \)) med mapsto med bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y)_s \, bold(theta.alt)^(\( t \)) \) \, $)

则仅基于对应批次 1 ≤ s ≤⌊n∕b⌋ 中的观测 Y#sub[s];。通常，按顺序遍历所有批次，扫描每个批次一次称为一个轮次。因此，如果在大小为 b ≤ n 的批次上运行 SGD 算法 K 个轮次，则执行 K⌊n∕b⌋ 次梯度下降步骤。

选择大小为 b 的批次可将矩阵乘法的复杂度从 n 降至 b，从而使单次梯度下降步骤的运行时间快得多。另一方面，批次应具有最小规模，以使梯度下降更新不至于过于不稳定，即如果批次过小，数据中的随机性可能过于频繁地指向（完全）错误的方向，偏离最优梯度下降步骤。因此，应谨慎选择最优批量大小。例如，如果我们研究低频索赔次数问题，比如期望频率为 λ = 10%，我们可以确定参数估计的置信界。这将为获得可靠参数估计所需的最小批量大小 b 提供估计。

然而，在SGD中有几个不规则的步骤也可能是有益的，只要这类步骤不是太多。有时，算法会陷入鞍点或目标函数的平坦区域（梯度消失问题）。在这种情况下，一个不规则的步骤可能是有益的，因为它可能扰动算法，使其脱离瓶颈。事实上，由于这些噪声贡献，SGD通常比基于全部数据Y的普通梯度下降算法具有更好的性能。

==== 基于动量的梯度下降方法

梯度下降法只考虑一阶泰勒展开，人们容易想要考虑高阶项以改进近似。例如，牛顿法通过更新使用二阶泰勒项

#eqn("7.18", $ bold(theta.alt)^(\( t \)) med mapsto med bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - (nabla_(bold(theta.alt))^2 frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \))^(- 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) . $)

在许多实际应用中，这种计算不可行，因为黑塞矩阵$nabla_(bold(theta.alt))^2 frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \)$无法在合理时间内计算。考虑梯度变化的另一种（简单）方法是Rumelhart等人\[324\] 提出的基于动量的梯度下降法。它受到物理学中力学的启发，并通过以指数衰减的权重考虑算法若干次迭代中的梯度来实现。选择动量系数 ν ∈ \[0, 1)，并定义初始速度 v#super[(0)]; = 0 $in bb(R)^r$。

#overview[将梯度下降更新式(7.15)替换为]

#eqn("7.19", $ upright(bold(v))^(\( t \)) & mapsto & upright(bold(v))^(\( t + 1 \)) med = med nu upright(bold(v))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) \, $)

#eqn("7.20", $ bold(theta.alt)^(\( t \)) & mapsto & bold(theta.alt)^(\( t + 1 \)) med = med bold(theta.alt)^(\( t \)) + upright(bold(v))^(\( t + 1 \)) . $)

当ν = 0时，得到普通梯度下降法；当ν \> 0时，还记忆先前的梯度（权重呈指数衰减）。通常这会带来更好的收敛性质。

Nesterov \[284\] 注意到，对于凸函数，梯度下降更新可能呈现锯齿状行为。因此，他提出了所谓的Nesterov加速版本

#eqn("7.21", $ upright(bold(v))^(\( t \)) & mapsto & upright(bold(v))^(\( t + 1 \)) med = med nu upright(bold(v))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) + nu upright(bold(v))^(\( t \)) \) \,\
bold(theta.alt)^(\( t \)) & mapsto & bold(theta.alt)^(\( t + 1 \)) med = med bold(theta.alt)^(\( t \)) + upright(bold(v))^(\( t + 1 \)) . $)

因此，动量 v#super[(t+1)]; 的计算在梯度计算中使用前瞻 𝜗#super[(t)]; + ν v#super[(t)];（预先考虑下一步的一部分）。在重新参数化$tilde(bold(theta.alt))^(\( t \)) = bold(theta.alt)^(\( t \)) + nu upright(bold(v))^(\( t \))$下，这为更新式(7.21)提供了以下等价版本，

#eqn("7.22", $ bold(theta.alt)^(\( t + 1 \)) & = & bold(theta.alt)^(\( t \)) + (nu upright(bold(v))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) + nu upright(bold(v))^(\( t \)) \))\
 & = & bold(theta.alt)^(\( t \)) + (nu upright(bold(v))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, tilde(bold(theta.alt))^(\( t \)) \)) \
 & = & tilde(bold(theta.alt))^(\( t \)) + (nu upright(bold(v))^(\( t + 1 \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, tilde(bold(theta.alt))^(\( t \)) \)) - nu upright(bold(v))^(\( t + 1 \)) . $)

对于Nesterov加速更新，我们也可以研究；我们使用(7.22)的最后一行，

#eqn("7.23", $ upright(bold(v))^(\( t \)) & mapsto & upright(bold(v))^(\( t + 1 \)) med = med nu upright(bold(v))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, tilde(bold(theta.alt))^(\( t \)) \) \,\
tilde(bold(theta.alt))^(\( t \)) & mapsto & tilde(bold(theta.alt))^(\( t + 1 \)) med = med tilde(bold(theta.alt))^(\( t \)) + (nu upright(bold(v))^(\( t + 1 \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, tilde(bold(theta.alt))^(\( t \)) \)) . $)

与(7.19)–(7.20)相比，我们只是将(7.23)圆括号中动量 v#super[(t)]; 的指标平移了1。Nesterov加速的典型表述方式则是另一种等价形式，即仅用 𝜗#super[(t)]; 和$tilde(bold(theta.alt))^(\( t \))$表示。由(7.22)的第二行和(7.21)，我们得到更新

#eqn("7.24", $ bold(theta.alt)^(\( t + 1 \)) & = & tilde(bold(theta.alt))^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, tilde(bold(theta.alt))^(\( t \)) \) \,\
tilde(bold(theta.alt))^(\( t + 1 \)) & = & bold(theta.alt)^(\( t + 1 \)) + nu (bold(theta.alt)^(\( t + 1 \)) - bold(theta.alt)^(\( t \))) . $)

通常，通过令 ν#sub[t]; = t∕(t + 3)，选择(7.24)中随时间变化的动量系数ν。

在我们的应用中，我们将使用 keras 库\[77\] 的 R 接口。该库实现了几种标准的基于动量的梯度下降方法，这些方法使用预定义的学习率和动量系数。在我们的分析中，我们主要依赖变体 rmsprop 以及 adam 的 Nesterov 加速版本（称为 nadam）。因此，我们简要描述这三种变体；更多信息请参见 Goodfellow 等人\[166\] 的第 8.3 节和第 8.5 节。

#envblock([预定义的梯度下降方法], [
#bullist((
[
rmsprop 代表“均方根传播”，其起源可见于 Hinton 等人\[187\] 的一次讲座。用 ⊙ 表示 Hadamard 积，它计算两个矩阵的逐分量乘积。选择权重 α ∈ (0, 1)，并计算累积平方梯度，令$upright(bold(r))^(\( 0 \)) = 0 in bb(R)^r$，
#dmath($ upright(bold(r))^(\( t \)) med mapsto med upright(bold(r))^(\( t + 1 \)) med = med alpha upright(bold(r))^(\( t \)) + \( 1 - alpha \) (nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) dot.o nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \)) med in med bb(R)^r . $)
序列 (r#super[(t)];)#sub[t≥1]; 记忆梯度$nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \)$各分量的（平方）大小，t ≥ 1。这是对每个分量分别进行的，因为各分量的大小（和动量）可能存在方向性差异。与 (7.19) 不同，r#super[(t)]; 并不对速度建模，而是对逆权重建模。这进而引出梯度下降更新
#dmath($ bold(theta.alt)^(\( t \)) mapsto bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - 𝜚 / sqrt(epsilon + bold(r)^(\( t + 1 \))) dot.o nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) \, $)
其中平方根按分量逐项取，ϱ \> 0 为全局衰减率，ε \> 0 为小的正常数，以确保所有内容定义良好。
],
[
adam 代表“自适应矩”估计，由 Kingma–Ba \[216\] 提出。动量由 adam 中的前两阶矩确定，即我们令$upright(bold(v))^(\( 0 \)) = upright(bold(r))^(\( 0 \)) = 0 in bb(R)^r$，并考虑
#eqn("7.25", $ upright(bold(v))^(\( t \)) & mapsto & upright(bold(v))^(\( t + 1 \)) med = med nu upright(bold(v))^(\( t \)) + \( 1 - nu \) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) \, $)
#eqn("7.26", $ upright(bold(r))^(\( t \)) & mapsto & upright(bold(r))^(\( t + 1 \)) med = med alpha upright(bold(r))^(\( t \)) + \( 1 - alpha \) (nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \) dot.o nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \)) \, #h(2em) $)
对于给定的权重 ν, α ∈ (0, 1)。与贝叶斯信度理论类似，v#super[(t)]; 和 r#super[(t)]; 是有偏的，因为这两个过程被初始化为零。因此，它们分别按 1∕(1 − ν#super[t];) 和 1∕(1 − α#super[t];) 进行重新缩放。这给出梯度下降更新
#dmath($ bold(theta.alt)^(\( t \)) mapsto bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - frac(𝜚, epsilon + sqrt(frac(bold(r)^(\( t + 1 \)), 1 - alpha^t))) dot.o frac(bold(v)^(\( t + 1 \)), 1 - nu^t) \, $)
其中平方根按分量逐项取，ϱ \> 0 为全局衰减率，ε \> 0 为小的正常数，以确保所有内容定义良好。
],
[
nadam 是 adam 的 Nesterov 加速版本\[284\]。与从 (7.19)–(7.20) 到 (7.23) 时类似，加速是通过将速度参数平移 1 得到的，因此，考虑 Nesterov 加速的 adam 更新
#dmath($ bold(theta.alt)^(\( t \)) mapsto bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - frac(𝜚, epsilon + sqrt(frac(bold(r)^(\( t + 1 \)), 1 - alpha^t))) dot.o frac(nu bold(v)^(\( t + 1 \)) + \( 1 - nu \) nabla_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt)^(\( t \)) \), 1 - nu^t) \, $)
使用 (7.25) 和 (7.26)。
]
,))
])

==== 最大似然估计与过拟合

如上所述，我们通过深度 FN 网络对数据 (Y, x) 的均值建模

#dmath($ bold(x) med mapsto med mu \( bold(x) \) = mu_(bold(theta.alt)) \( bold(x) \) = bb(E)_(theta \( bold(x) \)) \[ Y \] = g^(- 1) ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \)⟩ \, $)

对于网络参数$bold(theta.alt) in bb(R)^r$，其 MLE 需要对给定数据 Y 求解。

#dmath($ hat(bold(theta.alt))^(upright("MLE")) = arg min_(bold(theta.alt)) frak(D) \( bold(Y) \, bold(theta.alt) \) . $)

在图 7.5 中，我们给出了（低维）示例$bold(theta.alt) in bb(R)^2$的损失曲面$bold(theta.alt) mapsto frak(D) \( bold(Y) \, bold(theta.alt) \)$示意图。两幅图从两个不同角度展示了同一损失曲面。该损失曲面有三个（局部）极小值（红色），其中最小的一个（全局极小值）给出 MLE $hat(bold(theta.alt))^(upright("MLE"))$。

#fig("7.6", [样本内过拟合（红色）、欠拟合（蓝色）以及提取系统性效应（绿色）的示意图], [#image("../figures/fig_ch07_7_6.png", width: 76%)])

一般而言，对于更复杂的网络架构，无法找到这一全局极小值，因为高维参数空间中的损失曲面通常具有复杂结构。这在 FN 网络拟合中是个问题吗？其实不是！我们将解释原因。第 7.2.2 节中的普适性定理表明，更复杂的 FN 网络具有极佳的逼近能力。若将其转化到我们的统计建模问题中，这意味着观测值 Y 可以被足够复杂的 FN 网络任意好地逼近。特别地，对于给定的复杂网络架构，MLE $hat(bold(theta.alt))^(upright("MLE"))$将给出该架构对数据 Y 的最优拟合，因此，该网络不仅反映数据中的系统性效应，也反映噪声部分。这种行为称为对学习数据$cal(L)$的（样本内）过拟合。这意味着此类统计模型通常对未见的（样本外）测试数据$cal(T)$泛化能力较差；图 7.6 中的红色说明了这一点。因此，一般而言，在 FN 网络回归建模中，我们感兴趣的不是寻找 𝜗 的 MLE $hat(bold(theta.alt))^(upright("MLE"))$，而是希望找到（仅）从学习数据$cal(L)$中提取系统性效应的参数估计$hat(bold(theta.alt))$。图 7.5 和图 7.6 中的不同颜色说明了这一点，其中我们假设：(a) 红色给出因过拟合而泛化能力差的模型；(b) 蓝色也给出泛化能力差的模型，因为这些参数化根本没有解释数据中的系统性效应（称为欠拟合）；(c) 绿色给出良好的参数化，其解释数据中的系统性效应并能很好泛化到未见数据。因此，目标是找到位于图 7.5 绿色区域内的参数化。该绿色区域强调了唯一性概念的丧失，因为绿色区域中有无穷多个具有相当泛化能力的模型。接下来我们解释如何利用梯度下降算法，使其可用于寻找绿色区域中的参数化。注 7.8. 图 7.5 中关于损失曲面的讨论基于固定网络架构。近期研究推广了所谓的 Graph HyperNetwork（GHN），它是一种（超）网络，试图通过一个附加网络寻找最优网络架构及其参数化；参见 Zhang 等\[402\] 和 Knyazev 等\[219\]。

#fig("7.7", [将整个数据$cal(D)$（lhs）划分为学习数据$cal(L)$和测试数据$cal(T)$（中间），以及训练数据$cal(U)$、验证数据$cal(V)$和测试数据$cal(T)$（rhs）], [#image("../figures/fig_ch07_7_7.png", width: 90%)])

==== 通过早停实现正则化

如上所述，如果采用经过适当调节的学习率运行梯度下降算法，它将收敛到损失函数的一个局部极小值，这意味着所得的 FN 网络会对学习数据过拟合。因此，我们需要提前对梯度下降算法进行早停。回到图 7.5，通常，我们从损失曲面蓝色区域中的某处启动梯度下降算法（假设红色区域是损失曲面上的一个稀疏集合）。从直观上看，梯度下降算法随后通过利用局部最优步长沿山谷（绿色、黄色和红色区域）下行。由于在算法早期阶段，系统性效应相对于噪声部分起主导作用，梯度下降算法在这一初始阶段（图 7.5 中的蓝色区域）学习这些系统性效应。当算法到达绿色区域时，数据中的噪声部分开始日益影响模型校准（梯度下降步骤），因此，在该阶段应停止算法，并选择已学习的参数用于预测建模。这种早停是一种隐式正则化方式，因为它意味着我们在参数开始学习（含噪）数据的非常个体化特征（并取极端值）之前停止参数拟合。

该早停点通过进行样本外分析来确定。这要求将学习数据$cal(L)$进一步划分为训练数据$cal(U)$和验证数据$cal(V)$。训练数据$cal(U)$用于梯度下降参数学习，验证数据$cal(V)$用于通过即时（样本外）验证分析来跟踪过拟合。该划分如图 7.7 所示，其中还强调验证数据$cal(V)$与测试数据$cal(T)$不相交，后者仅在最后一步用于比较不同的统计模型（例如，GLM 与 FN 网络）。也就是说，模型比较是在$cal(T)$上以适当的样本外方式进行的，而这些模型各自仅在$cal(U)$和$cal(V)$上拟合。因此，对于采用早停的 FN 网络拟合，我们需要合理数量的数据，能够划分为 3 个足够大的数据集，使每个数据集都适合其用途。

#fig("7.8", [SGD 算法在不同迭代 t ≥ 0 下的训练损失$frak(D) \( cal(U) \, bold(theta.alt)^(\( t \)) \)$与验证损失$frak(D) \( cal(V) \, bold(theta.alt)^(\( t \)) \)$的对比], [#image("../figures/fig_ch07_7_8.png", width: 76%)])

为进行早停，我们将学习数据$cal(L)$划分为训练数据$cal(U)$和验证数据$cal(V)$。随后可将普通梯度下降算法修改如下。



#algotitle([带早停的普通梯度下降算法])


#numlist((
[
1\.
选择初始网络参数$bold(theta.alt)^(\( 0 \)) in bb(R)^r$。
],
[
2\.
对 t ≥ 0 进行迭代，直至满足早停准则：
#numlist((
[
(a)
使用(7.16)和命题7.5的反向传播方法（针对双曲正切激活函数），在训练数据$cal(U)$上计算网络参数 𝜗 = 𝜗#super[(t)]; 处的梯度$nabla_(bold(theta.alt)) frak(D) \( cal(U) \, bold(theta.alt) \)$。
],
[
(b)
以合适的学习率 ϱ#sub[t+1]; \> 0 进行梯度下降步。
#dmath($ bold(theta.alt)^(\( t \)) med mapsto med bold(theta.alt)^(\( t + 1 \)) = bold(theta.alt)^(\( t \)) - 𝜚_(t + 1) nabla_(bold(theta.alt)) frak(D) \( cal(U) \, bold(theta.alt)^(\( t \)) \) . $)
],
[
(c)
在验证数据$cal(V)$上计算验证损失$frak(D) \( cal(V) \, bold(theta.alt)^(\( t \)) \)$。
],
[
(d)
若验证损失增加，即若
#eqn("7.27", $ frak(D) \( cal(V) \, bold(theta.alt)^(\( t \)) \) med > med frak(D) \( cal(V) \, bold(theta.alt)^(\( t - 1 \)) \) \, $)
并返回学习得到的参数（估计值）$hat(bold(theta.alt)) = bold(theta.alt)^(\( t - 1 \))$。
]
,))
]
,))



在实际应用中，我们使用SGD算法；该算法也可能出现不稳定的步，因为并非所有随机（小）批次都必然是数据的典型代表。在这种情况下，我们应当使用比(7.27)更精细的停止准则，例如，若验证损失连续五次增加则提前停止。

图7.8给出了在训练数据$cal(U)$和验证数据$cal(V)$上应用SGD算法的一个示例。训练损失为蓝色，验证损失为绿色。我们观察到验证损失在第52个训练轮次后达到最小值（橙色竖线），因此拟合算法应在此处停止。关于图7.8，我们给出几点说明：

#bullist((
[
学习数据$cal(L)$完全对应第5.2.4节的索赔频率数据，另见表5.2。我们取10%作为验证数据，由此得到$\| cal(U) \| = 549' 185$和$\| cal(V) \| = 61' 021$。对于SGD算法，我们使用大小为10′000的批次，这意味着一个训练轮次对应 ⌊549′185∕10′000⌋ = 54 个梯度下降步。对于大小为10′000的批次，在泊松模型中，对于平均频率为$macron(lambda) = 7.36 %$的情形，我们预期的近似估计精度为
#dmath($ [overline(lambda) - 2 sqrt(frac(overline(lambda), 10' 000 overline(v))) \, med overline(lambda) + 2 sqrt(frac(overline(lambda), 10' 000 overline(v)))] = \[ 6.62 % \, 8.11 % \] \, $)
#fig("7.9", [（左图）q#sub[0]; = 40 的独热编码；（右图）用于 VehBrand 和 Region 的嵌入层，嵌入维度为 b = 2，且 q#sub[0]; = 11；其余网络架构相同，其中（q#sub[1];，q#sub[2];，q#sub[3];）= (20, 15, 10)，深度为 d = 3], [#image("../figures/fig_ch07_7_9.png", width: 90%)])
在我们的学习数据上平均风险暴露为$macron(v) = 0.5283$，另参见例3.22。
],
[
图7.8所用的FN网络架构即图7.2所示的架构，对分类变量采用独热编码（见下文第7.3.1节），且响应变量由泊松分布建模。
],
[
训练损失$frak(D) \( cal(U) \, bold(theta.alt)^(\( t \)) \)$（图7.8中的蓝色曲线）略有起伏，这是因为我们使用的SGD并非每个批次都能使损失实现最优下降。注意，图中的损失数值对应整个训练轮次上的平均损失，即在我们情形下为54个SGD步的平均值。还应注意，纵轴尺度显示的并不是泊松偏差损失：我们使用的是keras \[77\]提供的损失数值，这些数值省略了偏差损失中与参数估计无关的所有项。
]
,))

我们以若干评注结束本节。

评注 7.9。

#bullist((
[
我们执行早停，因为否则复杂的 FN 网络会在样本内对学习数据过拟合。在这一阶段，人们可能倾向于选择较小的网络以防止过拟合。一般而言，这并不是明智之举，因为网络需要足够的灵活性才能拟合数据。也就是说，模型需要具有一定的冗余性，才能成功应用 SGD 算法，否则该算法可能会陷入鞍点或瓶颈。因此，所选择的网络架构应高于必要最小复杂度的下界，而高于该下界的不同架构将提供相似的精度（没有明显更优者）。
],
[
所选择的网络将包含某些随机元素，并且 SGD 算法的不同运行会提供不同的解。首先，算法的初始化$bold(theta.alt)^(\( 0 \)) in bb(R)^r$是随机选择的；由于我们对算法进行早停，且不存在唯一最优点，所选解将取决于这一随机初始化。其次，训练数据与验证数据之间的划分是随机进行的；第三，训练数据到小批量的划分也是随机进行的。所有这些随机元素都使早停后的 SGD 解不唯一。
],
[
早停意味着所选择的网络参数估计$hat(bold(theta.alt))$不对应得分方程的解，因此关于 MLEs 的渐近结果不适用，见定理 3.28。
]
,))

== 7.3　前馈神经网络示例

=== 7.3.1　特征预处理

与 GLMs 类似，我们在 FN 网络回归建模中也需要对特征分量进行预处理。前文针对 GLMs 的第 5.2.2 节被称为“特征工程”，因为我们需要使特征分量相对于给定的回归任务具有适当的函数形式。本节称为“特征预处理”，因为我们不需要为 FN 网络设计特征。我们只需将它们整理成适合输入网络的（表格）形式，随后网络将通过表示学习自动进行特征工程。

==== 分类特征分量：独热编码

在 GLMs 中，分类特征已通过虚拟编码处理。虚拟编码提供满秩设计矩阵。对于 FN 网络回归建模，满秩性质并不重要，因为无论如何，目标函数中既不存在单一（局部）最小值，我们也不想计算网络参数的 MLE。通常，在 FN 网络回归建模中，对分类变量使用独热编码，以单位向量编码每个水平。假设原始特征分量$tilde(x)_j$是取 K 个不同水平 {a#sub[1];, …, a#sub[K];} 的分类变量。独热编码通过嵌入映射获得

#eqn("7.28", $ tilde(x)_j mapsto bold(x)_j = \( upright(bold(1))_({ tilde(x)_j = a_1 }) \, dots.h \, upright(bold(1))_({ tilde(x)_j = a_K }) \)^top in { 0 \, 1 }^K . $)

表7.2给出了一个明确的例子，应将其与表5.1进行比较。

#tab("7.2", [独热编码示例：将 K = 11 个水平（颜色）映射到 11 维欧几里得空间$bb(R)^11$的单位向量，并将所得编码向量以行向量形式展示], [#tablebody[
#table(
  columns: 12,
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
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[5]; = 洋红色]],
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
  table.cell(align: left + horizon)[0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[a#sub[6]; = 紫色]],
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
  table.cell(align: left + horizon)[0],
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
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1]
)
]])

==== 连续特征分量

连续特征分量不需要任何预处理，但可以直接输入 FN 网络，由网络负责表示学习。然而，要高效使用梯度下降方法，通常要求所有特征分量处于相近的尺度，并且在其取值范围内大致均匀分布。这使得梯度下降步骤能更有效地利用相关方向。

一种可能是使用 MinMaxScaler。令$x_j^(-)$和$x_j^(+)$分别为连续特征分量 x#sub[j]; 的可能最小和最大特征值，即$x_j in \[ x_j^(-) \, x_j^(+) \]$。我们对所有数据 1 ≤ i ≤ n，通过下式将该连续特征分量变换为单位尺度：

#eqn("7.29", $ x_(i \, j) med mapsto med x_(i \, j)^(upright("MM")) = 2 med frac(x_(i \, j) - x_j^(-), x_j^(+) - x_j^(-)) - 1 med in med \[ - 1 \, 1 \] . $)

得到的特征值$\( x_(i \, j)^(upright("MM")) \)_(1 lt.eq i lt.eq n)$应大致均匀分布在区间 \[−1, 1\] 内。如果不是这样，例如因为特征值中存在离群值，我们可以先对其进行非线性变换，以获得分布更均匀的值。例如，我们考虑对数尺度上的汽车频率示例的密度。

MinMaxScaler 的另一种替代方案是考虑使用所有数据 x#sub[i,j]; 上的经验均值$macron(x)_j$和经验标准差$hat(sigma)_j$进行归一化。即，

#eqn("7.30", $ x_(i \, j) med mapsto med x_(i \, j)^(upright("sd")) = frac(x_(i \, j) - macron(x)_j, hat(sigma)_j) . $)

MinMaxScaler 与使用经验均值和标准差的归一化哪种效果更好，取决于具体应用。在应用中重要的是，我们对训练数据$cal(U)$、验证数据$cal(V)$和测试数据$cal(T)$的归一化使用完全相同的值，以使同一网络适用于所有这些数据集。为记号简便，我们将分别省略$x_(i \, j)^(upright("MM"))$或$x_(i \, j)^(upright("sd"))$中的上标，并在全文中假设所有特征分量都已得到适当预处理。

=== 7.3.2　实验：汽车保险频率的泊松 FN 网络

我们给出第一个应用于法国 MTPL 索赔频率数据的 FN 网络示例，该数据在第 5.2.4 节中研究。我们假设索赔次数 N#sub[i]; 相互独立且服从泊松分布，其索赔次数密度为 (5.26)，其中我们将 GLM 回归函数$bold(x) mapsto exp chevron.l bold(beta) \, bold(x) chevron.r$替换为 FN 网络回归函数

#dmath($ bold(x) in cal(X) med mapsto med mu \( bold(x) \) = exp chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r . $)

我们使用一个深度为 d = 3 的 FN 网络，其神经元数量为 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)，并采用双曲正切激活函数。我们对分类变量 VehBrand 和 Region 进行独热编码预处理，分别给出 11 和 22 的输入维度。二值变量 VehGas 编码为 0–1。由于数据稀缺，我们对连续变量 VehAge 在 20 处、DrivAge 在 90 处和 BonusMalus 在 150 处进行右删失，并将 Density 变换到对数尺度。然后，我们对每个这些（修改后的）连续变量 Area、VehPower、VehAge、DrivAge、BonusMalus 和 log(Density) 应用 MinMaxScaler。这为我们提供了输入维度 q#sub[0]; = 11 + 22 + 1 + 6 = 40。所得的 FN 网络如图 7.2 所示，其中独热编码变量 VehBrand 用橙色表示，Region 用品红色表示。其网络参数$bold(theta.alt) in bb(R)^r$的维度为 r = 1′306。

#envblock([代码清单 7.1 使用 R 库 keras \[77\] 的深度为 d = 3 的 FN 网络], [
#align(center)[#image("../figures/fig_ch07_x01.png", width: 100%)]
], listing: true)

#envblock([代码清单 7.2 图 7.2 所示的 FN 网络], [
#align(center)[#image("../figures/fig_ch07_x02.png", width: 100%)]
], listing: true)

#envblock([代码清单 7.3 使用 R 库 keras \[77\] 拟合 FN 网络], [
#align(center)[#image("../figures/fig_ch07_x03.png", width: 100%)]
], listing: true)

该网络使用 R 中的库 keras \[77\] 实现。代码见代码清单 7.1，所得网络架构总结于代码清单 7.2。现将该网络拟合到数据。我们使用 10’000 的批次大小，采用 SGD 的 nadam 版本，将 10% 的学习数据$cal(L)$作为验证数据$cal(V)$，其余 90% 作为训练数据$cal(U)$。随后运行相应的 SGD 算法，并通过回调函数取得验证损失最低的网络。这见代码清单 7.3。训练数据和验证数据上的拟合表现如图 7.8 所示；由于第 52 个训练轮次具有最低的验证损失，我们在该轮次之后取得网络校准结果。结果列于表 7.3。

#tab("7.3", [运行时间、参数数量、样本内和样本外偏差损失（单位为 10#super[−2];）以及 Poisson 零模型、表 5.5 中的模型 Poisson GLM3 和 FN 网络模型（对分类变量进行独热编码）的样本内平均频率], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[独热 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[51 s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.757],
  table.cell(align: left + horizon)[23.885],
  table.cell(align: left + horizon)[6.96%]
)
]])

从表7.3的结果可以得出结论：FN 网络优于泊松 GLM3 模型（样本外），因为其在测试数据$cal(T)$上具有（明显）更低的样本外偏差损失。这可能表明特征分量之间存在 GLM 未捕捉到的交互作用。51秒的运行时间对应于达到最小验证损失之前的运行时间；当然，在实践中我们需要在该最小验证损失之后继续运行，以确保确实找到了最小值。最后且重要的是，我们观察到，这种提前停止的 FN 网络校准不满足平衡性质，因为该拟合模型得到的平均频率为6.96%，低于7.36%的经验频率。这是该 FN 网络拟合方法的一个主要缺陷，下文第7.4.2节将进一步讨论。

我们可以对不同批量大小、SGD 方法的变体、运行时间等进行详细分析。我们简要总结研究结果；该总结也基于 Ferrario 等\[127\] 的研究结果。我们已在大小为2’000、5’000、10’000和20’000的批量上拟合该模型，似乎约5’000的批量大小性能最佳，无论就样本外性能还是就达到最小验证损失的运行时间而言都是如此。比较不同优化器 rmsprop、adam 和 nadam，可以明显优先选择 nadam：三种优化器所得的预测精度相似（它们都到达图7.5中的绿色区域），但与 rmsprop 和 adam 相比，nadam 达到该最优点所需时间仅为其一半。

最后我们强调，SGD 算法的不同初始点 𝜗#super[(0)]; 会产生不同的网络校准，且差异可能相当大。这将在下文第7.4.4节讨论。此外，我们还可以探索不同的网络架构，包括更简单的架构、更复杂的架构以及不同的激活函数等。只要网络高于某个最小复杂度界限，这些不同架构的结果与我们的结果不会有本质差异。至此结束我们关于 FN 网络的第一个示例；该示例是后续各节所介绍的改进版本的基准。

== 7.4　网络中的特殊特性

=== 7.4.1　专用层

到目前为止，我们的网络由堆叠的 FN 层组成，信息以有向无环前馈路径从一个 FN 层传递到下一个 FN 层。本节讨论在 FN 网络中执行特定任务的专用层。这些包括嵌入层、丢弃层和归一化层。这些模块应被视为 FN 层的附加组件。除了这些附加组件，还有循环层和卷积层。这两类层将在下文各自章节中讨论，因为它们的重要性不仅限于作为 FN 层的附加组件。

==== 用于分类特征分量的嵌入层

分类特征分量已通过虚拟编码或独热编码处理，这导致第一个 FN 层中出现大量网络参数，见图 7.2。自然语言处理（NLP）对分类特征分量的处理方式不同，即它把分类特征分量（或 NLP 中的词）嵌入到一个小维度 b 的欧几里得空间$bb(R)^b$中。这个小维度 b 是一个超参数，必须由建模者选择，并且通常选择为远小于该分类特征的水平总数。这种嵌入技术在 NLP 中相当常见，见 Bengio 等 \[27–29\]，但它超越了 NLP 应用，见 Guo–Berkhahn \[176\]，并且由 Richman \[312, 313\] 以及 Schelldorfer–Wüthrich 的教程\[329\] 引入精算界。

我们假设与虚拟编码 (5.21) 和独热编码 (7.28) 中相同的设置，即我们有一个取 K 个不同水平 {a#sub[1];, …, a#sub[K];} 的原始分类特征分量$tilde(x)_j$。在独热编码中，这 K 个水平被映射到欧几里得空间$bb(R)^K$的 K 个单位向量，因此所有水平具有相同的相互欧几里得距离。这似乎不是比较不同水平的最佳方式，因为在我们的回归分析中，我们希望识别相对于回归任务更相似的水平，因此这些水平应当聚类。对于嵌入层，选取一个维度为 b \< K 的欧几里得空间$bb(R)^b$，通常（远）小于 K。然后考虑嵌入映射

#eqn("7.31", $ bold(e) : { a_1 \, dots.h \, a_K } arrow.r bb(R)^b \, #h(2em) a_k mapsto bold(e) \( a_k \) =^(upright("def.")) bold(e)^(\( k \)) . $)

也就是说，每个水平 a#sub[k]; 获得一个向量表示$bold(e)^(\( k \)) in bb(R)^b$，其维度低于其在$bb(R)^K$中的独热编码对应表示。表示 e#super[(k)]; 和$bold(e)^(\( k' \))$在$bb(R)^b$中的邻近性，即两个水平 a#sub[k]; 和$a_(k')$的邻近性，应与相对于当前回归任务的相似性有关。这样的嵌入涉及 K 个维度为 b 的向量$bold(e)^(\( k \)) in bb(R)^b$，因此涉及 Kb 个参数，称为嵌入权重。

在网络建模中，这些嵌入权重 e#super[(1)];、……、e#super[(K)]; 也可以在梯度下降训练期间学习得到。基本上，这只意味着对于分类变量，我们在第一个 FN 层 z#super[(1)]; 之前添加一个额外的嵌入层，即对于分类特征分量，我们将网络的深度增加 1（通过一个非全连接层）。对于第7.3.2节的法国 MTPL 保险示例，这在图7.9（右侧）中进行了说明。左侧图展示了当我们对分类变量 VehBrand 和 Region 应用独热编码时的网络；这导致网络参数维度为 r = 1′306。右侧图首先将 VehBrand 和 Region 嵌入两个二维空间，由橙色和品红色圆圈表示。这些嵌入与其余特征分量拼接，从而在该示例中提供了新的维度 q#sub[0]; = 7 + 2 + 2 = 11。这导致网络参数维度为 r = 726 + 22 + 44 = 792，其中 22 + 44 = 66 表示 11 个 VehBrand 和 22 个法国 Region 的二维嵌入权重，见清单7.5。例7.10（分类特征的嵌入层）。我们重新审视第7.3.2节的示例，但用维度 b = 2 的嵌入层替换分类变量的独热编码。相应的 R 代码见清单7.4，所得模型在清单7.5和图7.9（右侧）中说明。

#envblock([清单7.4 使用嵌入层的深度 d = 3 的 FN 网络], [
#align(center)[#image("../figures/fig_ch07_x04.png", width: 100%)]
], listing: true)

#envblock([清单7.5 使用维度 b = 2 的嵌入层的图7.9（右侧）FN 网络摘要], [
#align(center)[#image("../figures/fig_ch07_x05.png", width: 86%)]
], listing: true)

除了用嵌入层替换独热编码外，我们使用与第7.3.2节完全相同的 FN 网络架构，并在批量大小、优化器和早停策略方面采用相同的拟合策略。结果列于表7.4。

#tab("7.4", [运行时间、参数数量、样本内和样本外偏差损失（单位为 10#super[−2];），以及泊松零模型、表5.5中的模型 Poisson GLM3 和 FN 网络模型（分别使用独热编码和维度 b = 2 的嵌入层）的样本内平均频率], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[独热编码前馈神经网络 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)]],
  table.cell(align: left + horizon)[51 s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.757],
  table.cell(align: left + horizon)[23.885],
  table.cell(align: left + horizon)[6.96%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入前馈神经网络 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)]],
  table.cell(align: left + horizon)[120 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.694],
  table.cell(align: left + horizon)[23.820],
  table.cell(align: left + horizon)[7.24%]
)
]])

首先需要指出的是，与独热编码相比，使用嵌入层进行模型校准耗时更长。主要原因在于，嵌入层会使网络深度增加一层，如图7.9所示。因此，反向传播耗时更多，收敛更慢，需要更多梯度下降步骤。从图7.10可以看出，过拟合程度更低。与独热编码模型相比，最终拟合模型具有略好的样本外性能。然而，不应夸大这一性能的轻微改进，因为如注7.9所解释，SGD拟合涉及若干随机因素，选择不同的随机种子可能改变结果。我们指出，平衡性质并未满足，因为拟合模型的平均频率与经验频率不相符，见表7.4最后一列；下文第7.4.2节将再次讨论这一点。

#fig("7.10", [在针对类别变量采用嵌入层的深层前馈神经网络中，SGD算法在不同迭代 t ≥ 0 下的训练损失$frak(D) \( cal(U) \, bold(theta.alt)^(\( t \)) \)$与验证损失$frak(D) \( cal(V) \, bold(theta.alt)^(\( t \)) \)$], [#image("../figures/fig_ch07_7_10.png", width: 76%)])

对类别变量使用嵌入层的一个主要优势在于，我们能够得到名义变量的连续表示，其中邻近性可解释为针对当前回归任务的相似性。图7.11很好地说明了这一点，该图展示了类别变量 VehBrand 和 Region 所得的二维嵌入$bold(e)^(mono(V e h B r a n d)) in bb(R)^2$和$bold(e)^(mono(R e g i o n)) in bb(R)^2$。Region 的嵌入$bold(e)^(mono(R e g i o n)) in bb(R)^2$与法国地图表现出令人惊讶的相似性，例如，巴黎地区 R11 与 R23、R22、R21、R26、R24 相邻（在法国地图上也是如此），科西嘉岛 R94 以及法国南部 R93、R91 和 R73 与其他地区明显分离，等等。对 VehBrand 的嵌入也可以作出类似观察：日本汽车 B12 与其他汽车相距较远，汽车 B1、B2、B3 和 B6（Renault、Nissan、Citroen、Volkswagen、Audi、Skoda、Seat 和 Fiat）聚集成簇，等等。$square.filled.medium$

#fig("7.11", [嵌入维度 b = 2 时类别变量 VehBrand 和 Region 的嵌入权重$bold(e)^(mono(V e h B r a n d)) in bb(R)^2$和$bold(e)^(mono(R e g i o n)) in bb(R)^2$], [#image("../figures/fig_ch07_7_11.png", width: 100%)])

==== Dropout层与正则化

上文已通过早停处理了对学习数据的过拟合。参照第6.2节，也可以使用正则化。例如，将 (7.14) 替换为以下 L#super[p]; 正则化对应式即可轻松实现。

#dmath($ bold(theta.alt) med mapsto med 2 / n sum_(i = 1)^n v_i / phi #scale(x: 180%, y: 180%)[\(] Y_i h (Y_i) - kappa (h (Y_i)) - Y_i h (mu_(bold(theta.alt)) \( bold(x)_i \)) + kappa (h (mu_(bold(theta.alt)) \( bold(x)_i \))) #scale(x: 180%, y: 180%)[\)] + lambda ∥bold(theta.alt)_(-)∥ zws_p^p \, $)

对某个 p ≥ 1 和正则化参数 λ \> 0，其中缩减网络参数$bold(theta.alt)_(-) in bb(R)^(r - 1)$排除了输出层的截距参数 β#sub[0];，我们也在广义线性模型（GLM）语境下参考 (6.4)。对于分组惩罚项，我们参考 (6.21)。该方法难点在于正则化参数 λ 的调优：运行时间是一个问题，合适的分组是另一个问题，而最优网络的非唯一性则是又一个问题，后者可能显著扭曲对合理正则化参数的选择。

一种更常用的防止 FN 层中的单个神经元对某一任务过拟合的方法是所谓的丢弃层。丢弃层是位于 FN 层之间的附加层，它在梯度下降训练期间随机从网络中移除神经元，即每个梯度下降步骤中，任意被标记的神经元都以固定概率 δ ∈ (0, 1) 独立于其他神经元被移除。这种随机移除意味着，剩余神经元的组合需要足够均衡，以承担被丢弃神经元的角色。因此，单个神经元不能对某一任务过度训练，因为它需要能够扮演若干不同角色。丢弃由 Srivastava 等\[345\] 和 Wager 等\[373\] 提出。

#envblock([代码清单 7.6：使用丢弃层、岭正则化与归一化层的深度 d = 3 的 FN 网络], [
#align(center)[#image("../figures/fig_ch07_x06.png", width: 100%)]
], listing: true)

代码清单 7.6 给出一个示例：我们在第一个 FN 层之后添加丢弃概率为 δ = 0.01 的丢弃层，并在第二个 FN 层中对权重$\( w_(1 \, 1)^(\( 2 \)) \, dots.h \, w_(q_1 \, q_2)^(\( 2 \)) \)$应用岭正则化，即排除截距$w_(0 \, j)^(\( 2 \))$，1 ≤ j ≤ q#sub[2];。丢弃层和正则化均仅在梯度下降拟合期间使用，这些网络特征在预测期间被禁用。

如下线性高斯回归示例所示，丢弃与岭正则化密切相关；这一考虑取自 Efron–Hastie \[117\] 第 18.6 节。假设我们有一个采用平方损失函数的线性回归问题

#dmath($ frak(D) \( bold(Y) \, bold(beta) \) = 1 / 2 sum_(i = 1)^n (Y_i - chevron.l bold(beta) \, bold(x)_i chevron.r)^2 . $)

在这一高斯情形下，我们假设观测和特征均已标准化，见第 6.2.4 节。这意味着对所有 1 ≤ j ≤ q，有$sum_(i = 1)^n Y_i = 0$、$sum_(i = 1)^n x_(i \, j) = 0$和$n^(- 1) sum_(i = 1)^n x_(i \, j)^2 = 1$。这种标准化意味着我们可以省略截距参数 β#sub[0];，因为其 MLE 等于 0。

我们引入独立同分布的丢弃随机变量 I#sub[i,j];（1 ≤ i ≤ n，1 ≤ j ≤ q），其中 (1 − δ)I#sub[i,j]; 服从参数为 1 − δ ∈ (0, 1) 的伯努利分布。这种缩放意味着$bb(E) \[ I_(i \, j) \] = 1$。利用这些伯努利随机变量，我们将上述平方损失函数修改为

#dmath($ frak(D)_I \( bold(Y) \, bold(beta) \) = 1 / 2 sum_(i = 1)^n (Y_i - sum_(j = 1)^q beta_j I_(i \, j) x_(i \, j))^2 \, $)

即每个单独分量 x#sub[i,j]; 都可以独立于其他分量被丢弃。高斯 MLE 要求将$frak(D)_I \( bold(Y) \, bold(beta) \)$关于$bold(beta) in bb(R)^q$的梯度设为零。平均得分方程由下式给出（我们对丢弃随机变量 I#sub[i,j]; 取平均）：

#dmath($ bb(E)_delta [nabla_(bold(beta)) frak(D)_I \( bold(Y) \, bold(beta) \) divides bold(Y)] & = - frak(X)^top bold(Y) + frak(X)^top frak(X) bold(beta) + frac(delta, 1 - delta) "diag" (sum_(i = 1)^n x_(i \, 1)^2 \, dots.h \, sum_(i = 1)^n x_(i \, q)^2) bold(beta)\
 & = - frak(X)^top bold(Y) + frak(X)^top frak(X) bold(beta) + frac(delta n, 1 - delta) bold(beta) =^(!) 0 \, $)

其中我们使用了设计矩阵$frak(X) in bb(R)^(n times q)$各列的归一化（去掉截距列）。这是线性高斯情形下的岭回归，正则化参数为 λ = δ∕(2(1 − δ)) \> 0，其中 δ ∈ (0, 1)，见 (6.9)。

==== 归一化层

在 (7.29) 和 (7.30) 中，我们讨论了连续特征分量应进行预处理，使所有分量处于同一尺度，否则梯度下降拟合可能不够高效。对于 FN 层 1 ≤ m ≤ d 中学习到的表示 z#super[(m:1)];(x#sub[i];)，也可能出现类似现象。特别是，当我们选择无界激活函数 ϕ 时，就会出现这种情况。因此，将给定 FN 层中的分量$z_j^(\( m : 1 \)) \( bold(x)_i \)$（1 ≤ j ≤ q#sub[m];）重新缩放到同一尺度可能是有利的。为实现这一点，对每个神经元$z_j^(\( m : 1 \)) \( bold(x)_i \)$在所考虑的（小）批量内按给定样本 i 应用归一化步骤 (7.30)。这会在相应 FN 层的每个神经元中增加两个参数（用于经验均值和经验标准差）。但请注意，所有这些操作都具有线性性质。因此，它们不会影响预测模型（即这些操作在 (7.6) 的标量积中相消），但它们可能改进梯度下降算法的性能。

清单 7.6 中的代码在第 6 行使用了归一化层。在我们的应用中，并非必须使用这些归一化层，因为它们在 SGD 算法中并未带来更好的运行时间；请注意，我们的网络并不很深，并且使用对称且有界的双曲正切激活函数。

=== 7.4.2　神经网络中的平衡性质

我们在表 7.4 中看到，FN 网络在索赔频率预测方面以更低的样本外损失优于 GLM。我们对此作如下解释。对 GLM 而言，特征工程并未以最优方式完成，因为 FN 网络发现了所选 GLM 中不存在的建模结构。因此，FN 网络对未见数据具有更好的泛化能力，即我们能够用 FN 网络在细粒度层面上更好地预测新数据。然而，在单个保单层面拥有更精确的模型并不必然意味着该模型在全局组合层面也表现更好。在我们的例子中，我们看到单个保单层面上的误差可能更小，但这些更小的误差并未汇总为平均组合频率上更精确的模型。在我们的情形中，平均组合频率存在误设定，见表 7.4 的最后一列。这是保险定价中的一个重大缺陷，因为它可能导致总体价格水平的误设定，而这需要校正。我们称这种校正为偏差正则化。

==== 简单偏差正则化

直接的校正方法是相应调整截距参数$beta_0 in bb(R)$。也就是说，比较经验均值

#dmath($ macron(mu) = frac(sum_(i = 1)^n v_i Y_i, sum_(i = 1)^n v_i) \, $)

至拟合 FN 网络的模型平均

#dmath($ hat(mu) = frac(sum_(i = 1)^n v_i mu_(hat(bold(theta.alt))) \( bold(x)_i \), sum_(i = 1)^n v_i) \, $)

其中，所学习到的网络参数来自（提前停止的）SGD 算法。该拟合模型的输出为

#dmath($ bold(x)_i med mapsto med mu_(hat(bold(theta.alt))) \( bold(x)_i \) = g^(- 1) ⟨hat(bold(beta)) \, hat(bold(z))^(\( d : 1 \)) \( bold(x)_i \)⟩ = g^(- 1) (hat(beta)_0 + sum_(j = 1)^(q_d) hat(beta)_j hat(z)_j^(\( d : 1 \)) \( bold(x)_i \)) \, $)

其中$hat(bold(z))^(\( d : 1 \))$中的帽号表示我们在 FN 层中使用估计权重$hat(bold(w))_l^(\( m \))$，1 ≤ l ≤ q#sub[m];，1 ≤ m ≤ d。平衡性质可以通过将$hat(beta)_0$替换为以下恒等式的解$hat(hat(beta))_0$来校正

#dmath($ sum_(i = 1)^n v_i Y_i =^(!) sum_(i = 1)^n v_i g^(- 1) (hat(beta)_0 + sum_(j = 1)^(q_d) hat(beta)_j tilde(z)_j^(\( d : 1 \)) \( bold(x)_i \)) . $)

由于 g#super[−1]; 连续且严格单调，只要 g#super[−1]; 的值域覆盖 Y#sub[i]; 的支撑集，该要求就有唯一解。若采用对数连接 g(⋅) = log(⋅)，则可容易地求解并得到

#dmath($ hat(hat(beta))_0 = hat(beta)_0 + upright("log") (macron(mu) / hat(mu)) . $)

==== 典范连接选择下的精细偏差正则化

若采用典范连接 g = h = (κ′)#super[−1];，我们可以做得更好，因为此类 GLM 的 MLE 自动具有平衡性质，见推论 5.7。选择 SGD 学习得到的网络参数。用$hat(bold(z))^(\( d : 1 \))$表示基于估计权重$hat(bold(w))_1^(\( 1 \)) \, dots.h \, hat(bold(w))_(q_d)^(\( d \))$的拟合网络架构。这使我们能够研究原始特征 x#sub[1];，…，x#sub[n]; 在最后一个 FN 层中的学习表示。我们将这些学习表示记为

#eqn("7.32", $ hat(bold(z))_1 = hat(bold(z))^(\( d : 1 \)) \( bold(x)_1 \) \, med dots.h \, med hat(bold(z))_n = hat(bold(z))^(\( d : 1 \)) \( bold(x)_n \) med in { 1 } times bb(R)^(q_d) . $)

这些学习表示可用作解释响应 Y 的新特征。我们通过下式定义特征工程后的设计矩阵

#dmath($ tilde(frak(X)) = \( tilde(bold(z))_1 \, dots.h \, tilde(bold(z))_n \)^top in bb(R)^(n times \( q_d + 1 \)) . $)

基于这一新的设计矩阵$hat(frak(X))$，只要该设计矩阵满秩 q#sub[d]; + 1 ≤ n，我们就可以运行一个经典 GLM，得到唯一 MLE $hat(bold(beta))^(upright("MLE")) in bb(R)^(q_d + 1)$，见命题 5.1。由于采用典范连接，这个重新校准的 FN 网络将自动满足平衡性质，所得回归函数为

#eqn("7.33", $ bold(x) med mapsto med hat(mu) \( bold(x) \) = h^(- 1) ⟨hat(bold(beta))^(upright("MLE")) \, hat(bold(z))^(\( d : 1 \)) \( bold(x) \)⟩ . $)

这是 Wüthrich \[390\] 的提议。我们给出一些评注。

评注 7.11。

#bullist((
[
针对输出参数$bold(beta) in bb(R)^(q_d + 1)$的这一额外 MLE 步骤可能导致过拟合。在这种情况下，可以选择维度更低的最后一个 FN 层。或者，可以探索在 SGD 中采用更早停止的规则。
],
[
Wüthrich \[390\] 还探索了其他偏差校正方法，例如使用收缩的正则化。与回归树结合，可以在预先定义的子组合上实现平均。我们不再进一步探讨这些其他方法，因为它们在应用中稳健性较低且更困难。
]
,))

例7.12（网络中的平衡性质）。我们将这一额外的 MLE 步骤应用于表7.4中的两个 FN 网络。注意，在这两个例子中，我们考虑使用 g 的典范连接的泊松模型，因此，所得的调整后网络 (7.33) 将自动满足平衡性质，见推论5.7。

#envblock([代码清单7.7 平衡性质调整 (7.33)], [
#align(center)[#image("../figures/fig_ch07_x07.png", width: 100%)]
], listing: true)

在代码清单7.7中，我们展示了必须添加到代码清单7.1–7.3中的必要代码。在代码清单7.7的第7–8行，我们提取学习到的表示 (7.32)，它们在第13–14行被用作泊松 GLM 中的新特征。所得的 MLE $hat(bold(beta))^(upright("MLE")) in bb(R)^(q_d + 1)$在第17–20行被赋值给网络参数$hat(bold(theta.alt))$。表7.5展示了所得偏差正则化 FN 网络的性能。

#tab("7.5", [运行时间、参数数量、样本内与样本外偏差损失（单位为 10#super[−2];），以及以下模型的样本内平均频率：泊松零模型、表5.5的模型 Poisson GLM3、FN 网络模型（分别采用独热编码和维度为 b = 2 的嵌入层），及其偏差正则化对应模型], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[独热 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[51 s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.757],
  table.cell(align: left + horizon)[23.885],
  table.cell(align: left + horizon)[6.96%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[120 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.694],
  table.cell(align: left + horizon)[23.820],
  table.cell(align: left + horizon)[7.24%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差正则化的独热 FN]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.742],
  table.cell(align: left + horizon)[23.878],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[偏差正则化的嵌入 FN]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%]
)
]])

首先，我们从表 7.5 的最后一列观察到，偏差正则化步骤（7.33）确实提供了平衡性质。一般而言，样本内损失（必然）会下降，因为$hat(bold(beta))^(upright("MLE"))$在样本内比提前停止的 SGD 解$hat(bold(beta))$更优。在样本外，这会使独热编码变体得到小幅改善，而使嵌入变体出现小幅恶化，即后者在这一额外的 MLE 步骤中略微过拟合。然而，这些差异相对较小，因此这里我们不必进一步担心过拟合问题。至此本示例结束。$square.filled.medium$

==== 偏差正则化的自动校准

我们提出另一种纠正平衡性质潜在失效的方法。该方法不依赖于特定类型的回归模型，即它可以应用于任何回归模型。这一提议可追溯至 Denuit 等人\[97\]，并且基于 Patton \[297\] 和 Krüger–Ziegel \[227\] 提出的自动校准概念。我们首先描述自动校准及其含义。定义 7.13。若$bb(E) \[ Y \| Z \] = Z$几乎必然成立，则随机变量 Z 是随机变量 Y 的自动校准预测。

若响应 Y 由特征 X = x 描述，我们考虑给定 X 时 Y 的条件均值，

#dmath($ mu \( bold(X) \) = bb(E) [Y \| bold(X)] . $)

该条件均值 μ(X) 是响应 Y 的自动校准预测。利用塔性质并注意到 σ(μ(X)) ⊂ σ(X)，几乎必然可得，

#dmath($ bb(E) lr(\[Y|) mu \( bold(X) \)\] = bb(E) lr(\[bb(E) lr(\[Y|) bold(X)\]|) mu \( bold(X) \)\] = bb(E) lr(\[mu \( bold(X) \)|) mu \( bold(X) \)\] = mu \( bold(X) \) . $)

为了进一步理解自动校准与预测占优，我们引入凸序的概念；预测占优已在定义 4.20 中引入。定义 7.14（凸序）。若对所有期望存在的凸函数 Ψ 均有$bb(E) \[ Psi \( Z_1 \) \] gt.eq bb(E) \[ Psi \( Z_2 \) \]$，则称随机变量 Z#sub[1]; 在凸序意义下大于随机变量 Z#sub[2];，记作 Z#sub[1]; ≽#sub[cx]; Z#sub[2];。

根据 Strassen 定理\[346\]，Z#sub[1]; ≽#sub[cx]; Z#sub[2]; 当且仅当存在随机变量$Z'_1$和$Z'_2$，满足相应关系且$bb(E) \[ Z'_1 \| Z'_2 \] = Z'_2$几乎必然成立。特别地，凸序 Z#sub[1]; ≽#sub[cx]; Z#sub[2]; 蕴含 Var(Z#sub[1];) ≥ Var(Z#sub[2];) 以及$bb(E) \[ Z_1 \] = bb(E) \[ Z_2 \]$。后者由 Strassen 定理和塔性质推出，前者则由后者及凸序通过显式选择 Ψ(x) = x#super[2]; 推出。因此，随机变量 Z#sub[1]; 比 Z#sub[2]; 更具波动性，且二者均值相同。下述定理表明，在自动校准下，这种额外波动性就预测占优而言是有利性质。定理 7.15（Krüger–Ziegel \[227, 定理 3.1\]，无证明）。假设$hat(mu)_1$和$hat(mu)_2$是随机变量 Y 的自动校准预测。预测器$hat(mu)_1$预测占优于$hat(mu)_2$当且仅当$hat(mu)_1 succ.curly.eq_(upright("cx")) hat(mu)_2$。

回顾$hat(mu)_1$对$hat(mu)_2$的预测占优定义如下，见定义 4.20，

#dmath($ bb(E) [D_psi \( Y \, hat(mu)_1 \)] lt.eq bb(E) [D_psi \( Y \, hat(mu)_2 \)] \, $)

对所有 Bregman 散度 D#sub[ψ];。Strassen 定理告诉我们，$hat(mu)_1$比$hat(mu)_2$更具波动性（二者均为$bb(E) \[ Y \]$的自动校准且无偏预测），而这种额外波动性意味着前一个自动校准预测器能够更好地跟随 Y。这提供了$hat(mu)_1$相对于$hat(mu)_2$的更优预测占优。这一关系通过下述例子最容易理解。考虑如上所述的 (Y, X)。假设特征$tilde(bold(X))$是通过删去 X 的某些分量而得到的特征 X 的子变量。自然，我们有$sigma \( tilde(bold(X)) \) subset sigma \( bold(X) \)$，并且两组信息均提供自动校准预测

#dmath($ mu \( bold(X) \) = bb(E) [Y \| bold(X)] #h(2em) upright(" 且 ") #h(2em) mu \( tilde(bold(X)) \) = bb(E) [Y \|tilde(bold(X))] . $)

塔性质与 Jensen 不等式表明，对任意凸函数 Ψ（只要相应期望存在）

#dmath($ bb(E) [Psi \( mu \( bold(X) \) \)] & = & bb(E) [Psi (bb(E) [Y \| bold(X)])] = bb(E) [bb(E) \[Psi (bb(E) [Y \| bold(X)]) lr(|tilde(bold(X))])]\
 & gt.eq & bb(E) [Psi (bb(E) \[bb(E) [Y \| bold(X)] lr(|tilde(bold(X))]))] = bb(E) [Psi (bb(E) \[Y lr(|tilde(bold(X))]))] = bb(E) [Psi (mu \( tilde(bold(X)) \))] . $)

因此，我们有$mu \( bold(X) \) succ.curly.eq_(upright("cx")) mu \( tilde(bold(X)) \)$，这意味着 μ(X) 对$mu \( tilde(bold(X)) \)$的预测占优。鉴于$sigma \( tilde(bold(X)) \) subset sigma \( bold(X) \)$，这完全合理。基本上，这描述了利用可积随机变量 Y 和底层概率空间$\( Omega \, cal(A) \, bb(P) \)$上的滤子$bb(F)$构造$bb(F)$-鞅的过程。该鞅序列在由滤子$bb(F)$描述的递增信息集下提供预测占优。

我们现在将注意力转向预测器的平衡性质和无偏性，这部分内容沿用 Denuit 等\[97\]。假设我们有一个关于 Y 的任意预测器$hat(mu) \( bold(x) \)$，例如，它可以是来自早停 SGD 算法的任意 FN 网络预测器$mu_(hat(bold(theta.alt))) \( bold(x) \)$。我们定义其平衡校正版本为

#eqn("7.34", $ hat(mu)_(upright("BC")) \( bold(x) \) = bb(E) \[Y lr(|hat(mu) \( bold(x) \)]) . $)

命题 7.16（Wüthrich \[391, 命题 4.6\]，无证明）。平衡校正预测器$hat(mu)_(upright("BC")) \( bold(X) \)$是 Y 的自动校准预测。

注 7.17（期望偏差泛化损失）。我们回到定理 4.7 中给出的期望偏差 GL 的分解，但现在加入特征 X = x。则在单位偏差$frak(d)$下，预测器$hat(mu) \( bold(X) \)$的期望偏差 GL 可写为

#dmath($ bb(E)_theta [frak(d) (Y \, hat(mu) \( bold(X) \))] & = & bb(E)_theta [frak(d) (Y \, mu)]\
 &  & + med 2 #scale(x: 180%, y: 180%)[\(] mu h \( mu \) - kappa \( h \( mu \) \) - bb(E)_theta [Y h (hat(mu) \( bold(X) \))] + bb(E)_theta [kappa (h (hat(mu) \( bold(X) \)))] #scale(x: 180%, y: 180%)[\)] \, $)

其中$mu = bb(E)_theta \[ Y \]$是 Y 的无条件均值（也关于 X 的特征分布取平均）。注意该公式与 (4.13) 不同，因为若纳入特征 X，Y 与$h \( hat(mu) \( bold(X) \) \)$不再独立。项$bb(E)_theta \[ frak(d) (Y \, mu) \]$称为熵，它由随机变量 Y 的随机性质所驱动。这是在没有特征信息时不可约的风险。

在统计建模中，人们会考虑期望偏差 GL 的不同分解，参见 Fissler 等\[129\]。即，引入特征 X 后，就能在预测支配意义下相对于无条件均值 μ 降低期望偏差 GL。这使我们能够对预测$mu \( bold(X) \) = bb(E)_theta \[ Y \| bold(X) \]$作如下解耦

#dmath($ bb(E)_theta [frak(d) (Y \, hat(mu) \( bold(X) \))] med = med bb(E)_theta [frak(d) (Y \, mu)] & - & #scale(x: 180%, y: 180%)[\(] bb(E)_theta [frak(d) (Y \, mu)] - bb(E)_theta [frak(d) (Y \, mu \( bold(X) \))] #scale(x: 180%, y: 180%)[\)]\
 & + & #scale(x: 180%, y: 180%)[\(] bb(E)_theta [frak(d) (Y \, hat(mu) \( bold(X) \))] - bb(E)_theta [frak(d) (Y \, mu \( bold(X) \))] #scale(x: 180%, y: 180%)[\)] . $)

这将预测器$hat(mu) \( bold(X) \)$的期望偏差 GL 表示为熵（第一项）、条件分辨率（第二项）和条件校准（第三项）。条件分辨率描述在已知特征 X 时预测支配意义下的信息增益，条件校准描述我们对 μ(X) 的估计有多好。条件分辨率为正，因为 μ(X) ≽#sub[cx]; μ 且单位偏差$frak(d) \( Y \, dot.op \)$是凸函数，见引理 2.22。条件校准也为正，这可以通过考虑以 X 为条件的偏差 GL 看出。

我们可以用自动校准性质重新表述该期望偏差 GL

#dmath($ bb(E)_theta [frak(d) (Y \, hat(mu) \( bold(X) \))] med = med bb(E)_theta [frak(d) (Y \, mu)] & - & #scale(x: 180%, y: 180%)[\(] bb(E)_theta [frak(d) (Y \, mu)] - bb(E)_theta [frak(d) (Y \, hat(mu)_(upright("BC")) \( bold(X) \))] #scale(x: 180%, y: 180%)[\)]\
 & + & #scale(x: 180%, y: 180%)[\(] bb(E)_theta [frak(d) (Y \, hat(mu) \( bold(X) \))] - bb(E)_theta [frak(d) (Y \, hat(mu)_(upright("BC")) \( bold(X) \))] #scale(x: 180%, y: 180%)[\)] . $)

第一项是熵，第二项称为自动分辨率，第三项描述自动校准。若我们有自动校准的预测$hat(mu) \( bold(X) \)$，则最后一项消失，因为它等于其平衡校正版本$hat(mu)_(upright("BC")) \( bold(X) \)$。同样，后两项均为正；对于自动校准，可通过考虑以$hat(mu) \( bold(X) \)$为条件的偏差 GL 看出。

为修正平衡性质，我们直接关注 (7.34)，并估计该条件期望。也就是说，平衡校正可以通过一个额外的回归步骤实现，该步骤直接估计 (7.34) 中的平衡校正版本$hat(mu)_(upright("BC")) \( bold(x) \)$。这个额外回归步骤与 (7.33) 不同，因为它不使用最后一个 FN 层 (7.32) 中的学习表示$hat(bold(z))^(\( d : 1 \)) \( bold(x) \)$，而是使用输出层中的学习表示。即，考虑学习到的特征

#dmath($ tilde(bold(z))_1^star.op = \( 1 \, mu_(hat(bold(theta.alt))) \( bold(x)_1 \) \)^top \, dots.h \, tilde(bold(z))_n^star.op = \( 1 \, mu_(hat(bold(theta.alt))) \( bold(x)_n \) \)^top in { 1 } times bb(R) \, $)

并使用设计矩阵对响应 Y 执行额外的线性回归步骤

#dmath($ tilde(frak(X)) = \( tilde(bold(z))_1^star.op \, dots.h \, tilde(bold(z))_n^star.op \)^top in bb(R)^(n times 2) . $)

这个额外线性回归步骤给出估计

#eqn("7.35", $ hat(bold(beta)) = (tilde(frak(X))^top V tilde(frak(X)))^(- 1) tilde(frak(X))^top V bold(Y) in bb(R)^2 \, $)

其中对角权重矩阵 V = diag(v#sub[i];)#sub[1≤i≤n];。随后通过如下方式估计平衡校正均值$hat(mu)_(upright("BC")) \( bold(x)_i \)$来恢复平衡性质

#eqn("7.36", $ hat(hat(mu))_(upright("BC")) \( bold(x)_i \) = hat(beta)_0 + hat(beta)_1 mu_(hat(bold(theta.alt))) \( bold(x)_i \) \, $)

对于 1 ≤ i ≤ n。注意，这对任何回归模型都可以做到，因为在这一步中我们并不依赖网络架构。

注记 7.18。

#bullist((
[
平衡校正 (7.36) 在对偶（均值）参数空间$cal(M)$为（单侧）有界时，可能导致值域上的某些冲突。此外，它没有考虑响应 Y 的偏差损失，而是通过使用加权平方损失函数来求得（高斯 MLE）$hat(bold(beta)) in bb(R)^2$，从而基于高斯模型。另一种选择是考虑属于所选 EDF 的典范连接 h。这样，我们就可以通过设定学习得到的表示，在典范尺度上研究回归问题
#eqn("7.37", $ tilde(bold(z))_1^theta = \( 1 \, h \( mu_(hat(bold(theta.alt))) \( bold(x)_1 \) \) \)^top \, dots.h \, tilde(bold(z))_n^theta = \( 1 \, h \( mu_(hat(bold(theta.alt))) \( bold(x)_n \) \) \)^top in { 1 } times Theta . $)
后者促使我们考虑所选 EDF 下的 GLM
#eqn("7.38", $ bold(x)_i med mapsto med h (hat(mu)_(upright("BC")) \( bold(x)_i \)) = chevron.l bold(beta) \, hat(bold(z))_i^theta chevron.r = beta_0 + beta_1 h \( mu_(hat(bold(theta.alt))) \( bold(x)_i \) \) \, $)
对于回归参数$bold(beta) in bb(R)^2$。典范连接的选择和截距项的纳入将在用 MLE 估计 β 时提供平衡性质，见推论 5.7。如果均值估计$mu_(hat(bold(theta.alt))) \( bold(x)_i \)$涉及典范连接 h，则 (7.38) 可写为
#dmath($ bold(x)_i med mapsto med h (hat(mu)_(upright("BC")) \( bold(x)_i \)) = chevron.l bold(beta) \, hat(bold(z))_i^theta chevron.r = beta_0 + beta_1 ⟨hat(bold(beta)) \, hat(bold(z))^(\( d : 1 \)) \( bold(x)_i \)⟩ \, $)
后一个标量积是从 FN 网络接收到的输出激活。由此我们看到，如果我们使用典范连接 h，则在典范尺度上估计得到的平衡校正校准与 (7.33) 相比，将给出一个非最优的（样本内）估计步骤。
],
[
Denuit 等\[97\] 提出一种使用合适核函数将全局平衡分解为局部版本的方案，这将在下一个例 7.19 中进一步讨论。
]
,))

例 7.19（网络中的自动校准）。我们将这一额外的自动校准步骤 (7.34) 应用于具有嵌入层但不满足平衡性质的 FN 网络，即其平均频率为 7.24% \< 7.36%，见表 7.4 和表 7.5。我们首先通过研究下式的经验版本来分析该网络预测器$v mu_(hat(bold(theta.alt))) \( bold(x) \)$的自动校准性质 (7.34)

#eqn("7.39", $ z med mapsto med v hat(mu)_(upright("BC")) \( bold(x) \) = bb(E) \[v Y lr(|v mu_(hat(bold(theta.alt))) \( bold(x) \) = z]) . $)

该经验版本由 R 库 locfit \[254\] 获得，该库允许我们考虑次数为 deg=2 的局部多项式回归拟合，并且我们使用 alpha=0.05 的最近邻比例，代码见代码清单 7.8。我们使用 (7.39) 中按风险暴露 v 缩放的版本，因为平衡性质应在该尺度上成立，见推论 5.7。索赔次数由 N = vY 给出，风险暴露 v 作为偏移项纳入 FN 网络回归函数，见代码清单 7.4 的第 20 行。

#envblock([代码清单 7.8 使用 R 库 locfit \[254\] 的经验自动校准], [
#align(center)[#image("../figures/fig_ch07_x08.png", width: 100%)]
], listing: true)

图7.12（lhs）展示了使用代码清单7.8的R代码对(7.39)进行的经验自动校准。如果自动校准精确成立，那么黑点应位于红色对角线上。我们观察到非常好的吻合，这表明自动校准性质对我们的网络预测器$\( v \, bold(x) \) mapsto v mu_(hat(bold(theta.alt))) \( bold(x) \)$而言相当准确地成立。对于非常小的期望$bb(E)_(theta \( bold(x) \)) \[ N \]$，我们略微低估；对于较大的期望，我们略微高估。蓝线展示了预测器$v_i mu_(hat(bold(theta.alt))) \( bold(x)_i \)$（1 ≤ i ≤ n）的经验密度，突出了重尾性，并表明右尾中的低估不会对平衡性质产生实质性贡献，因为对应的保单非常少。

#fig("7.12", [（lhs）经验自动校准(7.39)，蓝线展示了预测器$v_i mu_(hat(bold(theta.alt))) \( bold(x)_i \)$（1 ≤ i ≤ n）的经验密度；（rhs）使用加权高斯校正(7.35)的平衡校正版本], [#image("../figures/fig_ch07_7_12.png", width: 100%)])

我们探讨了高斯平衡校正(7.35)，考虑具有加权平方损失函数的线性回归模型。由此得到估计，因此$mu_(hat(bold(theta.alt))) \( bold(x) \)$仅受到非常轻微的扭曲，见(7.36)。这种平衡校正版本$hat(hat(mu))_(upright("BC")) \( bold(x) \)$的结果在表7.6的“embed FN Gauss balance-corrected”一行中给出。我们观察到，该方法颇具竞争力，得到了（样本外）略优的模型。图7.12（rhs）展示了所得的（经验）自动校准图，该图仍未完全符合命题7.16；这一经验图可能因风险暴露、因其为用locfit拟合的经验图，以及因线性高斯校正估计可能并不完全合适而受到扭曲。

#tab("7.6", [运行时间、参数数量、样本内和样本外偏差损失（单位为10#super[−2];）以及泊松零模型、表5.5的模型Poisson GLM3、FN网络模型（嵌入层维度为b = 2）及其偏差正则化和平衡校正对应版本的样本内平均频率；局部校正使用GAM，其三次样条部分具有2.6个自由度], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN（q#sub[1];, q#sub[2];, q#sub[3];）=（20, 15, 10）]],
  table.cell(align: left + horizon)[120 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.694],
  table.cell(align: left + horizon)[23.820],
  table.cell(align: left + horizon)[7.24%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 偏差正则化]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 高斯平衡校正]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[792 + 2],
  table.cell(align: left + horizon)[23.692],
  table.cell(align: left + horizon)[23.819],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 局部平衡校正]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[792 + 3.6],
  table.cell(align: left + horizon)[23.692],
  table.cell(align: left + horizon)[23.818],
  table.cell(align: left + horizon)[7.36%]
)
]])

Denuit 等人\[97\] 提出了一种局部平衡校正，其思路与使用 locfit 进行的局部多项式回归拟合非常一致。然而，在使用 locfit 时，我们没有关注平衡性质。因此，我们在此采用略有不同的做法。在公式 (7.37) 中，我们给出了典范尺度上的网络预测值。这为我们提供了数据$\( Y_i \, v_i \, hat(bold(z))_i^theta \)_(1 lt.eq i lt.eq n)$。为了进行局部平衡校正，我们对该数据拟合一个广义可加模型（GAM），使用典范连接、泊松偏差损失函数、观测值 Y#sub[i];、风险暴露 v#sub[i]; 以及特征信息$hat(bold(z))_i^theta$；关于 GAM，我们参考 Hastie–Tibshirani \[181, 182\]、Wood \[384\] 以及 Wüthrich–Buser \[392\] 的第 3 章，特别是，我们按照后一文献的例 3.4 进行操作。

典范尺度上的 GAM 回归拟合见图 7.13（左图）。我们基本上得到一条直线，这表明 FN 网络预测值$mu_(hat(bold(theta.alt)))$已经很好地满足自动校准性质。事实上，它并不完全是一条直线，但 GCV 提供了一个在自然三次样条部分具有 2.6 个有效自由度的最优模型。这种局部（GAM）平衡校正带来了另一次小幅的模型改进（样本外），见表 7.6 的最后一行。

#fig("7.13", [（左图）典范尺度上具有 2.6 个有效自由度的 GAM 拟合（红色表示估计的置信界）；（右图）使用局部 GAM 校正的平衡校正版本], [#image("../figures/fig_ch07_7_13.png", width: 100%)])

#envblock([结论], [
平衡性质调整和偏差正则化对于确保预测模型处于正确的（价格）水平至关重要。我们介绍了三种复杂的平衡性质调整方法：在典范连接选择下的附加 GLM 步骤 (7.33)、无模型的全局高斯校正 (7.35)–(7.36)，以及在典范连接选择下使用 GAM 的局部平衡校正。在我们的示例中，三种不同方法的结果相当相似。在下文中，我们使用附加 GLM 步骤解法 (7.33)，原因是采用这种方法时，我们可以依赖一个直接预测索赔的单一回归模型。另外两种方法需要两个步骤才能得到预测值，这需要存储两个模型。$square.filled.medium$
])

=== 7.4.3　使用网络特征提升回归模型

由表 7.5 我们得出结论：FN 网络在数据中发现了模型 Poisson GLM3 中不存在的系统性结构，因此 GLM 的特征工程可以得到改进。遗憾的是，FN 网络既不直接建立在 GLM 之上，也没有突出 GLM 的弱点。本节讨论 Wüthrich–Merz \[394\] 与 Schelldorfer–Wüthrich \[329\] 提出的将两种回归方法结合的建议。我们将用 FN 网络特征提升 GLM。通常，提升应用于回归树框架内。它可追溯至 Valiant \[362\]、Kearns–Valiant \[209, 210\]、Schapire \[328\]、Freund \[139\] 以及 Freund–Schapire \[140\] 的工作。提升背后的思想是用第二个回归模型分析给定回归模型的残差，以检验该第二个回归模型是否仍能在残差中发现第一个模型尚未发现的系统性效应。

我们从第 5 章研究的 GLM 出发，并用 FN 网络提升该 GLM。假设两个回归模型作用于同一特征空间$cal(X) subset { 1 } times bb(R)^(q_0)$。该 GLM 为连接函数 g 和 GLM 参数$bold(beta)^(upright("GLM")) in bb(R)^(q_0 + 1)$提供回归函数

#dmath($ bold(x) med mapsto med mu^(upright("GLM")) \( bold(x) \) = g^(- 1) ⟨bold(beta)^(upright("GLM")) \, bold(x)⟩ . $)

回忆，该 GLM 可解释为深度为 0 的 FN 网络，见注 7.2。接下来，我们选择深度 d ≥ 1 且与 GLM 具有相同连接函数 g 的 FN 网络

#dmath($ bold(x) med mapsto med mu^(upright("FN")) \( bold(x) \) = g^(- 1) ⟨bold(beta)^(upright("FN")) \, bold(z)^(\( d : 1 \)) \( bold(x) \)⟩ \, $)

具有网络参数。特别地，我们有 FN 输出参数$bold(beta)^(upright("FN")) in bb(R)^(q_d + 1)$，参见图 7.2。

#overview[我们通过组合这两个回归模型的回归函数来融合它们]

#eqn("7.40", $ bold(x) med mapsto med mu \( bold(x) \) = g^(- 1) {⟨bold(beta)^(upright("GLM")) \, bold(x)⟩ + ⟨bold(beta)^(upright("FN")) \, bold(z)^(\( d : 1 \)) \( bold(x) \)⟩} \, $)

#overview[带参数。]

图 7.14 给出了一个示例。它展示了使用嵌入层处理分类变量的 FN 网络，另见图 7.9（rhs），并且我们添加了一个 GLM（绿色），直接将输入 x 与响应变量连接起来。在机器学习中，这种绿色连接称为跳跃连接，因为它跳过了 FN 层。

#fig("7.14", [使用 GLM（位于跳跃连接中）和 FN 网络的组合回归函数 (7.40) 示意图], [#image("../figures/fig_ch07_7_14.png", width: 76%)])

注 7.20。

#bullist((
[
跳跃连接是网络建模中的一种常用工具，可应用于任意 FN 层，即例如可以添加跳跃连接以跳过第一个 FN 层。跳跃连接有两个好处。首先，它们允许更大的建模灵活性；在 (7.40) 中，我们直接将线性函数（来自 GLM）与非线性函数（来自 FN 网络）结合。这类似于泰勒展开中组合不同阶项的做法。其次，跳跃连接也有益于梯度下降拟合，因为输入与输出有更直接的联系，并且网络仅围绕跳跃连接中的函数构建函数形式。
],
[
(7.40) 有许多变体。一个直接的做法是选择权重 α ∈ (0, 1)，并考虑回归函数
#eqn("7.41", $ bold(x) med mapsto med mu \( bold(x) \) = g^(- 1) {alpha ⟨bold(beta)^(upright("GLM")) \, bold(x)⟩ + \( 1 - alpha \) ⟨bold(beta)^(upright("FN")) \, bold(z)^(\( d : 1 \)) \( bold(x) \)⟩} . $)
权重 α 可解释为赋予 GLM 的信度。
],
[
回归函数 (7.40) 考虑了两个截距$beta_0^(upright("GLM"))$和$beta_0^(upright("FN"))$。若不考虑信度版本 (7.41)，则这两个截距中有一个是冗余的。
],
[
该方法还使我们能够学习不同保险组合之间的系统性效应。若我们有三个位于同一特征空间上的保险组合，并且 χ ∈{1, 2, 3} 表示我们所考虑的是哪个保险组合，则可将回归函数 (7.40) 修改为
#dmath($ \( bold(x) \, chi \) mapsto mu \( bold(x) \, chi \) = g^(- 1) {sum_(j = 1)^3 chevron.l bold(beta)_j^(upright("GLM")) \, bold(x) chevron.r upright(bold(1))_({ chi = j }) + ⟨bold(beta)^(upright("FN")) \, bold(z)^(\( d : 1 \)) \( bold(x) \, chi \)⟩} . $)
该指示变量选择属于相应保险组合 χ ∈{1, 2, 3} 且具有（个体）GLM 参数$bold(beta)_chi^(upright("GLM"))$的 GLM。FN 网络项使它们相互关联，即不同保险组合的 GLM 通过 FN 网络模块相互作用（联合学习）。这就是 Gabrielli 等\[149\] 用于通过学习不同索赔准备金三角来改进链梯准备金方法的方法。
]
,))

回归函数 (7.40) 给出了组合回归模型的结构形式，但 Wüthrich–Merz \[394\] 还提出了第二个重要要素。即，用于模型拟合的梯度下降算法 (7.15) 可以从对应于 GLM 的 MLE 的初始网络参数$Phi^(\( 0 \)) in bb(R)^(q_0 + 1 + r)$开始。以$hat(bold(beta))^(upright("GLM"))$表示仅 GLM 部分的 MLE。

#overview[为拟合组合回归模型 (7.40)，选择梯度下降算法的初始值]

#eqn("7.42", $ Phi^(\( 0 \)) = (hat(bold(beta))^(upright("GLM")) \, bold(w)_1^(\( 1 \)) \, dots.h \, bold(w)_(q_d)^(\( d \)) \, bold(beta)^(upright("FN")) equiv bold(0))^top in bb(R)^(q_0 + 1 + r) \, $)

#overview[也就是说，初始时没有信号经过 FN 网络部分，因为我们令 β#super[FN]; ≡ 0。]

注 7.21。

#bullist((
[
使用初始化 (7.42)，梯度下降算法恰好从最优 GLM 开始。随后，该算法尝试利用额外的 FN 网络特征，相对于给定损失函数改进此 GLM。若在梯度下降训练期间损失大幅降低，则说明 GLM 遗漏了系统性结构且可以改进；否则，GLM 已经（足够）好。
],
[
我们可以声明 MLE $hat(bold(beta))^(upright("GLM"))$不可训练。在这种情况下，原始 GLM 始终保留在组合回归模型中，并充当偏移项。若声明 MLE $hat(bold(beta))^(upright("GLM"))$不可训练，则可以选择可训练的信度权重 α ∈ (0, 1)，见 (7.41)，该权重在必要时会逐渐降低 GLM 的影响。
]
,))

一般组合回归模型 (7.40) 的实现可能有些繁琐，见 Gabrielli 等\[149\] 中的清单 4；但通过将 (7.40) 中的 GLM 部分声明为不可训练，即，在 GLM 中用$hat(bold(beta))^(upright("GLM"))$估计 β#super[GLM];，然后冻结该参数，可以大幅简化。鉴于 (7.40)，这仅意味着我们向 FN 网络添加一个偏移项$o_i = chevron.l hat(bold(beta))^(upright("GLM")) \, bold(x)_i chevron.r$，该偏移项被视为不同数据点之间的先验差异，参见第 5.2.3 节。

例7.22（GLM与FN网络相结合）。我们重新审视第5.3.4节的法国MTPL索赔频率GLM，并用FN网络特征提升模型Poisson GLM3。对于FN架构，我们采用图7.14所示结构，即深度为d = 3、具有(q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10)个神经元的FN网络，并对分类特征分量使用维度为b = 2的嵌入层。此外，我们将GLM部分声明为不可训练，从而可以将GLM用作FN网络中的偏移项。此外，我们应用偏置正则化(7.33)以获得平衡性质。

结果见表7.7。首先观察到，使用模型Poisson GLM3作为偏移项可减少梯度下降拟合的运行时间，因为我们从已处于合理模型的算法开始。其次，如预期那样，FN特征降低了模型Poisson GLM3的损失，这表明存在GLM未捕捉到的系统性效应。最终的组合正则化模型与相应FN网络具有大致相同的样本外损失，表明该方法在运行时间方面可能有益，并且预测能力与纯FN网络相似。$square.filled.medium$

#tab("7.7", [运行时间、参数数量、样本内与样本外偏差损失（单位为10#super[−2];）以及Poisson零模型、表5.5的模型Poisson GLM3、FN网络模型（嵌入层维度为b = 2）和组合回归模型GLM3+FN的样本内平均频率，见(7.40)], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[120 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.694],
  table.cell(align: left + horizon)[23.820],
  table.cell(align: left + horizon)[7.24%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 偏差正则化]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[组合 GLM+FN（20，15，10）]],
  table.cell(align: left + horizon)[+53 s],
  table.cell(align: left + horizon)[50 + 792],
  table.cell(align: left + horizon)[23.772],
  table.cell(align: left + horizon)[23.834],
  table.cell(align: left + horizon)[7.24%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[组合 GLM+FN 偏差正则化]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[50 + 792],
  table.cell(align: left + horizon)[23.765],
  table.cell(align: left + horizon)[23.830],
  table.cell(align: left + horizon)[7.36%]
)
]])

例 7.23（改进 Poisson GLM3 模型）。在本例中，我们希望利用 FN 网络特征对 Poisson GLM3 模型进行提升，以探究其不足之处。我们以系统化的方式开展这项工作：在 FN 网络中每次只考虑两个（连续）特征分量。也就是说，我们考虑采用初始化 (7.42) 的组合方法 (7.40)，但作为网络部分的特征信息，我们每次只考虑两个分量。例如，我们以特征$\( 1 \, mono(A r e a) \, mono(V e h P o w e r) \) in { 1 } times bb(R)^2$作为网络部分的起点，并在该步骤中忽略其余特征信息。这样，我们可以检验 Area 和 VehPower 的边际建模在 Poisson GLM3 模型中是否合适，以及这两个分量之间是否遗漏了成对交互作用。我们从 Poisson GLM3 模型出发训练该 FN 网络（并保持该 GLM 部分冻结）。梯度下降训练期间样本外损失的下降如图 7.15（左上）所示。我们观察到，在 100 个训练轮次中，损失保持相当稳定。这表明，在 Poisson GLM3 模型中，对 (Area, VehPower) 这一对变量的考虑是适当的。

#fig("7.15", [探索所有成对交互作用：连续特征分量 Area、VehPower、VehAge、DrivAge、BonusMalus、Density 的所有变量对在 100 个梯度下降轮次中的样本外损失（所有图中的 y 轴尺度相同）], [#image("../figures/fig_ch07_7_15.png", width: 76%)])

图 7.15 给出了连续特征分量 Area、VehPower、VehAge、DrivAge、BonusMalus、Density 的所有成对图，所有图中的 y 轴尺度相同。我们观察到，只有包含变量 BonusMalus 的图显示出更大的损失下降（在彩色版本中为蓝色）。这表明，主要是该特征分量在 Poisson GLM3 模型中未得到最优建模，因为用 FN 网络进行提升能够在这里发现系统性结构，从而改善 Poisson GLM3 模型的损失。在 Poisson GLM3 模型中，变量 BonusMalus 已采用对数线性建模，并包含其与 DrivAge 及 (DrivAge)#super[2]; 的交互项，见 (5.35)。表 7.8 展示了将针对变量对 (DrivAge, BonusMalus) 的 FN 网络特征 (7.40) 加入 Poisson GLM3 模型后的结果。事实上，我们看到所得的 GLM-FN 组合网络模型具有与完整 FN 网络方法相同的 GL。因此，我们得出结论：Poisson GLM3 模型表现相当好，只需改进对变量对 (DrivAge, BonusMalus) 的建模。$square.filled.medium$

#tab("7.8", [运行时间、参数数量、样本内和样本外偏差损失（单位为 10#super[−2];）以及样本内平均频率，包括泊松零模型、表 5.5 中的模型 Poisson GLM3、针对 (DrivAge, BonusMalus) 添加 FN 特征的模型 Poisson GLM3、FN 网络模型（嵌入层维度为 b = 2）以及组合回归模型 GLM3+FN，见 (7.40)], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[GLM3 +FN（DrivAge，BonusMalus）]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[50 + 792],
  table.cell(align: left + horizon)[23.804],
  table.cell(align: left + horizon)[23.805],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 偏置正则化]],
  table.cell(align: left + horizon)[124 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[组合 GLM+FN 偏置正则化]],
  table.cell(align: left + horizon)[72 s],
  table.cell(align: left + horizon)[50 + 792],
  table.cell(align: left + horizon)[23.765],
  table.cell(align: left + horizon)[23.830],
  table.cell(align: left + horizon)[7.36%]
)
]])

=== 7.4.4　网络集成学习

集成学习是一种流行表述，表示对不同预测器取平均。属于集成学习一族的方法有很多，例如 Breiman \[51\] 提出的自助聚集（称为 bagging）、随机森林以及提升法。随机森林和提升法主要基于分类与回归树（CART），是用于表格数据的最强大机器学习方法之一。这些方法将一族预测器组合成更强大的预测器。本节受 Breiman \[51\] 的 bagging 方法启发，实施网络聚合（称为 nagging）。

==== 网络的随机梯度下降拟合

我们已描述，网络校准涉及若干随机因素。这与早停相结合，导致用于预测和定价的相当好的网络不唯一。我们已基于图 7.5 讨论这一点，即对于给定网络架构，存在连续多个表现相当的模型（相对于所选目标函数），它们位于图 7.5 的绿色区域。一次 SGD 校准从该绿色区域中选取一个特定模型，我们也可参见注 7.9。当然，这在保险定价中非常不令人满意，因为这意味着保险单价格的选择具有很大程度的主观性（且无法向客户解释）。自然地，我们希望组合图 7.5 绿色区域中的模型，例如对该绿色区域中的模型进行某种积分。直观上，这应产生非常强大的预测模型，因为它分散了各个模型的弱点。这正是本节讨论的内容。在这样做之前，我们首先想理解给定网络架构的不同单次校准。

我们考虑例 7.12 的 MTPL 数据。我们使用泊松 FN 网络对该数据建模，对类别特征使用嵌入层，并使用偏置正则化（7.33）以保证平衡性质成立。对于 FN 网络架构，我们选择深度 d = 3，含 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个 FN 神经元；该设置给出表 7.5 最后一行的结果。现在我们重复该过程 M = 1′600 次，使用完全相同的 FN 网络架构、相同的早停策略、相同的 SGD 方法和相同的批次大小。我们只改变 SGD 算法起点$bold(theta.alt)^(\( 0 \)) in bb(R)^r$的种子、将学习数据$cal(L)$划分为训练数据$cal(U)$与验证数据$cal(V)$的划分方式（见图 7.7），以及将训练数据划分为（小）批次的方式。

所得的1′600个样本内和样本外偏差损失见图7.16。我们观察到这些数值有相当大的变化。样本内损失介于23.616和23.815之间（均值23.728），相应的样本外损失介于23.766和23.899之间（均值23.819），单位为10#super[−2];；注意所有网络校准均进行了偏置正则化。样本内损失是n = 610′206个（个体）单位偏差损失的平均值，样本外损失是T = 67′801个单位偏差损失的平均值，另见定义4.24。因此，我们预计个体保险保单上的变异甚至会大得多。我们将在本节更详细地分析这一点。

#fig("7.16", [针对1′600次网络校准的箱线图，这些校准仅在SGD算法的种子和学习数据划分上不同：（左）$cal(L)$上的样本内损失和（右）$cal(T)$上的样本外损失，水平线表示表7.5中所选的校准；单位为10#super[−2];], [#image("../figures/fig_ch07_7_16.png", width: 100%)])

在此之前，我们希望了解在使用不同种子的M = 1′600次SGD算法运行中，样本内损失与样本外损失之间是否存在某种依赖关系。在图7.17中，我们给出了样本外损失对样本内损失的散点图。该图辅以三次样条回归（橙色）。从该图我们得出结论：样本内损失非常小的模型倾向于过拟合，而样本内损失较大的模型倾向于欠拟合（始终使用相同的提前停止规则）。鉴于这些结果，我们得出结论：所选的提前停止规则是合理的，因为平均而言，它倾向于提供在$cal(T)$上样本外损失最小的模型。回顾一下，在SGD拟合期间我们不使用$cal(T)$，而仅使用学习数据$cal(L)$，该数据被划分为训练数据$cal(U)$和验证数据$cal(V)$以实施提前停止，见图7.7。

#fig("7.17", [不同种子下样本外损失对样本内损失的散点图，橙色线给出拟合的三次样条，青色线表示经验均值；单位为10#super[−2];], [#image("../figures/fig_ch07_7_17.png", width: 76%)])

接下来，我们研究测试数据（样本外）上的估计价格

#dmath($ cal(T) = {\( Y_t^dagger = N_t^dagger \/ v_t^dagger \, bold(x)_t^dagger \, v_t^dagger \) : med t = 1 \, dots.h \, T = 67' 801} . $)

对于SGD算法的每次运行，我们得到一个不同的（提前停止的）网络参数估计$hat(bold(theta.alt))^m in bb(R)^r$，1 ≤ m ≤ M = 1′600。使用这些参数估计，我们得到估计的网络回归函数，对于1 ≤ m ≤ M，

#dmath($ bold(x) med mapsto med hat(mu)^m \( bold(x) \) = mu_(hat(bold(theta.alt))^m) \( bold(x) \) \, $)

使用清单7.4中的FN网络及网络参数$hat(bold(theta.alt))^m$。因此，对于样本外保单1 ≤ t ≤ T，我们得到期望频率

#dmath($ bold(x)_t^dagger med mapsto med hat(mu)_t^m = hat(mu)^m (bold(x)_t^dagger) = mu_(hat(bold(theta.alt))^m) (bold(x)_t^dagger) . $)

由于我们随机选择SGD运行的种子，我们可以（并将）假设SGD算法不同运行1 ≤ m ≤ M的价格$\( hat(mu)_t^m \)_(t in cal(T))$之间相互独立。这使我们能够估计固定保险保单t在不同SGD运行中的平均价格以及这些价格的变异系数

#eqn("7.43", $ overline(mu)_t^(\( 1 : M \)) = 1 / M sum_(m = 1)^M hat(mu)_t^m #h(2em) upright("且") #h(2em) "Vco"_t = 1 / overline(mu)_t^(\( 1 : M \)) sqrt(frac(1, M - 1) sum_(m = 1)^M (hat(mu)_t^m - overline(mu)_t^(\( 1 : M \)))^2) . $)

这些（样本外）变异系数如图 7.18 所示。我们观察到某些保单存在相当大的变异。平均变异系数约为 10%（橙色水平线，左图）。最大变异系数约为 40%，因此，对于该保单，不同 SGD 运行 1 ≤ m ≤ M 的个体价格$hat(mu)_t^m$围绕$macron(mu)_t^(\( 1 : M \))$大幅波动。这也解释了为什么我们选择 M = 1′600 次 SGD 运行，即 (7.43) 中的平均将该保单上的变异系数降至；注意不同 SGD 运行之间相互独立。因此，通过取平均，单个 SGD 拟合的变异所产生的影响处于可接受水平。

#fig("7.18", [在单个保单层面 1 ≤ t ≤ T 上、跨越 1′600 次校准的样本外变异系数 Vco#sub[t]; 对平均估计频率$macron(mu)_t^(\( 1 : M \))$的散点图（左图），以及所得直方图（右图）], [#image("../figures/fig_ch07_7_18.png", width: 100%)])

#envblock([清单 7.9 变异系数最大的 10 份（样本外）保单], [
#align(center)[#image("../figures/fig_ch07_x09.png", width: 100%)]
], listing: true)

清单 7.9 列出了变异系数 Vco#sub[t]; 最大的 10 份（样本外）保单。这些保单的共同点是：它们属于最低的 BonusMalus 等级，驾驶员非常年轻，车辆相对老旧，并且车辆功率较大。从实践角度看，我们应当对这些保单持怀疑态度，因为所提供的信息可能不正确。新驾驶员（18 岁）通常以等级 100 进入奖惩制度，只有经过若干无事故年份后，这些驾驶员才能达到奖惩等级 50。因此，像清单 7.9 中的保单本不应存在，而我们的定价框架难以（正确）处理它们。在实践中，这需要进一步调查，因为显然这里存在数据问题。

==== Nagging 预测器

此前观察到的价格变异促使我们对不同模型（网络校准）取平均。这把我们引向 Breiman \[51\] 提出的 bagging。Bagging 基于对若干“独立”预测进行平均/聚合；这一过程分三步完成。第一步，将模型拟合到数据$cal(L)$。第二步，从该拟合模型生成独立自助样本$cal(L)^(* \( m \))$；这里的独立性必须在条件意义下理解，即给定数据$cal(L)$，不同的自助样本$cal(L)^(* \( m \))$关于 m 相互独立。第三步，对每个自助样本$cal(L)^(* \( m \))$估计一个模型$hat(mu)^m$，而 (7.43) 中的平均给出 bagging 预测器。Bagging 主要是一种方差缩减技术。注意，如果第一步的拟合模型存在偏差，那么自助样本$cal(L)^(* \( m \))$很可能也是有偏的，bagging 预测器同样如此。因此，bagging 无助于减小潜在偏差。所有这些结果都必须在给定数据$cal(L)$的条件下理解。如果该数据对于所研究问题是非典型的，那么自助样本也将是非典型的。

我们可以对拟合网络进行类似分析，但这里不需要自助法，因为SGD拟合中的各种随机性要素允许我们生成独立预测器$hat(mu)^m$，条件于数据$cal(L)$。对这些预测器取(7.43)的平均，便得到网络聚合（nagging）预测器$macron(mu)^(\( 1 : M \))$；关于这种聚合，我们还可参考Dietterich \[105\]和Richman–Wüthrich \[315\]。因此，我们用SGD算法的不同运行来替代自助法步骤。两种方案都提供独立预测器$hat(mu)^m$，条件于数据$cal(L)$。然而，bagging与nagging之间存在根本差异。Bagging生成新的（自助）样本$cal(L)^(* \( m \))$，因此bagging还涉及抽样新观测带来的随机性。Nagging始终作用于同一样本$cal(L)$，且仅多次重新拟合模型。因此，后者通常引入较小的变异。当然，bagging与nagging可以结合，此时可以估计完整的期望GL，我们将在下文第11.4节回到这一点。这里我们不抽样新观测，因为我们希望理解在给定（固定）数据上采用早停的SGD算法所隐含的变异。

在图7.18中我们看到，在MTPL示例中，需要进行超过1′600次网络校准的nagging，才能使单个保单层面的最大变异系数低于1%。本节我们希望理解在（整个）测试数据集上进行nagging所能达到的最小样本外损失，并分析其收敛速率。

#overview[为此，我们定义nagging预测器序列]

#eqn("7.44", $ macron(mu)^(\( 1 : M \)) \( bold(x) \) = 1 / M sum_(m = 1)^M hat(mu)^m \( bold(x) \) #h(2em) upright("对所有 ") M gt.eq 1 . $)

这使我们能够研究泊松模型中 M ≥ 1 时在$cal(T)$上的样本外损失

#dmath($ frak(D) \( cal(T) \, macron(mu)^(\( 1 : M \)) \) = 2 / T sum_(t = 1)^T v_t^dagger (macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \) - Y_t^dagger - Y_t^dagger upright("log") (frac(macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \), Y_t^dagger))) . $)

注7.24。由注7.17可知，估计模型的期望偏差GL下界为真实数据生成模型的期望偏差GL；二者之差即条件校准。在Tweedie的CP模型族内，Richman–Wüthrich \[315\]证明了：聚合确实单调降低估计模型的期望偏差GL（\[315\]的命题2），收敛性得以确立（\[315\]的命题3），并且利用渐近正态性给出了收敛速度（\[315\]的命题4）。对于高斯平方损失结果，我们参考Breiman \[51\]和Bühlmann–Yu \[60\]。

我们重新审视Richman–Wüthrich \[315\]的命题2，该命题也在Denuit–Trufin \[103\]的命题3.1中得到证明。我们在下一个命题中仅考虑单一情形，并省略特征信息 x（因为可以条件于 X = x）。

命题7.25. 选择响应 Y ∼ f(⋅;θ, v∕φ)，其属于 Tweedie 的 CP 模型，具有幂方差累积量函数 κ = κ#sub[p];，幂方差参数 p ∈ \[1, 2\]，见（2.17）。假设$hat(mu)$是均值参数$mu = kappa'_p \( theta \) > 0$的估计量，满足$epsilon.alt < hat(mu) lt.eq p \/ \( p - 1 \) mu$，几乎必然成立，对某个 𝜖 ∈ (0, p∕(p − 1)μ)。选择独立同分布副本$hat(mu)^m$（m ≥ 1），它们是$hat(mu)$的副本，且均与 Y 独立。对所有 M ≥ 1，我们有

#dmath($ bb(E)_theta [frak(d) (Y \, hat(mu)^1)] gt.eq bb(E)_theta [frak(d) (Y \, macron(mu)^(\( 1 : M \)))] gt.eq bb(E)_theta [frak(d) (Y \, macron(mu)^(\( 1 : M + 1 \)))] gt.eq bb(E)_theta [frak(d) \( Y \, mu \)] . $)

命题7.25的证明。右侧的下界立即由定理4.19得出。对于估计$hat(mu) > 0$，我们定义函数；同时参见（4.18），并对典范连接$h_p = \( kappa'_p \)^(- 1)$，我们设定

#dmath($ hat(mu) med mapsto med psi_p \( hat(mu) \) = mu h_p (hat(mu)) - kappa_p (h_p (hat(mu))) = cases(delim: "{", mu upright("log") \( hat(mu) \) - hat(mu) & upright("对所有 ") p = 1 \,, mu frac(hat(mu)^(1 - p), 1 - p) - frac(hat(mu)^(2 - p), 2 - p) & upright("对所有 ") p in \( 1 \, 2 \) \,, - mu \/ hat(mu) - upright("log") \( hat(mu) \) & upright("对所有 ") p = 2 .) $)

这是对数似然（以及偏差损失）中依赖于典范参数$hat(theta) = h_p \( hat(mu) \)$的部分，并将观测 Y 替换为 μ。计算关于$hat(mu)$的二阶导数，对 p ∈ \[1, 2\] 可得

#dmath($ frac(partial^2, partial hat(mu)^2) psi_p \( hat(mu) \) = - p mu hat(mu)^(- p - 1) - \( 1 - p \) hat(mu)^(- p) = hat(mu)^(- \( 1 + p \)) [- p mu - \( 1 - p \) hat(mu)] med lt.eq med 0 \, $)

最后一个不等式利用了方括号非正这一事实（在关于$hat(mu)$的假设下几乎必然成立）。因此，ψ#sub[p]; 在区间 (0, p∕(p − 1)μ) 上是凹的。我们现在关注 M ≥ 1 时的不等式。考虑 M + 1 的 nagging 预测器的分解

#dmath($ overline(mu)^(\( 1 : M + 1 \)) = frac(1, M + 1) sum_(j = 1)^(M + 1) overline(mu)^(\( - j \)) \, #h(2em) upright("其中") #h(2em) overline(mu)^(\( - j \)) = 1 / M sum_(m = 1)^M hat(mu)^m upright(bold(1))_({ m eq.not j }) . $)

预测器$macron(mu)^(\( - j \))$（j ≥ 1）是$macron(mu)^(\( 1 : M \))$的副本，尽管不是相互独立的副本。利用函数 ψ#sub[p];，右侧第二项具有与估计风险函数（4.14）相同的结构，

#dmath($ bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M \)) \)] & = bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M + 1 \)) \)] + 2 bb(E)_theta [Y h_p (overline(mu)^(\( 1 : M + 1 \))) - kappa_p (h_p (overline(mu)^(\( 1 : M + 1 \))))]\
 & quad - 2 bb(E)_theta [Y h_p (overline(mu)^(\( 1 : M \))) - kappa_p (h_p (overline(mu)^(\( 1 : M \))))]\
 & = bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M + 1 \)) \)] + 2 (bb(E) [psi_p (overline(mu)^(\( 1 : M + 1 \)))] - bb(E) [psi_p (overline(mu)^(\( 1 : M \)))])\
 & = bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M + 1 \)) \)] + 2 (bb(E) [psi_p (frac(1, M + 1) sum_(j = 1)^(M + 1) overline(mu)^(\( - j \)))] - bb(E) [psi_p (overline(mu)^(\( 1 : M \)))])\
 & gt.eq bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M + 1 \)) \)] + 2 (bb(E) [frac(1, M + 1) sum_(j = 1)^(M + 1) psi_p (overline(mu)^(\( - j \)))] - bb(E) [psi_p (overline(mu)^(\( 1 : M \)))])\
 & = bb(E)_theta [frak(d) \( Y \, overline(mu)^(\( 1 : M + 1 \)) \)] \, $)

倒数第二步对凹函数 ψ#sub[p]; 应用 Jensen 不等式，最后一步由$macron(mu)^(\( - j \))$（j ≥ 1）是$macron(mu)^(\( 1 : M \))$的副本这一事实得出。□

注7.26。

#bullist((
[
命题7.25表明聚合有效，即聚合独立同分布预测器会得到单调递减的期望偏差 GLs。事实上，如果$hat(mu) lt.eq 2 mu$几乎必然成立，则通过聚合可获得 Tweedie 的预测占优性，且限于幂方差参数 p ∈ \[1, 2\]，见定义4.22。
],
[
独立同分布假设可以放宽；事实上，只需上述证明中的每个$macron(mu)^(\( - j \))$与$macron(mu)^(\( 1 : M \))$具有相同分布即可。这并不要求预测器$hat(mu)^m$（m ≥ 1）之间独立，但可交换性已足够。
],
[
我们需要条件$epsilon.alt < hat(mu) lt.eq p \/ \( p - 1 \) mu$几乎必然成立，以确保 Tweedie CP 模型内的单调性。对于 Poisson 模型 p = 1，我们可以去掉上界，只需下界即可确保期望偏差 GL 的存在。对于 p ∈ (1, 2\]，上界日益具有约束力；在 gamma 情形 p = 2 时，要求$hat(mu) lt.eq 2 mu$几乎必然成立。
],
[
注意，在命题7.25中，我们并不要求$hat(mu)$对 μ 具有无偏性。因此，在此阶段，聚合是一种方差缩减技术。
],
[
如果此外$hat(mu)$对 μ 具有无偏性，且对$macron(mu)^(\( 1 : M \))$有一致可积上界，则我们可以使用 Lebesgue 控制收敛定理和大数定律来证明
#eqn("7.45", $ lim_(M arrow.r oo) bb(E)_theta [frak(d) (Y \, macron(mu)^(\( 1 : M \)))] = bb(E)_theta [lim_(M arrow.r oo) frak(d) (Y \, macron(mu)^(\( 1 : M \)))] = bb(E)_theta [frak(d) \( Y \, mu \)] . $)
一致可积上界仅在泊松情形 p = 1 中需要，因为其他情形几乎必然由$epsilon.alt < hat(mu) lt.eq p \/ \( p - 1 \) mu$覆盖。此外，可以建立渐近正态性，我们参见 Richman–Wüthrich \[315\] 中的命题 4。
]
,))

我们回到 MTPL 泊松索赔频率示例及其图 7.17 所示的 1′600 次网络校准。图 7.19 以红色给出了所得 nagging 预测器$\( macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \) \)_(1 lt.eq t lt.eq T)$在 1 ≤ M ≤ 40 时的样本外组合损失$frak(D) \( cal(T) \, macron(mu)^(\( 1 : M \)) \)$，并以橙色给出了相应的 1 个标准差置信界。蓝色水平点线表示 M = 1 的情形，这恰好指表 7.5 中给出的带嵌入层的（第一个）偏差正则化 FN 网络$hat(mu)^(m = 1)$。事实上，对多个网络取平均可以改进预测模型，样本外损失在前 2 ≤ M ≤ 10 个 nagging 步骤中下降。前 10 个步骤之后，情形开始趋于稳定，这表明对于这种规模的组合（以及这类问题），我们需要对大约 10–20 个 FN 网络取平均，才能在组合层面获得最优预测模型。当 M →∞ 时，样本外损失收敛到图 7.19 中绿色水平点线所示的 23.783 ⋅ 10#super[−2];。这些数值也报告在表 7.9 的最后一行。

#fig("7.19", [nagging 预测器$\( macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \) \)_(1 lt.eq t lt.eq T)$在 1 ≤ M ≤ 40 时的样本外损失$frak(D) \( cal(T) \, macron(mu)^(\( 1 : M \)) \)$；损失单位为 10#super[−2];], [#image("../figures/fig_ch07_7_19.png", width: 76%)])

#tab("7.9", [运行时间、参数数量、样本内与样本外偏差损失（单位为 10#super[−2];），以及泊松零模型、表 5.5 中的模型 Poisson GLM3、FN 网络模型（嵌入层维数 b = 2）和 M = 1′600 的 nagging 预测器的样本内平均频率], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 偏差正则化$hat(mu)^(m = 1)$]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在 1′600 个 SGD 上取平均（图 7.16）]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.728],
  table.cell(align: left + horizon)[23.819],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Nagging FN $macron(mu)^(\( 1 : M \))$，M = 1′600]],
  table.cell(align: left + horizon)[∞],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.691],
  table.cell(align: left + horizon)[23.783],
  table.cell(align: left + horizon)[7.36%]
)
]])

图 7.20 给出了 Nagging 预测器$macron(mu)^(\( 1 : 1600 \))$的经验自动校准性质（7.39）；其获得方式与图 7.12 完全类似。这些 Nagging 预测器（已经）经过偏差正则化，图 7.20 表明自动校准性质成立得相当准确。

#fig("7.20", [泊松 Nagging 预测器的经验自动校准（7.39），蓝线显示$v_i macron(mu)^(\( 1 : 1600 \)) \( bold(x)_i \)$的经验密度，1 ≤ i ≤ n], [#image("../figures/fig_ch07_7_20.png", width: 76%)])

至此，我们已经完全到达 Breiman \[53\] 的两种建模文化困境，另见第 1.1 节。我们从参数化数据模型出发，为了提升其预测性能，以算法方式组合了此类模型。使用许多混合网络并不十分实用，因此，在这种情况下，可以对所得的 Nagging 预测器拟合一个元模型。

==== 元模型

由于使用 M = 1′600 个不同的 FN 网络并不实用，我们对 Nagging 预测器$macron(mu)^(\( 1 : M \)) \( dot.op \)$拟合一个元模型。这很容易做到，只需选择一个额外的 FN 网络，并将这个额外网络拟合到工作数据上

#dmath($ cal(D)^(*) = {(macron(mu)^(\( 1 : M \)) \( bold(x)_i \) \, bold(x)_i \, v_i) : i = 1 \, dots.h \, n} union {(macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \) \, bold(x)_t^dagger \, v_t^dagger) : t = 1 \, dots.h \, T} . $)

对于这个校准步骤，我们可以考虑所有数据，因为我们希望尽可能准确地将回归模型拟合到由学习数据集$cal(L)$和测试数据集$cal(T)$的所有 Nagging 预测器所形成的整个回归曲面。此外，这一步不应过拟合，因为这些 Nagging 预测器的回归曲面不包含任何噪声，而是处于期望值水平。作为网络架构，我们再次选择相同的深度为 d = 3 的 FN 网络。上述拟合过程的唯一变化是将泊松偏差损失替换为平方损失函数，因为在此拟合步骤中，我们处理的不是泊松响应 N#sub[i];，而是其均值估计$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$和$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$。由于所得的元网络模型可能仍然存在偏差，我们对学习数据$cal(L)$（仅）上的泊松观测，采用泊松偏差损失来应用代码清单 7.7 的偏差正则化步骤。结果见表 7.10。

#tab("7.10", [运行时间、参数数量、样本内与样本外偏差损失（单位为 10#super[−2];）以及 Poisson 零模型的样本内平均频率、表 5.5 的 Poisson GLM3 模型、FN 网络模型（嵌入层维度 b = 2）、nagging 预测器和元网络模型], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数数量]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Poisson 零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Poisson GLM3]],
  table.cell(align: left + horizon)[15 s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN 偏置正则化$hat(mu)^(m = 1)$]],
  table.cell(align: left + horizon)[+ 4 s],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[nagging FN $macron(mu)^(\( 1 : M \))$]],
  table.cell(align: left + horizon)[∞],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.691],
  table.cell(align: left + horizon)[23.783],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[元 FN 网络$hat(mu)^(upright("meta"))$]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.714],
  table.cell(align: left + horizon)[23.777],
  table.cell(align: left + horizon)[7.36%]
)
]])

从这些结果我们观察到，在我们的情形中，元网络的表现与 nagging 预测器同样好，而且它似乎是一个非常合理的选择。

最后，在图 7.21（左）中，我们在测试数据集$cal(T)$上于单个保单层面分析了所得频率。我们绘制了第一个 FN 网络的估计频率$hat(mu)^(m = 1) \( bold(x)_t^dagger \)$（对应于表 7.10 中的‘嵌入 FN 偏置正则化’，其样本外损失为 23.824）与 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$的对比，后者对 M = 1′600 个网络取平均。由图 7.21（左）我们得出结论：这两个预测器之间存在相当多的差异，这恰好反映了图 7.18（左）中得到的变化。nagging 预测器通过取平均消除了这种变化。图 7.21（右）比较了 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$与元模型$hat(mu)^(upright("meta")) \( bold(x)_t^dagger \)$的预测器。该散点图表明，这些预测器几乎完全落在对角线上，这表明元模型可以用作 nagging 预测器的替代。至此完成了本索赔频率建模示例。

#fig("7.21", [在测试数据集$cal(T)$上所有保单 1 ≤ t ≤ T 的样本外预测$hat(mu)^(m = 1) \( bold(x)_t^dagger \)$、$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$和$hat(mu)^(upright("meta")) \( bold(x)_t^dagger \)$的散点图：（左）$hat(mu)^(m = 1) \( bold(x)_t^dagger \)$对$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$，（右）$hat(mu)^(upright("meta")) \( bold(x)_t^dagger \)$对$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$；颜色标度表示风险暴露$v_t^dagger in \( 0 \, 1 \]$], [#image("../figures/fig_ch07_7_21.png", width: 100%)])

注 7.27。元模型概念在其他情形中也同样有用。例如，我们可以对观测数据拟合梯度提升回归模型。通常，这比计算 nagging 预测器快得多（因为它直接关注现有模型的弱点）。如果梯度提升模型基于回归树，其缺点是所得回归函数不连续，并且非常数外推可能成为问题。第二步，我们可以对前述回归模型拟合元 FN 网络模型，将提升模型提升为一个平滑网络，从而允许非常数外推。例 7.28（伽马索赔额建模）。我们重新审视第 5.3.7 节的伽马索赔额示例。数据包含瑞典摩托车索赔额。我们已经看到，该索赔额数据并非重尾，因此伽马分布可能是这些数据的一个合理选择。在对这些数据建模时，我们使用与 (5.45) 中相同的归一化；这种参数化在进行均值估计时不要求显式知道伽马分布的（常数）形状参数。

该数据的困难在于只有 656 份保单发生索赔，而且在此示例中，单个 FN 网络很可能无法得到稳定结果。作为 FN 网络架构，我们仍选择深度 d = 3、神经元数为 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 的网络。由于输入层维度为 q#sub[0]; = 1 + 6 = 7，我们得到维度为 r = 626 的网络参数。作为损失函数，我们选择 gamma 偏差损失，见表 4.1。此外，我们选择 nadam 优化器、批次大小 300、训练集-验证集划分 8:2，并通过回调获取验证损失最低的网络校准结果。

图 7.22 展示了 1′000 次不同 SGD 运行的结果（仅在初始种子、训练集-验证集划分以及批次上不同）。我们看到不同 SGD 运行之间存在相当大的差异，既体现在样本内偏差损失上，也体现在平均估计索赔额上。注意，我们没有对所得网络进行偏倚正则化（这里使用对数连接，而它不是典范连接）。这就是图 7.22（右图）中出现波动的组合平均值的原因，红线表示经验均值。显然，这些 FN 网络平均而言存在正偏倚，因此最终预测需要做偏倚校正。

#fig("7.22", [1′000 次网络校准的箱线图，这些校准仅在 SGD 算法的种子以及学习数据-验证数据的划分上不同：（左图）（整个）数据上的样本内损失$cal(L)$；（右图）平均估计索赔额], [#image("../figures/fig_ch07_7_22.png", width: 100%)])

图 7.23 通过研究 (7.43) 中给出的变异系数的样本内版本，分析了单个索赔层面上的变异。我们看到，这些变异系数大于索赔频率示例中的情形，见图 7.18。因此，为获得稳定结果，nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$必须在许多网络上计算。图 7.24 证实，在这种情况下聚合也会降低（样本内）损失。从该图还可看出，与图 7.19 的 MTPL 频率示例相比，收敛更慢，当然，这是因为我们的索赔组合要小得多。

#fig("7.23", [在 1′000 次校准中，单个索赔层面 1 ≤ i ≤ n 上的变异系数 Vco#sub[i];：（左图）对 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$的散点图；（右图）直方图], [#image("../figures/fig_ch07_7_23.png", width: 100%)])

#fig("7.24", [摩托车索赔额数据上，1 ≤ M ≤ 40 的 nagging 预测器$\( macron(mu)^(\( 1 : M \)) \( bold(x)_i \) \)_(1 lt.eq i lt.eq n)$的样本内损失$frak(D) \( cal(L) \, macron(mu)^(\( 1 : M \)) \)$], [#image("../figures/fig_ch07_7_24.png", width: 76%)])

表 7.11 给出了对 1′000 个不同网络取 nagging 预测器时的结果。第一个观察结果是，与 GLM 相比，我们得到小得多的样本内损失，因此 GLM 似乎仍有很大的改进空间。其次，nagging 预测器存在明显的偏倚。因此，我们平移输出层中的截距参数，使 nagging 预测器的组合平均值等于经验均值，见表 7.11 的最后一列。

#tab("7.11", [零模型（伽马截距模型）、伽马 GLM 和网络 nagging 预测器的参数个数、Pearson 离散度估计、MLE 离散度估计、样本内损失和样本内平均索赔额；对于 GLM，参见表 5.13], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(colspan: 2, fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散度]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(phi)^(upright("P"))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(phi)^(upright("MLE"))$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[金额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马零模型]],
  table.cell(align: left + horizon)[1 + 1],
  table.cell(align: left + horizon)[2.057],
  table.cell(align: left + horizon)[1.690],
  table.cell(align: left + horizon)[2.085],
  table.cell(align: left + horizon)[24’641],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 GLM1]],
  table.cell(align: left + horizon)[9 + 1],
  table.cell(align: left + horizon)[1.537],
  table.cell(align: left + horizon)[1.426],
  table.cell(align: left + horizon)[1.717],
  table.cell(align: left + horizon)[25’105],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 GLM2]],
  table.cell(align: left + horizon)[7 + 1],
  table.cell(align: left + horizon)[1.544],
  table.cell(align: left + horizon)[1.427],
  table.cell(align: left + horizon)[1.719],
  table.cell(align: left + horizon)[25’130],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 FN 网络 nagging]],
  table.cell(align: left + horizon)[626 + 1],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1.478],
  table.cell(align: left + horizon)[26’387],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 FN 网络 nagging（偏差正则化）]],
  table.cell(align: left + horizon)[626 + 1],
  table.cell(align: left + horizon)[1.050],
  table.cell(align: left + horizon)[1.240],
  table.cell(align: left + horizon)[1.465],
  table.cell(align: left + horizon)[24’641]
)
]])

该模型的一个主要困难分别是估计伽马分布的离散参数 φ \> 0 和形状参数 α = 1∕φ。皮尔逊离散估计并不适用，因为我们不知道 nagging 预测器的自由度，另见 (5.49)。在表7.11中，我们通过简单除以观测数来计算皮尔逊离散估计；这应理解为下界；该数值以斜体突出显示。或者，我们可以计算最大似然估计（MLE），但如表7.11所示，它可能与皮尔逊估计有较大差异。图7.25（左图）显示了若使用最大似然估计$hat(phi)^(upright("MLE")) = 1.240$时所得 nagging 预测器的 QQ 图，右侧显示$hat(phi) = 1.050$的同一图。从这些图看，我们似乎应选择较小的离散参数，因为最大似然估计可能过度受小额索赔支配。这一观察也应理解为警示信号，因为它告诉我们所选伽马模型并不完全适用。这可能有多种原因：（1）离散参数不是常数，应依据保单进行建模；（2）特征不足以解释观测值；或（3）伽马分布不适用，应替换为其他分布。

#fig("7.25", [nagging 预测器相对于伽马密度的 QQ 图，其中（左图）$hat(phi)^(upright("MLE")) = 1.240$，（右图）$hat(phi) = 1.050$], [#image("../figures/fig_ch07_7_25.png", width: 100%)])

在图7.26（左图）中，我们将模型 Gamma GLM2 得到的预测值与 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$在所有实例 1 ≤ i ≤ n 上进行比较。散点图在对角线周围散布得相当剧烈，这至少对两个模型之一提出了严重质疑。为确保两个模型之间的这种变异性不是由（复杂的）FN 网络架构造成的，我们通过计算第二个独立的 nagging 预测器来验证 nagging 预测器$macron(mu)^(\( 1 : M \))$，M = 1′000。事实上，图7.26显示，这两个独立的 nagging 预测器在单个实例层面上得出了相同结论。因此，该网络发现/使用了模型 Gamma GLM2 中不存在的系统效应。如果我们像例7.23那样对 GLM 进行提升以开展成对交互分析，我们会发现应在 GLM 中加入 (VehAge, RiskClass)、(VehAge, BonusClass)、(OwnerAge,Area) 和 (OwnerAge, VehAge) 之间的交互项；回想一下，模型 Gamma GLM2 既未包含 BonusClass，也未包含 Gender，这与从模型 Gamma GLM1 进行的 drop1 向后消除分析结果一致。然而，这里的结果表明，我们本应通过让 BonusClass 与 VehAge 交互而将其纳入模型。

#fig("7.26", [（左图）模型 Gamma GLM2 预测变量与 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$在所有实例 1 ≤ i ≤ n 上的散点图；（右图）两个（独立的）nagging 预测器的散点图], [#image("../figures/fig_ch07_7_26.png", width: 90%)])

最后，图7.27展示了表7.11中 Gamma FN 网络 nagging 预测器的经验自动校准行为（7.39）。所得黑点相当波动，这表明此处我们并不（完全）具有自动校准性质，但它也表明我们仅对 656 条索赔拟合了模型。这些索赔的预测由$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$给出的蓝色经验密度突出显示，1 ≤ i ≤ n。从积极方面看，自动校准图表明我们既没有系统性地低估也没有系统性地高估，因为黑点围绕红色对角线波动，仅上尾似乎低估了真实索赔额。$square.filled.medium$

#fig("7.27", [表7.11中 Gamma FN 网络 nagging 预测器的经验自动校准（7.39），蓝线显示$macron(mu)^(\( 1 : M \)) \( bold(x)_i \)$的经验密度，1 ≤ i ≤ n], [#image("../figures/fig_ch07_7_27.png", width: 76%)])

==== 基于选定网络的集成与基于所有网络的集成

Zhou 等\[406\] 提出了一个问题：对“选定”网络进行集成是否优于对所有网络进行集成。在他们的方案中，他们引入了对不同网络预测器$hat(mu)^m$的加权平均方案，1 ≤ m ≤ M。我们此处进行了一项略有不同的分析。我们重新使用图7.17所示的 Poisson FN 网络的 M = 1′600 次 SGD 校准。我们按样本内损失$frak(D) \( cal(L) \, hat(mu)^m \)$对这些 SGD 校准排序，1 ≤ m ≤ M，并将该有序样本划分为三个大小相等的集合：第一个集合包含最小的样本内损失，第二个集合包含中等大小的样本内损失，第三个集合包含最大的样本内损失。图7.28显示了这些样本内损失的经验密度，竖线给出了划分成三个集合的分界，我们将所得（不相交）索引集称为$cal(I)^(upright("小")) \, cal(I)^(upright("middle")) \, cal(I)^(upright("大")) subset { 1 \, dots.h \, M }$。注意，该划分完全在样本内进行，仅基于学习数据$cal(L)$。

#fig("7.28", [图7.17中样本内损失$frak(D) \( cal(L) \, hat(mu)^m \)$的经验密度，1 ≤ m ≤ M], [#image("../figures/fig_ch07_7_28.png", width: 76%)])

然后，我们分别考虑这些索引集上的 nagging 预测器，即

#eqn("7.46", $ macron(mu)^(upright("小")) \( bold(x) \) = frac(1, \| cal(I)^(upright("小")) \|) sum_(m in cal(I)^(upright("小"))) hat(mu)^m \( bold(x) \) \,\
macron(mu)^(upright("middle")) \( bold(x) \) = frac(1, \| cal(I)^(upright("middle")) \|) sum_(m in cal(I)^(upright("middle"))) hat(mu)^m \( bold(x) \) \, \
macron(mu)^(upright("大")) \( bold(x) \) = frac(1, \| cal(I)^(upright("大")) \|) sum_(m in cal(I)^(upright("大"))) hat(mu)^m \( bold(x) \) . $)

如果我们相信图7.17中的橙色三次样条，则中间 nagging 预测器$macron(mu)^(upright("middle"))$应优于另外两个 nagging 预测器。确实，此处情况正是如此。我们得到三个子集上的样本外损失（以 10#super[−2]; 为单位）。

#eqn("7.47", $ frak(D) \( cal(T) \, macron(mu)^(upright("小")) \) = 23.784 \, med quad med frak(D) \( cal(T) \, macron(mu)^(upright("middle")) \) = 23.272 \, med quad med frak(D) \( cal(T) \, macron(mu)^(upright("大")) \) = 23.782 . $)

这种方法远远优于所考虑的任何其他方法，见表7.10；注意，该分析依赖于完全恰当的样本内和样本外测试策略。此外，这也支持我们的早停策略，因为显然最优网络集中在我们的早停规则附近。这一结果与命题7.25所述 nagging 预测器具有单调递减的偏差损失如何吻合？对于收敛性(7.45)，我们需要无偏性，而(7.47)表明，对所有 M 个网络校准取平均会在单个保单层面产生偏差；在组合总体层面，我们已应用偏差正则化步骤(7.33)，但这并不作用于单个保单层面。后者需要类似例7.19中给出的 GAM 方法的局部平衡校正。

图7.29确实非常引人注目！它将 nagging 预测器$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$与仅使用校准$m in cal(I)^(upright("middle"))$的$macron(mu)^(upright("middle")) \( bold(x)_t^dagger \)$进行比较，即仅使用具有中等大小样本内损失的校准。不同颜色显示风险暴露$v_t^dagger in \( 0 \, 1 \]$。我们观察到，只有风险暴露较短的组合不在对角线上。因此，风险暴露较短的保单似乎存在问题。回想我们使用假设（见(5.27)）对泊松索赔次数 N#sub[i]; 建模，

#eqn("7.48", $ N_i tilde.op upright("Poi") \( v_i mu \( bold(x)_i \) \) . $)

#fig("7.29", [全部样本外保单 1 ≤ t ≤ T 上 nagging 预测器$macron(mu)^(upright("middle")) \( bold(x)_t^dagger \)$和$macron(mu)^(\( 1 : M \)) \( bold(x)_t^dagger \)$的散点图；颜色刻度显示风险暴露$v_t^dagger in \( 0 \, 1 \]$的大小], [#image("../figures/fig_ch07_7_29.png", width: 76%)])

即，假设期望索赔次数$bb(E)_(theta_i) \[ N_i \] = v_i mu \( bold(x)_i \)$随风险暴露 v#sub[i]; \> 0 成比例缩放。图7.29对这是否确实成立提出了一些疑问，或者至少 SGD 拟合在评估风险暴露较短 v#sub[i]; \> 0 的保单 i 上的期望频率 μ(x#sub[i];) 时存在一些困难。我们将在下一小节进一步讨论这一点。表7.12总结了我们的结果。

#tab("7.12", [参数数量，样本内和样本外偏差损失（单位为 10#super[−2];），泊松零模型的样本内平均频率和（过度）离散度，表5.5中的模型 Poisson GLM3，FN 网络模型（嵌入层维度 b = 2），nagging 预测器，元网络模型，以及中间 nagging 预测器], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散度]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(phi)^P$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.7160],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松GLM3]],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6644],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入FN偏置正则化$hat(mu)^(m = 1)$]],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6812],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[唠叨FN $macron(mu)^(\( 1 : M \))$]],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.691],
  table.cell(align: left + horizon)[23.783],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6592],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[元FN网络$hat(mu)^(upright("meta"))$]],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.714],
  table.cell(align: left + horizon)[23.777],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6737],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[中间唠叨FN $macron(mu)^(upright("middle"))$]],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.698],
  table.cell(align: left + horizon)[23.272],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6618]
)
]])

==== 过度离散分析

尽管图7.29令人振奋，上述模型仍未拟合观测数据，因为过度离散过大，见表7.12最后一列。这促使我们研究第5.3.5节的负二项模型、第5.3.6节的ZIP模型以及例6.19中的障碍泊松模型。这些模型在AIC方面有所改善，见表6.6。我们本可以沿相同路线，在此用这些模型替换泊松模型。我们暂不这样做，因为希望进一步分析泊松模型。假设我们使用792作为涉及参数数量，为泊松FN网络计算AIC值。在这种情况下，得到值191′790，因此明显低于负二项GLM的值，也略低于障碍泊松模型的值，见表6.6。注意，FN网络内的AIC值没有任何理论支持，因为我们既未使用MLE，也没有对网络中涉及参数数量进行合理评估。因此，这样的值充其量只能作为粗略的经验法则。

这个较低的AIC值表明，我们应尝试通过更好的回归函数改进系统性效应的建模。特别地，可能涉及更多具有预测能力的解释变量。如果这些解释变量是潜在的，我们可以依赖负二项模型，因为它可解释为对潜在变量取平均的混合模型。鉴于图7.29，风险暴露 v#sub[i]; 似乎具有不同于比例缩放的预测能力，见(7.48)；我们还在第556页提到风险暴露的一些特殊性。这促使我们改变FN网络回归模型，使风险暴露以非比例方式考虑。我们选择一个直接对索赔次数均值建模的FN网络。

#eqn("7.49", $ \( bold(x) \, v \) in cal(X) times \( 0 \, 1 \] med mapsto med mu \( bold(x) \, v \) = exp ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \, v \)⟩ > 0 \, $)

对泊松数据 (N, x, v) 的均值$bb(E)_(bold(theta.alt)) \[ N \] = mu \( bold(x) \, v \)$建模。期望频率则由$bb(E)_(bold(theta.alt)) \[ Y \] = bb(E)_(bold(theta.alt)) \[ N \/ v \] = mu \( bold(x) \, v \) \/ v$给出。

注7.29。在此阶段，我们必须明确区分统计建模与精算建模。在统计建模中，选择回归函数(7.49)完全合理，因为以非比例方式纳入风险暴露可能提高模型的预测能力，至少我们的数据表明如此。

从精算角度来看，这种方法显然应受到质疑。如果保单续保被正确核算，汽车保险保单的典型风险暴露为一个日历年度，即 v = 1。较短的风险暴露可能有特定的（不可预测的）原因，例如，投保人或保险公司可能在发生索赔后终止保险合同。因此，如果这种情况可能发生，风险暴露也是一个随机变量，并且它显然对索赔预测具有预测能力；在这种情况下，我们失去了泊松计数过程所具有的性质（即具有独立且平稳的增量）。

因此，从精算建模的角度来看，我们应当按比例纳入风险暴露。尽管如此，这里我们仍基于回归函数 (7.49) 进行建模。这将表明风险暴露的预测能力，风险暴露可被视为另一个（不可获得的）解释变量的代理变量。此外，如果 (7.49) 能够给出一个良好的泊松回归模型，我们就拥有了一种从我们的数据中应用自助法的简单方法（以给定的风险暴露 v 为条件）。

我们还想强调，如果一个特征分量在预测能力方面支配所有其他分量，那么很可能存在通过该分量的信息泄漏，这需要更仔细的分析。

我们再次使用深度为 d = 3、具有 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元的网络架构来实现 FN 网络回归模型 (7.49)。我们对两个分类变量 VehBrand 和 Region 使用嵌入层，并且我们有 8 个连续/二元特征分量。这比图 7.9（右侧）多一个，因为我们还把风险暴露 v#sub[i]; 建模为网络的连续输入。因此，网络参数$bold(theta.alt) in bb(R)^r$的维度 r 从 792 增加到 812（因为我们在第一个 FN 层中有 q#sub[1]; = 20 个神经元）。我们计算该网络的 nagging 预测器$macron(mu)^(\( 1 : M \))$，对 M = 500 个单独（早停）的 FN 网络校准结果取平均，结果见表 7.13。

#tab("7.13", [参数个数、样本内和样本外偏差损失（单位为 10#super[−2];）、泊松零模型的样本内平均频率和（过度）离散度、表 5.5 中的模型 Poisson GLM3、FN 网络模型（嵌入层维度 b = 2）、nagging 预测器，以及排除和纳入作为连续网络输入的风险暴露 v#sub[i]; 的中间 nagging 预测器], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[离散度]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(phi)^P$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.7160],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6644],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[嵌入 FN $hat(mu)^(m = 1)$]],
  table.cell(align: left + horizon)[792],
  table.cell(align: left + horizon)[23.690],
  table.cell(align: left + horizon)[23.824],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6812],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[唠叨型 FN $macron(mu)^(\( 1 : M \))$]],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.691],
  table.cell(align: left + horizon)[23.783],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6592],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[中等唠叨型 FN $macron(mu)^(upright("middle"))$]],
  table.cell(align: left + horizon)[‘792’],
  table.cell(align: left + horizon)[23.698],
  table.cell(align: left + horizon)[23.272],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.6618],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[风险暴露 v：FN $hat(mu)^(m = 1)$]],
  table.cell(align: left + horizon)[812],
  table.cell(align: left + horizon)[23.358],
  table.cell(align: left + horizon)[23.496],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.0650],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[风险暴露 v：唠叨型 FN $macron(mu)^(\( 1 : M \))$]],
  table.cell(align: left + horizon)[‘812’],
  table.cell(align: left + horizon)[23.299],
  table.cell(align: left + horizon)[23.382],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.0416],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[风险暴露 v：中等唠叨型 FN $macron(mu)^(upright("middle"))$]],
  table.cell(align: left + horizon)[‘812’],
  table.cell(align: left + horizon)[23.303],
  table.cell(align: left + horizon)[23.299],
  table.cell(align: left + horizon)[7.36%],
  table.cell(align: left + horizon)[1.0427]
)
]])

当将风险暴露 v 作为网络的输入，即以非比例方式将风险暴露纳入均值估计时，我们观察到显著改善。这在样本内（此处使用早停）以及就 Pearson 离散度估计而言均成立；我们在 Pearson 离散度估计 (5.30) 中将参数个数设为 r = 812，这可能偏大，因为此处并未进行适当的 MLE。特别是，我们得到的离散度估计接近 1，这现在支持使用泊松随机变量对索赔次数建模（采用该回归函数）。也就是说，该回归函数解释了系统性效应，因此相对于所选模型，我们不再在数据中观察到明显的过度离散。然而，我们要提醒注意注 7.29，在保险实践中使用该回归模型时需要仔细考虑这一点。

图 7.30 也支持这一点，该图研究平均频率作为风险暴露 v ∈ (0, 1\] 的函数。红色观测平均频率具有明显的下降斜率，可通过将风险暴露 v 输入 FN 网络（黑色）来建模，但无法通过按比例纳入（蓝色）来建模。从精算建模的角度看，该图明显对数据质量提出质疑，因为风险暴露中似乎存在某些效应，显然需要进一步调查。遗憾的是，由于没有关于该数据集的更多洞见，我们无法在此开展这项调查。示例到此结束。

#fig("7.30", [平均频率作为风险暴露 v ∈ (0, 1\] 的函数：将风险暴露按比例纳入的唠叨型预测变量（蓝色）、通过 FN 网络以非比例方式纳入风险暴露的模型（黑色）以及观测值（红色）], [#image("../figures/fig_ch07_7_30.png", width: 76%)])

=== 7.4.5　前馈神经网络中的可识别性

在上一节中，我们研究了 FN 网络的集成。人们也可能旨在根据同一 FN 网络架构在不同校准 1 ≤ j ≤ M 下拟合得到的网络参数$hat(bold(theta.alt))^j$，直接比较这些网络彼此之间的差异。例如，如果希望在贝叶斯设定中为 𝜗 选择一个先验参数分布 π，这种比较可能是有用的。比较某一架构的不同网络校准$hat(bold(theta.alt))^j$（1 ≤ j ≤ M）需要谨慎，因为网络具有许多对称性，使得参数不可识别。例如，我们可以对 FN 层 z#super[(m)]; 中的神经元进行置换，并相应地置换将该层连接到前一层 z#super[(m−1)]; 和后一层 z#super[(m+1)]; 的权重。在这种置换下得到的预测模型与原始模型相同。因此，我们需要在 FN 网络中引入一定的次序，以使参数可识别。

Rüger–Ossen \[323\] 引入了网络参数 𝜗 的基本域概念，我们简要回顾这一思想。我们从一个明确示例开始。假设激活函数对所有$x in bb(R)$满足反对称性质 − ϕ(x) = ϕ(−x)，双曲正切函数即是如此。这意味着 FN 网络参数化中存在若干对称性。例如，如果我们考虑具有连接函数 g 的浅层 FN 网络 d = 1 的输出，就可以在一个固定神经元 1 ≤ k ≤ q#sub[1]; 中进行符号翻转

#eqn("7.50", $ g \( mu \( bold(x) \) \) & = & beta_0 + sum_(j = 1)^(q_1) beta_j z_j^(\( 1 : 1 \)) \( bold(x) \) med = med beta_0 + sum_(j = 1)^(q_1) beta_j med phi.alt ⟨bold(w)_j^(\( 1 \)) \, bold(x)⟩\
 & = & beta_0 + sum_(j eq.not k) beta_j med phi.alt ⟨bold(w)_j^(\( 1 \)) \, bold(x)⟩ + (- beta_k) phi.alt ⟨- bold(w)_k^(\( 1 \)) \, bold(x)⟩ . $)

由此我们看到，以下两个网络参数（我们对所有属于指标 k 的参数作符号翻转）

#dmath($ bold(theta.alt) & = \( bold(w)_1^(\( 1 \)) \, dots.h \, bold(w)_k^(\( 1 \)) \, dots.h \, bold(w)_(q_1)^(\( 1 \)) \, beta_0 \, dots.h \, beta_k \, dots.h \, beta_(q_1) \)^top #h(2em) upright("且")\
tilde(bold(theta.alt)) & = \( bold(w)_1^(\( 1 \)) \, dots.h \, - bold(w)_k^(\( 1 \)) \, dots.h \, bold(w)_(q_1)^(\( 1 \)) \, beta_0 \, dots.h \, - beta_k \, dots.h \, beta_(q_1) \)^top $)

会给出相同的 FN 网络预测。除了这些符号翻转之外，我们还可以对给定 FN 层中神经元的编号进行置换，同样会得到相同的预测。我们讨论 Rüger–Ossen \[323\] 的定理 2 以解决这一可识别性问题。首先，考虑从输入 x 到第一个 FN 层 z#super[(1)];(x) 的网络权重。对第一个 FN 层中的神经元应用符号翻转操作 (7.50)，使得到的所有截距$w_(0 \, 1)^(\( 1 \)) \, dots.h \, w_(0 \, q_1)^(\( 1 \))$均为正，同时不改变回归函数 x↦g(μ(x))。接下来，对指标 1 ≤ j ≤ q#sub[1]; 应用置换，使我们得到有序截距

#dmath($ w_(0 \, 1)^(\( 1 \)) > dots.h > w_(0 \, q_1)^(\( 1 \)) > 0 \, $)

且回归函数 x↦g(μ(x)) 保持不变。为使这些变换定义良好，我们需要假设所有截距均非零且互不相同（我们暂时作此假设）。

然后，我们递归地遍历 FN 层 2 ≤ m ≤ d，应用符号翻转操作和置换，使回归函数 x↦g(μ(x)) 保持不变，并且使得对所有 1 ≤ m ≤ d

#dmath($ w_(0 \, 1)^(\( m \)) > dots.h > w_(0 \, q_m)^(\( m \)) > 0 . $)

这为我们提供了基本域中每个网络参数$bold(theta.alt) in bb(R)^r$的唯一表示。

#eqn("7.51", $ {bold(theta.alt) in bb(R)^r \; med w_(0 \, 1)^(\( m \)) > dots.h > w_(0 \, q_m)^(\( m \)) > 0 upright("对所有 ") 1 lt.eq m lt.eq d} med subset med bb(R)^r \, $)

假设在同一 FN 层中，所有截距均不为零且彼此不同。正如 Rüger–Ossen \[323\] 第 2.2 节所述，该基本域中仍可能存在给出相同预测模型的不同参数，但这些参数的勒贝格测度为零。对于截距$w_(0 \, j)^(\( m \))$为零，或不同神经元的截距相等的情形，同样如此。基本上，这意味着当我们希望在贝叶斯框架下工作时，只要在基本域上使用绝对连续先验分布即可。

== 7.5　自编码器

自编码器是一类旨在降低高维数据维度的工具，使得原始数据的重构误差较小，即通过降维造成的信息损失最小。最流行的自编码器是主成分分析（PCA），我们将在此介绍。PCA 是一种线性降维技术。瓶颈神经（BN）网络可以视为 PCA 的非线性扩展。这将在下文第 7.5.5 节讨论。降维技术属于无监督学习方法族，因为它们不考虑响应变量，而是旨在发现特征中的共同结构。无监督学习方法大致可分为三类：降维技术（本节研究）、聚类方法和可视化方法。关于聚类与可视化方法的讨论，我们参考 Rentzmann–Wüthrich \[310\] 的教程。

=== 7.5.1　数据矩阵的标准化

假设我们有 q 维数据点$bold(y)_i in bb(R)^q$，1 ≤ i ≤ n。这为我们提供了一个数据矩阵

#dmath($ bold(Y) = \( bold(y)_1 \, dots.h \, bold(y)_n \)^top = mat(delim: "(", y_(1 \, 1), dots.h.c, y_(1 \, q); dots.v, dots.down, dots.v; y_(n \, 1), dots.h.c, y_(n \, q)) in bb(R)^(n times q) . $)

我们假设 Y 的 q 列中的每一列都以给定单位度量某一量。例如，第一列可以描述汽车驾驶员的年龄（年），第二列描述其体重（千克），等等。也就是说，Y 的每一列 1 ≤ j ≤ q 描述一个特定量，而 Y 的每一行描述给定实例 1 ≤ i ≤ n 的这些量。由于分析通常不应依赖于 Y 各列的单位，因此用经验均值$macron(y)_j = sum_(i = 1)^n y_(i \, j) \/ n$对列进行中心化，并用经验标准差$hat(sigma)_j = \( sum_(i = 1)^n \( y_(i \, j) - macron(y)_j \)^2 \/ n \)^(1 \/ 2)$（1 ≤ j ≤ q）对其进行标准化。由此得到标准化数据矩阵

#eqn("7.52", $ mat(delim: "(", frac(y_(1 \, 1) - overline(y)_1, hat(sigma)_1), dots.h.c, frac(y_(1 \, q) - overline(y)_q, hat(sigma)_q); dots.v, dots.down, dots.v; frac(y_(n \, 1) - overline(y)_1, hat(sigma)_1), dots.h.c, frac(y_(n \, q) - overline(y)_q, hat(sigma)_q)) in bb(R)^(n times q) . $)

我们通常对数据矩阵 Y 进行中心化，使得对所有 1 ≤ j ≤ q 有$sum_(i = 1)^n y_(i \, j) = 0$；按标准差进行标准化可以进行，但并非总是必要。中心化意味着我们可以将 Y 解释为一个 q 维经验分布，其中每个分量（列）均已中心化。该（中心化）经验分布的协方差矩阵计算为

#eqn("7.53", $ hat(Sigma) = 1 / n (sum_(i = 1)^n y_(i \, j) y_(i \, k))_(1 lt.eq j \, k lt.eq q) = 1 / n bold(Y)^top bold(Y) in bb(R)^(q times q) . $)

这是一个协方差矩阵；若 Y 的各列用经验标准差$hat(sigma)_j$（1 ≤ j ≤ q）进行标准化，则它是一个相关矩阵。

=== 7.5.2　自编码器简介

自编码器将高维向量$bold(y) in bb(R)^q$编码为低维表示，使降维导致的信息损失最小。函数$L \( dot.op \, dot.op \) : bb(R)^q times bb(R)^q arrow.r bb(R)_(+)$称为相异度函数，如果 L(y, y ′) = 0 当且仅当 y = y ′。

对于给定维数 p \< q，自编码器是一对映射 (Φ, Ψ)，

#eqn("7.54", $ Phi : bb(R)^q arrow.r bb(R)^p #h(2em) upright(" 且 ") #h(2em) Psi : bb(R)^p arrow.r bb(R)^q \, $)

使得它们的复合 Ψ ∘ Φ 相对于所选相异度函数 L(⋅, ⋅) 具有较小的重构误差，即，

#eqn("7.55", $ bold(y) med mapsto med L (bold(y) \, Psi compose Phi \( bold(y) \)) upright("对所有关注的 ") bold(y) upright(" 都很小。") $)

注意，我们希望 (7.55) 对选定的情形 y 成立；若它们位于一个 p 维流形内，则自编码将会成功。第一个映射$Phi : bb(R)^q arrow.r bb(R)^p$称为编码器，第二个映射$Psi : bb(R)^p arrow.r bb(R)^q$称为解码器。对象$Phi \( bold(y) \) in bb(R)^p$是$bold(y) in bb(R)^q$的 p 维编码（表示），在重构误差 (7.55) 的限度内包含关于 y 的最大信息。

=== 7.5.3　主成分分析

PCA 给出了线性自编码器 (7.54)。若数据矩阵$bold(Y) in bb(R)^(n times q)$的秩为 q，则存在 Y 的 q 个线性无关的行，它们张成$bb(R)^q$。PCA 确定$bb(R)^q$的一个不同且非常特殊的基。它寻找一个标准正交基$bold(v)_1 \, dots.h \, bold(v)_q in bb(R)^q$，使得 v#sub[1];解释 Y 中最大变异性的方向，v#sub[2];解释 Y 中与 v#sub[1];正交的第二大变异性的方向，依此类推。变异性是在假定 Y 的各列已中心化的条件下，按最大经验方差的意义来理解的，参见 (7.52)–(7.53)。这样的标准正交基可通过确定该对称正定矩阵的 q 个线性无关特征向量来找到

#dmath($ A = n hat(Sigma) = bold(Y)^top bold(Y) in bb(R)^(q times q) . $)

为此，我们可以递归地求解以下凸拉格朗日问题。第一个基向量$bold(v)_1 in bb(R)^q$由#footnote[如果 A 的 q 个特征值互不相同，则 (7.56) 和 (7.57) 的解在相差一个符号的意义下唯一；否则需要更加谨慎处理。]的解确定

#eqn("7.56", $ bold(v)_1 = arg max_(parallel bold(w) parallel_2 = 1) parallel bold(Y) bold(w) parallel_2^2 = arg max_(bold(w)^top bold(w) = 1) (bold(w)^top bold(Y)^top bold(Y) bold(w)) \, $)

而第 j 个基向量$bold(v)_j in bb(R)^q$，2 ≤ j ≤ q，则由下式的解递归得到

#eqn("7.57", $ bold(v)_j = arg max_(parallel bold(w) parallel_2 = 1) parallel bold(Y) bold(w) parallel_2^2 #h(2em) upright("满足约束 ") chevron.l bold(v)_k \, bold(w) chevron.r = 0 upright("对所有 ") 1 lt.eq k lt.eq j - 1 . $)

奇异值分解 (SVD) 给出了计算该标准正交基的另一种方法，参见 Hastie 等\[183\] 的第 14.5.1 节。Golub–Van Loan \[165\] 的算法给出了执行 SVD 的高效方法。存在正交矩阵$U in bb(R)^(n times q)$和$V in bb(R)^(q times q)$（满足相应条件），以及对角矩阵$Lambda = upright("diag") \( lambda_1 \, dots.h \, lambda_q \) in bb(R)^(q times q)$，其奇异值为 λ#sub[1]; ≥… ≥ λ#sub[q]; \> 0，使得我们有 SVD

#eqn("7.58", $ bold(Y) = U Lambda V^top . $)

矩阵 U 称为 Y 的左奇异矩阵，矩阵 V 称为 Y 的右奇异矩阵。利用 SVD (7.58) 可观察到

#dmath($ V^top A V = V^top bold(Y)^top bold(Y) V = V^top V Lambda U^top U Lambda V^top V = Lambda^2 = "diag" \( lambda_1^2 \, dots.h \, lambda_q^2 \) . $)

也就是说，奇异值平方$\( lambda_j^2 \)_(1 lt.eq j lt.eq q)$是矩阵 A 的特征值，而右奇异矩阵 V = (v#sub[1];, …, v#sub[q];) 的列向量（A 的特征向量）给出标准正交基 v#sub[1];, …, v#sub[q];。这启发我们通过下式的列向量来定义 Y 的 q 个主成分

#eqn("7.59", $ bold(Y) V med = med U Lambda & = & U upright("diag") \( lambda_1 \, dots.h \, lambda_q \) \
 & = & (lambda_1 bold(u)_1 \, dots.h \, lambda_q bold(u)_q) med in med bb(R)^(n times q) . $)

例如，实例 1 ≤ i ≤ n 的第一主成分由$bold(Y) bold(v)_1 = lambda_1 bold(u)_1 in bb(R)^n$给出。考虑前 p ≤ q 个主成分可得到秩为 p 的矩阵

#eqn("7.60", $ bold(Y)_p = U "diag" \( lambda_1 \, dots.h \, lambda_p \, 0 \, dots.h \, 0 \) V^top in bb(R)^(n times q) . $)

Eckart–Young–Mirsky 定理\[114, 279\]#footnote[事实上，(7.61) 对 Frobenius 范数和谱范数均成立。] 证明，这个秩为 p 的矩阵 Y#sub[p]; 在所有秩为 p 的矩阵中使相对于 Y 的 Frobenius 范数最小，即，

#eqn("7.61", $ bold(Y)_p in arg min_(bold(B) in bb(R)^(n times q)) parallel bold(Y) - bold(B) parallel_F #h(2em) upright("满足约束 ") "rank" \( bold(B) \) lt.eq p \, $)

其中，对于矩阵 C = (c#sub[i,j];)#sub[i,j];，Frobenius 范数由$parallel C parallel zws_(upright("F"))^2 = sum_(i \, j) c_(i \, j)^2$给出。

标准正交基$bold(v)_1 \, dots.h \, bold(v)_q in bb(R)^q$给出（线性）编码器（投影）

#dmath($ Phi : bb(R)^q arrow.r bb(R)^p \, #h(2em) bold(y) mapsto Phi \( bold(y) \) = \( bold(y)^top bold(v)_1 \, dots.h \, bold(y)^top bold(v)_p \)^top = \( bold(v)_1 \, dots.h \, bold(v)_p \)^top bold(y) . $)

若将转置后的数据矩阵代入$bold(y) in bb(R)^q$，则这些给出 (7.59) 中的前 p 个主成分。（线性）解码器 Ψ 由下式给出

#dmath($ Psi : bb(R)^p arrow.r bb(R)^q \, #h(2em) bold(z) mapsto Psi \( bold(z) \) = \( bold(v)_1 \, dots.h \, bold(v)_p \) bold(z) . $)

对于转置数据矩阵，以下内容按列理解，

#dmath($ Psi compose Phi \( bold(Y)^top \) & = Psi (\( bold(v)_1 \, dots.h \, bold(v)_p \)^top bold(Y)^top)\
 & = (bold(Y) \( bold(v)_1 \, dots.h \, bold(v)_p \) \( bold(v)_1 \, dots.h \, bold(v)_p \)^top)^top\
 & = (bold(Y) \( bold(v)_1 \, dots.h \, bold(v)_p \, 0 \, dots.h \, 0 \) \( bold(v)_1 \, dots.h \, bold(v)_p \, bold(v)_(p + 1) \, dots.h \, bold(v)_q \)^top)^top\
 & = (U "diag" \( lambda_1 \, dots.h \, lambda_p \, 0 \, dots.h \, 0 \) V^top)^top = bold(Y)_p^top . $)

因此，它在所有秩为 p 的线性映射中使数据矩阵上的 Frobenius 重构误差 (7.61) 最小。根据 (7.55)，我们可以将平方 Frobenius 重构误差表示为

#eqn("7.62", $ parallel bold(Y) - bold(Y)_p parallel zws_(upright("F"))^2 = sum_(i = 1)^n ∥bold(y)_i - Psi compose Phi \( bold(y)_i \)∥ zws_2^2 = sum_(i = 1)^n L (bold(y)_i \, Psi compose Phi \( bold(y)_i \)) \, $)

因此，这里我们选择平方欧氏距离作为相异度度量，即在所有观测 y#sub[i];（1 ≤ i ≤ n）上同时将其最小化。

注 7.30. 对于给定的秩 p，PCA 通过最小化 (7.61) 和 (7.62) 给出数据矩阵 Y 的线性近似。若非线性项占主导，这可能并不合适。图 7.31（左）给出了 PCA 表现良好的情形；该数据由 i.i.d. 多变量高斯随机向量$bold(y)_i tilde.op cal(N) \( bold(0) \, Sigma \)$生成。图 7.31（中）给出了 PCA 表现不佳的非线性示例，数据矩阵$bold(Y) in bb(R)^(n times 2)$是一个围绕原点构成圆的列中心化矩阵。

#fig("7.31", [数据矩阵$bold(Y) in bb(R)^(n times 2)$在不同情形下的二维 PCA], [#image("../figures/fig_ch07_7_31.png", width: 100%)])

另一个 PCA 失效的典型示例是图 7.31（右）。该图受到 Shlens \[337\] 和 Ruckstuhl \[321\] 的启发。它展示了一种水平集非凸的情形，且主成分指向完全错误的方向，不能解释数据的结构。

=== 7.5.4　实验：Lee–Carter 死亡率模型

我们使用 SVD 将最流行的随机死亡率模型——Lee–Carter（LC）模型\[238\]——拟合到（原始）死亡率数据。原始死亡率数据针对每个日历年 t 和每个年龄 x，考虑在该年 t 年龄为 x 的死亡人数 D#sub[x,t]; 除以相应的人口风险暴露 e#sub[x,t];。在实践中，这需要谨慎处理。由于迁移，风险暴露 e#sub[x,t]; 往往是非观测数值，需要进行估计。此外，在年份 t 年龄为 x 的死亡计数 D#sub[x,t]; 也可能有不同的定义方式；年龄队列通常按出生年份定义。我们将（观测到的）原始死亡率记为 M#sub[x,t]; = D#sub[x,t];∕e#sub[x,t];。后续推导考虑原始对数死亡率 log(M#sub[x,t];)，因此我们假设对所有日历年 t 和年龄 x 都有 M#sub[x,t]; \> 0。目标是建模这些原始对数死亡率（分别针对每个国家、地区、风险组和性别）。

LC 模型将死亡力定义为

#eqn("7.63", $ upright("log") \( mu_(x \, t) \) = a_x + b_x k_t \, $)

其中 log(μ#sub[x,t];) 是固定国家、地区和性别下，年龄为 x 的人在日历年 t 的（确定性）对数死亡率。式 (7.63) 中各项含义如下：a#sub[x]; 是年龄 x 处的平均死亡力，b#sub[x]; 是分解到不同年龄 x 的死亡力变化率，k#sub[t]; 是描述日历年 t 死亡力变化的时间指数。

严格来说，这里并没有一个能够解释观测值 M#sub[x,t]; 的随机模型，而是尝试将确定性死亡曲面 (μ#sub[x,t];)#sub[x,t]; 拟合到这些含噪声的观测值 (M#sub[x,t];)#sub[x,t];。为此，我们使用 PCA，并以 Frobenius 范数作为（对数尺度上的）相异度度量。

第一步，我们对所有年龄 x 的原始对数死亡率进行中心化，即在所考虑的日历年$t in cal(T)$上中心化。我们将中心化后的原始对数死亡率 y#sub[x,t]; 以及年龄 x 处平均死亡力的估计值$hat(a)_x$定义如下

#eqn("7.64", $ Y_(x \, t) med = med upright("log") \( M_(x \, t) \) - hat(a)_x med = med upright("log") \( M_(x \, t) \) - frac(1, \| cal(T) \|) sum_(s in cal(T)) upright("log") \( M_(x \, s) \) \, $)

其中最后一个等式定义了估计值$hat(a)_x$。严格来说，这与第 7.5.1 节中的中心化略有不同，因为这里我们对数据矩阵的行而不是列进行中心化，但在 PCA 中行与列的角色可以互换。最优（参数）值$\( hat(b)_x \)_x$和$\( hat(k)_t \)_t$按如下方式确定，参见 (7.63)，

#dmath($ arg min_(\( b_x \)_x \, \( k_t \)_t) sum_(x \, t) \( Y_(x \, t) - b_x k_t \)^2 \, $)

其中求和遍历年份$t in cal(T)$以及年龄 x#sub[0]; ≤ x ≤ x#sub[1];，x#sub[0]; 和 x#sub[1]; 分别为年龄下界和上界。这可以改写为优化问题 (7.61)–(7.62)。考虑数据矩阵$bold(Y) = \( Y_(x \, t) \)_(x_0 lt.eq x lt.eq x_1 \; t in cal(T)) in bb(R)^(n times q)$，并令 n = x#sub[1]; − x#sub[0]; + 1 以及$q = \| cal(T) \|$。假设 Y 的秩为 q。这使我们能够考虑

#dmath($ bold(Y)_1 in arg min_(bold(B) in bb(R)^(n times q)) parallel bold(Y) - bold(B) parallel_F #h(2em) upright("满足约束 ") "rank" \( bold(B) \) lt.eq 1 . $)

该问题的一个解由下式给出，参见 (7.60)，

#dmath($ bold(Y)_1 = U "diag" \( lambda_1 \, 0 \, dots.h \, 0 \) V^top = \( lambda_1 bold(u)_1 \) bold(v)_1^top = \( bold(Y) bold(v)_1 \) bold(v)_1^top in bb(R)^(n times q) \, $)

其中$U = \( bold(u)_1 \, dots.h \, bold(u)_q \) in bb(R)^(n times q)$和$V = \( bold(v)_1 \, dots.h \, bold(v)_q \) in bb(R)^(q times q)$分别为 Y 的左奇异矩阵和右奇异矩阵。这意味着第一主成分$lambda_1 bold(u)_1 = bold(Y) bold(v)_1 in bb(R)^n$给出了$\( b_x \)_(x_0 lt.eq x lt.eq x_1)$的估计，而 V 的第一列向量$bold(v)_1 in bb(R)^q$给出了时间指数$\( k_t \)_(t in cal(T))$的估计。为参数可识别性，我们进行归一化

#eqn("7.65", $ sum_(x = x_0)^(x_1) hat(b)_x = 1 #h(2em) upright(" 且 ") #h(2em) sum_(t in cal(T)) hat(k)_t = 0 \, $)

后者与式 (7.64) 中用$hat(a)_x$对 Y 的行进行中心化相一致。

我们分别将 LC 模型拟合到女性和男性的瑞士死亡率数据。年份$t in cal(T) = { 1950 \, dots.h \, 2016 }$及年龄 0 ≤ x ≤ 99 的原始对数死亡率 log(M#sub[x,t];) 见图 7.32；两幅图使用相同的颜色尺度。该死亡率数据来自 Human Mortality Database (HMD) \[195\]。一般而言，我们观察到一种对角结构，表明死亡率随时间有所改善。

#fig("7.32", [瑞士女性（左图）和瑞士男性（右图）在日历年 1950 ≤ t ≤ 2016 及年龄 x#sub[0]; = 0 ≤ x ≤ x#sub[1]; = 99 的原始对数死亡率 log(M#sub[x,t];)；两幅图使用相同的颜色尺度], [#image("../figures/fig_ch07_7_32.png", width: 100%)])

定义拟合的对数死亡曲面

#dmath($ upright("log") \( hat(mu)_(x \, t) \) = hat(a)_x + hat(b)_x hat(k)_t #h(2em) upright("对所有 ") x_0 lt.eq x lt.eq x_1 upright(" 且 ") t in cal(T) . $)

图7.33分别展示了瑞士女性和瑞士男性的LC拟合对数死亡率曲面$\( upright("log") \( hat(mu)_(x \, t) \) \)_(0 lt.eq x lt.eq 99 \; t in cal(T))$，色标与图7.32相同。图中显示原始对数死亡率数据与LC拟合对数死亡率曲面高度相似，这明确支持将LC模型用于瑞士数据。一般而言，LC曲面是原始对数死亡率曲面的平滑版本。我们的LC拟合中的主要差异涉及1980年至2000年间年龄为20 ≤ x ≤ 40的男性人群，该时期观测数据中特殊模式的一种解释是HIV的出现。

#fig("7.33", [瑞士女性（左）和瑞士男性（右）在日历年份1950 ≤ t ≤ 2016以及年龄x#sub[0]; = 0 ≤ x ≤ x#sub[1]; = 99上的LC拟合对数死亡率$upright("log") \( hat(mu)_(x \, t) \)$；图中使用与图7.32相同的色标], [#image("../figures/fig_ch07_7_33.png", width: 100%)])

图7.34（左）展示了瑞士女性和瑞士男性的奇异值$lambda_1 gt.eq dots.h gt.eq lambda_(\| cal(T) \|) > 0$。我们观察到第一个奇异值λ#sub[1];远大于其余奇异值λ#sub[j];（j ≥ 2），占据主导地位。因此，第一个主成分确实可能已经足够，中心化原始对数死亡率数据Y可以用秩为p = 1的矩阵Y#sub[1];来描述。图7.34（右）给出了秩为$0 lt.eq p lt.eq \| cal(T) \|$的近似Y#sub[p];的Frobenius重建误差平方，其中Y#sub[0];对应零矩阵，即不使用任何近似，而仅使用平均观测对数死亡率。我们观察到，第一个奇异值带来的重建误差下降远大于其他项，后续展开λ#sub[j];（j ≥ 2）在每一步中仅略微改善重建误差。这支持使用LC模型，即对中心化原始对数死亡率Y采用秩p = 1近似。死亡率建模中的更高秩PCA已在Renshaw–Haberman（RH）\[308\]中研究，RH(p)死亡率模型考虑对原始对数死亡率Y的秩p近似Y#sub[p];，其由下式给出

#dmath($ upright("log") \( mu_(x \, t) \) = a_x + chevron.l bold(b)_x \, bold(k)_t chevron.r \, $)

对于$bold(b)_x \, bold(k)_t in bb(R)^p$。

#fig("7.34", [（左）奇异值λ#sub[j];、$1 lt.eq j lt.eq \| cal(T) \|$，来自数据矩阵$bold(Y) in bb(R)^(n times \| cal(T) \|)$的SVD；（右）重建误差$parallel bold(Y) - bold(Y)_p parallel zws_(upright("F"))^2$，针对$0 lt.eq p lt.eq \| cal(T) \|$], [#image("../figures/fig_ch07_7_34.png", width: 100%)])

我们（仅）在矩形${ x_0 \, dots.h \, x_1 } times cal(T)$上对原始对数死亡率拟合了一个死亡率曲面。这不能让我们预测未来的死亡率。预测需要一个两步程序，即在完成第一步估计后，将时间索引（时间序列）$\( hat(k)_t \)_(t in cal(T))$外推到$cal(T)$中的最新观测点之外。对于第二个（外推）步骤，最简单（且有意义）的模型是对时间索引过程$\( hat(k)_t \)_(t gt.eq 0)$采用带漂移的随机游走。图7.35展示了估计的二维过程$\( hat(bold(k))_t \)_(t in cal(T))$（即p = 2）在矩形${ x_0 \, dots.h \, x_1 } times cal(T)$上的情形，该过程需要外推，以便在RH（p = 2）死亡率模型中进行预测。我们不在此进行这一步骤，但外推将在下文第8.4节中研究。

#fig("7.35", [瑞士女性（左）和瑞士男性（右）的估计二维过程$\( hat(bold(k))_t \)_(t in cal(T))$；这些过程经归一化处理，使其中心化，并使$hat(bold(b))_x$的各分量之和为1], [#image("../figures/fig_ch07_7_35.png", width: 90%)])

=== 7.5.5　瓶颈神经网络

BN网络在研究PCA的非线性推广方面已变得流行，我们参考Kramer \[225\]和Hinton–Salakhutdinov \[186\]。BN网络架构满足：(1) 输入维度 q#sub[0]; 等于FN网络的输出维度 q#sub[d+1];；(2) 在二者之间有一层FN层，满足 1 ≤ m ≤ d，其维度 q#sub[m]; ≪ q#sub[0]; 很低，称为瓶颈。图 7.36（左）展示了这种深度 d = 3 且神经元为

#dmath($ \( q_0 \, q_1 \, q_2 \, q_3 \, q_4 \) = \( 20 \, 7 \, 2 \, 7 \, 20 \) . $)

输入和输出神经元为蓝色，维度为 q#sub[2]; = 2 的瓶颈在图 7.36（左）中以红色显示。

#fig("7.36", [（左）深度 d = 3 的BN网络，其中 (q#sub[0];, q#sub[1];, q#sub[2];, q#sub[3];, q#sub[4];) = (20, 7, 2, 7, 20)；（中与右）瓶颈维度分别为 7 和 2 的浅层BN网络], [#image("../figures/fig_ch07_7_36.png", width: 100%)])

动机如下。假设给定一个相异度函数$L \( dot.op \, dot.op \) : bb(R)^q times bb(R)^q arrow.r bb(R)_(+)$，它衡量自编码器$Psi compose Phi \( bold(y) \) in bb(R)^q$相对于原始输入$bold(y) in bb(R)^q$的重构误差，见 (7.55)。我们试图找到一个BN网络，其输入和输出维度 q#sub[0]; = q#sub[d+1]; = q（我们在整个构造中省略截距），并且第 m 层中的瓶颈具有低维度 q#sub[m];，使得该BN网络提供较小的重构误差。选择一个FN网络

#dmath($ bold(y) in bb(R)^q med mapsto med Psi compose Phi \( bold(y) \) = bold(z)^(\( d + 1 : 1 \)) \( bold(y) \) = (bold(z)^(\( d + 1 \)) compose bold(z)^(\( d \)) compose dots.h.c compose bold(z)^(\( 1 \))) \( bold(y) \) in bb(R)^q \, $)

其FN层满足 1 ≤ m ≤ d（不含截距）

#dmath($ bold(z)^(\( m \)) : bb(R)^(q_(m - 1)) arrow.r bb(R)^(q_m) \, #h(2em) bold(z) mapsto bold(z)^(\( m \)) \( bold(z) \) = (phi.alt chevron.l bold(w)_1^(\( m \)) \, bold(z) chevron.r \, dots.h \, phi.alt chevron.l bold(w)_(q_m)^(\( m \)) \, bold(z) chevron.r)^top \, $)

并具有网络权重$bold(w)_j^(\( m \)) in bb(R)^(q_(m - 1))$，1 ≤ j ≤ q#sub[m];。对于输出，我们选择恒等函数作为激活函数

#dmath($ bold(z)^(\( d + 1 \)) : bb(R)^(q_d) arrow.r bb(R)^(q_(d + 1)) \, #h(2em) bold(z) mapsto bold(z)^(\( d + 1 \)) \( bold(z) \) = (chevron.l bold(w)_1^(\( d + 1 \)) \, bold(z) chevron.r \, dots.h \, chevron.l bold(w)_(q_(d + 1))^(\( d + 1 \)) \, bold(z) chevron.r)^top \, $)

并具有网络权重$bold(w)_j^(\( d + 1 \)) in bb(R)^(q_d)$，1 ≤ j ≤ q#sub[d+1];。所得到的网络参数 𝜗 现在拟合到数据矩阵，使得在所有实例上的重构误差最小化

#dmath($ hat(bold(theta.alt)) = arg min_(bold(theta.alt) in bb(R)^r) sum_(i = 1)^n L (bold(y)_i \, Psi compose Phi \( bold(y)_i \)) = arg min_(bold(theta.alt) in bb(R)^r) sum_(i = 1)^n L (bold(y)_i \, bold(z)^(\( d + 1 : 1 \)) \( bold(y)_i \)) . $)

我们使用这个拟合后的网络参数$hat(bold(theta.alt))$，并将所得的FN层记为$hat(bold(z))^(\( m \))$，其中 1 ≤ m ≤ d + 1。

#overview[这使我们能够定义BN编码器：令 q = q#sub[0]; 且 p = q#sub[m];，]

#eqn("7.66", $ Phi : bb(R)^(q_0) arrow.r bb(R)^(q_m) \, #h(2em) bold(y) mapsto Phi \( bold(y) \) = hat(bold(z))^(\( m : 1 \)) \( bold(y) \) = (hat(bold(z))^(\( m \)) compose dots.h.c compose hat(bold(z))^(\( 1 \))) \( bold(y) \) \, $)

#overview[而BN解码器由下式给出：令 q#sub[m]; = p 且 q#sub[d+1]; = q，]

#dmath($ Psi : bb(R)^(q_m) arrow.r bb(R)^(q_(d + 1)) \, quad bold(z) mapsto Psi \( bold(z) \) = hat(bold(z))^(\( d + 1 : m + 1 \)) \( bold(z) \) = (hat(bold(z))^(\( d + 1 \)) compose dots.h.c compose hat(bold(z))^(\( m + 1 \))) #h(-1em) \( bold(z) \) . $)

BN编码器 (7.66) 给出数据的一个 q#sub[m]; 维表示。Y 的线性秩 p 表示 Y#sub[p];，见 (7.61)，可通过如下BN网络架构找到：其最小FN层宽度为维度 p = min#sub[1≤j≤d]; q#sub[j];，并采用恒等激活函数 ϕ(x) = x。这样的BN网络是一个最大秩为 p 的线性映射。使用欧氏平方距离作为相异度度量，可为该线性映射提供一个最优网络参数$hat(bold(theta.alt))$，从而我们得到。这里有一点需要考虑：为什么在线性激活情形下，瓶颈激活值$Phi \( bold(y) \) = hat(bold(z))^(\( m : 1 \)) \( bold(y) \) in bb(R)^p$不能直接与PCA的主成分相比较。也就是说，PCA 使用标准正交基 v#sub[1];, …, v#sub[p];，而线性BN网络情形使用任意 p 维基；即，为了直接将这两种表示对齐，我们仍需要对瓶颈激活值进行坐标变换。

Hinton–Salakhutdinov \[186\] 注意到，BN 网络的梯度下降拟合需要谨慎处理，否则我们可能找到损失函数的一个局部最小值，而其重构性能较差。为了实现更精细的 SGD 拟合方式，我们要求网络的深度 d 为奇数，并且网络架构围绕中心 FN 层 (d + 1)∕2 对称。图 7.36（左）就是这种情况。现在，这个深度 d = 3 的网络的拟合分为三个步骤：

#numlist((
[
1\.
围绕中心 FN 层 m = 2 的对称性使我们能够通过合并第 1 层和第 3 层来折叠该中心层（因为 q#sub[1]; = q#sub[3];）。合并这两层为我们提供了一个浅层 BN 网络，其神经元为 (q#sub[0];, q#sub[1]; = q#sub[3];, q#sub[d+1]; = q#sub[0];) = (20, 7, 20)。这个浅层 BN 网络如图 7.36（中）所示。第一步，我们将这个更简单的网络拟合到数据 Y。这为我们提供了完整 BN 网络的网络权重$bold(w)_1^(\( 1 \)) \, dots.h \, bold(w)_(q_1)^(\( 1 \))$和$bold(w)_1^(\( 4 \)) \, dots.h \, bold(w)_(q_4)^(\( 4 \))$的初步估计。从这个拟合好的浅层 BN 网络中，我们使用网络权重的初步估计，在中心层获得学习到的表示$bold(z)_i = bold(z)^(\( 1 \)) \( bold(y)_i \) in bb(R)^(q_1)$，1 ≤ i ≤ n。
],
[
2\.
第二步，我们使用学习到的表示$bold(z)_i in bb(R)^(q_1)$，1 ≤ i ≤ n，来拟合原始网络的内部部分（使用合适的相异度函数）。这个内部部分是一个浅层网络，其神经元为 (q#sub[1];, q#sub[2];, q#sub[3]; = q#sub[1];) = (7, 2, 7)，见图 7.36（右）。这第二步为我们提供了完整 BN 网络的网络权重$bold(w)_1^(\( 2 \)) \, dots.h \, bold(w)_(q_2)^(\( 2 \))$和$bold(w)_1^(\( 3 \)) \, dots.h \, bold(w)_(q_3)^(\( 3 \))$的初步估计。
],
[
3\.
最后一步，我们将完整 BN 网络拟合到数据 Y，并使用（前两步的）权重的初步估计作为梯度下降算法的初始化。
]
,))

例 7.31（BN 网络死亡率模型）。我们应用这种 BN 网络方法来修改第 7.5.4 节的 LC 模型。Hainaut \[178\] 考虑了这样的 BN 网络应用。出于计算原因，Hainaut \[178\] 提出了一种不同于 Hinton–Salakhutdinov \[186\] 的校准策略。我们使用后一种校准策略，因为它在我们的设定中表现良好。

作为BN网络架构，我们选择深度为d = 3的FN网络。输入和输出维度等于q#sub[0]; = q#sub[4]; = 67，这恰好对应于可用日历年1950 ≤ t ≤ 2016的数量，见图7.32。然后，我们选择围绕中心FN层m = 2的对称架构，其具有q#sub[1]; = q#sub[3]; = 20个神经元。也就是说，第一步将67个日历年压缩为20维表示。对于瓶颈，我们随后探索不同数量的神经元q#sub[2]; = p ∈{1, …, 20}。这些BN网络在R中使用keras库\[77\]实现并拟合。我们已将这些模型分别拟合到瑞士女性和男性人群。原始对数死亡率见图7.32；为与LC方法可比，我们根据(7.64)对这些对数死亡率进行了中心化，并使用平方欧氏距离作为目标函数。

图7.37比较了线性LC近似Y#sub[p];的平方Frobenius重构误差与其具有瓶颈q#sub[2]; = p的非线性BN网络对应物的平方Frobenius重构误差。我们观察到BN的数值明显更小，这说明非线性自编码提供了更好的重构；尤其对于2 ≤ q#sub[2]; \< 20，这一点成立。对于q#sub[2]; ≥ 20，BN网络的学习似乎已经饱和；注意外层具有q#sub[1]; = q#sub[3]; = 20个神经元，这限制了较大q#sub[2];时瓶颈处的学习。从图7.37来看，在q#sub[2]; = 4处似乎存在一个折点，而“肘部”准则表明这是不应超过的临界瓶颈大小。

#fig("7.37", [线性LC方法和非线性BN方法在1 ≤ p = q#sub[2]; ≤ 20时的Frobenius重构误差$parallel bold(Y) - bold(Y)_p parallel zws_(upright("F"))^2$], [#image("../figures/fig_ch07_7_37.png", width: 76%)])

瓶颈q#sub[2]; = 2时得到的估计对数死亡率曲面见图7.38。这些曲面与图7.32中的原始对数死亡率非常相似；特别是对于男性人群，与LC模型相比，我们在1980年至2000年期间对20 ≤ x ≤ 40岁的年龄获得了更好的拟合。在进一步分析中，我们应当检查该BN网络是否对数据过拟合。例如，我们可以探索在校准期间采用随机失活，或使用更小的FN（压缩）层q#sub[1]; = q#sub[3];。

#fig("7.38", [BN网络(q#sub[1];, q#sub[2];, q#sub[3];) = (20, 2, 20)拟合的对数死亡率$upright("log") \( hat(mu)_(x \, t) \)$，对应日历年1950 ≤ t ≤ 2016以及瑞士女性（左）和瑞士男性（右）的年龄x#sub[0]; = 0 ≤ x ≤ x#sub[1]; = 99；图中使用与图7.32相同的颜色标度。], [#image("../figures/fig_ch07_7_38.png", width: 100%)])

最后，我们通过考虑 BN 编码器（7.66）来分析瓶颈处得到的激活。注意，我们假设式（7.66）中的$bold(y) in bb(R)^q$，其中$q = \| cal(T) \|$是数据矩阵$bold(Y) in bb(R)^(n times q)$的秩。因此，编码器接收固定的年龄 0 ≤ x ≤ 99，并通过瓶颈激活对相应的时间序列观测$bold(y)_x in bb(R)^(\| cal(T) \|)$进行编码。该参数化受到 PCA 的启发，PCA 通常考虑行数多于列数的数据矩阵。这导致至多有 q = rank(Y) 个奇异值，假设 n ≥ q。然而，我们可以很容易地交换行与列的角色，例如通过转置所涉及的所有矩阵。对于死亡率预测而言，交换这些角色是有利的，因为我们希望将时间序列外推到$cal(T)$之外。为此，我们将输入维度设为 q#sub[0]; = q = 100，这为我们提供了$\| cal(T) \|$个观测$bold(y)_t in bb(R)^100$。然后，我们拟合 BN 编码器（7.66）以获得瓶颈激活

#dmath($ bold(Y) = \( bold(y)_t \)_(t in cal(T)) med mapsto med Phi \( bold(Y) \) = \( Phi \( bold(y)_t \) \)_(t in cal(T)) med in med bb(R)^(q_2 times \| cal(T) \|) . $)

图 7.39 展示了瓶颈 q#sub[2]; = 2 时的这些图形。我们观察到，这些瓶颈时间序列$\( Phi \( bold(y)_t \) \)_(t in cal(T))$比图 7.35 给出的 LC/RH 时间序列更难理解。首先，我们看到时间序列各分量之间存在相当程度的依赖关系。其次，与图 7.35 的 LC/RH 情形不同，没有一个分量占据主导地位。注意，这种主导性是通过将 (b#sub[x];)#sub[x]; 的各分量缩放至总和为 1 而得到的（这当然反映了奇异值的大小）。在非线性情形中，这些尺度隐藏在解码器中，因而更难提取。第三，如果时间序列具有趋势，并且我们使用值域有界的双曲正切激活函数，则外推可能无法奏效。一般而言，对于具有非线性激活函数的 FN 网络，必须非常谨慎地考虑趋势外推，而且在 FN 网络框架内往往没有很好的解决办法。我们得出结论：该方法改善了样本内死亡率曲面建模，但它使未来死亡率的预测问题仍悬而未决，因为外推似乎更加困难。$square.filled.medium$注 7.32. BN 网络的概念也已在精算文献中得到考虑，用于编码地理信息，见 Blier-Wong 等\[39\]。由于地理信息具有天然的空间成分，这些作者提出先使用卷积神经网络对空间信息进行编码，再通过 BN 网络处理学习到的特征。所提出的解码器可以有不同的形式：它可以尝试重构给定位置的整个（空间）邻域，也可以只尝试重构给定位置的站点。

#fig("7.39", [BN 网络（q#sub[1];，q#sub[2];，q#sub[3];）=（20，2，20）：瓶颈激活，展示$Phi \( bold(y)_t \) in bb(R)^2$，对应$t in cal(T)$], [#image("../figures/fig_ch07_7_39.png", width: 100%)])

== 7.6　模型无关工具

我们在本节中收集一些模型无关工具，以帮助我们更好地理解与分析网络及其校准和预测。模型无关工具是不特定于某一模型类型、可用于任意回归模型的技术。这里介绍的大多数方法在 Lorentzen–Mayer \[258\] 的教程中都有很好的阐述。有几种方式可以更好地理解回归模型。首先，我们可以分析变量重要性，它试图回答与 Sect. 5.3 中关于模型验证的 GLM 变量选择工具类似的问题。然而，一般而言，对于此类分析，我们不能依赖任何渐近似然理论。其次，我们可以尝试理解预测模型。对于采用对数连接函数的 GLM，这相当简单，因为系统性效应具有乘性特征。对于网络，这要复杂得多，因为我们允许更为一般的回归函数。我们既可以尝试在全局组合层面理解这些函数（通过对许多保险保单的效应取平均），也可以尝试针对单个保险保单在局部理解这些函数。后者指围绕所选特征值$bold(x) in cal(X)$的局部敏感性，前者指全局模型无关诊断。

=== 7.6.1　变量置换重要性

对于 GLM，我们已经研究了 LRT 和 Wald 检验，它们帮助我们从 GLM 中剔除对手头回归任务贡献不足的特征分量，参见 Sects. 5.3.2 和 5.3.3。这些变量约简技术依赖于渐近似然理论。在这里，我们需要采取不同的做法，只旨在按变量的重要性对其进行排序，类似于 drop1 分析，参见 Listing 5.6。

对于给定的 FN 网络回归模型

#dmath($ bold(x) in cal(X) med mapsto med mu \( bold(x) \) = g^(- 1) chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, $)

我们每次随机化一个分量，并研究目标函数由此产生的变化。更确切地说，对于给定的（学习）数据$cal(L)$，其特征为 x#sub[1];，…，x#sub[n];，我们选择一个特征分量 1 ≤ j ≤ q，并在整个组合 1 ≤ i ≤ n 上随机置换 (x#sub[i,j];)#sub[1≤i≤n];。我们将第 j 个分量被置换后得到的数据记为$cal(L)^(\( j \))$。然后，我们使用同一回归模型 μ，将所得的偏差损失$frak(D) \( cal(L)^(\( j \)) \, mu \)$与原始数据$cal(L)$上的偏差损失$frak(D) \( cal(L) \, mu \)$进行比较。我们称这种方法为变量置换重要性（VPI）。注意，这种置换不仅作用于边际效应，还会扭曲不同特征分量之间的交互效应。

我们在表 5.5 的 Poisson GLM3 模型的 MTPL 索赔频率数据和表 7.9 的 FN 网络回归模型$hat(mu)^(m = 1)$上计算 VPI；我们在本节关于模型无关工具的内容中始终使用这一示例。图 7.40 显示了相对增加

#dmath($ upright("vpi")^(\( j \)) = frac(frak(D) \( cal(L)^(\( j \)) \, mu \) - frak(D) \( cal(L) \, mu \), frak(D) \( cal(L) \, mu \)) \, $)

即每次置换一个特征分量 1 ≤ j ≤ q 时偏差损失的相对增加。

#fig("7.40", [以相对变化 vpi#super[(j)];（1 ≤ j ≤ q）度量的表 5.5 的 Poisson GLM3 模型和表 7.9 的 FN 网络回归模型$hat(mu)^(m = 1)$的 VPI], [#image("../figures/fig_ch07_7_40.png", width: 76%)])

显然，根据这种 VPI 方法，BonusMalus 水平之后是 DrivAge 和 VehBrand，它们是最重要的变量。两个模型在这一点上一致。此后，两个模型之间存在较小的分歧。这些分歧可能（也）由 GLM 中非最优的特征预处理引起，例如，我们必须手动添加交互效应，见 (5.35)。总体而言，这些 VPI 结果与 GLM 经典方法的发现一致，例如见清单 5.6 中的 drop1 表。

值得提及的一点（这也使 VPI 结果不完全可靠）是使用了高度相关的特征分量。在我们的情形中，Density 和 Area 高度相关，见图 13.12。因此，在保持一个分量不变的同时随机置换另一个分量可能没有意义。这个问题也会出现在下文描述的其他方法中。注 7.33（全局代理模型）。还有其他机器学习方法提供不同的变量重要性度量。例如，（二元分裂）分类与回归树（CART）提供了流行的变量重要性度量方法；对于二元分裂 CART，我们参考 Breiman 等\[54\] 和 Denuit 等\[100\]。这些 CART 选择单个特征分量来划分特征空间$cal(X)$，并且通过分析每个特征分量对目标函数总下降的贡献来度量变量重要性。二元分裂 CART 的优点是这可以以可加方式完成。

然后，可以使用二元分裂回归树作为全局代理模型来分析更复杂的回归模型，如 FN 网络。也就是说，我们可以将 CART 拟合到网络回归函数（作为代理模型），然后使用回归树的工具在这个代理回归树模型中分析变量重要性。这里我们不会给出明确示例，因为我们在本文中尚未正式介绍回归树，但这一概念相当直接且易于理解。

=== 7.6.2　部分依赖图

有若干图形工具用于研究特征分量中的个体行为。其中一些工具选取单个保险保单，另一些研究全局组合性质。它们的共同点是都基于边际考虑，即某种投影。

==== 个体条件期望

个体条件期望（ICE）选取单个保险保单（Y#sub[i];, x#sub[i];, v#sub[i];），并令 x#sub[i]; 的特征分量在其整个定义域上变动；我们参考 Goldstein 等\[164\]。与第 7.6.1 节的 VPI 类似，ICE 不考虑特征分量中的共线性，而更像是对单个分量的孤立视图。

在图 7.41 中，我们给出了表 5.5 的模型 Poisson GLM3 和表 7.9 的 FN 网络回归模型$hat(mu)^(m = 1)$对 100 个随机选取的保险保单 x#sub[i]; 的 ICE 图。对于这些随机选取的保险保单，我们让变量 DrivAge 在其定义域 {18, …, 90} 上变化。每种颜色对应一个保险保单 i，且两幅图中的颜色一致。在 GLM 中，我们观察到这些线大致平行，这反映了我们在典范尺度上具有可加回归结构（注意这些图是在典范参数尺度上）。这些线并非完全平行，因为我们在模型 Poisson GLM3 中允许 DrivAge 与 BonusMalus 之间存在交互作用，见 (5.35)。FN 网络的图更难解释。总体而言，两幅图中的水平（颜色）一致，但在 FN 网络图中，当年龄接近 18 时这些线并未递增，原因是我们存在与其他特征分量之间重要的交互作用。特别是，对于接近 18 的年龄，我们不可能有 50% 的 BonusMalus 水平，因此，FN 网络无法在特征空间的这一部分上训练。尽管如此，ICE 图允许这样的特征配置（只需将 FN 网络回归函数外推到可用保险保单集合之外）。这一困难通过仅对 BonusMalus 水平至少为 100% 的保险保单利用同一图而得到证实。在那种情况下，对于较小年龄，当接近 18 岁时这些线是非递减的，从而提供了更合理的解释。我们得出结论：如果特征分量之间存在强依赖和/或交互作用，该方法可能无法提供任何合理的解释。

#fig("7.41", [100 个随机选取的保险保单 x#sub[i]; 的 ICE 图，分别对应（左）模型 Poisson GLM3 与（右）FN 网络$hat(mu)^(m = 1)$，让变量 DrivAge 在其定义域上变化；y 轴采用典范参数尺度。], [#image("../figures/fig_ch07_7_41.png", width: 100%)])

==== 部分依赖图

部分依赖图（PDPs）由 Friedman \[141\] 引入，另见 Zhao–Hastie \[405\]。PDPs 与统计学因果推断中的 do 算子密切相关；关于 do 算子，我们参考 Pearl \[298\] 和 Pearl 等\[299\]。部分依赖图与 do 算子分别通过打破不同特征分量之间的依赖结构而获得。也就是说，我们将特征 x = (x#sub[j];, x#sub[∖j];) 分解为两部分，其中 x#sub[∖j]; 表示除分量 x#sub[j]; 之外的所有特征分量；我们将略微滥用记号，因为在下面的回归函数 x → μ(x) = μ(x#sub[j];, x#sub[∖j];) 中，这些分量需要相应地进行置换。由于通常 x#sub[j]; 与 x#sub[∖j]; 之间存在依赖关系，因而可以由 x#sub[j]; 推断 x#sub[∖j];，反之亦然。PDP 打破了这种推断潜力，从而可以纯粹在 x#sub[j]; 中研究敏感性。特别是，部分依赖剖面是通过以下方式获得的

#eqn("7.67", $ x_j med mapsto med macron(mu)^j \( x_j \) = integral mu \( x_j \, bold(x)_(\\ j) \) med d p \( bold(x)_(\\ j) \) \, $)

其中 p(x#sub[∖j];) 是特征分量 x#sub[∖j]; 的边际（组合）分布。注意，这与条件期望不同，条件期望表示为

#dmath($ x_j med mapsto med mu \( x_j \) = bb(E)_p [mu \( x_j \, bold(x)_(\\ j) \)\| x_j] = integral mu \( x_j \, bold(x)_(\\ j) \) med d p \( bold(x)_(\\ j) \| x_j \) \, $)

后者允许通过条件概率 dp(x#sub[∖j];|x#sub[j];) 由 x#sub[j]; 推断 x#sub[∖j];。

注 7.34（无歧视保险定价）。近期精算文献讨论了无歧视保险定价，其旨在建立一个相对于所谓受保护特征（如性别和族裔）无歧视的定价框架；关于保险中的歧视讨论，我们参考 Guillén \[174\]、Chen 等\[69, 70\]、Lindholm 等\[253\] 以及 Frees–Huang \[136\]。一般而言，问题的一部分还在于，人们往往可以从非受保护特征信息中推断出受保护特征。这被称为间接歧视或代理歧视。Lindholm 等\[253\] 为实现无歧视价格而提出的方案恰好遵循构造 (7.67)，即通过打破由非受保护特征推断受保护特征的链接。

对于我们的组合$cal(L)$，在给定特征 x#sub[1];、…、x#sub[n]; 下的部分依赖剖面，现在只需将组合分布作为 (7.67) 中 p 的经验分布即可得到。也就是说，对于 x 的选定分量 x#sub[j];，我们考虑部分依赖剖面

#dmath($ x_j med mapsto med macron(mu)^j \( x_j \) = 1 / n sum_(i = 1)^n mu \( x_j \, bold(x)_(i \, \\ j) \) = 1 / n sum_(i = 1)^n mu (x_(i \, 0) \, x_(i \, 1) \, dots.h \, x_(i \, j - 1) \, x_j \, x_(i \, j + 1) \, dots.h \, x_(i \, q)) \, $)

因此，我们对组合中的 x#sub[i,∖j];（1 ≤ i ≤ n）上的 ICE 图取平均。

图7.42（左、中）给出了泊松 GLM3 模型和 FN 网络$hat(mu)^(m = 1)$中变量 BonusMalus 与 DrivAge 的 PDP。总体来看，它们看起来是合理的。然而，我们再次面临这样的困难：这些偏依赖剖面考虑了本不应出现在我们保单组合中的特征配置。所有保单中约有 57% 的奖惩等级为 50%，这意味着这些驾驶员在过去几年中没有发生过任何索赔。显然，一名 18 岁的驾驶员不可能处于该奖惩等级，原因很简单：她/他尚不具备连续多年无事故驾驶经验的条件。然而，PDP 并未考虑这一事实，而只是将回归函数外推到特征空间的该部分。因此，驾驶员年龄为 18 岁时的 PDP 是基于 57% 的保单处于 50% 奖惩等级这一情况，因为这对应于排除驾驶员年龄 x#sub[j]; = DrivAge 信息后的经验保单组合分布 p(x#sub[∖j];)。图7.42（右）显示了奖惩等级为 50% 的保单比例。我们观察到，在 28 岁之前（橙色竖直虚线），该比例大致为零，这表明驾驶员需要连续 10 年无事故才能达到最低奖惩等级（从 100% 开始）。我们认为，28 岁以下时该比例并非恒等于零属于数据错误。我们得出结论：这些 PDP 需要非常谨慎地解释，因为保单组合在特征空间上并非均匀分布。在特征空间的部分区域，回归函数 x↦μ(x) 甚至可能没有良好定义，因为某些特征值 x 的组合可能不存在（例如，18 岁且奖惩等级为 50% 的驾驶员，或女子学院中的男生）。

#fig("7.42", [（左）BonusMalus 等级和（中）DrivAge 的 PDP；纵轴为典范参数尺度；（右）按驾驶员年龄划分的奖惩等级为 50% 的保单比例], [#image("../figures/fig_ch07_7_42.png", width: 100%)])

==== 累积局部效应剖面

如前几段所述，PDP 的问题在于没有考虑特征分量之间的依赖关系。累积局部效应（ALE）剖面试图通过仅研究局部特征扰动来考虑这些依赖关系，参见 Apley–Zhu \[13\]。由于我们的回归函数可微，我们给出 ALE 的平滑（基于梯度的）版本。考虑单个特征 x 关于分量 x#sub[j]; 的局部效应，可研究偏导数

#eqn("7.68", $ mu_j \( bold(x) \) = frac(partial mu \( bold(x) \), partial x_j) . $)

分量 j 的平均局部效应由下式得到

#eqn("7.69", $ x_j mapsto Delta_j \( x_j \; mu \) = integral mu_j \( x_j \, bold(x)_(\\ j) \) d p \( bold(x)_(\\ j) \| x_j \) . $)

ALE 将平均局部效应 Δ#sub[j];(⋅) 在其定义域上积分，ALE 剖面定义为

#eqn("7.70", $ x_j mapsto integral_(x_(j_0))^(x_j) Delta_j \( z_j \; mu \) d z_j = integral_(x_(j_0))^(x_j) integral mu_j \( z_j \, bold(x)_(\\ j) \) d p \( bold(x)_(\\ j) \| z_j \) d z_j \, $)

其中$x_(j_0)$为给定的初始化点。PDP 与 ALE 的区别在于，后者正确考虑了 x#sub[j]; 与 x#sub[∖j]; 之间的依赖结构，见（7.69）。

#envblock([代码清单 7.10 通过 keras \[77\] 中 FN 网络的梯度得到局部效应], [
#align(center)[#image("../figures/fig_ch07_x10.png", width: 100%)]
], listing: true)

示例。我们回到 MTPL 索赔频率 FN 网络示例。局部效应 (7.68) 可以直接在 R 库 keras \[77\] 中针对 FN 网络计算，见代码清单 7.10。为此，与代码清单 7.4 相比，我们需要去掉嵌入层，并直接基于学习到的嵌入进行计算。这给出了维度为 q = 7 + 2 + 2 = 11 的输入层，因为我们有两个分类特征已被嵌入到二维欧几里得空间$bb(R)^2$中。然后，我们可以形式上计算 FN 网络关于其输入的梯度，这在代码清单 7.10 的第 11–13 行完成。注意，我们在典范尺度上工作，因为我们在代码清单第 7 行使用了线性激活函数。

余下的是平均 (7.69) 与积分 (7.70)，它们可以按经验方式完成。

#eqn("7.71", $ x_j med mapsto med Delta_j \( x_j \; mu \) = frac(1, \| cal(E) \( x_j \) \|) sum_(i in cal(E) \( x_j \)) mu_j \( bold(x)_i \) \, $)

其中$cal(E) \( x_j \)$表示所有满足 x#sub[i,j]; = x#sub[j]; 的案例 x#sub[i]; 的索引 i（1 ≤ i ≤ n），假设我们拥有离散特征数据观测。注意，这种经验平均顾及了 x 内部的相依性。随后，通过聚合这些局部效应得到（未中心化的）ALE 剖面，即，

#dmath($ x_j med mapsto med tilde(mu)_j \( x_j \) = integral_(x_(j_0))^(x_j) Delta_j \( z_j \; mu \) d z_j \, $)

其中该积分通常在离散意义下理解，因为观测到的特征分量 x#sub[i,j]; 是离散的。通常，这个未中心化的 ALE 剖面仍会按组合平均值进行平移（中心化）。

注 7.35。

#bullist((
[
我们仅对连续特征变量引入了 ALE。对于名义分类特征分量，如何合理地积分平均局部效应 Δ#sub[j];(x#sub[j];;μ) 并不立即明确，通常直接分析这些平均局部效应。
],
[
对于 GLM，如果我们采用典范尺度并在典范连接下工作，则 ALE 相当简单，因为
#dmath($ theta_j \( bold(x) \) = frac(partial theta \( bold(x) \), partial x_j) = beta_j equiv Delta_j \( x_j \; theta \) . $)
对于第 5.3.4 节给出的模型 Poisson GLM3，情况更为复杂，因为我们在 GLM 中按如下方式对交互作用建模，见 (5.34) 和 (5.35)，
#dmath($ &  & \( mono(D r i v A g e) \, mono(B o n u s M a l u s) \)\
 &  & quad mapsto beta_l thin mono(D r i v A g e) + beta_(l + 1) upright("log") \( mono(D r i v A g e) \) + sum_(j = 2)^4 beta_(l + j) \( mono(D r i v A g e) \)^j\
 &  & #h(2em) + beta_(l + 5) mono(B o n u s M a l u s) + beta_(l + 6) med mono(B o n u s M a l u s) dot.op mono(D r i v A g e)\
 &  & #h(2em) + beta_(l + 7) mono(B o n u s M a l u s) dot.op \( mono(D r i v A g e) \)^2 . $)
在这种情况下，尽管我们使用 GLM，但分别对 DrivAge 和 BonusMalus 计算导数时，所得的局部效应会不同，因为我们显式地（手动地）将非线性效应纳入 GLM。
]
,))

图 7.43 给出了变量 BonusMalus 和 DrivAge 的 ALE 剖面。这些剖面的形状可直接与图 7.42 的 PDP 比较（应忽略 y 轴上的尺度，因为其取决于所采用的中心化方式，不过我们仍采用典范尺度）。这两个图之间的主要差异可在变量 DrivAge 的低年龄处观察到。也就是说，ALE 剖面在低年龄处具有不同形状，这是通过仅考虑真实的局部特征配置来顾及特征分量中的相依性。

#fig("7.43", [（左图）BonusMalus 水平和（右图）DrivAge 的 ALE 剖面；y 轴为对数尺度], [#image("../figures/fig_ch07_7_43.png", width: 100%)])

=== 7.6.3　交互强度

接下来我们将讨论成对交互强度。Friedman–Popescu \[143\] 提出了以下提议。粗略地说，在回归函数 x↦μ(x) 中，x 的两个特征分量 x#sub[j]; 与 x#sub[k]; 之间存在交互作用，如果

#eqn("7.72", $ mu_(j \, k) \( bold(x) \) = frac(partial^2 mu \( bold(x) \), partial x_j partial x_k) med eq.not med 0 . $)

这意味着回归函数 μ(x) 在 x#sub[j]; 方向上的变化幅度取决于 x#sub[k]; 的当前值。若不存在这种交互作用，我们可以将回归函数 μ(x) 加性分解为两个独立项。于是这可写为 μ(x) = μ#sub[∖j];(x#sub[∖j];) + μ#sub[∖k];(x#sub[∖k];)。这一动机现被应用于 (7.67) 中给出的 PDP 剖面。我们通过将 PDP 剖面$x_j mapsto macron(mu)^j \( x_j \)$和$x_k mapsto macron(mu)^k \( x_k \)$在组合取值 x#sub[i];（1 ≤ i ≤ n）上进行中心化，定义 PDP 剖面的中心化版本 x#sub[j];↦μ̆#super[j];(x#sub[j];) 与 x#sub[k];↦μ̆#super[k];(x#sub[k];)。接下来，我们考虑 (x#sub[j];, x#sub[k];) 的类似二维版本。令 (x#sub[j];, x#sub[k];)↦μ̆#super[j, k];(x#sub[j];, x#sub[k];) 为二维 PDP 剖面$\( x_j \, x_k \) mapsto macron(mu)^(j \, k) \( x_j \, x_k \)$的中心化版本。

Friedman 的 H 统计量度量分量 x#sub[j]; 与 x#sub[k]; 之间的成对交互强度，其定义为

#eqn("7.73", $ H_(j \, k)^2 = frac(sum_(i = 1)^n (breve(mu)^(j \, k) \( x_(i \, j) \, x_(i \, k) \) - breve(mu)^j \( x_(i \, j) \) - breve(mu)^k \( x_(i \, k) \))^2, sum_(i = 1)^n breve(mu)^(j \, k) \( x_(i \, j) \, x_(i \, k) \)^2) \, $)

我们参考 Friedman–Popescu \[143\] 中的公式 (44)。虽然$H_(j \, k)^2$度量联合交互效应的比例，因为我们用联合效应$sum_(i = 1)^n breve(mu)^(j \, k) \( x_(i \, j) \, x_(i \, k) \)^2$的变异性进行归一化，有时也通过对 (7.73) 的分子取平方根来考虑绝对度量。当然，这可扩展到三个分量等的交互作用，参见 Friedman–Popescu \[143\]。

此处我们不给示例，因为在 FN 网络建模中，若存在许多具有许多水平的特征分量，计算 Friedman 的 H 统计量可能在计算上要求很高。

=== 7.6.4　局部模型无关方法

上述诸如 PDP 和 ALE 剖面的方法一直在分析回归函数的全局行为。我们简要提及一些描述回归结果局部敏感性与解释性的工具。

可能最流行的方法是 Ribeiro 等\[311\] 提出的局部可解释模型无关解释（LIME）。该方法通过扰动给定特征 x，局部地分析其期望响应。简言之，其思想是为所选特征 x 选择一个环境$cal(E) \( bold(x) \) subset cal(X)$，并在该环境$bold(x)' in cal(E) \( bold(x) \)$中研究回归函数 x ′↦μ(x ′)。这是通过在该环境$cal(E) \( bold(x) \)$上对 μ 拟合一个（简单得多的）替代模型来实现的。若环境较小，通常选择线性回归模型。这便允许使用较简单的替代模型局部地解释回归函数 μ(⋅)，并且若我们具有高维特征空间，则该线性回归会辅以 LASSO 正则化，以仅选择最重要的特征分量。

文献中考虑的第二种方法是 Shapley 加性解释（SHAP）。SHAP 基于 Shapley 值\[335\]，Shapley 值是一种在合作博弈中向参与者分配收益的方法，其中一组个体参与者共同促成潜在成功。Shapley 值在可加性和公平性要求下解决这一分配问题。这一概念可以转化为分析 x 的各个特征分量如何对给定案例的总预测 μ(x) 作出贡献。Shapley 值使人能够以上述可加且公平的方式进行这种贡献分析，参见 Lundberg–Lee \[261\]。SHAP 值的计算在组合上要求很高，因此已提出若干近似方法，其中许多各有其注意事项，我们参见 Aas 等\[1\]。我们将不再进一步考虑这些方法，而参考相关文献。

=== 7.6.5　以分位数为条件的边际归因

上述模型无关工具主要研究期望响应 μ(x) 关于 x 的特征分量的敏感性。通过考虑偏导数 (7.68) 来计算局部效应，这一点变得明显。或者，我们可以尝试理解 x 的特征分量如何对给定响应 μ(x) 作出贡献，参见 Ancona 等\[12\]；本节遵循 Merz 等\[273\]。响应 μ(x) 关于输入分量 j 的边际归因可通过方向导数来研究

#eqn("7.74", $ x_j med mapsto med x_j mu_j \( bold(x) \) med = med x_j frac(partial mu \( bold(x) \), partial x_j) . $)

这首先由 Shrikumar 等\[340\] 向数据科学界提出。其基本含义是，我们用沿向量的方向导数替换偏导数 μ#sub[j];(x)

#dmath($ lim_(epsilon.alt arrow.r 0) frac(mu \( bold(x) + epsilon.alt x_j bold(e)_j \) - mu \( bold(x) \), epsilon.alt) = lim_(epsilon.alt arrow.r 0) frac(mu (\( 1 \, x_1 \, dots.h \, x_(j - 1) \, \( 1 + epsilon.alt \) x_j \, x_(j + 1) \, dots.h \, x_q \)^top) - mu \( bold(x) \), epsilon.alt) = x_j mu_j \( bold(x) \) \, $)

其中 e#sub[j]; 是$bb(R)^(q + 1)$中的第 (j + 1) 个基向量（索引 j = 0 对应于截距分量 x#sub[0]; = 1）。

我们首先回顾 Hong \[189\] 和 Tsanakas–Millossovich \[355\] 在风险度量背景下的敏感性分析。假设特征具有组合分布 X ∼ p。这描述了从由 p 描述的组合中随机选取一份保险保单 X = x。整个组合的平均价格则由下式给出

#dmath($ mu = bb(E)_p \[ mu \( bold(X) \) \] = integral mu \( bold(x) \) d p \( bold(x) \) . $)

这里，我们隐含地将$mu \( bold(X) \) = bb(E) \[ Y \| bold(X) \]$解释为响应 Y 的价格，尽管本节不需要响应分布。假设 μ(X) 具有连续分布函数 F#sub[μ(X)];；并且我们在这些考虑中省略截距分量 X#sub[0]; = x#sub[0]; = 1（但在回归模型中仍保留它）。这意味着 U#sub[μ(X)]; = F#sub[μ(X)];(μ(X)) 在\[0, 1\] 上均匀分布。在\[0, 1\] 上选择密度 ζ 会给我们一个概率扭曲 ζ(U#sub[μ(X)];)，因为我们有归一化

#dmath($ bb(E)_p [zeta \( U_(mu \( bold(X) \)) \)] = integral_0^1 zeta \( u \) d u = 1 . $)

这使我们能够以 Radon–Nikodým 导数的意义定义扭曲组合价格，即，我们将扭曲组合价格设为

#dmath($ 𝜚 \( mu \( bold(X) \) \; zeta \) = bb(E)_p [mu \( bold(X) \) zeta \( U_(mu \( bold(X) \)) \)] . $)

该泛函 ϱ(μ(X);ζ) 是所谓的扭曲风险度量。我们的目标是研究该扭曲风险度量对 X 各分量的敏感性。假设对所有 1 ≤ j ≤ q，以下方向导数存在

#dmath($ S_j \( mu \; zeta \) = frac(partial, partial epsilon.alt) cal(Q) (mu (\( 1 \, X_1 \, dots.h \, X_(j - 1) \, \( 1 + epsilon.alt \) X_j \, X_(j + 1) \, dots.h \, X_q \)^top) \; zeta)\|_(epsilon.alt = 0) . $)

S#sub[j];(μ;ζ) 可用于描述回归函数 X↦μ(X) 对特征分量 X#sub[j]; 的敏感性。在不同的假设条件下，Hong \[189\] 与 Tsanakas–Millossovich \[355\] 证明了以下恒等式

#dmath($ S_j \( mu \; zeta \) = bb(E)_p [X_j mu_j \( bold(X) \) zeta \( U_(mu \( bold(X) \)) \)] \, $)

右侧恰好使用了边际归因 (7.74)。我们仍可自由选择\[0, 1\] 上的密度 ζ，这使我们能够研究不同扭曲风险度量的敏感性。对于\[0, 1\] 上的均匀分布 ζ ≡ 1，我们直接得到平均（最佳估计）价格及其平均边际归因

#dmath($ 𝜚 \( mu \( bold(X) \) \; zeta equiv 1 \) = bb(E)_p \[ mu \( bold(X) \) \] = mu #h(2em) upright(" 且 ") #h(2em) S_j \( mu \; zeta equiv 1 \) = bb(E)_p \[ X_j mu_j \( bold(X) \) \] . $)

若我们希望考虑分位数风险度量，即风险价值（VaR），则对密度 ζ 选择 Dirac 测度。也就是说，在 α ∈ (0, 1) 处选择质量为 1 的点测度，即密度 ζ 集中在单点 α。在这种情况下，事件 {F#sub[μ(X)];(μ(X)) = U#sub[μ(X)]; = α} 的概率为 1，因此我们得到 α-分位数

#dmath($ 𝜚 \( mu \( bold(X) \) \; alpha \) = F_(mu \( bold(X) \))^(- 1) \( alpha \) \, $)

以及对于 1 ≤ j ≤ q 的相应敏感性

#eqn("7.75", $ S_j \( mu \; alpha \) med = med bb(E)_p [X_j mu_j \( bold(X) \) \|mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)] . $)

注 7.36。

#bullist((
[
本节引言中，我们假设 μ(X) 具有连续分布函数。这强调该敏感性分析最适合连续特征分量。分类和离散特征分量可以嵌入欧几里得空间，例如使用嵌入层，随后可将其视为连续变量。
],
[
敏感性 (7.75) 体现了局部组合结构，因为它们是相对于 p 计算的。
],
[
在实际应用中，我们将使用由 (x#sub[i];)#sub[1≤i≤n]; 提供的 p 的经验组合分布。这给出了 (7.75) 的经验近似，特别地，将需要为条件概率的评估选择带宽，条件于事件${ mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \) }$。这通过与代码清单 7.8 类似的局部平滑器完成。
]
,))

类比 Merz 等\[273\]，我们赋予敏感性 (7.75) 另一种解释，这使我们能够进一步展开该公式。我们有一阶 Taylor 展开

#dmath($ mu \( bold(x) + bold(epsilon.alt) \) = mu \( bold(x) \) + \( nabla_(bold(x)) mu \( bold(x) \) \)^top bold(epsilon.alt) + o \( parallel bold(epsilon.alt) parallel_2 \) #h(2em) upright("对所有 ") parallel bold(epsilon.alt) parallel_2 arrow.r 0 . $)

显然，这是关于 x 的局部近似。令 𝜖 = −x，我们得到（可能较为粗糙的）近似

#dmath($ mu \( bold(0) \) approx mu \( bold(x) \) - \( nabla_(bold(x)) mu \( bold(x) \) \)^top bold(x) . $)

通过将梯度项移至另一侧，利用 (7.75) 并进行条件平均，我们得到一阶边际归因

#eqn("7.76", $ F_(mu \( bold(X) \))^(- 1) \( alpha \) = bb(E)_p [mu (bold(X)) \|mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)] med approx med mu (bold(0)) + sum_(j = 1)^q S_j \( mu \; alpha \) . $)

因此，灵敏度 S#sub[j];(μ;α) 给出了 μ(X) 的分位数$F_(mu \( bold(X) \))^(- 1) \( alpha \)$的一阶描述。我们将这种方法称为基于分位数条件化的边际归因（MACQ），因为它展示了 X 的分量 X#sub[j]; 如何对给定的分位数水平作出贡献。

例 7.37（线性回归的 MACQ）。最简单的情形是线性回归情形，因为一阶边际归因 (7.76) 在此情形下是精确的。考虑具有回归参数$bold(beta) in bb(R)^(q + 1)$的线性回归函数

#dmath($ bold(x) med mapsto med mu \( bold(x) \) = chevron.l bold(beta) \, bold(x) chevron.r = beta_0 + sum_(j = 1)^q beta_j x_j . $)

对于固定的 α ∈ (0, 1)，一阶边际归因由下式给出

#eqn("7.77", $ F_(mu \( bold(X) \))^(- 1) \( alpha \) & = & mu (bold(0)) + sum_(j = 1)^q S_j \( mu \; alpha \)\
 & = & beta_0 + sum_(j = 1)^q beta_j bb(E)_p [X_j \|mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)] . $)

也就是说，我们将特征分量 X#sub[j]; 替换为它们在 (7.77) 中给定分位数水平$F_(mu \( bold(X) \))^(- 1) \( alpha \)$上的期望贡献。我们将这一解释与 ALE 剖面 (7.70) 进行比较。设定初始值$x_(j_0) = 0$，线性回归模型的 ALE 剖面由下式给出

#dmath($ x_j mapsto integral_0^(x_j) Delta_j \( z_j \) d z_j = beta_j x_j . $)

这是线性回归函数在分量 x#sub[j]; 上的灵敏度，而 (7.77) 描述了每个特征分量对期望响应水平 μ(x) 的贡献，特别地，$bb(E)_p \[ X_j \| mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \) \]$描述了给定分位数水平上分量 j 中的平均特征值。$square.filled.medium$

自然的下一步是将一阶归因展开到二阶。这使我们能够考虑交互项。考虑二阶泰勒展开

#dmath($ mu \( bold(x) + bold(epsilon.alt) \) = mu \( bold(x) \) + \( nabla_(bold(x)) mu \( bold(x) \) \)^top bold(epsilon.alt) + 1 / 2 bold(epsilon.alt)^top nabla_(bold(x))^2 mu \( bold(x) \) bold(epsilon.alt) + o \( parallel bold(epsilon.alt) parallel_2^2 \) #h(2em) upright("对所有 ") parallel bold(epsilon.alt) parallel_2 arrow.r 0 . $)

与 (7.76) 类似，设定 𝜖 = −x，这给出了二阶边际归因

#eqn("7.78", $ F_(mu \( bold(X) \))^(- 1) \( alpha \) & approx & mu (bold(0)) + sum_(j = 1)^q S_j \( mu \; alpha \) - 1 / 2 sum_(j \, k = 1)^q T_(j \, k) \( mu \; alpha \) \
 & = & mu (bold(0)) + sum_(j = 1)^q (S_j \( mu \; alpha \) - 1 / 2 T_(j \, j) \( mu \; alpha \)) - sum_(1 lt.eq j < k lt.eq q) T_(j \, k) \( mu \; alpha \) \, $)

其中对于 1 ≤ j, k ≤ q，我们定义$mu_(j \, k) \( bold(x) \) = partial_(x_j) partial_(x_k) mu \( bold(x) \)$，见 (7.72)，并且

#eqn("7.79", $ T_(j \, k) \( mu \; alpha \) = bb(E)_p [X_j X_k mu_(j \, k) \( bold(X) \) \|mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)] . $)

注 7.38。

#bullist((
[
(7.78) 的第一行将一阶归因与二阶归因分开，第二行则按单个分量 j 的归因与交互归因 j ≠ k 进行拆分。
],
[
一阶归因 (7.75) 的动机来自考虑 VaR 失真风险测度的方向导数。遗憾的是，二阶考虑没有简单的等价动机，因为二阶方向导数要复杂得多，即使在线性情形下也是如此，我们参见 Gourieroux 等\[167\] 中的性质 1。
],
[
有趣的是，我们可以通过针对给定的回归函数 μ(⋅) 进行分析，来精确评估近似 (7.78) 的准确性
#eqn("7.80", $ sup_(alpha in \( 0 \, 1 \)) lr(|F_(mu \( bold(X) \))^(- 1) \( alpha \) - mu (bold(0)) - sum_(j = 1)^q S_j \( mu \; alpha \) + 1 / 2 sum_(j \, k = 1)^q T_(j \, k) \( mu \; alpha \)|) . $)
直观上，为了获得一致良好的近似，原点 0 应在特征分布 X ∼ p 中以某种方式居中。这将在下文研究。
]
,))

上文我们隐含假设 0 是一个合适的参考点，使近似误差 (7.80) 较小。对于前馈神经网络（FN）拟合，我们通常要么使用 MinMaxScaler (7.29) 对特征进行归一化，要么根据 (7.30) 对 (x#sub[i];)#sub[1≤i≤n]; 的各分量进行中心化和归一化。也就是说，选择参考点是为了使梯度下降拟合高效运行。然而，对于研究二阶归因而言，这可能并非最优参考点。因此，我们更详细地分析这一问题，并且下述重参数化仍可在模型拟合之后进行。

若我们选择任意平移$bold(a) in bb(R)^q$，则可在上述二阶泰勒展开中令 𝜖 = a − x，从而得到另一种二阶边际归因表示

#eqn("7.81", $ F_(mu \( bold(X) \))^(- 1) \( alpha \) & approx mu \( bold(a) \) - bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x)) mu \( bold(X) \) mid(bar.v) mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)]\
 & quad - 1 / 2 bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x))^2 mu \( bold(X) \) \( bold(a) - bold(X) \) mid(bar.v) mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha \)] . $)

本质上，这意味着我们对特征分布 p 进行平移，即考虑平移后的随机向量 X#super[a]; = X − a，并同时设 μ#super[a];(⋅) = μ(a + ⋅)，因此，这无非是说我们对特征进行了不同的预处理。鉴于近似 (7.81)，我们现在可以选择一个使二阶边际归因尽可能精确的参考点$bold(a) in bb(R)^q$。对于离散分位数网格 0 \< α#sub[1]; \< … \< α#sub[L]; \< 1，定义事件$cal(A)_l = { mu \( bold(X) \) = F_(mu \( bold(X) \))^(- 1) \( alpha_l \) }$。我们定义目标函数

#eqn("7.82", $ bold(a) mapsto G \( bold(a) \; mu \) & = sum_(l = 1)^L \(F_(mu \( bold(X) \))^(- 1) \( alpha_l \) - mu \( bold(a) \) + bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x)) mu \( bold(X) \) divides cal(A)_l]\
 & #h(2em) + 1 / 2 bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x))^2 mu \( bold(X) \) \( bold(a) - bold(X) \)^top divides cal(A)_l]\)^2 . $)

使该目标函数 G(a;μ) 关于 a 取得较小值，将为我们针对所选分位数水平 (α#sub[l];)#sub[1≤l≤L]; 提供良好的参考点；这正是 Merz 等人\[273\] 提出的 MACQ 方案。通过应用梯度下降算法可以找到局部极小值

#dmath($ bold(a)^(\( t \)) med mapsto med bold(a)^(\( t + 1 \)) = bold(a)^(\( t \)) - delta_(t + 1) nabla_(bold(a)) G \( bold(a)^(\( t \)) \; mu \) \, $)

采用调节学习率 δ#sub[t+1]; \> 0。G 关于 a 的梯度由下式给出

#dmath($ nabla_(bold(a)) G \( bold(a) \; mu \) & = 2 sum_(l = 1)^L \(F_(mu \( bold(X) \))^(- 1) \( alpha_l \) - mu \( bold(a) \) + bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x)) mu \( bold(X) \) divides cal(A)_l]\
 & #h(2em) + 1 / 2 bb(E)_p [\( bold(a) - bold(X) \)^top nabla_(bold(x))^2 mu \( bold(X) \) \( bold(a) - bold(X) \)^top divides cal(A)_l]\)\
 & quad times \(- nabla_(bold(a)) mu \( bold(a) \) + bb(E)_p [nabla_(bold(x)) mu \( bold(X) \) divides cal(A)_l]\
 & #h(2em) - bb(E)_p [bold(X)^top nabla_(bold(x))^2 mu \( bold(X) \) divides cal(A)_l] + 1 / 2 bold(a)^top bb(E)_p [nabla_(bold(x))^2 mu \( bold(X) \) divides cal(A)_l]\) . $)

所有后续考虑和解释均针对最优参考点$bold(a) in bb(R)^q$进行，该参考点通过在所选分位数网格上最小化目标函数 (7.82) 得到。从数学上说，这一最优选择不失一般性（w.l.o.g.），因为特征空间$cal(X)$的坐标系原点 0 是任意的，任何其他原点都可通过平移选取，见公式 (7.81) 及后续讨论。然而，对于解释而言，参考点 a 的选择很重要，因为方向导数 X#sub[j]; μ#sub[j];(X) 可能很小，这既可能是因为 X#sub[j]; 很小，也可能是因为 μ#sub[j];(X) 很小。X#sub[j]; 很小意味着该特征值接近所选参考点。

例7.39（MACQ分析）。我们使用深度为 d = 3、具有 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元的 FN 网络回归模型，重新审视 MTPL 索赔频率示例。重要的是，我们在 FN 层中使用双曲正切作为激活函数，这使回归函数具有光滑性。图7.40显示了该拟合模型的 VPI 图。显然，变量 BonusMalus 在该预测模型中起最重要的作用。注意，VPI 图并未恰当考虑特征中的相依结构，因为它每次独立置换一个特征分量。本示例的目的是通过进行 MACQ 分析 (7.78) 来确定变量重要性。

图7.44（左）显示了拟合典范参数 θ(x#sub[i];) 的经验密度，1 ≤ i ≤ n；本示例中的所有图均指典范尺度。然后我们最小化目标函数 (7.82)，这为我们提供最优参考点$bold(a) in bb(R)^q$；我们选择等距分位数网格 1% \< 2% \< … \< 99%，并且 ∇#sub[a]; G(a;μ) 中的所有条件期望均通过与 Listing 7.8 相似的局部平滑器进行经验近似。图7.44（右）给出了关于该参考点的所得边际归因。橙线显示一阶边际归因 (7.76)，红线显示二阶边际归因 (7.78)。青线从二阶边际归因中去掉交互项 T#sub[j,k];(μ;α)，j ≠ k。从青色阴影区域可以看出交互项的重要性。我们注意到，对于所选参考点 a，二阶边际归因（红线）与真实经验分位数（黑点）相当吻合。

#fig("7.44", [（左）拟合典范参数 θ(x#sub[i];) 的经验密度，1 ≤ i ≤ n；（右）一阶和二阶边际归因], [#image("../figures/fig_ch07_7_44.png", width: 100%)])

图7.45左侧给出了各分量 1 ≤ j ≤ q 的二阶边际归因$S_j \( mu \; alpha \) - 1 / 2 T_(j \, j) \( mu \; alpha \)$，右侧给出了交互项$- 1 / 2 T_(j \, k) \( mu \; alpha \)$，j ≠ k。我们确定以下分量为重要分量：BonusMalus、DrivAge、VehGas、VehBrand 和 Region；这些分量表现出与等于0显著不同的行为，即这些分量偏离参考点 a。这些分量还具有主要交互作用，这些交互作用对高于80%水平的分位数有贡献。

#fig("7.45", [（左）排除交互项后的二阶边际归因$S_j \( mu \; alpha \) - 1 / 2 T_(j \, j) \( mu \; alpha \)$；（右）交互项$- 1 / 2 T_(j \, k) \( mu \; alpha \)$，j ≠ k], [#image("../figures/fig_ch07_7_45.png", width: 100%)])

如果将交互项分配到对应的分量 1 ≤ j ≤ q，便得到二阶边际归因$S_j \( mu \; alpha \) - 1 / 2 sum_(k = 1)^q T_(j \, k) \( mu \; alpha \)$。这些归因见图 7.46（左图），水平 α ∈{20%, 40%, 60%, 80%} 处的分位数切片见图 7.46（右图）。这些图展示了不同分位数水平上的变量重要性（并考虑了特征内的依赖性）。特别地，我们识别出区分给定分位数水平与参考水平 θ(a) 的主要变量，即图 7.46（右图）应理解为相对于所选参考水平的相对差异。我们再次看到，BonusMalus 是主要驱动因素，但其他变量也对高分位数水平的区分有所贡献。

#fig("7.46", [（左图）包含交互项的二阶边际归因$S_j \( mu \; alpha \) - 1 / 2 sum_(k = 1)^q T_(j \, k) \( mu \; alpha \)$，以及（右图）分位数水平 α ∈{20%, 40%, 60%, 80%} 处的切片], [#image("../figures/fig_ch07_7_46.png", width: 100%)])

图 7.47 展示了针对特征分量 j = BonusMalus、DrivAge、VehGas、VehBrand 的 1’000 个随机选取个案 x#sub[i]; 的个体归因 x#sub[i,j]; μ#sub[j];(x#sub[i];)；颜色表示各个汽车驾驶人 i 的相应特征值 x#sub[i,j];，黑色实线对应于排除交互项的$S_j \( mu \; alpha \) - 1 / 2 T_(j \, j) \( mu \; alpha \)$（黑色虚线为围绕黑色实线的一个经验标准差）。聚焦于变量 BonusMalus，我们观察到较低分位数几乎完全由处于最低奖惩等级的保单主导。奖惩等级 70–80 提供的敏感性很小（集中在零线附近），因为参考点 a 反映了这些奖惩等级；最后，较大分位数由高奖惩等级（红点）主导。

#fig("7.47", [针对 j = BonusMalus、DrivAge、VehGas、VehBrand 的 1’000 个随机选取个案 x#sub[i]; 的个体归因 x#sub[i,j]; μ#sub[j];(x#sub[i];)；各图的 y 轴尺度不同], [#image("../figures/fig_ch07_7_47.png", width: 76%)])

变量 DrivAge 的图可作类似解释。参考点 a 接近年轻驾驶人，因此年轻驾驶人集中在零线附近。在低分位数水平，较高年龄对较低的期望频率有正向贡献，而这些年龄在较高分位数水平具有不利影响（应结合其奖惩等级加以考虑）。图中还观察到少数离群点，例如，我们可以识别出一名年龄为 20 岁且处于 20% 分位数水平的驾驶人。对该驾驶人的进一步检查会使人对数据是否正确产生一些疑问，因为该驾驶人的奖惩等级为 68%（从技术上讲本不应可能），且其风险暴露为 2 天。显然，该保单需要进一步调查。

VehGas 的图表明，所选参考水平 θ(a) 更接近柴油燃料汽车，因为红点在零线附近的波动较小；在梯度下降算法的不同运行中（使用不同种子），这一顺序一直在变化（因为它取决于参考点 a）。我们略去对变量 VehBrand 的详细分析。 $square.filled.medium$

== 7.7　实验：拟合网络的分析

上一节中，我们研究了一些模型无关工具，它们可用于任何（可微）回归模型。本节给出一些网络特定的图。为简单起见，我们选择一个具体示例，即表 7.9 中的 FN 网络。我们首先分析不同 FN 层中学习到的表示，这与第 7.1 节的介绍相关。

对于任何 FN 层 1 ≤ m ≤ d，我们可以研究学习到的表示 z#super[(m:1)];(x)。对于图 7.48，我们随机选择 1’000 份保险保单 x#sub[i];，圆点表示这些保险保单在相应 FN 层中神经元 j = 4（x 轴）和 j = 9（y 轴）的激活值。这些神经元激活值位于区间 (−1, 1) 内，因为我们对 ϕ 使用双曲正切激活函数。颜色刻度显示所选保单的所得估计频率$hat(mu) \( bold(x)_i \)$。我们观察到，各层（随着网络深度增加）越来越将低频保单（浅蓝绿色）与高频保单（红色）分开。这里得到的是相当典型的图景，不过，第 3 个 FN 层中的这种稀疏性并非对每个神经元 1 ≤ j ≤ q#sub[d]; 都成立。

#fig("7.48", [三个 FN 层 m = 1, 2, 3（左、中、右）中相应神经元 j = 4, 9 的观测激活值；颜色图例显示估计频率$hat(mu) \( bold(x)_i \)$], [#image("../figures/fig_ch07_7_48.png", width: 100%)])

在高维 FN 架构中，分析每个单独神经元上学到的表示会很困难，但至少可以尝试理解学到的主效应。为此，一方面，我们可以关注重要特征分量，参见例如第 7.6.1 节；另一方面，我们可以尝试在每个 FN 层中使用 PCA 研究学到的主效应，参见第 7.5.3 节。图 7.49 显示了三个 FN 层 1 ≤ m ≤ d = 3 中每一层的奇异值$lambda_1 gt.eq lambda_2 gt.eq dots.h gt.eq lambda_(q_m) > 0$；在应用 SVD 之前，我们将神经元激活中心化为均值为零。这些图支持了先前的说法，即各层正越来越将高频保单与低频保单分开。肘部准则表明，第一个 FN 层有 8 个重要主成分（共 20 个），第二个 FN 层有 3 个（共 15 个），第三个 FN 层有 1 个（共 10 个）。这也反映在图 7.48 中，我们看到神经元激活中的集中程度越来越高。需要注意的是，所选的 FN 网络校准$hat(mu)$在梯度下降拟合过程中不涉及任何 drop-out 层，参见第 7.4.1 节。drop-out 层可防止单个神经元针对特定任务过度训练。因此，在存在 drop-out 时，我们会得到一个在所有神经元之间更均衡的网络校准，因为如果一个神经元被丢弃，剩余神经元的组合必须能够接管被丢弃神经元的任务。这会导致更低的稀疏性，并使奇异值的大小更相近。

#fig("7.49", [FN 层 1 ≤ m ≤ d = 3 中的奇异值$lambda_1 gt.eq lambda_2 gt.eq dots.h gt.eq lambda_(q_m) > 0$], [#image("../figures/fig_ch07_7_49.png", width: 100%)])

在图 7.50 中，我们分析每个 FN 层中的前两个主成分，因此，它们是在三个 FN 层中每一层对应于两个最大奇异值（λ#sub[1];、λ#sub[2];）的两个主成分。第一行显示 1’000 个随机选取的保单 x#sub[i]; 的输入变量 (BonusMalus, DrivAge) ∈ \[50, 125\] × \[18, 90\]；根据 VPI 分析，它们是最重要的两个特征分量。三列均显示相同数据，但采用不同的颜色标度：（左列）给出颜色标度$hat(mu)$，（中列）给出颜色标度 BonusMalus，（右列）给出颜色标度 DrivAge。这些颜色标度也适用于其他行。第二行显示第 1 个 FN 层中的前两个主成分，第三行显示第 2 个 FN 层中的前两个主成分，最后一行显示第 3 个 FN 层中的前两个主成分。聚焦于第一列，我们观察到各层在第一主成分中越来越明显地对高频保单和低频保单进行聚类。这不足为奇地导致相对于奖惩等级形成相当清晰的分割，这一点可从图 7.50 的第二列得到验证。对于驾驶员年龄变量，这种清晰的分割在各层之间逐渐消失，参见图 7.50 的第三列，这表明变量 DrivAge 并非单调地影响索赔频率，并且它与变量 BonusMalus 存在交互作用。

#fig("7.50", [（第一行）输入变量（BonusMalus、DrivAge），（第二至第四行）FN 层 m = 1、2、3 中的前两个主成分；（左图）给出估计频率$hat(mu)$的颜色标尺，（中图）给出 BonusMalus 的颜色标尺，（右图）给出 DrivAge 的颜色标尺], [#image("../figures/fig_ch07_7_50.png", height: 12.8cm)])

图 7.51 展示了不同输入的二阶边际归因（7.78）。左图展示关于原始输入 x#sub[i]; 的图，中图展示关于第一 FN 层中学习到的表示$bold(z)^(\( 1 : 1 \)) \( bold(x)_i \) in bb(R)^(q_1)$的图，右图展示关于第二 FN 层中学习到的表示$bold(z)^(\( 2 : 1 \)) \( bold(x)_i \) in bb(R)^(q_2)$的图。我们按如下方式解释这些图：FN 网络通过使图更加平滑并减小神经元之间的交互，经由 FN 层解耦不同效应。注意，最后 FN 层中学习到的表示$bold(z)^(\( 3 : 1 \)) \( bold(x)_i \) in bb(R)^(q_3)$进入输出层的经典 GLM，该模型的典范预测变量中没有任何交互（因为它在典范尺度上是可加的），因此与例 7.37 的线性回归属于同一类型。在采用对数连接函数的泊松模型中，GLM 中的交互只能为乘性类型。因此，网络（以自动化方式）对输入 x#sub[i]; 进行特征工程，使得最后 FN 层中学习到的表示 z#super[(d:1)];(x#sub[i];) 恰好处于这种 GLM 结构中。图 7.51（右图）中较小的交互部分验证了这一点。至此结束关于模型无关工具的这一部分。

#fig("7.51", [二阶边际归因：（左图）关于输入层$bold(x) in bb(R)^(q_0)$，（中图）关于第一 FN 层$bold(z)^(\( 1 : 1 \)) \( bold(x) \) in bb(R)^(q_1)$，（右图）关于第二 FN 层$bold(z)^(\( 2 : 1 \)) \( bold(x) \) in bb(R)^(q_2)$], [#image("../figures/fig_ch07_7_51.png", width: 100%)])
