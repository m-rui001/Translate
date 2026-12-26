#import "../template.typ": *
#import "../figures.typ": *

// 第 5 章
#heading(level: 1, outlined: true, bookmarked: true)[第 5 章　Kerr 型主天体平面 CRTBP 的超牛顿动力学]

#chapter-author([Suparna Roychowdhury、Roopkatha Banerjee], [圣泽维尔学院物理系，印度加尔各答；印度科学研究所计算与数据科学系，印度班加罗尔])

#abstract-block[
  *摘要*　本文讨论经典平面圆型限制性三体问题（CRTBP）在自旋主天体情形下、于超牛顿近似框架中的动力学 [27]。我们首先讨论在所谓 Fodor–Hoenselaers–Perjés 程序中构造超牛顿势，其中同时保留质量与自旋的一阶非牛顿贡献。利用该势，我们随后讨论质量为无穷小的测试粒子在两个主天体赤道面内运动的模型。接着讨论系统从牛顿区域过渡到超牛顿区域时的动力学。然后研究系统不动点随参数 $epsilon$ 的演化与稳定性，并利用 Poincaré 截面映射与最大 Lyapunov 指数作为混沌指标分析粒子动力学。我们将证明，对于所考察的两个主天体质量比情形（$epsilon = 0.001, 0.5$），$epsilon$ 的中间值似乎最混沌。我们还得出结论：对于所有非零 $epsilon$ 值，系统的混沌程度都高于牛顿系统，也高于具有 Schwarzschild 型主天体的平面圆型限制性三体问题。
]

== 1　引言

在现代天体力学与动力天文学领域，最引人入胜且重要的问题之一是多体动力学，特别是圆型限制性三体问题 [113]。该问题已应用于天文学的多个领域，如行星动力学、星系与星团动力学，甚至分子动力学。从 Euler 首次在会合（旋转）坐标系中表述 CRTBP，到 Lagrange 证明五个平衡点的存在（在这些点处各物体引力相互抵消），CRTBP 近三个世纪以来一直是密集研究的领域。Lagrange 之后不久，Jacobi 引入其运动积分，随后 Hill 广泛利用它确定三体问题中小行星的运动，并引入所谓零速度曲线（ZVC），确立物体可以运动的区域。19 世纪，Poincaré 著名地研究了 Hill 问题，并能选择导致 CRTBP 周期轨道的初始条件。这导致对三体问题周期轨道的系统搜索，并随着现代计算机的出现而蓬勃发展。目前，随着 LIGO 的启用以及双黑洞并合引力波的探测 [1,2]，对强引力场中此类系统的研究再次成为激烈研究的领域。这些发现涉及的黑洞质量范围为 $10 – 100 M_⊙$，都与最初由大质量恒星死亡形成相一致。关于 CRTBP 历史及其数世纪发展的出色综述，读者可参阅 [83]。

还有强有力的观测证据表明，另一类超大质量黑洞（SMBH），质量范围 $10^5$ 到 $10^10 M_⊙$，存在于几乎所有星系中心 [7]。预计其中一些 SMBH 会随着其宿主星系合并而成对成为双星 [8]。事实上，有充分证据表明若干个活动星系具有双核 [59,81]。还有人推测，其中一些 SMBH 双星最终的旋进与并合构成计划中的 LISA 天文台的主要引力波源 [3]。此外，越来越多证据表明存在正在并合的 Kerr 黑洞双星 [7,48,93]，它们是引力辐射源。

在这类同时吸积的双黑洞并合中，研究吸积盘内或这些致密物体周围晕中测试粒子的混沌动力学已成为首要课题 [23,24,46,50,53,55,56,70,72,74,77,95,119,129–134,137]。一些作者还研究了可用于此类非线性混沌问题的数值方案与技术，以及这些系统的动力学 [74,134,138]。在广义相对论框架内，已有一些工作相当详细地研究了单个致密物体磁场与强引力场作用下带电粒子的此类动力学 [60–64,115]。此类研究已扩展到吸积黑洞相对论引力场影响下测试粒子的运动 [98–100,118,125]，以及延展天体产生的引力影响下的运动 [30,68,117,127]。

另一方面，动力系统中的逃逸粒子数十年来也一直是关注对象。特别是 Hamilton 系统中的逃逸问题与混沌散射问题直接相关，后者在过去十年一直是活跃研究领域，并且仍是一个开放领域 [9,10,12–14,17,20,21,36,79,88,96]。众所周知，某些类型的 Hamilton 系统具有有限逃逸能量。对较低粒子能量，这些系统的等势面是闭合的，因此不可能逃逸。对高于逃逸能量的能量，这些曲面打开，出现通向无穷远的出口通道，粒子可经此逃逸。关于此类“开放”或“漏泄”Hamilton 系统已有大量工作 [6,22,38,57,67,87,102–104,139–144]。然而不用说，这一文献列表既不完整也不穷尽，只是表明这些领域已有并仍在继续的大量工作。

限制性三体问题（RTBP）是具有逃逸的开放 Hamilton 系统的绝佳例子 [123,124]。过去数十年中，大量研究致力于 RTBP 中轨道的分类。它始于 [85,86] 的开创性工作，其中轨道初始条件被分类为有界、逃逸或碰撞。此外，有界轨道根据测试粒子绕主源的运动会进一步划分为轨道族。此类分类也在行星系统、地月系统与土星—土卫六系统背景下进行过 [29,143]。在此背景下，需要提及 RTBP 的一个简化修改是 Hill 近似，它关注次级源附近 [52,91,92,108,109]。这便于研究测试粒子在 Lagrange（平衡）点 $L_1$ 与 $L_2$ 附近的运动。这里应指出，Hill 近似仅在次级质量远小于主天体质量时有效。把原点平移到次级天体中心并适当重新标度坐标，可直接从经典 RTBP 得到 Hill 模型。Hill 问题被 [78] 证明不可积，并被 [101] 证明是混沌的。随后，通过系统分类轨道初始条件对该问题进行了深入数值研究 [144]。更准确地说，轨道初始条件被分为四类：(i) 非逃逸规则轨道；(ii) 捕获混沌轨道；(iii) 逃逸轨道；(iv) 碰撞轨道。此外，圆型限制性三体问题（CRTBP）中平衡点问题也已得到广泛而详细的研究（见 [51] 及其参考文献）。Sun-Jupiter 系统中 Lagrange 点 $L_4$ 与 $L_5$ 周围特洛伊小行星的发现 [82]，以及最近对 Sun-Earth 系统 $L_4$ 周围小行星的观测 [18]，极大推动了对该课题的理论研究。此外，非保守 RTBP 的动力学也已广泛研究，例如带引力辐射的 CRTBP [94]、椭圆限制性三体问题 [121] 以及带阻力耗散 CRTBP [122]。

在低速度与弱引力假设下研究相对论性 CRTBP 的最早尝试之一由 [65] 于 1967 年作出。他首次使用 Einstein-Infeld-Hoffmann（EIH）形式体系 [37] 研究后牛顿方程。此后若干作者研究了该问题，尝试显式给出 Lagrangian [19]。一些作者还试图探索后牛顿修正对 Lagrange 点的偏离 [75]。此外，在 GR 区域使用至一阶的 EIH 近似也尝试过解析解 [135]。最近，作为后牛顿 CRTBP 中混沌轨道的首批研究之一，[53] 探索了两个主天体之间分离距离的影响。他们观察到，如果主天体足够接近，后牛顿动力学在定性上相当不同，特别是某些牛顿有界轨道变得不稳定。

在更近期的研究中，若干作者利用为非旋转 Schwarzschild 型（Paczyński-Wiita 势）[89] 与旋转 Kerr 型主天体 [4,80,97] 发展的伪牛顿势来表述该问题，以避免后牛顿表述的复杂性。随后，近年来对单个 Schwarzschild 主天体、双星系统以及 Kerr 型主天体周围测试粒子的轨道与动力学进行了详细研究，旨在考察相对论区域内轨道的混沌与不稳定性质。在最近一项研究中，[33] 使用 Fodor-Hoenselaers-Perjés（FHP）程序 [41]（考虑 [107] 的修正）导出两个不带电无自旋粒子（建模为多极矩 $m$ 的源）引力场的近似势。在该工作中，他们使用 Poincaré 截面与 Lyapunov 指数作为混沌指标，探索无质量测试粒子的动力学。正如他们所说，该势不像其他伪牛顿势那样是特设的，而是精确地从源的多极结构导出。在当前研究中，我们也沿类似路线，使用 FHP 程序导出旋转双星系统的多极结构。随后，我们在 CRTBP 方案中构造超牛顿势，以模拟该系统对测试粒子的引力效应。

文章组织如下。下一节我们使用 FHP 程序给出每个 Kerr 型源引力超牛顿势的表述。接着给出 CRTBP 背景下测试粒子的 Lagrangian 与运动方程。在随后一节中，我们详细分析 Hill 曲线或零速度曲面，系统通过超牛顿势中的参数 $epsilon$ 从 FHP 超牛顿近似逐渐过渡到经典区域。这里还详细分析轨道，并讨论系统不动点及其随参数 $epsilon$ 的稳定性。轨道性质的分类使用 Poincaré 截面与计算最大 Lyapunov 指数的变分法，如先前若干作者所做。下一节比较测试粒子围绕 Schwarzschild 与自旋主天体双星系统的动力学。最后总结主要结果，并提出若干未来研究方向。

== 2　Kerr 双星的超牛顿势表述

我们考虑的 CRTBP 版本由两个大质量自旋主天体组成，质量分别为 $M_1$ 与 $M_2$，内禀角动量分别为 $a_1$ 与 $a_2$，位置分别为 $X_1$ 与 $X_2$，它们在 $x - y$ 平面内绕共同质心（取为原点 $O$）作圆轨道运动。中心间距保持固定且足够远，轨道角速度为 $ω_0$。目标是为该 CRTBP 系统建立超牛顿势（至一阶非牛顿项），并写出测试粒子在该势作用下的 Euler-Lagrange 运动方程。构型示意图见图 1。

#figcetz("1", [质心系中两个主天体 $M_1$ 与 $M_2$ 的构型。质心系以角频率 $ω_0 (= 1)$ 绕 $z$ 轴旋转。质量为无穷小的测试粒子 $P$ 置于赤道面内任意位置。], cetz-fig5-1(), width: 66%)

为模拟当前 CRTBP 的动力学，我们采用 Fodor-Hoenselaers-Perjés（FHP）程序，对每个主天体的质量与转动势展开到一阶非牛顿项。这本质上产生一阶广义相对论效应，其动力学将在下一节详细分析。该系统的超牛顿势随后通过叠加两个主天体对应的势构造，二者被建模为绕共同质心作圆轨道。然后我们写出测试粒子在此类势作用下的 Lagrangian 与运动方程。

=== 2.1　超牛顿势

现在简要概述 FHP 程序的步骤，以构造当前问题的超牛顿势。FHP 算法涉及在所谓 Ernst 形式体系中分解 Einstein 场方程。在此形式体系中，通过引入复势 $ζ$ 与 $Ψ$，GR 场方程被约化为一对复方程。这些复势又通过关系

#eqn("1", $ ζ = frac(1 - ξ, 1 + ξ) , quad Ψ = frac(ς, 1 + ξ) $)

用两个新势 $ξ$ 与 $ς$ 定义。场势满足 [39,40]

#eqn("2", $ (ξ ξ^* - ς ς^* - 1) nabla^2 ξ = 2 (ξ^* nabla ξ - ς^* nabla ς) dot.c nabla ξ , $)
#eqn("3", $ (ξ ξ^* - ς ς^* - 1) nabla^2 ς = 2 (ξ^* nabla ξ - ς^* nabla ς) dot.c nabla ς . $)

上述方程组是 Einstein-Maxwell 场方程的另一种表示。事实上，它们可解释为描述定常轴对称源周围时空的 Papapetrou 度规的 Laplace 方程推广：

#eqn("4", $ d s^2 = -F (d t - ω d φ)^2 + F^(-1) [e^(2 γ) (d ρ^2 + d z^2) + ρ^2 d φ^2] , $)

其中度规系数 $F$、$ω$ 与 $γ$ 仅依赖 Weyl-Papapetrou 坐标 $ρ$ 与 $z$。这些度规函数可用 Ernst 复势 [107] $ζ$ 与 $Ψ$ 重新表述，并由相关 Einstein-Maxwell 场方程 (2) 与 (3) 描述。

新场势 $ξ$ 与 $ς$ 按如下方式联系经典引力势与电磁势：

#eqn("5", $ ξ = Φ_M + i Φ_J , quad ς = Φ_E + i Φ_H , $)

其中 $Φ_M$、$Φ_J$、$Φ_E$ 与 $Φ_H$ 分别表示质量势、角动量势、静电势与磁势。由于我们的有质量自旋主天体不带电磁场，令 $Φ_E = Φ_H = 0$，由 (1) 得 $ς = Ψ = 0$。[44,49] 的开创性工作使我们能够确定渐近平坦时空的多极矩。在此处方中，诱导 3-度规 $h_(i j)$ 通过共形变换 $h_(i j) arrow.r tilde(h)_(i j) = Ω^2(x) h_(i j)$ 映射到共形度规 $tilde(h)_(i j)$。共形因子 $Ω$ 满足条件

#eqn("6", $ Ω Λ = tilde(D)_i Ω Λ = 0 , quad tilde(D)_i tilde(D)_j Ω Λ = 2 h_(i j) Λ , $)

其中 $tilde(D)$ 表示诱导曲面上的协变导数，$Λ$ 表示因共形紧化而添加的点。本质上，$Ω$ 把势 $ξ$ 变换为 $tilde(ξ) = Ω^(-1\/2) ξ$，显式变换为 $Ω = r^2 = ρ^2 + z^2$。带撇与不带撇的 Weyl-Papapetrou 坐标之间的关系为

#eqn("7", $ ρ' = frac(ρ, ρ^2 + z^2) , quad z' = frac(z, ρ^2 + z^2) , $)

其中 $φ$ 保持不变。这有助于把无穷远映射到带撇坐标的原点 $(ρ', z') = (0, 0)$。此外，势 $tilde(ξ)$ 可展开为 $ρ'$ 与 $z'$ 的幂级数：

#eqn("8", $ tilde(ξ) = sum_(i, j = 0)^oo a_(i j) ρ'^i z'^j $)

系数 $a_(i j)$ 由 [107] 中显式给出的递推关系确定。按照该程序，一旦已知主天体的引力多极矩 $P_i$，就可以用主天体参数推出引力势 $ξ$ 的近似关系。于是我们把上述处方应用于一个有质量自旋主天体，其多极结构取为

#eqn("9", $ P_0 = m , quad P_1 = i m a , quad P_i = 0 quad (i >= 2) , $)

其中 $m$ 与 $a$ 分别表示源的质量与角动量。

现在我们旨在为当前 CRTBP 系统建立超牛顿势（至一阶非牛顿项），并写出测试粒子在该势作用下的 Euler-Lagrange 运动方程。为清晰起见，重述我们试图构造的 CRTBP 模型的条件与假设：

#list(
  [两个主天体质量为 $M_1$ 与 $M_2$，内禀角动量为 $a_1$ 与 $a_2$，位置为 $X_1$ 与 $X_2$，绕共同质心（取为原点 $O$）作圆轨道运动。中心间距 $r$ 保持固定且足够远，轨道角速度为 $ω_0$。],
  [描述主天体的超牛顿势假设叠加原理成立：系统总引力势是各源质量势与转动势的线性和（至一阶效应）。],
  [质量为 $M$、远小于主天体的测试粒子在 $z = 0$ 主天体轨道平面内于该超牛顿势作用下运动。测试粒子的运动对主天体没有任何影响。],
  [此后全部分析采用约定 $G = M = ω_0 = r = 1$（关于该单位选择详见第 3 节）。],
)

按照上述条件并遵循前面关于 FHP 形式体系的讨论，我们现在由描述单个源的重构势 $ξ$ 构造描述 CRTBP 模型主天体的超牛顿势 $Ω$。显式保留 $c$ 的因子以展示相应阶数贡献，系统的超牛顿势为

#eqn("10", $ Ω(x, y) = -sum_(i=1)^2 (frac(M_i, r_i) + frac(1, 2 c^4) frac(M_i^3, r_i^3)) + frac(1, c^2) sum_(i=1)^2 frac(M_i a_i^2, r_i^3) cos θ_i + frac(1, 2 c^4) sum_(i=1)^2 frac(M_i a_i^2, r_i^3) (3 cos^2 θ_i - 1) $)

其中主天体分别位于 $X_1 = (x_1, 0)$ 与 $X_2 = (x_2, 0)$，$r_(1,2) = sqrt((x - x_(1,2))^2 + y^2)$。注意式 (10) 前两项描述质量势，后两项分别表示双星系统转动势至一阶修正。遵循 FHP 程序，所构造的势用 $1/c^2$ 的幂表示。牛顿势的质量与转动一阶修正都被保留，更高阶项被舍弃，因为其贡献相比主导阶更小（差适当的 $1/c^2$ 因子）。所谓“超牛顿”正是指最终势形式式 (10) 中出现的这些对牛顿势的一阶修正。

此外，为观察系统从牛顿区域到超牛顿区域的过渡，我们引入参数 $epsilon$，使得

#eqn("11a", $ frac(epsilon, c^2) $)

其中 $epsilon in [0, 1]$，利用 $epsilon \/ c^2 arrow.r 0$ 把式 (10) 约化为牛顿情形。也就是说，$epsilon = 0$ 经典极限本质上是模拟由弱引力源组成的非自旋双星的牛顿问题，例如行星系统与尚未密接的双星。另一方面，$epsilon = 1$ 超牛顿情形模拟偏离牛顿行为的情况，可见于由强引力源组成的致密自旋双星，例如黑洞与致密双星。因此，参数 $epsilon$ 可视为一个旋钮，随着我们从经典极限 $epsilon = 0$ 逐渐走向超牛顿区域 $epsilon = 1$，它慢慢“开启”对牛顿势的修正（从式 (10) 可见质量与转动势中的修正）。

== 3　测试粒子的动力学

为简化对上一节所述三维系统的数值模拟，我们限于两个主天体的平面。我们采用 Szebehely 约定的修改版本来使问题无量纲化。文献中已应用过多种标度变换 [53,54,111]。例如，行星系统中对小行星混沌动力学的研究把主天体标度为太阳质量。然而，对我们的问题，两个主天体的绝对质量无关紧要，也不揭示系统任何新的物理信息。因此，令 $M_1 + M_2 = M$、$a_1 + a_2 = a$，我们定义无量纲质量 $μ_1 = M_2/M$ 与无量纲自旋 $μ_2 = a_2/a$。应用上述标度关系，我们令两个主天体质量之和以及二者间距为 1。这通过采用几何化单位 $G = 1$、$c = 1$ 实现，此时距离与时间具有质量量纲（该单位选择详见下一段）。此外，该标度还保证主天体自旋之和为 1。于是应用上述标度关系得到

#eqn("11", $ M_1 = 1 - μ_1 ; quad M_2 = μ_1 , quad a_1 = 1 - μ_2 ; quad a_2 = μ_2 $)

这里值得指出，文献中使用了不同单位制来简化各自问题的解析与数值研究。单位选择主要取决于涉及的长度尺度、质量与时间尺度。因此光速 $c$ 可以取不同值。例如，在行星系统中令 $G = 1$、质量单位为质量之和、距离单位为次级天体的半长轴（设为 1），并使用 Kepler 第二定律，光速取不同值：Sun-Jupiter 情形 $c = 22946.5$，Sun-Earth 情形 $c = 10065.3$ [71]。然而，在后牛顿（PN）处理中研究致密物体周围测试粒子在 CRTBP 方案下的动力学时 [37]，光速 $c$ 作为衡量 PN 贡献阶数的参数出现。为便于数值模拟，随后令 $c = 1$，而主天体间分离距离 $a$ 成为一阶后牛顿（1-PN）效应的重要参数。因此，这种单位选择及相关标度变换便于研究主天体间分离如何影响系统动力学 [53]。最近 [34] 研究了这种后牛顿三体方案的另一种变体，在其计算中使用 $c = 10000$。可以用 Sun-Earth 系统为例说明这一点（详见 [58]）：这里表明，与 [53] 早期工作采用 $c = 1$ 相比，这种 $c$ 值、单位选择及相应标度变换有利于数值上更好地守恒 Jacobi 运动积分。这是因为高阶 PN 项的贡献随表述形式而变，因此截断会导致 Jacobi 积分不守恒（后文详述）。最近 [31] 使用不同 $c$ 值表示 PN 贡献的扰动，用以寻找计算偏心近点角的最佳方法。

然而，在我们的研究中，Jacobi 运动积分是常数。因此我们选择 $c$ 值只是为了简化系统的代数与数值处理。正如前面指出，超牛顿效应由 $1/c^2$ 因子标度，而系统单位中引入的参数 $epsilon$ 已处理这一点。因此 $c = 10000$ 会把超牛顿项缩小 $10^(-8)$ 倍，这可以通过适当调整 $epsilon$ 范围补偿，因为它是系统的自由参数。所以可以得出结论：系统动力学性质不受 $c$ 值选择影响，我们的模拟也验证了这一点。

两个主天体的间距随后标度为

#eqn("12", $ x_1 = -μ_1 ; quad x_2 = 1 - μ_1 $)

于是 $μ_1, μ_2 in [0, 1/2]$ 是系统仅有的两个控制参数。应用前述标度并令 $c = 1$，势变为

#eqn("13", $ Ω(x, y) &= -(frac(1 - μ_1, r_1) + frac(μ_1, r_2)) + frac(1, 2) (frac((1 - μ_1)^3, r_1^3) + frac(μ_1^3, r_2^3)) \
  &quad + frac((1 - μ_1)(1 - μ_2), r_1^2) cos θ_1 + frac(μ_1 μ_2, r_2^2) cos θ_2 \
  &quad + frac(1, 2) (frac((1 - μ_1)(1 - μ_2)^2, r_1^3) (3 cos^2 θ_1 - 1) + frac(μ_1 μ_2^2, r_2^3) (3 cos^2 θ_2 - 1)) $)

系统的 Lagrangian 可如下构造：

#eqn("14", $ L = frac(V^2 + 2 A + R^2, 2) - Ω(x, y) $)

其中 $V = sqrt(dot(x)^2 + dot(y)^2)$ 表示测试粒子速度大小，$R = sqrt(x^2 + y^2)$ 是测试粒子在非惯性旋转系中相对质心的位置，$A = dot(y) x - dot(x) y$。于是 Euler-Lagrange 运动方程为

#eqn("15", $ dot(dot(x)) &= 2 dot(y) + x - frac(1 - μ_1, r_1^3) (x + μ_1) - frac(μ_1, r_2^3) (x + μ_1 - 1) \
  &quad - frac((1 - μ_1)(1 - μ_2), r_1^4) (y sin θ_1 - 2 cos θ_1 (x + μ_1)) + frac(μ_1 μ_2, r_2^4) (y sin θ_2 - 2 cos θ_2 (x + μ_1 - 1)) \
  &quad - frac(3, 2) frac((1 - μ_1)(1 - μ_2)^2, r_1^5) (y sin 2 θ_1 - (3 cos^2 θ_1 - 1)(x + μ_1) - frac((1 - μ_1)^3, r_1^5) (x + μ_1) \
  &quad + frac(μ_1 μ_2^2, r_2^5) y sin 2 θ_2 - (3 cos^2 θ_2 - 1)(x + μ_1 - 1) - frac(μ_1^3, r_2^5) (x + μ_1 - 1)) $)

#eqn("16", $ dot(dot(y)) &= -2 dot(x) + y (1 - frac(1 - μ_1, r_1^3) - frac(μ_1, r_2^3)) \
  &quad + frac((1 - μ_1)(1 - μ_2), r_1^4) ((x + μ_1) sin θ_1 + 2 y cos θ_1) + frac(μ_1 μ_2, r_2^4) ((x + μ_1 - 1) sin θ_2 + 2 y cos θ_2) \
  &quad + frac(3, 2) frac((1 - μ_1)(1 - μ_2)^2, r_1^5) ((x + μ_1) sin 2 θ_1 + (3 cos^2 θ_1 - 1) y) + frac((1 - μ_1)^3, r_1^5) y \
  &quad + frac(μ_1 μ_2^2, r_2^5) ((x + μ_1 - 1) sin 2 θ_2 + (3 cos^2 θ_2 - 1) y) + frac(μ_1^3, r_2^5) y $)

其中

#eqn("16a", $ r_1 &= sqrt((x + μ_1)^2 + y^2) , \
  &quad r_2 = sqrt((x + μ_1 - 1)^2 + y^2) , \
  &quad θ_1 = tan^(-1)[y/(x + μ_1)] , quad θ_2 = tan^(-1)[y/(x + μ_1 - 1)] . $)

上述系统的 Jacobi 积分为

#eqn("17", $ J(x, y, dot(x), dot(y)) = (x^2 + y^2) - 2 Ω(x, y) - (dot(x)^2 + dot(y)^2) = C_j $)

其中 $C_j$ 是给定系统的运动常数，称为 Jacobian 常数。

这里注意，我们的系统 Lagrangian（式 (14)）中关于测试粒子速度 $V$ 只包含到二次项，因此 Jacobian 常数（式 (17)）是精确导出的。这与后牛顿（PN）框架形成对比：在 PN 框架中 Jacobian 不再守恒，从而限制了动力学研究的范围。其原因与同阶 PN 的 Lagrangian 与 Hamiltonian 方法之间的关系有关，也取决于该 PN Lagrangian 方法的近似截断与精确未截断 Euler-Lagrange 运动方程之间的关系。同阶 PN 的 Lagrangian 与 Hamiltonian 方法的等价性在 [25,26,28,69] 中建立；但近期 [16,56,120,133,134] 讨论了其矛盾。 [72,73] 表明，该 PN Lagrangian 方法的近似截断 Euler-Lagrange 运动方程在有序与混沌动力学行为上与精确未截断版本不同。因此，PN 方法中 Jacobian 常数不能守恒的原因在于：(a) 从该 PN Lagrangian 方法导出 Euler-Lagrange 运动方程时，一些高阶 PN 项被截断；(b) 从该 PN Lagrangian 方法导出 Hamiltonian（对应 Jacobian 常数）时，一些高阶 PN 项仍被截断。如果被截断的高阶 PN 项很大，如致密物体的强引力场情形，Jacobi 常数精度较差；若同样截断项相对较小，如太阳系中的弱引力场，则精度较好。可以预期，对我们的势（式 (10)），同阶超牛顿的 Lagrangian 与 Hamiltonian 方法一般并不等价。这种不等价也应适用于我们超牛顿 Lagrangian 方法的近似截断与精确未截断 Euler-Lagrange 运动方程。然而，运动方程 (15)、(16)、相应 Hamiltonian 与 Jacobian 常数 (17) 都是精确导出的，没有从超牛顿 Lagrangian（式 (14)）截断任何项，因为关于测试粒子速度 $V$ 它没有更高阶项。因此，式 (17) 给出的 Jacobian 常数被称为精确导出的。

=== 3.1　Hill 曲线

系统在一组选定值 $C_j$、$μ_1$、$μ_2$ 与 $epsilon$ 下的 Hill 曲线或零速度曲线，把赤道面划分为物体运动能量允许的区域与能量不允许的区域（关于零速度曲线的讨论，Newton CRTBP 系统见 [112]，具有 Schwarzschild 型主天体的伪牛顿 CRTBP 见 [148]）。所有满足 $(x^2 + y^2) - 2 Ω(x, y) - (dot(x) + dot(y)) > C_j$ 的点对测试粒子能量允许，而所有满足 $(x^2 + y^2) - 2 Ω(x, y) - (dot(x) + dot(y)) < C_j$ 的点能量不允许。测试粒子在能量不允许区域的速度（我们将由式 (19) 计算）为虚数（将在下一小节显式计算）。系统 Hill 曲线方程为

#eqn("18", $ (x^2 + y^2) - 2 Ω(x, y) = C_j . $)

图 2 与图 3 分别显示对 $μ_1 = μ_2 = 0.001$（偏质量系统）与 $μ_1 = μ_2 = 0.5$（Copenhagen 系统）引入超牛顿效应时 Hill 曲线的演化。超牛顿效应通过以 0.1 步长把 $epsilon$ 从 0.0 增加到 1.0 引入。Hill 曲线把赤道面分为三个区域：粒子能量允许但被 Hill 曲线包围的中心区域、无界的能量允许区域，以及两者之间的不允许区域。初始条件在无界区域的测试粒子可绕两个主天体执行稳定轨道，或可逃逸到无穷远；而初始位置在封闭且能量允许区域的测试粒子被“捕获”，不能逃逸到无穷远，因为它们不能越过 Hill 曲线。图 2 与图 3 中白色表示能量允许区域，点状区域对测试粒子能量不允许。两个黑点分别表示主天体 $M_1$ 与 $M_2$ 的位置。

#figimg("2", [$μ_1 = μ_2 = 0.001$、$C_j = 4.0$ 时 Hill 曲线随参数 $epsilon$ 的演化。图中白色区域表示 $X$-$Y$ 平面中能量允许的点，点状区域表示能量不允许的点，对应 Jacobian 常数 $C_j = 4.0$ 的测试粒子。每个图中左侧较大的黑点表示质量 $M_1$ 的位置，右侧较小的黑点表示质量 $M_2$ 的位置。], "figures/ch5_fig2.png", width: 86%)
#figimg("3", [$μ_1 = μ_2 = 0.5$、$C_j = 4.0$ 时 Hill 曲线随参数 $epsilon$ 的演化。白色区域表示 $X$-$Y$ 平面中能量允许的点，点状区域表示能量不允许的点，对应 $C_j = 4.0$ 的测试粒子。每个图中左侧黑点表示质量 $M_1$ 的位置，右侧黑点表示质量 $M_2$ 的位置。], "figures/ch5_fig3.png", width: 86%)

对于偏质量系统，质量 $M_1$ 产生的势支配 Hill 曲线。引入超牛顿效应会扭曲牛顿系统的曲线，使得对所有 $epsilon >= 0.0865$，不存在被捕获的圆轨道。对于 Copenhagen 系统，所选 $C_j$ 对应第一 Lagrange 点 $L_1$ 处的能量。随着 $epsilon$ 增大，自旋贡献变得明显，封闭允许区域变小。对于小 $epsilon$ 值，两个主天体周围都存在圆捕获轨道。对于 $epsilon > 0.1248$，主天体 $M_2$ 周围不再存在圆轨道；对于 $epsilon > 0.134$，主天体 $M_1$ 周围不再存在圆轨道。因此，对两个系统，为保证对所有 $epsilon$、$μ_1$ 与 $μ_2$ 值初始条件的一致性，我们把初始条件选在无界能量允许区域。

=== 3.2　轨道

使用 Dormand-Prince 算法实现的六步五阶 Runge-Kutta 方法，运动方程 (15, 16) 以时间步长 $τ = 10$ 积分 $n = 3000$ 次迭代。为初步研究系统，考虑以下初始条件（类似于 [33] 对 Schwarzschild 型主天体系统的轨道研究）：$x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$，$y_0 = 0.0$，$dot(x)_0 = 0.0$，$C_j = 4$。$dot(y)_0(x_0, y_0, dot(x)_0)$ 的值由下式计算：

#eqn("19", $ dot(x)_0 = frac(y_0, r_0) sqrt((x^2 + y^2) - 2 Ω(x, y) - C_j) , quad dot(y)_0 = -frac(x_0, r_0) sqrt((x^2 + y^2) - 2 Ω(x, y) - C_j) $)

其中 $r_0 = sqrt(x_0^2 + y_0^2)$。对偏质量系统与 Copenhagen 系统，在 $epsilon in [0, 1]$ 范围以及上述段落所给初始条件集下研究测试粒子的轨道。由于系统保守，在积分运动方程时 Jacobi 常数 $C_j$ 必须保持常数。

所用积分器本质上是非辛的，通常不守恒 Jacobian。此类积分器用于保守系统的研究已很充分，并发展了多种修正方法（如速度修正法 [31,76,121,122]）以提高精度。在图 4 中，我们展示了未修正与速度修正积分器 Jacobi 常数 $C_j$ 相对误差随时间的比较。观察到速度修正方法对 $C_j$ 守恒的精度对稳定轨道在 $10^(-16)$–$10^(-14)$ 范围，对长时间（$> 5 times 10^3$ 年）的混沌与黏滞轨道达到 $10^(-8)$，如 [121,122] 指出。我们还观察到未修正积分器在开始时精度相当类似。然而，误差增长在后期更快，稳定轨道达到 $10^(-10)$，混沌与黏滞轨道达到 $10^(-8)$。因此我们得出结论：未修正五阶 Runge-Kutta 方法对研究相关时间段也具有合理精度。

通过观察其演化，轨道可分为规则、黏滞或逃逸。若轨道在长时间内表现规则行为之后才显现混沌性质，则称为黏滞 [35]；若粒子未执行任何规则轨道而直接逃出系统，则称为逃逸 [20,21]。我们根据粒子轨道稳定的迭代次数分类初始条件的稳定性。若测试粒子执行稳定轨道 3000 次迭代，则归类为规则；若轨道在逃出系统前至少稳定 100 次迭代，则归类为黏滞；若测试粒子在 1000 次迭代内达到两个主天体间距的 50 倍，则称逃逸。

对偏质量系统，在所考虑初始条件中，$x_0 = [3.5, 3.75, 4.0, 4.25, 4.5]$ 的轨道对所有 $epsilon$ 值都稳定。多数初始条件在非零 $epsilon$ 时要么黏滞要么逃逸。但有趣的初始条件是那些在 $epsilon$ 中间值时最混沌的。初始条件 $x_0 = [5.0, 5.25, 5.5, 6.0]$ 表现出这种行为。对 Copenhagen 系统，$x_0 = [3.5, 3.75, 4.0, 4.5, 4.75]$ 的轨道对所有 $epsilon$ 值稳定。初始条件 $x_0 = 4.25$ 在 $epsilon > 0.4$ 时失稳，意味着混沌初始条件区域插入相空间中的稳定初始条件之间。$x_0 = [5.0, 5.25]$ 的轨道除 $epsilon = [0.0, 0.1]$ 外对所有 $epsilon$ 值要么黏滞要么逃逸。$x_0 = 5.5$ 的稳定轨道仅在 $epsilon = 0.0$ 存在，而 $x_0 = 6.0$ 对任何 $epsilon$ 均无稳定轨道。这意味着 Copenhagen 系统中允许稳定轨道的初始条件区域随 $epsilon$ 增大而缩小。

与预期相反，$epsilon = 1.0$ 并未在两个系统中产生最多的黏滞与逃逸初始条件。相反，中间 $epsilon$ 值具有最多不稳定初始条件。对偏质量系统，$epsilon = [0.2, 0.4, 0.6, 0.7, 0.8]$ 的稳定初始条件最少，即所考察 11 个中仅 6 个。Copenhagen 系统在 $epsilon = 0.9$ 时稳定初始条件最少，即 11 个中 5 个。相反，$epsilon = 1.0$ 对偏质量系统与 Copenhagen 系统分别有 9 个与 6 个稳定初始条件（共 11 个）。

#figimg("4", [使用 Dormand-Prince 算法的未修正 Runge-Kutta (4,5) 积分器（黑）与速度修正四阶 Runge-Kutta 积分器（灰）Jacobi 常数 $C_j$ 相对误差对数随时间对数的图。左图（$μ = 0.001$，$epsilon = 0.6$，$x_0 = 3.0$，$y_0 = 0.0$）显示黏滞初始条件下 $C_j$ 随时间的演化；中图（$μ = 0.5$，$epsilon = 0.1$，$x_0 = 5.0$，$y_0 = 0.0$）显示稳定初始条件下 $C_j$ 随时间的演化；右图（$μ = 0.5$，$epsilon = 0.7$，$x_0 = 5.5$，$y_0 = 0.0$）显示混沌初始条件下 $C_j$ 随时间的演化。], "figures/ch5_fig4.png", width: 84%)

=== 3.3　不动点及其稳定性

对具有平衡点（不动点）的系统，必要充分条件为

#eqn("20", $ dot(x) = dot(y) = dot(dot(x)) = dot(dot(y)) = 0 $)

因此，共面不动点的坐标通过求解以下偏微分方程组确定（$Ω(x, y)$ 的详细表达式参见式 (10)）[110]：

#eqn("21", $ frac(partial Ω(x, y), partial x) = frac(partial Ω(x, y), partial y) = 0 $)

对一组 $μ_1$、$μ_2$ 与 $epsilon$ 值，式 (21) 曲线的交点给出系统的一组不动点。图 5 与图 6 分别显示偏质量系统与 Copenhagen 系统在 $epsilon = [0.0, 0.3, 0.5, 0.7, 1.0]$ 时不动点的位置。显然两个系统的不动点数都高度依赖 $epsilon$ 值。关于不动点随 $epsilon$ 的显著特征总结如下：

#list(
  [对 $epsilon = 0$，偏质量系统与 Copenhagen 系统都约化为其牛顿对应物。如预期，它们各有五个不动点。],
  [对 $epsilon = 0.3$，偏质量系统有五个不动点，而 Copenhagen 系统有九个。],
  [对 $epsilon = 0.5$，偏质量系统有九个不动点，而 Copenhagen 系统有十三个。偏质量系统中质量较小的主天体有三个共线不动点。],
  [对 $epsilon = 0.7$ 与 $epsilon = 1.0$，偏质量系统都有五个不动点。两个系统中只有共线不动点位于质量较小主天体之外。然而 Copenhagen 系统在 $epsilon = 0.7$ 与 $epsilon = 1.0$ 时都有九个平衡点。],
  [最后，对 $epsilon >= 0.3$，偏质量系统中质量较大的主天体以及 Copenhagen 系统中两个主天体都非常靠近两个非共线平衡点（图 5 与图 6 未显示，因为它们离主天体非常近）。],
)

因此显然，偏质量系统与 Copenhagen 系统的平衡点数都在中间 $epsilon$ 值处达到最大。

现在转向这些不动点的稳定性问题。它们的线性稳定性可通过把系统运动方程在不动点 $(x_0, y_0)$ 附近 Taylor 展开到一阶来确定。在扰动方程中，时间无关的变分系数矩阵确定为

#eqn("22", $ A = mat(delim: "[", 0, 0, 1, 0; 0, 0, 0, 1; (partial^2 Ω_0)/(partial x^2), (partial^2 Ω_0)/(partial x partial y), 0, 2; (partial^2 Ω_0)/(partial y partial x), (partial^2 Ω_0)/(partial y^2), -2, 0) $)

其中下标 0 附在 $Ω$ 的二阶偏导数上，表示在平衡点 $(x_0, y_0)$ 位置求值。不动点稳定的必要充分条件是矩阵 $A$ 的所有本征值均为纯虚数。把该方法应用于数值求解式 (21) 得到的不动点，可得以下结论：

#list(
  [对 $epsilon = 0$，偏质量系统与 Copenhagen 系统的共线不动点都不稳定，而三角不动点稳定。],
  [对 $epsilon = 0.3$，偏质量系统没有稳定不动点，而 Copenhagen 系统有两个稳定不动点。],
  [对 $epsilon = 0.5$，偏质量系统有一个稳定不动点，而 Copenhagen 系统有两个。],
  [对 $epsilon = 0.7$，偏质量系统无稳定不动点，而 Copenhagen 系统有一个。],
  [对 $epsilon = 1.0$，两个系统都没有稳定不动点。],
)

因此，所考虑系统不动点的演化与稳定性随参数 $epsilon$ 表现出非平凡演化。然而，关于收敛域与平动点的知识至关重要，因为吸引域反映了动力系统一些最内在的性质。近年来，这已成为许多不同动力系统的密集研究课题，如 Hill 问题 [32]、四体问题 [5,66,146] 与伪牛顿平面圆型限制性三体问题 [145,147,149]。我们计划作为未来工作的一部分，详细研究我们的超牛顿势的这些方面。

#figimg("5", [偏质量系统（$μ_1 = μ_2 = 0.001$）部分平衡点的位置（灰色方块），位于 $partial Ω \/ partial x = 0$（虚线）与 $partial Ω \/ partial y = 0$（实线）的交点上，对应 $epsilon = [0.0, 0.3, 0.7, 1.0]$。对 $epsilon = 0$，质量较大主天体两侧各有一个非共线平衡点，由于离它太近而未能在图中显示。质量较小的主天体还有三个共线平衡点，其中一个位于两个主天体之间；由于靠近主天体，这些也未能在图中标出。], "figures/ch5_fig5.png", width: 82%)
#figimg("6", [Copenhagen 系统（$μ_1 = μ_2 = 0.05$）部分平衡点的位置（灰色方块），位于 $partial Ω \/ partial x = 0$（虚线）与 $partial Ω \/ partial y = 0$（实线）的交点上，对应 $epsilon = [0.0, 0.3, 0.7, 1.0]$。对 $epsilon = 0$，两个主天体两侧各有两个非共线平衡点，由于离它们太近而未能在图中显示。], "figures/ch5_fig6.png", width: 82%)

== 4　Poincaré 截面映射

Poincaré 映射或首次回归映射是考察动力系统运动的有力而常规的工具 [33,90,114]。为构造该映射，我们以时间步长 $τ = 10$ 把系统演化 3000 次迭代，并绘制轨道在 $y = 0.0$、$dot(y) < 0$ 的截面。对 11 个初始条件 $x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$、$y_0 = 0.0$ 以及 $epsilon = 0.0, 0.4, 0.8, 1.0$ 执行此操作。图 7 与图 8 分别显示偏质量系统与 Copenhagen 系统 Poincaré 映射的演化。系统的 Poincaré 映射主要显示两类结构：代表有界准周期运动的同心 Kolmogorov-Arnold-Moser（KAM）环面，以及围绕这些环面的混沌点海。每个同心环面岛的中心有一个点，对应稳定、周期且共振的轨道 [15,45,53]。散点海相对于环面岛的范围提供了系统混沌程度的可视化表示。对偏质量系统，初始条件 $x_0 = [3.5, 3.75, 4.0, 4.25, 4.5]$ 的 Poincaré 映射对所有 $epsilon$ 值都显示 KAM 环面，意味着准周期轨道。对 $x_0 = [4.75, 5.0, 5.25, 5.5, 6.0]$，其 KAM 环面破坏意味着混沌或黏滞轨道，如第 3.2 节所观察。对 Copenhagen 系统，$x_0 = [3.5, 3.75, 4.0, 4.5, 4.75]$ 的 Poincaré 映射对所有 $epsilon$ 值显示 KAM 环面。$x_0 = 3.0$ 的环面仅在 $epsilon = 0.9$ 时破裂；$x_0 = 5.5$ 与 $x_0 = [5.0, 5.25]$ 的环面分别在 $epsilon > 0.0$ 与 $epsilon > 0.1$ 时破裂。$x_0 = 6.0$ 对任何 $epsilon$ 均无 KAM 环面出现，意味着该初始条件对所有 $epsilon$ 值都混沌。因此两个系统的 Poincaré 映射都印证了第 3.2 节中的观察。

#figimg("7", [$epsilon = 0.0, 0.4, 0.8, 1.0$ 时初始条件 $x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$、$y_0 = 0.0$ 的轨道 Poincaré 映射。系统以时间步长 $τ = 10$ 演化 3000 次迭代，并对偏质量系统（$μ_1 = μ_2 = 0.001$）的全部 11 个初始条件绘制 $y = 0.0$、$dot(y) > 0.0$ 的截面 Poincaré 映射。], "figures/ch5_fig7.png", width: 54%)
#figimg("8", [$epsilon = 0.0, 0.4, 0.8, 1.0$ 时初始条件 $x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$、$y_0 = [0.0]$ 的轨道 Poincaré 映射。系统以时间步长 $τ = 10$ 演化 3000 次迭代，并对 Copenhagen 系统（$μ_1 = μ_2 = 0.5$）的全部 11 个初始条件绘制 $y = 0$、$dot(y) < 0$ 的截面 Poincaré 映射。], "figures/ch5_fig8.png", width: 54%)

== 5　Lyapunov 特征指数

动力系统中一种非常流行的混沌指标是 Lyapunov 特征指数（LCE）的计算，它已广泛用于天体力学中的混沌研究，特别是在三体问题背景下 [33,34,47,126,128]。它衡量相空间中两条相邻轨迹的指数发散。两条轨迹的分离速率依赖初始分离矢量。对一对轨迹，系统的指数数目等于其相空间维数。然而在 $t arrow.r oo$ 极限下，最大指数占主导。最大 Lyapunov 指数（MLE）定义为

#eqn("23", $ Λ_"max" = lim_(t arrow.r oo) frac(1, t) log frac(||Υ(t)||, ||Υ(0)||) $)

其中 $Υ(t)$ 是所考虑势的变分方程的解 [116]。这种 MLE 计算方法称为变分法，是最精确的。然而，对变分方程计算繁琐的系统（如所考虑系统），[11] 引入了另一种方法。于是式 (23) 被替换为

#eqn("24", $ Λ_"max" = lim_(t arrow.r oo) frac(1, t) log frac(||δ x(t)||, ||δ x(0)||) $)

其中两条轨迹间的偏差矢量为 $δ x(t)$，且 $δ x(0) arrow.r 0$。两条轨迹的平均偏差率为

#eqn("25", $ Λ_"max" = frac(1, n τ) sum_(k=1)^n log frac(||δ x(k τ)||, ||δ x(0)||) $)

该方法称为两粒子法，也是我们用来计算各系统 MLE 的方法。只要两条轨迹在相空间中彼此紧邻且用于计算的机器具有足够精度，结果就是准确的。按照 [116] 的结论，我们也取两条轨迹初始分离为 $δ x(0) = 10^(-8)$，并以双精度对 $n = 10^5$ 次迭代积分系统，每次时间步长 $τ = 0.1$。除非偏差矢量被周期性重新归一化，否则数值积分会迅速发散。两条轨迹分别演化，并在每个时间步后用 Gram-Schmidt 重新归一化偏差矢量。为定量表征系统混沌，MLE 在整个相空间上平均。但作为系统初步研究，我们使用初始条件：$x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$、$y_0 = 0.0$、$dot(x)_0 = 0.0$，$C_j = 4.0$，对偏质量系统与 Copenhagen 系统。若轨迹稳定，MLE 值保持很小，通常小于 $5 times 10^(-4)$（低 MLE 值）。但对混沌轨迹，偏差呈指数增长，MLE 值随时间迅速增大。经过 $10^5$ 次迭代，其值通常大于 $5 times 10^(-4)$（高 MLE 值）。对初始条件 $x_0 = [3.0, 3.5, 3.75, 4.0, 4.25, 4.5, 4.75, 5.0, 5.25, 5.5, 6.0]$ 计算 MLE 并对每个 $epsilon$ 值平均，称为该特定 $epsilon$ 值的 Lyapunov 特征指数（LCE）[84]。即使对研究中选取的少数初始条件，LCE 也提供系统混沌程度的定性度量（例如见 [84]）。图 9 是偏质量系统与 Copenhagen 系统的 LCE 随 $epsilon$ 变化的图。

#figimg("9", [Lyapunov 特征指数（LCE）随 $epsilon$ 变化的图。], "figures/ch5_fig9.png", width: 54%)

无论偏质量系统还是 Copenhagen 系统，在 $epsilon$ 较小时系统总混沌程度都较低。对偏质量系统，$epsilon = 0.0$ 时所有初始条件的 LCE 都 $< 5 times 10^(-4)$，表明轨道稳定。Copenhagen 系统同样如此，除了 $x_0 = 6.0$ 给出 $4.22 times 10^(-3)$ 的 LCE。对偏质量系统，$x_0 = [3.5, 3.75, 4.0, 4.5]$ 的所有初始条件 LCE 都 $< 5 times 10^(-4)$，意味着稳定轨道。某些初始条件，如偏质量系统的 $x_0 = [4.25, 4.75, 5.0, 5.25, 6.0]$ 与 Copenhagen 系统的 $x_0 = 5.5$，在中间 $epsilon$ 值显示高 LCE 值，而在较高 $epsilon$ 值显示低 LCE 值。其中最有趣的是初始条件 $x_0 = 6.0$，它仅在 $epsilon = 0.0$ 与 $1.0$ 显示低 LCE 值。这再次确认了从 Poincaré 映射得出的结论：系统混沌在中间 $epsilon$ 值最大。对 Copenhagen 系统，$x_0 = [3.5, 3.75, 4.0, 4.5, 4.75]$ 的 LCE 对所有 $epsilon$ 值都低。初始条件 $x_0 = 6.0$ 对（多个）$epsilon$ 值显示高 LCE 值。初始条件 $x_0 = 5.5$ 除 $epsilon = 0.0$ 外对所有 $epsilon$ 值显示高 LCE 值。

图 9 显示，偏质量系统与 Copenhagen 系统的混沌都较低，表现为平均 LCE 值低。偏质量系统的值迅速上升，而 Copenhagen 系统上升慢得多。两个系统的平均 LCE 都在中间 $epsilon$ 值达到最大，偏质量系统在 $epsilon = 0.825$，Copenhagen 系统在 $epsilon = 0.525$。这再次印证了从轨道演化与系统 Poincaré 映射得到的观察。

== 6　Schwarzschild 与 Kerr 主天体的比较

为考察主天体自旋对系统的影响，我们与具有两个 Schwarzschild 型主天体的系统进行比较。利用 [33,145] 中描述的势，我们为 $epsilon = [0.1, 0.5, 1.0]$ 构造一组 Poincaré 截面映射。每条轨道以时间步长 $τ = 10$ 演化 3000 次迭代，并绘制轨道在 $y = 0.0$、$dot(y) < 0.0$ 的截面。图 10 与图 11 分别显示偏质量系统与 Copenhagen 系统的 Poincaré 映射。对两个系统，左图对应 Schwarzschild 型主天体系统，右图对应 Kerr 型主天体系统。

#figimg("10", [偏质量系统（主天体质量比等于 0.001）在不同 $epsilon$ 值下 $y = 0$、$dot(y) < 0.0$ 的截面 Poincaré 映射。左图为 Schwarzschild 型主天体系统，右图为 Kerr 型主天体系统。], "figures/ch5_fig10.png", width: 52%)
#figimg("11", [Copenhagen 系统（主天体质量比等于 0.5）在不同 $epsilon$ 值下 $y = 0.0$、$dot(y) < 0.0$ 的截面 Poincaré 映射。左图为 Schwarzschild 型主天体系统，右图为 Kerr 型主天体系统。], "figures/ch5_fig11.png", width: 52%)

虽然 $epsilon = 0.0$ 时两个系统都约化为牛顿 CRTBP，但显然即使对牛顿系统的小扰动（如 $epsilon = 0.1$），自旋的引入也会使若干初始条件失稳。对偏质量情形，Schwarzschild 系统显示所有所选初始条件都稳定且准周期，Poincaré 映射对所有 $epsilon$ 值都显示 KAM 环面。Kerr 系统即使在 $epsilon = 0.1$ 时其 Poincaré 映射也与 Schwarzschild 对应物截然不同，显示围绕稳定初始条件岛的大片混沌点海。稳定岛随 $epsilon$ 增大而变小，如第 4 节所讨论。对 Copenhagen 情形，Schwarzschild 与 Kerr 系统在三个 $epsilon$ 值下的 Poincaré 映射都具有被混沌海包围的稳定岛。两个系统的 Poincaré 映射看起来相似，意味着稳定初始条件数目相近。随着 $epsilon$ 增大，Kerr 系统稳定初始条件数目迅速减少，这从 $epsilon = 0.5$ 与 $epsilon = 1.0$ 时系统 Poincaré 映射上更小的稳定岛可见。然而，对相同的 $epsilon$ 值，Schwarzschild 系统的稳定初始条件数目保持大致相同。

因此，对两个质量比，我们都观察到在 Schwarzschild 型主天体的 CRTBP 中引入自旋会使若干初始条件失稳，系统混沌量随 $epsilon$ 增大而增长。

== 7　结论

本文给出具有 Kerr 型主天体的平面圆型限制性三体问题的超牛顿势。这通过使用 Fodor-Hoenselaers-Perjés 程序展开 Kerr 度规并保留至一阶非牛顿项实现。系统保守，Hamiltonian 与时间无关。引入参数 $epsilon in [0.0, 1.0]$ 以便观察系统从牛顿区域过渡到超牛顿区域。对 $μ_1 = μ_2 = 0.001$（偏质量系统）与 $μ_1 = μ_2 = 0.5$（Copenhagen 系统），在 Jacobi 常数 $C_j = 4.0$ 下考察测试粒子在该势中的动力学。作为系统初步研究，绘制了若干选定初始条件的轨道，并对系统不动点及其稳定性作了简要分析。已知纯牛顿 CRTBP 系统有五个 Lagrange 点，如我们 $epsilon = 0$ 所见。然而，当系统从牛顿区域过渡到超牛顿区域时，Lagrange 点数并不恒定。观察到不动点数强烈依赖参数 $epsilon$，其稳定性也是如此。接着利用不同 $epsilon$ 值下的 Poincaré 截面映射考察轨道稳定性。所有非零 $epsilon$ 值的 Poincaré 映射都显示由同心 Kolmogorov-Arnold-Moser（KAM）环面构成的稳定岛，嵌入混沌海中。

因此注意，引入参数 $epsilon$ 有助于我们得出结论：即使对牛顿 CRTBP 的小扰动，也会使两个情形的系统失稳。若在保持 Jacobian 常数不变的情况下追踪系统演化，可观察到牛顿系统中的稳定轨道在超牛顿极限下变为混沌，有时甚至保持规则。在极限 $epsilon = 0$ 与 $epsilon = 1$，相空间似乎大部分被周期轨道填充，很少穿插混沌轨道。然而，只要 $epsilon$ 稍微偏离零，牛顿系统中稳定的轨迹就变得不稳定。可见多数情形（对给定初始条件集）在经典区域相空间有界的，对应非牛顿区域的无界轨迹。这意味着两个系统在中间 $epsilon$ 值都变得大体不稳定。轨道不稳定性可能与两个系统观察到的稳定不动点缺乏有关。对每个 $epsilon$ 值计算的 Lyapunov 特征指数也确认了这一点，与先前若干作者对不同系统得出的结论一致 [33,53,84]。总之，我们可以说，即使对牛顿圆型限制性三体问题的最小修正，也可能剧烈改变系统的稳定性与动力学。

此外，我们想指出，使用更快速的混沌指标（如快 Lyapunov 指标 FLI [42,43,128]、小对齐指标 SALI [105] 与广义对齐指标 GALI [106]）对相空间进行深入研究，将有助于更详细地分析所提势的 Lagrange 点演化。与此结合，对 Lagrange 点作为参数 $epsilon$ 函数的详细线性稳定性分析以及收敛域分析，预计会揭示更多关于系统吸引子的信息。进一步，我们还希望研究本文构造的势与带自旋主天体双星的伪牛顿势表述（例如由两个 Artemova 势叠加建模的系统 [4]）之间的等价程度。这将使我们能在所选标度与单位中再现最内稳定圆轨道（ISCO）、最大稳定轨道与视界半径等特征。这反过来有助于计算物理相关距离，例如不同 $epsilon$ 值与主天体质量下用真实物理单位表示的固定点坐标，从而允许我们用当前模型预测真实天体物理情形（近期例子参见 [136]）。因此我们希望在今后工作中更深入地探索这些问题。

我们还注意到，当前形式体系严格适用于运动限制在包含主天体平面内的粒子。然而，更一般的吸积粒子模型还应包括此类离轴运动动力学的研究。因此我们希望未来研究将此类效应纳入广义超牛顿框架中离轴晕粒子。

#heading(level: 2)[致谢]

感谢合作者 Shounak De 先生在排版、校对与讨论方面的帮助；他也是本工作不可或缺的一部分。

== 参考文献

#reflist[
#refitem(1, [B.P. Abbott et al., Phys. Rev. Lett. 116, 061102 (2016)])
#refitem(2, [B.P. Abbott et al., Phys. Rev. X 6, 041015 (2016)])
#refitem(3, [P. Amaro-Seoane et al., Class. Quant. Grav. 29, 124016 (2012)])
#refitem(4, [V. Artemova, G. Bjoernsson, I.D. Novikov, ApJ 461, 565 (1996)])
#refitem(5, [A.N. Baltagiannis, K.E. Papadakis, Int. J. Bifurc. Chaos 21, 2179 (2011)])
#refitem(6, [R. Barrio, F. Blesa, S. Serrano, New J. Phys. 11, 053004 (2009)])
#refitem(7, [V. Beckmann, C.R. Shrader, Active Galactic Nuclei (Wiley-VCH Verlag GmbH, 2012)])
#refitem(8, [M.C. Begelman, R.D. Blandford, M.J. Rees, Nature 287, 307 (1980)])
#refitem(9, [L. Benet, D. Trautman, T. Seligman, Celest. Mech. Dyn. Astron. 66, 203 (1996)])
#refitem(10, [L. Benet, T. Seligman, D. Trautman, Celest. Mech. Dyn. Astron. 71, 167 (1998)])
#refitem(11, [G. Benettin, L. Galgani, J.M. Strelcyn, Phys. Rev. A 14, 2338 (1976)])
#refitem(12, [S. Bleher, C. Grebogi, E. Ott, Physica D 46, 87 (1990)])
#refitem(13, [S. Bleher, E. Ott, C. Grebogi, Phys. Rev. Lett. 63, 919 (1989)])
#refitem(14, [S. Bleher, C. Grebogi, E. Ott, R. Brown, Phys. Rev. A 38, 930 (1998)])
#refitem(15, [H. Broer, F. Takens, Dynamical Systems and Chaos (Springer, New York, 2010)])
#refitem(16, [R.C. Chen, X. Wu, Commun. Theor. Phys. 65, 321 (2016)])
#refitem(17, [R. Churchill, G. Pecelli, D.L. Rod, J. Differ. Equ. 17, 329 (1975)])
#refitem(18, [M. Connors, P. Wiegert, C. Veillet, Nature 475, 481 (2011)])
#refitem(19, [G. Contopoulos, in In Memoriam D. Eginitis. D. Kotsakis (Athens: Ed. Athens.) (1976)])
#refitem(20, [G. Contopoulos, A&A 231, 41 (1990)])
#refitem(21, [G. Contopoulos, D. Kaufmann, A&A 253, 379 (1992)])
#refitem(22, [G. Contopoulos, M. Harsoula, G. Lukes-Gerakopoulos, Celest. Mech. Dyn. Astron. 113, 255 (2012)])
#refitem(23, [N.J. Cornish, J. Levin, Phys. Rev. Lett. 89, 179001 (2002)])
#refitem(24, [N.J. Cornish, J. Levin, Phys. Rev. D 68, 024004 (2003)])
#refitem(25, [T. Damour, P. Jaranowski, G. Schäfer, Phys. Rev. D 63, 044021 (2001)])
#refitem(26, [T. Damour, P. Jaranowski, G. Schäfer, Phys. Rev. D 66, 029901 (2002)])
#refitem(27, [S. De, S. Roychowdhury, R. Banerjee, Mon. Not. R. Astron. Soc. 501, 713 (2021)])
#refitem(28, [V.C. de Andrade, L. Blanchet, G. Faye, Class. Quant. Grav. 18, 753 (2001)])
#refitem(29, [S.C. de Assis, M.O. Terra, Celest. Mech. Dyn. Astron. 120, 105 (2014)])
#refitem(30, [G.M. de Castro, P.S. Letelier, Class. Quant. Grav. 28, 225020 (2011)])
#refitem(31, [C. Deng, X. Wu, E. Liang, MNRAS 496, 2946 (2020)])
#refitem(32, [C.N. Douskos, Ap&SS 326, 263 (2010)])
#refitem(33, [F.L. Dubeibe, F.D. Lora-Clavijo, G.A. González, Phys. Lett. A 381, 563 (2016)])
#refitem(34, [F.L. Dubeibe, F.D. Lora-Clavijo, G.A. González, Ap&SS 362, 97 (2017)])
#refitem(35, [R. Dvorak, Stickiness in Dynamical Systems, in The Dynamics of Small Bodies in the Solar System. NATO ASI Series (Series C: Mathematical and Physical Sciences), vol. 522, ed. by B.A. Steves, A.E. Roy (Springer, Dordrecht, 1999)])
#refitem(36, [B. Eckhardt, Physica D 33, 89 (1988)])
#refitem(37, [A. Einstein, L. Infeld, B. Hoffmann, Ann. Math. 39, 65 (1938)])
#refitem(38, [A. Ernst, T. Peters, MNRAS 443, 2579 (2014)])
#refitem(39, [F.J. Ernst, Phys. Rev. 167, 1175 (1968)])
#refitem(40, [F.J. Ernst, Phys. Rev. 168, 1415 (1968)])
#refitem(41, [G. Fodor, C. Hoenselaers, Z. Perjés, J. Math. Phys. 30, 2252 (1989)])
#refitem(42, [C. Froeschlé, E. Lega, R. Gonczi, Celest. Mech. Dyn. Astr. 67, 41 (1997)])
#refitem(43, [C. Froeschlé, E. Lega, Celest. Mech. Dyn. Astr. 78, 167 (2000)])
#refitem(44, [R.J. Geroch, Math. Phys. 11, 1955 (1970)])
#refitem(45, [M. Gidea, F. Deppe, G. Anderson, AIP Conf. Proc. 886, 139 (2007)])
#refitem(46, [A. Gopakumar, C. Königsdörffer, Phys. Rev. D 72, 121501 (2005)])
#refitem(47, [E. Gueron, P.S. Letelier, A&A 368, 716 (2001)])
#refitem(48, [B. Gwak, Entropy 21, 1017 (2019)])
#refitem(49, [R.O. Hansen, J. Math. Phys. 15, 46 (1974)])
#refitem(50, [M.D. Hartl, A. Buonanno, Phys. Rev. D 71, 024027 (2005)])
#refitem(51, [M. Henon, Generating Families in the Restricted Three-Body Problem (Springer, Berlin, 1997)])
#refitem(52, [G.W. Hill, Acta Math. 8, 1 (1886)])
#refitem(53, [G. Huang, X. Wu, Phys. Rev. D 89, 124 (2014)])
#refitem(54, [G. Huang, X. Wu, Gen. Relativ. Gravit. 46, 1798 (2014)])
#refitem(55, [G. Huang, X. Ni, X. Wu, Eur. Phys. J. C 74, 3012 (2014)])
#refitem(56, [L. Huang, X. Wu, D. Ma, Eur. Phys. J. C 76, 488 (2016)])
#refitem(57, [H.E. Kandrup, C. Siopis, G. Contopoulos, R. Dvorak, Chaos 9, 381 (1999)])
#refitem(58, [J. Klačka, M. Kocifaj, MNRAS 390, 1491 (2008)])
#refitem(59, [S. Komossa, V. Burwitz, G. Hasinger, P. Predehl, J.S. Kaastra, Y. Ikebe, ApJ 582, L15 (2003)])
#refitem(60, [O. Kopáček, V. Karas, ApJ 787, 12 (2014)])
#refitem(61, [O. Kopáček, V. Karas, J. Phys. Conf. Ser. 012070 (2015)])
#refitem(62, [O. Kopáček et al., in Mathematics and Astronomy: A Joint Long Journey: Proceedings of the International Conference, vol. 1283, p. 278 (2010)])
#refitem(63, [J. Kovář, Z. Stuchlík, V. Karas, Class. Quant. Grav. 25, 095011 (2008)])
#refitem(64, [J. Kovář, O. Kopáček, V. Karas, Z. Stuchlík, Class. Quant. Grav. 27, 135006 (2010)])
#refitem(65, [E. Krefetz, AJ 72, 471 (1967)])
#refitem(66, [R. Kumari, B.S. Kushvah, Ap&SS 349, 693 (2014)])
#refitem(67, [Y.C. Lai, T. Tél, Transient Chaos (Springer, New York, 2011)])
#refitem(68, [P.S. Letelier, W.M. Vieira, Phys. Rev. D 56, 8095 (1997)])
#refitem(69, [M. Levi, J. Steinhoff, JCAP 12, 003 (2014)])
#refitem(70, [J. Levin, Phys. Rev. Lett. 84, 3515 (2000)])
#refitem(71, [C. Lhotka, A. Celletti, Icarus 250, 249 (2015)])
#refitem(72, [D. Li, X. Wu, E. Liang, Annalen der Physik 531, 1900136 (2019)])
#refitem(73, [D. Li, Y. Wang, C. Deng, X. Wu, Eur. Phys. J. Plus 135, 390 (2020)])
#refitem(74, [J. Luo, X. Wu, G. Huang, F. Liu, ApJ 834, 64 (2017)])
#refitem(75, [T.I. Maindl, Astronomical Society of the Pacific Conference Proceedings, vol. 107, p. 147 (1996)])
#refitem(76, [D.Z. Ma, X. Wu, J.F. Zhu, New Astron. 13, 216 (2008)])
#refitem(77, [L. Mei, M. Ju, X. Wu, S. Liu, MNRAS 435, 2246 (2013)])
#refitem(78, [E. Meletlidou, S. Ichtiaroglou, F.J. Winterberg, Celestial Mech. Dynam Astron. 80, 145 (2001)])
#refitem(79, [A.E. Motter, Y.C. Lai, Phys. Rev. E 65, 1 (2002)])
#refitem(80, [B. Mukhopadhyay, ApJ 581, 427 (2002)])
#refitem(81, [F. Müller-Sánchez, J.M. Comerford, R. Nevin, R.S. Barrows, M.C. Cooper, J.E. Greene, ApJ 813, 103 (2015)])
#refitem(82, [C.D. Murray, S.F. Dermott, Solar System Dynamics (Cambridge University Press, Cambridge, 1999)])
#refitem(83, [Z.E. Musielak, B. Quarles, Rep. Prog. Phys. 77, 6 (2014)])
#refitem(84, [S. Nag, S. Sinha, D.B. Ananda, Ap&SS 362, 81 (1974)])
#refitem(85, [J. Nagler, Phys. Rev. E 69, 066218 (2004)])
#refitem(86, [J. Nagler, Phys. Rev. E 71, 026227 (2005)])
#refitem(87, [J.F. Navarro, J. Henrard, A&A 369, 1112 (2001)])
#refitem(88, [E. Ott, T. Tel, Chaos 3, 417 (1993)])
#refitem(89, [B. Paczyński, P.J. Wiita, A&A 88, 23 (1980)])
#refitem(90, [T.S. Parker, L.O. Chua, in Practical Numerical Algorithms for Chaotic Systems (Springer, New York, NY, 1989)])
#refitem(91, [J.M. Petit, M. Hénon, Icarus 66, 536 (1986)])
#refitem(92, [J.M. Petit, M. Hénon, A&A 173, 389 (1987)])
#refitem(93, [R. Ruffini et al., ApJ 831, 174 (2016)])
#refitem(94, [J.D. Schnittman, ApJ 724, 39 (2010)])
#refitem(95, [J.D. Schnittman, F.A. Rasio, Phys. Rev. Lett. 87, 121101 (2001)])
#refitem(96, [J.M. Seoane, J. Aguirre, M.A.F. Sanjuán, Y.C. Lai, Chaos 16, 1 (2006)])
#refitem(97, [O. Semerák, V. Karas, A&A 343, 325 (1999)])
#refitem(98, [O. Semerák, P. Suková, MNRAS 404, 545 (2010)])
#refitem(99, [O. Semerák, P. Suková, MNRAS 425, 2455 (2012)])
#refitem(100, [O. Semerák, P. Suková, MNRAS 436, 978 (2013)])
#refitem(101, [C. Simó, T.J. Stuchi, Physica D 140, 1 (2000)])
#refitem(102, [C.V. Siopis, G. Contopoulos, H.E. Kandrup, New York Acad. Sci. Ann. 751, 205 (1995)])
#refitem(103, [C.V. Siopis, H.E. Kandrup, G. Contopoulos, R. Dvorak, New York Acad. Sci. An 773, 221 (1995)])
#refitem(104, [C.V. Siopis, H.E. Kandrup, G. Contopoulos, R. Dvorak, Celest. Mech. Dyn. Astron. 65, 57 (1996)])
#refitem(105, [C. Skokos, J. Phys. A: Math. Gen. 34, 10029 (2001)])
#refitem(106, [C. Skokos, T.C. Bountis, C. Antonopoulos, Physica D: Nonlinear Phenomena 231, 30 (2007)])
#refitem(107, [T.P. Sotiriou, T.A. Apostolatos, Class. Quant. Grav. 21, 5727 (2004)])
#refitem(108, [A.F. Steklain, P.S. Letelier, Phys. Lett. A 352, 398 (2006)])
#refitem(109, [A.F. Steklain, P.S. Letelier, Phys. Lett. A 373, 188 (2009)])
#refitem(110, [S.H. Strogatz, Nonlinear Dynamics and Chaos with Student Solutions Manual: With Applications to Physics, Biology, Chemistry, and Engineering (CRC Press, 1994)])
#refitem(111, [X. Su, X. Wu, F. Liu, Ap&SS 361, 32 (2016)])
#refitem(112, [V. Szebehely, AJ 68, 147 (1963)])
#refitem(113, [V. Szebehely, Theory of Orbits (Academic Press, NY, 1967)])
#refitem(114, [M. Tabor, Chaos and Integrability in Nonlinear Dynamics: An Introduction (Wiley, New York, 1989)])
#refitem(115, [M. Takahashi, H. Koyama, ApJ 693, 472 (2009)])
#refitem(116, [G. Tancredi, A. Sánchez, F. Roig, AJ 121, 1171 (2001)])
#refitem(117, [W.M. Vieira, P.S. Letelier, ApJ 513, 383 (1999)])
#refitem(118, [D. Vogt, P.S. Letelier, Phys. Rev. D 68, 084010 (2003)])
#refitem(119, [Y. Wang, X. Wu, Class. Quant. Grav. 28, 025010 (2011)])
#refitem(120, [H. Wang, G.Q. Huang, Commun. Theor. Phys. 64, 159 (2015)])
#refitem(121, [S. Wang, X. Wu, F. Liu, MNRAS 463, 1352 (2016)])
#refitem(122, [S. Wang, G. Huang, X. Wu, AJ 155, 67 (2018)])
#refitem(123, [O.C. Winter, C.D. Murray, QMW Maths Notes, No. 16, Queen Mary and Westfield College, London, UK (1994)])
#refitem(124, [O.C. Winter, C.D. Murray, QMW Maths Notes, No. 17, Queen Mary and Westfield College, London, UK (1994)])
#refitem(125, [V. Witzany, O. Semerák, P. Suková, MNRAS 451, 1770 (2015)])
#refitem(126, [X. Wu, T.Y. Huang, Phys. Lett. A 313, 77 (2003)])
#refitem(127, [X. Wu, H. Zhang, ApJ 652, 1466 (2006)])
#refitem(128, [X. Wu, T.Y. Huang, H. Zhang, Phys. Rev. D 74, 083001 (2006)])
#refitem(129, [X. Wu, Y. Xie, Phys. Rev. D 76, 124004 (2007)])
#refitem(130, [X. Wu, Y. Xie, Phys. Rev. D 77, 103012 (2008)])
#refitem(131, [X. Wu, Y. Xie, Phys. Rev. D 81, 084045 (2010)])
#refitem(132, [X. Wu, S.Y. Zhong, Gen. Rel. Grav. 43, 2185 (2011)])
#refitem(133, [X. Wu, L. Mei, G. Huang, S. Liu, Phys. Rev. D 91, 024042 (2015)])
#refitem(134, [X. Wu, G. Huang, MNRAS 452, 3167 (2015)])
#refitem(135, [K. Yamada, H. Asada, Phys. Rev. D 82, 104019 (2010)])
#refitem(136, [M. Yi, X. Wu, Phys. Scr. 95, 8 (2020)])
#refitem(137, [S.Y. Zhong, X. Wu, Phys. Rev. D 81, 104037 (2010)])
#refitem(138, [S.Y. Zhong, X. Wu, S.Q. Liu, X.F. Deng, Phys. Rev. D 82, 124040 (2010)])
#refitem(139, [E.E. Zotos, Nonlinear Dyn. 76, 1301 (2014)])
#refitem(140, [E.E. Zotos, Nonlinear Dyn. 78, 1389 (2014)])
#refitem(141, [E.E. Zotos, MNRAS 446, 770 (2015)])
#refitem(142, [E.E. Zotos, Nonlinear Dyn. 82, 357 (2015)])
#refitem(143, [E.E. Zotos, Nonlinear Dyn. 85, 1613 (2016)])
#refitem(144, [E.E. Zotos, Nonlinear Dyn. 89, 2 (2017)])
#refitem(145, [E.E. Zotos, Ap&SS 362, 195 (2017)])
#refitem(146, [E.E. Zotos, Ap&SS 362, 2 (2017)])
#refitem(147, [E.E. Zotos, Chaos. Solitons and Fractals 101, 8 (2017)])
#refitem(148, [E.E. Zotos, F.L. Dubeibe, G.A. González, MNRAS 477, 5388 (2018)])
#refitem(149, [E.E. Zotos, M.S. Suraj, M. Jain, R. Aggarwal, Int. J. Non-Linear Mech. 105, 43 (2018)])
]
