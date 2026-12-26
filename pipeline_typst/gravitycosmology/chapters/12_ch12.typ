#import "../template.typ": *
#import "../figures.typ": *

// 第 12 章
#heading(level: 1, outlined: true, bookmarked: true)[第 12 章　原初黑洞与 Higgs 真空衰变]

#chapter-author([Ruth Gregory], [伦敦国王学院物理系，英国伦敦])

#abstract-block[
  相变是日常生活的一部分，但也被认为是宇宙历史的一部分：随着宇宙沉降到其真空态，粒子相互作用的本质发生改变。Higgs 的发现 [1,20] 及其质量测量表明，我们的真空可能并非完全稳定，进一步的相变可能发生。本文基于在奥尔登堡系列研讨会上的报告，回顾如何求这些相变的概率，讨论我关于黑洞如何剧烈改变结果的工作！除结尾简要更新外，本文大部分遵循报告内容。
]

== 1　执行摘要

本工作的动机是观察到相变通常由杂质播种，而理论家用于计算衰变概率的技术 [18,23,24,52] 极其理想化——为使计算可行而假设了巨大的数学简化。对 Higgs 真空而言，一个引人入胜的可能性是 Higgs 的自耦合在大 Higgs 值时可能变为负 [7,9,28,31]，从而得出我们生活在一个亚稳真空中的结论；于是这些理想化计算究竟有多准确的问题就变得非常直接相关！在我综述的工作 [15–17,40] 中，我们取最简单的可能杂质来播种真空衰变：黑洞。它破坏了标准理论描述的对称性，却保持了足够的理论控制，使计算可在很大程度上解析完成。本文的要点是：黑洞极大地改变了计算……

== 2　Coleman 计算

在这一引言性小节中，我们激发并回顾用于计算场论中隧穿振幅的 Euclidean 方法。讨论主要基于 Coleman 的一系列论文 [18,23,24]。

=== 2.1　Euclidean 方法的动机

隧穿现象是独特的量子力学现象——经典上，若粒子能量不足以翻越势垒，它将永远留在一边；然而量子力学上总存在小概率在看似不可翻越的障碍另一侧被发现。计算这一过程的概率是我们在入门量子力学中遇到的首批计算之一——研究一维空间中的不含时 Schrödinger 方程

#eqn("1", $ E Ψ = -frac(planck^2, 2 m) frac(d^2 Ψ, d x^2) + V(x) Ψ $)

其中势具有简单方势垒：

#eqn("2", $ V(x) = cases(0 & x < 0 "或" x > d, V_0 & 0 < x < d) $)

其中 $V_0 > E$。解 $Ψ$ 在势垒外振荡，在势垒下指数变化（见图 1）：

#eqn("3", $ Ψ(x) = cases(I e^(i ω x) + R e^(-i ω x) & x < 0, A e^(Ω x) + B e^(-Ω x) & 0 < x < d, T e^(i ω x) & x > d) $)

其中 $ω^2 = 2 m E \/ planck^2$，$Ω^2 = 2 m (V_0 - E)\/planck^2$。$Ψ$ 及其导数在势垒两侧的连续性给出 4 个边界条件，从而可完全求解波函数。因此粒子隧穿势垒的概率为

#eqn("4", $ frac(|T|^2, |I|^2) = (1 + frac(V_0^2 sinh^2 Ω d, 4 E (V_0 - E)))^(-1) tilde e^(-2 Ω d) $)

它强烈由指数因子主导，该因子表示粒子必须隧穿的势垒强度：

#eqn("5", $ Ω d = integral_0^d sqrt(2 m (V_0 - E)) d x $)

计算这一主导阶指数抑制正是 Euclidean 方法的目标。

现在考虑以下问题。经典粒子位于深度为 $V$ 的方势阱边缘，它落入阱中，把势能转化为动能，穿过阱并从另一侧上升。利用 $1/2 m dot(x)^2 = V$，有

#eqn("6", $ integral sqrt(2 m V) d x = integral sqrt(2 m V) dot(x) d τ = integral sqrt(2 V) d τ = integral (V + 1/2 m dot(x)^2) d τ = S_E $)

但这正是所述点粒子运动的 Euclidean 作用量！对更一般的势，这给出了隧穿振幅计算的直观可视化：翻转势并考虑“粒子”从（现在不稳定的）局域极大值到出口点再返回的经典运动。这一运动称为反弹（bounce）[23]，一维隧穿可容易推广到多维，反弹成为从（翻转 Euclidean 势的）局域极大值到出口点的鞍点轨迹。由 Banks、Bender 与 Wu [3] 发展的最概然逃逸路径图景（见图 2）自然导向 Coleman 等人 [23,52] 的 Euclidean 场论方法。

#figimg("1", [1+1 维 Schrödinger 隧穿计算示意图。], "figures/ch12_fig1.png", width: 56%)
#figimg("2", [从局域假真空的“逃逸”路径是翻转态势空间中的鞍点。], "figures/ch12_fig2.png", width: 46%)

=== 2.2　场论中的隧穿

在量子场论（QFT）中，场通常具有相互作用势，势的极小值代表理论的真空。然而，由于非线性实现的对称性，或势中在野外空间分离存在多个极小值，真空可能并非唯一。由于真空位于不同场值处，从一个极小值隧穿到另一个总能量更低的极小值的过程将产生一级相变，预期通过气泡成核进行。

为求成核概率，可遵循 Euclidean 处方，取运动方程并解析延拓到 Euclidean 时间 $t arrow.r i τ$，找到称为瞬子（instanton）的解，描述假真空内部真真空气泡的形成。为简单起见，讨论简单标量场

#eqn("7", $ L_ϕ = 1/2 (partial ϕ)^2 - V(ϕ) $)

其中 $ϕ$ 是实标量场，$V(ϕ)$ 具有假（局域极小）与真（全局极小）真空的势（见图 3），能量差 $ε$ 相对需穿越的势垒假设很小。照常，以下讨论取 $c = planck = 1$。

在概述完整程序前，先考虑物理动机的问题简化：金发姑娘气泡。考虑半径 $R$ 的气泡涨落到存在。气泡形成需消耗能量，因为真空之间场必须从 $ϕ_F$ 过渡到 $ϕ_T$，经过具有高势能与梯度能的区域；这产生携带能量动量的壁，因此形成有“代价”。另一方面，内部体积能量从 $ε$ 降到零。若气泡小，表面积体积比意味着能量收益太小不足以维持气泡，它会再坍缩。若气泡大，则能量预算允许气泡增长，但最初形成“昂贵”——因此存在“恰到好处”的气泡尺寸，使气泡形成时最初静止。代入细节，记 $σ$ 为气泡壁单位面积能量，能量预算为

#eqn("8", $ δ E = 2 π^2 R^3 σ - (π^2)/2 ε R^4 $)

注意我们在 4 维 Euclidean 空间中，因此气泡是 3-球面。$δ E$ 在 $R = 3 σ / ε$ 处驻定，此时 $δ E = 27 π^2 σ^4 \/ (2 ε^3)$，因此预期气泡在此半径成核，概率为

#eqn("9", $ P tilde e^(-27 π^2 σ^4 \/ (2 ε^3)) $)

事实证明，这一 Coleman 薄壁直觉在提取完整计算本质方面极其高效。

为概述完整计算，需解 Euclidean 场方程

#eqn("10", $ frac(1, ρ^3) frac(d, d ρ) (ρ^3 frac(d ϕ, d ρ)) + frac(partial V, partial ϕ) = 0 $)

其中 $ρ^2 = τ^2 + x^2$ 是 Euclidean $RR^4$ 中离原点的距离。取势近似为

#eqn("11", $ V(ϕ) approx λ/4 (ϕ^2 - η^2)^2 - ε/(2 η) (ϕ - η) $)

其中 $ε << λ η^4$，则 $V$ 有两个局域极小值，约在 $plus.minus η$，真空能量差为 $ε$。到主导阶，$ϕ$ 的运动方程为

#eqn("12", $ dot(dot(ϕ)) + 3/ρ dot(ϕ) + λ ϕ (ϕ^2 - η^2) = 0 $)

可在边界条件 $ρ arrow.r oo$ 时 $ϕ arrow.r -η$、$ϕ(0) approx η$ 下数值求解。执行该积分，解很好地近似为

#eqn("13", $ ϕ tilde η tanh(sqrt(λ/2) η (R - ρ)) $)

其中 $R approx 3 σ / ε$，壁单位面积能量为

#eqn("14", $ σ = 1/R^3 ∫_0^oo ρ^3 (1/2 dot(ϕ)^2 + V(ϕ)) d ρ approx frac(λ η^4, 2 R^3) ∫_0^oo ρ^3 "sech"^4(sqrt(λ/2) η (R - ρ)) d ρ approx frac(λ, 2) (4 η)^3 / 3 $)

这一解析近似对 $sqrt(λ\/2) η R >> 1$ 极好，即使对壁厚得多的势也给出隧穿概率的很好估计。

#figimg("3", [瞬子计算相关的势型示意图。], "figures/ch12_fig3.png", width: 46%)

=== 2.3　带引力的隧穿

前面讨论的关键特征是真空能量对真、假真空不同；但我们知道能量产生引力，因此假真空与真真空具有不同引力行为，气泡壁也具有引力特征。引力的影响最早由 Coleman 与 de Luccia [24] 使用上述薄壁近似算出。这基于 Israel [51] 描述薄壳（此处即气泡壁）引力效应的开创性工作。

首先，对带引力的 Euclidean 方法作一些评论。在 Planck 尺度以下，预期时空本质上是经典的，但引力可通过时空曲率的影响以及量子场对时空的反作用贡献量子效应。通常取某个固定经典背景并在其周围量子化，这是黑洞热力学与宇宙扰动理论所用方法。然而，在更广泛意义上可半量子力学地使用引力，即利用 Gibbons 与 Hawking [36] 的配分函数方法。虽然其哲学需要一些打磨，基本方法清晰：把配分函数扩展到包括 Einstein-Hilbert 作用量：

#eqn("15", $ S_"GH" = -frac(1, 16 π G) ∫_M d^4 x sqrt(g) (R - 2 Λ) + ∫ d^4 x L_"matter" + frac(1, 8 π G) ∫_(partial M) d^3 x sqrt(h) K $)

其中为完整起见已包含（括号中的）Gibbons-Hawking 边界项。在有限温度下 Euclidean 时间有有限周期性，通常对在 $partial M$ 处具有相同边界条件的几何积分。虽然没有处理涨落的明确方法，但路径积分的鞍点是明确的——它们是经典 Euclidean 场方程的解。

在更详细描述 CDL 计算前，先给出瞬子的定性图像。为图示简单，考虑从有限真空能量 $ε$ 到零真空能量隧穿。有限正真空能量是正宇宙学常数，我们知道是 de Sitter 时空。其 Lorentz 描述为嵌入五维时空的双曲面：

#eqn("16", $ w^2 + x^2 + y^2 + z^2 - t^2 = ℓ^2 = 3/(8 π G ε) $)

这里 $ℓ$ 是 de Sitter 时空曲率尺度，与假真空能量关系如示。旋转到 Euclidean 时间后，它成为嵌入 $RR^5$ 的 4-球面（见图 4）。另一方面零真空能量对应 Minkowski 时空，是平坦的。因此我们的瞬子必须切掉 de Sitter 4-球面的一个帽，并用平面替代，如图 4 所示。

#figimg("4", [左：Lorentz 与 Euclidean de Sitter 空间。右：瞬子用平面替代球面帽。界面处的折角代表气泡壁的能量动量。], "figures/ch12_fig4.png", width: 84%)

我们可以像之前一样玩“金发姑娘气泡”游戏，但注意由 (15) 能量可能有引力贡献。首先，壁的代价来自 (15) 中物质贡献，相同：$E_"wall" = 2 π^2 R^3 σ$。其次，从假真空到真真空的朴素能量收益取决于从球面切去的帽体积，由 (15) 的体贡献捕获：

#eqn("17", $ E_"cap"(R) = 2/3 π^2 ε ℓ^4 [2 - 2 (1 - R^2/ℓ^2)^(3\/2) + 3 R^2/ℓ^2] $)

仅用这两项给出包含 de Sitter 弯曲几何的近似答案，但忽略壁引力场导致的（负）引力势能影响。为捕获它，需更仔细看壁的外曲率，因为该效应理解为作用量中 Gibbons-Hawking 边界项的贡献。

在 Coleman-de Luccia（CDL）方法 [24] 中，他们使用 Israel 条件 [51] 描述薄壁极限的瞬子。壁分隔假真空 de Sitter 空间：

#eqn("18", $ d s^2 = d ρ^2 + ℓ^2 sin^2(ρ/ℓ) d Ω_"III"^2 $)

与真真空 Minkowski：

#eqn("19", $ d s^2 = d r^2 + r^2 d Ω_"III"^2 $)

Israel 方程把跨壁外曲率跳变与壁能量联系。壁位于 $r_0 = ℓ sin(ρ_0/ℓ) = R$，法向为 $d ρ \/ d r$。壁由正比于诱导度规的能量—动量张量刻画：

#eqn("20", $ h_(a b) = g_(a b) - n_a n_b $)

壁外曲率给出为

#eqn("21", $ K_(a b) = -h_(a b)^c n_c = cases(frac(cos(ρ_0\/ℓ), sin(ρ_0\/ℓ)) & "FV", 1/r_0 & "TV") $)

代入与 Euclidean 壁相关的 Israel 方程给出

#eqn("22", $ K_(α β)^+ - K_(α β)^- = -frac(1, R) (1 - sqrt(1 - R^2/ℓ^2)) h_(α β) = -4 π G σ h_(α β) $)

记 $overline(σ) = 2 π G σ$ 以紧凑记号，易见解为

#eqn("23", $ R_0 = (4 overline(σ) ℓ^2)/(1 + 4 overline(σ)^2 ℓ^2) $)

然后可把该解代入完整 Euclidean 作用量

#eqn("24", $ B &= frac(1, 16 π G) ∫_"cap" sqrt(g) (R - 2 Λ) d^4 x + ∫_"wall" ((K^+ - K^-)/(8 π G)) sqrt(h) d^3 x \
  &quad + σ ∫ sqrt(h) d^3 x = E_"cap"(R) + E_"wall"(R) + E_"grav"(R) $)

其中写出一般 $R$ 的积分以联系金发姑娘论证，并把壁曲率引力势能识别为

#eqn("25", $ E_"grav"(R) = ∫_"wall" ((K^+ - K^-)/(8 π G)) sqrt(h) d^3 x = -frac(2 π R^2, 4 G) [1 - (1 - R^2/ℓ^2)^(1\/2)] $)

使该作用量关于 $R$ 驻定会如预期恢复 Coleman-de Luccia $R_0$，并给出隧穿指数

#eqn("26", $ B_"CDL"(R_0) = (π^2/ℓ^2) frac(16 overline(σ)^4 ℓ^4, G (1 + 4 overline(σ)^2 ℓ^2)^2) $)

这一计算为何对 Higgs 真空重要？在粒子物理中，我们用标准模型（SM）Lagrangian 描述基本相互作用，它编码玻色子、费米子及其相互作用：

#eqn("27", $ L_"SM" = -1/2 "Tr" G_(μ ν) G^(μ ν) - 1/2 "Tr" W_(μ ν) W^(μ ν) - 1/4 F_(μ ν) F^(μ ν) + D_mu Φ^dagger D^μ Φ + μ^2 Φ^dagger Φ - λ/2 (Φ^dagger Φ)^2 + dots.c $)

其关键特征是 Higgs 标量场及其自耦合，即 Higgs 势。Higgs 自耦合 $λ$ 获得辐射修正，并随能量尺度变化 $V(Φ) tilde λ(Φ) |Φ|^4 / 4$。正如多年前认识到的 [54,56,62,68]，这可能对 Higgs 真空稳定性有影响。计算依赖其他基本粒子质量，特别是顶夸克（更新结果见 [2,66]）；Higgs 与顶夸克质量值使我们处于自耦合可能在极高能变为负的区域 [7,9,28,30,31,38,50]。

那么 Higgs 真空亚稳性是否值得担忧，就变成计算衰变概率的问题。若使用这一 Coleman-de Luccia 结果，衰变半衰期约 $10^138$ 年，远超宇宙年龄！因此我们可能认为亚稳性不成问题；但这就忽略了刚描述的计算极其理想化——非常“球形奶牛”！因此是时候重新审视我们对真空衰变的理解，探索能否朝更真实设置迈进一步，包括杂质效应。

== 3　带黑洞的薄壁气泡

本节综述将黑洞作为假真空衰变种子如何改变上述图景，以及 [15–17,40] 的关键结果（另见 [21,37,59,67]）。我们坚持薄壁近似，因为它允许大体解析的方法，并在下一节综述数值工作。

=== 3.1　带黑洞的气泡

上一节讨论的 Coleman-de Luccia 气泡极其理想——宇宙完全光滑无特征，类似过冷流体。既然讨论真空的引力效应，也应考虑如果宇宙并非无特征且各向同性会怎样。我们能想到的最简单杂质是黑洞。它是 Einstein 引力方程的精确解，可在不添加更多物质内容的情况下加入图景。我们也知道如何在 Euclidean 空间中处理黑洞——事实上，这是 Gibbons-Hawking 论文 [36] 最引人注目的概念发现之一：Euclidean 黑洞天然具有周期时间，要求 Euclidean 几何非奇异强制 Euclidean 时间周期 $τ = 8 π G M$（见图 5）。鉴于温度为 $T$ 的场配分函数由周期 $β = 1/T$ 的（Euclidean）时间坐标描述，这自然得出黑洞具有温度 $T = 1/(8 π G M)$——与 Hawking 两年前突破性结果 [44] 一致。当然这种解释有小问题，尤其是黑洞并未与周围环境热平衡，但这种 Euclidean 方法与复杂得多的 Lorentz 计算之间的对应令人信服；直到今天我们还通过看黑洞 Euclidean 延拓来计算其温度。

现在考虑几何设置。想法是假真空中有黑洞作为真空衰变的种子。气泡将在黑洞周围成核，留下相同外部解，但把内部替换为真真空，并可能留下质量一般不同于原种子黑洞的残骸。因此我们寻找薄气泡壁解，匹配两个不同真空能量（即宇宙学常数）与两个不同黑洞质量：

#eqn("28", $ d s^2 = f^plus.minus(r) d τ_plus.minus^2 + frac(d r^2, f^plus.minus(r)) + r^2 d Ω_"II"^2 $)

其中

#eqn("29", $ f^plus.minus(r) = 1 - frac(2 G M_plus.minus, r) - frac(Λ_plus.minus, 3) r^2 $)

是具有宇宙学常数的黑洞度规势。一个可能混淆点是瞬子空间中 $M_+$ 的意义，那里唯一黑洞是解中心那个，其视界由 $M_-$ 决定。然而回想四维中引力传播——我们在地球上通过潮汐感受月球引力影响，也确实通过潮汐大小差感受太阳引力。换言之，我们可通过局域潮汐力局域推断这些天体质量。外部 $M_+$ 质量正是如此——我们探测到原种子质量，因为气泡外潮汐力仍是原种子的。

在 GR 中寻找精确解的下一评述是：我们是对几何施加拟设，还是解是普遍的？数学上，引入黑洞破坏 CDL 设置的 $S O(4)$ 对称性，打破空间与类时方向的等价，留下 $S O(3) times U(1)$ 对称性：我们在空间中看到的黑洞球对称性，以及周期 Euclidean 时间方向的 $U(1)$。幸运的是，精确解问题已在膜世界模型背景下解决，其中证明了膜世界的一般 Birkhoff 定理（薄壁的更一般情形）[10]，意味着上述 (28) 中描述的解确实是具有所需对称性的壁运动方程的完全一般解。

回到金发姑娘气泡概念，许多部分相似，但有一个关键区别。一般气泡具有绕 Euclidean 时间圆的轨迹 $R(τ)$，现在必须由 Israel 方程确定。还有另一个关于背景减除的关键区别（马上描述），意味着别无选择只能卷起袖子继续计算。

以下讨论转述 [16] 的分析，挑出关键计算步骤。气泡由正负 Euclidean 黑洞时空 (28) 中的轨迹描述：

#eqn("30", $ X^a = (τ_plus.minus(λ), R(λ), θ, φ) $)

其中用壁上的局域时间 $λ$ 参数化轨迹，即

#eqn("31", $ f_plus.minus dot(τ)_plus.minus^2 + (dot(R)^2, f_plus.minus) = 1 $)

其中点表示对 $λ$ 求导。取指向 $r$ 增大的法向：

#eqn("32", $ n_plus.minus = dot(τ)_plus.minus d r_plus.minus - dot(r) d τ_plus.minus $)

（注意可定向性要求 $dot(τ)_plus.minus >= 0$），Israel 衔接条件为

#eqn("33", $ f_+ dot(τ)_+ - f_- dot(τ)_- = -2 overline(σ) R . $)

可用 (31) 把它改写为 $dot(R)$ 的 Friedman 型方程：

#eqn("34", $ dot(R)^2 = 1 - overline(σ)^2 (ℓ)^2 + (2 G M_bar) / R + (Λ_bar ℓ^2) / 3 R^2 - (Δ M G)^2 / (4 R^4 overline(σ)^2) - (G Δ M)^2 / (24 overline(σ)^2) $)

更准确按原文形式写为

#eqn("34b", $ dot(R)^2 = 1 - overline(σ)^2 ℓ^2 + (2 G M_bar, R) + (Λ_bar, 3) R^2 - frac((G Δ M)^2, 4 R^4 overline(σ)^2) - frac((G Δ M)^2, 24 overline(σ)^2) $)

其中 $Δ M = M_+ - M_-$ 是黑洞质量差，$M_bar = (M_+ + M_-)\/2$ 是平均值，$Λ$ 有类似表达式。还有两个伴随方程给出壁两侧的时间坐标：

#eqn("35", $ f_plus.minus dot(τ)_plus.minus = (Δ M)/(12 overline(σ)) R + (Λ_bar)/(2 overline(σ) R^2) plus.minus overline(σ) R $)

一旦找到 $R(λ)$ 即可积分。

这给出膜运动的有效势，使我们能快速表征运动，且容易数值求得。通解在 $λ$ 中周期，因此我们现在处于有趣境地：必须不由黑洞质量而由壁轨迹固定 Euclidean 时间周期性。

=== 3.2　计算反弹作用量

找到壁轨迹后，需计算薄壁瞬子的 Euclidean 作用量：

#eqn("36", $ I_E &= -frac(1, 16 π G) ∫_(M_+) sqrt(g) (R - 2 Λ_+) - frac(1, 16 π G) ∫_(M_-) sqrt(g) (R - 2 Λ_-) \
  &quad + frac(1, 8 π G) ∫_(partial M_+) sqrt(h) K_+ - frac(1, 8 π G) ∫_(partial M_-) sqrt(h) K_- + ∫_W σ sqrt(h) $)

并减去背景作用量

#eqn("37", $ I_"FV" = -frac(1, 16 π G) ∫_M sqrt(g) (R - 2 Λ_+) $)

以得到衰变振幅的反弹作用量。

这些表达式中，$M$ 是背景假真空种子空间几何，$W$ 是瞬子几何中壁的位置（$M$ 的子流形），$M_-$ 是气泡壁内瞬子几何的真真空部分，$M_+$ 是气泡外部部分，$partial M_plus.minus$ 指壁诱导的各 $M_plus.minus$ 边界，其法向按 Israel 处方指向 $r$ 增大。一般而言，如 [16] 所述，还可能需要额外边界或体项来重整化作用量。

注意这些表达式后，一个非常重要的观察是：为执行假真空几何的背景减除，我们必须在大 $r$（或壁外）具有相同几何。这意味着 $M_+$ 必须与 $M$ 位于壁外的部分相同。因此可写

#eqn("38", $ B &= frac(1, 16 π G) ∫_(M, r < R) sqrt(g) (R - 2 Λ_+) - frac(1, 16 π G) ∫_(M_-) sqrt(g) (R - 2 Λ_-) \
  &quad + frac(1, 8 π G) ∫_(partial M_+) sqrt(h) K_+ - frac(1, 8 π G) ∫_(partial M_-) sqrt(h) K_- \
  &quad + ∫_W σ sqrt(h) $)

其中记号望自明。

现在考虑一般解 $R(λ)$ 的周期 $β$ 与黑洞时空自然周期性比较的含义：

#eqn("39", $ β_0 = frac(4 π, f'(r_h)) = frac(4 π r_h, 1 - Λ_plus.minus r_h^2) $)

利用视界处 $f(r_h) = 0$ 简化。若 $β != β_0$，则 Euclidean 空间中心 $r = r_h$ 处有锥奇点。早期带黑洞隧穿工作 [4,49] 忽略这一轻微奇点的含义，认为不重要；但如 [40] 附录 A 解释，它相当容易计算。本质上，用一族正则度规抹平锥奇点，曲率限制在离“视界”固有距离 $ρ < ε$ 内，Ricci 标量奇点程度为 $ρ^(-1)$，而体积元按 $ρ$ 标度。净结果是积分

#eqn("40", $ ∫_(ρ < ε) d^4 x R sqrt(g) = 2 A δ $)

有限且正比于亏角 $δ$，视界面积 $A = 4 π r_h^2$。为计算亏角，注意在自然黑洞几何中，角坐标 $θ_0 = 2 π τ \/ β_0$ 范围为 $[0, 2 π]$。但取周期 $β$ 时变为 $[0, 2 π β \/ β_0]$，因此亏角 $δ = 2 π - 2 π β \/ β_0$。于是纯由锥亏对作用量的贡献为

#eqn("41", $ I_"conical" = -frac(1, 16 π G) ∫_(ρ < ε) d^4 x R sqrt(g) = -frac((β_0 - β) A, β_0 4 G) $)

回到一般表达式 (38)，第一行体贡献可计算为

#eqn("42", $ B_"bulk" &= frac(β, 6 G) ∫_0^(2 π) d τ_+ (R^3 - r_(h,+)^3) - frac(β, 6 G) ∫_0^(2 π) d τ_- (R^3 - r_(h,-)^3) + frac((β_+ - β) A_+, β_+ 4 G) - frac((β_- - β) A_-, β_- 4 G) \
  &quad = frac(A_+ - A_-, 4 G) - frac(1, 4 G) ∫ d λ R^2 (f^+ dot(τ)_+ - f^- dot(τ)_-) \
  &quad - frac(β A_+, 4 G β_+) - frac(A_-, 4 G β_-) - 2 G (M_+ - M_-) + frac(Λ_+ , 3) r_(h,+)^3 - frac(Λ_-, 3) r_(h,-)^3 $)

但注意 $β_plus.minus = 4 π \/ sqrt(f_plus.minus'(r_(h,plus.minus)))$，并利用视界关系 $f_plus.minus(r_(h,plus.minus)) = 0$，末行方括号项消去。

现在剩下边界与壁项，可合并为依赖壁轨迹的表达式：

#eqn("43", $ B_"wall" = ∫_W sqrt(h) ((K^+ - K^-)/(8 π G)) + σ ∫_W sqrt(h) = -frac(σ, 2) ∫_W sqrt(h) = frac(1, 2 G) ∫ d λ R (f^+ dot(τ)_+ - f^- dot(τ)_-) $)

利用了 $f^+ dot(τ)_+ - f^- dot(τ)_- = -2 overline(σ) R$。

把所有结果放在一起，反弹作用量为

#eqn("44", $ B = frac(A_+, 4 G) - frac(A_-, 4 G) + frac(1, 4 G) ∫ d λ [sqrt(2 R f^+ - R^2 f^+ dot(τ)_+^2) - sqrt(2 R f^- - R^2 f^- dot(τ)_-^2)] $)

该计算是 [15–17,40] 的核心结果。一般而言，对给定种子质量，(34) 对一系列残骸质量 $M_-$ 有气泡解。然而计算 (44) 表明它们具有不同反弹作用量，因此不同衰变率。对给定种子质量，存在唯一残骸质量使作用量最低。由于衰变概率是此作用量负值的指数，衰变由该最小作用量值主导。图 6（[40] 图 5）显示壁张力 $overline(σ) = 0.2$ 时从正真空能量到零真空能量隧穿的反弹作用量如何依赖种子质量。对每个种子质量（表示为 $M_+$ 与 de Sitter 中允许最大质量 Nariai 质量 $M_N$ 之比），有一系列允许残骸质量。最小作用量构型以红虚线示出。

显式计算表明，对小种子质量，最小作用量反弹完全移除种子黑洞，但仍依赖 $τ$。对更大种子质量，最小作用量反弹是静态的，留下残骸黑洞，残骸质量随种子质量增大而增大。这两支在临界质量处相遇，具有最低作用量反弹，既静态又无视界残骸。可由 [16] 附录参数范围讨论读出出现此情况的 $M_+$ 值。例如若 $Λ_- = 0$，得到：

#eqn("45", $ G M_+ = frac(128 overline(σ)^3, 3 (ℓ_+ + 12 overline(σ)^2)^2) $)

或

#eqn("46", $ frac(M_+, M_p) = frac(128 π (overline(σ) ℓ_+ \/ 2)^3, 27 (1 + 4 overline(σ)^2 ℓ_+^2)^2) frac(ℓ_+, L_p) $)

其中 $M_p$ 与 $L_p$ 分别是 Planck 质量与长度尺度。为远低于量子引力尺度，需要 $M_+ \/ M_p >> 1$，并有界 $overline(σ) < 1/2$，因此需要大 $ℓ_+ \/ L_p$ 且 $overline(σ)$ 不能太小。然而 $overline(σ)$ 与 $ℓ$ 都由标量势性质决定，这些条件并不特别现实，对 Higgs 势完全无关。因此最可能的反弹是种子质量远大于该临界值，因而静态且有残骸黑洞。

本节最重要的信息是：加入黑洞降低反弹作用量，从而增强衰变。产生图 6 的参数 $(M_plus.minus, Λ_plus.minus, overline(σ))$ 都约为相近量级、接近 1，因此反弹作用量抑制不如更现实参数值明显。我们将在下一节探索 Higgs 真空时看到这一点。然而在讨论 Higgs 真空含义前，先给两个气泡解析例子：首先从静态片区视角重新导出 CDL 结果（关键依赖锥奇点积分计算），然后给静态瞬子结果。

#figimg("5", [静态壁包裹周期 Euclidean 时间方向的示意图。注意这是一个非常特殊的解，壁运动周期性与黑洞周期性精确匹配。], "figures/ch12_fig5.png", width: 52%)
#figimg("6", [从正到零真空能量隧穿的 CDL 反弹作用量与黑洞播种作用量的比较（[40] 图 5）。种子质量表示为 $M_+$ 与 de Sitter 中允许最大质量 Nariai 质量 $M_N$ 之比，残骸质量值已标出。κ 注释指种子与残骸参数的组合，见 [40]。], "figures/ch12_fig6.png", width: 78%)

==== 3.2.1　重访 CDL

CDL 瞬子有 $M_+ = M_- = 0$，取 $Λ_- = 0$，于是如之前从正假真空能量 $ε = Λ_+ \/ (8 π G) = 3 \/ (8 π G ℓ^2)$ 隧穿到 Minkowski 真真空。取这些参数值，式 (34) 大大简化为

#eqn("47", $ dot(R)^2 = 1 - overline(σ)^2 ℓ^2 + R^2/ℓ^2 = 1 - ω^2 R^2 $)

其中 $ω^2 = 1/ℓ^2 - overline(σ)^2$ 定义如上；连同 $τ_plus.minus$ 方程：

#eqn("48", $ sqrt(1 - R^2/ℓ^2) dot(τ)_+ = (ω - 2 overline(σ)) R , quad dot(τ)_- = ω R $)

由此读出解为

#eqn("49", $ R = ω^(-1) cos ω λ , quad τ_- = ω^(-1) sin ω λ , quad τ_+ = arctan(frac(sin ω λ, ω - 2 overline(σ))) $)

注意该解尺寸由 $ω^(-1)$ 决定，与通过解析延拓全局 de Sitter 得到的 CDL 气泡尺寸 (23) 相同。然而相反地，该解周期 $λ in [-π/(2 ω), π/(2 ω)]$ 对应 $τ_- = 2/ω$ 与 $τ_+ = 2 "arccot"[(ω - 2 overline(σ))]$。而静态片区中 de Sitter 假真空自然周期为 $2 π$。因此瞬子计算将隐式计入锥亏积分的正则化，故可视为对该程序的检验。

把该解代入 (44)，注意 $M_plus.minus = 0$、$f^+ = 1 - r^2/ℓ^2$、$f^- = 1$，熵项消失，得到

#eqn("50", $ B = ∫ d λ (R^2 / (2 G)) (dot(τ)_+ - dot(τ)_-) = frac(π^2, 4 G) (ℓ^2 - 1/ω^2)^2 = (π^2/ℓ^2) frac(16 overline(σ)^4 ℓ^4, G (1 + 4 overline(σ)^2 ℓ^2)^2) $)

即 CDL 结果 (26)。若没有正确计算锥奇点上的 Einstein-Hilbert 积分，就不会得到这一结果。显然物理过程的结果不应依赖解析延拓的坐标选择。这里我们解析延拓静态时间片区，而典范 CDL 计算解析延拓全局时间坐标。这些是不同解析延拓，但用正确计算方法得到相同结果。

==== 3.2.2　静态气泡

另一个可解析求得隧穿振幅的例子是瞬子与 Euclidean 时间无关，$R(λ) = R_0$。此时 (31) 意味着 $f^plus.minus dot(τ)_plus.minus^2 = 1$。于是 Israel 方程各分量

#eqn("51", $ frac(f^+ dot(τ)_+ - f^- dot(τ)_-, R) = σ = frac(f^+ - 2 dot(dot(R)), 2 f^+ dot(τ)_+) - frac(f^- - 2 dot(dot(R)), 2 f^- dot(τ)_-) $)

可看出意味着 (44) 中壁积分消失，因此得到非常简单的结

#eqn("52", $ B = frac(A_+, 4 G) - frac(A_-, 4 G) $)

即从种子到残骸黑洞通过静态瞬子的隧穿概率简单地是由熵差引起的 Boltzmann 抑制：

#eqn("53", $ P tilde e^(-δ S \/ planck) $)

这是本工作的关键结果——黑洞可产生静态瞬子，其隧穿率由构型熵下降对应的 Boltzmann 因子给出。

== 4　Higgs 真空的命运

上面对气泡的讨论使用薄壁近似。这是 Coleman 在计算资源极少的年代为快速得到解析结果而发展的物理直觉论证。现实中 Higgs 势的形式甚至不使薄壁成为气泡的合理近似。本节综述与 Higgs 真空衰变相关的厚壁气泡，然后讨论 Higgs 真空的最终命运：先把衰变率与带黑洞的其他量子过程比较，再评论真空亚稳性与宇宙原初黑洞之间的相互约束。

=== 4.1　从薄到厚：Higgs 真空气泡

为简写，把 Higgs 势写成 Higgs 模 $φ = |Φ|$ 的函数，势用有效四次耦合常数 $λ_"eff"$ 表示：

#eqn("54", $ V(φ) = 1/4 λ_"eff"(φ) φ^4 $)

辐射修正已计算 [6,22,28,32,35]，[16,17] 中用法解析三参数拟合近似：

#eqn("55", $ λ_"eff"(φ) = λ_* + b ln(φ/M_p) + c ln^2(φ/M_p) $)

它对广泛能量范围很好地近似精确结果（需对给定顶夸克与 Higgs 质量分别计算），并允许高效数值计算瞬子运动方程（见图 7）。

该势不承认薄壁解，因此为把 Higgs 气泡与上一节薄壁气泡联系起来，我们加入量子引力动机的标量势修正 [5,13,29,39,55,57]：

#eqn("56", $ V(φ) = 1/4 λ_"eff"(φ) φ^4 + λ_6 / 6 frac(φ^6, M_p^2) + dots.c $)

$λ_6$ 的作用是在大 $φ$ 值处给势添加确定极小值，并具足够势垒以给出近似薄壁。利用现实气泡具有静态瞬子解这一观察，[17] 所用拟设为

#eqn("57", $ d s^2 = f(r) e^(2 δ(r)) d τ^2 + frac(d r^2, f(r)) + r^2 (d θ^2 + sin^2 θ d phi.alt^2) $)

其中 $f$ 包含黑洞、气泡与任何真空能量贡献：

#eqn("58", $ f = 1 - frac(2 G μ(r), r) $)

函数 $μ(r)$ 体现之。另一方面红移函数 $δ(r)$ 完全响应气泡能量动量。运动方程为

#eqn("59", $ f φ'' + f' φ' + (2/r) f φ' + δ' f φ' = V_φ $)
#eqn("60", $ μ' = 4 π r^2 (1/2 f φ'^2 + V) $)
#eqn("61", $ δ' = 4 π G r φ'^2 $)

$μ$ 与 $φ$ 的方程可与 $δ$ 方程解耦，后者可由把 $φ$ 解代入 (61) 得到。

图 8 显示反弹解随 $λ_6$ 变化，从上一节薄壁调谐到 $λ_6 = 0$ 的 SM Higgs 厚壁。过程细节见 [17]。

#figimg("7", [左：[17] 中真空衰变结果所用的高能有效耦合三参数拟合。三个参数可通过匹配给定 Higgs 与顶夸克质量的 SM 计算确定。图中显示 Higgs 质量 $M_H = 125 "GeV"$，顶夸克质量 172 GeV（$λ_* = -0.007$）、173 GeV（$λ_* = -0.013$）与 174 GeV（$λ_* = -0.00195$）；作为比较还显示两参数拟合。右：第 4.2 节分支比数值积分中扫描的 $λ_*$ 与 $b$ 值。], "figures/ch12_fig7.png", width: 84%)
#figimg("8", [开启 $λ_6$ 参数效应的图示。实线为薄壁解，并显示中间 $λ_6$ 值。注意需要很大耦合值才能产生任何接近薄壁的解。], "figures/ch12_fig8.png", width: 84%)

找到解后，反弹振幅指数由种子与残骸黑洞熵差给出。此处考虑 Higgs 真空衰变，假真空能量取零，因此隧穿到负真空能量。把残骸黑洞视界处 $μ$ 的边界值写为 $μ(r_-) = μ_-$，$μ$ 的渐近值写为 $μ_oo = M_+$，有

#eqn("62", $ B = frac(A_+, 4 G) - frac(A_-, 4 G) = frac(μ_oo^2 - μ_-^2, 2 M_p^2) $)

因此找到数值气泡解后，反弹作用量容易由各边界处 $μ$ 值提取。

[17] 数值工作的主要输出是气泡是弥散的，Higgs 从 SM 值逐渐变化到残骸黑洞视界处的大 $φ$。由于引力耦合弱，该剖面对质量函数影响相对小，因此 $(μ_oo - μ_-)\/M_p << 1$。真空衰变率形式为 $A e^(-B)$，其中 $A$ 是场论中由鞍点周围涨落行列式以及每个平移零模因子 $sqrt(B\/(2 π))$ 确定的预因子 [18]。这里从时间平移对称性有一个零模，并通过视界时间尺度 $(G M_+)^(-1)$ 估计行列式因子（Euclidean 量子引力中行列式计算有问题）。综合起来，真空衰变率估计为

#eqn("63", $ D approx sqrt(B/(2 π)) (G M_+)^(-1) e^(-B) $)

现在转向该结果的后果。

=== 4.2　与 Hawking 蒸发的比较

计算了存在黑洞时的真空衰变率后，注意如隧穿过程特征，它指数受抑。然而无论抑制多强，若半衰期显著短于宇宙年龄就有问题！另一方面，我们还有 Hawking 结果 [44]：黑洞蒸发；取 Page 的蒸发率结果 [60]

#eqn("64", $ H = -frac(dot(M), M) approx 3.6 times 10^(-4) (G^2 M_+)^(-1) $)

发现隧穿率与蒸发率的分支比为

#eqn("65", $ frac(D, H) approx 44 frac(M_+^2, M_p^2) B^(1/2) e^(-B) $)

对半经典黑洞，该分支比是否大于 1 取决于 $M_+ \/ M_p$ 幂律前因子（必须大）与这些值下指数 $B$ 大小的比较。已注意到厚 Higgs 气泡质量函数差很小，反弹作用量粗略估计 $B tilde M_+ δ M \/ M_p^2$，因此可快速估计分支比行为：

#eqn("66", $ frac(D, H) approx 44 (frac(M_+, M_p))^(5\/2) frac(δ M, M_p) e^(-M_+ δ M \/ M_p^2) $)

图 9 显示该函数及其对该质量差（又依赖弥散 Higgs 气泡中能量）的依赖。虽然 $M_+$ 本身相对 Planck 质量很大（使时空曲率安全低于 Planck 尺度），$δ M$ 会小得多，因为它依赖 Higgs 相对 Planck 尺度的尺度并在气泡上积分。

如图 9 生动显示，随着 $δ M$ 下降，隧穿率不仅比蒸发更快，而且在种子质量约一克时变得强烈主导（约 $10^10$ 倍）。该质量黑洞寿命约 $10^(-25) "s"$，因此若隧穿过程强烈主导，衰变将基本瞬时。

#figimg("9", [分支比强烈依赖弥散气泡产生的质量函数差。], "figures/ch12_fig9.png", width: 56%)

对真空衰变过程可能多重要有了直觉后，现在给出 [17] 扫描各种 SM 势拟合的真空衰变分支比实际结果。

如图 10 所示，存在广泛黑洞质量范围使真空衰变成为主导过程。对跑动 Higgs 耦合的三参数拟合，裸四次耦合 $λ_*$ 对分支比影响最大；但显然对广泛势，若黑洞质量足够小，真空衰变不可避免。

#figimg("10", [真空衰变与蒸发分支比作为种子质量函数，对 SM 势三参数拟合中不同值绘制。左：固定 $b = 1.4 times 10^(-5)$ 时改变 $λ_*$ 的影响。右：固定 $λ_* = -0.013$ 时改变 $b$ 的影响。（注意 SM 尺度处耦合值随后以 $b$ 与 $λ_*$ 固定 $c$。）], "figures/ch12_fig10.png", width: 88%)

由图 10 可见，为催化真空衰变，黑洞必须非常轻——约 1 kg 或更小量级！这类黑洞唯一可能是原初黑洞（PBH），即不是由恒星引力质量形成，而是在极早期宇宙由强扰动涨落形成 [19]。在或低于质量 $tilde 4.5 times 10^14 "g"$ 形成的黑洞到如今已通过蒸发失去足够质量，落入该催化质量范围。鉴于我们当前处于（假定的）亚稳真空，可推断过去光锥中没有质量轻于 $tilde 4.5 times 10^14 "g"$ 的 PBH；不过比这更轻的黑洞是否与亚稳真空不相容的问题更微妙，如 [27] 所述，因为黑洞不仅须播种衰变，而且真真空须渗流到包含我们当前 Hubble 体积。图 11 示意若在红移 $Z = 10$ 形成时气泡如何膨胀渗流。宇宙学研究的主要结果是：若 PBH 形成时质量强烈峰值在 $5 times 10^14 "g"$ 或更小，则与亚稳 Higgs 真空不相容。（高能粒子碰撞与额外维约束另见 [25,58]。）

#figimg("11", [红移 10 时达到真空衰变临界质量范围的黑洞的气泡渗流过程示意图。], "figures/ch12_fig11.png", width: 46%)

== 5　结语

在本报告中，我综述了黑洞催化真空衰变的工作。这些例子中衰变通过气泡成核进行，由半经典 Euclidean 方法描述。人们可能担心这不是把引力纳入量子过程的良定义方法，但为保持一致就永远不应用 Euclidean 方法计算黑洞温度。我的观点是：要么接受带引力量子过程的通常妥协，要么寻找替代方案。鉴于暴胀范式在解释微波背景扰动谱方面的成功，那将是相当极端的观点！不过，杂质增强并催化衰变的结果非常符合自然界一级相变的表现。

黑洞对隧穿过程影响的其他探索包括 Hawking-Moss 瞬子 [45]——一个更令人困惑的量子过程，整个宇宙向上隧穿到更高宇宙学常数，然后弛豫到比初态更低的真空能量。这里黑洞也增强隧穿概率 [41,42]，同时引发关于允许真空跃迁约束的有趣问题。扩展引力理论中的隧穿（例如 [26,43,61]）无论有无种子都已被研究，结果大体相似。

奇异瞬子正则化的使用引发了解析延拓以及环境热性质是否被充分考虑的问题（参见例如 [14,46,48,53,64,65]）。这些结果一般表明，Euclidean 方法作为量子隧穿的描述有些令人不满意，也许现在正是考虑场论与引力中描述隧穿的替代方法（参见例如 [12,33,47]）或在实验室检验隧穿及种子效应的时候 [8,11,34,69]。

最终，无论标准模型是否亚稳，批判半经典引力与场论中工具和方法论的挑战，为重新审视非微扰过程描述提供了及时而 compelling 的动力，并有望带来新的更深理解。

#heading(level: 2)[致谢]

感谢本工作计划的所有合作者：Tom Billam、Philipp Burda、Leo Cuspinera、De Chang Dai、ShiQian Hu、Katie Marshall、Florent Michel、Naritaka Oshita、Sam Patrick、Dejan Stojkovic、Ben Withers，并特别感谢主要合作者 Ian Moss。本工作得到 STFC 资助 ST/P000371/、ST/J000426/1。还感谢 Aspen 物理中心（NSF 资助 PHY-2210452）与 Perimeter 理论物理研究所。Perimeter 研究由加拿大创新、科学与经济发展部以及安大略省学院与大学部支持。

== 参考文献

#reflist[
#refitem(1, [G. Aad et al., ATLAS collaboration. Phys. Lett. B 710, 49 (2012)])
#refitem(2, [G. Aad et al., ATLAS. JHEP 11, 150 (2019)])
#refitem(3, [T. Banks, C.M. Bender, T.T. Wu, Phys. Rev. D 8, 3346–3378 (1973)])
#refitem(4, [V. Berezin, V. Kuzmin, I. Tkachev, Phys. Lett. B 207, 397 (1988)])
#refitem(5, [B. Bergerhoff, M. Lindner, M. Weiser, Phys. Lett. B 469, 61 (1999)])
#refitem(6, [F. Bezrukov, M.Y. Kalmykov, B.A. Kniehl, M. Shaposhnikov, JHEP 1210, 140 (2012)])
#refitem(7, [F. Bezrukov, M. Shaposhnikov, Zh. Eksp, Teor. Fiz. 147, 389 (2015)])
#refitem(8, [T.P. Billam, R. Gregory, F. Michel, I.G. Moss, Phys. Rev. D 100(6), 065016 (2019)])
#refitem(9, [K. Blum, R.T. D’Agnolo, J. Fan, JHEP 03, 166 (2015)])
#refitem(10, [P. Bowcock, C. Charmousis, R. Gregory, Class. Quant. Grav. 17, 4745 (2000)])
#refitem(11, [J. Braden, M.C. Johnson, H.V. Peiris, S. Weinfurtner, JHEP 07, 014 (2018)])
#refitem(12, [J. Braden, M.C. Johnson, H.V. Peiris, A. Pontzen, S. Weinfurtner, Phys. Rev. Lett. 123(3), 031601 (2019)])
#refitem(13, [V. Branchina, E. Messina, M. Sher, Phys. Rev. D 91, 013003 (2015)])
#refitem(14, [V. Briaud, A. Shkerin, S. Sibiryakov, Phys. Rev. D 106(12), 125001 (2022)])
#refitem(15, [P. Burda, R. Gregory, I. Moss, Phys. Rev. Lett. 115, 071303 (2015)])
#refitem(16, [P. Burda, R. Gregory, I. Moss, JHEP 1508, 114 (2015)])
#refitem(17, [P. Burda, R. Gregory, I. Moss, JHEP 1606, 025 (2016)])
#refitem(18, [C.G. Callan, S. Coleman, Phys. Rev. D 16, 1762 (1977)])
#refitem(19, [B.J. Carr, S.W. Hawking, Mon. Not. Roy. Astron. Soc. 168, 399 (1974)])
#refitem(20, [S. Chatrchyan et al., CMS collaboration. Phys. Lett. B 710, 26 (2012)])
#refitem(21, [P. Chen, G. Domènech, M. Sasaki, D.h. Yeom, JHEP 07, 134 (2017)])
#refitem(22, [K.G. Chetyrkin, M.F. Zoller, JHEP 1206, 033 (2012)])
#refitem(23, [S. Coleman, Phys. Rev. D 15, 2929 (1977)])
#refitem(24, [S. Coleman, F. De Luccia, Phys. Rev. D 21, 3305 (1980)])
#refitem(25, [L. Cuspinera, R. Gregory, K. Marshall, I.G. Moss, Phys. Rev. D 99(2), 024046 (2019)])
#refitem(26, [L. Cuspinera, R. Gregory, K.M. Marshall, I.G. Moss, Int. J. Mod. Phys. D 29(01), 2050005 (2020)])
#refitem(27, [D.C. Dai, R. Gregory, D. Stojkovic, Phys. Rev. D 101(12), 125012 (2020)])
#refitem(28, [G. Degrassi, S. Di Vita, J. Elias-Miro, J.R. Espinosa, G.F. Giudice, G. Isidori, A. Strumia, JHEP 1208, 098 (2012)])
#refitem(29, [A. Eichhorn, H. Gies, J. Jaeckel, T. Plehn, M. Scherer, R. Sondenheimer, JHEP 04, 022 (2015)])
#refitem(30, [J. Elias-Miro, J.R. Espinosa, G.F. Giudice, G. Isidori, A. Riotto, A. Strumia, Phys. Lett. B 709, 222 (2012)])
#refitem(31, [J. Ellis, J. Phys. Conf. Ser. 631(1), 012001 (2015)])
#refitem(32, [J.R. Espinosa, G.F. Giudice, A. Riotto, JCAP 0805, 002 (2008)])
#refitem(33, [J. Feldbrugge, N. Turok, Ann. Phys. 454, 169315 (2023)])
#refitem(34, [O. Fialko, B. Opanchuk, A.I. Sidorov, P.D. Drummond, J. Brand, EPL 110(5), 56001 (2015)])
#refitem(35, [C. Ford, D.R.T. Jones, P.W. Stephenson, M.B. Einhorn, Nucl. Phys. B 395, 17 (1993)])
#refitem(36, [G.W. Gibbons, S.W. Hawking, Phys. Rev. D 15, 2752 (1977)])
#refitem(37, [D. Gorbunov, D. Levkov, A. Panin, JCAP 10, 016 (2017)])
#refitem(38, [A. Gorsky, A. Mironov, A. Morozov, T.N. Tomaras, JETP 120, 399 (2015), [Zh. Eksp. Teor. Fiz. 147, 399 (2015)]])
#refitem(39, [E. Greenwood, E. Halstead, R. Poltis, D. Stojkovic, Phys. Rev. D 79, 103003 (2009)])
#refitem(40, [R. Gregory, I.G. Moss, B. Withers, JHEP 1403, 081 (2014)])
#refitem(41, [R. Gregory, I.G. Moss, N. Oshita, JHEP 07, 024 (2020)])
#refitem(42, [R. Gregory, I.G. Moss, N. Oshita, S. Patrick, JHEP 09, 135 (2020)])
#refitem(43, [R. Gregory, S.Q. Hu, Seeded Vacuum Decay with Gauss-Bonnet, arXiv:2305.03006 [hep-th]])
#refitem(44, [S.W. Hawking, Commun. Math. Phys. 43, 199 (1975)])
#refitem(45, [S.W. Hawking, I.G. Moss, Phys. Lett. B 110, 35 (1982), [Adv. Ser. Astrophys. Cosmol. 3, 154 (1987)]])
#refitem(46, [T. Hayashi, K. Kamada, N. Oshita, J. Yokoyama, JHEP 08, 088 (2020)])
#refitem(47, [T. Hayashi, K. Kamada, N. Oshita, J. Yokoyama, JCAP 05(05), 041 (2022)])
#refitem(48, [M. He, K. Kohri, K. Mukaida, M. Yamada, JCAP 01, 027 (2023)])
#refitem(49, [W.A. Hiscock, Phys. Rev. D 35, 1161 (1987)])
#refitem(50, [G. Isidori, G. Ridolfi, A. Strumia, Nucl. Phys. B 609, 387 (2001)])
#refitem(51, [W. Israel, Nuovo Cimento Soc. Ital. Phys. B44, 4349 (1966)])
#refitem(52, [I.Y. Kobzarev, L.B. Okun, M.B. Voloshin, Sov. J. Nucl. Phys. 20, 644 (1975), [Yad. Fiz. 20, 1229 (1974)]])
#refitem(53, [K. Kohri, H. Matsui, Phys. Rev. D 98(12), 123509 (2018)])
#refitem(54, [I.V. Krive, A.D. Linde, Nucl. Phys. B 432, 265 (1976)])
#refitem(55, [Z. Lalak, M. Lewicki, P. Olszewski, JHEP 1405, 119 (2014)])
#refitem(56, [M. Lindner, M. Sher, H.W. Zaglauer, Phys. Lett. B 228, 139 (1989)])
#refitem(57, [F. Loebbert, J. Plefka, Quantum Gravitational Contributions to the Standard Model Effective Potential, Vacuum Stability, arXiv:1502.03093 [hep-ph]])
#refitem(58, [K.J. Mack, R. McNees, Phys. Rev. D 99(6), 063001 (2019)])
#refitem(59, [K. Mukaida, M. Yamada, Phys. Rev. D 96(10), 103514 (2017)])
#refitem(60, [D.N. Page, Phys. Rev. D 13, 198 (1976)])
#refitem(61, [A. Rajantie, S. Stopyra, Phys. Rev. D 95(2), 025008 (2017)])
#refitem(62, [M. Sher, Phys. Rept. 179, 273 (1989)])
#refitem(63, [A. Shkerin, S. Sibiryakov, Phys. Lett. B 746, 257 (2015)])
#refitem(64, [A. Shkerin, S. Sibiryakov, JHEP 08, 161 (2022)])
#refitem(65, [A. Shkerin, S. Sibiryakov, JHEP 11, 197 (2021)])
#refitem(66, [A.M. Sirunyan et al., CMS. Eur. Phys. J. C 80(7), 658 (2020)])
#refitem(67, [N. Tetradis, JCAP 1609(09), 036 (2016)])
#refitem(68, [M.S. Turner, F. Wilczek, Nature D79, 633 (1982)])
#refitem(69, [A. Zenesini, A. Berti, R. Cominotti, C. Rogora, I.G. Moss, T.P. Billam, I. Carusotto, G. Lamporesi, A. Recati, G. Ferrari, Observation of False Vacuum Decay via Bubble Formation in Ferromagnetic Superfluids arXiv:2303.05225 [hep-ph]])
]
