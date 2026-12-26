#import "../template.typ": *

// 第二部分：扩展引力模型
#heading(level: 1, outlined: true, bookmarked: true)[第二部分　扩展引力模型]

// 第 6 章
#heading(level: 1, outlined: true, bookmarked: true)[第 6 章　广义相对论与替代引力理论中的中子星：准正态模与普适关系]

#chapter-author([Fech Scen Khoo], [奥尔登堡大学，德国奥尔登堡])

#abstract-block[
  *摘要*　我们首先简要回顾 GR 中的中子星。接着讨论替代引力理论（如标量—张量理论，特别是 $R^2$ 引力理论）中中子星准正态模的一些近期结果。我们给出在天体物理上相关的模式，以及替代理论中额外标量自由度产生的新模式通道。讨论主要集中于极向扰动。我们考虑覆盖核子、超子与夸克的物态方程，提出若干普适关系。最后比较 GR 与替代理论中得到的模式与普适关系，并讨论其可能的观测特征。
]

== 1　引言

对替代引力理论的兴趣源于我们对广义相对论（GR）关于暗物质与暗能量预言的理解尚不满意。另一方面，我们仍在寻找能够完整描述量子力学与引力的量子引力理论。显然，GR 可能不是终极引力理论。对替代引力理论，可以根据当前观测研究并约束其理论参数。理论的预言（如引力波速度）是理论的基本性质之一。此类预言与观测比较，可以决定相应替代引力理论提案的命运 [7]。2017 年，LIGO/Virgo 合作组报告了首次直接探测到来自中子星并合系统的引力波（GW170817）[2]。GW170817 信号来自一个低质量系统，引力波之后不久伴随伽马射线暴。这一探测发生在首次观测到双黑洞系统发出的引力波（GW150914）[1] 约两年后。随着 GW170817 的探测，多信使引力波天文学时代开启。随着探测数目不断增加，以及更多先进探测器正在发展（例如 [23]），在中子星这样的强引力区域检验引力，并改进我们对宇宙加速本质的理解，比以往任何时候都更可行。

我们特别有兴趣在双星系统的铃宕阶段（即信号后期）检验 GR 与其他替代理论。这部分信号关键地携带最终天体的特征，从而提供无毛定理的证据，即我们可以提取最终天体的质量与自旋参数。这些特征包含在准正态模（QNM）中，它由共振频率与指数阻尼时间组成。进行此类研究需要微扰理论。

这里我们研究一类替代引力理论：一种特殊的标量—张量理论（STT），它给引力理论添加一个动力学标量场。我们将考虑标量场有质量或无质量的情形，其中有质量情形称为 $R^2$ 引力。当有额外场与引力耦合时，引力波速度可能不同于标准 GR。由 GW170817 几乎同时观测到引力波及其电磁对应体（约 2 秒后发生的暴），对引力波速度给出了严格界限制。这一限制排除了预言异常引力波速度的 STT [17]。

本文聚焦于属于某类可行 STT 的替代引力理论中的静态球对称中子星。我们关于 QNM 与普适关系结果的讨论主要基于先前工作 [11–14]。

== 2　中子星

中子星是致密天体物理物体；当其半径 $R$ 小于或等于其质量 $M$ 的三倍，即 $R <= 3 M$ 时，被认为是高度致密的。中子星可由超新星形成：大质量恒星的铁核坍缩形成中子星。星中心的物质密度可超过 $10^15 "g" "cm"^(-3)$。在如此高密度下，中子星提供了研究极端物理的天然宇宙实验室，例如研究极端密度与压强下的物质。然而中子星最内部结构仍未完全理解。此后提出了各种核物理模型来描述中子星物质成分 [18]。一般而言，恒星从表面到中心具有分层结构，各层密度、尺寸与粒子成分不同：最外层是磁场主导的大气，接着是外壳、中子处于超流相的内壳、发生多体核子相互作用的外核，最后是未知超密物质构成的内核。温度影响外层行为，而高密度物质行为影响恒星结构本身。

为建立中子星模型，需要描述恒星物质的物态方程（EOS）。基本上 EOS 给出能量密度 $ρ$ 与压强 $p$ 的关系。二者如何相关取决于物质成分与存在的相互作用。EOS 在高密度下更依赖模型。为简单起见，我们将恒星内物质视为连续介质，流体速度 $u$ 连续，从而把物质建模为理想流体。理想流体的应力—能量张量为

#eqn("1", $ T^(μ ν) = (p + ρ) u^μ u^ν - p g^(μ ν) , $)

其中

#eqn("2", $ nabla_ν T^(μ ν) = 0 , $)

背景度规为 $g_(μ ν)$。正压 EOS 简单地给出为

#eqn("3", $ ρ = ρ(p) . $)

在恒星表面，压强 $p$ 消失。

以下是一些按不同物质成分分类的 EOS 例子：

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [(a)], [纯核物质（即中子、质子、电子与 μ 子）：SLy、APR4], 
 [(b)], [混合超子—核物质：GNH3、H1、H4、BGN1H1、WCS1、WCS2、BHZBM],
 [(c)], [含超子与夸克色超导的混合星：BS1、BS2、BS3、BS4],
 [(d)], [夸克星：WSPHS1、WSPHS2],
)

通常，由超子物质组成的恒星尽管质量相同，半径却大于由核物质组成的恒星 [8]。关于中子星的更多讨论见例如 [5,16,20]。

=== 2.1　广义相对论中的中子星

由著名的 Einstein-Hilbert 作用量（$G = c = 1$）：

#eqn("4", $ S[g] = frac(1, 16 π) ∫ d^4 x sqrt(-g) (R + S_"matter") , $)

其中 $R$ 是曲率标量，$S_"matter"$ 是恒星物质的贡献，Einstein 张量为

#eqn("5", $ R_(μ ν) - 1/2 R g_(μ ν) = 8 π ((p + ρ) u_μ u_ν - p g_(μ ν)) , $)

其中假设物质为理想流体。考虑静态中子星内部与周围的球对称时空，度规为

#eqn("6", $ d s^2 = e^(2 ν(r)) d t^2 - e^(2 λ(r)) d r^2 - r^2 (d θ^2 + sin^2 θ d phi.alt^2) . $)

恒星内部度规函数 $e^(2 ν(r))$ 与 $e^(2 λ(r))$ 相互独立；恒星外部时空为具有引力质量 $M$ 的 Schwarzschild 解。恒星内部的 Tolman-Oppenheimer-Volkoff（TOV）方程为

#eqn("7", $ frac(d m, d r) = 4 π r^2 ρ(r) , $)
#eqn("8", $ frac(d p, d r) = -(p + ρ) frac(m + 4 π r^3 p, (r - 2 m) r) , $)
#eqn("9", $ frac(d ν, d r) = -frac(1, p + ρ) frac(d p, d r) . $)

把式 (7) 从恒星中心积分到其半径 $r = R$，得到恒星总质量 $M$。参数 $m$ 来自表达式 $e^(-2 λ(r)) = 1 - 2 m(r)/r$。

假设恒星发生小脉动，我们可以用一阶微扰理论描述振荡。度规受扰动为

#eqn("10", $ g_(μ ν) = g_(μ ν)^((0))(r) + h_(μ ν)(t, r, θ, phi.alt) . $)

$g^((0))$ 是静态构型，$h$ 是扰动，$|h| << |g^((0))|$。扰动函数依赖径向、时间与角坐标。我们可以把这些扰动分解为时间—径向部分与球谐函数 $Y_(l m)$ 的乘积：

#eqn("11", $ h_(μ ν)(t, r, θ, phi.alt) = sum_(l, m) h_(μ ν)(t, r) Y_(l m)(θ, phi.alt) . $)

应力—能量张量分量也受扰动：

#eqn("12", $ p = p^((0)) + δ p , quad ρ = ρ^((0)) + δ ρ , quad u = u^((0)) + partial_t ξ , $)

其中 $ξ$ 是流体元的 Lagrangian 位移。

根据角向部分，在宇称变换 $θ arrow.r π - θ$、$phi.alt arrow.r π + phi.alt$ 下，扰动可分为两类：

#grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
 [(a)], [轴向扰动，变换因子为 $(-1)^(l+1)$。],
 [(b)], [极向扰动，变换因子为 $(-1)^l$。],
)

当背景静态时，这两类扰动完全解耦。然而如果恒星旋转，这不再成立。轴向扰动与时空扰动相关，而压强与密度扰动属于极向扰动。

度规的轴向与极向扰动分别给出为

#eqn("13", $ h_(μ ν)^"ax" = mat(delim: "[", 0, 0, h_0^l S_θ^l, h_0^l S_phi.alt^l; 0, 0, h_1^l S_θ^l, h_1^l S_phi.alt^l; h_0^l S_θ^l, h_1^l S_θ^l, -h_2^l sin θ X^l, h_2^l sin θ W^l; h_0^l S_phi.alt^l, h_1^l S_phi.alt^l, h_2^l sin θ W^l, h_2^l sin θ X^l) , $)

以及

#eqn("14", $ h_(μ ν)^"pol" = mat(delim: "[", H_0^l Y^l, H_1^l Y^l, L_0^l Y_(, θ)^l, L_0^l Y_(, phi.alt)^l; H_1^l Y^l, H_2^l Y^l, L_1^l Y_(, θ)^l, L_1^l Y_(, phi.alt)^l; L_0^l Y_(, θ)^l, L_1^l Y_(, θ)^l, r^2 (K^l Y^l + G^l W^l), r^2 G^l X^l; L_0^l Y_(, phi.alt)^l, L_1^l Y_(, phi.alt)^l, r^2 G^l X^l, r^2 sin^2 θ A^l) , $)

其中 $A^l = K^l Y^l - G^l W^l$，$X^l = 2(Y_(, θ phi.alt)^l - Y^l cot θ)$，$W^l = Y_(, θ θ)^l - Y_(, θ)^l cot θ - Y_(, phi.alt phi.alt)^l \/ sin^2 θ$，$S_θ^l = -Y_(, phi.alt)^l \/ sin θ$，$S_phi.alt^l = Y_(, θ)^l sin θ$，$Y^l$ 是球谐函数。由于球对称性，可以去掉角数 $m$。函数 $h_0^l$、$h_1^l$、$h_2^l$ 属于轴向宇称度规扰动，$H_0^l$、$H_1^l$、$H_2^l$、$K^l$、$G^l$、$L_0^l$、$L_1^l$ 是极向宇称度规扰动。所有这些函数依赖 $t$ 与 $r$。通过应用 Regge-Wheeler 规范 $L_0^l = L_1^l = G^l = h_2^l = 0$ [24]，该方程组可进一步简化。

恒星外部为真空，解就是 Schwarzschild 解。采用谐波时间分解

#eqn("15", $ h(t, r) = ∫ d ω e^(-i ω t) h(ω, r) , $)

由标准 Einstein 方程得到以下两个耦合的一阶轴向扰动方程：

#eqn("16", $ frac(d, d r) h_0 = -frac(1, ω r^3) (r^3 h_1 ω^2 + 2 r^2 h_0 ω + 2 l^2 M h_1 - l^2 r h_1 + 2 M l h_1 - l r h_1 - 4 M h_1 + 2 r h_1) , $)
#eqn("17", $ frac(d, d r) h_1 = frac(1, r (2 M - r)^2) (-r^3 ω h_0 + 4 M^2 h_1 - 2 M r h_1) . $)

形式上，我们可以把这些方程组织成单个二阶 Schrödinger 型方程。若定义 $Z = h_1 \/ (r (1 - 2 M\/r))$，得到

#eqn("18", $ frac(d^2, d r_(*)^2) Z + (ω^2 - V_"RW"(r)) Z = 0 , $)

即 Regge-Wheeler 方程。乌龟坐标为 $r_* = r + 2 M log(r/(2 M) - 1)$，有效势（Regge-Wheeler 势）为

#eqn("19", $ V_"RW"(r) = (1 - frac(2 M, r)) (frac(l(l+1), r^2) - frac(6 M, r^3)) . $)

极向扰动主方程也具有与式 (18) 相同的形式，但有效势为 Zerilli 势 [26]：

#eqn("19a", $ V_"Ze"(r) = (1 - frac(2 M, r)) frac(2 n^2 (n + 1) r^3 + 6 n^2 M r^2 + 18 n M^2 r + 18 M^3, r^3 (n r + 3 M)^2) , $)

其中 $2 n = (l - 1)(l + 2)$。

恒星内部有压强 $p$、密度 $ρ$ 与四速度 $u$，它们也对扰动有贡献。压强扰动为

#eqn("20", $ δ p = ∫ d ω e^(-i ω t) sum_l P_l(t, r) Y_l(θ, phi.alt) , $)

能量密度扰动为

#eqn("21", $ δ ρ = ∫ d ω e^(-i ω t) sum_l E_l(t, r) Y_l(θ, phi.alt) , $)

而 $u$ 的扰动部分由 $partial_t ξ$ 给出，其中

#eqn("22", $ ξ = (0, r^(l-1) e^(-(ν+λ)) W_l Y_l, -r^(l-2) e^(-ν) V_l (partial Y_l, partial θ), -r^l/(r^2 sin^2 θ) e^(-ν) V_l (partial Y_l, partial phi.alt)) . $)

总的来说，方程组由关于函数 $H_1$、$K$、$W$、$V$ 的四个一阶微分方程、关于 $H_0$、$H_2$、$P$ 的三个代数方程以及 $E$ 的 EOS 组成。

至此，我们通过谐波时间分解把含时问题转化为不含时问题，任务变为求解本征值方程（如式 (18)）。QNM 或本征值 $ω$ 是复数：

#eqn("23", $ ω = ω_R + i ω_I , $)

其中实部是振荡频率，虚部产生阻尼时间。

在无穷远，扰动方程的解 $Z$ 包含入射与出射波两个分量，其行为为

#eqn("24", $ lim_(r_* arrow.r oo) Z^"in" tilde e^(-i ω r_*) , quad lim_(r_* arrow.r oo) Z^"out" tilde e^(i ω r_*) . $)

物理上可接受的解应在无穷远为纯出射波，不含入射波贡献。代入阻尼时间

#eqn("25", $ τ = -1 / ω_I $)

到式 (24) 得到

#eqn("26", $ lim_(r_* arrow.r oo) Z^"in" tilde e^(-r_* \/ τ) , quad lim_(r_* arrow.r oo) Z^"out" tilde e^(r_* \/ τ) . $)

入射波随径向坐标增加指数趋于零，而出射波在空间无穷远发散。QNM 的虚部 $ω_I$ 为负时表示指数阻尼。这可由扰动函数中的因子 $e^(-i ω t)$（参见例如式 (20)）理解：扰动随时间指数衰减 $e^(-i(i[-ω_I]) t) = e^(-t \/ τ)$，能量以引力辐射形式辐射出去。一般而言，QNM 频率由泛音数 $n$ 标记。基模位于 $n = 0$，它是阻尼最小的模式，换言之寿命最长，并主导铃宕波形。

中子星中有两族模式。第一是时空模，称为 $w$ 模，在轴向与极向扰动中都存在。例如曲率模（$w_I$ 模）是标准时空模，存在于每颗中子星中。第二是流体模，与能量和压强振荡相关（即极向模式）。流体模的例子是基频 $f$ 模：它是非径向振荡的稳定模式，几乎不依赖恒星结构的细节。另一个例子是由压强涨落产生的压强模（$p$ 模），这些模式对 EOS 敏感。

表 1 给出 GR 中 $l = 2$ 极向 QNM 的一些著名结果，对应质量为 $2 M_⊙$ 的中子星（假设 EOS 为 APR1）。

#tabcap("1", [GR 中假设 APR1 的某些 $l = 2$ QNM 频率与阻尼时间])
#align(center)[
#block(width: 88%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 9.3pt)
  #table(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.42em,
    stroke: (x, y) => if y == 0 { 0.5pt + luma(150) } else { (bottom: 0.3pt + luma(200)) },
    align: (left + horizon, center + horizon, center + horizon),
    table.header([模式], [频率 $ω_R$], [阻尼时间 $τ$]),
    [$f$ 模], [2047 Hz], [144 ms],
    [$p_1$ 模], [6498 Hz], [7.9 s],
    [$w_I$ 模], [8303 Hz], [40.5 µs],
  )
]
]

来自中子星的引力波可用于推断恒星质量与半径，这对 EOS 是重要约束。假设我们从探测到的 $f$ 模或 $p$ 模提取了频率和阻尼时间，原则上可以推出恒星质量与半径 [19]。为克服对 EOS 的依赖或不确定性，我们转向构造普适关系 [3,4]。我们可以考虑由重标度频率与阻尼时间构建的普适关系。在 [8] 中，通过用恒星中心压强 $p_c$（单位 $"cm"^(-2)$）重标度 $w$ 模的实部与虚部，使得

#eqn("27", $ overline(ω)_R = 2 π frac(1, sqrt(p_c)) frac(10^3, c) ω ("kHz") , quad overline(ω)_I = frac(1, sqrt(p_c)) frac(10^6, c) frac(1, τ) ("µs"^(-1)) , $)

其中 $c$ 是光速（单位 cm/s），重标度量 $overline(ω)_R$ 与 $overline(ω)_I$ 之间的关系变得相当独立于所考虑的 EOS。

=== 2.2　替代引力中的中子星：$R^2$ 引力

$R^2$ 引力源于 GR 的扩展，即作为 $f(R)$ 引力的特例，$f(R) = R + a R^2$，其中 $a$ 是替代理论的参数。$f(R)$ 理论与某类 STT 之间的等价性在 [25] 中建立。我们考虑 Einstein 参考系作用量的如下形式：

#eqn("28", $ S[g, phi] = frac(1, 16 π) ∫ d^4 x sqrt(-g) (R - 2 g^(μ ν) partial_mu phi partial_nu phi - V(phi)) + S_"matter"(A^2(phi) g_(μ ν), χ) , $)

其中 $R^2$ 引力的势 $V(phi)$ 与标准 Brans-Dicke 耦合函数 $A(phi)$ 为

#eqn("29", $ V(phi) = frac(1, 4 a) (1 - e^(-frac(2 phi, sqrt(3))))^2 , quad A(phi) = e^(-frac(phi, sqrt(3))) . $)

Einstein 参考系与 Jordan 参考系通过度规共形变换相联系。两个参考系描述相同物理，可在任一参考系中计算 [22]。标量场质量与理论参数关系为 $m_phi = 1 \/ sqrt(6 a)$。$R^2$ 理论有两个极限：一个趋向 GR：$a arrow.r 0$（即 $m_phi arrow.r oo$）；另一个趋向无质量 Brans-Dicke 理论：$a arrow.r oo$（即 $m_phi = 0$），代表对 GR 的最大偏离。

我们考虑静态球对称背景：

#eqn("30", $ d s^2 = -e^(2 ν) d t^2 + e^(2 λ) d r^2 + r^2 (d θ^2 + sin^2 θ d phi.alt^2) . $)

为获得中子星解，需要理论的场方程：

#eqn("31", $ G_(μ ν) = T_(μ ν)^((phi)) + 8 π T_(μ ν)^(("matter")) - 1/2 V(phi) g_(μ ν) , $)
#eqn("32", $ nabla_mu nabla^mu phi = -4 π frac(1, A) frac(d A, d phi) T^(("matter")) + 1/4 frac(d V, d phi) , $)

此外还有 Jordan 参考系中物质的 EOS $overline(p)(overline(ρ))$。恒星内部静态函数的方程为

#eqn("33", $ frac(1, r^2) frac(d, d r) [r (1 - e^(-2 λ))] = 8 π ρ + e^(-2 λ) (frac(d phi, d r))^2 + 1/2 V , $)
#eqn("34", $ frac(2, r) e^(-2 λ) frac(d ν, d r) - frac(1, r^2) (1 - e^(-2 λ)) = 8 π p + e^(-2 λ) (frac(d phi, d r))^2 - 1/2 V , $)
#eqn("35", $ frac(d^2 phi, d r^2) + (frac(d ν, d r) - frac(d λ, d r) + 2/r) frac(d phi, d r) = 4 π (ρ - 3 p) frac(d ln A, d phi) e^(2 λ) + 1/4 frac(d V, d phi) e^(2 λ) , $)
#eqn("36", $ frac(d p, d r) = -(ρ + p) (frac(d ν, d r) + frac(d ln A, d phi) frac(d phi, d r)) . $)

密度与压强由 $ρ = A^4 overline(ρ)$ 与 $p = A^4 overline(p)$ 给出，以物理 Jordan 参考系（带上划线）表示。

边界条件要求恒星中心 $r = 0$ 正则：$λ(0) = 0$，$frac(d phi, d r)(0) = 0$，$overline(ρ)(0) = overline(ρ)_c$，其中 $overline(ρ)_c$ 是中心能量密度。我们还要求无穷远渐近平坦：$lim_(r arrow.r oo) ν(r) = 0$，$lim_(r arrow.r oo) phi(r) = 0$。

这里简要讨论中子星的轴向扰动。$h_0(t, r)$ 与 $h_1(t, r)$ 的轴向扰动方程为

#eqn("37", $ -e^(-2 ν) partial_t^2 h_1 + e^(-2 ν) (partial_r - 2/r) partial_t h_0 - frac((l - 1)(l + 2), r^2) h_1 = 0 , $)
#eqn("38", $ partial_t h_0 - e^(ν - λ) partial_r (e^(ν - λ) h_1) = 0 , $)

它们由场方程使用度规扰动式 (13) 与 Regge-Wheeler 规范导出。我们可以把式 (38) 代入式 (37)，得到关于 $h_1$ 的单个方程。进一步，若定义 $X = h_1 e^(ν - λ) r$，轴向扰动由以下含时方程描述：

#eqn("39", $ frac(partial^2 X, partial t^2) - e^(ν - λ) frac(partial, partial r) (e^(ν - λ) frac(partial X, partial r)) + e^(2 ν) [frac(l(l+1), r^2) - frac(3, r^2) (1 - e^(-2 λ)) + 4 π A^4 (overline(ρ) - overline(p)) + 1/2 V] X = 0 . $)

接着令 $X(r, t) = X(r) e^(i ω t)$，得到不含时方程：

#eqn("40", $ frac(d, d r) (e^(ν - λ) frac(d X, d r)) e^(ν - λ) + [ω^2 - e^(2 ν) (frac(l(l+1), r^2) - frac(3, r^2) (1 - e^(-2 λ)) + 4 π A^4 (overline(ρ) - overline(p)) + 1/2 V)] X = 0 . $)

关于轴向扰动的详细讨论与结果见 [10]。下一节聚焦恒星的极向扰动及其相应结果。

#figimg("1", [GR 与若干 STT 下六种 EOS 的中子星质量 $M$（太阳质量单位）随半径 $R$（km）的变化。], "figures/ch6_fig1.svg", width: 78%)

最后，本节用图 1 展示恒星的质量—半径关系剖面，由此得到恒星致密度 $M/R$。在我们的工作中，采用六种不同物质成分的竞争 EOS：纯核物质的 SLy 与 APR4、核子—超子混合物的 GNH3 与 H4、核—夸克混合物的 ALF2 与 WSPHS3。一般而言，我们考虑标量场质量 $m_phi$ 范围 $0.011$ 到 $0.343 "neV"$，落在当前观测约束内 [15,21]。从图 1 可看出，由纯核物质组成的恒星（SLy 与 APR4）比相同质量的其他成分恒星半径更小。

==== 2.2.1　中子星的极向扰动

我们扰动理论中所有动力学场，即度规、物质与标量场。度规的极向扰动为

#eqn("41", $ h_(μ ν)^"pol" = mat(delim: "[", 2 N e^(2 ν) Y_(l m) - F Y_(l m), 0, 0; -F Y_(l m), -2 e^(2 λ) L Y_(l m), 0, 0; 0, 0, -2 T r^2 Y_(l m), 0; 0, 0, 0, -2 T r^2 sin^2 θ Y_(l m)) , $)

其中 $Y_(l m)$ 是球谐函数，$F$、$L$、$N$、$T$ 是 $r$、$l$、$m$ 的函数：

#eqn("42", $ F = i ω r^(l+1) H_1 , quad L = -1/2 r^l H_2 , quad N = 1/2 r^l H_0 , quad T = -1/2 r^l K . $)

物质扰动的形式与 GR 相同。此外，还有理论中的标量场扰动：

#eqn("43", $ δ phi = sum_(l, m) ∫ r^l phi_1 Y_(l m) e^(-i ω t) d ω , $)

其中 $phi_1$ 是 $r$、$l$、$m$ 的函数。这里用函数 $V$、$W$、$H_0$ 的以下组合定义扰动函数 $X$：

#eqn("44", $ X = ω^2 (overline(p)^((0)) + overline(ρ)^((0))) e^(-ν) V - frac(1, r) frac(d overline(p)^((0)), d r) e^(ν - λ) W + 1/2 (overline(p)^((0)) + overline(ρ)^((0))) e^ν H_0 . $)

于是一阶微分方程组给出为

#eqn("45", $ frac(d bold(Φ), d r) + bold(σ) bold(Φ) = 0 , $)

其中 $bold(Φ) = (K, H_1, W, X, phi_1, (d phi_1)/(d r))$，$bold(σ)$ 依赖静态函数 $ν$、$λ$、$phi^((0))$、$overline(p)^((0))$、$overline(ρ)^((0))$、本征值 $ω$ 与角数 $l$。

注意标量场出射扰动的渐近行为为 $Z_s^"out" tilde e^(i k r)$，其中 $k$ 满足色散关系 $k^2 = ω^2 - m_phi^2$。也就是说，标量场扰动不能像时空扰动那样以光速传播。

这里简要描述求解 QNM 的数值程序，详见 [9]。首先需生成静态背景解。接着从中心向上生成内部解到恒星外某点，并从该点生成外部解到无穷远。当内部与外部解在此匹配点连续时得到 QNM；匹配点可改变以测试数值稳定性，结果应独立于该辅助参数。

下一节给出 $l = 2$ 四极模的主要结果，这些是在并合后主导铃宕谱的基模，尤其是中子星中占主导的 $f$ 模。此外还给出 $l = 2$ 标量主导 $phi$ 模的结果。随后给出 $l = 0$ 径向模的结果，它们在该理论中是传播模。

==== 2.2.2　准正态模及其在普适关系中的应用

本节给出利用 QNM 构造普适关系的一些近期发现，早期工作见 [4]。我们考虑标量场有质量与无质量两种情形，聚焦于两个多极数 $l = 2, 0$ 计算的 QNM。四极 $l = 2$ 模在天体物理上最相关，被认为在引力发射中占主导；而单极 $l = 0$ 模在 GR 中是简正模，在 STT 中其性质会改变，如下文所见。

图 2 与图 3 显示基频四极 $l = 2$ 流体 $f$ 模的谱。我们比较从 GR 到不同标量场质量 $m_phi$ 的 $R^2$ 理论的模式范围。回想 $m_phi$ 与 $R^2$ 理论中参数 $a$ 成反比。对更致密的中子星，GR 给出更高频率与更长阻尼时间，而 $m_phi = 0.343 "neV"$ 的理论产生的模式紧密跟随 GR。随着标量场质量减小，对 GR 的偏离增大。

#figimg("2", [六种 EOS 在 GR 与四种 STT 下 $l = 2$ $f$ 模的实频率 $ω_R$（kHz）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig2.svg", width: 78%)
#figimg("3", [六种 EOS 在 GR 与四种 STT 下 $l = 2$ $f$ 模的阻尼时间 $τ$（秒）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig3.svg", width: 78%)

利用这些四极模，我们得到各 $R^2$ 理论中中子星的以下普适关系，如图 4 所示。当把模式实频用参考频率 $hat(ω)_o$ 重标度并与恒星的（广义）致密度比较时，观察到几乎独立于各 EOS。参考频率 $hat(ω)_o$ 给出为

#eqn("46", $ hat(ω)_o = frac(c^3, M) sqrt(3/4 η^3) , $)

其中 $c$ 是光速，$M$ 是恒星质量，广义致密度 $η = M^3 \/ I$，$I$ 是转动惯量。在这些关系中，GR 在整个（广义）致密度范围内显示最低的标度频率；随着标量场质量减小，相应标度频率增大。

#figimg("4", [$l = 2$ $f$ 模无量纲实频对致密度 $M/R$（左）与恒星广义致密度 $η$（右）的普适关系。], "figures/ch6_fig4.svg", width: 82%)

接下来转向另一族模式：标量 $phi$ 模，它由于替代理论中的标量自由度而存在，与度规和物质扰动耦合。在 GR 极限下，它约化为恒星背景中的最小耦合标量场。图 5 与图 6 给出来自 Brans-Dicke 型 STT 的无质量 $phi$ 模及其 GR 极限。模式实频对恒星质量依赖很小，且 GR 的频率始终大于无质量替代理论。无质量理论中较轻中子星的阻尼时间接近 GR，但对较重恒星差异更显著。这些 $phi$ 模的阻尼时间（ms）比前述 $f$ 模更短，因此相对衰减更快。不过这些标量模可以提供新的发射通道 [6]。

类似地，利用这些计算的 QNM，得到图 7 所示普适关系。注意到对六种 EOS 具有良好的普适性：一种是把实频用恒星质量重标度并与恒星致密度比较，另一种是用恒星物理半径重标度并与广义致密度比较。一般而言，在两种关系中 GR 始终显示比无质量理论更大的标度频率。

#figimg("5", [六种 EOS 在 GR 与无质量 STT 下 $l = 2$ $phi$ 模的实频率 $ω_R$（kHz）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig5.svg", width: 78%)
#figimg("6", [六种 EOS 在 GR 与无质量 STT 下 $l = 2$ $phi$ 模的阻尼时间 $τ$（ms）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig6.svg", width: 78%)
#figimg("7", [$l = 2$ $phi$ 模标度实频对致密度 $M/R$（左）与恒星广义致密度 $η$（右）的普适关系。], "figures/ch6_fig7.svg", width: 82%)

最后讨论 $l = 0$ 扰动。在 GR 中这些模式是简正模，局限于恒星内部。然而在 STT 中，它们传播到恒星外部并被阻尼，这可通过计算其 QNM 展示。因此换言之，STT 中允许 $l = 0$ 引力辐射。在图 8 与图 9 中，我们给出 SLy EOS 下压强主导的 $l = 0$ $F$ 模，在 GR、若干 $R^2$ 理论与无质量 Brans-Dicke 理论中的结果。实频率在恒星最大质量处变为零，阻尼时间表明对低于最大质量的恒星为 $10^5$ 年或更长量级。因此这些稳定 $F$ 模寿命极长。超过恒星最大质量后，模式变为纯虚，恒星不稳定。在 $m_phi arrow.r oo$ 极限（即到达 GR 极限）下，超长寿命模式变为简正模。

#figimg("8", [SLy EOS 在 GR 与若干 STT 下 $l = 0$ $F$ 模的实频率 $ω_R$（kHz）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig8.svg", width: 78%)
#figimg("9", [SLy EOS 在 GR 与若干 STT 下 $l = 0$ $F$ 模的逆阻尼时间 $τ$（毫秒）随中子星质量 $M$（太阳质量）的变化。], "figures/ch6_fig9.svg", width: 78%)

== 3　结论

中子星是我们可以检验特别是核物理与天体物理理解的致密天体。由于恒星核心物质成分未知，普适关系成为研究恒星整体性质、进而约束替代理论的重要工具。就来自恒星的引力波而言，其准正态模谱充满恒星时空与物质的耦合扰动。这里把 GR 与若干可行 STT 替代引力理论对比，给出 $l = 2$ 流体 $f$ 模、$l = 2$ 标量 $phi$ 模与 $l = 0$ 压强 $F$ 模的结果，讨论 STT 中标量场质量对模式行为的影响，并利用恒星的性质与可观测量给出理论中恒星的若干普适关系。我们发现 STT 中存在对应 $l < 2$ 模式的引力辐射，这与 GR 不同。例如，GR 中 $l = 0$ 压强简正模在 STT 中变为传播的超长寿命 QNM。STT 中标量场的存在还导致额外的 $phi$ 模发射。标量场质量导致无穷远处时空振荡与标量场振荡频率之间的色散关系，表明标量场扰动不以光速传播。

#heading(level: 2)[致谢]

感谢组织者邀请我在伦敦—奥尔登堡相对论研讨会上作报告，本文部分基于该报告。感谢 DFG 研究训练组 1620 Models of Gravity、DFG 项目 Ku612/18-1 以及 MICINN 项目 PID2021-125617NB-I00 “QuasiMode” 的资助。感谢 Jose Luis Blázquez-Salcedo 对稿件的评论。最后感谢所有合作者。

== 参考文献

#reflist[
#refitem(1, [B.P. Abbott et al., LIGO Scientific and Virgo. Phys. Rev. Lett. 116(6), 061102 (2016)])
#refitem(2, [B.P. Abbott et al., LIGO Scientific and Virgo. Phys. Rev. Lett. 119(16), 161101 (2017)])
#refitem(3, [N. Andersson, K.D. Kokkotas, Phys. Rev. Lett. 77, 4134–4137 (1996)])
#refitem(4, [N. Andersson, K.D. Kokkotas, Mon. Not. R. Astron. Soc. 299, 1059–1068 (1998)])
#refitem(5, [N. Andersson, V. Ferrari, D.I. Jones, K.D. Kokkotas, B. Krishnan, J.S. Read, L. Rezzolla, B. Zink, Gen. Relativ. Gravit. 43, 409–436 (2011)])
#refitem(6, [S. Barsanti, A. Maselli, T.P. Sotiriou, L. Gualtieri, Phys. Rev. Lett. 131(5), 051401 (2023)])
#refitem(7, [D. Bettoni, J.M. Ezquiaga, K. Hinterbichler, M. Zumalacárregui, Phys. Rev. D. 95(8), 084029 (2017)])
#refitem(8, [J.L. Blazquez-Salcedo, L.M. Gonzalez-Romero, F. Navarro-Lerida, Phys. Rev. D. 87(10), 104042 (2013)])
#refitem(9, [J.L. Blázquez-Salcedo, Z. Altaha Motahar, D.D. Doneva, F.S. Khoo, J. Kunz, S. Mojica, K.V. Staykov, S.S. Yazadjiev, Eur. Phys. J. Plus. 134(1), 46 (2019)])
#refitem(10, [J.L. Blázquez-Salcedo, D.D. Doneva, J. Kunz, K.V. Staykov, S.S. Yazadjiev, Phys. Rev. D. 98(10), 104047 (2018)])
#refitem(11, [J.L. Blázquez-Salcedo, F.S. Khoo, J. Kunz, EPL. 130(5), 50002 (2020)])
#refitem(12, [J.L. Blázquez-Salcedo, F.S. Khoo, J. Kunz, V. Preut, Front. Phys. 9, 741427 (2021)])
#refitem(13, [J.L. Blázquez-Salcedo, L.M. González-Romero, F.S. Khoo, J. Kunz, V. Preut, Front. Astron. Space Sci. 9, 1005108 (2022)])
#refitem(14, [J.L. Blázquez-Salcedo, L.M. González-Romero, F.S. Khoo, J. Kunz, V. Preut, Phys. Rev. D. 106(4), 044007 (2022)])
#refitem(15, [R. Brito, S. Ghosh, E. Barausse, E. Berti, V. Cardoso, I. Dvorkin, A. Klein, P. Pani, Phys. Rev. D. 96(6), 064050 (2017)])
#refitem(16, [G.F. Burgio, H.J. Schulze, I. Vidana, J.B. Wei, Prog. Part. Nucl. Phys. 120, 103879 (2021)])
#refitem(17, [J.M. Ezquiaga, M. Zumalacárregui, Phys. Rev. Lett. 119(25), 251304 (2017)])
#refitem(18, [P. Haensel, A.Y. Potekhin, D.G. Yakovlev, Astrophys. Space Sci. Libr. 326, 1–619 (2007), (Springer, 2007)])
#refitem(19, [K.D. Kokkotas, T.A. Apostolatos, N. Andersson, Mon. Not. R. Astron. Soc. 320, 307–315 (2001)])
#refitem(20, [J. Kunz, arXiv:2204.12520 [gr-qc]])
#refitem(21, [J. Naf, P. Jetzer, Phys. Rev. D. 81, 104003 (2010)])
#refitem(22, [M. Postma, M. Volponi, Phys. Rev. D. 90(10), 103516 (2014)])
#refitem(23, [M. Punturo, M. Abernathy, F. Acernese, B. Allen, N. Andersson, K. Arun, F. Barone, B. Barr, M. Barsuglia, M. Beker et al., Class. Quantum Gravity. 27, 194002 (2010)])
#refitem(24, [T. Regge, J.A. Wheeler, Phys. Rev. 108, 1063 (1957)])
#refitem(25, [S.S. Yazadjiev, D.D. Doneva, K.D. Kokkotas, K.V. Staykov, JCAP. 06, 003 (2014)])
#refitem(26, [F.J. Zerilli, Phys. Rev. Lett. 24, 737 (1970)])
]
