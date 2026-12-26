#import "../template.typ": *

// 第 7 章
#heading(level: 1, outlined: true, bookmarked: true)[第 7 章　修正引力中的恒星与次恒星物理导论]

#chapter-author([Aneta Wojnar], [马德里康普顿斯大学理论物理系，西班牙马德里])

#abstract-block[
  *摘要*　我们讨论标准 Lane-Emden 形式体系以及与缓慢旋转天体相关的形式体系。在此之前简要介绍多方物态方程的不同形式。这使我们能够在给定引力理论框架内研究广泛的天体物理物体，如几个例子所示。我们将利用 Lane-Emden 形式体系讨论恒星与次恒星物体中的轻元素燃烧过程与冷却模型。
]

== 1　引言

在球对称时空中（因此所有物理量只依赖径向坐标 $r$），流体静力平衡方程为

#eqn("1", $ frac(d P, d r) = ρ frac(d Φ, d r) $)
#eqn("2", $ frac(d m, d r) = 4 π r^2 ρ(r) , $)

其中 $Φ = Φ(r)$ 是引力势，$P = P(r)$ 与 $ρ = ρ(r)$ 分别是压强与能量密度，而 $m = m(r)$ 是球对称球内包含的质量。

为求解上述流体静力方程，需要边界条件：$ρ(0) = ρ_c$（$ρ_c$ 为中心密度），$m(0) = 0$，以及 $P(R) = 0$（$R$ 是物体半径）。除此之外，还需要压强与能量密度之间的关系，即物态方程（EoS）。下一节讨论一些特定形式的 EoS。

== 2　恒星内部的物质描述

=== 2.1　物态方程

如前所述，物态方程是求解方程组 (1) 与 (2) 的关键要素。它不能是任意联系压强 $P$ 与能量密度 $ρ$ 等热力学量的方程——它必须满足若干特定条件#footnote[我们只关注正压 EoS，即 $P = P(ρ)$。]，才能真正描述恒星物体内部物质。其中之一是弱能量条件 $ρ > 0$ 与 $ρ + P > 0$。此外，物质不能自发坍缩——这意味着它必须在微观上稳定（Le Chatelier 原理）——给出条件 $P >= 0$ 与 $d P \/ d ρ > 0$。而且，扰动速度不能超过光速：$c_s equiv (d P \/ d ρ)^(1\/2) <= 1$。

有许多满足这些条件并用于研究各种天体物理物体的 EoS。不过这里我们关注两种解析给定的特殊形式：理想气体与多方 EoS。理想气体常用于大气的近似描述，也作为非相互作用气体混合物中众多组分之一，由 Dalton 定律 $p_"total" = sum_i p_i$ 描述。理想气体具有熟知的形式

#eqn("3", $ ρ = frac(μ p, N_A k_B T) . $)

然而我们将主要关注多方形式的 EoS：

#eqn("4", $ P = K ρ^(1 + 1/n) , $)

其中 $K$ 与 $n$ 是多方参数或函数。它们的精确形式取决于所关注的天体物理物体，并且正如将看到的，还依赖许多可纳入其表达式的物理过程与信息。该 EoS 被广泛用于近似描述次恒星与恒星物体以及致密星（如白矮星或中子星）中的物质。通常，人们用它在修正引力理论中分析天体物理物体 [12,44,45,65]，追踪可能的问题并理解方程结构。

在讨论多方 EoS 更有趣的特征之前，先简要给出最简单的形式：与非相对论简并电子气体相关（$n = 3/2$）以及相对论情形（$n = 3$）。此时多方参数 $K$ 为常数 [34]：

#eqn("5", $ K_(n=3\/2) = frac(1, 20) (frac(3, π))^(2\/3) frac(h^2, m_e (μ_e m_u)^(5\/3)) , quad K_(n=3) = frac(1, 8) (frac(3, π))^(1\/3) frac(h c, m_H (μ_e)^(4\/3)) , $)

其中

#eqn("6", $ μ_e^(-1) = X + Y/2 + (1 + X + Y) Z/A $)

其中 $Z/A$ 是金属中每个核子的平均电子数，$X$ 与 $Y$ 分别是氢与氦的质量分数，其他符号具有通常含义。通常假设 $Z/A = 1/2$，且恒星或次恒星物体由 70% 的氢组成（即 $X = 0.7$）。

然而上述形式没有捕捉许多有趣效应，例如对电子简并及其时间演化更真实的描述、强耦合等离子体 [66]、有限气体温度及金属氢与分子态之间的相变点。事实证明，这些效应可以由多方 EoS（或其轻微修改）模拟，从而显著简化计算，特别是在修正引力框架中进行计算时。下面简要讨论其中一些。在大多数情况下，除非另有说明，我们处理非相对论简并电子气体，即 $n = 3/2$。

简并参数 $Ψ$ 定义如下：

#eqn("7", $ Ψ = frac(μ_F, k_B T) = (3 π^2 / 2)^(2\/3) frac(ρ N_A, m_e k_B T) (frac(1, μ_e))^(2\/3) , $)

其中 $N_A$ 是 Avogadro 数，其他常数具有标准意义。由于它依赖密度与温度，而二者在物体演化过程中（例如引力收缩时）会改变，其时间演化可能对恒星与次恒星性质产生非平凡影响。为考虑这一点，人们提出了一些改进，使简单形式 (5) 增加附加项。例如，为覆盖高密度低温（简并气体，$Ψ >> 1$）与理想气体 (3)（$Ψ << 1$），多方常数 (5) 变为 [11]

#eqn("8", $ K = frac((3 π^2)^(2\/3), 5 m_e m_H μ_e^(5\/3)) (1 + frac(α_d, Ψ)) , $)

其中 $α_d equiv 5 μ_e \/ (2 μ) tilde.equiv 4.82$，$μ$ 是电离氢/氦混合物的平均分子量，所给值对应 $X = 0.75$、$Y = 0.25$。然而该 EoS 不能用于部分简并气体，因为这里 $Ψ$ 被视为常数。尽管如此，它已用于在各种引力理论中通过获得氢燃烧产生的光度来求最小主序质量 [11,22,27,46,55,56]，或求主序上完全对流星的最大质量 [1,75]。多方 EoS 的类似修改也用于研究完全对流星中的轻元素燃烧 [9,70,76]。

为在有限温度下考虑简并态与理想气体态的混合物，并考虑电离与相变点，多方参数 $K$ 变为函数，形式如下 [3]：

#eqn("9", $ K = C μ_e^(-5\/3) (1 + b + a η) , $)

其中我们重新定义电子简并度 $η = Ψ^(-1)$。常数 $C = 10^13 "cm"^4 "g"^(-2\/3) "s"^(-2)$，$a = 25 μ_e μ_1^(-1)$，其中 $μ_1$ 定义为

#eqn("10", $ frac(1, μ_1) = (1 + x_(H^+) + Y/4) X + Y/4 . $)

它考虑氢的电离 $X$，由电离分数 $x_(H^+)$ 表示，并依赖相变点 [16]。另一方面，量 $b$ 为

#eqn("11", $ b = -frac(5, 16) η ln(1 + e^(-1\/η)) + η^2 frac(15, 8) (frac(π, 3))^2 + 15/8 "Li"_2 [-e^(-1\/η)] , $)

其中 $"Li"_2$ 表示二阶多重对数函数。此类 EoS 用于描述极低质量恒星、褐矮星与巨系外行星中的物质性质 [3,8,38,51]。

#heading(level: 3)[练习]

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [1.], [证明压强组合 $p = p_1 + p_2$（其中 $p_1$ 是 $n = 3/2$ 的简单多方 EoS (5)，$p_2$ 是理想气体 (3)）可以写成多方指数 $n = 3/2$ 的多方 EoS。],
 [2.], [证明在简并可忽略的近似下，带式 (9) 的多方物态方程约化为理想气体。],
)

多方 EoS 的各种形式也用于研究类地（系外）行星。为描述复杂行星内部，需要考虑三阶有限应变 Birch-Murnaghan 物态方程 [10] 与 Thomas-Fermi-Dirac 方程 [23–25,57,68] 的结合。这种结合在压强范围 $p < 10^7 "GPa"$ 内可由多方 EoS 很好地近似 [64]：

#eqn("12", $ ρ(p) = ρ_0 + c p^n , $)

其最佳拟合参数 $ρ_0$、$c$ 与 $n$ 取决于层由何种材料组成。上述 EoS 中 $ρ_0$ 的存在允许纳入固体与液体在低压下的不可压缩性。还可以把多方指数 $n$ 设为变量，因为它是压缩率倒数的导数（这是层材料的性质），用以描述岩质与气态（系外）行星 [72]。

=== 2.2　其他性质

虽然物态方程足以求解微分方程组 (1) 与 (2)，得到天体物理物体的基本性质（如质量与半径，以及多方情形下的核心性质；见下一节），但它不足以研究其内部发生的过程，例如热核反应、冷却与结晶过程或其演化。因此让我们讨论对这些物理问题至关重要的附加方程。

若低质量恒星或褐矮星质量足够大#footnote[当你深入天体物理学某些分支时会发现许多“临界质量”之类的术语。]足以在其核心燃烧轻元素，这种能量产生过程的结果粗略地说是光度。它通过对下式积分得到：

#eqn("13", $ frac(d L_"burning", d r) = 4 π r^2 dot(epsilon) ρ , $)

其中能量产生率 $dot(epsilon)$ 是能量密度、温度与恒星成分的函数。它常被近似为前两者的幂律函数 [26]。其（解析）形式取决于给定反应，这里不聚焦于任何特定形式（一些例子见第 4.1 节）。无论反应类型如何，这样的能量都从深内部输运到物体表面。根据物体类型（可转化为质量判据），涉及通过物体内部及其大气的热输运。确定能量输运类别的最常见判据由 Schwarzschild 判据给出 [62]：

#eqn("14", $ nabla_"rad" <= nabla_"ad" quad "纯扩散辐射或传导输运" $)
#eqn("15", $ nabla_"rad" > nabla_"ad" quad "局域存在绝热对流" $)

其中梯度表示温度 $T$ 随深度的变化：

#eqn("16", $ nabla_"rad" := (frac(d ln T, d ln p))_"rad" , $)

而 $nabla_"ad"$ 是绝热温度梯度，对完全单原子气体其为常数 $nabla_"ad" = 0.4$。在牛顿引力情形中，判据给出为

#eqn("17", $ nabla_"rad" = frac(3 κ_r c l p, 16 π a c G m T^4) , $)

其中 $l$ 是局域光度，常数 $a = 7.57 times 10^(-15) "cm" "erg"^(-3) "K"^4$ 是辐射密度常数，$κ_r$ 是辐射和/或传导不透明度，后文将讨论。然而已证明对修正引力，Schwarzschild 判据会被附加项修改 [75]，这些附加项具有稳定或失稳效应（因此例如在主序上可以存在比牛顿引力情形更重的完全对流星）。

当产生的能量到达物体表面时，通过表面辐射出去。该过程由 Stefan-Boltzmann 定律很好地描述（$L$ 表示光度）：

#eqn("18", $ L = 4 π f σ T_"eff"^4 R^2 , $)

其中 $σ$ 是 Stefan-Boltzmann 常数，因子 $f <= 1$ 允许包括行星，因为它们的辐射小于具有相同有效温度 $T_"eff"$ 的黑体。

不幸的是，有效温度以及大气建模的其他部分不仅难以确定，而且常带有显著不确定性。此外，它们的性质与形式也依赖内部性质与匹配条件。不过，我们可以把它们保留为通过某些特定方法确定的参数，也可以从头导出。为此，例如可以利用在物体大气上平均的光深 $τ$ [28,34]：

#eqn("19", $ τ(r) = overline(κ) ∫_r^oo ρ d r , $)

其中 $overline(κ)$ 是平均不透明度。对低温大气物体，最常见的平均不透明度是 Rosseland 不透明度，由 Kramers 定律给出：

#eqn("20", $ overline(κ) = κ_0 p^u T^w , $)

其中 $κ_0$、$u$ 与 $w$ 是取决于不同不透明度区域的值 [2,43]。另一个有用近似是假设大气粒子满足理想气体关系 (3)。

研究恒星与次恒星内部过程的另一个关键量是热能

#eqn("21", $ U = overline(c)_v frac(M, A m_p) T , $)

其中 $T$ 是等温核心温度，$M/(A m_p)$ 是离子数，$A$ 是平均原子量。平均比热对整个恒星构型取，因为它依赖密度：

#eqn("22", $ overline(c)_v = frac(1, M) ∫_0^M c_v(T, ρ) frac(d m, d r) d r , $)

其中 $c_v = c_v^"el" + c_v^"ion"$，$c_v^"ion"$ 是离子比热，$c_v^"el"$ 是每个离子的电子比热（依赖密度）。若主要贡献来自离子，其比热为 $c_v = (3/2) k_B$，热能约化为熟知形式

#eqn("23", $ U = 3/2 k_B T frac(M, A m_p) . $)

然而，若考虑更真实情形，必须计入对 Debye 温度 $Θ_D$ 以及库仑能与热能之比 $Γ$ 的依赖：

#eqn("24", $ Γ = 2.28 times 10^5 (frac(Z^2 ρ_s, A^(1/3) T))^(1/3) , $)

其中 $ρ_s(T)$ 是温度 $T$ 下已结晶物质密度。它们可纳入离子比热表达式。比热的精确形式如下：

#eqn("25", $ c_v^"el" = frac(3 k_B π^2, 2) Z (frac(k_B T, cal(E)_F)) , quad c_v^"ion" = 9 k_B (frac(T, Θ_D))^3 ∫_0^(Θ_D \/ T) (x^4 e^x, (e^x - 1)^2) d x , $)

其中 $Z$ 是电荷，$cal(E)_F$ 是 Fermi 能量（$p_F$ 是 Fermi 动量）：

#eqn("26", $ cal(E)_F^2 = p_F^2 c^2 + m_e^2 c^4 , quad p_F^3 = frac(3 h^3 ρ, 8 π μ_e m_p) . $)

从离子比热 $c_v^"ion"$ 的形式可见，它依赖物质的结晶性质。更具体地，它依赖库仑能与热能之比 $Γ$ 的临界值，记为 $Γ_m$。对 $Γ < Γ_m$，$c_v^"ion"$ 约化为 $(3/2) k_B$；高于该值时，离子比热由式 (25) 给出，其中 Debye 温度为

#eqn("27", $ Θ_D = 0.174 times 10^4 frac(2 Z, A) sqrt(ρ) . $)

我们看到所有这些量都依赖密度，而密度由流体静力平衡方程得到。因此，取决于所工作的引力框架，这些物质性质确实依赖它。正如第 4.2.2 节所见，这对白矮星中的冷却与结晶过程有重要后果。

== 3　Lane-Emden 形式体系

虽然 Lane-Emden 形式体系广为人知，几乎每本标准教材中都能找到，但在转向其修正引力对应物之前，让我们简要回顾它。粗略地说，它是球对称时空中带流体静力平衡方程与多方形式物态方程的无量纲 Poisson 方程。正如后文所见，它广泛用于许多天体物理问题。

=== 3.1　牛顿情形

考虑 Poisson 方程

#eqn("28", $ nabla^2 Φ = -4 π G ρ , $)

其中 $Φ$ 是引力势，$ρ$ 是能量密度，$G$ 是牛顿引力常数。考虑球对称时空，所有变量都是径向坐标的函数，即 $Φ equiv Φ(r)$、$ρ equiv ρ(r)$，Poisson 方程 (28) 与相应流体静力平衡方程具有以下形式：

#eqn("29", $ frac(1, r^2) frac(d, d r) (r^2 frac(d Φ, d r)) = -4 π G ρ , quad frac(d P, d r) = ρ frac(d Φ, d r) , $)

其中 $P equiv P(r)$。把两式应用于多方物态方程 (4)，这些方程可写为单个方程：

#eqn("30", $ frac(1, ξ^2) frac(d, d ξ) (ξ^2 frac(d θ, d ξ)) = -θ^n , $)

其中 $θ$ 是 $ξ$ 的函数，满足边界条件 $θ(0) = 1$、$θ'(0) = 0$，其中撇号 $equiv d\/d ξ$。上述方程就是 Lane-Emden 方程（LEE）。无量纲变量 $θ$、$ξ$ 与能量密度 $ρ$、径向坐标 $r$ 之间的关系如下：

#eqn("31", $ ρ = ρ_c θ^n , quad r = r_c ξ quad "其中" quad r_c = (frac(K (n + 1) ρ_c^(1\/n - 1), 4 π G))^(1\/2) . $)

其中 $ρ_c$ 表示中心密度。注意由 (4) 有

#eqn("32", $ P = P_c θ^(n+1) , $)

其中 $P_c := K ρ_c^(1 + n\/n)$。

#heading(level: 3)[练习]

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [1.], [推导 Lane-Emden 方程 (30)。],
 [2.], [在某些特定多方指数 $n$ 值下，LEE 有三个精确解。求 $n = 0$、$n = 1$ 与 $n = 5$ 时 LEE (30) 的精确解。],
 [3.], [在某些特殊情形（例如研究恒星核心发生的过程，见第 4.1 节），需要近中心解，且相比一般解容易得多。因此求 (30) 在 $ξ approx 0$ 附近的近似解，即 $θ(ξ approx 0)$ 的解析形式。],
)

已知所选多方指数 $n$ 与多方（常数或可变）$K$ 下 LEE 的解 $θ$，可立即得到给定天体物理物体的特征。因此，恒星总质量 $M$ 与其半径 $R$ 给出为

#eqn("33", $ M = 4 π r_c^3 ρ_c ω_n , quad R = γ_n (frac(K, G))^(n \/ (3 - n)) (frac(1, ρ_c))^((1 - n)\/n) tilde.equiv γ_n (frac(K, G))^(n \/ (3 - n)) M^((n - 3)\/n) , $)

其中

#eqn("34", $ ω_n = -ξ_1^2 (frac(d θ, d ξ))|_(ξ = ξ_1) , quad γ_n = (4 π)^(1 \/ (n - 3)) (n + 1)^(n \/ (3 - n)) ω_n^((n - 1)\/ (3 - n)) ξ_1^((1 - n)\/ (3 - n)) $)

而 $ξ_R$ 是使 $θ(ξ_R) = 0$ 的值。因此，$θ$ 的第一个零点指示物体半径。

#heading(level: 3)[练习]

推导式 (33) 给出的质量与半径。

密度与压强剖面分别由 (31) 与 (4) 给出，而温度剖面为

#eqn("35", $ T = K (frac(m_H μ, k_B))^(1\/n) ρ_c θ , $)

其中 $k_B$ 是 Boltzmann 常数，$m_H$ 是氢原子质量，$μ$ 是平均分子量。

#heading(level: 3)[练习]

推导温度剖面 (35)。

此外，还可以导出核心量，如核心温度 $T_c$、核心密度 $ρ_c$ 与核心压强 $P_c$：

#eqn("36", $ ρ_c = δ_n (frac(3 M, 4 π R^3)) , quad T_c = K (frac(m_H μ, k_B))^(1\/n) ρ_c , quad P_c := K ρ_c^(1 + n\/n) , $)

其中 $δ_n = -1/(3 ξ_1) (frac(d θ, d ξ))|_(ξ = ξ_1)$。

#heading(level: 3)[练习]

求 $n = 1.5$ 与 $n = 3$ 时 Lane-Emden 方程解对应的多方恒星质量、半径、中心温度与密度。

关于 LEE、其推广及进一步应用的更多内容见 [29]。下面聚焦其修正引力形式。

=== 3.2　修正引力

如果你对修正引力理论感兴趣，你已经知道其中一些提案也会修改牛顿极限方程。因此 Poisson 方程与流体静力平衡方程获得附加项，其形式取决于特定理论 [5,37,47,48,69]。我们可以把球对称时空的第一个方程一般地写为

#eqn("37", $ frac(1, r^2) frac(d, d r) (r^2 frac(d Φ, d r)) = -4 π G ρ + m_"gt"(r) , $)

其中修正引力项 $m_"gt"(r)$ 是给定引力理论特征的一般函数。这里也假设该函数的所有附加元素都依赖 $r$ 坐标。

类似地，采用多方 EoS (4) 与流体静力平衡方程 (1)，可把其改写为修正 Lane-Emden 方程（MLEE）：

#eqn("38", $ frac(1, ξ^2) frac(d, d ξ) (ξ^2 frac(d θ, d ξ)) = -θ^n + g_"mod0"(ξ) $)

其中

#eqn("39", $ g_"mod0" = frac(m_"gt"(r), 4 π G ρ_c) $)

是由给定理论诱导的无量纲项。注意它对 $ρ_c$ 的依赖。如下面例子所示，通常核心密度可以隐藏到重标度的理论参数中。

#heading(level: 3)[练习]

推导 MLEE (38)。

*例子：修正 Lane-Emden 方程*

#list(
  [*标量—张量理论（Horndeski 及更一般理论等）* [36,53,54]：
    #eqn("40", $ frac(1, ξ^2) frac(d, d ξ) [(1 + n/4 Υ ξ^2 θ^(n-1)) ξ^2 frac(d θ, d ξ)] + Υ/2 ξ^3 θ^n = -θ^n $)
    其中 $Υ$ 是理论参数。],
  [*Eddington 启发的 Born-Infeld 引力（EiBI）* [49]：
    #eqn("41", $ frac(d, d ξ) [ξ^2 frac(d θ, d ξ) (1 + α θ^(n-1))] = -ξ^2 θ^n $)
    其中 EiBI 修正隐藏在无量纲参数 $α = 2 r_c^2$ 中。注意它依赖多方参数以及恒星中心能量密度 $ρ_c$。],
  [*Palatini $f(R)$ 引力* [74]：
    #eqn("42", $ frac(1, ξ) frac(d^2, d ξ^2) (φ ξ^2 θ^n) - frac(2 α^n, n + 1) θ^(n+1) = -frac((φ + 1/2 ξ (d φ)/(d ξ))^n, sqrt(φ)) θ^n $)
    其中 $φ = 1 + 2 α θ^n$，而 $α = κ c^2 β ρ_c$ 是重标度的修正引力参数。],
  [*度规 $f(R)$ 引力*具有复杂得多的形式，见 [12]。],
)

=== 3.3　缓慢旋转的天体物理物体

上述形式体系在修正引力中研究非相对论物体时非常有用（见第 4 节）。然而，宇宙中一切都在旋转，因此如果有一天你想考虑更真实的模型（例如用观测数据检验你的引力或其他基本相互作用模型），就应包含旋转#footnote[以及磁场、能量输运性质、时间依赖性等……]。

我们能否在修正引力中得到旋转多方球的类似形式？答案是肯定的——可以采用 [17] 中的推导，写出旋转物体的 MLEE，如 [19] 所做。此外，甚至可以给出此类方程的一般解。让我们看看如何做到。

考虑沿 $z$ 轴以均匀角速度 $ω$ 缓慢旋转的物体。采用极坐标 ${r, μ (= cos ϑ), φ}$，此时的流体静力平衡方程为

#eqn("43", $ frac(partial P, partial r) = ρ frac(partial Φ, partial r) + ρ ω^2 r (1 - μ^2) , quad frac(partial P, partial μ) = ρ frac(partial Φ, partial μ) - ρ ω^2 r^2 μ $)

其中通过假设轴对称忽略了 $φ$。引力势 $Φ$ 如前所述携带给定引力理论引入的附加项。此外，Poisson 方程 (37) 中的额外项由于旋转也获得 $μ$ 依赖，即

#eqn("44", $ nabla^2 Φ = -4 π G ρ + m_"gt"(r, μ) , $)

其中与非旋转情形类似，项 $m_"gt"(r, μ)$ 是一般函数。除此之外，能量密度现在也依赖角坐标 $μ$，即 $ρ = ρ(r, μ)$，压强也是如此，因此多方 EoS 现在为

#eqn("45", $ P(r, μ) = K ρ^(1 + 1\/n) . $)

引入无量纲变量时也需记住 $μ$ 依赖，因此

#eqn("46", $ ρ = ρ_c Θ^n , quad r = r_c ξ quad "其中" quad r_c = (frac(K (n + 1) ρ_c^(1\/n - 1), 4 π G))^(1\/2) , $)

其中 $Θ equiv Θ(ξ, μ)$ 是 $ξ$ 与 $μ$ 的函数。于是可导出旋转多方球的如下 MLEE：

#eqn("47", $ frac(1, ξ^2) frac(partial, partial ξ) (ξ^2 frac(partial Θ, partial ξ)) + frac(1, ξ^2) frac(partial, partial μ) ((1 - μ^2) frac(partial Θ, partial μ)) = v + g_"mod"(ξ, μ) - Θ^n $)

其中引入了无量纲参数 $v = ω^2 / (2 π G ρ_c)$。它可解释为向外离心力与旋转多方球自引力的相对度量。另一方面，$g_"mod"(ξ, μ) = m_"gt"(r, μ)/(4 π G ρ_c)$ 是无量纲修正项，其形式在选定引力提案时明确。

#heading(level: 3)[练习]

推导旋转多方球的 MLEE (47)。

如前所述，可以把 (47) 的精确解 $Θ(ξ, μ)$ 写成非旋转 MLEE 解的形式，而后者通常比旋转对应物容易求解得多。事实证明，缓慢旋转的此类解具有如下形式 [19]：

#eqn("48", $ Θ(ξ, μ) = θ(ξ) + v ψ_0(ξ) + A_2 ψ_2(ξ) P_2(μ) , $)

其中 $P_2(μ)$ 是 Legendre 函数，量 $A_2$ 为

#eqn("49", $ A_2 = -frac(5, 6) frac(ξ_R^2, 3 ψ_2(ξ_R) + ξ_R ψ_2'(ξ_R)) . $)

无量纲半径 $ξ_1$ 是 $θ(ξ)$ 的第一个零点，撇号表示对 $ξ$ 的导数。函数 $ψ_0$ 与 $ψ_2$ 满足特定微分方程，取决于修正引力项。它们的形式可参见 [19]。(48) 的推导颇为繁琐技术性，这里略去。

由于函数 $ψ_0$ 与 $ψ_2$ 需满足的微分方程依赖引力模型，可能无法求解它们得到精确形式。然而 [19] 表明，对某些引力模型可以求解，例如：

*例子：修正 Poisson 方程*

#list(
  [*标量—张量理论（Horndeski 及更一般理论等）*： $nabla^2 Φ tilde -κ/2 ρ + Υ/4 nabla^2 (r^2 ρ)$],
  [*Eddington 启发的 Born-Infeld 引力*： $nabla^2 Φ tilde -κ/2 ρ + β/2 nabla^2 ρ$],
  [*Palatini $f(R)$ 引力* [69]： $nabla^2 V tilde -κ/2 ρ + 2 β nabla^2 ρ$],
)

看来该节给出的形式体系可应用于任何引力理论，只要其 Poisson 方程中出现的附加项是密度及其高阶径向导数或 Laplacian 的函数 [19]。

== 4　应用

由于所引入形式体系（及其向甚至更一般 EoS 的推广）应用众多，我们简要回顾现有文献，并仔细考察 LE 形式体系有直接用途的三个天体物理过程。因此我们只聚焦于恒星与次恒星演化的某些部分，主要关注质量不超过 $0.5 M_⊙$ 的物体（$M_⊙$ 是太阳质量）。如此限制的原因是这类物体的内部即使它们是主序上的真正恒星，也是完全对流的。这意味着其内部性质可由本章开头讨论的多方 EoS 很好描述，而后面给出的 LE 形式体系使我们能获得研究天体物理中非平凡问题的必要要素。

粗略地说，在到达主序之前，恒星物体（称为主序前（PMS）星）仍在收缩。在 HR 图上它沿所谓 Hayashi 轨迹演化，光度下降但表面温度变化不大。根据核心条件（主要是温度，但事实证明也取决于引力模型），PMS 星已经可以燃烧氘与锂等轻元素。另一方面，氢点火温度远高于其他轻元素。此外，当 PMS 星开始稳定燃烧氢时，它就成为真正恒星，进入恒星演化的主序阶段。核心产生的能量诱导压强平衡引力吸引，使恒星停止收缩。然而，如果中心温度与其他核心条件不足以实现稳定氢燃烧，物体会继续收缩，直到电子简并压足够高以抗衡引力吸引。这样的物体称为褐矮星，它辐射能量；由于除收缩阶段获得的能量外没有其他能源，它随时间冷却。我们将看到，所有这些过程都依赖引力模型。在此之前，先简要提及其他使用多方球与 LE 形式体系的工作。

由于在修正引力中流体静力平衡方程 [40,48,52]（综述见 [47]）与物质描述 [73] 被修改，预计天体物理物体内部性质与演化也会发生改变。因此，人们提出了若干利用恒星、褐矮星、（系外）行星与白矮星的检验。这些物体受修改影响最常见的特征是质量极限，如白矮星的 Chandrasekhar 质量极限 [6,7,18,30–32,60,61,78]、最小主序质量 [22,46,55,56]、氘燃烧最小质量 [51]、Jeans 质量 [13] 与不透明度质量 [77]。用于约束不同引力理论的另一种工具是从日震学获得的震动数据 [58,59] 或来自类地行星的震动分析 [39,41,42]。事实证明，当引力框架不同于牛顿时，恒星大气中的轻元素丰度 [76] 也会受到影响。非相对论恒星 [1,20,21,27,67,75]、褐矮星 [8,38]、白矮星 [33,61] 与巨行星 [77,79] 在修正引力中考虑的演化阶段也不同于其牛顿描述。此外，当 GAIA、James Webb 空间望远镜或 Nancy Grace Roman 空间望远镜提供更精确数据时，这些物体可用于约束不同理论。

=== 4.1　轻元素燃烧

作为所引入形式体系应用的一个例子，我们讨论发生在 PMS 与恒星内部的两个重要热核过程。研究它们需要 LE 方程的解。由于这些解依赖引力模型，所得结果将不同于牛顿结果。正如后文还将讨论的，这一结论带来重要后果与可能性。

==== 4.1.1　锂

由于我们处理质量为 $M$ 的低质量 PMS 星，如前所述它是完全对流的（除辐射大气外）。因此可以安全假设它充分混合，无需担心不同元素的非均匀分布。这也意味着物质性质由多方 EoS 与 LE 形式体系很好描述。记氢分数为 $X$，$""^7 "Li"$ 的消耗率表示为

#eqn("53", $ M frac(d f, d t) = -frac(X f, m_H) ∫_0^M ρ σ v d M , $)

其中 $f$ 是锂氢比。由于在温度范围 $T < 6 times 10^6 "K"$ 内处理非共振反应率，它给出为

#eqn("54", $ N_A σ v = S f_"scr" T_("c6")^(-2\/3) exp(-a T_("c6")^(-1\/3)) quad ("cm"^3 \/ "s" \/ "g") , $)

其中 $T_("c6") equiv T_c \/ 10^6 "K"$ 是核心温度，$f_"scr"$ 是屏蔽修正因子。无量纲参数 $S = 7.2 times 10^(10)$ 与 $a = 84.72$ 拟合到反应率 $""^7 "Li"(p, α) ""^4 "He"$ [15,50,70]。

由上述公式立即看出，为计算锂消耗率，需要求出中心温度 $T_c$ 与密度 $ρ$。幸运的是，由第 3.1 节，对给定引力理论可写出核心特征为

#eqn("55", $ T_c = 1.15 times 10^6 frac(μ_"eff", 0.6) (frac(M, 0.1 M_⊙)) (frac(R, R_⊙))^2 frac(δ^3, ξ_R^3 (-θ'(ξ_R)))^(1\/5) "K" $)
#eqn("56", $ ρ_c = 0.141 (frac(M, 0.1 M_⊙))^2 (frac(R, R_⊙))^(-3) delta (delta "g" \/ "cm"^3) , $)

其中考虑电子简并的平均分子量 $μ_"eff"$ 给出为

#eqn("57", $ frac(1, μ_"eff") = frac(1, μ_i) + frac(1, μ_e) frac(2 F_(3\/2)(η), 3 F_(1\/2)(η)) $)

其中 $μ_i = ρ N_A \/ n_i$ 是气体平均分子量，$η$ 是电子简并度，$F_n(η)$ 是第 $n$ 阶 Fermi-Dirac 函数。我们看到核心量的值通过修正 LE 的解（这里由 $δ$、$ξ_R$ 与 $θ$ 表示）而依赖修正引力。

对这种情况，PMS 星半径由 [70] 给出：

#eqn("58", $ frac(R, R_⊙) approx frac(7.1 times 10^(-2) γ, μ_"eff"^2 μ_e^(5\/3) F_(1\/2)^3(η)) (frac(0.1 M_⊙, M))^(1\/3) . $)

#heading(level: 3)[练习]

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [1.], [求多方函数 $K$。],
 [2.], [在 (53) 中把积分变量换为空间变量。],
 [3.], [利用 LE 形式体系把 (53) 改写为 LE 变量的形式。],
)

按照上述练习步骤，锂消耗率将具有如下形式（$u equiv a T_("c6")^(-1\/3)$）：

#eqn("59", $ frac(d, d t) ln f tilde (u/a)^2 ∫_0^(ξ_R) f_"scr" h(θ, u) d ξ (frac(1, s)) , $)

其中 $h(θ, u)$ 是 $u$ 与 LE 方程解的函数，需在上述练习中确定。要解析求解 $n = 3/2$ 的修正 LE 方程并继续计算而不需数值方法，可能性极小。不过我们应注意低质量恒星中的燃烧过程发生在核心，因此第 3.1 节某练习中得到的近中心近似 $θ(ξ approx 0)$ 足以满足需要。取决于引力理论，其形式也可能依赖理论参数。

在假设简并参数 $η$ 的时间演化相对恒星尺寸（即半径）变化不显著的情况下，式 (59) 的积分容易进行。因此，对质量 $M > 0.2 M_⊙$ 的 PMS 星，锂消耗 $F$ 为

#eqn("60", $ F = ln frac(f_0, f) &= 5.6 times 10^(14) T_"eff"^(-4) (frac(X, 0.7)) (frac(0.1 M_⊙, M))^3 (frac(0.6, μ_"eff"))^6 \
  &quad times S f_"scr" a^(1\/6) g(u) [1 + "可能的修正引力项" frac(ξ_R^7 (-θ'(ξ_R))^2, δ^2)] , $)

其中 $f_0$ 是初始丰度，$T_"eff"$ 是有效温度，$g(u) = u^(-37\/2) e^(-u) - 29 Γ(-37\/2, u)$，$Γ(-37\/2, u)$ 是上不完全 gamma 函数。即使没有可能的修正引力修正项，修正引力的效应也清晰可见，因为最后的分式包含修正 LE 解。

#heading(level: 3)[练习]

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [1.], [利用 Stefan-Boltzmann 方程与维里定理求半径与光度作为时间的函数。],
 [2.], [用中心温度 $T_c$ 写出收缩时间 $t_"cont" = -R \/ (d R \/ d t)$（式 (61)）。],
 [3.], [假设 PMS 星在到达主序时消耗其锂，使收缩时间 $t_"cont"$ 与破坏时间 $t_"dest"$ 相当，求 $0.5 M_⊙$ 星的中心温度、年龄、半径与光度。破坏时间由 $t_"dest" = m_p \/ (X ρ <σ v>)$（式 (62)）给出。],
)

==== 4.1.2　氢

当年轻恒星到达主序，意味着其核心温度足够高以开始氢点火。该过程产生的能量通过恒星表面辐射掉。事实证明，这种稳定过程发生在质量足够大的物体中。我们现在计算这个临界质量，称为最小主序质量。

氢点火过程单位质量的能量产生率具有幂律形式 [11,26]：

#eqn("63", $ dot(epsilon)_("pp") = dot(epsilon)_c (frac(T, T_c))^s (frac(ρ, ρ_c))^(u-1) , quad dot(epsilon)_c = dot(epsilon)_0 T_c^s ρ_c^(u-1) , $)

其中两个指数可近似为 $s approx 6.31$ 与 $u approx 2.28$，而 $dot(epsilon)_0 approx 3.4 times 10^(-9) "ergs" "g"^(-1) "s"^(-1)$。再次考虑氢分数 $X = 0.75$ 的 PMS 星，低质量恒星中每个电子的重子数为 $μ_e approx 1.143$。氢燃烧产生的光度为

#eqn("64", $ L_"HB" = ∫ dot(epsilon)_("pp") d M , $)

其中同样可以利用 LE 形式体系。考虑由 (8) 给出多方函数 $K$ 的多方球与近零解 $θ(ξ approx 0)$，得到

#eqn("65", $ frac(L_"HB", L_⊙) = 1.53 times 10^7 Ψ^(10.15) δ^(3\/2) M_(-1)^(5.487) times frac(11.977, (Ψ + α_d)^(16.46) ω_(3\/2) γ_(3\/2)^(16.46)) , $)

其中 $L_⊙$ 是太阳光度，$M_(-1) = M/(0.1 M_⊙)$。与之前一样，修正引力效应通过修正 LE 方程的解体现。

#heading(level: 3)[练习]

按照第 4.1.1 节类似步骤，推导 (65)。

为求最小主序质量，需要写出 Stefan-Boltzmann 方程 (18)（黑体近似取 $f = 1$）作为质量 $M_(-1)$ 的函数。令两个光度相等，即 $L_"HB" = L$，将给出 PMS 星稳定点燃并燃烧氢所需的临界质量 $M_"HB"$。

由 LE 形式体系已有半径作为质量的函数 (33)，但有效温度（假设为辐射能量的光球温度）的获得要复杂得多。通常使用恒星内部与光球中计算的比熵匹配程序 [11]：

#eqn("66", $ T_"ph" = frac(1.8 times 10^6 ρ_"ph"^(0.42), Ψ^(1.545)) . $)

#heading(level: 3)[练习]

利用光球定义（光深 (19) 等于 $2/3$）与表面引力为常数的假设：

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [1.], [求光球压强 $p_"eff"$。],
 [2.], [假设光球物质可由理想气体近似，利用 (66) 与所得 $p_"eff"$ 求光球密度 $ρ_"eff"$。],
 [3.], [写出 Stefan-Boltzmann 定律作为质量 $M_(-1)$ 的函数。],
 [4.], [证明最小主序质量由式 (67) 给出： $M_"MSM" \/ M_(-1) = 0.290 (γ_(3\/2)^(0.09) ω_(3\/2)^(0.09) (α_d + Ψ)^(1.509), δ_(3\/2)^(0.51) Ψ^(1.325)) (1 + "可能的修正引力项")$。],
)

=== 4.2　冷却过程

==== 4.2.1　褐矮星

由于核心条件不足以点燃氢并产生辐射压平衡引力吸引，质量低于 $M_"MSM" \/ M_(-1)$ 的 PMS 物体（以下称为褐矮星）继续收缩。没有稳定能量产生，因此褐矮星辐射储存的能量并随时间冷却。由于持续收缩，简并气体的贡献开始显著，并且随时间变化，因为褐矮星在达到平衡（即电子简并压平衡引力）前仍在收缩。因此我们仍可处理多方球，但函数 $K$ 需调整为有限温度下简并态与理想气体态的混合物（及其他改进，见第 2.1 节），由 (9) 给出。与低质量恒星情形类似，最大挑战是导出 Stefan-Boltzmann 方程 (18) 中出现的有效温度。再次使用熵匹配程序，有效温度 $T_"eff"$ 用简并参数 $η (= Ψ^(-1))$ 与光球密度 $ρ_"ph"$ 表示为 [3]：

#eqn("68", $ T_"eff" = b_1 times 10^6 ρ_"ph"^(0.4) η^ν K , $)

其中参数 $b_1$ 与 $ν$ 取不同值，因为它们取决于描述金属氢与氦态（褐矮星内部）和光球（由分子氢与氦组成）之间相变所采用的特定模型。

#heading(level: 3)[练习]

按照第 4.1.2 节类似步骤，导出有效温度并证明光度由式 (69) 给出：

#eqn("69", $ L &= frac(1.1424^(0.0721) L_⊙, κ_R) (frac(M, M_⊙))^(1.239) \
  &quad times frac(η^(2.856 ν) b_1^(2.856), γ^(0.286) (1 + b + a η)^(0.2848)) (1 + "可能的修正引力项") . $)

然而，电子简并度 $η$ 是时间的函数，因此需要找到该依赖关系。这同样可以通过内部熵（是 $η$ 的函数）与热力学定律完成。该程序的结果给出

#eqn("70", $ frac(d η, d t) &= -frac(1.1634 times 10^(-18) b_1^2.856 μ_"1mod", κ^(8\/3) 1.1424 μ_e^2 R) (frac(M, M_⊙))^(1.094) \
  &quad times η^(2.856 ν) (1 + b + a η)^(1.715) γ^(0.7143) (1 + "可能的修正引力项") , $)

其中 $μ_"1mod"^(-1) = μ_1^(-1) + (x_(H^+) (1 - x_(H^+)))/(2 - x_(H^+))$（原文如此，此处按排版样式），$μ_1$ 由 (10) 给出。式 (70) 与 (69) 配合初始条件 $t = 0$ 时 $η = 1$，给出给定引力理论中褐矮星冷却过程的模型。

==== 4.2.2　白矮星

质量为 $(10 plus.minus 2) M_⊙$ 的主序星最终状态是白矮星——一种非常致密的恒星，主要由前身星的核心组成。白矮星质量略高于太阳质量，但半径小得多。由于在恒星演化的该阶段主要能源是先前活动阶段（即恒星内部发生热核反应时）储存的能量，这种恒星遗迹也随时间冷却。这里我们聚焦考虑结晶的冷却过程。当白矮星核心开始结晶时，释放潜热，贡献被辐射掉的热能，从而延迟冷却过程。一旦恒星凝固，比热遵循 Debye 定律（称为 Debye 冷却）。在修正引力中只考虑恒星总热能 (23) 辐射的最简单冷却模型在 [33] 中给出。下面我们展示如何纳入对 Debye 温度与库仑热能比的依赖，并加入结晶过程。

因此，离子与电子热能 (21) 在时间 $t$ 内减少产生的光度为

#eqn("71", $ L_"thermal" = -frac(d U, d t) = -frac(M, A m_p) overline(c)_v frac(d T, d t) , $)

其中平均比热由 (22) 与 (25) 给出。不过还需考虑结晶过程中释放的潜热。假设其约为 $k_B T$（后文取数值系数为 1），这一能量释放对光度的贡献由 [71] 给出：

#eqn("72", $ L_"latent" = k_B T frac(d (m_s \/ A m_p), d t) , $)

其中 $m_s$ 是已结晶的质量。把它写为

#eqn("73", $ L_"latent" = k_B T frac(M, A m_p) frac(1, M) frac(d m, d r) frac(d r, d ρ) frac(d ρ_s(T), d T) frac(d T, d t) , $)

其中引入 $ρ_s(T)$ 作为温度 $T$ 下已结晶物质密度。

#heading(level: 3)[练习]

推导式 (73)。

已结晶物质密度 $ρ_s(T)$ 通过库仑能与热能之比 $Γ$ 相关 [35]：

#eqn("74", $ Γ = 2.28 times 10^5 (frac(Z^2 ρ_s, A^(1\/3) T))^(1\/3) . $)

当上述比值达到临界值即 $Γ = Γ_m$ 时，结晶过程开始。

#heading(level: 3)[练习]

证明当考虑结晶过程时，有 $frac(d ρ_s, d T) = frac(3 ρ_s, T)$（式 (75)）。

利用上述关系，光度 (73) 取如下形式：

#eqn("76", $ L_"latent" = 3 ρ_s k_B frac(M, A m_p) frac(1, M) frac(d m, d r) frac(d r, d ρ) frac(d T, d t) . $)

注意 $frac(d m, d r)$ 与 $frac(d r, d ρ)$ 在满足 $ρ(r_*) = ρ_s(T)$ 的半径 $r_*$ 处取值。因此，我们最终导出冷却方程：

#eqn("77", $ L = frac(3 k_B M, A m_p) (-frac(overline(c)_v, 3 k_B) + ρ_s) frac(1, M) frac(d m, d r) frac(d r, d ρ) frac(d T, d t) , $)

其中修正引力的效应由密度剖面 $ρ(r)$ 给出，它是修正平衡方程（或修正 LE 方程）的解。与褐矮星情形类似，这样的方程可得到物体年龄。可以证明，修正引力中的白矮星是比牛顿框架下更年轻的物体（即恒星冷却更快）。

== 5　结论

我们引入了一个标准形式体系，用于在修正引力框架中给出恒星与次恒星物体的流体静力平衡。此外还简要讨论了其他主要与物质性质相关的方程，它们允许描述低质量恒星、褐矮星、巨行星以及白矮星内部发生的过程。作为例子，我们讨论了恒星核心中的轻元素点火，如氢与锂燃烧。关于演化阶段，我们展示了如何利用修正 Lane-Emden 形式体系研究褐矮星与白矮星的冷却过程。

然而仍有许多工作要做。我们刚刚读到少数在修正引力框架中描述的过程。如 [4] 所示，我们在恒星曲率区域（介于有问题宇宙学尺度与经过充分检验的太阳系及致密物体尺度之间）的模型检验还不多。这一间隙可能潜藏对广义相对论的修正起点，正是修正引力界着力寻找的。

#heading(level: 2)[致谢]

本工作得到 MICINN（西班牙）Ayuda Juan de la Cierva–incorporación 2020 No. IJC2020-044751-I 的支持。

== 参考文献

#reflist[
#refitem(1, [D. Aguiar Gomes, A. Wojnar, Eur. Phys. J. C 83(6), 492 (2023)])
#refitem(2, [P.J. Armitage, Astrophysics of Planet Formation (Cambridge University Press, 2010)])
#refitem(3, [S. Auddy, S. Basu, S.R. Valluri, Adv. Astron. 2016 (2016)])
#refitem(4, [T. Baker et al., Astrophys. J. 802, 63 (2015)])
#refitem(5, [M. Banados, P.G. Ferreira, Phys. Rev. Lett. 105, 011101 (2010)])
#refitem(6, [S. Banerjee et al., J. Cosmol. Astropart. Phys. 2017(10), 004 (2017)])
#refitem(7, [I.S. Belfaqih, H. Maulana, A. Sulaksono, Int. J. Mod. Phys. D 30, 2150064 (2021)])
#refitem(8, [M. Benito, A. Wojnar, Phys. Rev. D 103, 064032 (2021)])
#refitem(9, [L. Bildsten et al., Astrophys. J. 482, 442 (1997)])
#refitem(10, [F. Birch, Phys. Rev. 71, 809 (1947)])
#refitem(11, [A. Burrows, Adam. J. Liebert, Rev. Mod. Phys. 65, 301 (1993)])
#refitem(12, [S. Capozziello et al., Phys. Rev. D 83, 064004 (2011)])
#refitem(13, [S. Capozziello et al., Phys. Rev. D 85, 044022 (2012)])
#refitem(14, [S. Capozziello, M. De Laurentis, Phys. Rep. 509, 167–321 (2011)])
#refitem(15, [G.R. Caughlan, W.A. Fowler, At. Data Nucl. Data Tables 40, 283 (1998)])
#refitem(16, [G. Chabrier, D. Saumon, W.B. Hubbard, J.I. Lunine, Astrophys. J. 391, 817 (1992)])
#refitem(17, [S. Chandrasekhar, Mon. Not. R. Astron. Soc. 93, 390–406 (1933)])
#refitem(18, [S. Chandrasekhar, Mon. Not. R. Astron. Soc. 95, 207–225 (1935)])
#refitem(19, [S. Chowdhury, P. Banerjee, A. Wojnar, arXiv:2212.11620 (2022)])
#refitem(20, [S. Chowshury, T. Sarkar, Mon. Not. R. Astron. Soc. 523(1), 518–526])
#refitem(21, [S. Chowdhury, T. Sarkar, J. Cosmol. Astropart. Phys. 2021(05), 040 (2021)])
#refitem(22, [M. Crisostomi, M. Lewandowski, F. Vernizzi, Phys. Rev. D 100, 024025 (2019)])
#refitem(23, [P.A.M. Dirac, Mathematical Proceedings of the Cambridge Philosophical Society, vol. 26, 3rd edn. (Cambridge University Press, 1930)])
#refitem(24, [E. Fermi, Zeitschrift für Physik 48, 73–79 (1928)])
#refitem(25, [R.P. Feynman, N., E. Teller, Phys. Rev. 75, 1561 (1949)])
#refitem(26, [W.A. Fowler, G.R. Caughlan, B.A. Zimmerman, Annu. Rev. Astron. Astrophys. 13, 69 (1975)])
#refitem(27, [M. Guerrero, D. Rubiera-Garcia, A. Wojnar, Eur. Phys. J. C 82, 707 (2022)])
#refitem(28, [C.J. Hansen, S.D. Kawaler, V. Trimble, Stellar Interiors: Physical Principles, Structure, and Evolution (Springer Science & Business Media, 2012)])
#refitem(29, [G.P. Horedt, Polytropes: Applications in Astrophysics and Related Fields, vol. 306. (Springer Science & Business Media, 2004)])
#refitem(30, [R.K. Jain, C. Kouvaris, N. Nielsen, Phys. Rev. Lett. 116, 151103 (2016)])
#refitem(31, [S. Kalita, B. Mukhopadhyay, Astrophys. J. 909, 65 (2021)])
#refitem(32, [S. Kalita, L. Sarmah, Phys. Lett. B 827, 136942 (2022)])
#refitem(33, [S. Kalita, L. Sarmah, A. Wojnar, Universe 8, 647 (2022)])
#refitem(34, [R. Kippenhahn, A. Weigert, A. Weiss, Stellar Structure and Evolution, vol. 192, 2nd edn. (Springer-Verlag, Berlin. 1990)])
#refitem(35, [D. Koester, Astron. Astrophys. 16, 459 (1972)])
#refitem(36, [K. Koyama, J. Sakstein, Phys. Rev. D 91, 124066 (2015)])
#refitem(37, [K. Koyama, J. Sakstein, Phys. Rev. D 108(2), 024016 (2023)])
#refitem(38, [A. Kozak, K. Soieva, A. Wojnar, arXiv:2205.12812 (2022)])
#refitem(39, [A. Kozak, A. Wojnar, Phys. Rev. D 104, 084097 (2021)])
#refitem(40, [A. Kozak, A. Wojnar, Eur. Phys. J. C 81, 492 (2021)])
#refitem(41, [A. Kozak, A. Wojnar, Universe 8, 3 (2022)])
#refitem(42, [A. Kozak, A. Wojnar, Int. J. Geom. Methods Mod. Phys. 19(Supp01), 2250157 (2022)])
#refitem(43, [T.W.A. Müller, W. Kley, Astron. Astrophys. 539, A18 (2012)])
#refitem(44, [Sh. Nojiri, S.D. Odintsov, Phys. Rep. 505, 59–144 (2011)])
#refitem(45, [Sh. Nojiri, S.D. Odintsov, V.K. Oikonomou, Phys. Rep. 692, 1–104 (2017)])
#refitem(46, [G.J. Olmo, D. Rubiera-Garcia, A. Wojnar, Phys. Rev. D 100, 044020 (2019)])
#refitem(47, [G.J. Olmo, D. Rubiera-Garcia, A. Wojnar, Phys. Rep. 876, 1–75 (2020)])
#refitem(48, [G.J. Olmo, D. Rubiera-Garcia, A. Wojnar, Phys. Rev. D 104, 024045 (2021)])
#refitem(49, [P. Pani, V. Cardoso, T. Delsate, Phys. Rev. Lett. 107, 031101 (2011)])
#refitem(50, [G. Raimann, Z. Phys, Hadrons Nucl. 347, 73–74 (1993)])
#refitem(51, [A.S. Rosyadi et al., Eur. Phys. J. C 79, 1030 (2019)])
#refitem(52, [R. Saito et al., J. Cosmol. Astropart. Phys. 2015(06), 008 (2015)])
#refitem(53, [J. Sakstein, Phys. Rev. D 92, 124045 (2015)])
#refitem(54, [J. Sakstein, Phys. Rev. Lett. 115, 201101 (2015)])
#refitem(55, [J. Sakstein, Phys. Rev. Lett. 115, 201101 (2015)])
#refitem(56, [J. Sakstein, Phys. Rev. D 92, 124045 (2015)])
#refitem(57, [E.E. Salpeter, H.S. Zapolsky, Phys. Rev. 158, 876 (1967)])
#refitem(58, [I.D. Saltas, J. Christensen-Dalsgaard, Astron. Astrophys. 667, A115 (2022)])
#refitem(59, [I.D. Saltas, I. Lopes, Phys. Rev. Lett. 123, 091103 (2019)])
#refitem(60, [I.D. Saltas, I. Sawicki, I. Lopes, J. Cosmol. Astropart. Phys. 2018(05), 028 (2018)])
#refitem(61, [L. Sarmah, S. Kalita, A. Wojnar, Phys. Rev. D 105, 024028 (2022)])
#refitem(62, [M. Schwarzschild, Structure and Evolution of Stars (Princeton University Press, 2015)])
#refitem(63, [K. Schwarzschild, Nachrichten göttingen. Math. Phys. Klasse 195, 41–53 (1906)])
#refitem(64, [S. Seager et al., Astrophys. J. 669, 1279 (2007)])
#refitem(65, [T.P. Sotiriou, V. Faraoni, Rev. Mod. Phys. 82, 451 (2010)])
#refitem(66, [D.J. Stevenson, Ann. Rev. Astron. Astrophys. 29, 163–193 (1991)])
#refitem(67, [M.C. Straight, J. Sakstein, E.J. Baxter, Phys. Rev. D 102, 124018 (2020)])
#refitem(68, [L.H. Thomas, Mathematical Proceedings of the Cambridge Philosophical Society, vol. 23, 5th edn. (Cambridge University Press, 1927)])
#refitem(69, [J.D. Toniato, D.C. Rodrigues, A. Wojnar, Phys. Rev. D 101, 064050 (2020)])
#refitem(70, [G. Ushomirsky et al., Astrophys. J. 497, 253 (1998)])
#refitem(71, [H.M. Van Horn, Astrophys. J. 151, 227 (1968)])
#refitem(72, [S.P. Weppner et al., Mon. Not. R. Astron. Soc. 452, 1375–1393 (2015)])
#refitem(73, [A. Wojnar, Phys. Rev. D 107(4), 044025 (2023)])
#refitem(74, [A. Wojnar, Eur. Phys. J. C 79, 51 (2019)])
#refitem(75, [A. Wojnar, Phys. Rev. D 102, 124045 (2020)])
#refitem(76, [A. Wojnar, Phys. Rev. D 103, 044037 (2021)])
#refitem(77, [A. Wojnar, Phys. Rev. D 104, 104058 (2021)])
#refitem(78, [A. Wojnar, Int. J. Geom. Methods Mod. Phys. 18(Supp01), 2140006 (2021)])
#refitem(79, [A. Wojnar, Phys. Rev. D 105, 124053 (2022)])
]
