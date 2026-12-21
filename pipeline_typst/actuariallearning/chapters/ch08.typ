#import "../template.typ": *

= 第 8 章　循环神经网络

第7章讨论了全连接前馈神经网络（FN网络）。前馈意味着信息沿有向无环路径从输入层传递到输出层。一个自然的扩展是允许这些网络具有循环。在这种情况下，我们称该架构为循环神经网络（RN网络）。RN网络架构对时间序列建模特别有用。关于时间序列数据的讨论也与第5.8.1节关于纵向数据和面板数据的讨论相联系。RN网络于20世纪80年代被提出，两种最流行的RN网络架构是由Hochreiter–Schmidhuber \[188\]提出的长短期记忆（LSTM）架构和由Cho等人\[76\]提出的门控循环单元（GRU）架构。本章将详细描述这两种架构。

== 8.1　循环神经网络的动机

我们从提供回归函数的深度FN网络出发，见(7.2)–(7.3)，

#eqn("8.1", $ bold(x) med mapsto med mu \( bold(x) \) = g^(- 1) chevron.l bold(beta) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, $)

其中 z#super[(d:1)]; 是由 d 个 FN 层 z#super[(m)];（1 ≤ m ≤ d）构成的复合，连接函数为 g，输出参数为$bold(beta) in bb(R)^(q_d + 1)$。原则上，我们可以直接使用这种 FN 网络架构进行时间序列预测。这里我们解释为什么这不是处理时间序列数据的最佳选择。

假设我们希望基于时间序列信息 x#sub[0];, x#sub[1];, …, x#sub[T];，在时间 T ≥ 0 预测随机变量 Y#sub[T+1];。假设该信息在时间 T 可用于预测响应 Y#sub[T+1];。过去的响应信息 Y#sub[t];（1 ≤ t ≤ T）通常包含在 x#sub[t]; 中。#footnote[更数学地说，我们假设在概率空间$\( Omega \, cal(A) \, bb(P) \)$上有一个滤子$\( cal(A)_t \)_(t gt.eq 0)$。基本假设是，两个序列 (x#sub[t];)#sub[t]; 和 (Y#sub[t];)#sub[t]; 都是$\( cal(A)_t \)_t$-适应的，并且我们旨在基于信息$cal(A)_T$预测 Y#sub[T+1];。在上述情形中，该信息$cal(A)_T$由 x#sub[0];、x#sub[1];、…、x#sub[T]; 生成，其中 x#sub[t]; 通常包含观测 Y#sub[t];。我们也可以将 x#sub[t]; 中的时间索引平移一个时间单位，在这种情况下，我们假设 (x#sub[t];)#sub[t]; 关于滤子$\( cal(A)_t \)_t$是可料的。我们不考虑这种时间索引的平移，因为它只会使记号不必要地更加复杂，但通过将相应信息纳入特征，结果保持不变。] 使用上述 FN 网络架构，我们可以直接尝试基于这些过去信息预测 Y#sub[T+1];。因此，我们定义特征信息 x#sub[0:T]; = (x#sub[0];, …, x#sub[T];)，并旨在设计一个 FN 网络 (8.1) 来建模

#dmath($ bold(x)_(0 : T) med mapsto med mu_T \( bold(x)_(0 : T) \) = bb(E) \[ Y_(T + 1) \| bold(x)_(0 : T) \] = bb(E) \[ Y_(T + 1) \| bold(x)_0 \, dots.h \, bold(x)_T \] . $)

原则上我们可以采用这种方法，但它有几个严重缺点。显然，特征向量 x#sub[0:T]; 的长度依赖于时间 T，即它会随着每个时间步增长。因此，回归函数（网络架构）x#sub[0:T];↦μ#sub[T];(x#sub[0:T];) 是时间依赖的。所以，使用这种方法我们必须为每个 T 拟合一个网络。如果我们假设一个不需要携带整个过去历史的马尔可夫性质，就可以规避这一缺陷。假设考虑某个固定长度的历史就足够了。选择固定的 τ ≥ 0，那么，对于 T ≥ τ，现在我们可以设置特征信息 x#sub[T−τ:T]; = (x#sub[T−τ];, …, x#sub[T];)，其长度固定为 τ + 1 ≥ 1。在这种情况下，我们可以尝试设计一个 FN 网络

#dmath($ bold(x)_(T - tau : T) med mapsto med mu \( bold(x)_(T - tau : T) \) = bb(E) \[ Y_(T + 1) \| bold(x)_(T - tau : T) \] = bb(E) \[ Y_(T + 1) \| bold(x)_(T - tau) \, dots.h \, bold(x)_T \] . $)

该网络回归函数可以选择为与 T 无关，因为相关历史 x#sub[T−τ:T]; 始终具有相同的长度 τ + 1。时间变量 T 可以作为 x#sub[T−τ:T]; 中的一个特征分量。这种方法的缺点是，这样的 FN 网络架构不遵循时间因果性。注意，我们将过去历史输入到第一个 FN 层

#dmath($ bold(x)_(T - tau : T) med mapsto med bold(z)^(\( 1 \)) \( bold(x)_(T - tau : T) \) med in med { 1 } times bb(R)^(q_1) . $)

这一操作通常不遵循 x#sub[T−τ+1:T]; 的时间索引中的任何拓扑结构。因此，FN 网络无法识别特征 x#sub[t−1]; 恰好在下一个特征 x#sub[t]; 之前出现。出于这个原因，我们正在寻找一种能够以时间因果方式处理时间序列信息的网络架构。

== 8.2　普通循环神经网络

=== 8.2.1　循环神经网络层

我们在浅层网络架构中解释 RN 网络的基本思想，深度网络架构将在下文第 8.2.2 节中讨论。我们从时间序列输入变量 x#sub[0:T]; = (x#sub[0];, …, x#sub[T];) 出发，所有分量具有相同的结构$bold(x)_t in cal(X) subset { 1 } times bb(R)^(q_0)$，0 ≤ t ≤ T。目标是设计一种网络架构，使我们能够基于该时间序列信息 x#sub[0:T]; 预测随机变量 Y#sub[T+1];。

主要思想是每次将时间序列 x#sub[0:T]; 的一个分量 x#sub[t]; 输入网络，同时将前一次循环的输出 z#sub[t−1]; 作为下一次循环的输入。变量 z#sub[t−1]; 传递过去变量 x#sub[0:t−1]; 的记忆。我们用一个具有$q_1 in bb(N)$个神经元的单一 RN 层来解释这一点。RN 层由如下映射递归给出，t ≥ 1，

#eqn("8.2", $ bold(z)^(\( 1 \)) : { 1 } times bb(R)^(q_0) times bb(R)^(q_1) & arrow.r & bb(R)^(q_1) \,\
\( bold(x)_t \, bold(z)_(t - 1) \) & mapsto & bold(z)_t = bold(z)^(\( 1 \)) (bold(x)_t \, bold(z)_(t - 1)) \, $)

其中 RN 层 z#super[(1)]; 具有与 (7.5) 中给出的 FN 层相同的结构，但基于特征输入$\( bold(x)_t \, bold(z)_(t - 1) \) in cal(X) times bb(R)^(q_1) subset { 1 } times bb(R)^(q_0) times bb(R)^(q_1)$，且输出中不包括截距分量 {1}。

#overview[更正式地说，具有激活函数 ϕ 的 RN 层是一个映射]

#eqn("8.3", $ bold(z)^(\( 1 \)) & : { 1 } times bb(R)^(q_0) times bb(R)^(q_1) arrow.r bb(R)^(q_1)\
\( bold(x) \, bold(z) \) & mapsto bold(z)^(\( 1 \)) \( bold(x) \, bold(z) \) = (z_1^(\( 1 \)) \( bold(x) \, bold(z) \) \, dots.h \, z_(q_1)^(\( 1 \)) \( bold(x) \, bold(z) \))^top \, $)

#overview[具有神经元，1 ≤ j ≤ q#sub[1];，]

#eqn("8.4", $ z_j^(\( 1 \)) \( bold(x) \, bold(z) \) = phi.alt (⟨bold(w)_j^(\( 1 \)) \, bold(x)⟩ + ⟨bold(u)_j^(\( 1 \)) \, bold(z)⟩) \, $)

#overview[对于给定的网络权重$bold(w)_j^(\( 1 \)) in bb(R)^(q_0 + 1)$和$bold(u)_j^(\( 1 \)) in bb(R)^(q_1)$。]

因此，FN 层 (7.5)–(7.6) 与 RN 层 (8.3)–(8.4) 在结构上等价，只是输入$bold(x) in cal(X)$被调整为适应时间序列结构$\( bold(x)_t \, bold(z)_(t - 1) \) in cal(X) times bb(R)^(q_1)$。在给出更多解释并解释这种单一 RN 网络结构如何扩展为深度 RN 网络之前，我们先图示说明这个 RN 层。

图 8.1 展示了处理输入 (x#sub[t];, z#sub[t−1];) 的 RN 层 z#super[(1)];，参见 (8.2)。从该图可以清楚看出循环结构，因为存在一个循环（环路），将输出 z#sub[t]; 反馈回 RN 层以处理下一个输入 (x#sub[t+1];, z#sub[t];)。

#fig("8.1", [处理输入 (x#sub[t];, z#sub[t−1];) 的 RN 层 z#super[(1)];], [#image("../figures/fig_ch08_8_1.png", width: 100%)])

通常以所谓的展开方式描绘 RN 架构。图 8.2 即如此。与图 8.1（彩色版本中的橙色箭头）绘制循环（环）不同，我们通过多次绘制 RN 层来展开该循环。注意，图 8.2 中的该 RN 层对所有 t 始终使用相同的网络权重$bold(w)_j^(\( 1 \))$和$bold(u)_j^(\( 1 \))$，1 ≤ j ≤ q#sub[1];。此外，两幅图中箭头颜色（在彩色版本中）的使用是一致的。

#fig("8.2", [处理输入 (x#sub[t];, z#sub[t−1];) 的 RN 层 z#super[(1)]; 的展开表示], [#image("../figures/fig_ch08_8_2.png", width: 90%)])

注 8.1。

#bullist((
[
RN 层 (8.4) 的神经元具有以下结构
#dmath($ z_j^(\( 1 \)) \( bold(x) \, bold(z) \) = phi.alt (chevron.l bold(w)_j^(\( 1 \)) \, bold(x) chevron.r + chevron.l bold(u)_j^(\( 1 \)) \, bold(z) chevron.r) = phi.alt (w_(0 \, j)^(\( 1 \)) + sum_(l = 1)^(q_0) w_(l \, j)^(\( 1 \)) x_l + sum_(l = 1)^(q_1) u_(l \, j)^(\( 1 \)) z_l) . $)
网络权重$W^(\( 1 \)) = \( bold(w)_j^(\( 1 \)) \)_(1 lt.eq j lt.eq q_1) in bb(R)^(\( q_0 + 1 \) times q_1)$包含截距分量$w_(0 \, j)^(\( 1 \))$，而网络权重$U^(\( 1 \)) = \( bold(u)_j^(\( 1 \)) \)_(1 lt.eq j lt.eq q_1) in bb(R)^(q_1 times q_1)$不包含截距分量，否则会出现冗余。
],
[
RN 网络架构生成一个新过程 (z#sub[t];)#sub[t];。该过程编码过去历史 (x#sub[0:t];)#sub[t]; 中与预测下一步相关的部分。因此，(z#sub[t];)#sub[t]; 可解释为一个（潜在）记忆过程，或解释为所学到的（相关）时间序列表示过程，从而给出 z#sub[t]; = z#sub[t];(x#sub[0:t];)。
],
[
相同的激活函数 ϕ 和相同的网络权重$\( bold(w)_j^(\( 1 \)) \)_(1 lt.eq j lt.eq q_1)$与$\( bold(u)_j^(\( 1 \)) \)_(1 lt.eq j lt.eq q_1)$在所有时间段 t ≥ 0 上共享。这意味着我们假设一个平稳（随机）过程。
],
[
上标#super[(1)];表明这是本示例中的第一个（也是唯一的）RN 层。在这个意义上，图 8.1 和图 8.2 展示的是一个浅层 RN 网络。下一节我们将讨论深度 RN 网络，下面我们还将讨论输出如何建模，即如何基于预处理后的特征$\( bold(z)_t \)_(0 lt.eq t lt.eq T) in bb(R)^(q_1 times \( T + 1 \))$预测响应 Y#sub[T+1];。
]
,))

=== 8.2.2　深度循环神经网络架构

将浅层 RN 网络扩展为深度 RN 网络有许多不同方式。假设我们希望建模一个深度为 d ≥ 2 的 RN 网络。得到深度 RN 网络架构的第一种（显然的）方式是

#eqn("8.5", $ bold(z)_t^(\[ 1 \]) & = & bold(z)^(\( 1 \)) (bold(x)_t \, bold(z)_(t - 1)^(\[ 1 \])) med in med bb(R)^(q_1) \, $)

#eqn("8.6", $ bold(z)_t^(\[ m \]) & = & bold(z)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) med in med bb(R)^(q_m) #h(2em) upright("对所有 ") 2 lt.eq m lt.eq d upright(",") $)

其中所有 RN 层 z#super[(m)];，1 ≤ m ≤ d，均为类型 (8.3)–(8.4)，并且另外在 RN 层 z#super[(m)];，2 ≤ m ≤ d，中包含截距分量。我们给时间序列$\( bold(z)_t^(\[ m \]) \)_t$添加上标（置于方括号 \[⋅\] 中），以表明是哪个 RN 层输出这些学得的表示（记忆过程）。事实上，我们也可以写$bold(z)_t^(\[ m : 1 \])$而不是$bold(z)_t^(\[ m \])$，因为在$bold(z)_t^(\[ m : 1 \])$中，特征输入 x#sub[0:t]; 已经过 m 个 RN 层 z#super[(1)];，…，z#super[(m)]; 处理。为简单起见，我们只使用记号$bold(z)_t^(\[ m \]) = bold(z)_t^(\[ m \]) \( bold(x)_(0 : t) \)$。

#overview[对于 RN 层 m ≥ 1，我们将使用以下缩写]

#eqn("8.7", $ bold(z)_t^(\[ m \]) med = med bold(z)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt (⟨W^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med bb(R)^(q_m) \, $)

#overview[其中权重$W^(\( m \)) = \( bold(w)_1^(\( m \)) \, dots.h \, bold(w)_(q_m)^(\( m \)) \) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$包含截距分量，而权重$U^(\( m \)) = \( bold(u)_1^(\( m \)) \, dots.h \, bold(u)_(q_m)^(\( m \)) \) in bb(R)^(q_m times q_m)$不包含任何截距分量。标量积在权重矩阵 W#super[(m)]; 和 U#super[(m)]; 中按列理解，激活函数 ϕ 按分量理解。此外，我们对输入$bold(z)_t^(\[ 0 \]) = bold(x)_t$进行初始化。]

图 8.3 展示了由 (8.5)–(8.6) 定义的深度为 d = 2 的 RN 网络架构。输入$bold(z)_t^(\[ 0 \]) = bold(x)_t in cal(X) subset.eq { 1 } times bb(R)^(q_0)$的维度为 q#sub[0]; + 1，第一个 RN 层有 q#sub[1]; 个神经元，第二个 RN 层有 q#sub[2]; 个神经元。从该图可以清楚看出，任意深度$d in bb(N)$的 RN 网络架构如何（递归地）构造。备注 8.2。构建深层 RN 网络有许多替代方式。例如，我们可以添加一个循环，将第二个 RN 层的输出连接回第一个 RN 层

#dmath($ bold(z)_t^(\[ 1 \]) & = & bold(z)^(\( 1 \)) (bold(x)_t \, bold(z)_(t - 1)^(\[ 1 \]) \, bold(z)_(t - 1)^(\[ 2 \])) \,\
bold(z)_t^(\[ 2 \]) & = & bold(z)^(\( 2 \)) (bold(z)_t^(\[ 1 \]) \, bold(z)_(t - 1)^(\[ 2 \])) \, $)

或者我们可以添加一个从输入变量 x#sub[t]; 到第二个 RN 层的跳跃连接

#dmath($ bold(z)_t^(\[ 1 \]) & = & bold(z)^(\( 1 \)) (bold(x)_t \, bold(z)_(t - 1)^(\[ 1 \])) \,\
bold(z)_t^(\[ 2 \]) & = & bold(z)^(\( 2 \)) (bold(x)_t \, bold(z)_t^(\[ 1 \]) \, bold(z)_(t - 1)^(\[ 2 \])) . $)

我们不再进一步显式研究此类 RN 网络变体。

#fig("8.3", [深度为 d = 2 的 RN 网络架构的展开表示], [#image("../figures/fig_ch08_8_3.png", width: 90%)])

=== 8.2.3　设计网络输出

仍需解释如何基于由深度 d ≥ 1 的 RN 网络输出的预处理特征（记忆过程）$bold(z)_T^(\[ 1 \]) \, dots.h \, bold(z)_T^(\[ d \])$来预测响应变量 Y#sub[T+1];。通常，仅考虑最后一个 RN 层的最终输出$bold(z)_T^(\[ d \]) = bold(z)_T^(\[ d \]) \( bold(x)_(0 : T) \) in bb(R)^(q_d)$来预测响应 Y#sub[T+1];。我们取该输出并将其输入到一个深度为$D in bb(N)$、具有 FN 层$macron(bold(z))^(\( m \))$（1 ≤ m ≤ D）的 FN 网络$macron(bold(z))^(\( D : 1 \)) : { 1 } times bb(R)^(q_d) arrow.r { 1 } times bb(R)^(macron(q)_D)$，这些层由 (7.5) 给出。此外，我们选择严格单调且光滑的连接函数 g。

#overview[这便为我们提供了回归函数，参见 (7.7)–(7.8)，]

#eqn("8.8", $ bold(x)_(0 : T) med mapsto med bb(E) \[ Y_(T + 1) \| bold(x)_(0 : T) \] = mu \( bold(x)_(0 : T) \) = g^(- 1) ⟨bold(beta) \, macron(bold(z))^(\( D : 1 \)) (bold(z)_T^(\[ d \]) \( bold(x)_(0 : T) \))⟩ . $)

因此，我们首先通过 RN 网络处理时间序列特征 x#sub[0:T];，以在时间 T 获得学习到的表示$bold(z)_T^(\[ d \]) \( bold(x)_(0 : T) \) in bb(R)^(q_d)$。然后，将该学习到的表示作为特征输入到一个 FN 网络$macron(bold(z))^(\( D : 1 \))$，该网络使我们能够预测响应 Y#sub[T+1];。这在图 8.4 中针对深度 d = 1 进行了说明。

#fig("8.4", [基于单个 RN 层 d = 1 和深度为 D 的 FN 网络，使用 RN 网络 (8.8) 预测响应 Y#sub[T+1];], [#image("../figures/fig_ch08_8_4.png", width: 90%)])

备注 8.3。

#bullist((
[
从图 8.4 中的图还可以明显看出，我们可以考虑不同的保险保单 1 ≤ i ≤ n，它们具有不同长度的相应历史$bold(x)_(i \, T - tau_i : T) in bb(R)^(\( q_0 + 1 \) times \( tau_i + 1 \))$，τ#sub[i]; ∈{0, …, T}。平稳性假设允许我们在任意时间 T − τ#sub[i]; 进入图 8.4 中的网络。RN 网络将该历史编码为学习到的特征$bold(z)_T^(\[ 1 \]) \( bold(x)_(i \, T - tau_i : T) \)$，随后该特征由 FN 网络$macron(bold(z))^(\( D : 1 \))$解码，以预测 Y#sub[i,T+1];。
],
[
如果有额外的、依赖于保险单的特征信息$tilde(bold(x))_i$不属于时间序列结构，我们可以将该特征信息$\( bold(z)_T^(\[ d \]) \( bold(x)_(i \, 0 : T) \) \, tilde(bold(x))_i \)$拼接起来，然后输入 FN 网络 (8.8)。
]
,))

接下来需要将该具有 d 个 RN 层和 D 个 FN 层的网络架构拟合到可用数据。RN 层涉及网络权重$W^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U^(\( m \)) in bb(R)^(q_m times q_m)$（1 ≤ m ≤ d），FN 层涉及网络权重$\( macron(bold(w))_j^(\( m \)) \)_(1 lt.eq j lt.eq macron(q)_m) in bb(R)^(\( macron(q)_(m - 1) + 1 \) times macron(q)_m)$（1 ≤ m ≤ D），以及$macron(q)_0 = q_d$。此外，我们有一个输出参数$bold(beta) in bb(R)^(macron(q)_D + 1)$。拟合同样通过最小化相应目标函数的梯度下降算法完成。

假设我们拥有关于情形 1 ≤ i ≤ n 的、在 i 上独立的数据 (Y#sub[i,T+1];, x#sub[i,0:T];, v#sub[i,T+1];)。然后假设响应 Y#sub[i,T+1]; 可以用 EDF 的一个固定成员建模，其单位偏差为$frak(d)$。我们考虑偏差损失函数，见 (4.9)，

#eqn("8.9", $ bold(theta.alt) med mapsto med frak(D) \( bold(Y)_(T + 1) \, bold(theta.alt) \) med = med 1 / n sum_(i = 1)^n v_(i \, T + 1) / phi med frak(d) #scale(x: 180%, y: 180%)[\(] Y_(i \, T + 1) \, mu_(bold(theta.alt)) \( bold(x)_(i \, 0 : T) \) #scale(x: 180%, y: 180%)[\)] \, $)

针对观测值，其中 𝜗 汇集了回归函数 (8.8) 的所有 RN 和 FN 网络权重/参数。该模型现在可以使用梯度下降算法的一个变体进行拟合。该变体使用时间反向传播（BPTT），它是对反向传播方法的一种调整，用于计算关于网络参数 𝜗 的梯度。

=== 8.2.4　时间分布层

RN 网络建模中有一个特殊特性，称为时间分布层。从图 8.4 可以观察到，偏差损失函数 (8.9) 仅关注最终观测 Y#sub[i,T+1];。然而，平稳性假设允许我们输出并研究任意（先前的）观测 Y#sub[i,t+1];，0 ≤ t ≤ T。时间分布层考虑在所有时间点 0 ≤ t ≤ T 同时应用深度 FN 网络 (8.8)；同时意味着我们对所有 t 使用相同的 FN 网络权重。后者在具有平稳性的假设下是合理的。

#overview[这随后为我们提供了回归式]

#eqn("8.10", $ bold(x)_(0 : t) med mapsto med bb(E) \[ Y_(t + 1) \| bold(x)_(0 : t) \] = mu \( bold(x)_(0 : t) \) = g^(- 1) ⟨bold(beta) \, macron(bold(z))^(\( D : 1 \)) (bold(z)_t^(\[ d \]) \( bold(x)_(0 : t) \))⟩ #h(2em) upright("对所有 ") t gt.eq 0 . $)

图 8.5 展示了一个时间分布输出，其中我们预测 (Y#sub[t+1];)#sub[t];，依据是历史 (x#sub[0:t];)#sub[t];，并且我们始终将相同的 FN 网络$macron(bold(z))^(\( D : 1 \))$应用于记忆$bold(z)_t^(\[ 1 \]) = bold(z)_t^(\[ 1 \]) \( bold(x)_(0 : t) \)$。

#fig("8.5", [基于单个 RN 层 d = 1，使用 RN 网络 (8.10) 预测 (Y#sub[t+1];)#sub[t];，并使用时间分布 FN 层处理输出], [#image("../figures/fig_ch08_8_5.png", width: 90%)])

时间分布层改变了拟合过程。我们不再仅针对最终观测 Y#sub[i,T+1]; 考虑目标函数 (8.9)，而是现在将所有观测 Y = (Y#sub[i,t+1];)#sub[0≤t≤T,1≤i≤n]; 纳入目标函数。这导致研究偏差损失函数

#eqn("8.11", $ bold(theta.alt) med mapsto med frak(D) \( bold(Y) \, bold(theta.alt) \) med = med 1 / n sum_(i = 1)^n frac(1, T + 1) sum_(t = 0)^T v_(i \, t + 1) / phi med frak(d) #scale(x: 180%, y: 180%)[\(] Y_(i \, t + 1) \, mu_(bold(theta.alt)) \( bold(x)_(i \, 0 : t) \) #scale(x: 180%, y: 180%)[\)] . $)

请注意，如果不同情形 1 ≤ i ≤ n 的历史长度不同，这一点可以很容易地进行调整。下文清单 10.8 提供了一个示例。

== 8.3　特殊循环神经网络

在上文介绍的普通RN网络中，我们定义了记忆过程$\( bold(z)_t^(\[ m \]) \)_(t gt.eq 0)$，1 ≤ m ≤ d，它们以时间因果方式通过不同的RN层对信息历史 (x#sub[t];)#sub[t≥0]; 进行编码。这自然通过使用时间序列结构实现，例如图8.5所示。存在更具体的RN网络架构，允许记忆过程为长记忆或短记忆类型。本节介绍两种最流行的、特别关注记忆存储的架构，即Hochreiter–Schmidhuber \[188\]提出的长短期记忆（LSTM）架构，以及Cho等人\[76\]提出的门控循环单元（GRU）架构。

=== 8.3.1　长短期记忆网络

Hochreiter–Schmidhuber \[188\]的LSTM网络是最常用的RN网络架构。LSTM网络同时针对不同目的使用三种不同的激活函数，即分别为sigmoid激活函数和双曲正切激活函数，

#dmath($ phi.alt_sigma \( x \) = frac(1, 1 + e^(- x)) med in med \( 0 \, 1 \) #h(2em) upright(" 且 ") #h(2em) phi.alt_tanh \( x \) = frac(e^x - e^(- x), e^x + e^(- x)) med in med \( - 1 \, 1 \) \, $)

以及一般激活函数$phi.alt : bb(R) arrow.r bb(R)$，另见表7.1。

LSTM网络依赖于若干RN层，其结构与(8.7)中给出的普通RN层相同。我们首先定义三个不同的所谓门，它们均具有RN层结构(8.7)。这三个门用于建模LSTM网络的记忆单元。选择层索引 m ≥ 1，并假设$bold(z)_t^(\[ m - 1 \])$由前一层 m − 1 建模；对于 m = 1，我们初始化$bold(z)_t^(\[ 0 \]) = bold(x)_t$。然后三个门定义如下，设 t ≥ 1：

#bullist((
[
遗忘门对记忆损失率进行建模
#dmath($ bold(f)_t^(\[ m \]) = bold(f)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt_sigma^f (⟨W_f^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_f^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med \( 0 \, 1 \)^(q_m) \, $)
网络权重为$W_f^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_f^(\( m \)) in bb(R)^(q_m times q_m)$，并采用sigmoid激活函数$phi.alt_sigma^f = phi.alt_sigma$，另参见(8.7)。
],
[
输入门对记忆更新率进行建模
#dmath($ bold(i)_t^(\[ m \]) = bold(i)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt_sigma^i (⟨W_i^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_i^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med \( 0 \, 1 \)^(q_m) \, $)
网络权重为$W_i^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_i^(\( m \)) in bb(R)^(q_m times q_m)$，并采用sigmoid激活函数$phi.alt_sigma^i = phi.alt_sigma$。
],
[
输出门对记忆信息释放率进行建模
#eqn("8.12", $ bold(o)_t^(\[ m \]) = bold(o)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt_sigma^o (⟨W_o^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_o^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med \( 0 \, 1 \)^(q_m) \, $)
网络权重为$W_o^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_o^(\( m \)) in bb(R)^(q_m times q_m)$，并采用sigmoid激活函数$phi.alt_sigma^o = phi.alt_sigma$。
]
,))

这些门的输出位于 (0, 1) 内，它们决定每一步中记忆被更新和被释放的相对量。所谓单元状态过程$\( bold(c)_t^(\[ m \]) \)_t$用于存储相关记忆。给定$bold(z)_t^(\[ m - 1 \])$、$bold(z)_(t - 1)^(\[ m \])$和$bold(c)_(t - 1)^(\[ m \])$，更新后的单元状态定义为

#eqn("8.13", $ bold(c)_t^(\[ m \]) & = & bold(c)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \]) \, bold(c)_(t - 1)^(\[ m \]))\
 & = & bold(f)_t^(\[ m \]) dot.o bold(c)_(t - 1)^(\[ m \]) + bold(i)_t^(\[ m \]) dot.o phi.alt_tanh (⟨W_c^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_c^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med bb(R)^(q_m) \, $)

其中网络权重为$W_c^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_c^(\( m \)) in bb(R)^(q_m times q_m)$，⊙表示Hadamard积。这定义了如何分别使用遗忘门$bold(f)_t^(\[ m \])$和输入门$bold(i)_t^(\[ m \])$来更新记忆（细胞状态）并将其向前传递。

给定$bold(z)_t^(\[ m - 1 \])$、$bold(z)_(t - 1)^(\[ m \])$和$bold(c)_t^(\[ m \])$时，神经元激活值$bold(z)_t^(\[ m \])$由下式更新：

#eqn("8.14", $ bold(z)_t^(\[ m \]) = bold(z)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \]) \, bold(c)_t^(\[ m \])) = bold(o)_t^(\[ m \]) dot.o phi.alt (bold(c)_t^(\[ m \])) med in med bb(R)^(q_m) \, $)

其中细胞状态$bold(c)_t^(\[ m \])$由(8.13)给出，输出门$bold(o)_t^(\[ m \])$由(8.12)定义。

图8.6 #footnote[该图基于 colah 解释 LSTM 的博客 https://colah.github.io/posts/2015-08-Understanding-LSTMs/。]展示了一个LSTM单元(8.13)–(8.14)，其中包含四个RN层(8.7)，分别用于遗忘门f#super[(m)];、输入门i#super[(m)];、输出门o#super[(m)];以及细胞状态更新(8.13)。这些RN层使用Hadamard积⊙组合，得到更新后的细胞状态$bold(c)_t^(\[ m \])$和学习到的表示$bold(z)_t^(\[ m \])$，二者均为输入x#sub[0:t];的函数。

#fig("8.6", [LSTM单元z#super[(m)];，含遗忘门$phi.alt_sigma^f$、输入门$phi.alt_sigma^i$和输出门$phi.alt_sigma^o$], [#image("../figures/fig_ch08_8_6.png", width: 90%)])

#overview[下面我们将LSTM单元更新(8.13)–(8.14)总结如下：]

#eqn("8.15", $ (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \]) \, bold(c)_(t - 1)^(\[ m \])) med mapsto med (bold(z)_t^(\[ m \]) \, bold(c)_t^(\[ m \])) = bold(z)^(upright(L S T M) \( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \]) \, bold(c)_(t - 1)^(\[ m \])) . $)

更新式(8.15)涉及八个网络权重矩阵$W_f^(\( m \)) \, W_i^(\( m \)) \, W_o^(\( m \)) \, W_c^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_f^(\( m \)) \, U_i^(\( m \)) \, U_o^(\( m \)) \, U_c^(\( m \)) in bb(R)^(q_m times q_m)$。在1 ≤ m ≤ d的每个LSTM单元中，总共有4(q#sub[m−1]; + 1 + q#sub[m];)q#sub[m];个网络参数。这些参数通过梯度下降法学习。此外，我们需要初始化LSTM单元更新(8.15)。来自前一层m − 1的输入为$bold(z)_t^(\[ m - 1 \])$，当m = 1且t ≥ 0时，我们将其初始化为$bold(z)_t^(\[ 0 \]) = bold(x)_t$。初始状态$bold(z)_0^(\[ m \])$和$bold(c)_0^(\[ m \])$通常设为零。

=== 8.3.2　门控循环单元网络

上一节的LSTM架构看起来相当复杂，涉及许多参数。Cho等\[76\]提出了GRU架构，它更简单且使用的参数更少，但具有类似的性质。GRU架构使用两个门，对于t ≥ 1，其定义如下，另见(8.7)：

#bullist((
[
重置门对记忆重置率进行建模
#dmath($ bold(r)_t^(\[ m \]) = bold(r)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt_sigma^r (⟨W_r^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_r^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med \( 0 \, 1 \)^(q_m) \, $)
其中网络权重为$W_r^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_r^(\( m \)) in bb(R)^(q_m times q_m)$，并使用sigmoid激活函数$phi.alt_sigma^r = phi.alt_sigma$。
],
[
更新门对记忆更新率进行建模
#dmath($ bold(u)_t^(\[ m \]) = bold(u)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \])) = phi.alt_sigma^u (⟨W_u^(\( m \)) \, bold(z)_t^(\[ m - 1 \])⟩ + ⟨U_u^(\( m \)) \, bold(z)_(t - 1)^(\[ m \])⟩) med in med \( 0 \, 1 \)^(q_m) \, $)
其中网络权重为$W_u^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U_u^(\( m \)) in bb(R)^(q_m times q_m)$，激活函数为sigmoid激活函数$phi.alt_sigma^u = phi.alt_sigma$。
]
,))

给定$bold(z)_t^(\[ m - 1 \])$和$bold(z)_(t - 1)^(\[ m \])$，神经元激活值$bold(z)_t^(\[ m \])$按如下方式更新：

#eqn("8.16", $ bold(z)_t^(\[ m \]) & = & bold(z)^(\( m \)) (bold(z)_t^(\[ m - 1 \]) \, bold(z)_(t - 1)^(\[ m \]))\
 & = & bold(r)_t^(\[ m \]) dot.o bold(z)_(t - 1)^(\[ m \]) + \( bold(1) - bold(r)_t^(\[ m \]) \) dot.o phi.alt (chevron.l W^(\( m \)) \, bold(z)_t^(\[ m - 1 \]) chevron.r + bold(u)_t^(\[ m \]) dot.o chevron.l U^(\( m \)) \, bold(z)_(t - 1)^(\[ m \]) chevron.r) med in med bb(R)^(q_m) \, $)

其中网络权重为$W^(\( m \)) in bb(R)^(\( q_(m - 1) + 1 \) times q_m)$和$U^(\( m \)) in bb(R)^(q_m times q_m)$，并针对一般激活函数ϕ。

GRU与LSTM架构相似，前者使用的参数更少，因为我们没有显式建模细胞状态过程。GRU单元的图示参见图8.7。下文我们重点关注LSTM架构；尽管GRU架构更简单且参数更少，但其拟合稳健性较差。

#fig("8.7", [GRU单元z#super[(m)];，含重置门$phi.alt_sigma^r$和更新门$phi.alt_sigma^u$], [#image("../figures/fig_ch08_8_7.png", width: 90%)])

== 8.4　实验：使用RN网络进行死亡率预测

=== 8.4.1　重访Lee–Carter模型

死亡率数据具有自然的时间序列结构，因此死亡率预测显然是一个可在RN网络内研究的问题。例如，LC死亡率模型(7.63)涉及一个需要外推至未来的随机过程(k#sub[t];)#sub[t];。该外推问题可以用不同方式完成。Lee和Carter \[238\]的原始提议是分析ARIMA时间序列模型并使用标准统计工具；Lee和Carter发现，带漂移的随机游走能对时间指数过程(k#sub[t];)#sub[t];给出良好的随机描述。Nigri等\[286\]提出对该随机过程拟合LSTM网络，该方法也在Lindholm–Palmborg \[252\]中研究，其中讨论了网络拟合中死亡率数据的有效使用。这些方法仍然依赖于使用第7.5.4节SVD的经典LC校准，而LSTM网络（仅）用于外推LC时间指数过程(k#sub[t];)#sub[t];。

更一般地，可以设计一种直接处理原始死亡率数据M#sub[x,t]; = D#sub[x,t];∕e#sub[x,t];的RN网络架构，而不特别依赖LC结构。Richman–Wüthrich \[316\]使用FN网络架构完成了这一点，Perla等\[301\]使用RN网络和卷积神经(CN)网络架构完成了这一点，Schürch–Korn \[330\]则将这一分析扩展到使用自助法研究预测不确定性。Wang等\[375\]采取了类似的CN网络方法，将图7.32的原始死亡率数据解释为图像。

==== Lee–Carter死亡率模型：带漂移随机游走外推

我们重访第7.5.4节介绍的LC死亡率模型\[238\]。假定LC对数死亡率具有如下结构，见(7.63)，

#dmath($ log \( mu_(x \, t)^(\( p \)) \) = a_x^(\( p \)) + b_x^(\( p \)) k_t^(\( p \)) \, $)

对于年龄 x#sub[0]; ≤ x ≤ x#sub[1]; 和日历年份$t in cal(T)$。我们现在添加上标#super[(p)];以考虑不同人群 p。SVD 基于观测到的中心化原始对数死亡率，给出了估计值$hat(a)_x^(\( p \))$、$hat(k)_t^(\( p \))$和$hat(b)_x^(\( p \))$，见第 7.5.4 节。SVD 对每个人群 p 分别应用，即不同人群之间没有交互作用。这种方法使我们能够为每个人群 p 拟合一个单独的对数死亡率曲面估计$\( log \( hat(mu)_(x \, t)^(\( p \)) \) \)_(x_0 lt.eq x lt.eq x_1 \; t in cal(T))$。图 7.33 展示了两个人群 p 的示例，即瑞士女性和瑞士男性。

死亡率预测需要将时间指数过程$\( hat(k)_t^(\( p \)) \)_(t in cal(T))$外推到最新观测日历年份$t_1 = max { cal(T) }$之后。正如 Lee–Carter \[238\] 所提到的，带漂移的随机游走为许多人群 p 的$\( hat(k)_t^(\( p \)) \)_(t gt.eq 0)$建模提供了一个合适的模型，瑞士人群见图 7.35。假设

#eqn("8.17", $ hat(k)_(t + 1)^(\( p \)) = hat(k)_t^(\( p \)) + epsilon_(t + 1)^(\( p \)) #h(2em) t gt.eq 0 \, $)

其中，t ≥ 1，具有漂移$delta_p in bb(R)$和方差$sigma_p^2 > 0$。

模型假设 (8.17) 使我们能够用 MLE 估计（常数）漂移 δ#sub[p];。对于观测$\( hat(k)_t^(\( p \)) \)_(t in cal(T))$，我们得到对数似然函数

#dmath($ delta_p mapsto ell_(\( hat(k)_t^(\( p \)) \)_(t in cal(T))) \( delta_p \) = sum_(t = t_0 + 1)^(t_1) - log \( sqrt(2 pi) sigma_p \) - frac(1, 2 sigma_p^2) (hat(k)_t^(\( p \)) - hat(k)_(t - 1)^(\( p \)) - delta_p)^2 \, $)

其中第一个观测日历年份为$t_0 = min { cal(T) }$。MLE 由下式给出

#eqn("8.18", $ hat(delta)_p^(upright(M L E)) = frac(hat(k)_(t_1)^(\( p \)) - hat(k)_(t_0)^(\( p \)), t_1 - t_0) . $)

这使我们能够按下式预测 t \> t#sub[1]; 时的时间指数过程

#dmath($ hat(k)_t^(\( p \)) = hat(k)_(t_1)^(\( p \)) + \( t - t_1 \) hat(delta)_p^(upright(M L E)) . $)

我们针对来自 HMD \[195\] 的不同西欧国家探讨这种外推。我们分别考虑国家 {AUT, BE, CH, ESP, FRA, ITA, NL, POR} 的女性和男性，因此我们选择 2 ⋅ 8 = 16 个不同人群 p。对于这些国家，我们拥有年龄 0 = x#sub[0]; ≤ x ≤ x#sub[1]; = 99 以及日历年份 1950 ≤ t ≤ 2018 的观测。#footnote[我们在对（大陆）西欧国家的这一考察中排除德国，因为由于1990年的统一，德国的死亡率历史较短。] 在接下来的分析中，我们选择$cal(T) = { t_0 lt.eq t lt.eq t_1 } = { 1950 lt.eq t lt.eq 2003 }$，因此我们在 54 年的死亡率历史上拟合模型。这些拟合后的模型随后被外推到日历年份 2004 ≤ t ≤ 2018。从 2004 年到 2018 年的这 15 个日历年份使我们能够进行样本外评估，因为我们拥有这些年份来自 HMD \[195\] 的观测$M_(x \, t)^(\( p \)) = D_(x \, t)^(\( p \)) \/ e_(x \, t)^(\( p \))$。

图 8.8 在虚线左侧展示了估计的时间指数过程$\( hat(k)_t^(\( p \)) \)_(t in cal(T))$，在虚线右侧我们得到了带漂移的随机游走外推$\( hat(k)_t^(\( p \)) \)_(t > t_1)$。总体观察是，带漂移的随机游走确实似乎是$\( hat(k)_t^(\( p \)) \)_t$的一个合适模型。此外，不同国家之间存在很大的相似性，只有荷兰 (NL) 在某种程度上是一个离群值。

#fig("8.8", [不同国家和性别的时间指数过程$\( hat(k)_t \)_t$的带漂移随机游走外推；两幅图的 y 轴尺度相同], [#image("../figures/fig_ch08_8_8.png", width: 100%)])

注 8.4。

#bullist((
[
对于图 8.8，我们没有探索任何微调，例如，漂移 δ#sub[p]; 的估计对时间跨度$cal(T)$的选择非常敏感。ESP 具有最大的负漂移估计值，但这部分是由 1950 年至 1960 年之间日历年份的相应观测导致的，见图 8.8，这些观测对于新千年中的死亡率下降可能不再相关。
],
[
对于所有国家，女性的负漂移大于男性（两幅图中的 y 轴尺度相同）。此外，请注意我们使用归一化$sum_(x = x_0)^(x_1) hat(b)_x^(\( p \)) = 1$和$sum_(t in cal(T)) hat(k)_t^(\( p \)) = 0$，见 (7.65)。许多文献讨论并质疑这种归一化，因为外推会依赖于这些选择；参见 De Jong 等\[90\] 及其中的参考文献，他们提出了不同的识别方案。
],
[
另一个问题是预测中的年龄相干性，即对于长期预测，不同年龄的死亡率不应发散，参见 Li 等\[250\]、Li–Lu \[248\] 和 Gao–Shi \[153\] 及其中的参考文献。
],
[
LC 模型有许多修改和扩展，我们仅提及其中少数。Brouhns 等\[56\] 将 LC 模型嵌入泊松建模框架，从而为死亡率建模提供了恰当的随机模型。Renshaw–Haberman \[308\] 将单因子 LC 模型扩展为多因子模型，并在 Renshaw–Haberman \[309\] 中加入了队列效应。Hyndman–Ullah \[197\] 和 Hainaut–Denuit \[179\] 分别探讨了函数型数据方法和基于小波的分解。静态 PCA 可采用动态 PCA 版本，见 Shang \[333\]；Yan 等\[395\] 研究了时间序列中的长记忆行为。
],
[
LC 模型分别对每个人口 p 进行拟合，而未探索各人口之间的任何共同结构。有许多多人口扩展试图学习不同人口之间的共同结构。我们提及 Kleinow \[218\] 的共同年龄效应（CAE）模型、Li–Lee \[249\] 的增广共同因子（ACF）模型，以及 Hyndman 等\[196\] 和 Shang–Haberman \[334\] 的函数型时间序列模型。Russolillo 等\[325\] 和 Dong 等\[110\] 的张量分解方法给出了 LC 模型 SVD 矩阵分解的直接多人口扩展。
]
,))

==== Lee–Carter 死亡率模型：LSTM 外推

我们在这里的目标是用跨所有所考虑人口 p 的共同外推，替换带漂移的个体随机游走外推 (8.17)。为此，我们设计了一种 LSTM 架构。第二个观察是，增量$epsilon_t^(\( p \)) = hat(k)_t^(\( p \)) - hat(k)_(t - 1)^(\( p \))$的平均经验自相关（滞后 1）为 − 0.33。这显然对 (8.17) 中的高斯 i.i.d. 假设提出了质疑。

我们首先讨论可用数据并构造输入数据。我们拥有时间序列观测$\( hat(k)_t^(\( p \)) \)_(t in cal(T))$，而人群索引 p = (c, g) 具有两个分类标签：c 表示国家，g 表示性别。我们将为这两个分类变量使用二维嵌入层，嵌入层见 (7.31)。时间序列观测$\( hat(k)_t^(\( p \)) \)_(t in cal(T))$将经过预处理，使我们不会一次性将整个时间序列输入 LSTM 层，而是将其划分为较短的时间序列。我们将直接预测增量$epsilon_t^(\( p \)) = hat(k)_t^(\( p \)) - hat(k)_(t - 1)^(\( p \))$，而不是时间索引过程$\( hat(k)_t^(\( p \)) \)_(t gt.eq t_0)$；在带漂移的外推中，用网络预测增量更容易。我们选择 τ = 3 个日历年的回看期，并旨在基于时间序列特征预测响应$Y_t = epsilon_t^(\( p \))$。这为每个人群 p = (c, g) 提供了如下数据结构：

#eqn("8.19", $ upright("year") & upright("country") & upright("gender") & upright("feature ") bold(x)_(t - tau : t - 1) & Y_t\
t_0 + tau + 1 & c & g & epsilon_(t_0 + 1)^(\( p \)) med dots.h.c med epsilon_(t_0 + tau)^(\( p \)) & epsilon_(t_0 + tau + 1)^(\( p \))\
dots.v & dots.v & dots.v & dots.v & dots.v\
t & c & g & epsilon_(t - tau)^(\( p \)) med dots.h.c med epsilon_(t - 1)^(\( p \)) & epsilon_t^(\( p \))\
dots.v & dots.v & dots.v & dots.v & dots.v\
t_1 & c & g & epsilon_(t_1 - tau)^(\( p \)) med dots.h.c med epsilon_(t_1 - 1)^(\( p \)) & epsilon_(t_1)^(\( p \))\ $)

因此，每个观测$Y_t = epsilon_t^(\( p \))$都具有特征信息 (t, c, g, x#sub[t−τ:t−1];)。正如 Lindholm–Palmborg \[252\] 所讨论的，应当强调，由于特征与观测 (x#sub[t−τ:t−1];, Y#sub[t];) 中存在对角队列结构，因此存在跨 t 的相依性。通常，在随机梯度下降拟合中，这种相依性并不会造成危害。

#envblock([代码清单 8.1 LSTM 架构示例], [
#align(center)[#image("../figures/fig_ch08_x01.png", width: 100%)]
], listing: true)

在图 8.9 中，我们绘制了用于预测 t \> t#sub[1]; 时$epsilon_t^(\( p \))$的 LSTM 架构，代码清单 8.1 给出了相应的 R 代码。我们通过 LSTM 单元处理时间序列 x#sub[t−τ:t−1];，见代码清单 8.1 第14–16行。我们选择浅层 LSTM 网络（d = 1），因此去掉 (8.15) 中的上标 m = 1，但我们添加一个上标#super[\[LSTM\]];以突出 LSTM 单元的输出。这给出了 t − τ ≤ s ≤ t − 1 时的 LSTM 单元更新

#dmath($ (bold(x)_s \, bold(z)_(s - 1)^(upright(\[ L S T M \])) \, bold(c)_(s - 1)) med mapsto med (bold(z)_s^(upright(\[ L S T M \])) \, bold(c)_s) = bold(z)^(upright(L S T M)) (bold(x)_s \, bold(z)_(s - 1)^(upright(\[ L S T M \])) \, bold(c)_(s - 1)) . $)

这一用于处理时间序列 x#sub[t−τ:t−1]; 的 LSTM 递归给出了 LSTM 输出$bold(z)_(t - 1)^(upright(\[ L S T M \])) in bb(R)^(q_1)$，并且在输入维度 q#sub[0]; = 1 和输出维度 q#sub[1]; = 15 下，涉及 4(q#sub[0]; + 1 + q#sub[1];)q#sub[1]; = 4(2 + 15)15 = 1′020 个网络参数。

#fig("8.9", [用于预测 t \> t#sub[1]; 时$epsilon_t^(\( p \))$的 LSTM 架构], [#image("../figures/fig_ch08_8_9.png", width: 90%)])

对于分类国家代码 c 和二值性别 g，我们选择二维嵌入层，见 (7.31)，

#dmath($ c mapsto bold(e)^(upright(C)) \( c \) in bb(R)^2 #h(2em) upright(" 且 ") #h(2em) g mapsto bold(e)^(upright(G)) \( g \) in bb(R)^2 \, $)

这些嵌入映射给出 2(8 + 2) = 20 个嵌入权重。最后，我们拼接 LSTM 输出$bold(z)_(t - 1)^(upright(\[ L S T M \])) in bb(R)^15$、嵌入$bold(e)^(upright(C)) \( c \) \, bold(e)^(upright(G)) \( g \) in bb(R)^2$和连续日历年变量$t in bb(R)$，并通过具有 q#sub[2]; = 10 个神经元的浅层 FN 网络处理该向量，见代码清单 8.1 第18–20行。该 FN 层给出 (q#sub[1]; + 2 + 2 + 1 + 1)q#sub[2]; = (15 + 2 + 2 + 1 + 1)10 = 210 个参数。再加上维度为 q#sub[2]; + 1 = 11 的输出参数，我们得到 1’261 个待拟合的网络参数，这看起来相当多。

为了拟合该模型，我们有 8 ⋅ 2 = 16 个总体，对于每个总体，我们拥有日历年 1950 ≤ t ≤ 2003 的观测值$hat(k)_t^(\( p \))$。考虑增量$epsilon_t^(\( p \))$以及 τ = 3 个日历年的回看期，我们得到每个总体 p 有 2003 − 1950 − τ = 50 个观测值，即 (8.19) 中的行，因此总共有 800 个观测值。对于梯度下降拟合和早停，我们选择 8:2 的训练集与验证集划分。作为损失函数，我们选择平方误差损失函数。这隐含地意味着我们假设增量$Y_t = epsilon_t^(\( p \))$服从高斯分布，换言之，最小化平方误差损失函数意味着最大化高斯对数似然函数。然后，我们按照 (7.27) 中所述使用早停来将该模型拟合到数据。我们分析这个拟合模型。图 8.10 给出了国家代码 c 的学习到的嵌入。这些学习到的嵌入与欧洲地图具有一定相似性。

#fig("8.10", [用于预测$\( hat(k)_t \)_t$的学习到的国家嵌入], [#image("../figures/fig_ch08_8_10.png", width: 76%)])

最后一步是外推$hat(k)_t$，其中 t \> t#sub[1];。这些更新需要递归进行。对于 t = t#sub[1]; + 1，我们初始化时间序列特征

#eqn("8.20", $ bold(x)_(t_1 + 1 - tau : t_1) = (epsilon_(t_1 + 1 - tau)^(\( p \)) \, dots.h \, epsilon_(t_1)^(\( p \)))^top in bb(R)^tau . $)

利用特征信息$\( t_1 + 1 \, c \, g \, bold(x)_(t_1 + 1 - tau : t_1) \)$，我们能够借助图 8.9 中已拟合的 LSTM 架构，通过$hat(Y)_(t_1 + 1)$预测下一个增量$Y_(t_1 + 1) = epsilon_(t_1 + 1)^(\( p \))$。因此，该 LSTM 网络使我们能够执行一期向前预测，以获得

#eqn("8.21", $ hat(k)_(t_1 + 1) = hat(k)_(t_1) + hat(Y)_(t_1 + 1) . $)

该更新 (8.21) 需要递归迭代。对于下一期 t = t#sub[1]; + 2，我们为时间序列特征设定

#eqn("8.22", $ bold(x)_(t_1 + 2 - tau : t_1 + 1) = (epsilon_(t_1 + 2 - tau)^(\( p \)) \, dots.h \, epsilon_(t_1)^(\( p \)) \, hat(Y)_(t_1 + 1))^top in bb(R)^tau \, $)

从而得到接下来的预测$hat(Y)_(t_1 + 2)$和$hat(k)_(t_1 + 2)$，等等。

在图 8.11 中，我们给出了比利时女性和男性的$\( epsilon_t^(\( p \)) \)_t$外推。蓝色曲线显示了观测到的增量$\( epsilon_t^(\( p \)) \)_(1951 lt.eq t lt.eq 2003)$，而 LSTM 拟合（样本内）值$\( hat(Y)_t \)_(1954 lt.eq t lt.eq 2003)$为红色。首先，我们在蓝色观测值$\( epsilon_t^(\( p \)) \)_(1951 lt.eq t lt.eq 2003)$及其红色估计均值$\( hat(Y)_t \)_(1954 lt.eq t lt.eq 2003)$中都观察到负相关（锯齿状行为）。因此，LSTM 发现了这种负相关（并且它没有提出 i.i.d. 残差）。其次，红色曲线中的波动性小于蓝色曲线；前者与期望值相关，后者与随机变量的观测值相关（后者应更具波动性）。浅蓝色显示了带漂移的随机游走外推（它只是位于$hat(delta)_p^(upright(M L E))$水平处的一条水平直线，参见 (8.18)）。橙色显示了使用递归的一期向前更新 (8.20)–(8.22) 的 LSTM 外推，其具有随时间消失的锯齿状行为。这种消失行为至关重要，接下来将予以讨论。

#fig("8.11", [比利时 (BE) 女性与男性的 LSTM 网络外推$\( hat(Y)_t \)_(t > t_1)$], [#image("../figures/fig_ch08_8_11.png", width: 100%)])

这种递归的一期向前更新算法存在一个问题。该更新算法在数据使用方式上并不完全一致。原始 LSTM 架构的校准基于特征分量$epsilon_t^(\( p \))$，见 (8.20)。由于在较后的时期 t \> t#sub[1]; 中这些增量未知，我们用预测值替换其未知值，见 (8.22)。这里的微妙之处在于，预测值处于期望值层面，而非随机变量层面。因此，$hat(Y)_t$的波动性通常低于$epsilon_t^(\( p \))$，但在 (8.22) 中我们假定可以将这些预测值作为一一对应的替代。更一致的做法是从$cal(N) \( hat(Y)_t \, sigma^2 \)$模拟/自助法抽样$epsilon_t^(\( p \))$，使外推获得与原始过程相同的波动性。为简单起见，我们不做此处理，但图 8.11 表明这将是必要的一步，因为橙色曲线中的波动性在日历年份 2003 年之后将消失，即锯齿状行为消失，这显然不合适。

$\( hat(k)_t \)_t$的 LSTM 外推见图 8.12。我们观察到它与图 8.8 中带漂移随机游走外推有相当程度的相似性，而且带漂移随机游走似乎确实效果很好（尽管自相关尚未被正确设定）。注意，图 8.8 基于 p 中的各个单独外推，而在图 8.12 中我们对所有人群采用一个共同模型。

#fig("8.12", [不同国家和性别的$\( hat(k)_t \)_t$的 LSTM 网络外推], [#image("../figures/fig_ch08_8_12.png", width: 100%)])

表 8.1 显示了一个模型优于另一个模型的频率（在日历年份 2004 ≤ t ≤ 2018 上的样本外，并按性别分别统计）。在 8 个欧洲国家的男性人群中，两个模型各有 4 次优于对方，而在女性人群中，带漂移随机游走有 5 次给出更好的样本外预测。当然，这对 LSTM 方法而言似乎令人失望。这种观察相当常见，即深度学习方法在复杂问题上优于经典方法。然而，对于像这里这样的简单问题，我们应当选择经典（更简单）的模型，如带漂移随机游走或 ARIMA 模型。

#tab("8.1", [日历年份 2004 ≤ t ≤ 2018 的样本外均方误差损失比较：数字显示在每种性别上一种方法优于另一种方法的频率], [#tablebody[
#table(
  columns: 3,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[女性]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[男性]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[带漂移随机游走]],
  table.cell(align: left + horizon)[5/8],
  table.cell(align: left + horizon)[4/8],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LSTM 架构]],
  table.cell(align: left + horizon)[3/8],
  table.cell(align: left + horizon)[4/8]
)
]])

=== 8.4.2　直接 LSTM 死亡率预测

上一节一直依赖 LC 死亡率模型，只有时间序列$\( hat(k)_t \)_t$的外推基于 RN 网络架构。在本节中，我们旨在通过网络直接处理原始死亡率 M#sub[x,t]; = D#sub[x,t];∕e#sub[x,t];，因此，我们直接在原始数据上进行表示学习。因此，我们使用 Perla 等\[301\] 提出的网络架构的简化版本。

作为网络的输入，我们使用原始死亡率 M#sub[x,t];。我们选择回看期 τ = 5 年，并定义用于预测日历年 t 死亡率的时间序列特征信息为

#eqn("8.23", $ bold(x)_(t - tau : t - 1) = \( bold(x)_(t - tau) \, dots.h \, bold(x)_(t - 1) \) = (M_(x \, s))_(x_0 lt.eq x lt.eq x_1 \, t - tau lt.eq s lt.eq t - 1) med in med bb(R)^(\( x_1 - x_0 + 1 \) times tau) = bb(R)^(100 times 5) . $)

因此，我们直接通过网络架构处理原始死亡率（同时针对所有年龄 x）；在相应的 R 代码中，我们需要输入转置后的特征，见代码清单 8.2 第 1 行。

我们选择浅层 LSTM 网络（d = 1），并去掉 (8.15) 中的上标 m = 1。这给出了 t − τ ≤ s ≤ t − 1 时的 LSTM 单元更新

#dmath($ (bold(x)_s \, bold(z)_(s - 1)^(upright(\[ L S T M \])) \, bold(c)_(s - 1)) med mapsto med (bold(z)_s^(upright(\[ L S T M \])) \, bold(c)_s) = bold(z)^(upright(L S T M)) (bold(x)_s \, bold(z)_(s - 1)^(upright(\[ L S T M \])) \, bold(c)_(s - 1)) . $)

用于处理时间序列 x#sub[t−τ:t−1]; 的这种 LSTM 递归给出了 LSTM 输出$bold(z)_(t - 1)^(upright(\[ L S T M \])) in bb(R)^(q_1)$，见代码清单 8.2 第 14–15 行。对于输入维度 q#sub[0]; = 100 和输出维度 q#sub[1]; = 20，它涉及 4(q#sub[0]; + 1 + q#sub[1];)q#sub[1]; = 4(100 + 1 + 20)20 = 9′680 个网络参数。许多统计学家可能在此处就会放弃这种方法，因为它看起来高度过参数化。让我们看看会得到什么。

对于分类国家代码 c 和二值性别 g，我们选择两个一维嵌入，见 (7.31)，

#eqn("8.24", $ c mapsto bold(e)^(upright(C)) \( c \) in bb(R) #h(2em) upright(" 且 ") #h(2em) g mapsto bold(e)^(upright(G)) \( g \) in bb(R) . $)

这些嵌入给出 8 + 2 = 10 个嵌入权重。在彩色版本中，图 8.13 用橙色显示 LSTM 单元，用黄色显示嵌入。

#fig("8.13", [用于处理原始死亡率 (M#sub[x,t];)#sub[x,t]; 的 LSTM 架构], [#image("../figures/fig_ch08_8_13.png", width: 100%)])

#envblock([代码清单 8.2 直接处理原始死亡率 (M#sub[x,t];)#sub[x,t]; 的 LSTM 架构], [
#align(center)[#image("../figures/fig_ch08_x02.png", width: 100%)]
], listing: true)

然后将 LSTM 输出和两个嵌入拼接为学习到的表示。22 维学习表示 z#sub[t−1]; 编码了 500 维输入$bold(x)_(t - tau : t - 1) in bb(R)^(100 times 5)$以及两个分类变量 c 和 g。最后一步是解码该表示$bold(z)_(t - 1) in bb(R)^22$，以同时针对所有年龄 x 预测对数死亡率$\( Y_(x \, t) \)_(0 lt.eq x lt.eq 99) = \( log M_(x \, t) \)_(0 lt.eq x lt.eq 99) in bb(R)^100$。该解码由代码清单 8.2 第 17–19 行的代码实现；其内容如下：

#eqn("8.25", $ bold(z)_(t - 1) med mapsto med (beta_x^0 + beta_x^C bold(e)^(upright(C)) \( c \) + beta_x^G bold(e)^(upright(G)) \( g \) + ⟨bold(beta)_x \, bold(z)_(t - 1)^(upright(\[ L S T M \]))⟩)_(0 lt.eq x lt.eq 99) . $)

该解码还涉及另外 (1 + 22)100 = 2′300 个参数$\( beta_x^0 \, beta_x^G \, beta_x^C \, bold(beta)_x \)_(0 lt.eq x lt.eq 99)$。因此，这个 LSTM 网络总共有 r = 11′990 个参数。

总结：上述架构遵循第 7.5 节自编码器的理念。高维观测 (x#sub[t−τ:t−1];, c, g) 被编码为低维瓶颈激活$bold(z)_(t - 1) in bb(R)^22$，然后通过 (8.25) 解码，给出对数死亡率的预测$\( hat(Y)_(x \, t) \)_(0 lt.eq x lt.eq 99)$。它并不完全是自编码器，因为响应与输入不同，我们根据上一日历年 t − 1 年末可获得的信息 z#sub[t−1];，预测下一个日历年 t 的对数死亡率。与 LC 死亡率模型相比，我们不再依赖两步法：先用 SVD 拟合参数，再进行带漂移的随机游走外推。该编码器-解码器网络同时执行这两个步骤。

我们使用可用的数据拟合该网络架构。我们有 r = 11′990 个网络参数。基于 τ = 5 年的回看期，对每个总体 p = (c, g) 我们有 2003 − 1950 − τ + 1 = 49 个观测。因此，我们总共有 784 个观测$(bold(x)_(t - tau : t - 1) \, c \, g \, \( Y_(x \, t) \)_(0 lt.eq x lt.eq 99))$。我们使用梯度下降算法的 nadam 版本拟合该网络。我们选择训练集与验证集按 8:2 划分，并考察 10’000 个梯度下降轮次。一个关键观察是，该算法收敛相当缓慢，且未表现出任何过拟合迹象，即没有强烈的提前停止需求。这似乎令人惊讶，因为我们有 11’990 个参数而仅有 784 个观测。有几个重要因素使这一方法行之有效。特征和观测本身是高维的，低维编码（压缩）带来了自然正则化；此外，这与线性激活函数相结合，见 Listing 8.2 第 15 和 19 行。梯度下降拟合具有一定的惰性，而且在高维情形下，相对于较平滑的高维数据的高维问题似乎不会对各个分量过拟合，因为梯度在各个偏导数上并不十分敏感。这些高维方法只有在拥有足够多的总体可供学习时才有效；这里我们有 16 个总体，Perla 等\[301\] 甚至使用了 76 个总体。

由于每次梯度下降拟合仍涉及若干随机因素，我们考虑 nagging 预测器 (7.44)，即对 10 个已拟合网络取平均，见第 7.4.4 节。2004 至 2018 各日历年的样本外预测结果，即 t \> t#sub[1]; = 2004，列于表 8.2。这些结果验证了该 LSTM 方法的适用性。在女性总体上，该方法在 8 种情形中的 6 种优于 LC 模型；在男性总体上，在 8 种情形中的 7 种优于 LC 模型；仅对法国总体，该 LSTM 方法似乎存在一些困难（与 LC 模型相比）。请注意，这些是样本外数值，因为 LSTM 仅使用 2004 年之前的数据进行拟合。此外，我们未对原始死亡率 M#sub[x,t];, t ≤ 2003 进行预处理，并且预测采用提前一期的预测方法递归进行；我们还参见 (8.22)。对结果更详细的分析表明，LC 方法与 LSTM 方法在女性方面表现相当相似。对于男性，LSTM 预测明显优于 LC 模型预测；这种优势跨越不同年龄 x 和不同日历年 t ≥ 2004。

#tab("8.2", [日历年 2004 ≤ t ≤ 2018 的样本外均方损失比较；数值以 10#super[−4]; 为单位], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LC 女性]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LSTM 女性]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LC 男性]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[LSTM 男性]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[奥地利 AUT]],
  table.cell(align: left + horizon)[0.765],
  table.cell(align: left + horizon)[0.312],
  table.cell(align: left + horizon)[2.527],
  table.cell(align: left + horizon)[1.169],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[比利时 BE]],
  table.cell(align: left + horizon)[0.371],
  table.cell(align: left + horizon)[0.311],
  table.cell(align: left + horizon)[2.835],
  table.cell(align: left + horizon)[0.960],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[瑞士 CH]],
  table.cell(align: left + horizon)[0.654],
  table.cell(align: left + horizon)[0.478],
  table.cell(align: left + horizon)[1.609],
  table.cell(align: left + horizon)[1.134],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[西班牙 ESP]],
  table.cell(align: left + horizon)[1.446],
  table.cell(align: left + horizon)[0.514],
  table.cell(align: left + horizon)[1.742],
  table.cell(align: left + horizon)[0.245],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[法国 FRA]],
  table.cell(align: left + horizon)[0.175],
  table.cell(align: left + horizon)[1.684],
  table.cell(align: left + horizon)[0.333],
  table.cell(align: left + horizon)[0.363],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[意大利 ITA]],
  table.cell(align: left + horizon)[0.179],
  table.cell(align: left + horizon)[0.330],
  table.cell(align: left + horizon)[0.874],
  table.cell(align: left + horizon)[0.320],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[荷兰 NL]],
  table.cell(align: left + horizon)[0.426],
  table.cell(align: left + horizon)[0.315],
  table.cell(align: left + horizon)[1.978],
  table.cell(align: left + horizon)[0.601],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[葡萄牙 POR]],
  table.cell(align: left + horizon)[2.097],
  table.cell(align: left + horizon)[0.464],
  table.cell(align: left + horizon)[1.848],
  table.cell(align: left + horizon)[1.239]
)
]])

这种LSTM方法的优势在于，我们可以通过处理原始数据直接进行预测。与LC方法相比，其劣势在于LSTM网络方法更复杂且更耗时。此外，与LC方法不同，我们无法（轻易地）评估预测不确定性。在LC方法中，预测不确定性是通过评估外推的不确定性以及参数估计的不确定性而获得的，例如使用自助法。LSTM方法不够稳健（至少在我们的数据上如此），无法提供任何合理的不确定性估计。

我们通过分析解码器(8.25)的函数形式来结束本节和本示例。我们观察到，该解码器与LC模型假设(7.63)有很大相似性。

#dmath($ hat(Y)_(x \, t) & = & beta_x^0 + beta_x^C bold(e)^(upright(C)) \( c \) + beta_x^G bold(e)^(upright(G)) \( g \) + ⟨bold(beta)_x \, bold(z)_(t - 1)^(upright(\[ L S T M \]))⟩ \,\
log \( mu_(x \, t)^(\( p \)) \) & = & a_x^(\( p \)) + b_x^(\( p \)) k_t^(\( p \)) . $)

LC模型考虑每个种群 p = (c, g) 和每个年龄 x 的平均死亡力$a_x^(\( p \)) in bb(R)$；LSTM架构具有相同的项$beta_x^0 + beta_x^C bold(e)^(upright(C)) \( c \) + beta_x^G bold(e)^(upright(G)) \( g \)$。在LC模型中，死亡力的变化由依赖于种群的项$b_x^(\( p \)) k_t^(\( p \))$来考虑，而LSTM架构具有项$chevron.l bold(beta)_x \, bold(z)_(t - 1)^(upright(\[ L S T M \])) chevron.r$。后一项也依赖于种群，因为LSTM单元直接处理来自不同种群 p 的原始死亡数据 M#sub[x,t];。注意，这是LSTM架构中唯一依赖于时间 t 的项。我们得出结论，这两种预测方法的主要区别在于如何处理过去的死亡观测。除此之外，总体结构相同。
