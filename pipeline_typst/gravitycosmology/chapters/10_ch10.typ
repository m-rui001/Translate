#import "../template.typ": *
#import "../figures.typ": *

// 第四部分：量子引力与数学相对论
#heading(level: 1, outlined: true, bookmarked: true)[第四部分　量子引力与数学相对论]

// 第 10 章
#heading(level: 1, outlined: true, bookmarked: true)[第 10 章　共形场论与全息中的纠缠]

#chapter-author([Nele Callebaut], [科隆大学理论物理研究所，德国科隆])

#abstract-block[
  在这些讲义中，我们教学式地给出共形场论（CFT）纠缠的复制技巧推导及其全息对应，即 Ryu-Takayanagi 公式的 Lewkowycz-Maldacena 推导。简要讨论其在计算黑洞辐射熵的“岛方案”中的应用。进一步聚焦的主题包括与热熵的关系、热场双态构造，以及通过重新解释引力第一定律得到关于引力从纠缠中涌现的陈述。
]

== 1　CFT 纠缠

共形场论（CFT）中的纠缠熵可定义为约化密度矩阵的 von Neumann 熵。本章回顾 CFT 纠缠的复制技巧推导，第 1.2 节遵循 Cardy 与 Calabrese [17,18,24] 的工作，第 1.3 节遵循 Holzhey、Larsen 与 Wilczek [46] 的工作。此前第 1.1 节介绍路径积分形式体系中波泛函与密度矩阵的图示记号，该记号在第 1.4 节热场双态构造中也大量使用。

=== 1.1　波泛函与密度矩阵

我们首先回顾一些将贯穿全文的波泛函与密度矩阵基本图示记号。#footnote[更多细节见 [66] 附录 A 与 [43] 第 4 节。]

在具有 Hamiltonian $H$ 与相应 Euclidean 作用量 $I$ 的量子力学系统中，从 Euclidean 时间 $t_E = -T$ 的位置本征态到 $t_E = 0$ 的另一个位置本征态的跃迁振幅可写成 Euclidean 路径积分：

#eqn("1", $ chevron.l q_f | e^(-H T) | q_i chevron.r = ∫_(q_i, -T)^(q_f, 0) cal(D) q e^(-I) . $)

在左侧插入完备的能量本征态集合并取 $T arrow.r oo$ 极限，会挑出真空态贡献 $|ψ chevron.r$，使得波函数 $ψ(q_f)$ 由从过去 Euclidean 无穷远（固定且无关紧要的初始位置 $q_i$）的路径积分演化给出：

#eqn("2", $ ψ(q_f) = ∫_(q_i, t_E = -oo)^(q_f, t_E = 0) cal(D) q e^(-I) , $)

其中略去与 $q_f$ 无关的因子。右矢 $|ψ chevron.r$ 是函数

#eqn("3", $ |ψ chevron.r = ∫_(q_i, t_E = -oo)^(dot.c, t_E = 0) cal(D) q e^(-I) $)

它在点 $dot.c$ 处取位置 $q_f$ 并给出复数 $ψ(q_f) = chevron.l q_f | ψ chevron.r$。在路径积分的切片上可恢复理论的 Hilbert 空间。

类似地，在场量 $φ(x, t)$ 的量子场论中，（未归一化的）真空态由 Euclidean 演化制备：

#eqn("4", $ |ψ chevron.r = ∫_(φ(t_E = -oo) = φ_i)^(φ(t_E = 0) = dot.c) cal(D) φ e^(-I) = "（路径积分）" , $)

其中为具体起见，我们已把图示表示限制为具有一个空间方向 $x$ 的场论。该状态随后可在 Lorentz 时间 $t$ 中进一步演化，其波泛函为

#eqn("5", $ ψ(φ_f) = ∫_(φ(t_i) = φ_i)^(φ(t_f) = φ_f) cal(D) φ e^(i I) = ∫_(φ(t_i) = φ_i)^(φ(t_f) = φ_f) cal(D) φ e^(i ∫_(t_i)^(t_f) L[φ]) , $)

文献 [55] 表明它满足 Schrödinger 演化方程。同样，真空态 (4) 的右矢是在开边界条件（点 $dot.c$ 处）下可取给定场构型 $φ_f$ 并返回

#eqn("6", $ chevron.l φ_f | ψ chevron.r = ∫_(φ(t_E = -oo) = φ_i)^(φ(t_E = 0) = φ_f) cal(D) φ e^(-I) $)

的泛函，通过粘上左矢 $chevron.l φ_f |$ 以图示得到。

对应的左矢 $chevron.l ψ |$ 与纯真空态的（未归一化）密度矩阵 $ρ = |ψ chevron.r chevron.l ψ|$ 可图示表示为

#eqn("7", $ chevron.l ψ | = "（路径积分左矢）" , quad ρ = "（路径积分密度矩阵）" . $)

上虚线可取左矢，下虚线可取右矢，矩阵 $ρ$ 两者皆可，其矩阵元为

#eqn("8", $ chevron.l φ | ρ | φ' chevron.r equiv (ρ)_(φ φ') = "（场构型 φ 与 φ' 的路径积分粘合）" . $)

它的迹 $"tr" ρ = ∫ cal(D) φ chevron.l φ | ρ | φ chevron.r$ 通过沿原虚线粘合并识别与积分掉 $φ$ 得到，给出配分函数 $Z$：

#eqn("9", $ Z = "tr" ρ = ∫ cal(D) φ "（沿虚线识别并积分）" . $)

在全文一些态 (4) 与密度矩阵 (7) 的图中，我们会在括号中写出场构型，以指示如何读出相应波泛函 (6) 与密度矩阵元 (8)。

=== 1.2　由复制技巧得到 CFT 纠缠

对由 $ρ$ 描述的给定统计系综（经典上 $ρ$ 是概率分布，量子力学上是密度矩阵），von Neumann 熵用归一化密度矩阵 $hat(ρ) = ρ \/ "tr" ρ = ρ/Z$ 定义为

#eqn("10", $ S = -"tr"(hat(ρ) log hat(ρ)) . $)

它提供系统不确定度或分辨率缺失的基本且依赖观测者的度量，例如微正则系综中 $S = k_B log Ω(E)$，对应封闭系统中每个微观态等概率 $hat(ρ) = 1/Ω(E)$ 的观测者；正则系综中 $S = (1 - β partial_β) log Z(β)$，对应具有 Boltzmann 概率分布 $hat(ρ) = e^(-β H)\/Z(β)$ 的开放系统观测者。

von Neumann 熵可应用于共形场论背景，以定义“几何熵”或纠缠熵的概念。

我们考虑的设置是一个 $(1 + 1)$ 维 CFT，具有 Euclidean 路径积分

#eqn("11", $ Z = ∫ cal(D) φ e^(-I[φ]) , quad I[φ] = ∫_cal(C) d x d t_E L[φ(x, t_E)] , $)

制备在如 (4) 所示的纯态 $|ψ chevron.r$ 中。相应密度矩阵 $ρ = |ψ chevron.r chevron.l ψ|$ 如 (7) 所示。考虑等时切片，并假设 Hilbert 空间可因子化，把系统在几何上二分为空间区域 $A$ 及其补集 $overline(A)$。仅能访问区域 $A$ 的观测者将测得不同密度矩阵，称为约化密度矩阵

#eqn("12", $ ρ_A = "tr"_(overline(A)) ρ . $)

它通过迹掉 $overline(A)$ 中的自由度从 $ρ$ 得到，一般呈混合态密度矩阵形式。观测者对整体系统缺乏的信息可由归一化约化密度矩阵 $hat(ρ)_A = ρ_A \/ Z$ 的 von Neumann 熵量化：

#eqn("13", $ S_A = -"tr"(hat(ρ)_A log hat(ρ)_A) . $)

按定义，这是与区域 $A$ 相关的几何熵或纠缠熵。它度量从 $A$ 中观测者角度看缺失的信息量，在观测者能访问整个系统时消失（因为纯密度矩阵的 von Neumann 熵为零）；它也度量 $A$ 中自由度与 $overline(A)$ 中自由度之间的纠缠量，当 CFT 纯态可分离 $|ψ chevron.r = |ψ_A chevron.r |ψ_(overline(A)) chevron.r$ 且 $ρ_A = |ψ_A chevron.r chevron.l ψ_A|$ 时消失，此时没有这种纠缠。

应用 l'Hôpital 法则，式 (13) 中纠缠熵 $S_A$ 的定义可改写为

#eqn("14", $ S_A = (1 - n partial_n) log Z(n)|_(n arrow.r 1) , $)
#eqn("15", $ Z(n) = "tr"(ρ_A^n) . $)

正整数 $n$ 个 $ρ_A$ 因子构造 $Z(n)$，即系统的 $n$ 重复制描述。然后需把 $n$ 解析延拓到非整数值，才能取 $S_A$ 定义 (14) 中的导数与极限。这称为复制方法。

现在考虑区域 $A$ 为 $t_E = 0$ 处区间 $x = x_1 .. x_2$，其相应约化密度矩阵 $ρ_A$ 及其平方 $ρ_A^2$ 给出为

#eqn("16", $ ρ_A = "（半平面路径积分）" , quad ρ_A^2 = ∫ cal(D) φ "（粘合构型）" . $)

为计算 (14) 中相应纠缠 $S_A$，需对整数 $n > 1$ 构造 $Z(n) = "tr" ρ_A^n$。矩阵乘法 $ρ_A^2$ 中的粘合条件（指场构型的识别与积分掉）可有两种理解：(1) 把坐标 $(t_E, x)$ 继续延拓到由两个沿区域 $A$ 割缝粘合的复平面副本组成的连通流形上；(2) 作为对场内容的条件，沿 $A$ 连接理论两个分离副本 $L(φ_1)$ 与 $L(φ_2)$ 的场。第一种是“世界面”视角，第二种是“靶空间”视角，$(t_E, x)$ 分别遍历 $cal(R)_(n, A)$ 与 $bb(C)$。以第一种方式构造 $"tr" ρ_A^n$ 产生复制世界面 $cal(R)_(n, A)$，对其路径积分给出 $Z(n)$：

#eqn("17", $ "tr" ρ_A^n = Z(n) = ∫ [cal(D) φ]_(cal(R)_(n, A)) e^(-∫_(cal(R)_(n, A)) d x d t_E L[φ(x, t_E)]) . $)

$cal(R)_(n, A)$ 称为复制流形，见图 1 左图。在 $Z(1)$ 流形中旋转 $2 π$ 会回到同一位置，但在 $Z(n)$ 流形中需绕区域 $A$ 的边界点 $partial A$ 旋转 $2 π n$ 才回到同一位置。即在 $partial A$ 处有分支点与锥奇点，锥超额为 $2 π n - 2 π$。

在第二种视角中（这里 $i = 1 dots.c n$）写为

#eqn("18", $ "tr" ρ_A^n = Z(n) = ∫ [cal(D) φ_i]_(bb(C), "bc") e^(-∫_bb(C) d x d t_E L^((n))[φ_i(x, t_E)]) $)

其中

#eqn("19", $ L^((n))[φ_1, dots, φ_n] = L[φ_1(x, t_E)] + dots.c + L[φ_n(x, t_E)] $)
#eqn("20", $ "bc" = mat(delim: "{", φ_1(t_E = 0^+, x in A) = φ_2(t_E = 0^-, x in A),; φ_2(t_E = 0^+, x in A) = φ_3(t_E = 0^-, x in A),; dots.c,; φ_n(t_E = 0^+, x in A) = φ_1(t_E = 0^-, x in A) . ) $)

边界条件 bc 表达了理论 $L^((n))[φ_1, dots, φ_n]$ 在场交换 $φ_i arrow.r φ_(i+1)$ 下的整体对称性，即 $Z_n$ 置换对称性。这些条件可通过在 $partial A$ 处放置扭曲场隐式实现。它们具有如下性质：绕扭曲场 $T_n$（或反扭曲场 $tilde(T)_n$）一圈时，场 $φ_i$ 变换为 $φ_(i+1 mod n)$（或 $φ_(i-1 mod n)$）。于是

#eqn("21", $ Z(n) = ∫ [cal(D) φ_i]_bb(C) T_n(x_1) tilde(T)_n(x_2) e^(-∫_bb(C) d x d t_E L^((n))[φ_i(x, t_E)]) = chevron.l T_n(x_1) tilde(T)_n(x_2) chevron.r_(L^((n)), bb(C)) , $)

其中使用扭曲场位置 $T_n(x = x_1, t_E = 0)$ 与 $tilde(T)_n(x = x_2, t_E = 0)$ 的简写，并在第二行把 $Z(n)$ 配分函数改写为扭曲场的两点函数。对 $Z(n)$ 的这一解释见图 1 右图。

#figcetz("1", [从世界面视角 (17)（左）与靶空间视角 (18)（右）看 $Z(n) = "tr" ρ_A^n$。它是理论 $L[φ]$ 在 $Z_n$ 对称复制流形 $cal(R)_(n, A)$ 上的路径积分，等价于存在扭曲场时理论 $L^((n))[φ_i]$ 在轨形流形 $bb(C) equiv cal(R)_(n, A) \/ Z_n$ 上的路径积分。右图中 $Z(n) = T_n(x_1) tilde(T)_n(x_2)$。], cetz-fig10-1(), width: 88%)

==== 1.2.1　复制流形

我们首先按照 [24]，在图 1a 的复制世界面视角计算 $Z(n)$，稍后评论扭曲场关联函数视角。

对由 $δ I = 1/(4 π) ∫ T_(μ ν) δ g^(μ ν) sqrt(g) d^d x$ 定义应力张量的理论，配分函数满足 $δ log Z = -1/(4 π) ∫ T_(μ ν) δ g^(μ ν) sqrt(g) d^d x$。这使我们能写出 $Z(n)$ 在坐标变换 $x^μ arrow.r x'^μ = x^μ + δ x^μ$（诱导度规变换 $partial_mu δ x^ν + partial_nu δ x^μ$）下的行为：

#eqn("22", $ δ log Z(n) = -frac(1, 2 π) ∫ T^(μ ν) frac(partial δ x^ν, partial x^μ) d^2 x . $)

这是针对复制流形 $cal(R)_(n, A)$ 上由 $x^μ = (x, t_E)$ 张成的理论 $L[φ(x, t_E)]$；除分支点 $partial A = (x_1, x_2)$ 外处处平坦。

现在考虑一个诱导区间 $A$ 长度 $L = x_2 - x_1$ 变化 $δ L$ 的坐标变换，然后积分 $δ log Z(n)$ 以找出 $Z(n)$ 对 $x_1$ 与 $x_2$ 的依赖。例如可选非共形变换 $x' = x + θ(x - x_0) δ L$，其中 $x_1 < x_0 < x_2$。它确实产生 $L' = x_2' - x_1' = L + δ L$。于是

#eqn("23", $ δ log Z(n) = -frac(δ L, 2 π) ∫ T_(x x) δ(x - x_0) d x d t_E = -frac(δ L, 2 π) ∫ T_(x x)(x_0, t_E) d t_E $)
#eqn("24", $ = -δ L [∫_(x_1) (d ζ, 2 π i) T_(ζ ζ)(ζ) - ∫_(x_1) (d overline(ζ), 2 π i) T_(overline(ζ) overline(ζ))(overline(ζ))] $)

第二行中移到复坐标 $ζ = x + i t_E$，把沿 $x = x_0$ 的整个无限 $t_E$ 范围的围道变形为绕 $x_1$ 的 $ζ$（$x_2$ 同样可选），见图 2。现在还需知道 $T_(ζ ζ)$。在坐标 $z$ 的正则复平面上，由于旋转与平移不变性应力张量期望值为零。复制流形可通过共形变换

#eqn("25", $ z = ((ζ - x_1)/(x_2 - ζ))^(1\/n) $)

共形变换到复平面，即单值化；它首先把分支点映射到 $0$ 与无穷远，然后到 $Z_n$ 轨形（图 3 中“披萨片”）。在此共形变换下，CFT 应力张量反常变换：$T_(ζ ζ)(ζ) = (partial z \/ partial ζ)^2 T_(z z)(z) + (c/12) {z, ζ}$，其中 $c$ 是 CFT 中心荷。因此 $chevron.l T_(ζ ζ) chevron.r$ 由 $z(ζ)$ 的 Schwarz 导数确定为

#eqn("26", $ chevron.l T_(ζ ζ)(ζ) chevron.r = frac(c, 24) (1 - 1/n^2) frac((x_2 - x_1)^2, (ζ - x_1)^2 (ζ - x_2)^2) . $)

在计算 (24) 中复积分时，留数定理会多拾取一个 $n$。这是因为 $ζ$ 是复坐标，绕 $x_1$ 或 $x_2$ 的辐角范围为 $2 π n$。因此

#eqn("27", $ frac(δ log Z(n), δ L) = -frac(c, 6) frac(n - 1/n, L) $)

或 $log Z(n) = -(c/6)(n - 1/n) log L + dots.c$，其中省略号是与 $L$ 无关的项。我们已得到整数 $α = n >= 1$ 时 $Z(n) = "tr" ρ_A^α|_(α = n)$ 对 $L$ 依赖的表达式。对于复 $α$，完整配分函数在 $"Re" α > 1$ 区域具有形式 $Z(α) + sin(π α) g(α)$，$g$ 为解析函数。基于 $hat(ρ)_A$ 本征值 $λ in [0, 1]$ 并使用 Carlson 定理 [69]，可证明 $g(α) equiv 0$，因此所得 $Z(n)$ 在非整数 $n$ 之外也有效。代入 (14) 后，得到二维 CFT 中区间 $A$ 真空纠缠的著名公式：

#eqn("28", $ S_A = frac(c, 3) log frac(L, ε) . $)

它与 $c$ 的标度表明 CFT 的 Weyl 反常关键地进入推导——在此即 (26) 中，因为 Schwarz 导数变换法则由 Weyl 反常隐含。UV 截断 $ε$ 因量纲原因必须引入，它调节任意接近 $partial A$ 的 UV 自由度对熵的任意大贡献。

对于诱导 $δ L$ 的坐标变换选择，我们也可以遵循 [46] 选择标度变换。

#figimg("2", [计算 (24) 中 $δ log Z(n)$ 的围道。], "figures/ch10_fig2.svg", width: 42%)
#figimg("3", [从复制流形上的 $ζ$（左）到 $frac(ζ - x_1, x_2 - ζ)$（中）再到轨形即正则复平面上的 $z$（右）的坐标变换 (25)。表示轨形的“披萨片”此处按 $n = 6$ 绘制。], "figures/ch10_fig3.svg", width: 80%)

==== 1.2.2　复制的靶空间

我们还要评论 $log Z(n)$ 的扭曲场关联函数推导，即图 1b 视角。详见 [17,18]。

式 (26) 中的应力张量期望值 $T_(ζ ζ)(ζ)$ 对应在图 1a 复制流形上插入一个应力张量算符，比如说在第 $i$ 层。从图 1b 视角，它是在扭曲场算符存在时插入第 $i$ 个理论副本的应力张量，因此（左右用单位算符插入归一化）

#eqn("29", $ chevron.l T_(ζ ζ)(ζ) chevron.r_(cal(R)_(n, A))^"L,R" = frac(chevron.l T_(ζ ζ)^((i))(ζ) T_n(x_1) tilde(T)_n(x_2) chevron.r_(L^((n)), bb(C)), chevron.l T_n(x_1) tilde(T)_n(x_2) chevron.r_(L^((n)), bb(C))) , $)

其中 $x_1$、$x_2$ 更一般地简写扭曲场位置 $(ζ_1, overline(ζ)_1)$、$(ζ_2, overline(ζ)_2)$，为清晰起见包含了指定求期望值理论的指标。右端分母是我们要求出的 $Z(n)$。对初级扭曲场 [23]，它具有形式 $1/|x_1 - x_2|^(2 d_n)$，$d_n$ 是 $T_n$ 与 $tilde(T)_n$ 的未知标度维数。右端分子随后可用扭曲场两点函数重写为

#eqn("30", $ chevron.l T_(ζ ζ)^((i))(ζ) T_n(x_1) tilde(T)_n(x_2) chevron.r = frac(d_n, n) frac((x_1 - x_2)^2, 2 (ζ - x_1)^2 (x_2 - ζ)^2) chevron.l T_n(x_1) tilde(T)_n(x_2) chevron.r , $)

这里对 $(L^((n)), bb(C))$ 理论应用了 Ward 恒等式，其应力张量为 $T_(ζ ζ)^((i)) = n T_(ζ ζ)^((i))$（由 Lagrangian 及 Hamiltonian 密度的广延性）。于是 (26)、(29) 与 (30) 要求 $d_n = c/12 (n - 1/n)$，导致与上一节相同的 $log Z(n)$ 以及 (28) 中相同的 $S_A$ 结果。

这一视角的一个主要优点是：共形两点函数 (21) 在共形变换下的已知变换行为立即给出 $log Z(n)$ 的公式，从而给出共形相关几何中的纠缠 $S_A$，下面简要讨论。

在当前设置的记号 $f = x + i t_E$、$overline(f) = x - i t_E$ 下，度规为 $d s^2 = d f d overline(f) = d t_E^2 + d x^2$，态为在 $f$ 坐标中测得的真空态 $|0_f chevron.r$，我们有

#eqn("31", $ S_A = frac(c, 3) log frac(|f_1 - f_2|, sqrt(ε_f ε_(overline(f)))) $)

其中

#eqn("32", $ chevron.l T_n(f_1, overline(f)_1) tilde(T)_n(f_2, overline(f)_2) chevron.r = |f_1 - f_2|^(-(c/6)(n - 1/n)) . $)

在共形变换 $f = f(z)$、$overline(f) = overline(f)(overline(z))$ 下，度规变换为 $d s^2 = |partial f \/ partial z|^2 d z d overline(z) equiv Ω(z, overline(z)) d z d overline(z)$，Weyl 因子为 $Ω$，于是 $z$ 坐标中的纠缠成为

#eqn("33", $ S_A = frac(c, 6) log frac(|(f(z_1) - f(z_2))(overline(f)(overline(z)_1) - overline(f)(overline(z)_2))|, |f'(z_1) f'(z_2) overline(f)'(overline(z)_1) overline(f)'(overline(z)_2)| ε_z ε_(overline(z))) . $)

这来自

#eqn("34", $ chevron.l T_n(z_1, overline(z)_1) tilde(T)_n(z_2, overline(z)_2) chevron.r = |frac(f(z_1) - f(z_2), f'(z_1) f'(z_2))|^(-(c/6)(n - 1/n)) $)
#eqn("35", $ = |f'(z_1) f'(z_2)|^(d_n) chevron.l T_n(f_1, overline(f)_1) tilde(T)_n(f_2, overline(f)_2) chevron.r $)

其中对维数 $h = overline(h) = d_n \/ 2$ 的扭曲场在 $f(z)$ 变换下使用了初级场变换行为 $O(z, overline(z)) = |partial z \/ partial z'|^h |partial overline(z) \/ partial overline(z')|^(overline(h)) O(z', overline(z'))$。

由比较 (31) 与 (33) 可见，在 $f$ 或 $z$ 坐标中测得的 UV 截断由 [46] 联系：

#eqn("36", $ ε_f = |f'(z)| ε_z $)

（并写 $sqrt(ε_f ε_(overline(f)))$ 为 $ε_f$）。事实上，由 $f(z + δ z) approx f(z) + δ z f'(z)$（$δ z equiv δ z$）可得 $δ f equiv ε_f$ 由上式给出。

公式 (33) 可直接应用于图 4 所示 $z$ 柱面上的区间情形。

#figimg("4", [左：柱面 $φ = Σ$ 上区间 $z_1 = overline(z)_1 = u$、$z_2 = overline(z)_2 = v$ 的有限尺寸公式 $S_A = (c/3) log((Σ/π) sin(π(v - u)\/Σ))$ 由 (33) 取 $f(z) = exp(2 π i z \/ Σ)$ 得到，它把平面的 $f$ 坐标与紧致 $φ = upright("Re") z$ 的 $z$ 柱面坐标联系起来。右：柱面 $τ = β$ 上同区间的有限温度公式 $S_A = (c/3) log((β/π) sinh(π(v - u)\/β))$ 由 (33) 取 $f(z) = exp(2 π z \/ β)$ 得到，它把平面的 $f$ 坐标与紧致 $τ = upright("Im") z$ 的 $z$ 柱面坐标联系起来。], "figures/ch10_fig4.svg", width: 84%)

=== 1.3　与热熵的关系

存在一种推导 (28) 中区间纠缠 $S_A$ 的“捷径”，它对全息解释也很重要。它包括把第 1.2 节设置映射到热系统。本节遵循 [46]。

坐标的共形改变诱导理论算符基的变换，并通过幺正变换影响密度矩阵，而 (13) 中的迹对此不敏感。此外，变换后 Hamiltonian 的反常（$tilde c$）贡献只影响未归一化密度矩阵（从而例如 $log Z$），而不影响 von Neumann 熵 (13) 中出现的归一化密度矩阵。也就是说纠缠熵是共形不变的，因此其计算可通过考虑精心选择的共形映射简化。

我们考虑第 1.2 节同一理论 $Z equiv Z(1)$，复坐标 $ζ = x + i t_E$、$overline(ζ) = x - i t_E$。首先把区间 $A$ 从 $x = [x_1, x_2]$ 平移到 $x = [0, L]$。系统真空态见图 5a。然后考虑共形变换到 $w = (ζ - x_1)\/(x_2 - ζ)$ 或

#eqn("37", $ w = frac(ζ, L - ζ) , $)

它把区间映射到正半直线。跟踪 UV 截断，更准确地说，$x = [ε, L - ε]$ 区间映射到 $w = upright("Re") w = [ε\/L, L\/ε]$。接着进一步变换到

#eqn("38", $ z = 1/κ log w , $)

其中 $κ$ 是任意实数，因此不应影响任何物理。它把正半直线映射到 $z = upright("Re") z = [1/κ log(ε\/L), 1/κ log(L\/ε)]$，把负半直线映射到 $z = [1/κ log(ε\/L) - i π\/κ, 1/κ log(L\/ε) - i π\/κ]$，于是 $A$ 现在是宽 $π\/κ$ 条带的一侧。配分函数 $Z(1) = "tr" ρ$ 分别映射到 $w$-环面与 $z$-柱面。$z$ 的虚部

#eqn("39", $ upright("Im") z equiv τ $)

产生周期坐标：在 $w$-环面上是周期 $τ = 2 π$ 的角，在 $z$-柱面上是周期 $τ = 2 π\/κ$ 的紧致方向。其直接后果是两幅图中的约化密度矩阵 $ρ_A$ 不仅具有任意混合密度矩阵的形式，而且具有热密度矩阵形式：

#eqn("40", $ ρ_A = e^(-τ H_τ) = ρ_"thermal" $)

如图 6 所示。在环面上，$H_τ$ 是 Euclidean 平面中的旋转生成元，因而在 Lorentz 号差中是 boost 生成元。在柱面上，$H_τ$ 是实际的 Hamiltonian 或柱面（Euclidean）时间平移生成元。通过取 $κ = 2 π\/β$，相应逆温度记为 $β$。它是由仅能访问 $w$-平面一半或 $z$-条带一侧的观测者测得的虚构温度。图 6b 给出 Bisognano-Wichmann 定理 (40) [13] 的路径积分推导（例如 [45,73]）。

#figcetz("5", [制备态，其中区域 $A$ 为红色，补区域 $overline(A)$ 为绿色，在 $ζ$、$w$ 与 $z$ 几何之间的共形映射下分别如 a、b、c 所示。], cetz-fig10-5(), width: 88%)

#figimg("6", [图 5 中态在 $ζ$、$w$ 与 $z$ 几何之间共形映射下的约化密度矩阵 $ρ_A$，分别如 a、b、c 所示。括号中为读出矩阵元 $(ρ_A)_(φ φ') = chevron.l φ | ρ_A | φ' chevron.r$ 的场构型。], "figures/ch10_fig6.svg", width: 86%)

在柱面图像中，$S_A$ 现在等于宽 $β$ 条带的热熵 $S_"thermal"$，由热力学公式 $S_"thermal" = β E + log Z(β)$（用能量与自由能表示）或

#eqn("41", $ S_"thermal" = (1 - β partial_β) log Z(β) $)

简单给出。宽 $β$、长 $L_z >> β$ 条带上 CFT 的配分函数在 [1,14] 中再次利用 Weyl 反常确定为（$1\/β$ 主导阶）

#eqn("42", $ log Z(β) = "const" β L_z + frac(π c, 6 β) L_z . $)

第一项中的常数非普适（依赖 CFT），在 $S_"thermal"$ 公式中消去，给出

#eqn("43", $ S_"thermal" = frac(c π, 3 β) L_z = frac(c, 3) log frac(L, ε) . $)

$L_z$ 是图 5c 柱面的完整（发散）长度 $A$，由 $β\/π log(L\/ε)$ 给出，因此在第二等式中如应得的那样得到 (28) 中 $S_A = (c/3) log(L\/ε)$。

正如 [25] 指出，柱面调节器（大 $L_z$）与平面调节器（小 $ε$）之间的关系 $L_z tilde log(L\/ε)$ 具有 IR/UV 性质，这通常出现在全息设置中。#footnote[区别在于 $τ$-圆的可缩性（柱面上不可缩，平面上可缩），这也反映在全息描述中（柱面上不可缩，体描述中可缩，见图 13）。] 关于推导的最后评论是：图 4b 中热柱面上有限区间纠缠公式在 $L_z >> β$ 极限下应成为图 5c 态的热熵。这可容易验证：$lim_(L_z arrow.r oo) log(β\/(π ε_z) sinh(π L_z\/β)) = π L_z\/β + log(β\/(2 π ε_z))$，其中第二项在 $ε_z = β\/(2 π) << L_z$ 时趋于零，这由 (36) 取 $ε_z = β\/(2 π) log(ζ\/(L - ζ))$ 得到。

上一段中，$Z(β)$ 是热柱面上的 $Z(1)$（通过取 $κ = 1$，$β$ 也可取 $2 π$）。通过沿 $A$ 粘合 $n$ 个 $Z(1)$ 条带得到的复制流形 $"tr" ρ_A^n$ 仍是一个柱面 $Z(n β) equiv Z(n)$，只是这次周期为 $n β$（图 7）。通过到柱面的共形映射，$partial A$ 处的锥奇点已从复制流形中移除，而解析延拓到非整数 $n$ 是直接的，因为柱面周期可连续变化。复制技巧 (14) 确实给出 $S_A = S_"thermal"$：

#eqn("44", $ S_"thermal" = (1 - n partial_n) log Z(n)|_(n arrow.r 1) = frac(c π, 3 β) L_z $)

这来自 $Z(n) equiv Z(n β) = (π c)/(6 n β) L_z + "const" n β L_z$ 中平凡的 $n$ 依赖。柱面上热复制技巧的平凡性，结合 $S_A$ 共形不变的论证，表明区间纠缠 $S_A$ 的复制推导（特别是 $n$ 的解析延拓问题）以及其全息解释（第 2.2 节）应是良定义的。

#figimg("7", [$Z(1)$ 与 $Z(n)$。], "figures/ch10_fig7.svg", width: 58%)

环面图像中的复制流形确实在原点 $ε arrow.r 0$ 处有锥奇点，锥超额为 $2 π (n - 1)$。区域 $A$ 的长度可通过标度变换 $x^μ arrow.r x'^μ = (1 - 2 δ ε) x^μ$ 变化，从而式 (22) 中的 $Z(n)$ 必须满足

#eqn("45", $ δ log Z(n) = (δ log ε)/π ∫ chevron.l T^μ_μ chevron.r d^2 x . $)

这里应力张量的迹可通过应用导致 (26) 的论证得到，或直接利用 Weyl 反常 $chevron.l T^μ_μ chevron.r = c/12 R$，它把迹与流形及其边界的曲率 $R tilde (1 - n)(δ^((2))(x_1) + δ^((2))(x_2))$ 联系起来（另见例如 [68]）。这一推导 (28) 的程序在 [46] 中详述，给出第 1.2.1 节复制技巧推导的替代，使几何熵 $S_A$ 背后的粗粒化物理清晰可现。

=== 1.4　热场双态

上一节中我们遇到这样一种可能：限于时空一部分 $A$ 的观测者测得热态 $ρ_A$，尽管整个系统处于真空态。这符合热场双态（TFD）[60,70] 的一般概念，本节讨论它。

热场双态（TFD）是一种特殊真空态，构造用来重现给定 QFT 的热物理。我们特别关注共形 QFT，具有 Hamiltonian $H_R$ 与 Hilbert 空间 $cal(H)_R$，以及 $1 + 1$ 维。周期 $τ = β$ 的紧致 Euclidean 时间的 Euclidean 路径积分给出理论的热配分函数 $Z(β)$。在路径积分可视化中，当理论空间方向非紧时，$Z(β) = "tr" ρ_"thermal"$ 是柱面 $cal(C)(β)$，因此 $ρ_"thermal"$ 是求迹前的柱面，即有开口割缝

#eqn("46", $ ρ_"thermal" = "（开口热柱面）" . $)

陈述是：同样物理可通过构造称为 TFD 态的态 $|ψ chevron.r$

#eqn("47", $ |ψ chevron.r = "（TFD 路径积分）" $)

描述，它生活在加倍 Hilbert 空间 $cal(H)_L times cal(H)_R$ 中，总 Hamiltonian $H = H_R - H_L$（因为时间 $τ$ 在左副本向下、右副本向上流动）。我们把左副本称为 $τ$ 开始的副本，右副本为 $τ$ 到达的副本。该态的构造使其密度矩阵

#eqn("48", $ ρ = |ψ chevron.r chevron.l ψ| = $)

在迹掉左副本后约化为原“右”系统的热密度矩阵：#footnote[在式 (49) 及本节其余部分，迹掉场的图示表示是 (9) 引入记号的简写，为简洁起见省略对场的显式积分。]

#eqn("49", $ ρ_R equiv "tr"_L ρ = "（粘合左半）" = ρ_"thermal" . $)

换言之，TFD 态是对问题 [54]“是否存在态 $|ψ chevron.r equiv |0(β) chevron.r$，使 QFT 真空期望值 $chevron.l ψ | O | ψ chevron.r = "tr"(O ρ)$ 重现算符 $O$ 的统计平均 $"tr"(O ρ_"thermal")$？”的回答：

#eqn("50", $ chevron.l ψ | O | ψ chevron.r = "tr"(O ρ_"thermal") = "（插入 O 后粘合）" . $)

当然，对 $O$ 为单位算符，这只是陈述

#eqn("51", $ chevron.l ψ | ψ chevron.r = "tr"(ρ_"thermal") = "（路径积分）" . $)

对紧致空间维，

#eqn("52", $ |ψ chevron.r = "（TFD 路径积分）" $)

以及

#eqn("53", $ ρ_L equiv "tr"_R ρ = "（粘合右半）" . $)

上述陈述以路径积分语言给出，$|ψ chevron.r = ∫ cal(D) φ e^(-I[φ])$ 或

#eqn("54", $ ψ(φ_L, φ_R) = ∫_(φ(τ_0 + β\/2) = φ_R)^(φ(τ_0) = φ_L) cal(D) φ e^(-I[φ]) , $)

因为这样可立即直观推导 (49)–(50)。由 TFD 态 (47) 的显式公式

#eqn("55", $ |ψ chevron.r = sum_n sqrt(p_n) |E_n chevron.r_L |E_n chevron.r_R , quad p_n = frac(e^(-β E_n), Z(β)) $)

其中 $|E_n chevron.r$ 是 $H_L$ 与 $H_R$ 的能量本征态，推导 (49)–(50) 是简单练习。按构造它是纯态（利用 (48)），因此该构造称为纯化。即 $"tr"(ρ^2) = "tr" ρ$，因此其 von Neumann 熵为零；而一个副本的 von Neumann 熵 $S_A = -"tr"(hat(ρ)_R log hat(ρ)_R)$ 是热熵

#eqn("56", $ S_A = S_"thermal" , $)

其中我们用记号 $A$ 表示“右”理论观测者可访问的区域。因此 TFD 构造提供了约化密度矩阵为热态 (49)、纠缠熵 $S_A$ 恰由热熵给出的设置。如第 1.3 节所讨论，这可通过把区间共形映射到图 5 中 TFD 的一个副本来用于计算区间 $A$ 的 CFT 纠缠。

从上面路径积分图可见，热场双态描述出现在可通过指定周期坐标 $τ$ 的两个值（(54) 中 $τ_0$ 与 $τ_0 + β\/2$）分成两个不连通部分的 Euclidean 流形上，如柱面或环面。

让我们再讨论两个例子（更多细节参见例如 [40]）。第一个是度规 $d s^2 = d R^2 + R^2 d τ^2$ 的 Euclidean 圆盘。在极坐标（极角 $τ$）中，可考虑 TFD 态

#eqn("57", $ |ψ chevron.r = $)

其中

#eqn("58", $ "tr"_L ρ = "（粘合左半）" = ρ_"thermal" $)

是图 6b 中遇到的热密度矩阵，$β = 2 π$ 是 Lorentz 号差中 Rindler 观测者测得的 Unruh 逆温度 [72]（图 8a）。Euclidean 演化在 Minkowski 平面 $d s^2 = -d t^2 + d x^2$ 上制备真空态 $|ψ chevron.r$，位于 $t = 0 = t_E$ 的类空切片，即 Lorentz 时间与 Euclidean 时间 $t_E = i t$ 的零交点。Rindler 观测者是 boost 观测者（下文加速度设为一），仅能访问 $t = 0$ 时正半直线 $x > 0$，其依赖域为 Rindler 楔：

#eqn("59", $ d s_"Rindler"^2 = -d t^2 + d x^2 quad (x >= 0, |t| < x) $)
#eqn("60", $ = d R^2 - R^2 d t_S^2 quad (R >= 0, "all" t_S) $)

它由 Rindler 坐标 $(R, t_S)$ 或 $(x_z, t_S)$（$x_z = log R$）覆盖。这些与 Minkowski 坐标关系为 $x = R cosh t_S$、$t = R sinh t_S$。半直线 $A$（$x > 0$）实际上被 Rindler 视界 $R = 0$ 与半直线 $overline(A)$（$x < 0$）分开。

最后一个例子是雪茄流形，它在 Euclidean 圆盘几何（雪茄尖端）与 Euclidean 柱面之间插值。它出现在黑洞背景的 Wick 旋转度规中，例如图 8b 的 Schwarzschild 黑洞。相应 TFD 态 $|ψ chevron.r$ 提供黑洞背景上量子场的 Hartle-Hawking 态 [41]，定义为对半个 Euclidean 几何作路径积分；$"tr"_L |ψ chevron.r chevron.l ψ| = ρ_"thermal"$ 描述处于黑洞 Hawking 温度的热态。制备在 Euclidean 与 Lorentz 时间零交点处的态随后可在 Lorentz 时间 $t$ 中进一步演化。

*TFD 的全息对偶*

扩展的 $(2 + 1)$ 维 AdS-Schwarzschild 黑洞或 BTZ 解 [9] 如图 8c 所示，其 Hartle-Hawking 态通过在 Poincaré 圆盘 $d s^2 = 4 d w d overline(w) \/ (1 - w overline(w))^2$ 上演化制备。这一 $(2 + 1)$ 维几何有两个渐近边界，两个对偶 CFT 副本生活其上。它是 $(1 + 1)$ 维 CFT 的 TFD 态的全息对偶 [59]。事实上，当把 CFT 被抑制的类空坐标 $x_z$ 加回图 8c Penrose 图的 Euclidean 半部时，共形边界上的 AdS TFD 态就成为图 (47) 或 (52) 的 CFT TFD 态，取决于 $x_z$ 是无限还是紧致范围。

#figcetz("8", [a Minkowski 时空、b 扩展 Schwarzschild 黑洞、c 扩展 AdS-Schwarzschild 或 BTZ 黑洞的 Penrose 图，由 $(t, x)$ 坐标全范围覆盖。黑洞情形中 $(t, x)$ 是 Kruskal 坐标。叠加的是 TFD 态的 Euclidean 制备，它提供 Hartle-Hawking 态。该态随后可在 Lorentz 时间中进一步演化。对分别处于 Rindler 楔、（单侧）Schwarzschild 几何与（单侧）BTZ 几何（均以浅蓝标记）中的观测者，态呈现热性。覆盖这些区域的（Lorentz）时间坐标 $t_S$ 被 Wick 旋转 $t_S = i τ$ 为热场双态构造的周期坐标 $τ$。], cetz-fig10-8(), width: 88%)

#figimg("9", [区域 $A$ 以红色表示，其纠缠 $S_A$ 由 (62) 给出。], "figures/ch10_fig9.svg", width: 44%)

*Eq. (33) 的一个应用*

本节最后，我们聚焦图 8a 的 Minkowski 几何，并遵循 Hartman 与 Maldacena [42] 确定图 9 所示区域 $A$ 的纠缠对 Lorentz 时间 $t_b$ 的依赖。该区域由每个 Rindler 楔中半直线 $x_z > 0$ 组成，采用柱面坐标 $d x_z^2 - d t_S^2$。

在时刻 $t_b = 0$，定义 $A$ 的 Cauchy 切片就在 $t = 0$。此时左 Rindler 楔中的点 $P_1$ 具有 Rindler 时间坐标 $τ = 0$、$x_z = 0$，而右 Rindler 楔中的点 $P_2$ 具有坐标 $τ = β\/2$、$x_z = 0$ 或 $(z_2, overline(z)_2) = (i β\/2, -i β\/2)$。接着可把 Cauchy 切片向上推，时间坐标 $t_b$ 在右 Rindler 楔等于 $t_S$，在左楔等于 $-t_S$。通过解析延拓，区间端点 $partial A$ 的位置为

#eqn("61", $ (z_1, overline(z)_1) = (-t_b, t_b) , quad (z_2, overline(z)_2) = (t_b + (i β)/2, -t_b - (i β)/2) . $)

用这些值以及平面坐标 $f(z) = exp(2 π z \/ β)$ 应用式 (33)，得到时间依赖：

#eqn("62", $ S_A = frac(c, 3) log(β/(π ε_z) cosh((2 π)/β t_b)) $)

在大时间，行为线性 $S_A tilde t_b$。这确实是 $S_A = c/3 log(x\/x')$，其中平面与 Rindler 坐标关系 $x = e^(2 π x_z \/ β) cosh(2 π t_S \/ β)$ 在区间端点 $x_z = 0$ 处求值，且由 (36) 与 (61) 有 $x' = 2 π\/β ε_z$。$S_A$ 的全息对偶计算也在 [42] 中完成。

== 2　全息纠缠

全息术在一般意义上假设存在 CFT 与高维引力理论之间的物理对偶描述。CFT 为引力理论设定渐近边界条件，对偶最简洁地可表述为体（引力）与边界（CFT）配分函数相等：

#eqn("63", $ Z_"grav" = Z_"CFT" . $)

下标用于指上一章的配分函数 $Z$ 作为 CFT 理论。我们不需要预先了解全息术或 AdS/CFT [56]。

本章讨论 CFT 纠缠 $log L$ 公式 (28) 的全息解释。根据 Ryu-Takayanagi（RT）公式 [67,68]，它著名地具有作为最小面积的几何解释。Lewkowycz 与 Maldacena [57] 涉及体复制技巧的 RT 公式证明在第一小节总结，以下称为 LM 推导。近年来，他们证明的扩展被用于用所谓“岛规则”计算 Hawking 辐射的熵，并处理黑洞信息悖论。我们在第 2.1.1 节简要评论。然后回到全息术，第 2.2 节讨论 RT 公式最初如何对特殊 U(1) 对称情形证明：先把 CFT 纠缠映射到热熵，而热熵有标准的全息对偶解释。该讨论构成第 1.3 节关于 CFT 纠缠作为热熵讨论的全息对偶。最后第 2.3 节利用 U(1) 情形证明 RT 处方获得的直觉，讨论引力第一定律如何以 CFT 纠缠解释，从而得到引力从纠缠涌现的陈述。第 2.3.2 节简要评论非全息设置中关于从纠缠涌现引力的类似陈述。

=== 2.1　Ryu-Takayanagi 公式的 Lewkowycz-Maldacena 推导

这里设置是引力理论（例如 [38]）：

#eqn("64", $ Z_"grav" = ∫ cal(D) g cal(D) φ e^(-I[g, φ]) , $)
#eqn("65", $ I = -frac(1, 16 π G) ∫ d^(d+1) x sqrt(g) (R - 2 Λ) + I_"GHY" + I_m[g, φ] . $)

度规场 $g$（曲率 $R$）的动力学由 Einstein 引力的 Euclidean 作用量 $I$ 描述，含负宇宙学常数 $Λ$、Gibbons-Hawking-York 边界项 $I_"GHY"$ 与物质场 $φ$ 的作用量 $I_m$。我们先聚焦 $d = 2$ 情形，把引力理论解释为第一章二维 CFT 的三维渐近 AdS 对偶。由 AdS/CFT 对偶 (63)，上一章讨论的 CFT 纠缠 $S_A = (1 - n partial_n) log Z_"CFT"(n)|_(n arrow.r 1)$ 有对偶解释为引力熵：

#eqn("66", $ S_A = (1 - n partial_n) log Z_"grav"(n)|_(n arrow.r 1) . $)

本节感兴趣的是利用体复制技巧计算这一对象。

完整的形式量子引力路径积分 $Z_"grav"$ 有半经典近似 $Z_"grav" approx exp(-I[g_*, φ_*])$，用经典解 $(g_*, φ_*)$ 上的在壳引力作用量求值。在此鞍点近似中，引力熵可计算为

#eqn("67", $ S_A = -(1 - n partial_n) I[g_*, φ_*](n)|_(n arrow.r 1) . $)

解必须满足由 CFT 复制流形配分函数 $Z_"CFT"(n)$ 设定的边界条件，$g_*$ 渐近延拓到 $Z_"CFT"(n)$ 路径积分所在的流形。此后为简单起见考虑体中纯引力，并在本节末尾提及扩展结果，如包括物质场 $φ$、高阶导数引力等。

$Z_"CFT"(n)$ 的若干化身（整数 $n > 1$）在上一章讨论过：作为复制理论在非复制轨形流形 $bb(C)$ 上的路径积分（图 1b）、作为非复制理论在复制流形 $cal(R)_(n, A)$ 上的路径积分（图 1a），或作为非复制理论在复制柱面上的路径积分（图 7b）。最后一种为构造半经典 $Z_"grav"(n)$ 提供正确起点，因为它是光滑复制流形，有光滑对应体解。把 $cal(R)_(n, A)$ 的锥奇点延拓到体中的体几何不是允许鞍点求值的无源 Einstein 方程可接受解 [44]。#footnote[[35] 中考虑的体构型的解释在 [30] 中讨论。] 边界条件施加在渐近 AdS 理论的共形边界上，因此允许使用与 $cal(R)_(n, A)$ 共形相关的复制柱面。

图 7b 的复制柱面延拓到体中，成为（按拟设）$Z_n$ 对称解 $M_n$，它平滑终止于 $Z_n$ 不动点，如图 10a 所示。边界复制流形描述热态 $"tr" ρ_A^n = "tr" exp(-n β H_τ)$ 时，$M_n$ 是黑洞解，体复制方法将约化为其 Bekenstein-Hawking 熵的 Gibbons-Hawking 路径积分推导（见第 2.2 节），提供当 $τ$ 是绕区间 $A$ 边界 $partial A$ 的角坐标时 CFT 纠缠 $S_A$ 的对偶（如图 6）。那里采用的相

关共形映射

#eqn("68", $ d s^2 = R^2 d τ^2 + d R^2 arrow.r d τ^2 + (d R^2, R^2) $)

把平面上的 $τ$ 方向映射到双曲柱面 $S^1(β) times H^1$ 的不可缩圆 $S^1$（易推广到 $d > 2$ 的 $S^1(β) times H^(d-1)$，对应复制柱面 $S^1(n β) times H^(d-1)$）。双曲柱面具有由 Killing 矢量 $partial_τ$ 生成的 U(1) 等度规，反映 Hamiltonian $H_τ$ 守恒。然而当前讨论关键地更一般有效：可取边界条件为 CFT 态

#eqn("69", $ ρ_A = P e^(-∫_0^β d τ H(τ)) $)

其 Euclidean Hamiltonian 密度 $H(τ)$ 不一定 U(1) 不变，而一般依赖 $τ$。更一般的设置如下。考虑零时刻 $d$ 维边界 CFT 中的空间区域 $A$。转到 Euclidean 号差，可在 $A$ 的边界 $partial A$ 局部选择绕 $partial A$ 的角坐标 $τ$。对此坐标，局部到双曲柱面的映射有效，但全局上共形标度边界度规可出现 $τ$ 依赖，即 U(1) 不变性丧失。尽管如此，$τ$ 依赖必须与原几何中 $τ$ 参数化圆的 $2 π$ 周期性一致。即（共形）边界度规可通过 $exp(plus.minus i τ)$ 的幂依赖 $τ$。我们遵循 [57] 设 $β = 2 π$。

更一般的设置仍由边界度规中不可缩 $τ$-圆 $S^1(2 π)$ 刻画。相应复制流形通过把 $n$ 个圆粘合到 $S^1(2 π n)$ 得到，因此由于 $τ$ 周期性而按构造 $Z_n$ 对称。体复制流形 $M_n$ 随后构造为无源 Einstein 方程的光滑解，以 $Z_n$ 对称方式把复制流形延拓到体中。其一般形式（具有 $Z_n$ 不动点 $Σ$，其中边界 $τ$-圆 $S^1(2 π n)$ 变为可缩）如图 10b 所示。更准确地说，$Σ$ 是 $(d + 1)$ 维体中余维 2 的点集。

现在可以计算熵

#eqn("70", $ S_A = -(1 - n partial_n) I[M_n]|_(n arrow.r 1) . $)

这可写成 $S_A = n partial_n (I[M_n] - n I[M_1])|_(n arrow.r 1)$，用两个不同边界 $partial M_n != partial M_1$ 的光滑流形 $M_n$ 与 $M_1$。为比较它们，应使二者具有相同边界。为此可利用 $τ$ 周期性（换言之 $Z_n$ 对称性）把第一项中的 $I[M_n]$ 改写为#footnote[或者，可在第二项把 $n I[M_1]$ 改写为在边界 $partial M_n$ 且锥超额 $2 π(n - 1)$ 的流形上求值的作

用量 [22,57]。加上并减去在相同边界但有调节圆滑锥奇点的流形上求值的作用量，并利用 $M_n$ 是运动方程解，$S_A$ 的剩余贡献来自调节锥尖并正比于其面积 [34,36]。]

#eqn("71", $ I[M_n] = ∫_0^(2 π n) L[g^((n))] d τ $)

即整数 $n$ 乘以辅助作用量 $I[cal(O)_n]_"smooth"$，定义为

#eqn("72", $ I[cal(O)_n]_"smooth" equiv ∫_0^(2 π) L[g^((n))] d τ . $)

这里 $L$ 是积分掉除 $τ$ 以外所有坐标后的 Lagrangian 密度，$cal(O)_n$ 是由复制流形对复制对称性取商得到的轨形流形 $cal(O)_n equiv M_n \/ Z_n$，边界 $partial cal(O)_n = partial M_1$。关系

#eqn("73", $ I[M_n] = n I[cal(O)_n]_"smooth" $)

对非整数 $n$ 也有良好定义，下文将用它得到 $n arrow.r 1$ 极限或 $n = 1 + ε$ 时 $ε arrow.r 0$ 的 $S_A$。

让我们讨论不同 $n$ 值下的轨形。对 $n = 1$，它等于 CFT 的原始对偶 $cal(O)_1 = M_1$，我们知道它是 $I[g]$ 运动方程的解。由于它使作用量取极值，这意味着

#eqn("74", $ I[cal(O)_(1 + ε)] = I[cal(O)_1] . $)

对 $n != 1$，轨形在 $M_n$ 中 $Z_n$ 不动点位置有锥奇点，亏角为 $2 π(n - 1)\/n$ 或开角 $2 π\/n$。相应曲率奇点正比于亏角，对 $cal(O)_n$ 上求值的引力作用量贡献一项 $I_"sing" tilde ∫_"sing" sqrt(g) R$：

#eqn("75", $ I[cal(O)_n] = I[cal(O)_n]_"smooth" + I_"sing" . $)

第一项包含正则贡献 $I[cal(O)_n]_"smooth" tilde ∫_"cone" \ "sing" sqrt(g) R$。出现在 (73) 中作为光滑左端改写的正是这一调节贡献。

由于锥奇点，$cal(O)_n$ 不是 $I[g]$ 运动方程解，而是存在局域在奇点处的源的 Einstein 方程解。所需源是（(d + 1) 维体中）余维 2 的膜，张力 $T = (n - 1)\/(4 n G)$，作用量 $I_"brane" = T ∫ d^(d-1) y sqrt(h)$，$y$ 与 $h$ 是膜上诱导坐标与度规 [27]。这意味着在壳时

#eqn("76", $ I[cal(O)_n] + I_"brane" = I[cal(O)_n]_"smooth" $)

或换言之 $I_"sing" = -I_"brane"$，这可显式验证。在计算 $I[cal(O)_n]_"smooth"$ 时，可以把其视为在调节锥上积分引力 Lagrangian 而没有奇点贡献 (75)，或等价地视为添加膜 (76)：$∫_"cone" \ "sing" L d τ d r d x = ∫_"cone" L d τ d r d x + ∫_Σ L_"brane" d x$（这里 $L$ 是引力 Lagrangian 密度）。

接着可由 (73) 用 $I[cal(O)_n]_"smooth"$ 写出 $I[M_(1 + ε)]$，再用 (76) 并最终用 (74) 得到

#eqn("77", $ I[M_(1 + ε)] = (1 + ε) I[M_1] + (A[Σ_"min"], 4 G) . $)

最后一项是无张力膜 $ε arrow.r 0$ 极限下的 $I_"brane"$，膜不回作用并停在使其 Nambu-Goto“世界体积”或面积 $A[Σ_"min"]$ 极小的位置 $Σ$。熵 $S_A$ 在 $n = 1 + ε$ 极限下重新表示为

#eqn("78", $ S_A = lim_(ε arrow.r 0) (frac(I[M_(1 + ε)] - I[M_1], ε) - I[M_1]) $)

最终成为

#eqn("79", $ S_A = frac(A[Σ_"min"], 4 G) . $)

这就是空间区域 $A$ 全息纠缠的 Ryu-Takayanagi（RT）公式。它还包含一个同调条件，已在 [39] 中关于 LM 推导讨论过。

#figimg("10", [a 体复制流形 $M_n$（此处按 $n = 4$ 绘制），它在共形边界 $partial M_n$ 上约化为图 7b 的柱面复制流形（抑制 CFT 类空方向），对应 (40) 的密度矩阵 $ρ_A = exp(-β H_τ)$。边界中不可缩圆在体中 $Σ$ 处变为可缩。b 更一般非 U(1) 对称情形 $ρ_A = P exp(∫_0^β d τ H(τ))$ 的体复制流形 $M_n$。], "figures/ch10_fig10.svg", width: 82%)

对一般含时态，面积应按 HRT 公式 [47] 取极值。该协变处方的推导在 [28] 中给出。涉及 Wald 熵 [48,75] 的高阶导数引力推广在 [29] 中导出。

在半经典处理体理论时纳入物质场，会导致体物质熵 $S_m$ 对极值面积的一阶修正 $O(G^0)$ [32,57]。在该阶它与后来提出的 Engelhardt-Wall 公式 [31] 一致，后者适用于体 Planck 常数的任意阶：

#eqn("80", $ S_A = S_"gen"[Σ_"QES"] $)

其中“量子极值曲面” $Σ_"QES"$ 是使体广义熵 $S_"gen" equiv A\/(4 G) + S_m(E_W)$ 取极小的最小余维 2 曲面。这里 $E_W$ 是纠缠楔（entanglement wedge）的简写，定义为受 $A$ 及其 RT 曲面 $Σ$ 限制的体区域，$S_m(E_W)$ 是 $E_W$ 中体物质场的 von Neumann 熵。QES 处方在 [29] 与 [5] 中通过在轨形 $cal(O)_n$ 中复制物质扇区的 $Σ$ 处插入扭曲场导出，另见 [64]。

==== 2.1.1　岛

引力熵公式 (80) 也被应用于全息之外、表现出（某个版本）黑洞信息悖论的设置中，以计算 Hawking 辐射熵。不深入细节，我们概述其思想。

[5] 中考虑的设置是由 Jackiw-Teitelboim 引力 [4,49,71] 的二维 AdS 黑洞解连接到收集黑洞辐射的非引力浴区域。存在大中心荷 $c >> 1$ 的物质 CFT，延伸过引力与非引力区域。浴由一个附着在 AdS 右渐近边界的 $x_z > 0$ Minkowski 几何以及另一个附着在左边的副本组成（图 11a）。可通过在半个 Euclidean $"AdS"_2$ 黑洞解与半个 $x_z > 0$ 柱面上作 Euclidean 演化来制备零时刻态，得到黑洞与浴区域的组合 TFD 态（图 12a）。该设置完全是二维且非全息的，但确实有全息解释 [2,26]：$"AdS"_2$ 区域形成三维 AdS 体的世界端膜。

接着可考虑“辐射”区域 $R$，从类空无穷远延伸到每个浴副本中大于零的 $x_z$ 值。$R$ 中 CFT 场的纠缠 $S_m$ 可用第 1.2 节复制技巧计算。第一步构造由 $n$ 个系统副本组成的复制流形，沿 $R$ 割缝并循环粘合，如图 1a。解析延拓后，可像式 (62) 推导那样得到 $S_m$ 对每个理论副本中向前时间 $t_b$ 的依赖。结果是连续上升的 $S_m(t_b) = (c/3) log(2 cosh t_b)$，即 $R$ 中收集的黑洞辐射的 Hawking 熵。该熵不存在 Page 曲线构成黑洞信息悖论 [3]。

复制流形中的引力区域留给动力学确定其几何，给定在其边缘固定的边界条件。产生 Hawking 熵的复制流形只在沿 $R$ 处有 $n$ 层之间的连接，引力区域不连通。 [5] 的洞见是：当考虑表示副本间（复制对称）虫洞的引力解时，引力区域中 $n$ 层之间的连接也可出现。#footnote[关于虫洞在复制技巧计算中的作用，另见 [65]，综述见 [61]。] 引力区域内层之间的连接沿着称为岛的区域 $I$。在复制流形 $M_n$ 的轨形 $cal(O)_n = M_n \/ Z_n$ 中（图 12b），辐射区域端点 $partial R$ 光滑并带扭曲场（如图 1b），而岛区域端点 $partial I$ 有锥亏（如 (75)–(76)）并同时带扭曲场与膜。第 2.1 节 Lewkowycz-Maldacena 论证的扩展导致熵 $S_R$ 的 QES 公式 (80)，即最小广义熵 [5]：

#eqn("81", $ S_"gen" = frac(Φ(partial I), 4 G) + S_m(R union I) , $)

其中 $Φ$ 是 Jackiw-Teitelboim 伸缩子，$partial I$ 是使 $S_"gen"$ 取极值的位置。带岛的复制流形产生的辐射熵表达式 $S_R$ 在 $t_b$ 大时变得极小，从而给出所寻求的 Page 曲线。

#figcetz("11", [左：Lorentz 号差中辐射熵计算的设置。它由 $"AdS"_2$ 黑洞（蓝）与收集黑洞辐射的浴区域（绿）组成。为可视化可把浴区域视为向后延伸。右：辐射区域 $R$ 及其由公式 (81) 给出的熵，其中包含可能岛区域 $I$ 的贡献。], cetz-fig10-11(), width: 88%)
#figcetz("12", [左：态是黑洞与浴区域的组合 TFD 态，由蓝的图 8c Poincaré 圆盘演化与绿的 (47) 的 $x_z > 0$ 柱面演化组成。右：轨形，在辐射区域 $R$（在 $t_b = 0$）的边界 $partial R$ 处有扭曲场（十字），在可能岛区域 $I$ 的边界 $partial I$ 处有扭曲场以及膜（蓝点）。], cetz-fig10-12(), width: 88%)

=== 2.2　全息纠缠与热熵

本节聚焦第 2.1 节全息纠缠的 U(1) 对称情形，或区间 CFT 纠缠 (28) 的 Ryu-Takayanagi 公式的 Casini-Huerta-Myers 推导 [25]。这将为下一节讨论纠缠第一定律及其引力对偶提供有用直觉。

U(1) 情形的简化在于纠缠映射到热熵，人们可构造第 1.3 节 CFT 讨论的直接全息对偶解释。这将导致图 15 展示图 5 映射的体等价，并使 RT 公式与黑洞熵公式一致。

==== 2.2.1　全息热熵

首先考虑 $(2 + 1)$ 维 BTZ 黑弦解

#eqn("82", $ d s^2 = -(r^2 - r_+^2) d t_S^2 + frac(d r^2, r^2 - r_+^2) + r^2 d x_z^2 $)

视界在 $r = r_+$，AdS 边界在 $r arrow.r oo$，AdS 半径 $l = 1$。坐标范围为 $t_S = -oo .. oo$、$r >= r_+$、$x_z = -oo .. oo$。Euclidean 号差（$t_S = i τ$）中共形边界是 Euclidean 柱面 $d s_"CFT"^2 = d τ^2 + d x_z^2$，Euclidean 时间周期识别 $τ tilde τ + β$。对偶 CFT 中不可缩 $τ$-圆在体中 $r = r_+$ 处变为可缩（那里 $(r^2 - r_+^2) d τ^2 arrow.r 0$）。这一有视界解的典型特征在图 13b 中由 $(r, τ)$ 方向的雪茄几何表示。几何在雪茄尖端附近光滑要求 $τ$ 周期按 $r_+$ 固定为（例如 [16]）

#eqn("83", $ β = frac(2 π, r_+) . $)

这是黑弦的逆 Hawking 温度，图 13 所示实心柱面的 Euclidean 引力路径积分 $Z_"grav"(β)$ 被解释为热配分函数 $"tr" ρ_"grav"$。相应熵

#eqn("84", $ S_"thermal" = (1 - β partial_β) log Z_"grav"(β) $)

是 CFT 热熵 (41) 的全息对偶。它可用不同方式计算，例如 [8] 中作了很好总结。原始 Gibbons-Hawking 方法 [37] 采用“在壳方法”：当 $β$ 变化时，黑洞质量（从而视界半径 $r_+$）也变化，使得在壳关系 (83) 保持。在壳作用量 $-log Z_"grav"(β)$ [7,43] 的变化随后给出著名的黑洞 Bekenstein-Hawking 熵：

#eqn("85", $ S_"thermal" = frac(A_h, 4 G) , $)

其中 $A_h$ 是视界面积。另一种选择是“离壳方法”：只变化 $β$ 时，雪茄尖端变为锥奇点。如第 2.1 节详述，这种奇异几何不满足（无源）引力运动方程。于是可把式 (84) 用锥超额 $ε$ 写出（$δ β\/β = δ ε$ [8,62]）：

#eqn("86", $ S_"thermal" = (1 - ε partial_ε) log "tr" ρ_"grav"^(1 + ε)|_(ε arrow.r 0) = (1 - n partial_n) log "tr" ρ_"grav"^n|_(n arrow.r 1) , $)

在 $n = 1 + ε$ 时重现复制技巧公式 (66)。事实上，此方法中 Gibbons-Hawking 熵推导约化为第 2.1 节引力复制技巧的特例：熵的结果 (79) 约化为 (85)。它是特例，因为引力解 (82) 具有 U(1) Killing 矢量 $partial_(t_S)$，描述处于热平衡的系统。

==== 2.2.2　由热熵论证得到 Ryu-Takayanagi 公式

BTZ 弦时空 (82) 只是三维 AdS 的另一种（即双曲）切片。到 Poincaré 坐标中 AdS 的显式坐标变换

#eqn("87", $ d s^2 = frac(1, Z^2) (d Z^2 - d t^2 + d x^2) $)

例如在 [6] 附录中给出（通过嵌入坐标）。它渐近约化为 Rindler 到 Minkowski 坐标变换 $x = e^(x_z) cosh t_S$、$t = e^(x_z) sinh t_S$。在 BTZ 切片中，$"AdS"_3$ 的等时切片如图 14 所示，BTZ 弦度规 (82) 覆盖其中一半。渐近地，这意味着平面的半空间（可称为图 5b 中区域 $A$）由 BTZ 弦坐标 $x_z = -oo .. oo$ 的全范围描述。这示于图 15b 与 c。事实上，图 5 中把二维 CFT 中区间 $A$ 映射到辅助温度 $T$ 下整个系统尺寸所需的每个共形变换，都对偶于一个 AdS 体坐标变换。这在图 15 中说明，提供了图 5 在 Euclidean 号差中的全息对偶解释。从图 15a 到 15b 的显式体坐标变换（对偶于把区间共形映射到半直线）也可在 [25] 中找到。#footnote[虽然为具体起见我们限于 $"AdS"_3$/$"CFT"_2$，[25] 的讨论对任意维成立。]

到达图 15c 后，区间 $A$ 的纠缠 $S_A$ 等于由具有 Hawking 温度 $T$ 的 BTZ 弦几何的 Bekenstein-Hawking 公式 (85) 给出的热熵 $S_"thermal"$。即 $S_A$ 通过 BTZ 视界面积在全息上计算。在图 15c 映射回图 15a 坐标下，视界映射到 RT 极小曲面；RT 处方通过找到对偶于 Holzhey 等人 [46] 共形变换的体变换，并结合计算热熵的全息处方 (85)，得到证明。RT 测地线长度发散，因为它延伸到边界，如应得地反映 $S_A$ 的 UV 发散。这与平面 BTZ 弦几何面积发散一致，而与 BTZ 黑洞（由 AdS 取商得到）的有限面积不同。

由 (86) 清楚可见，上述 Casini-Huerta-Myers 对 RT 猜想的证明构成第 2.1 节体复制证明的一个特殊 U(1) 对称情形，RT 曲面由 U(1) 不动点或更一般 $Z_n$ 不动点提供。由连续性，终止于边界 $partial A$ 处 $Z_n$ 不动点的 RT 曲面由体中 $Z_n$ 不动点集合组成。

对图 15 中每个 Euclidean 体图像，图 16 给出相应 Lorentz 图像。在 Lorentz 号差中，Poincaré 坐标 $(Z, t, x)$ 覆盖 AdS-Poincaré 视界内的 AdS 区域。该视界在图 6a Minkowski 时空 Penrose 图的类空边界处与 AdS 边界相交，BTZ 弦坐标描述每个 Rindler 楔的体对偶。

#figimg("13", [a 图 7a 的热 CFT 配分函数通过 AdS/CFT 等于 AdS 引力黑弦解的热配分函数 $Z_"grav"(β)$，由相应实心柱面表示。b 实心柱面的 $(r, τ)$ 切片画成雪茄，U(1) 不动点在 $r = r_+$，或 Poincaré 圆盘 $d s^2 = 4 d w d overline(w) \/ (1 - w overline(w))^2$，$w = (r - r_+)\/(r + r_+) exp(i r_+ τ)$。], "figures/ch10_fig13.svg", width: 84%)

#figimg("14", [双曲坐标中 $"AdS"_3$ 的 Poincaré 圆盘等时切片，显示常数 $r$ 线（实）与常数 $x_z$ 线（虚线）。BTZ 弦度规 (82) 覆盖圆盘的一半。], "figures/ch10_fig14.svg", width: 46%)

#figimg("15", [图 5 中二维 CFT 设置在 Euclidean 号差中的 AdS（a 与 b）与 BTZ 弦对偶（c）。它们通过边界共形映射或体坐标变换相联系。CFT 区域 $A$ 为红色，补区域 $overline(A)$ 为绿色，RT 曲面 $r = r_+$ 为蓝色。], "figures/ch10_fig15.svg", width: 86%)
#figimg("16", [图 5 中二维 CFT 设置在 Lorentz 号差中的 AdS（a 与 b）与 BTZ 弦对偶（c）。AdS-Poincaré 坐标 $(t, x)$ 覆盖 Poincaré 视界内柱面区域。$A$（红）的纠缠楔（浅蓝阴影）映射到 BTZ 弦几何的视界外区域。最右图中为展示方便紧致化了空间坐标，因为这样最清楚显示 U(1) 情形中 RT 处方背后 Bekenstein-Hawking 熵灵感变得明确。不过此图中坐标 $x_z$ 仍应视为从 $-oo$ 到 $oo$，无限多次覆盖柱面，因此图 c 中视界面积仍然发散。], "figures/ch10_fig16.svg", width: 86%)

=== 2.3　由 CFT 纠缠得到引力运动方程

RT 公式给 CFT 纠缠一个迷人的几何解释。现在体几何必须满足 Einstein 方程，本节给出引力动力学纠缠解释背后的基本思想。首先聚焦全息术，最后小节评论非全息背景中的类似思想。

==== 2.3.1　全息涌现引力

*体度规运动方程*

我们可以考虑图 16c 的 BTZ 弦黑洞的黑色热力学第一定律 [11]：

#eqn("88", $ δ M = T δ S_"thermal" , $)

其中 $T = 1\/(2 π)$（对应 (40) 中取 $κ = 1$）。式 (88) 表达黑洞质量微小变化如何与其熵变化相关。由于它联系 Einstein 方程的两个解（一个质量 $M$，一个质量 $M + δ M$），第一定律是在壳表达式，等价于线性化 Einstein 方程。这在 Iyer-Wald 形式体系 [48,75] 中精确化。本质上，该形式体系把黑洞第一定律 (88) 写成 Stokes 方程 $δ E_oo - δ E_h = 0$，$E_oo$ 与 $E_h$ 是无穷远与视界处能量。然而它有效范围远超上述情形，允许对任何具有微分同胚不变 Lagrangian 的引力理论，写出表达运动方程解在所选区域中能量守恒的引力第一定律。例如，Iyer-Wald 形式体系可直接应用于图 16a 中纠缠楔区域。事实上，我们很快将把黑洞第一定律 (88) 解释为 $A$ 的纠缠楔的引力第一定律。这里为具体起见聚焦最直观的 U(1) 对称情形，其中纠缠楔映射到黑洞视界外区域。

现在可以问引力定律 (88) 的对偶 CFT 解释是什么。由 Bekenstein-Hawking 公式 (85) 与图 16 映射，即由 AdS/CFT 的 RT 公式，(88) 右端等于 $S_A\/(2 π)$，即区域 $A$ 的真空纠缠熵。左端质量 $M$ 通过积分 Brown-York 应力张量获得，它在 AdS/CFT 中被认定是 CFT 应力张量期望值 [7]，因此用边界 Rindler Hamiltonian 表示 $δ M = δ H_(t_S)$。由于 Bisognano-Wichmann 结果 (40)（$τ$ 为 Euclidean Rindler 时间 $τ = -i t_S$），Rindler Hamiltonian 等于（差一个归一化常数）$1\/(2 π)$ 乘以“模 Hamiltonian” $H_"mod,A"$，后者是通过把真空 CFT 态的半正定约化密度矩阵 $ρ_A$ 写成

#eqn("89", $ ρ_A = frac(e^(-H_"mod,A"), "tr" e^(-H_"mod,A")) $)

形式定义的算符。对黑洞第一定律 (88) 两边使用 AdS/CFT 字典后，用 CFT 纠缠概念它现在读作

#eqn("90", $ δ chevron.l H_"mod,A" chevron.r = δ S_A . $)

这是称为“纠缠第一定律” [12,56,76] 的关系，因其与热力学第一定律的相似性以及在此情形中的联系。结论是：体中的引力第一定律，即与 $A$ 的纠缠楔区域相关的定律，对应 CFT 中的纠缠第一定律。于是从 CFT 视角，纠缠第一定律 (90) 对对偶体理论施加线性化 Einstein 方程。在这个意义上，可以说在 AdS/CFT 中引力从纠缠涌现 [33,56,74]。

体物质可在体理论的半经典处理中纳入，导致对第一定律 (88) 的额外物质能量贡献 $δ M = T δ S + δ E_m$。若把 RT 处方修正为包括体物质熵贡献，引力第一定律仍与纠缠第一定律一致，这正是 FLM [32] 与 QES [31] 处方的提议。

*体物质运动方程*

我们讨论了引力理论中几何运动方程如何可被认为具有熵起源。人们也可问体物质自由度的运动方程，以及在多大程度上可用边界纠缠陈述描述它们。为具体起见考虑自由体标量场 $φ$，可考虑它在总 CFT 模 Hamiltonian 作用下的行为，对给定 CFT 区域 $A$ 定义为差 $H_"mod,A"^"tot" equiv H_"mod,A" - H_"mod,overline(A)"$。它是可写成 CFT 共形生成元 $L_0$、$L_1$ 与 $L_(-1)$ 线性组合的算符 [77]。得到所谓 JLMS 结果 [52,53]：

#eqn("91", $ [H_"mod,A"^"tot", φ] = cal(L)_ξ φ $)

其中 $cal(L)_ξ$ 是沿方向 $ξ$ 的 Lie 导数，$ξ$ 是在 $A$ 纠缠楔中作用并在 RT 曲面上为零的 AdS Killing 矢量。于是可论证 [20]，写成 $"EOM" = 0$ 形式的 $φ$ 体运动方程也应满足

#eqn("92", $ [H_"mod,A"^"tot", "EOM"] = cal(L)_ξ ("EOM") . $)

这给出 CFT 中模 Hamiltonian 条件与体物质运动方程之间的一致性条件，强烈约束后者。对电磁或引力相互作用的体标量场，JLMS 条件 (91) 右端会被修正，反映此类体对象的非局域性。特别地，三维中引力相互作用标量场的体运动方程满足 (92)，其中 $ξ$ 等于 $ξ_"Ban"$，即 Bañados 几何的渐近 Killing 矢量 [10]。

==== 2.3.2　非全息涌现引力

Einstein 方程与熵定律之间联系的思想可追溯到 Jacobson 的开创性工作 [50]。其现代纠缠熵版本在 [51] 中讨论，描述给定 CFT（在 $d > 2$ 维）如何可通过施加“最大真空纠缠条件”耦合到同维数引力理论。这一陈述与第 2.3.1 节关于全息涌现引力的陈述类似，可追溯到用纠缠重新解释引力第一定律 [15,51]。Jacobson 由最大真空纠缠涌现引力的二维版本已在 [19] 中讨论，另见 [63,64]；对有边界 CFT 的 Jackiw-Teitelboim 引力熵涌现的密切相关描述在 [21] 中给出。

#heading(level: 2)[致谢]

感谢我在迷人的纠缠与全息世界中的合作者，以及更广泛的朋友与同事。特别感谢 Vincent Callebaut 绘制图表。部分由德国研究基金会（DFG）Projektnummer 277101999 – TRR 183（项目 A03 与 B01）资助。

== 参考文献

#reflist[
#refitem(1, [I. Affleck, Phys. Rev. Lett. 56, 746–748 (1986)])
#refitem(2, [A. Almheiri, R. Mahajan, J. Maldacena, Y. Zhao, JHEP 3, 149 (2020)])
#refitem(3, [A. Almheiri, R. Mahajan, J. Maldacena, Islands outside the horizon (2019)])
#refitem(4, [A. Almheiri, J. Polchinski, JHEP 11, 014 (2015)])
#refitem(5, [A. Almheiri, T. Hartman, J. Maldacena, E. Shaghoulian, A. Tajdini, JHEP 5, 013 (2020)])
#refitem(6, [C. Asplund, N. Callebaut, C. Zukowski, JHEP 9, 154 (2016)])
#refitem(7, [V. Balasubramanian, P. Kraus, Commun. Math. Phys. 208, 413–428 (1999)])
#refitem(8, [V. Balasubramanian, B. Czech, B. Chowdhury, J. Boer, JHEP 10, 220 (2013)])
#refitem(9, [M. Banados, C. Teitelboim, J. Zanelli, Phys. Rev. Lett. 69, 1849–1851 (1992)])
#refitem(10, [M. Banados, AIP Conf. Proc. 484, 147–169 (1999)])
#refitem(11, [J. Bardeen, B. Carter, S. Hawking, Commun. Math. Phys. 31, 161–170 (1973)])
#refitem(12, [E. Bianchi, Horizon entanglement entropy and universality of the graviton coupling (2012)])
#refitem(13, [J. Bisognano, E. Wichmann, J. Math. Phys. 17, 303–321 (1976)])
#refitem(14, [H. Bloete, J. Cardy, M. Nightingale, Phys. Rev. Lett. 56, 742–745 (1986)])
#refitem(15, [P. Bueno, V. Min, A. Speranza, M. Visser, Phys. Rev. D 95, 046003 (2017)])
#refitem(16, [M. Cadoni, M. Melis, Found. Phys. 40, 638–657 (2010)])
#refitem(17, [P. Calabrese, J. Cardy, J. Stat. Mech. 406, P06002 (2004)])
#refitem(18, [P. Calabrese, J. Cardy, J. Phys. A 42, 504005 (2009)])
#refitem(19, [N. Callebaut, JHEP 2, 153 (2019)])
#refitem(20, [N. Callebaut, G. Lifschytz, JHEP 8, 289 (2022)])
#refitem(21, [N. Callebaut, H. Verlinde, JHEP 5, 045 (2019)])
#refitem(22, [J. Camps, JHEP 3, 070 (2014)])
#refitem(23, [J. Cardy, O. Castro-Alvaredo, B. Doyon, J. Statist. Phys. 130, 129–168 (2008)])
#refitem(24, [J. Cardy, Conformal Field Theory and Statistical Mechanics, Les Houches Summer School: Session 89: Exacts Methods In Low-Dimensional Statistical Physics And Quantum Computing (2008)])
#refitem(25, [H. Casini, M. Huerta, R. Myers, JHEP 5, 036 (2011)])
#refitem(26, [H. Chen, R. Myers, D. Neuenfeld, I. Reyes, J. Sandor, JHEP 10, 166 (2020)])
#refitem(27, [X. Dong, Nature Commun. 7, 12472 (2016)])
#refitem(28, [X. Dong, A. Lewkowycz, M. Rangamani, JHEP 11, 028 (2016)])
#refitem(29, [X. Dong, A. Lewkowycz, JHEP 1, 081 (2018)])
#refitem(30, [X. Dong, D. Harlow, D. Marolf, JHEP 10, 240 (2019)])
#refitem(31, [N. Engelhardt, A. Wall, JHEP 1, 073 (2015)])
#refitem(32, [T. Faulkner, A. Lewkowycz, J. Maldacena, JHEP 11, 074 (2013)])
#refitem(33, [T. Faulkner, M. Guica, T. Hartman, R. Myers, M. Van Raamsdonk, JHEP 3, 051 (2014)])
#refitem(34, [D. Fursaev, S. Solodukhin, Phys. Rev. D 52, 2133–2143 (1995)])
#refitem(35, [D. Fursaev, JHEP 9, 018 (2006)])
#refitem(36, [D. Fursaev, A. Patrushev, S. Solodukhin, Phys. Rev. D 88, 044054 (2013)])
#refitem(37, [G. Gibbons, S. Hawking, Phys. Rev. D 15, 2752–2756 (1977)])
#refitem(38, [G. Gibbons, S. Hawking, M. Perry, Nucl. Phys. B 138, 141–150 (1978)])
#refitem(39, [F. Haehl, T. Hartman, D. Marolf, H. Maxfield, M. Rangamani, JHEP 5, 023 (2015)])
#refitem(40, [D. Harlow, Rev. Mod. Phys. 88, 015002 (2016)])
#refitem(41, [J. Hartle, S. Hawking, Phys. Rev. D 13, 2188–2203 (1976)])
#refitem(42, [T. Hartman, J. Maldacena, JHEP 5, 014 (2013)])
#refitem(43, [T. Hartman, Lectures on Quantum Gravity and Black Holes])
#refitem(44, [M. Headrick, Phys. Rev. D 82, 126010 (2010)])
#refitem(45, [M. Headrick, Lectures on Entanglement Entropy in Field Theory and Holography (2019)])
#refitem(46, [C. Holzhey, F. Larsen, F. Wilczek, Nucl. Phys. B 424, 443–467 (1994)])
#refitem(47, [V. Hubeny, M. Rangamani, T. Takayanagi, JHEP 7, 062 (2007)])
#refitem(48, [V. Iyer, R. Wald, Phys. Rev. D 50, 846–864 (1994)])
#refitem(49, [R. Jackiw, Nucl. Phys. B 252, 343–356 (1985)])
#refitem(50, [T. Jacobson, Phys. Rev. Lett. 75, 1260–1263 (1995)])
#refitem(51, [T. Jacobson, Phys. Rev. Lett. 116, 201101 (2016)])
#refitem(52, [D. Jafferis, A. Lewkowycz, J. Maldacena, S. Suh, JHEP 6, 004 (2016)])
#refitem(53, [D. Kabat, G. Lifschytz, JHEP 5, 017 (2019)])
#refitem(54, [R. Laflamme, Nucl. Phys. B 324, 233–252 (1989)])
#refitem(55, [F. Larsen, F. Wilczek, Ann. Phys. 243, 280–298 (1995)])
#refitem(56, [N. Lashkari, M. McDermott, M. Van Raamsdonk, JHEP 4, 195 (2014)])
#refitem(57, [A. Lewkowycz, J. Maldacena, JHEP 8, 090 (2013)])
#refitem(58, [J. Maldacena, Adv. Theor. Math. Phys. 2, 231–252 (1998)])
#refitem(59, [J. Maldacena, JHEP 4, 021 (2003)])
#refitem(60, [P. Martin, J. Schwinger, Phys. Rev. 115, 1342–1373 (1959)])
#refitem(61, [T. Mertens, G. Turiaci, Solvable Models of Quantum Black Holes: A Review on Jackiw-Teitelboim Gravity (2022)])
#refitem(62, [W. Nelson, Phys. Rev. D 50, 7400–7402 (1994)])
#refitem(63, [J. Pedraza, A. Svesko, W. Sybesma, M. Visser, JHEP 12, 134 (2021)])
#refitem(64, [J. Pedraza, A. Svesko, W. Sybesma, M. Visser, Phys. Rev. D 105, 126010 (2022)])
#refitem(65, [G. Penington, S. Shenker, D. Stanford, Z. Yang, JHEP 3, 205 (2022)])
#refitem(66, [J. Polchinski, String Theory. Vol. 1: An Introduction to the Bosonic String (Cambridge University Press, 2007)])
#refitem(67, [S. Ryu, T. Takayanagi, Phys. Rev. Lett. 96, 181602 (2006)])
#refitem(68, [S. Ryu, T. Takayanagi, JHEP 8, 045 (2006)])
#refitem(69, [S. Solodukhin, Living Rev. Rel. 14, 8 (2011)])
#refitem(70, [Y. Takahasi, H. Umezawa, Collect. Phenom. 2, 55–80 (1975)])
#refitem(71, [C. Teitelboim, Phys. Lett. B 126, 41–45 (1983)])
#refitem(72, [W. Unruh, Phys. Rev. D 14, 870 (1976)])
#refitem(73, [W. Unruh, N. Weiss, Phys. Rev. D 29, 1656 (1984)])
#refitem(74, [M. Van Raamsdonk, Gen. Rel. Grav. 42, 2323–2329 (2010)])
#refitem(75, [R. Wald, Phys. Rev. D 48, R3427–R3431 (1993)])
#refitem(76, [G. Wong, I. Klich, L. Pando Zayas, D. Vaman, JHEP 12, 020 (2013)])
#refitem(77, [J. Boer, F. Haehl, M. Heller, R. Myers, JHEP 8, 162 (2016)])
]
