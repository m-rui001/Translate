#import "../template.typ": *

= 附录 A　网络的技术结果

读者可能已经注意到，对于广义线性模型（GLM），我们已经建立了一套渐近理论，它既使我们能够评估预测器的质量，也使我们能够验证拟合模型。对于网络，目前还不存在这样的理论；本附录的目的是给出更多关于前馈神经网络（FN）及其估计量的渐近行为的技术性结果，这些结果可能导向一种渐近理论。希望本附录能激发这一统计建模领域的进一步研究。

== 12.1　普适性定理

我们给出浅层 FN 网络的普适性定理的一个具体版本；参见第 7.2.2 节的讨论。本节遵循 Hornik 等\[192\] 的论述。选择输入维数$q_0 in bb(N)$，并考虑所有仿射函数构成的集合

#dmath($ cal(A)^(q_0) = {A : { 1 } times bb(R)^(q_0) arrow.r bb(R) \; quad bold(x) mapsto A \( bold(x) \) = chevron.l bold(w) \, bold(x) chevron.r \, med bold(w) in bb(R)^(q_0 + 1)} \, $)

我们在特征中添加第 0 个分量以表示截距。选择一个可测（激活）函数$phi.alt : bb(R) arrow.r bb(R)$，并定义

#dmath($ Sigma^(q_0) \( phi.alt \) = {f : { 1 } times bb(R)^(q_0) arrow.r bb(R) \; med bold(x) mapsto f \( bold(x) \) = sum_(j = 0)^(q_1) beta_j phi.alt \( A_j \( bold(x) \) \) \, med A_j in cal(A)^(q_0) \, beta_j in bb(R) \, q_1 in bb(N)} . $)

这是所有浅层 FN 网络 f(x) = 〈β, z#super[(1:1)];(x)〉 构成的集合，其激活函数为 ϕ，输出采用线性激活，见式(7.8)；输出的截距分量被并入第 0 个分量 j = 0。此外，我们定义网络

#dmath($ Sigma Pi^(q_0) \( phi.alt \) = #scale(x: 180%, y: 180%)[{] f : { 1 } times bb(R)^(q_0) arrow.r bb(R) \; med bold(x) mapsto f \( bold(x) \) = sum_(j = 0)^(q_1) beta_j product_(k = 1)^(l_j) phi.alt \( A_(j \, k) \( bold(x) \) \) \,\
A_(j \, k) in cal(A)^(q_0) \, med beta_j in bb(R) \, med l_j in bb(N) \, med q_1 in bb(N) #scale(x: 180%, y: 180%)[}] . $)

通过令 l#sub[j]; = 1（对所有 0 ≤ j ≤ q#sub[1];），后一类网络包含前一类网络$Sigma^(q_0) \( phi.alt \) subset Sigma Pi^(q_0) \( phi.alt \)$。我们将先为网络$Sigma Pi^(q_0) \( phi.alt \)$证明一个普适性定理，然后再为浅层 FN 网络$Sigma^(q_0) \( phi.alt \)$证明该定理。

#envblock([定义 12.1], [
若函数$phi.alt : bb(R) arrow.r \[ 0 \, 1 \]$非递减，且满足 lim#sub[x→−∞]; ϕ(x) = 0 和 lim#sub[x→∞]; ϕ(x) = 1，则称其为压缩函数。
])

由于压缩函数至多有可数多个间断点，因此它们是可测的；sigmoid 激活与阶跃函数激活分别给出了连续和不连续的示例，见表7.1。

#envblock([引理 12.2], [
sigmoid 激活函数的 Lipschitz 常数为 1/4。
])

#envblock([证明], [
sigmoid 函数的导数由 ϕ#super[′]; = ϕ(1 − ϕ) 给出。由此得到二阶导数 ϕ#super[′′]; = ϕ#super[′];− 2ϕϕ#super[′]; = ϕ#super[′];(1 − 2ϕ)。后者在 ϕ(x) = 1∕2 时为零。这说明 ϕ 的最大斜率在 x = 0 处取得，且为 ϕ#super[′];(0) = 1∕4。□
])

我们用$cal(C) \( bb(R)^(q_0) \)$表示从${ 1 } times bb(R)^(q_0)$到$bb(R)$的所有连续函数构成的集合，用$cal(M) \( bb(R)^(q_0) \)$表示从${ 1 } times bb(R)^(q_0)$到$bb(R)$的所有可测函数构成的集合。若可测激活函数 ϕ 连续，则有$Sigma Pi^(q_0) \( phi.alt \) subset cal(C) \( bb(R)^(q_0) \)$；否则有$Sigma Pi^(q_0) \( phi.alt \) subset cal(M) \( bb(R)^(q_0) \)$。

#envblock([定义 12.3], [
称子集$S subset cal(M) \( bb(R)^(q_0) \)$在$cal(C) \( bb(R)^(q_0) \)$中紧集上一致稠密，如果对每个紧子集$K subset { 1 } times bb(R)^(q_0)$，集合 S 在$cal(C) \( bb(R)^(q_0) \)$中是 ρ#sub[K];-稠密的，即对所有 𝜖 \> 0 和所有$g in cal(C) \( bb(R)^(q_0) \)$，存在 f ∈ S 使得

#dmath($ rho_K \( g \, f \) = sup_(bold(x) in K) lr(|g \( bold(x) \) - f \( bold(x) \)|) < epsilon.alt . $)
])

#envblock([定理 12.4（Hornik 等\[192\] 中的定理 2.1）], [
假设 ϕ 是非常值连续激活函数。则$Sigma Pi^(q_0) \( phi.alt \) subset cal(C) \( bb(R)^(q_0) \)$在$cal(C) \( bb(R)^(q_0) \)$中紧集上一致稠密。
])

#envblock([证明], [
证明基于 Stone–Weierstrass 定理。我们简要回顾 Stone–Weierstrass 定理。假设$cal(A)$是定义在集合 E 上的一族实函数。若$cal(A)$对加法、乘法和数乘封闭，则称其为代数。若对每个满足 x ≠ z 的 x, z ∈ E，存在函数$A in cal(A)$使得 A(x) ≠ A(z)，则称族$cal(A)$在 E 中分离点。若对所有 x ∈ E，存在函数$A in cal(A)$使得 A(x) ≠ 0，则称族$cal(A)$在 E 的任意点处不消失。

设$cal(A)$是紧集 K 上的连续实函数代数。Stone–Weierstrass 定理表明，若$cal(A)$在 K 中分离点且在 K 的任意点处不消失，则$cal(A)$在 K 上所有连续实函数构成的空间中是 ρ#sub[K];-稠密的。

任取紧集$K subset { 1 } times bb(R)^(q_0)$。对任意激活函数 ϕ，$Sigma Pi^(q_0) \( phi.alt \)$显然是一个代数。因此只需证明该代数分离点且在任意点处不消失。首先，选取 x, z ∈ K 使得 x ≠ z。由于 ϕ 非常值，我们可以选取$a \, b in bb(R)$使得 ϕ(a) ≠ ϕ(b)。接着选取$A in cal(A)^(q_0)$使得 A(x) = a 且 A(z) = b。于是 ϕ(A(x)) ≠ ϕ(A(z))，且$Sigma Pi^(q_0) \( phi.alt \)$分离点。其次，由于 ϕ 非常值，我们可以选取$a in bb(R)$使得 ϕ(a) ≠ 0。此外，选择权重。于是对于这个$A in cal(A)^(q_0)$，对任意 x ∈ K 有 A(x) = 〈w, x〉 = a。因此 ϕ(A(x)) ≠ 0，所以$Sigma Pi^(q_0) \( phi.alt \)$在 K 的任意点处不消失。于是由 Stone–Weierstrass 定理并结合假设 ϕ 连续，命题得证。□
])

为使定理12.4成立，激活函数ϕ可以是任意连续且非常值的函数，即它不必是压缩函数。这相当一般，但排除了阶跃函数激活，因为它不连续。然而，对于压缩函数，连续性并非必需，并且仍可得到$Sigma Pi^(q_0) \( phi.alt \)$在$cal(C) \( bb(R)^(q_0) \)$中在紧集上一致稠密的性质，这已在Hornik等\[192\]的定理2.3中得到证明。下面的定理也不要求连续性，即我们不需要$Sigma^(q_0) \( phi.alt \) subset cal(C) \( bb(R)^(q_0) \)$，因为ϕ只需是可测的（并且是压缩的）。

#envblock([定理12.5（万能性，Hornik等\[192\]中的定理2.4）], [
假设ϕ是压缩激活函数。$Sigma^(q_0) \( phi.alt \)$在$cal(C) \( bb(R)^(q_0) \)$中在紧集上一致稠密。
])

#envblock([证明概要], [
对于（连续的）余弦激活函数选择$cos  \( dot.op \)$，定理12.4适用于$Sigma Pi^(q_0) \( cos \)$。反复应用三角恒等式$cos  \( a \) cos  \( b \) = cos  \( a + b \) - cos  \( a - b \)$，可将任意三角多项式$product_(k = 1)^(l_j) cos  \( A_(j \, k) \( bold(x) \) \)$改写为$sum_(t = 1)^T alpha_t cos  \( A_t \( bold(x) \) \)$，其中$A_t in cal(A)^(q_0)$、$alpha_t in bb(R)$和$T in bb(N)$选取适当。这使我们能够确定$Sigma^(q_0) \( cos \) = Sigma Pi^(q_0) \( cos \)$。作为定理12.4的推论，浅层FN网络$Sigma^(q_0) \( cos \)$在$cal(C) \( bb(R)^(q_0) \)$中在紧集上一致稠密。

剩余部分依赖于对余弦激活函数的逼近。首先，Hornik等\[192\]的引理A.2表明，对于任意连续压缩函数ψ和任意𝜖 \> 0，存在$H_epsilon.alt \( x \) = sum_(j = 1)^(q_1) beta_j phi.alt \( w_0^j + w_1^j x \) in Sigma^1 \( phi.alt \)$、$x in bb(R)$，使得

#eqn("12.1", $ sup_(x in bb(R)) lr(|psi \( x \) - H_epsilon.alt \( x \)|) < epsilon.alt . $)

证明参见Hornik等\[192\]的引理A.2；它利用了ψ是连续压缩函数这一事实，这意味着对每个δ ∈ (0, 1)，存在m \> 0，使得ψ(−m) \< δ且ψ(m) \> 1 − δ。随后在(−m, m)上构造ψ的逼近H#sub[𝜖]; ∈ Σ#super[1];(ϕ)，以使误差界成立（且δ足够小）。

其次，选择𝜖 \> 0和M \> 0，存在cos#sub[M,𝜖]; ∈ Σ#super[1];(ϕ)，使得

#eqn("12.2", $ sup_(x in \[ - M \, M \]) lr(|cos  \( x \) - cos_(M \, epsilon.alt) \( x \)|) < epsilon.alt . $)

这是Hornik等\[192\]的引理A.3；为证明它，我们考虑Gallant–White \[150\]的余弦压缩函数，对于$x in bb(R)$

#dmath($ chi \( x \) = 1 / 2 (1 + cos (x + frac(3 pi, 2))) upright(bold(1))_({ - pi \/ 2 lt.eq x lt.eq pi \/ 2 }) + upright(bold(1))_({ x > pi \/ 2 }) in \[ 0 \, 1 \] . $)

这是一个连续压缩函数。对余弦压缩函数χ的有限个仿射平移版本进行加、减和缩放，可以在\[−M, M\]上精确复现余弦函数。断言(12.2)随后可由以下事实推出：我们需要有限个余弦压缩函数χ才能在\[−M, M\]上复现余弦函数、三角不等式，以及（连续的）余弦压缩函数可利用(12.1)在Σ#super[1];(ϕ)中被任意好地逼近。

最后一步是将所有内容拼合起来。考虑$sum_(t = 1)^T alpha_t cos  \( A_t \( bold(x) \) \)$，它在紧集$K subset { 1 } times bb(R)^(q_0)$上以给定容差𝜖∕2逼近给定的连续函数$g in cal(C) \( bb(R)^(q_0) \)$。选择M \> 0，使得对所有1 ≤ t ≤ T，有A#sub[t];(K) ⊂ \[−M, M\]。注意，可以找到这样的M，因为K是紧的、A#sub[t];是连续的且T有限。定义$T' = T sum_(t = 1)^T \| alpha_t \| < oo$。由(12.2)，我们随后可以选择$cos_(M \, epsilon.alt \/ \( 2 T' \)) in Sigma^1 \( phi.alt \)$，使得

#dmath($ sup_(bold(x) in K) lr(|sum_(t = 1)^T alpha_t cos  \( A_t \( bold(x) \) \) - sum_(t = 1)^T alpha_t cos_(M \, epsilon.alt \/ \( 2 T' \)) \( A_t \( bold(x) \) \)|) < epsilon.alt \/ 2 . $)

这就完成了证明。□
])

== 12.2　相合性与渐近正态性

普适性定理 12.5 告诉我们，任意紧支撑连续函数都可以用一个足够大的浅层 FN 网络任意好地逼近，例如采用 sigmoid 激活函数 ϕ。接下来的自然问题是，我们能否从服从真实但未知回归函数 x↦μ#sub[0];(x) 的数据 (Y#sub[i];, x#sub[i];)#sub[i≥1]; 中学习这些逼近，换言之，对于某一类学习方法，我们是否具有相合性。这正是例如 White \[379, 380\]、Barron \[26\]、Chen–Shen \[73\]、Döhler–Rüschendorf \[109\] 和 Shen 等\[336\] 所讨论的问题。这将代数上的普适性问题转化为关于相合性的统计问题。

假设真实数据模型满足

#eqn("12.3", $ Y = mu_0 \( bold(x) \) + epsilon = bb(E) \[ Y \| bold(x) \] + epsilon \, $)

其中$mu_0 : cal(X) arrow.r bb(R)$是紧集$cal(X) subset { 1 } times bb(R)^(q_0)$上的连续回归函数，中心化误差 ε 满足对某个 δ \> 0 的$bb(E) \[ \| epsilon \| zws^(2 + delta) \] < oo$，且与 x 独立。现在的问题是，我们能否从满足 (12.3) 的独立数据 (Y#sub[i];, x#sub[i];)，1 ≤ i ≤ n，中学习这个（真实）回归函数 μ#sub[0];。本节始终使用平方误差损失函数 L(y, a) = (y − a)#super[2];。对于给定数据，这导致求解

#eqn("12.4", $ tilde(mu)_n = arg min_(mu in cal(C) \( cal(X) \)) 1 / n sum_(i = 1)^n L \( Y_i \, mu \( bold(x)_i \) \) = arg min_(mu in cal(C) \( cal(X) \)) 1 / n sum_(i = 1)^n \( Y_i - mu \( bold(x)_i \) \)^2 \, $)

其中$cal(C) \( cal(X) \)$表示紧集$cal(X) subset { 1 } times bb(R)^(q_0)$上的连续函数集合。主要问题是，当样本量 n 增大时，估计量$tilde(mu)_n$是否逼近真实回归函数 μ#sub[0];。

通常，连续函数族$cal(C) \( cal(X) \)$过于丰富，以至于无法求解优化问题 (12.4)，并且其解可能具有不理想的性质。特别是，对任何样本量 n，(12.4) 的解都会对数据过拟合，且相合性不成立，参见例如 Chen \[72\] 的第 2.2.1 节。因此，需要在（精心选择的）较小集合$cal(S)_n subset cal(C) \( cal(X) \)$上进行优化。例如，$cal(S)_n$可以是最大宽度 q#sub[1]; = q#sub[1];(n) 的浅层 FN 网络集合，其中宽度取决于数据的样本量 n。从非参数意义上考虑这个回归问题，我们让这些集合$cal(S)_n$随样本量 n 增大。这一思想归功于 Grenander \[172\]，称为 μ#sub[0]; 的筛估计量方法。对于$d in bb(N)$、Δ \> 0、$tilde(Delta) > 0$和激活函数 ϕ，我们定义

#dmath($ cal(S) \( d \, Delta \, tilde(Delta) \, phi.alt \) = {f in Sigma^(q_0) \( phi.alt \) \; med q_1 = d \, med sum_(j = 0)^(q_1) \| beta_j \| lt.eq Delta \, med max_(1 lt.eq j lt.eq q_1) sum_(l = 0)^(q_0) \| w_(l \, j) \| lt.eq tilde(Delta)} . $)

这些集合$cal(S) \( d \, Delta \, tilde(Delta) \, phi.alt \)$是宽度给定为 q#sub[1]; = d 的浅层 FN 网络，并对网络参数施加某些限制。#footnote[$cal(S) \( d \, Delta \, tilde(Delta) \, phi.alt \)$中的界$sum_(j = 0)^(q_1) \| beta_j \| lt.eq Delta$使我们能够将这组浅层 FN 网络视为函数族$cal(S)_0 \( phi.alt \) = {bold(x) mapsto phi.alt \( A \( bold(x) \) \) \; med A in cal(A)^(q_0)}$的对称凸包，参见 Van der Vaart–Wellner \[364\] 中的第 2.6.3 节。如果我们选择递增激活函数 ϕ，则该函数族 ϕ ∘ A 是固定递增函数 ϕ 与函数 A 的有限维向量空间$cal(A)^(q_0)$的复合。这意味着$cal(S)_0 \( phi.alt \)$是一个 VC 类，即它具有有限的 Vapnik–Chervonenkis（VC）维数\[365\]；另见 Döhler–Rüschendorf \[109\] 中的条件 A 和定理 2.1。这个 VC 类在许多证明中是一个重要性质，因为它导致函数空间的有限覆盖（度量熵），从而允许将极限定理应用于点过程，我们参见 Van der Vaart–Wellner \[364\]。] 然后我们选择递增序列 (d#sub[n];)#sub[n≥1];、(Δ#sub[n];)#sub[n≥1]; 和$\( tilde(Delta)_n \)_(n gt.eq 1)$，从而得到递增的筛序列（随 n 增大而变得更精细）

#dmath($ dots.h.c subset.eq cal(S)_n \( phi.alt \) =^(upright("def.")) cal(S) \( d_n \, Delta_n \, tilde(Delta)_n \, phi.alt \) subset.eq cal(S)_(n + 1) \( phi.alt \) =^(upright("def.")) cal(S) \( d_(n + 1) \, Delta_(n + 1) \, tilde(Delta)_(n + 1) \, phi.alt \) subset.eq dots.h.c $)

以下推论是定理 12.5 的一个简单结果。

#envblock([推论 12.6], [
假设 ϕ 是压缩型激活函数，并令递增序列 (d#sub[n];)#sub[n≥1];、(Δ#sub[n];)#sub[n≥1]; 和$\( tilde(Delta)_n \)_(n gt.eq 1)$在 n →∞ 时趋于无穷。则$union.big_(n gt.eq 1) cal(S)_n \( phi.alt \)$在$cal(C) \( cal(X) \)$中一致稠密。
])

该推论表明，对于任意回归函数$mu_0 in cal(C) \( cal(X) \)$，我们都能找到$n in bb(N)$和$mu_n in cal(S)_n \( phi.alt \)$，使得 μ#sub[n]; 任意接近 μ#sub[0];；注意，所有函数在紧集$cal(X)$上连续，并且在这种情况下，一致稠密意味着$rho_(cal(X))$-稠密。若对所有 n 都有 Δ#sub[n]; ≡ Δ \> 0，则推论 12.6 不成立。在这种情况下，我们只能逼近较小的函数类$overline(union.big_(n gt.eq 1) cal(S)_n \( phi.alt \)) subset cal(C) \( cal(X) \)$。这将在下文的某种情形中使用。

对于递增序列 (d#sub[n];)#sub[n≥1];、(Δ#sub[n];)#sub[n≥1]; 和$\( tilde(Delta)_n \)_(n gt.eq 1)$，我们定义筛估计量$\( hat(mu)_n \)_(n gt.eq 1)$为

#eqn("12.5", $ hat(mu)_n = arg min_(mu in cal(S)_n \( phi.alt \)) 1 / n sum_(i = 1)^n L \( Y_i \, mu \( bold(x)_i \) \) . $)

在以下假设下，可以证明一个相合性定理。

#envblock([假设 12.7], [
选取一个完备概率空间$\( Omega \, cal(A) \, bb(P) \)$ #footnote[概率空间$\( Omega \, cal(A) \, bb(P) \)$是完备的，如果对于任意满足$bb(P) \[ B \] = 0$的$bb(P)$-零测集$B in cal(A)$以及每个子集 A ⊂ B，都有$A in cal(A)$。] 和$cal(X) = { 1 } times \[ 0 \, 1 \]^(q_0)$。
])

#numlist((
[
(1)
假设$mu_0 in cal(C) \( cal(X) \)$。假设 (Y#sub[i];, X#sub[i];)#sub[i≥1]; 在$\( Omega \, cal(A) \, bb(P) \)$上为 i.i.d.，服从回归结构 (12.3)，其中 ε#sub[i]; 中心化，对某个 δ \> 0 具有$bb(E) \[ \| epsilon_i \| zws^(2 + delta) \] < oo$，且与 X#sub[i]; 独立。令 σ#super[2]; = Var(ε#sub[i];) \< ∞。
],
[
(2)
激活函数 ϕ 是 sigmoid 函数。
],
[
(3)
序列 (d#sub[n];)#sub[n≥1];、(Δ#sub[n];)#sub[n≥1]; 和$\( tilde(Delta)_n \)_(n gt.eq 1)$递增，并且当 n →∞ 时在$d_n Delta_n^2 log \( d_n Delta_n \) = o \( n \)$下趋于无穷。
]
,))

我们将在下文给出的大多数结果对 Lipschitz 激活函数成立。sigmoid 激活函数是 Lipschitz 的，见引理 12.2。

以下考虑基于伪范数，给定 (X#sub[i];)#sub[1≤i≤n];，

#dmath($ parallel mu parallel_n = sqrt(1 / n sum_(i = 1)^n \( mu \( bold(X)_i \) \)^2) #h(2em) upright("对所有 ") mu in cal(C) \( cal(X) \) . $)

这是一个伪范数，因为它是正的$∥mu∥ zws_n gt.eq 0$、绝对齐次的$∥a mu∥ zws_n = \| a \| ∥mu∥ zws_n$且三角不等式成立，但它不是正定的，因为$∥mu∥ zws_n = 0$并不意味着 μ 是零函数（即它不是点分离的）。该伪范数$∥dot.op∥ zws_n$依赖于（随机的）特征 (X#sub[i];)#sub[1≤i≤n];，因此，后续涉及该伪范数的陈述依概率成立。以下结果给出了相合性，并表明真实的回归函数 μ#sub[0]; 确实可以从 i.i.d. 数据中学习得到。

#envblock([定理 12.8（相合性，Shen 等\[336\] 的定理 3.1）], [
在假设12.7下，(12.5)中的筛估计量$\( hat(mu)_n \)_(n gt.eq 1)$存在。当 n→∞ 时，我们有依概率相合性$∥hat(mu)_n - mu_0∥ zws_n arrow.r 0$，即对所有 𝜖 \> 0

#dmath($ lim_(n arrow.r oo) bb(P) [∥hat(mu)_n - mu_0∥ zws_n > epsilon.alt] = 0 . $)
])

#envblock([注记12.9], [
#bullist((
[
对于FN网络，这样的相合性结果最早在White \[380\]的定理3.3中得到证明，不过是在略有不同的空间和略有不同的假设下。Döhler–Rüschendorf \[109\]针对相关点过程情形、White \[380\]和Chen–Shen \[73\]针对时间序列也获得了类似的相合性结果。
],
[
假设12.7的第(3)项给出了浅层FN网络的复杂度上界，这些上界是数据样本量 n 的函数，从而在渐近意义下它们不会对数据过拟合。这些界为增长速率的选择留有很大自由度，不同的选择可能导致不同的收敛速度。例如，对任意小的 δ#super[′]; \> 0，假设12.7的条件对$Delta_n = O \( log n \)$和$d_n = O \( n^(1 - delta') \)$成立。在这些选择下，浅层FN网络的复杂度 d#sub[n]; 增长得相当快。White \[380\] 的表1给出了一些例子：例如，若对于 n = 100 个数据点，我们有一个含5个神经元的浅层FN网络，则这些量级在 n = 10#super[′];000 时支持477个神经元，在 n = 1#super[′];000#super[′];000 个数据点时支持45’600个神经元（针对 δ#super[′]; = 0.01 的特定选择）。当然，这些数字并未对（浅层）FN网络规模的选择提供任何实际指导。
],
[
定理12.8要求我们能够显式计算筛估计量$hat(mu)_n$，即(12.5)中目标函数的全局极小值点。在实际应用中，依赖梯度下降算法时，通常并非如此。因此，定理12.8主要具有理论价值，它表明在FN网络内学习真实回归函数 μ#sub[0]; 是可能的。
]
,))
])

#envblock([定理12.8的证明概要], [
该定理的证明基于 White–Woolridge \[381\] 中的一个定理，该定理指出：如果我们有一个由$cal(C) \( cal(X) \)$的紧子集组成的序列$\( cal(S)_n \( phi.alt \) \)_(n gt.eq 1)$，并且如果$L_n : Omega times cal(S)_n \( phi.alt \) arrow.r overline(bb(R))$是一个$cal(A) times.o cal(B) \( cal(S)_n \( phi.alt \) \) \/ cal(B) \( overline(bb(R)) \)$-可测序列，n ≥ 1，且对所有 ω ∈ Ω，L#sub[n];(ω, ⋅) 在$cal(S)_n \( phi.alt \)$上是下半连续的，那么，存在$hat(mu)_n : Omega arrow.r cal(S)_n \( phi.alt \)$为$cal(A) \/ cal(B) \( cal(S)_n \( phi.alt \) \)$-可测的，使得对每个 ω ∈ Ω 均成立。为证明$cal(S)_n \( phi.alt \)$在$cal(C) \( cal(X) \)$中的紧性，我们需要 d#sub[n]; 和 Δ#sub[n]; 对任意 n 都是有限的。这便给出了筛估计量的存在性；详情参见 Shen et al. \[336\] 中的引理2.1和推论2.1。相合性结果的证明随后利用 (d#sub[n];)#sub[n≥1]; 和 (Δ#sub[n];)#sub[n≥1]; 的增长速率；证明详情参见 Shen et al. \[336\] 中的定理3.1。□
])

下一步是分析筛估计量$hat(mu)_n arrow.r mu_0$当 n →∞ 时的收敛速率。这些速率在很大程度上取决于对真实回归函数$mu_0 in cal(C) \( cal(X) \)$的（附加）正则性假设；参见 Chen–Shen \[73\] 第5节中的注3。这里我们给出 Shen 等\[336\] 的一些结果。由定理12.8的证明可知，$cal(S)_n \( phi.alt \)$是$cal(C) \( cal(X) \)$中的紧集。这促使我们考虑对$mu in cal(C) \( cal(X) \)$的最接近近似$pi_n mu in cal(S)_n \( phi.alt \)$。$union.big_(n gt.eq 1) cal(S)_n \( phi.alt \)$在$cal(C) \( cal(X) \)$中的一致稠密性蕴含 π#sub[n]; μ 收敛到 μ。上述筛估计量的收敛速率将取决于$pi_n mu_0 in cal(S)_n \( phi.alt \)$收敛到真实回归函数$mu_0 in cal(C) \( cal(X) \)$的速度。

如果无法确定 (12.5) 的全局最小值，那么通常一个足够精确的近似就足够了。为此引入近似筛估计量。序列$\( hat(mu)_n \)_(n gt.eq 1)$称为近似筛估计量，若

#eqn("12.6", $ 1 / n sum_(i = 1)^n (Y_i - hat(mu)_n \( bold(X)_i \))^2 med lt.eq med inf_(mu in cal(S)_n \( phi.alt \)) 1 / n sum_(i = 1)^n (Y_i - mu \( bold(X)_i \))^2 + O_P \( eta_n \) \, $)

其中 (η#sub[n];)#sub[n≥1]; 是当 n →∞ 时收敛到0的正序列。最后一项 O#sub[P];(η#sub[n];) 表示随机有界性，即对任意 𝜖 \> 0，存在 K#sub[𝜖]; \> 0，使得对所有 n ≥ 1

#dmath($ bb(P) [1 / n sum_(i = 1)^n (Y_i - hat(mu)_n \( bold(X)_i \))^2 - inf_(mu in cal(S)_n \( phi.alt \)) 1 / n sum_(i = 1)^n (Y_i - mu \( bold(X)_i \))^2 > K_epsilon.alt eta_n] < epsilon.alt . $)

#envblock([定理12.10（Shen 等\[336\] 的定理4.1，无证明）], [
设假设12.7成立。若

#dmath($ eta_n = O (min {parallel pi_n mu_0 - mu_0 parallel zws_n^2 \, thin frac(d_n log \( d_n Delta_n \), n) \, thin frac(d_n log n, n)}) \, $)

以下随机有界性对 n ≥ 1 成立

#dmath($ parallel hat(mu)_n - mu_0 parallel_n = O_P (max {parallel pi_n mu_0 - mu_0 parallel_n \, med sqrt(frac(d_n log n, n))}) . $)
])

#envblock([注12.11], [
#bullist((
[
假设12.7蕴含：当 n →∞ 时$d_n log \( d_n Delta_n \) = o \( n \)$。因此，当 n →∞ 时 η#sub[n]; → 0。
],
[
Shen 等\[336\] 的定理4.1中的陈述更为复杂，因为它是在略有不同的假设下表述的。我们的假设足以使筛估计量具有相合性，见定理12.8；并且作出这些假设意味着定理12.10中的收敛速率由 ∥π#sub[n]; μ#sub[0]; − μ#sub[0];∥#sub[n]; 和$\( n^(- 1) d_n log n \)^(1 \/ 2)$的收敛速率决定，参见 Shen 等\[336\] 中的注4.1。
],
[
定理12.10中的收敛速率关键取决于当 n →∞ 时 ∥π#sub[n]; μ#sub[0]; − μ#sub[0];∥#sub[n]; 的速率。若 μ#sub[0]; 位于傅里叶幅值分布具有有限一阶绝对矩的函数（子）空间（记为$cal(F) \( cal(X) \) subset cal(C) \( cal(X) \)$）中，则 Makavoz \[262\] 已证明 ∥π#sub[n]; μ#sub[0]; − μ#sub[0];∥#sub[n]; 至少按$d_n^(- \( q_0 + 1 \) \/ \( 2 q_0 \)) = d_n^(- 1 \/ 2 - 1 \/ \( 2 q_0 \))$衰减；这改进了 Barron \[25\] 所得到的$d_n^(- 1 \/ 2)$的速率。该空间$cal(F) \( cal(X) \)$允许选择$d_n = \( n \/ log n \)^(q_0 \/ \( 2 + q_0 \))$、Δ#sub[n]; ≡ Δ \> 0 和$tilde(Delta)_n equiv tilde(Delta) > 0$，以获得相合性及如下收敛速率，参见 Chen–Shen \[73\] 和 Shen 等\[336\] 中的注4.1，
#dmath($ parallel hat(mu)_n - mu_0 parallel zws_n = O_P \( r_n^(- 1) \) \, $)
对于
#eqn("12.7", $ r_n = (frac(n, log n))^(\( q_0 + 1 \) \/ \( 4 q_0 + 2 \)) #h(2em) n gt.eq 2 . $)
注意 1∕4 ≤ (q#sub[0]; + 1)∕(4q#sub[0]; + 2) ≤ 1∕2。因此，这比典型渐近正态性的平方根规则更慢；例如，当 q#sub[0]; = 1 时，可得 1∕3。有趣的是，Barron \[26\] 提出选择$d_n tilde.op \( n \/ log n \)^(1 \/ 2)$，以获得$\( n \/ log n \)^(- 1 \/ 4)$的近似速率。
另请注意，空间$cal(F) \( cal(X) \)$使我们能够在筛中选取有限的 Δ#sub[n]; ≡ Δ \> 0，因此，这里我们得到的不是筛在连续函数空间$cal(C) \( cal(X) \)$中的稠密性，而只是在傅里叶幅值分布具有有限一阶绝对矩的函数空间$cal(F) \( cal(X) \)$中的稠密性。
]
,))
])

最后一步是建立渐近正态性。为此，我们必须定义浅层 FN 网络$mu in cal(S)_n \( phi.alt \)$的扰动。选取 η#sub[n]; ∈ (0, 1)，并定义函数

#dmath($ tilde(mu)_n \( mu \) = \( 1 - eta_n^(1 \/ 2) \) mu + eta_n^(1 \/ 2) \( mu_0 + 1 \) . $)

这使我们能够陈述以下渐近正态性结果。

#envblock([定理 12.12（Shen 等\[336\] 的定理 5.1，无证明）], [
设定假设 12.7。我们作出以下附加假设：假设 η#sub[n]; = o(n#super[−1];)，并选取 ϱ#sub[n]; 使得我们具有随机有界性$𝜚_n parallel hat(mu)_n - mu_0 parallel zws_n = O_P \( 1 \)$。令以下条件成立：

当 n →∞ 时，我们有如下渐近正态性

#dmath($ 1 / sqrt(n) sum_(i = 1)^n \( hat(mu)_n \( bold(X)_i \) - mu_0 \( bold(X)_i \) \) arrow.r.double cal(N) \( 0 \, sigma^2 \) . $)
])

#numlist((
[
(C1)
$d_n Delta_n log \( d_n Delta_n \) = o \( n^(1 \/ 4) \)$;
],
[
(C2)
$n 𝜚_n^(- 2) \/ Delta_n^delta = o \( 1 \)$;
],
[
(C3)
$sup_(mu in cal(S)_n \( phi.alt \) : parallel mu - mu_0 parallel zws_n lt.eq 𝜚_n^(- 1)) ∥pi_n tilde(mu)_n \( mu \) - tilde(mu)_n \( mu \)∥ zws_n = O_P \( 𝜚_n eta_n \)$;
],
[
(C4)
$sup_(mu in cal(S)_n \( phi.alt \) : parallel mu - mu_0 parallel zws_n lt.eq 𝜚_n^(- 1)) 1 / n sum_(i = 1)^n epsilon_i (pi_n tilde(mu)_n \( mu \) \( bold(X)_i \) - tilde(mu)_n \( mu \) \( bold(X)_i \)) = O_P \( eta_n \)$.
]
,))

定理 12.12 的假设要求浅层 FN 网络具有比相合性结果更慢的增长率 d#sub[n];。Shen 等\[336\] 提出论证：为使渐近正态性结果成立，浅层 FN 网络应增长得更慢，以获得高斯性质；否则筛估计量可能偏向真实函数 μ#sub[0];。另一方面，条件 (C3)–(C4) 给出了网络更低的增长率，使得逼近误差下降得足够快。

若方差参数 σ#super[2]; = Var(ε#sub[i];) 未知，我们可以通过经验方法估计它

#dmath($ hat(sigma)_n^2 = 1 / n sum_(i = 1)^n (Y_i - hat(mu)_n \( bold(X)_i \))^2 . $)

Shen 等\[336\] 中的定理 5.2 证明，该估计量对 σ#super[2]; 是相合的；并且在该估计方差参数下（利用 Slutsky 定理），以及在与定理 12.12 相同的假设下，渐近正态性结果同样成立。

== 12.3　泛函极限定理

Horel–Giesecke \[190\] 将上述渐近结果又向前推进了一步。请注意，定理 12.12 的渐近正态性不能直接用于变量选择，因为该渐近结果是对特征空间$cal(X)$积分的。Horel–Giesecke \[190\] 证明了一个泛函极限定理，我们将在本节中简要回顾。

一个 q#sub[0];-元组称为多重指标，并设定$\| alpha \| = alpha_1 + dots.h + alpha_(q_0)$。定义导数算子

#dmath($ nabla^alpha = frac(partial^(\| alpha \|), partial x_1^(alpha_1) dots.h.c partial x_(q_0)^(alpha_(q_0))) . $)

考虑紧凑特征空间$cal(X) = { 1 } times \[ 0 \, 1 \]^(q_0)$，其中 q#sub[0]; ≥ 3。在该特征空间$cal(X)$上选择分布 ν，并定义 L#super[2]; 空间

#dmath($ L^2 \( cal(X) \, nu \) = {mu : cal(X) arrow.r bb(R) upright(" measurable") \; med bb(E)_nu \[ mu \( bold(X) \)^2 \] = integral_(cal(X)) mu \( bold(x) \)^2 d nu \( bold(x) \) < oo} . $)

接下来，定义针对$k in bb(N)$的索伯列夫空间

#dmath($ W^(k \, 2) \( cal(X) \, nu \) = {mu in L^2 \( cal(X) \, nu \) \; med nabla^alpha mu in L^2 \( cal(X) \, nu \) upright("对所有 ") alpha in bb(N)_0^(q_0) upright(" 满足 ") \| alpha \| lt.eq k} \, $)

其中 ∇#super[α]; μ 是 μ 的弱导数。研究索伯列夫空间的动机在于：当 k 足够大且存在弱导数$nabla^alpha mu in L^2 \( cal(X) \, nu \)$（|α|≤ k）时，我们最终得到 μ 的经典导数，见下文。我们按如下方式定义$mu in W^(k \, 2) \( cal(X) \, nu \)$的索伯列夫范数：

#dmath($ ∥mu∥ zws_(k \, 2) = (sum_(\| alpha \| lt.eq k) bb(E)_nu [(nabla^alpha mu \( bold(X) \))^2])^(1 \/ 2) . $)

赋范索伯列夫空间$\( W^(k \, 2) \( cal(X) \, p \) \, ∥dot.op∥ zws_(k \, 2) \)$是希尔伯特空间。由于我们希望考虑基于梯度的方法，我们考虑如下空间：

#eqn("12.8", $ cal(C)_B^1 \( cal(X) \, nu \) = {mu : cal(X) arrow.r bb(R) upright(" continuously differentiable") \; med ∥mu∥ zws_(floor.l q_0 \/ 2 floor.r + 2 \, 2) lt.eq B} \, $)

对某个正常数 B \< ∞。我们将假设真实回归函数$mu_0 in cal(C)_B^1 \( cal(X) \, nu \)$，因此，真实回归函数具有最大大小为 B 的有界索伯列夫范数$∥dot.op∥ zws_(floor.l q_0 \/ 2 floor.r + 2 \, 2)$。假设它是$cal(X)$的开内部（不包括截距分量），并且 ν 关于勒贝格测度绝对连续，在$cal(X)$上具有严格正且有界的密度（不包括截距分量）。该空间的索伯列夫数为 m = ⌊q#sub[0];∕2⌋ + 2 − q#sub[0];∕2 ≥ 1.5 \> 1。索伯列夫嵌入定理随后告诉我们，对任意函数，存在一个 ⌊m⌋ 次连续可微函数几乎处处等于 μ，因此，等价函数类在其中有一个代表元，⌊m⌋ = 1；这促使我们考虑 (12.8) 中的空间。

在实践中，界 B 需要仔细考虑，因为真实的 μ#sub[0]; 未知。因此，B 应足够大，使得 μ#sub[0]; 包含在空间$cal(C)_B^1 \( cal(X) \, nu \)$中；另一方面，它也不应过大，因为这会削弱下文检验的功效。

我们为 ϕ 选择 sigmoid 激活函数，并考虑针对给定数据 (Y#sub[i];, X#sub[i];)#sub[i]; 的近似筛估计量$\( hat(mu)_n \)_(n gt.eq 1)$，其通过如下方程的解得到：

#eqn("12.9", $ 1 / n sum_(i = 1)^n \( Y_i - hat(mu)_n \( bold(X)_i \) \)^2 lt.eq inf_(mu in cal(S)_n \( phi.alt \)) 1 / n sum_(i = 1)^n \( Y_i - mu \( bold(X)_i \) \)^2 + o_P \( 1 \) \, $)

其中我们允许一个误差项 o#sub[P];(1)，当 n →∞ 时它依概率收敛到零。与 (12.6) 不同，这里我们没有指定误差率。

#envblock([假设 12.13], [
选择完备概率空间$\( Omega \, cal(A) \, bb(P) \)$和$cal(X) = { 1 } times \[ 0 \, 1 \]^(q_0)$。
])

#numlist((
[
(1)
假设对某个 B \> 0 有$mu_0 in cal(C)_B^1 \( cal(X) \, nu \)$，并且 (Y#sub[i];, X#sub[i];)#sub[i≥1]; 在$\( Omega \, cal(A) \, bb(P) \)$上独立同分布，服从回归结构 (12.3)，其中 ε#sub[i]; 中心化，对某个 δ \> 0 满足$bb(E) \[ \| epsilon_i \| zws^(2 + delta) \] < oo$，关于勒贝格测度绝对连续，且与 X#sub[i]; 独立；特征 X#sub[i]; ∼ ν 关于勒贝格测度绝对连续，在$cal(X)$上具有有界且严格正的密度（不包括截距分量）。设 σ#super[2]; = Var(ε#sub[i];) \< ∞。
],
[
(2)
激活函数 ϕ 为 sigmoid 函数。
],
[
(3)
序列 (d#sub[n];)#sub[n≥1]; 递增且趋于无穷，并满足当 n →∞ 时$d_n^(2 + 1 \/ q_0) log \( d_n \) = O \( n \)$，同时 Δ#sub[n]; ≡ Δ \> 0，且对 n ≥ 1 有$tilde(Delta)_n equiv tilde(Delta) > 0$。
],
[
(4)
定义$L_mu \( bold(X) \, epsilon \) = - 2 epsilon \( mu \( bold(X) \) - mu_0 \( bold(X) \) \) + (mu \( bold(X) \) - mu_0 \( bold(X) \))^2$，且该式对 n ≥ 2 成立。
#dmath($ & 1 / sqrt(n) sum_(i = 1)^n (L_(hat(mu)_n) \( bold(X)_i \, epsilon_i \) - bb(E)_nu \[ L_(hat(mu)_n) \( bold(X)_1 \, epsilon_1 \) \])\
 & quad lt.eq inf_(h in C_b^1 \( cal(X) \, nu \)) 1 / sqrt(n) sum_(i = 1)^n (L_(mu_0 + h \/ r_n) \( bold(X)_i \, epsilon_i \) - bb(E)_nu \[ L_(mu_0 + h \/ r_n) \( bold(X)_1 \, epsilon_1 \) \]) + o_P \( r_n^(- 1) \) \, $)
其中 r#sub[n]; 为 (12.7) 中定义的速率。
]
,))

该假设的前三项与假设 12.7 颇为相似，后者在定理 12.8 中提供相合性，并在定理 12.10 中提供收敛速率。假设 12.13 的第 (4) 项需与定理 12.12 的 (C3)–(C4) 相比较，而后者用于得到渐近正态性。(r#sub[n];)#sub[n]; 是使筛估计量依概率收敛到真实回归函数的速率，这一量级用于扰动，另见定理 12.12 中的 (C3)–(C4)。

#envblock([定理 12.14（渐近性，Horel–Gisecke \[190\] 的定理 1，无证明）], [
在假设 12.13 下，近似筛估计量$\( hat(mu)_n \)_(n gt.eq 1)$ (12.9) 在具有$d_nu \( mu \, mu' \) = bb(E)_nu \[ \( mu \( bold(X) \) - mu' \( bold(X) \) \)^2 \]$的度量空间$\( cal(C)_B^1 \( cal(X) \, nu \) \, d_nu \)$中弱收敛：

#dmath($ r_n (hat(mu)_n - mu_0) med arrow.r.double med mu^star.op #h(2em) italic(upright(" 作为 ")) n arrow.r oo \, $)

其中 μ#super[⋆]; 是高斯过程${ G_mu \; med mu in cal(C)_B^1 \( cal(X) \, nu \) }$的$arg max$，该过程的均值为零，协方差函数为$upright(C o v) \( G_mu \, G_(mu') \) = 4 sigma^2 bb(E)_nu \[ mu \( bold(X) \) mu' \( bold(X) \) \]$。
])

#envblock([注 12.15], [
我们强调定理 12.12 与定理 12.14 之间的差异。

#bullist((
[
定理 12.12 给出向高斯随机变量的依分布收敛，而定理 12.14 中的极限是随机函数$bold(x) mapsto mu^star.op \( bold(x) \) = mu_omega^star.op \( bold(x) \)$，ω ∈ Ω；因此，前者的收敛结果对（经验）特征分布进行积分，而后者还允许在特征 x 上进行逐点考察。
],
[
前一个定理不允许对 X 进行变量选择，而后者允许，因为极限函数仍能区分不同的特征值。
],
[
定理 12.14 的证明参见 Horel–Giesecke \[190\]。该证明基于经验点过程的渐近结果；参见 Van der Vaart–Wellner \[364\]。高斯过程${ G_mu \; med mu in cal(C)_B^1 \( cal(X) \, nu \) }$由（全有界）空间$cal(C)_B^1 \( cal(X) \, nu \)$参数化，并且在该紧指标空间上连续。这意味着它取到最大值。最大值的唯一性随后给出随机函数 μ#super[⋆];，它恰好描述$r_n \( hat(mu)_n - mu_0 \)$当 n →∞ 时的极限分布。
]
,))
])

== 12.4　假设检验

定理12.14可用于为特征分量选择提供显著性检验，类似于第5.3.2节中针对GLM给出的LRT和Wald检验。我们定义基于梯度的检验统计量，针对 1 ≤ j ≤ q#sub[0];，并关于(12.9)中给出的近似筛估计量$hat(mu)_n in cal(S)_n \( phi.alt \)$，

#dmath($ Lambda_j^(\( n \)) med = med integral_(cal(X)) (frac(partial hat(mu)_n \( bold(x) \), partial x_j))^2 d nu \( bold(x) \) #h(2em) upright(" 且 ") #h(2em) hat(Lambda)_j^(\( n \)) med = med 1 / n sum_(i = 1)^n (frac(partial hat(mu)_n \( bold(X)_i \), partial x_j))^2 . $)

检验统计量$Lambda_j^(\( n \))$对筛估计量$hat(mu)_n$关于分布ν的偏导数的平方进行积分，而若 X ∼ ν，$hat(Lambda)_j^(\( n \))$可被视为其经验对应物。注意，两个检验统计量都依赖于决定筛估计量$hat(mu)_n$的数据 (Y#sub[i];, X#sub[i];)#sub[1≤i≤n];，见(12.9)。这些检验统计量用于针对真实回归函数$mu_0 in cal(C)_B^1 \( cal(X) \, nu \)$检验如下原假设 H#sub[0]; 对备择假设 H#sub[1];

#eqn("12.10", $ H_0 : lambda_j = bb(E)_nu [(frac(partial mu_0 \( bold(X) \), partial x_j))^2] = 0 #h(2em) upright(" 对 ") #h(2em) H_1 : lambda_j eq.not 0 . $)

我们强调，(12.10)中的表达式 λ#sub[j]; 是一个确定性数值，因此我们使用期望值记号$bb(E)_nu \[ dot.op \]$。这与$Lambda_j^(\( n \))$形成对比，后者仅是在给定数据 (Y#sub[i];, X#sub[i];)#sub[1≤i≤n]; 条件下的条件期望。

#envblock([命题12.16（Horel–Giesecke \[190\]的定理2和命题3，无证明）], [
在假设12.13下，并且在原假设 H#sub[0]; 下，当 n →∞ 时，我们有

#eqn("12.11", $ r_n^2 Lambda_j^(\( n \)) \, med r_n^2 hat(Lambda)_j^(\( n \)) arrow.r.double Psi_j =^(upright("def.")) integral_(cal(X)) (frac(partial mu^star.op \( bold(x) \), partial x_j))^2 d nu \( bold(x) \) . $)
])

为了使用该命题，我们需要能够计算由随机变量 Ψ#sub[j]; 所刻画的极限分布。高斯过程${ G_mu \; med mu in cal(C)_B^1 \( cal(X) \, nu \) }$的最大值点 μ#super[⋆]; 由一个随机函数给出，使得对于所有 ω ∈ Ω，$mu_omega^star.op \( dot.op \)$满足

#dmath($ G_(mu_omega^star.op \( dot.op \)) \( omega \) gt.eq G_mu \( omega \) #h(2em) upright("对所有 ") mu in cal(C)_B^1 \( cal(X) \, nu \) . $)

可以探索离散化和模拟方法，以针对不同的 ω ∈ Ω 逼近该最大值点 μ#super[⋆];，参见 Horel–Giesecke \[190\] 第5.7节。

#numlist((
[
1\.
从$cal(C)_B^1 \( cal(X) \, nu \)$中抽取随机函数 f#sub[k];，k ≥ 1。普适性定理表明，我们应从筛$\( cal(S)_n inter cal(C)_B^1 \( cal(X) \, nu \) \)_(n gt.eq 1)$中抽取这些随机函数 f#sub[k];。这需要抽取浅层 FN 网络的维度 q#sub[1]; 以及相应的网络权重。这为我们提供了候选函数$f_1 \, dots.h \, f_K in cal(C)_B^1 \( cal(X) \, nu \)$，这些候选函数可理解为（全有界）指标空间$cal(C)_B^1 \( cal(X) \, nu \)$的随机覆盖。
],
[
2\.
模拟 K 维多元高斯随机变量 G#super[(t)];（i.i.d.），其均值为零，并具有（经验）协方差矩阵
#dmath($ hat(Sigma) = (1 / n sum_(i = 1)^n f_k \( bold(X)_i \) f_l \( bold(X)_i \))_(1 lt.eq k \, l lt.eq K) . $)
这些随机变量 G#super[(1)];，…，G#super[(T)]; 充当高斯过程${ G_mu \; med mu in cal(C)_B^1 \( cal(X) \, nu \) }$的离散化随机样本。
],
[
3\.
样本 G#super[(t)];（1 ≤ t ≤ T）的经验$arg max$通过以下方式获得
#dmath($ hat(mu)_star.op = arg max_(f_k : med 1 lt.eq k lt.eq K) G_(f_k)^(\( t \)) \, $)
其中，$G_(f_k)^(\( t \))$是 G#super[(t)]; 的第 k 个分量。
],
[
4\.
以下样本$hat(Psi)_j^(\( t \))$（1 ≤ t ≤ T）的经验分布给出了对命题12.16中极限分布的近似。
#dmath($ hat(Psi)_j^(\( t \)) med = med 1 / n sum_(i = 1)^n (frac(partial hat(mu)_t^star.op \( bold(X)_i \), partial x_j))^2 \, $)
即，在零假设 H#sub[0]; 下，我们用$\( hat(Psi)_j^(\( t \)) \)_(1 lt.eq t lt.eq T)$的经验分布近似 (12.11) 的右端。
]
,))

我们以若干评注结束本节。

#envblock([评注12.17], [
#bullist((
[
用于逼近 Ψ#sub[j]; 极限分布的经验近似$\( hat(Psi)_j^(\( t \)) \)_(1 lt.eq t lt.eq T)$的质量，将取决于我们对指标集$cal(C)_B^1 \( cal(X) \, nu \)$的覆盖程度。我们可以尝试利用覆盖定理来控制精度。然而，这往往极具挑战性。上述模拟方法的不足在于，它没有使我们能够控制这种覆盖的质量，也不清楚在模拟方法中如何有效检验 (12.8) 中 B 的 Sobolev 范数条件。我们强调，当我们希望经验地估计 Ψ#sub[j]; 的分布时，这个 Sobolev 范数界$∥f_k∥ zws_(floor.l q_0 \/ 2 floor.r + 2 \, 2) lt.eq B$至关重要；在特殊假设下，Horel–Giesecke \[190\] 在其定理4中证明 Ψ#sub[j]; 按 B#super[2]; 缩放。因此，如果我们对抽样得到的浅层 FN 网络 f#sub[k]; 的 Sobolev 范数没有任何控制，则上述模拟算法对于近似命题12.16中的极限分布就没有用处。
],
[
命题12.16的假设要求 X ∼ ν 在整个特征空间$cal(X)$（不包括截距分量）上具有严格正密度。这是能够捕获整个特征空间$cal(X)$上任意非零偏导数 ∂μ#sub[0];(x)∕∂x#sub[j]; 所必需的。在实际应用中，我们依赖于有限样本 (X#sub[i];)#sub[1≤i≤n];，这可能会存在问题，需要谨慎处理。例如，可能出现样本聚集在两个不相交区域中的情形，比如$C_1 subset cal(X)$和$C_2 subset cal(X)$，因为我们可能有 ν(C#sub[1]; ∪ C#sub[2];) ≈ 1。也就是说，在这种情况下，我们很少会有不位于这两个簇之一的观测 X#sub[i];。如果在这两个簇 x ∈ C#sub[1]; ∪ C#sub[2]; 上 ∂μ#sub[0];(x)∕∂x#sub[j]; = 0，但 μ#sub[0]; 在两个簇之间具有非常陡峭的斜率（即，如果它们在 μ#sub[0]; 方面确实不同），那么对该有限样本的检验将无法发现显著的斜率。
],
[
特征的分布 X ∼ ν 被假定在超立方体$\[ 0 \, 1 \]^(q_0)$上绝对连续，这对于二元特征和分类特征并不满足。
],
[
另一个问题是，命题12.16的检验如何受到特征分量共线性的影响。注意，我们一次只检验一个分量。此外，我们想强调极限随机变量 Ψ#sub[j]; 中的 j-依赖性。这种依赖性是由特征分布 ν 的性质引起的，而该分布在 x 的分量上可能不可交换。
]
,))
])
