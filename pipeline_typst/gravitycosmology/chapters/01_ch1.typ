#import "../template.typ": *

// 第一部分：天体物理与观测
#heading(level: 1, outlined: true, bookmarked: true)[第一部分　天体物理与观测]

// 第 1 章
#heading(level: 1, outlined: true, bookmarked: true)[第 1 章　静态 Ellis-Bronnikov 虫洞的准正态模]

#chapter-author([Bahareh Azad], [奥尔登堡大学物理研究所，德国奥尔登堡])

#abstract-block[
  *摘要*　准正态模代表了致密天体的特征性质，因为它们刻画了致密天体对扰动的响应。虽然广义相对论中的黑洞与中子星已被广泛研究，其准正态模也为人熟知，但虫洞的完整准正态模集合直到最近才被获得。本文讨论如何确定 Ellis-Bronnikov 虫洞的这些准正态模。这类虫洞是广义相对论与幽灵标量场耦合时的静态球对称解。我们求得轴向与极向准正态模，并证明：对于无质量虫洞，模式会出现三重简并，即存在等谱性。
]

== 1　引言

虫洞理论，又称 Einstein-Rosen 桥，是理论物理中一个引人入胜的概念，起源于广义相对论。虫洞最初由 Einstein 与 Rosen [29] 提出，代表时空中可能为遥远区域提供捷径或连接、从而实现空间旅行的假想结构。

在经典表述中，虫洞被认为是不可穿越的，并且被事件视界所阻碍 [54]。然而，后续研究通过引入奇异物质或非标准标量场，探索了可穿越虫洞的可能性。Ellis [30,31] 与 Bronnikov [21] 证明，利用幽灵场——即具有负能量密度的标量场——可以获得虫洞解。这些场违反经典广义相对论的能量条件，从而使可穿越虫洞得以存在。

替代引力理论，例如 Einstein-标量-Gauss-Bonnet 理论 [7,41,42]，也被作为无需奇异物质即可容纳虫洞的框架而加以研究。在这些理论中，能量条件的破坏仅通过引力自由度实现。此外，包括 Dirac 粒子 [17–19,51] 以及 3-形式场 [13,20] 在内的量子自由度，也被研究作为破坏能量条件并促成可穿越虫洞形成的潜在来源。

对虫洞的理论兴趣并不止于其存在性与性质。探测并表征这些结构是一个备受关注的课题。人们提出了多种探测方法，包括观测引力透镜效应 [4,12,25,52,55,56,59,61,64–67]、寻找虫洞阴影 [12,20,36,37,57,58,62]，以及研究吸积盘和相关辐射 [11,27,28,38,39,53,70] 等。

另一个迷人的选择可能来自对虫洞如何散射标量场的研究，用以识别虫洞并将其与黑洞区分开来。近来，人们已推导出相关有效势的透射振幅与反射振幅，以及虫洞的吸收截面的数学表达式。这些计算表明，无论场是无质量还是有质量，位于无穷远处的观测者都可以通过分析标量场的散射信息，轻易地区分虫洞与 Schwarzschild 黑洞 [9]。

但 LIGO-Virgo 对引力波的探测为研究致密天体打开了新窗口。当前，引力波天体物理学 [1–3] 为我们提供了一种新的潜在途径，通过虫洞的阻尼模式——称为准正态模——来观测虫洞（参见例如 [14,44,47]）。

准正态模是时空自由振荡的特征模式。当黑洞、中子星或虫洞等致密天体发生振荡时，系统是开放的，引力波会逐渐损失能量并随时间衰减。因此，这些模式被称为准正态模。它们由复频率 $ω = ω_R + i ω_I$ 描述，其中 $ω_R$ 是实部，$ω_I$ 是虚部。实部决定振荡频率，虚部则代表振荡的阻尼率 [44,47]。

虫洞的准正态模先前已在多种背景下得到研究 [6,16,24,35,40,43,45,46,48–50,69]。当我们考察反问题——即由准正态模的知识确定虫洞形状——时，会出现一个有趣的方面 [49,69]。（不过在黑洞中，一族有效势可以产生相同的准正态模谱 [23]。）对于对称的 Ellis-Bronnikov 虫洞，准正态模已被用于重构喉部附近的度规，作为一个具体例子 [49]。一般 Ellis-Bronnikov 虫洞族的准正态模现已得到完整研究 [10,16,43,45]。标量、轴向与径向扰动的系统分析首先完成 [16]，而极向扰动的完整模式集合则是最近给出的 [10]。

在本章中，我们推导 Ellis-Bronnikov 虫洞的完整准正态模集合。第 2 节介绍 Ellis-Bronnikov 虫洞的概念。第 3 节将标量扰动作为玩具模型进行考察，并解释确定准正态模的理论与数值计算。随后在第 4 节中，我们将同样的方法应用于完整的度规与标量扰动，并探讨模式的谱。最后在第 5 节中给出结论。

== 2　Ellis-Bronnikov 虫洞时空

=== 2.1　引言

广义相对论中静态球对称情形下真空 Einstein 方程的解 [29] 导致 Einstein-Rosen 桥的形成。它表示一个不可穿越的虫洞。Morris 与 Thorne [54] 全面讨论了幽灵场——或者更一般地，某种违反经典广义相对论能量条件的非常规物质——的必要性。此外，他们还探索了利用虫洞进行快速星际旅行的想法，另见 [5,68]。Ellis [30,31] 与 Bronnikov [21] 独立推导出了可穿越的虫洞解。然而，获得这样的可穿越虫洞需要利用一种被称为幽灵场的非常规标量场。在本文中，我们称它们为 Ellis-Bronnikov 虫洞，或简称为 E-B 虫洞。

=== 2.2　Ellis-Bronnikov 虫洞度规

将无质量、最小耦合的幽灵场 $φ$ 加入 Einstein-Hilbert 作用量，我们考虑作用量

#eqn("1", $ S = frac(1, 16π G) ∫ d^4 x sqrt(-g) (R + 2 nabla_mu φ nabla^mu φ) . $)

通过变分作用量可得到耦合运动方程组，

#eqn("2", $ R_(μ ν) = -2 partial_mu φ partial_nu φ , $)
#eqn("3", $ nabla_mu nabla^mu φ = 0 . $)

静态球对称 E-B 虫洞可表示为

#eqn("4", $ φ = φ^((b))(r) = frac(Q, r_0) (tan^(-1)(r/r_0) - frac(π, 2)) , $)
#eqn("5", $ d s^2 = g_((μ ν))^((b)) d x^mu d x^nu = -e^f d t^2 + frac(1, e^f) d r^2 + (r^2 + r_0^2) (d θ^2 + sin^2 θ d phi.alt^2) , $)

其中

#eqn("6", $ f = frac(C, r_0) (tan^(-1)(r/r_0) - frac(π, 2)) , $)

而 $Q$、$r_0$ 与 $C$ 是下文将讨论的常数，满足

#eqn("7", $ 4 Q^2 = C^2 + 4 r_0^2 . $)

上标 $(b)$ 表明这些是将在扰动展开中采用的背景解。

若考察渐近行为，当 $r arrow.r +oo$ 时，度规函数 $f$ 趋于零，$f arrow.r 0$，度规渐近趋向 Minkowski 时空。另一方面，当 $r arrow.r -oo$ 时，我们需要作坐标变换才能趋近 Minkowski 时空：

#eqn("8", $ overline(t) = e^(-frac(C π, 2 r_0)) t , quad overline(r) = e^(frac(C π, 2 r_0)) r , quad overline(r)_0 = e^(frac(C π, 2 r_0)) r_0 . $)

在该时空中，两个渐近平坦区域由喉部相连，在喉部处圆周半径 $R(r)$

#eqn("9", $ R^2(r) = e^(-f) (r^2 + r_0^2) $)

取极小值。

常数 $Q$ 表示幽灵场的荷，而常数 $C$ 决定虫洞的质量，由 $r$ 趋于无穷时的渐近平坦区域给出。其定义为

#eqn("10", $ C = 2 M . $)

常数 $C$ 也是虫洞对称性的量度。当 $C = 0$ 时，虫洞无质量，并且在考虑关于 $r = 0$ 的反射即变换 $r arrow.r -r$ 时，关于喉部对称。另一方面，当 $C != 0$ 时，虫洞获得质量并失去对称性。此时虫洞的喉部位于 $r < 0$ 区域或 $r > 0$ 区域。此外，当 $C$ 为正和为负时，解之间存在对称关系：

#eqn("11", $ f(r, C) = f(-r, -C) - frac(π C, r_0) , $)
#eqn("12", $ φ(r, C) = -φ(-r, -C) - frac(π Q, r_0) . $)

上述解现在被用作微扰理论中的背景解。微扰理论是一种数学技巧，用于研究广义相对论中相对已知解的微小偏离行为。在广义相对论中，准正态模是自由振荡的黑洞、虫洞或其他致密天体的特征模式。

为了用微扰理论计算准正态模，我们首先从已知度规解（例如 Schwarzschild 度规或 E-B 度规）出发，然后通过添加微小涨落来扰动度规。通过研究扰动的渐近行为，可以确定准正态模。

== 3　标量扰动

=== 3.1　理论设置

在进入 E-B 虫洞的完整扰动集合之前，先考虑一个更简单的问题是有启发性的。因此这里只研究幽灵场 $φ$ 的扰动 $ψ$：

#eqn("13", $ φ = φ^((b)) + ψ , $)

其中上标 $(b)$ 表示背景场，定义在 E-B 虫洞背景上。于是我们假设度规不受扰动。这样 $ψ$ 被视为一个“测试”标量场，其振幅很小，因此可以忽略它对度规的反作用。

标量场方程的变分给出

#eqn("14", $ δ φ = nabla_mu nabla^mu ψ = 0 . $)

因此我们需要计算

#eqn("15", $ nabla_mu nabla^mu ψ = 0 , $)

其中 $ψ = ψ(t, r, θ, φ)$ 很小，$nabla^mu$ 是协变导数算符，$nabla_mu nabla^mu$ 是 d'Alembert 算符，即

#eqn("16", $ nabla_mu nabla^mu ψ = frac(1, sqrt(-g)) partial_mu (sqrt(-g) partial^mu ψ) = 0 . $)

由于背景是球对称的，我们对标量场的扰动 $ψ$ 采用球谐分解（$m = 0$），得到

#eqn("17", $ ψ(t, r) = sum_l ∫ d ω e^(-i ω t) u_l(r) P_l(cos θ) . $)

对于给定的 $l$ 与 $ω$ 值，标量场扰动的 Laplace 算符变为

#eqn("18", $ u'' = - frac(2 r, r^2 + r_0^2) u' + (frac(l(l+1), r^2 + r_0^2) - ω^2 e^(-2 f)) u . $)

#figimg("1", [标量扰动的有效势 $V_l^"scalar"(r)$ 随径向坐标 $r$ 的变化，取 $C = 0, 0.1, 0.25, 0.5, 1$（$l = 0$，$r_0 = 1$）。], "figures/ch1_fig1.png", width: 64%)

通过定义

#eqn("19", $ u(r) = A(r) Z(r^*) $)

其中

#eqn("20", $ A(r) = frac(e^(f/2), sqrt(r^2 + r_0^2)) $)

并采用乌龟坐标 $r^*$

#eqn("21", $ frac(d r^*, d r) = e^(-f) , $)

我们可以把式 (18) 改写为二阶 Schrödinger 型方程：

#eqn("22", $ frac(d^2 Z, d r_(*)^2) + (ω^2 - V_l^"scalar"(r)) Z = 0 , $)

其有效势为

#eqn("23", $ V_l^"scalar"(r) = e^(2 f) (frac(l(l+1) + 1, r_0^2 + r^2) - frac((2 r - C)^2, 4 (r^2 + r_0^2)^2)) . $)

图 1 展示了 $C = 0, 0.1, 0.25, 0.5, 1$ 时的有效势 $V_l^"scalar"(r)$（$r_0 = 1$，$l = 0$）。

=== 3.2　数值方法

为了得到标量扰动的衰减准正态模，我们采用直接积分法。我们求解式 (22) 这一二阶 Schrödinger 型方程，其中标量扰动势由式 (23) 给出（见 [16]）。我们必须施加从无穷远处没有入射波的条件。因此，模式在无穷远处 $r^* arrow.r plus.minus oo$ 是纯出射的：

#eqn("24", $ Z approx e^(plus.minus i ω r^*) , quad r^* arrow.r plus.minus oo . $)

为了数值确定标量扰动的准正态模，我们在特定值 $r_c$ 处将空间分为两个区域。在 $r_c$ 之外（$r > r_c$），我们按照 [22] 中的方法，描述扰动函数 $Z(r)$ 在 $r$ 趋近正无穷时的渐近行为：

#eqn("25", $ r > r_c , quad Z^+(r) = e^(i ω r^*) Z_P(r) . $)

此时，我们得到 $Z_P(r)$ 渐近展开的首项

#eqn("26", $ Z_P(r) = a_0 [1 + frac(i l(l+1), 2 ω) frac(1, r) + (-frac(i C (l^2 + l - 1), 4 ω) - frac(l(l+2)(l^2 - 1), 8 ω^2)) frac(1, r^2) + dots.c ] . $)

这里 $a_0$ 表示任意振幅。在 $r_c$ 区域内（$r < r_c$），我们描述 $r$ 趋近负无穷时的渐近行为：

#eqn("27", $ r < r_c , quad Z^-(r) = e^(-i ω r^*) Z_N(r) , $)

而 $Z_N(r)$ 渐近展开的首项为

#eqn("28", $ Z_N(r) = a_0 [1 - frac(i l(l+1), 2 ω e^(C π \/ r_0)) frac(1, r) + (-frac(i C (l^2 + l - 1), 4 ω e^(C π \/ r_0)) - frac(l(l+2)(l^2 - 1), 8 ω^2 e^(2 C π \/ r_0))) frac(1, r^2) + dots.c ] . $)

对于给定的 $ω$ 值，我们生成满足无穷远处展开的函数 $Z_N(r)$ 与 $Z_P(r)$，并保证 $Z_P(r_c) = Z_N(r_c) = 1$。当匹配条件满足时，准正态模即被确定：

#eqn("29", $ (frac(1, Z^-) frac(d Z^-, d r) - frac(1, Z^+) frac(d Z^+, d r))|_(r = r_c) = 0 . $)

为了在相应边界条件下数值积分这些方程，我们使用 Colsys 程序包 [8]；它是一种常微分方程组配点法，带有误差估计与自适应网格选择。

=== 3.3　谱

现在让我们考察标量扰动的准正态模谱。对应标量幽灵场的准正态模已在文献 [16] 中得到。对于每个 $l$ 值，我们观察到唯一的一组基模。简单地说，这些模式代表稳定的扰动，它们以指数方式随时间一致地衰减。图 2 展示了标量扰动的准正态模谱。

#figimg("2", [标量准正态模：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$），对应多极数 $l = 0, 1, 2, 3, 4$。], "figures/ch1_fig2.png", width: 82%)

观察该图可见，随着虫洞质量增加，频率下降，而虚部增大。此外，当我们增大 $l$ 值时，频率升高，不过虚部保持相对稳定，没有明显变化。

== 4　度规扰动

现在考察包含时空扰动在内的完整扰动情形。我们将看到，分析这一问题的方法与上述仅含标量场的方法相似。然而，由于度规的张量性质，问题变得更加复杂。采用式 (5) 中的度规，我们将度规与幽灵场分解为

#eqn("30", $ g_(μ ν) = g_(μ ν)^((b)) + h_(μ ν) , $)
#eqn("31", $ φ = φ^((b)) + ψ , $)

其中上标 $(b)$ 仍表示背景，并假设扰动很小。含幽灵场源项的 Einstein 方程的变分为

#eqn("32", $ δ R_(μ ν) = -2 δ(partial_mu φ partial_nu φ) , $)

其中

#eqn("33", $ δ R_(μ ν) = frac(1, 2) (nabla^rho nabla_mu h_(rho ν) + nabla^rho nabla_nu h_(rho μ) - nabla_nu nabla_mu h - nabla_lambda nabla^lambda h_(μ ν)) . $)

由标量场方程的变分得到

#eqn("34", $ δ(nabla_mu nabla^mu φ) = nabla_lambda nabla^lambda ψ + frac(1, 2) nabla_lambda h partial^lambda φ^((b)) - nabla^mu h_(μ ν) partial^nu φ^((b)) = 0 . $)

我们将分离式 (32) 与式 (34)。第一步是把扰动分解为四个函数的乘积，其中每个函数只依赖一个坐标。为此，我们对张量也采用广泛使用的球谐函数技术（它对标量与矢量早已为人熟知）。关于球谐函数的全面详尽解释，请参阅 [32]。由于背景度规是球对称的，这样的分解将允许我们分别对各个多极数求解。对于度规扰动，我们考虑非常一般的扰动矩阵。由于背景球对称，只需考虑扰动的轴对称模式（$m = 0$）。非轴对称模式可由轴对称模式计算得到，因为在选取坐标轴时没有偏好。事实上，考虑轴对称模式时可见扰动方程在四个变量 $t$、$r$、$θ$ 与 $phi.alt$ 中均可分离。

专门取 $m = 0$，为简便起见我们使用 Regge-Wheeler 规范 [60]。Regge-Wheeler 规范又称 Regge-Wheeler 坐标系，是一种特殊的坐标选择，由 Tullio Regge 与 John Archibald Wheeler 在研究 Schwarzschild 黑洞稳定性时引入。总之，Regge-Wheeler 规范是一种简化度规扰动分析的坐标选择。它有助于把扰动分离为偶模式与奇模式（相对于宇称变换），从而更便于分析其行为并确定其频率。在接下来的小节中，我们研究多极数 $l$、投影 $m = 0$ 的奇波与偶波的标准形式扰动。

=== 4.1　轴向扰动

==== 4.1.1　理论设置

采用 Regge-Wheeler 规范 [60]，多极数 $l$、投影 $m = 0$ 的奇波（即轴向扰动）的度规标准形式为

#eqn("35", $ h_(μ ν)^"axial"(t, r, θ, φ) = sum_l ∫ d ω e^(-i ω t) mat(delim: "[", 0, 0, 0, h_0 S(θ); 0, 0, 0, h_1 S(θ); 0, 0, 0, 0; h_0 S(θ), h_1 S(θ), 0, 0) , $)

其中 $S(θ)$ 为

#eqn("36", $ S(θ) = e^(i m phi.alt) sin(θ) partial_θ P_l(cos(θ)) = -(l+1) cos(θ) P_(l+1)(cos θ) - P'_(l+1)(cos θ) . $)

由 Einstein 方程我们得到一个二阶方程（$δ R_(t phi.alt)$）与两个非平凡的一阶方程（$δ R_(r phi.alt)$ 与 $δ R_(θ phi.alt)$），其余方程显然为零。由两个一阶方程可得到扰动函数一阶导数的方程：

#eqn("37", $ frac(d h_0(r), d r) = frac(C - 2 r, r^2 + r_0^2) h_0(r) + i (frac((l-1)(l+2) e^(2 f), ω (r^2 + r_0^2)) - ω) h_1(r) , $)
#eqn("38", $ frac(d h_1(r), d r) = -i ω e^(2 f) h_0(r) - frac(2 C, r^2 + r_0^2) h_1(r) , $)

它们与二阶方程一致。随后我们把系统约化为 $h_1(r)$ 的二阶方程，并通过定义

#eqn("39", $ h_1(r) = Z e^(-frac(3 f, 2)) (r^2 + r_0^2)^(1\/2) $)

以及采用乌龟坐标 $r^*$

#eqn("40", $ frac(d r^*, d r) = e^(-f) $)

得到 Schrödinger 型主方程

#eqn("41", $ frac(d^2 Z, d r_(*)^2) + (ω^2 - V(r)) Z = 0 $)

其有效势为

#eqn("42", $ V^"axial"(r) = e^(2 f(r)) (frac(l(l+1) - 3, r_0^2 + r^2) + frac(3 (2 r - C)^2, 4 (r^2 + r_0^2)^2)) . $)

图 3 展示了 $C = 0, 0.1, 0.25, 0.5, 1$ 时的有效势 $V_l^"axial"(r)$（$r_0 = 1$，$l = 2$）。

#figimg("3", [轴向扰动的有效势 $V_l^"axial"(r)$ 随径向坐标 $r$ 的变化，取 $C = 0, 0.1, 0.25, 0.5, 1$（$l = 2$，$r_0 = 1$）。], "figures/ch1_fig3.png", width: 64%)

==== 4.1.2　数值方法

化简后，我们只剩下一个二阶方程。为了计算轴向扰动的衰减准正态模，我们采用先前用于标量扰动的相同方法，如第 3.2 节所述。唯一的区别在于函数的修改，其渐近展开为

#eqn("43", $ Z_P(r) = a_0 [1 + frac(i l(l+1), 2 ω) frac(1, r) + (-frac(i C (l^2 + l + 3), 4 ω) - frac(l(l+2)(l^2 - 1), 8 ω^2)) frac(1, r^2) + dots.c ] $)
#eqn("44", $ Z_N(r) = a_0 [1 - frac(i l(l+1), 2 ω e^(C π \/ r_0)) frac(1, r) + (-frac(i C (l^2 + l + 3), 4 ω e^(C π \/ r_0)) - frac(l(l+2)(l^2 - 1), 8 ω^2 e^(2 C π \/ r_0))) frac(1, r^2) + dots.c ] . $)

同样，当以下匹配条件满足时，准正态模即被确定：

#eqn("45", $ (frac(1, Z^-) frac(d Z^-, d r) - frac(1, Z^+) frac(d Z^+, d r))|_(r = r_c) = 0 . $)

==== 4.1.3　谱

现在让我们把注意力转向轴向扰动的准正态模谱。对应轴向扰动的准正态模已在文献 [16] 中计算。与先前的标量扰动情形类似，这些模式代表稳定一致的扰动，它们以指数衰减方式随时间逐渐消失。轴向扰动基模准正态模的谱见图 4。如图所示，我们观察到，随着质量增加，模式的频率与虚部都增大。此外，增大 $l$ 值时，频率也增大，而虚部减小。

#figimg("4", [轴向准正态模：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$），对应多极数 $l = 2, 3, 4$。], "figures/ch1_fig4.png", width: 82%)

=== 4.2　极向扰动

采用 Regge-Wheeler 规范 [60]，多极数 $l$、投影 $m = 0$ 的偶波（即极向扰动）的度规标准形式为

#eqn("46", $ h_(μ ν)^"pol"(t, r, θ, φ) &= sum_l ∫ d ω e^(-i ω t) P_l(cos θ) times \
  &quad mat(delim: "[", e^f(r) H_0^l(r), H_1^l(r), 0, 0; H_1^l(r), e^(-f(r)) H_2^l(r), 0, 0; 0, 0, e^(-f(r)) (r^2 + r_0^2) K^l(r), 0; 0, 0, 0, e^(-f(r)) (r^2 + r_0^2) sin^2 θ K^l(r)) . $)

同样，我们对标量场的扰动 $ψ$ 采用球谐分解（$m = 0$）：

#eqn("47", $ ψ(t, r) = sum_l ∫ d ω e^(-i ω t) u_l(r) P_l(cos θ) . $)

幽灵场扰动的 Laplace 算符于是变为

#eqn("48", $ nabla_mu nabla^mu ψ = [frac(u_l(r), e^f(r)) ω^2 + e^f(r) (partial_r^2 u_l(r) + frac(2 r, r^2 + a^2) partial_r u_l(r) - frac(l(l+1), r^2 + r_0^2) u_l(r))] times e^(-i ω t) P_l(cos θ) . $)

我们通过省略度规与标量场扰动函数的指标 $l$ 来简化记号。标量、矢量与张量球谐函数分别对 $l >= 0$、$l >= 1$ 与 $l >= 2$ 定义。在接下来的小节中，我们将分别考察单极（$l = 0$）与偶极（$l = 1$）情形。这里我们从最一般的情形 $l >= 2$ 开始。在这种情况下，必须分析虫洞有质量与无质量两类情形。对于每一部分，我们先研究理论设置，然后处理数值方法。

==== 4.2.1　$l >= 2$ 且 $C != 0$ 的理论设置

我们研究式 (32)，得到七个非平凡方程：$δ R_(t t)$、$δ R_(t r)$、$δ R_(t θ)$（$δ R_(t phi.alt)$）、$δ R_(r r)$、$δ R_(r θ)$（$δ R_(r phi.alt)$）、$δ R_(θ θ)$ 与 $δ R_(phi.alt phi.alt)$。把从 $δ R_(θ θ)$ 提取的 $K'$ 代入 $δ R_(phi.alt phi.alt)$，得到等式

#eqn("49", $ H_2 = H_0 . $)

然后在其余六个方程中消去 $H_2$，得到

#eqn("50", $ δ R_(t t) &= [-frac(e^(2 f), 2) H_0'' - frac(e^(2 f) (C + 2 r), 2 (r^2 + r_0^2)) H_0' \
  &quad + (frac(l(l+1) e^(2 f), 2 (r^2 + r_0^2)) + frac(ω^2, 2)) H_0 + i ω e^(2 f) (-H_1' + frac(C - 4 r, 2 (r^2 + r_0^2)) H_1) \
  &quad + frac(C e^(2 f), 2 (r^2 + r_0^2)) K + ω^2 K] e^(-i ω t) P_l(cos θ) = 0 , $)

#eqn("51", $ δ R_(t r) &= [-i ω (frac(C - 2 r, 2 (r^2 + r_0^2)) H_0 + frac(C - r, r^2 + r_0^2) K - K') + frac(l(l+1) e^(2 f), 2 (r^2 + r_0^2)) H_1] e^(-i ω t) P_l(cos θ) \
  &= 2 i ω e^(-i ω t) u(r) P_l(cos θ) partial_r φ^((b)) , $)

#eqn("52", $ δ R_(t θ) = frac(1, 2) [i ω (H_0 + K) + e^(2 f) (frac(C, r^2 + r_0^2) H_1 + H_1')] e^(-i ω t) partial_θ P_l(cos θ) = 0 , $)

#eqn("53", $ δ R_(r r) &= frac(1, 2) [(frac(l(l+1), r^2 + r_0^2) - ω^2 e^(-2 f)) H_0 + frac(C + 2 r, r^2 + r_0^2) H_0' + H_0'' \
  &quad + i ω e^(f) (frac(C, 2 (r^2 + r_0^2)) H_1 + frac(C - 4 r, 2 (r^2 + r_0^2)) K' + K')] e^(-i ω t) P_l(cos θ) \
  &= -4 e^(-i ω t) partial_r u(r) P_l(cos θ) partial_r φ^((b)) , $)

#eqn("54", $ δ R_(r θ) &= frac(1, 2) [frac(C, r^2 + r_0^2) H_0 + H_0' + ω e^(-f) H_1 - K'] e^(-i ω t) partial_θ P_l(cos θ) \
  &= -2 e^(-i ω t) u(r) partial_θ P_l(cos θ) partial_r φ^((b)) , $)

以及

#eqn("55", $ δ R_(θ θ) &= [H_0 - frac(C - 2 r, 2) H_0' + frac(i ω, 2) (C - 2 r) e^(-f) H_1 \
  &quad + frac(1, 2) ((l-1)(l+2) - ω^2 (r^2 + r_0^2) e^(-2 f)) K + frac(1, 2) (C - 4 r) K' - frac(1, 2) (r^2 + r_0^2) K''] e^(-i ω t) P_l(cos θ) = 0 . $)

式 (51)、(52) 与 (54) 是一阶的。由式 (51)（$δ R_(t r)$）计算 $K'(r)$，由式 (52)（$δ R_(t θ)$）计算 $H_1'(r)$，并在把 $K'(r)$ 代入后两式后由式 (54)（$δ R_(r θ)$）计算 $H_0'(r)$。这给出

#eqn("56", $ K' = frac(1, r^2 + r_0^2) [-frac(C - 2 r, 2) H_0 + frac(i l(l+1), 2 ω) e^f H_1 + (C - r) K + (C^2 + 4 r_0^2) u(r)] , $)

#eqn("57", $ H_1' = -i ω e^(-f) (H_0 + K) - frac(C, r^2 + r_0^2) H_1 , $)

#eqn("58", $ H_0' = frac(1, r^2 + r_0^2) [frac(2 r - 3 C, 2) H_0' + (frac(i l(l+1) f, 2) - frac(ω (r^2 + r_0^2) e^(-f), 2 ω)) e^f H_1 + (C - r) K - (C^2 + 4 r_0^2) u(r)] . $)

把已经从 $δ R_(θ θ)$ 提取的 $K'(r)$、从 $δ R_(t t)$ 提取的 $H_0''(r)$ 以及度规函数的一阶导数一起代入 $δ R_(r r)$，得到代数关系

#eqn("59", $ &(C^2 + 4 r_0^2) [frac(2 u, r^2 + r_0^2) - frac(u' (C - 4 r), r^2 + r_0^2) + frac(2 (l-1)(l+2), r^2 + r_0^2) - frac(3 C (C - 2 r), (r^2 + r_0^2)^2) H_0] \
  &quad + i [frac(2 ω (C - 2 r), r^2 + r_0^2) e^(-f) + frac(l(l+1) C, ω (r^2 + r_0^2)) e^f] H_1 \
  &quad + [2 ω^2 e^(-2 f) - frac((l-1)(l+2), r^2 + r_0^2) + frac(C(C - r), (r^2 + r_0^2)^2)] K = 0 . $)

考虑到我们从该代数关系解出 $u'$，最终得到关于四个变量的四个一阶方程。随后我们用 $u$ 及其导数表示三个度规扰动函数 $H_0$、$H_1$ 与 $K$。这意味着，如果我们令 $u(r) = 0$（关闭标量场的扰动），度规扰动也会消失，表明度规扰动与幽灵场扰动是耦合的。因此一般而言，我们不能把幽灵场扰动与度规扰动解耦。

==== 4.2.2　$l >= 2$ 且 $C != 0$ 的数值方法

与之前一样，我们需要研究无穷远处的扰动函数，并在渐近平坦假设下得到级数展开。采用乌龟坐标 $r^*$

#eqn("60", $ frac(d r^*, d r) = e^(-f) $)

$r arrow.r +oo$ 时的展开变为

#eqn("61", $ u(r) = e^(i ω r^*) (frac(u_1, r) + frac(u_2, r^2) + frac(u_3, r^3) + dots.c) , $)
#eqn("62", $ H_0(r) = e^(i ω r^*) [i ω K_0 r + frac((3 i C ω - (l+2)(l-1)), 2) K_0 + dots.c] , $)
#eqn("63", $ H_1(r) = e^(i ω r^*) [-i ω K_0 r - frac((3 i C ω - (l+2)(l-1)), 2) K_0 + dots.c] , $)
#eqn("64", $ K(r) = e^(i ω r^*) [K_0 - frac(ω^2 (C^2 + 4 r_0^2) + 6 i C ω - l^4 - 2 l^3 + l^2 + 2 l, 8 ω^2 r^2) K_0 + dots.c] , $)

其中 $u_1 = A_s^+$ 与 $K_0 = A_g^+$ 是自由振幅，$u_2$ 与 $u_3$ 由 $u_1$ 给出：

#eqn("65", $ u_2 = frac(1, 4 ω) [(C^2 + 4 r_0^2) K_0 - 2 u_1 (C ω + 2 i l(l+1))] , $)
#eqn("66", $ u_3 &= frac(1, 8 ω^2) [ω^2 (C^2 - 4 r_0^2) - 2 i ω C (2 l^2 + 2 l - 1) - l^4 - 2 l^3 + l^2 + 2 l] u_1 \
  &quad + i ω C (C^2 + 4 r_0^2) (l+2)(l-1) K_0 . $)

对于 $r arrow.r -oo$，展开变为

#eqn("67", $ overline(u)(r) = e^(-i ω r^*) (frac(overline(u)_1, r) + frac(overline(u)_2, r^2) + frac(overline(u)_3, r^3) + dots.c) , $)
#eqn("68", $ overline(H)_0(r) = e^(-i ω r^*) [-i ω r e^(C π \/ r_0) overline(K)_0 - frac(3 i C ω e^(C π \/ r_0) + (l+2)(l-1), 2) overline(K)_0 + dots.c] , $)
#eqn("69", $ overline(H)_1(r) = e^(-i ω r^*) [-i ω r e^(C π \/ r_0) overline(K)_0 - frac(3 i C ω e^(C π \/ r_0) + (l+2)(l-1), 2) overline(K)_0 + dots.c] , $)
#eqn("70", $ overline(K)(r) = e^(-i ω r^*) [overline(K)_0 - frac(ω^2 (C^2 + 4 r_0^2) - 6 i C ω e^(-C π \/ r_0), 8 ω^2 r^2) overline(K)_0 - frac((l^4 + 2 l^3 - l^2 - 2 l) e^(-2 C π \/ r_0), 8 ω^2 r^2) overline(K)_0 + dots.c] , $)

其中同样 $overline(u)_1 = A_s^-$ 与 $overline(K)_0 = A_g^-$ 是自由振幅，$overline(u)_2$ 与 $overline(u)_3$ 由 $overline(u)_1$ 给出：

#eqn("71", $ overline(u)_2 = frac(1, 4 ω) [(C^2 + 4 r_0^2) overline(K)_0 - 2 overline(u)_1 (C ω - i l(l+1) e^(-C π \/ r_0))] , $)
#eqn("72", $ overline(u)_3 &= frac(1, 8 ω^2) [ω^2 (C^2 - 4 r_0^2) + 2 i ω e^(-C π \/ r_0) C (2 l^2 + 2 l - 1) \
  &quad - (l^4 + 2 l^3 - l^2 - 2 l) e^(-2 C π \/ r_0)] overline(u)_1 + i ω e^(-C π \/ r_0) C (C^2 + 4 r_0^2) (l+2)(l-1) overline(K)_0 . $)

为了数值计算 $l >= 2$ 的准正态模，我们把方程组 (56)–(59) 改写为关于 $u$ 的二阶常微分方程（ODE），它耦合到关于度规函数 $H_1$ 与 $K$ 的两个一阶 ODE（其他扰动函数随后由这三个函数代数算出）。我们把这组方程表示为

#eqn("73", $ frac(d, d r) bold(Z) + bold(M) bold(Z) = 0 . $)

这里 $bold(Z)$ 是分量 $u$、$u'$、$H_1$ 与 $K$ 构成的列向量，矩阵 $bold(M)$ 包含扰动函数与背景函数之间的耦合：

#eqn("74", $ overline(bold(M)) = mat(delim: "[", u^((I)) & u^((II)) & u^((I)) & u^((II)); u'^((I)) & u'^((II)) & u'^((I)) & u'^((II)); H_1^((I)) & H_1^((II)) & H_1^((I)) & H_1^((II)); K^((I)) & K^((II)) & K^((I)) & K^((II))) |_(r = r_c) . $)

与之前一样，为了得到准正态模，我们需要在边界条件下求解耦合方程组 (73)；同样，从无穷远处没有入射波，所有模式在无穷远处 $r^* arrow.r plus.minus oo$ 都是纯出射的（见式 (61)–(64) 与 (67)–(70)），各分量为

#eqn("75", $ Z_i tilde.equiv cases(e^(i ω r^*), & r arrow.r +oo , e^(-i ω r^*), & r arrow.r -oo) . $)

与之前一样，我们在某值 $r_c$ 处把空间分为两个区域。在 $r > r_c$ 区域，$r arrow.r +oo$ 的渐近行为为 [23]

#eqn("76", $ r > r_c , quad Z_i^+(r) = e^(i ω r^*) Z_i^P(r) , $)

而在 $r < r_c$ 区域，$r arrow.r -oo$ 的渐近行为为

#eqn("77", $ r < r_c , quad Z_i^-(r) = e^(-i ω r^*) Z_i^N(r) . $)

对于选定的 $ω$ 值，我们现在为函数 $Z_i^N(r)$ 与 $Z_i^P(r)$ 生成独立解。然后在 $r = r_c$ 处匹配这些函数并计算函数的导数。当一区域中两个独立解的线性组合与另一区域中解的线性组合平滑匹配时，便得到准正态模。

为了把左侧两个不同解 $Z_i^- (I)$ 与 $Z_i^- (II)$ 线性组合，使其与右侧两个不同解 $Z_i^+ (I)$ 与 $Z_i^+ (II)$ 的组合平滑匹配，我们要求在特定点 $r = r_c$ 处矩阵 $overline(bold(M))$ 的行列式为零：

#eqn("78", $ det overline(bold(M)) = 0 . $)

当 $C != 0$ 时，矩阵的行列式在两个不同的 $ω$ 值处变为零。#footnote[我们知道行列式有两个以上的零点，因为还存在虚部更大的激发模，但这里只关注基模。] 其中一个值对应分支 1，另一个属于分支 2。在每个行列式为零的点，都存在唯一的扰动函数线性组合，给出贯穿整个时空的平滑解。对每个 $ω$ 值，矩阵 $overline(bold(M))$ 的核维数为一。

为了在相应边界条件下数值积分这些方程，我们再次使用 Colsys 程序包 [8]。

==== 4.2.3　$l >= 2$ 且 $C = 0$ 的理论设置

在无质量的情形下，一阶方程简化为

#eqn("79", $ K' = frac(1, 2 ω (r^2 + r_0^2)) [i l (l+1) H_1 - 2 ω (r K - r H_0 - 2 r_0 u)] , $)
#eqn("80", $ H_0' = frac(1, 2 ω (r^2 + r_0^2)) [(-2 i ω^2 (r^2 + r_0^2) + i l (l+1)) H_1 - 2 ω (r K - r H_0 + 2 r_0 u)] , $)
#eqn("81", $ H_1' = -i ω (H_0 + K) , $)
#eqn("82", $ u' = -frac(1, 4 r_0) [(2 ω^2 (r^2 + r_0^2) + (l+2)(l-1)) K + (l+2)(l-1) H_0 - 2 i ω r H_1 - frac(2 r, r_0^2 + r^2) u] . $)

对于 $C = 0$，渐近展开保持不变。

我们计算式 (82) 的导数，得到关于标量扰动的解耦方程：

#eqn("83", $ u'' = -frac(2 r, r_0^2 + r^2) u' - frac(1, (r_0^2 + r^2)^2) [(r_0^4 ω^2 + 2 r_0^2 ω^2 - l^2 - l + 4) r_0^2 + (r^2 ω^2 - l^2 - l) r^2] u . $)

因此我们可以独立于度规扰动求解该方程，其非平凡解为

#eqn("84", $ u(r) &= frac(C_1 r, r_0^2 + r^2) "HeunC"(0, 1/2, -2, -frac(r_0^2 ω^2, 4), frac(1, 4) r_0^2 ω^2 - l^2 - l + 5, -frac(r^2, r_0^2)) \
  &quad + frac(C_2, r_0^2 + r^2) "HeunC"(0, -1/2, -2, -frac(r_0^2 ω^2, 4), frac(1, 4) r_0^2 ω^2 - l^2 - l + 5, -frac(r^2, r_0^2)) , $)

其中 $"HeunC"$ 是合流 Heun 函数，$C_1$ 与 $C_2$ 为常数。

另一方面，我们得到时空扰动 $H_1$ 的二阶方程：

#eqn("85", $ H_1'' &= frac(8 i ω r_0 r u' + 16 i ω r_0 r^2 u \/ (r^2 + r_0^2) - 2 r ω^2 (r^2 + r_0^2) H_1, l^2 + l - 2 - (r^2 + r_0^2) ω^2 (r^2 + r_0^2)) \
  &quad + [(r^2 + r_0^2) ω^4 + (6 r^2 + 2 r_0^2 - 2 (r^2 + r_0^2) l(l+1)) ω^2 \
  &quad + l^4 + 2 l^3 - l^2 - 2 l] H_1 times (l^2 + l - 2 - (r^2 + r_0^2) ω^2 (r^2 + r_0^2))^(-1) . $)

我们可以用单个主方程来表示上述扰动方程，它与支配轴向扰动的主方程一致。需要强调的是，如果我们如下用主变量 $Z(r)$ 描述标量扰动：

#eqn("86", $ u = frac(1, sqrt(r^2 + r_0^2)) Z(r) , $)

那么式 (83) 可写成 Schrödinger 型方程

#eqn("87", $ frac(d^2 Z(r), d r^2) + (ω^2 - V(r)) Z(r) = 0 , $)

其有效势为

#eqn("88", $ V_(C=0)^"polar"(r) = frac(l(l+1), r^2 + r_0^2) - frac(3 r_0^2, (r^2 + r_0^2)^2) . $)

注意当 $C = 0$ 时，乌龟坐标（式 (21)）$r^*$ 与 $r$ 本身重合。并且，当 $C = 0$ 时，该势与轴向势式 (42) 相同。

此外，还可以把时空扰动方程 (85) 重新表述为相同的主方程。不过变换过程更为复杂。为此，我们引入如下定义：

#eqn("89", $ H_1(r) = A(r) hat(Z)(r) , $)
#eqn("90", $ u(r) = B(r) hat(Z)(r) , $)

其中 $hat(Z)(r)$ 是新的主变量，而 $A(r)$ 与 $B(r)$ 定义如下：

#eqn("91", $ A(r) &= frac((r^2 + r_0^2)^((3 - sqrt(3))\/2), l^2 + l - 2 - ω^2 (r^2 + r_0^2)) times [ \
  &quad D_1 r^3 "HeunG"(-r_0 ω sqrt(β), -frac(r_0^2 ω^2 β, 2), frac(5 + sqrt(3), 2), \
  &quad quad frac(5, 2) + frac(sqrt(149), 4) + sqrt(3), sqrt(3) + frac(5, 4) - frac(sqrt(149), 4), 5/2, 0, β ω^2 r^2) \
  &quad + D_2 "HeunG"(-r_0 ω sqrt(β), -frac(r_0^2 ω^2 β, 2), frac(3 sqrt(3), 2) - 1/2 + sqrt(3), \
  &quad quad -1/2 + frac(sqrt(149), 4) + sqrt(3), sqrt(3) - 1/2 - frac(sqrt(149), 4), -1/2, 0, β ω^2 r^2)] , $)
#eqn("92", $ B(r) = -frac(i ω (r_0^2 + r^2), 4 r_0) A - frac(i (r_0^2 + r^2) (l^2 + l - 2 - ω^2 (r_0^2 + r^2)), 4 r_0 r ω) A' . $)

此时有 $β^(-1) = l^2 + l - 1 - r_0^2 ω^2$，函数 $"HeunG"$ 对应一般 Heun 函数。$D_1$ 与 $D_2$ 表示两个任意常数。可以证明，考虑 $hat(Z)(r)$ 时，式 (85) 约化为式 (41)，从而得到与轴向扰动相同的势。正如我们将在后续分析中明确展示的，这意味着 $C = 0$ 虫洞的极向准正态模谱与轴向谱完全一致。

==== 4.2.4　$l >= 2$、$C = 0$ 的数值方法与等谱性

这一部分的数值方法与第 4.2.2 节所讨论的完全相同。但在 $C$ 趋近于零的极限下，会出现一个显著现象：方程的行列式在特定 $ω$ 值处呈现唯一的二重零点。于是，在该本征频率处，可以找出两个不同的扰动函数线性组合，它们生成扰动方程的独立平滑解。这表现为矩阵 $overline(bold(M))$ 的核维数为二。

==== 4.2.5　谱

对于 $l >= 2$ 的值，我们遇到两个不同的模式族，例如文献 [15] 中所讨论的。对于黑洞，这些模式可分类为：引力主导模，主要受引力扰动影响，其主导振幅记为 $A_g^(plus.minus)$；以及标量主导模，其特征是主导振幅记为 $A_s^(plus.minus)$。在当前背景下，很难对这两个族作出明确区分。因此，对于给定的 $l$ 值，我们称它们为分支 1 与分支 2，主要关注基态分支。不过，如果考虑更大的虫洞质量，这种分类或许会出现，因为在该极限下，虫洞模式预计会趋近于 Schwarzschild 黑洞的模式，如文献 [16] 所讨论。

我们首先得到极向四极（$l = 2$）模式的两个基态分支。图 5 展示了这两个主要的 $l = 2$ 分支。左图说明标度频率 $ω_R r_0$ 与标度质量 $M/r_0$ 之间的关系，右图则展示标度衰减率 $ω_I r_0$ 与标度质量的关系。值得一提的是，由于无质量情形下本征值 $ω$ 的简并，两个分支恰在 $M = 0$ 处相交。然而，随着我们离开该交点，两个分支的频率与衰减率表现出显著差异。

#figimg("5", [极向 $l = 2$ 准正态模：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig5.png", width: 82%)

图 6 展示 $l = 3$ 的极向模式，而图 7 展示 $l = 4$ 的极向模式。这里我们再次观察到两个分支在无质量情形下相交。然而，离开这些交点后，两个分支的频率 $ω_R$ 在 $l = 3$ 时趋于接近，在 $l = 4$ 时甚至比四极情形更接近。此外，与四极模式相比，较高 $l$ 值的衰减率表现出更平滑的行为。

#figimg("6", [极向 $l = 3$ 准正态模：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig6.png", width: 82%)
#figimg("7", [极向 $l = 4$ 准正态模：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig7.png", width: 82%)

为了便于对不同 $l$ 值进行综合比较，我们在图 8 中汇总了 $l = 2$、$l = 3$ 与 $l = 4$ 的分支。左图显示频率随 $l$ 增大而一致上升的趋势。在右图中，我们观察到衰减率随 $l$ 增大总体上升的模式。然而需要注意的是，不同 $l$ 的分支彼此交织。对于显著正的质量，分支 1 的衰减率随 $l$ 增大而升高，且仍低于分支 2 的衰减率，其中 $l = 4$ 的衰减率小于 $l = 3$。相反，对于显著负的质量，分支 2 的衰减率随 $l$ 增大而升高，且仍小于分支 1 的衰减率，其中 $l = 4$ 的衰减率同样小于 $l = 3$。此外值得注意的是，分支 1 在 $l = 3$ 与 $l = 4$ 时的衰减率非常相似。

#figimg("8", [极向 $l = 2, 3, 4$ 准正态模的比较：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig8.png", width: 82%)

当把有限质量虫洞解的极向模式与 $l >= 2$ 的轴向模式相比较时，我们发现虫洞模式缺乏等谱性。这意味着模式谱并不相同。然而，在无质量虫洞的情形下，模式表现出简并，导致给定 $l$ 的全部三个基态分支共享相同的本征值。这一行为在图 9 中对 $l = 2, 3, 4$ 清晰可见。$C = 0$ 的等谱性也体现在图 10 中，该图比较了 $l = 2$ 的基态（$n = 0$）极向模式与其第一泛音（$n = 1$）极向模式。（轴向模式的第一泛音尚未得到。）

#figimg("9", [轴向与极向 $l = 2, 3, 4$ 准正态模的比较：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig9.png", width: 84%)
#figimg("10", [基态（$n = 0$）极向 $l = 2$ 准正态模及其第一泛音（$n = 1$）：无量纲频率 $ω_R r_0$（左）与无量纲衰减率 $ω_I r_0$（右）随无量纲质量 $M\/r_0$ 的变化（$r_0 = 1$）。], "figures/ch1_fig10.png", width: 84%)

==== 4.2.6　$l = 1$

完成了最一般的 $l >= 2$ 情形后，我们分别考虑 $l = 1$ 与 $l = 0$ 的情形。从 $l = 1$ 开始，我们注意到三个 Einstein 方程恒为零：

#eqn("93", $ δ R_(t phi.alt) = δ R_(r phi.alt) = δ R_(θ phi.alt) = 0 , $)

并得到以下三个一阶微分方程：

#eqn("94", $ K' &= frac(1, r_0^2 + r^2) [frac(i e^f, ω) H_1 - frac(C - 2 r, 2) H_2 \
  &quad + (C - r) K + (C^2 + 4 r_0^2) u] , $)
#eqn("95", $ H_1' = -frac(C, r^2 + r_0^2) H_1 - i ω e^(-f) (H_2 + K) , $)
#eqn("96", $ H_0' = -frac(C - r, r^2 + r_0^2) H_0 - i (ω e^(-f) - frac(e^f, ω (r^2 + r_0^2))) H_1 - frac(C, 2 (r^2 + r_0^2)) H_2 + frac(C - r, r^2 + r_0^2) K - frac(C^2 + 4 r_0^2, r^2 + r_0^2) u . $)

此外，代数方程如下：

#eqn("97", $ &-frac(C^2 - 3 C r - 2 r_0^2, 2 (r^2 + r_0^2)) H_0 + frac(i, 2) (frac(C, ω (r^2 + r_0^2)^2) + frac(ω (C - 2 r) e^(-f), r^2 + r_0^2)) H_1 \
  &quad - frac(C^2 + 4 r_0^2, 4 (r^2 + r_0^2)) H_2 + (ω^2 e^(-f) + frac(C(C - r), 2 (r^2 + r_0^2)^2)) K \
  &quad + frac(C^2 + 4 r_0^2, r^2 + r_0^2) u + frac(4 r - C, 2 (r^2 + r_0^2)) u' = 0 . $)

这组方程中仍存在规范自由度，使我们能够进一步简化系统。让我们在此探讨两种可能。

#list(
  [通过令 $H_1 = 0$ 固定规范：],
)
若令 $H_1 = 0$，由 $δ R_(t θ)$ 得到

#eqn("98", $ K = -H_2 . $)

剩余的扰动方程给出如下简化的一阶微分方程组：

#eqn("99", $ H_2' = frac((4 r - 3 C) H_2 + 2 (C^2 + 4 r_0^2) u, 2 (r^2 + r_0^2)) , $)
#eqn("100", $ H_0' = frac(1, r^2 + r_0^2) [(r - C) H_0 + frac(2 r - 3 C, 2) H_2 - (C^2 + 4 r_0^2) u] , $)

以及

#eqn("101", $ u' = frac(C^2 - 3 C r - 2 r_0^2, 2 (r^2 + r_0^2) (C^2 + 4 r_0^2)) H_0 + frac(1, C^2 + 4 r_0^2) [ω^2 e^(-f) + frac(r_0^2, r^2 + r_0^2) + frac(3 C^2 - 2 C r, 4 (r^2 + r_0^2))] H_2 + frac(C - 4 r, 2 (r^2 + r_0^2)) u . $)

为了计算准正态模，我们于是剩下三个一阶方程。

#list(
  [通过令 $H_0 + 2 i ω e^(-f) H_1 + H_2 - 2 K' = 0$ 固定规范：],
)
若考虑幽灵场的变化式 (34)，则得到函数 $u$ 的二阶方程

#eqn("102", $ u'' = frac(C^2 + 4 r_0^2, 4 (r^2 + r_0^2)) (H_0 + 2 i ω e^(-f) H_1 + H_2 - 2 K') - (ω^2 e^(-2 f) + frac(2, r^2 + r_0^2)) u - frac(2 r, r^2 + r_0^2) u' . $)

现在若选择规范

#eqn("103", $ H_0 + 2 i ω e^(-f) H_1 + H_2 - 2 K' = 0 , $)

方程便简化为

#eqn("104", $ u'' = -frac(2 r, r^2 + r_0^2) u' + (frac(l(l+1), r^2 + r_0^2) - ω^2 e^(-2 f)) u . $)

注意，该方程与式 (18) 在 E-B 虫洞背景上 $l = 1$ 标量场扰动的情形相同，而标量准正态模正是由后者得到的。

我们通过求解式 (104) 得到 $l = 1$ 的衰减准正态模。与之前一样，我们可以把这些方程改写为二阶 Schrödinger 型方程。由于这与标量部分方程相同，数值方法与标量扰动一节所解释的相同。因此，先前 [16] 得到的标量分支对应于极向 $l = 1$ 准正态模。显然，对于 $l = 1$ 我们只得到一个基模分支。此外，当质量很大时，趋近于相应的 Schwarzschild 标量模式。

==== 4.2.7　$l = 0$

在此情形下，函数 $H_1$ 在 Einstein 方程中没有贡献。因此为简化方程，我们令 $H_1 = 0$。现在重新考察幽灵场的变化式 (34)，得到关于 $u'$ 的方程：

#eqn("105", $ u' = frac(C^2 + 4 r_0^2, 4 (r^2 + r_0^2)) (H_0 + H_2 - 2 K') - ω^2 e^(-2 f) u - frac(2 r, r^2 + r_0^2) u . $)

我们现在选择如下规范条件：

#eqn("106", $ H_0 = 2 K - H_2 . $)

在此规范下，标量场方程与时空扰动解耦：

#eqn("107", $ u' = -ω^2 e^(-2 f) u - frac(2 r, r^2 + r_0^2) u . $)

为得到二阶方程，我们定义

#eqn("108", $ u(r) = A(r) Z(r^*) $)

其中

#eqn("109", $ A(r) = frac(e^(frac(C, 2 r_0) arctan(r/r_0)), sqrt(r^2 + r_0^2)) $)

并采用乌龟坐标 $r^*$

#eqn("110", $ frac(d r^*, d r) = e^(-f) . $)

然后把式 (105) 改写为二阶 Schrödinger 型方程：

#eqn("111", $ frac(d^2 Z, d r_(*)^2) + (ω^2 - V(r)) Z = 0 , $)

其有效势为

#eqn("112", $ V(r) = -frac(C^2 - 4 C r - 4 r_0^2, 4 (r^2 + r_0^2)^2) e^(2 f) , $)

当令 $l = 0$ 时，这与标量扰动的有效势式 (23) 相同。衰减准正态模通过求解式 (107) 得到。因此，该方程的非平凡解给出 $l = 0$ 的标量准正态模谱。

另一方面，时空扰动可以用变量 $K'$ 的二阶微分方程表示：

#eqn("113", $ K'' = -frac((2 C r + 4 r_0^2) K, (r^2 + r_0^2)(C - 2 r)) + frac(2 C K', (r^2 + r_0^2)(C - 2 r)) - ω^2 e^(-2 f) K + frac(4 u (C^2 + 4 r_0^2), (r^2 + r_0^2)(C - 2 r)) . $)

同样，我们把这个方程改写为二阶 Schrödinger 型方程，并在得到无穷远处函数的级数展开后，得到一个基模分支。尽管 $l = 1$ 模式的频率高于 $l = 0$，它们的衰减率变化不大。当质量很大时，趋近于相应的 Schwarzschild 标量模式。

众所周知，E-B 虫洞具有一个不稳定的径向（$l = 0$）模式 [16,26,33,34,63]。对于 $u = 0$ 的解，可以找到这种不稳定模式。通过定义函数 $Z$，

#eqn("114", $ K = frac(C - 2 r, r^2 + r_0^2) e^(frac(C, 2 r_0) arctan(r/r_0)) Z , $)

并采用乌龟坐标 $r^*$（式 (21)），我们把方程改写为 Schrödinger 型方程：

#eqn("115", $ frac(d^2 Z, d r_(*)^2) + (ω^2 - V_r(r)) Z = 0 $)

其有效势 $V_r(r)$ 为

#eqn("116", $ V_r = -frac(e^(2 f), 4 (C - 2 r)^2 (r^2 + r_0^2)) [C^4 - 8 r C^3 + 12 (r^2 - r_0^2) C^2 - 16 r (r^2 - r_0^2) C - 16 r_0^2 (3 r^2 + 2 r_0^2)] . $)

鉴于有效势在 $C = 2 r$ 处呈现奇性，我们考察该奇点附近的行为，得到

#eqn("117", $ V_r(r arrow.r C/2) &= frac((2 C \/ r_0) e^((2 C \/ r_0) tan^(-1)(2 r \/ C) - π/2) + 8 C e^((2 C \/ r_0) tan^(-1)(2 r \/ C) - π/2), (r - C/2)^2) \
  &quad + frac((2 C \/ r_0)^2 e^((2 C \/ r_0) tan^(-1)(2 r \/ C) - π/2), (C^2 + 4 r_0^2)(r - C/2)) + dots.c . $)

当 $r arrow.r +oo$ 时，有效势的展开为

#eqn("118", $ V_r(r arrow.r +oo) = frac(C, r^3) - frac(-7 C^4 + 3 r_0^2, r^4) + dots.c , $)

而当 $r arrow.r -oo$ 时，

#eqn("119", $ V_r(r arrow.r -oo) = frac(e^(-frac(2 π C, r_0)) C, r^3) - frac(e^(-frac(2 π C, r_0)) C^2 + e^(-frac(2 π C, r_0)) (12 C^2 - 48 r_0^2) \/ 16, r^4) + dots.c . $)

对于 $l = 0$，式 (115) 已被用于确定 E-B 虫洞的这一不稳定径向模式 [16]。这种不稳定性的强度随虫洞质量增大而减弱，从而使虫洞更加稳定。然而，只要虫洞质量有限，它仍然保留径向不稳定性。

== 5　结论

总之，本章聚焦于 Ellis-Bronnikov 虫洞线性扰动的研究。引言部分概述了研究主题，强调了研究虫洞扰动的重要性；第 2 章则深入探讨 Ellis-Bronnikov 虫洞度规的细节，提供了对时空结构的全面理解。

随后，我们探讨了 Ellis-Bronnikov 虫洞的扰动，强调了理解各种扰动模式行为的重要性。第 3 章专门讨论标量扰动，给出了理论设置与用于分析的数值方法。所得到的标量准正态模谱揭示了虫洞在标量扰动下行为的宝贵洞见。我们已经证明，在此情形下只有一个基模分支。

在第 4 章中，我们处理了 Ellis-Bronnikov 虫洞的完整扰动集合，从轴向扰动开始。首先描述了用于获得轴向模式的理论框架与数值技术，这些模式对应纯度规模式。所得的轴向准正态模谱提供了关于虫洞在轴向扰动下行为的关键信息。

随后讨论转向极向扰动，其中度规扰动与标量扰动一般是耦合的。这里首先处理了一般情形 $l >= 2$ 且 $C != 0$（有质量虫洞）以及 $l >= 2$ 且 $C = 0$（无质量虫洞），详细讨论了理论设置与数值方法，以及所得的极向准正态模谱。特别地，我们讨论了不同分支的独特特征，并强调了无质量情形 $C = 0$ 下获得的等谱性。观察到的等谱性实际上对应于三重简并，因为对于 $C = 0$，不仅两个极向模式相同，轴向模式也相同。本章最后探讨了 $l = 1$ 与 $l = 0$ 的扰动，我们看到在这些情形下，极向扰动可以视为与标量扰动相同。

#heading(level: 2)[致谢]

感谢 DAAD 的支持，并感谢 Jose Luis Blázquez-Salcedo、Luis Manuel González-Romero、Fech Scen Khoo、Jutta Kunz 与 Francisco Navarro-Lérida 的合作与讨论。

== 参考文献

#reflist[
#refitem(1, [B.P. Abbott et al. [LIGO Scientific and Virgo], Phys. Rev. Lett. 116, 061102 (2016)])
#refitem(2, [B.P. Abbott et al. [LIGO Scientific and Virgo], Phys. Rev. Lett. 119, 161101 (2017)])
#refitem(3, [B.P. Abbott et al., Astrophys. J. Lett. 848, L12 (2017)])
#refitem(4, [F. Abe, Astrophys. J. 725, 787 (2010)])
#refitem(5, [M. Alcubierre, F.S.N. Lobo, Fundam. Theor. Phys. 189 (2017)])
#refitem(6, [S. Aneesh, S. Bose, S. Kar, Phys. Rev. D 97, 124004 (2018)])
#refitem(7, [G. Antoniou, A. Bakopoulos, P. Kanti, B. Kleihaus, J. Kunz, Phys. Rev. D 101, 024033 (2020)])
#refitem(8, [U. Ascher, J. Christiansen, R.D. Russell, Math. Comp. 33, 659 (1979)])
#refitem(9, [B. Azad, F. Loran, A. Mostafazadeh, Eur. Phys. J. C 80, 1097 (2020)])
#refitem(10, [B. Azad, J.L. Blázquez-Salcedo, X.Y. Chew, J. Kunz, D.h. Yeom, Phys. Rev. D 107, 084024 (2023)])
#refitem(11, [C. Bambi, Phys. Rev. D 87, 084039 (2013)])
#refitem(12, [C. Bambi, Phys. Rev. D 87, 107501 (2013)])
#refitem(13, [B.J. Barros, F.S.N. Lobo, Phys. Rev. D 98, 044012 (2018)])
#refitem(14, [E. Berti, V. Cardoso, A.O. Starinets, Class. Quant. Grav. 26, 163001 (2009)])
#refitem(15, [J.L. Blázquez-Salcedo, C.F.B. Macedo, V. Cardoso, V. Ferrari, L. Gualtieri, F.S. Khoo, J. Kunz, P. Pani, Phys. Rev. D 94, 104024 (2016)])
#refitem(16, [J.L. Blázquez-Salcedo, X.Y. Chew, J. Kunz, Phys. Rev. D 98, 044035 (2018)])
#refitem(17, [J.L. Blázquez-Salcedo, C. Knoll, Eur. Phys. J. C 80, 174 (2020)])
#refitem(18, [J.L. Blázquez-Salcedo, C. Knoll, E. Radu, Phys. Rev. Lett. 126, 101102 (2021)])
#refitem(19, [J.L. Blázquez-Salcedo, C. Knoll, E. Radu, Eur. Phys. J. C 82, 533 (2022)])
#refitem(20, [M. Bouhmadi-López, C.Y. Chen, X.Y. Chew, Y.C. Ong, D.h. Yeom, JCAP 10 (2021), 059])
#refitem(21, [K.A. Bronnikov, Acta Phys. Polon. B 4, 251 (1973)])
#refitem(22, [S. Chandrasekhar, S.L. Detweiler, Proc. Roy. Soc. Lond. A 344, 441 (1975)])
#refitem(23, [S. Chandrasekhar, The Mathematical Theory of Black Holes (Clarendon Press, Oxford, 1998)])
#refitem(24, [M.S. Churilova, R.A. Konoplya, A. Zhidenko, Phys. Lett. B 802, 135207 (2020)])
#refitem(25, [J.G. Cramer, R.L. Forward, M.S. Morris, M. Visser, G. Benford, G.A. Landis, Phys. Rev. D 51, 3117 (1995)])
#refitem(26, [F. Cremona, F. Pirotta, L. Pizzocchero, Gen. Rel. Grav. 51, 19 (2019)])
#refitem(27, [E. Deligianni, J. Kunz, P. Nedkova, S. Yazadjiev, R. Zheleva, Phys. Rev. D 104, 024048 (2021)])
#refitem(28, [E. Deligianni, B. Kleihaus, J. Kunz, P. Nedkova, S. Yazadjiev, Phys. Rev. D 104, 064043 (2021)])
#refitem(29, [A. Einstein, N. Rosen, Phys. Rev. 48, 73 (1935)])
#refitem(30, [G.F.R. Ellis, J. Math. Phys. 14, 104–118 (1973)])
#refitem(31, [H.G. Ellis, Gen. Rel. Grav. 10, 105 (1979)])
#refitem(32, [V. Ferrari, L. Gualtieri, P. Pani, General Relativity and its Applications: Black Holes, Compact Stars and Gravitational Waves, 1st edn. (CRC Press, 2020)])
#refitem(33, [J.A. Gonzalez, F.S. Guzman, O. Sarbach, Class. Quant. Grav. 26, 015010 (2009)])
#refitem(34, [J.A. Gonzalez, F.S. Guzman, O. Sarbach, Class. Quant. Grav. 26, 015011 (2009)])
#refitem(35, [P.A. González, E. Papantonopoulos, Á. Rincón, Y. Vásquez, Phys. Rev. D 106, 024050 (2022)])
#refitem(36, [M. Guerrero, G.J. Olmo, D. Rubiera-Garcia, D. Gómez Sáez-Chillón, Phys. Rev. D 105, 084057 (2022)])
#refitem(37, [G. Gyulchev, P. Nedkova, V. Tinchev, S. Yazadjiev, Eur. Phys. J. C 78, 544 (2018)])
#refitem(38, [T. Harko, Z. Kovacs, F.S.N. Lobo, Phys. Rev. D 78, 084005 (2008)])
#refitem(39, [T. Harko, Z. Kovacs, F.S.N. Lobo, Phys. Rev. D 79, 064001 (2009)])
#refitem(40, [K. Jusufi, Gen. Rel. Grav. 53, 87 (2021)])
#refitem(41, [P. Kanti, B. Kleihaus, J. Kunz, Phys. Rev. Lett. 107, 271101 (2011)])
#refitem(42, [P. Kanti, B. Kleihaus, J. Kunz, Phys. Rev. D 85, 044007 (2012)])
#refitem(43, [S.W. Kim, Prog. Theor. Phys. Suppl. 172, 21 (2008)])
#refitem(44, [K.D. Kokkotas, B.G. Schmidt, Living Rev. Rel. 2, 2 (1999)])
#refitem(45, [R.A. Konoplya, C. Molina, Phys. Rev. D 71, 124009 (2005)])
#refitem(46, [R.A. Konoplya, A. Zhidenko, Phys. Rev. D 81, 124036 (2010)])
#refitem(47, [R.A. Konoplya, A. Zhidenko, Rev. Mod. Phys. 83, 793 (2011)])
#refitem(48, [R.A. Konoplya, A. Zhidenko, JCAP 1612, 043 (2016)])
#refitem(49, [R.A. Konoplya, Phys. Lett. B 784, 43 (2018)])
#refitem(50, [R.A. Konoplya, A.F. Zinhailo, Z. Stuchlík, Phys. Rev. D 99, 124042 (2019)])
#refitem(51, [R.A. Konoplya, A. Zhidenko, Phys. Rev. Lett. 128, 091104 (2022)])
#refitem(52, [P.K.F. Kuhfittig, Eur. Phys. J. C 74, 2818 (2014)])
#refitem(53, [F. Lamy, E. Gourgoulhon, T. Paumard, F.H. Vincent, Class. Quant. Grav. 35, 115009 (2018)])
#refitem(54, [M.S. Morris, K.S. Thorne, Am. J. Phys. 56, 395–412 (1988)])
#refitem(55, [K. Nakajima, H. Asada, Phys. Rev. D 85, 107501 (2012)])
#refitem(56, [K.K. Nandi, Y.Z. Zhang, A.V. Zakharov, Phys. Rev. D 74, 024020 (2006)])
#refitem(57, [P.G. Nedkova, V.K. Tinchev, S.S. Yazadjiev, Phys. Rev. D 88, 124019 (2013)])
#refitem(58, [T. Ohgami, N. Sakai, Phys. Rev. D 91, 124020 (2015)])
#refitem(59, [V. Perlick, Phys. Rev. D 69, 064017 (2004)])
#refitem(60, [T. Regge, J.A. Wheeler, Phys. Rev. 108, 1063 (1957)])
#refitem(61, [M. Safonova, D.F. Torres, G.E. Romero, Phys. Rev. D 65, 023001 (2002)])
#refitem(62, [R. Shaikh, Phys. Rev. D 98, 024044 (2018)])
#refitem(63, [H.A. Shinkai, S.A. Hayward, Phys. Rev. D 66, 044005 (2002)])
#refitem(64, [R. Takahashi, H. Asada, Astrophys. J. 768, L16 (2013)])
#refitem(65, [Y. Toki, T. Kitamura, H. Asada, F. Abe, Astrophys. J. 740, 121 (2011)])
#refitem(66, [N. Tsukamoto, T. Harada, K. Yajima, Phys. Rev. D 86, 104062 (2012)])
#refitem(67, [N. Tsukamoto, T. Harada, Phys. Rev. D 95, 024030 (2017)])
#refitem(68, [M. Visser, Lorentzian Wormholes: From Einstein to Hawking, Woodbury (AIP, USA, 1995)])
#refitem(69, [S.H. Völkel, K.D. Kokkotas, Class. Quant. Grav. 35, 105018 (2018)])
#refitem(70, [M. Zhou, A. Cardenas-Avendano, C. Bambi, B. Kleihaus, J. Kunz, Phys. Rev. D 94, 024036 (2016)])
]
