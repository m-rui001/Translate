// 第 9 章 通过 PDE 约束优化从对比成像识别速度场
#import "../template.typ": *
#import "refs_ch09.typ": refs-ch09

= 第 9 章　通过 PDE 约束优化从对比成像识别速度场

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Marie E. Rognes]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　重复对比增强磁共振成像正在发展成为一种研究人脑分子入口与清除路径的技术，其中许多输运参数未知。该方法提供一系列图像，以高空间分辨率和低时间分辨率表示对比剂浓度 $c$。一个自然的问题是：这些成像数据能否以及在多大程度上通过反问题计算建模为分子输运参数提供信息？更具体地，我们在此提出：给定在 $t_1$ 与 $t_2$ 测得的浓度场 $c_1$ 与 $c_2$，是否存在一个速度场 $phi$ 把 $t_1$ 时的 $c_1$ 输运为 $t_2$ 时的 $c_2$？本章快速而实用地介绍解决这一最优输运问题的不同方法，包括每种方法在 FEniCS 软件中的实现。
]

== 9.1　引言

给定一对表示浓度场 $c_1 = c_1(x)$ 与 $c_2 = c_2(x)$（定义在 $x in Omega subset RR^d$ 上、分别在时刻 $t_1$ 与 $t_2$）的图像，我们能否识别一个向量场 $phi = phi(x)$ 把 $c_1$ 映射为 $c_2$？当利用对比增强磁共振成像为脑内分子输运的计算模型提供信息时，就会遇到这一问题设置（Ringstad et al., 2018; Vinje et al., 2023）。它也是图像处理中的经典问题，称为光流问题（例如，参见 Wildes et al. (2000) 那篇非常易读的论文）。确定光流已有若干基于物理（以及非基于物理）的方法；关键思想是利用质量连续性方程约束速度向量场，并结合例如动能的最小化（Benamou and Brenier, 2000）。

在脑溶质输运与清除的背景下，Tannenbaum 及其合作者（Ratner et al., 2015, 2017）率先使用基于光流的方法从一系列双光子荧光显微图像中提取类淋巴流场。如 Mueller 等（2013）所述，他们的方法通过基于最优质量输运（OMT）的光流方法来估计流场。最近，Vinje 等（2023）使用最优对流—扩散（OCD）方法从对比增强磁共振图像中量化了人脑溶质清除过程中的组织间液流速。本章给出两种方法的数学与数值表述，并在一个构造的对流—扩散示例中比较它们识别速度场的精度。数值实现基于 FEniCS 与 dolfin-adjoint 有限元及基于伴随的优化软件（Alnæs et al., 2015; Farrell et al., 2013; Mitusch et al., 2019），并且可免费获取（Rognes, 2024）。

== 9.2　流场估计的数学模型

设 $Omega$ 是 $RR^d$（$d = 1, 2, 3$）中有界开区域，坐标为 $x$，$t in (t_1, t_N)$。一般地，我们的目标是从时刻 $t_n$ 的溶质浓度或信号强度图像离散序列 $c_n = c_n(x)$（$n = 1, 2, ..., N$）中识别流（向量）场 $phi = phi(x, t)$。为表述简洁，令 $N = 2$，并记 $tau = t_2 - t_1$。

=== 9.2.1　光流与最优质量输运

我们首先考虑光流的最优质量输运方法（Mueller et al., 2013）。假定浓度 $c$ 由速度场 $phi$ 的输运遵循连续性方程：

#eq("9.1", $ f(c, phi) equiv c_t + "div"(c phi) = 0 quad "in" Omega, quad t > 0. $)

我们定义与 $c$ 和 $phi$ 相关的动能：

#eqn($ R(c, phi) = integral_(t_1)^(t_2) integral_Omega phi dot.op phi c d x d t, $)

它起正则化项或先验的作用。OMT 问题现在是寻找 $phi = phi(x, t)$ 使

#eq("9.2", $ min_phi 1/2 integral_(t_1)^(t_2) integral_Omega f(c, phi)^2 d x d t + 1/2 alpha R(c, phi) $)

最小，其中 $c(t_1) = c_1$、$c(t_2) = c_2$，$alpha > 0$ 为参数。该表述的变体容易由不同正则化泛函 $R$ 的选择得到。例如，Mueller 等（2013）还考虑了具有 $L^2$ 正则化的版本 $R(c, phi) = integral_0^T integral_Omega phi dot.op phi d x d t$，他们用时间与空间有限差分的“先离散后最小化”方法数值求解。这里我们考虑一个修正表述，改用空间变分形式与有限元。为此，我们用中点法则对 (9.2) 时间离散，即把时间积分近似为

#eqn($ integral_(t_1)^(t_2) f(t) d t approx tau f(t_(1\/2)), $)

其中 $t_(1\/2) = 1/2 (t_1 + t_2)$ 是时间区间中点。我们用自然的一阶近似

#eqn($ c_t approx (c_2 - c_1)/tau equiv delta c $)

逼近时间导数，然后把 $phi$ 近似为时间常数，取其中心值 $phi(x) approx phi(x, t_(1\/2))$，并引入平均浓度

#eqn($ overline(c) equiv 1/2 (c_1 + c_2). $)

由于 $c_1$ 与 $c_2$ 已知，$overline(c)$ 与 $delta c$ 是已知（计算得到）的场。时间离散的 OMT 最小化问题则为：

#eq("9.3", $ min_phi M(phi) = 1/(2 tau) integral_Omega (delta c + "div"(phi overline(c)))^2 d x + alpha integral_Omega (phi dot.op phi) overline(c) d x. $)

最小化问题 (9.3) 的最优解满足 Euler–Lagrange 方程，涉及 $M$ 沿方向 $psi = psi(x)$ 的 Gateaux 导数：$partial/(partial epsilon) M(phi + epsilon psi)|_(epsilon=0) = 0$。计算 Gateaux 导数，得

#eqn($
partial/(partial epsilon) M(phi + epsilon psi)|_(epsilon=0) &= partial/(partial epsilon) [ 1/(2 tau) integral_Omega (delta c + "div"((phi + epsilon psi) overline(c)))^2 d x + alpha integral_Omega ((phi + epsilon psi) dot.op (phi + epsilon psi)) overline(c) d x ]_(epsilon=0) \
&= 1/(2 tau) integral_Omega 2 (delta c + "div"(overline(c) phi)) ("div"(overline(c) psi)) d x + alpha integral_Omega 2 phi dot.op psi overline(c) d x \
&= tau integral_Omega (delta c + "div"(overline(c) phi)) ("div"(overline(c) psi)) d x + alpha integral_Omega phi dot.op psi overline(c) d x.
$)

所得 OMT 变分问题为：求 $phi in V$，使得对所有 $psi in V$

#eq("9.4", $ a(phi, psi) equiv chevron.l "div"(overline(c) phi), "div"(overline(c) psi) chevron.r + alpha chevron.l overline(c) phi, psi chevron.r = - chevron.l delta c, "div" overline(c) psi chevron.r equiv L(psi), $)

其中我们引入了 $L^2(Omega)$ 内积的常见记号 $chevron.l phi, psi chevron.r = integral_Omega phi dot.op psi d x$。这是一个线性变分问题，可用例如 FEniCS 中直接的有限元技术数值求解。

为了也包含扩散输运，我们可以把 (9.1) 换成对流—扩散方程（详见下文）。与上面 OMT 表述相同的步骤同样导出关于 $phi$ 的线性变分问题，但现在还涉及 $overline(c)$ 的二阶导数。对低正则性数据（例如含噪声图像）计算此类项会带来额外挑战。

=== 9.2.2　最优对流—扩散表述

本着 Glowinski 等（2022）与 Andreev 等（2015）的精神，另一种方法是定义一个双线性最优控制问题，其中最终浓度与对流速度都被视为变量。这种表述便于同时考虑扩散和/或反应项。

于是，考虑对流—扩散方程

#eq("9.5", $ F(c, phi) equiv c_t + "div"(phi c) - "div"(D nabla c) = 0 quad "in" Omega, quad t > 0 $)

并假定给定了 $t_1$、$t_2$ 处的浓度观测 $c_1, c_2$。我们现在关心同时满足 (9.5) 并最佳匹配观测的 $c$ 与 $phi$——即 $c$ 与 $phi$ 使数据不匹配目标泛函 $J$ 最小：

#eq("9.6", $ J(c, phi) = 1/2 ||c(t_2) - c_2||_(L^2(Omega))^2 + R(c, phi), $)

其中 $c_2$ 是给定数据场，$c(t_2)$ 是 (9.5) 在 $t = t_2$ 的解，$R$ 仍表示正则化项或先验。具体而言，所关注的最小化问题为

#eqn($ min_(c, phi) J(c, phi) quad "such that" quad F(c, phi) = 0, quad c(t_1) = c_1, $)

其中我们也把 $t_1$ 的观测作为 $c$ 的初始条件施加。注意当 $F$ 作为 $c$ 与 $phi$ 的函数时是非线性的。在优化文献中，带有乘性控制变量（此处为 $phi$）的模式称为双线性控制问题。利用 Lagrange 乘子技术（Hinze et al., 2008），引入由下式定义的 Lagrangian $L$：

#eq("9.7", $ L(c, phi, y) = J(c, phi) - chevron.l F(c, phi), y chevron.r_(Y times Y^*) = 1/2 ||c(t_2) - c_2||_(L^2(Omega))^2 + R(c, phi) + chevron.l c_t + "div"(phi c) - "div"(D nabla c), y chevron.r_(Y times Y^*). $)

用隐式 Euler 格式对 Lagrangian (9.7) 时间离散并使用与给定数据相同的时间分辨率后，只需计算单个（时间上的）近似 $c(x) = c(x, t_2)$、$phi(x) = phi(x, t)$ 与 $y(x) = y(x, t)$。此外，我们把 $Y^* times Y$ 对偶配对与 $L^2(Omega)$ 内积（记为 $chevron.l dot.op, dot.op chevron.r$）等同，得到时间离散 Lagrangian：

#eqn($ L_tau (c, phi, y) = 1/2 ||c - c_2||_(L^2(Omega))^2 + R(c, phi) + chevron.l tau^(-1)(c - c_1) + "div"(phi c) - "div"(D nabla c), y chevron.r_(L^2(Omega)). $)

现在，我们再次对 $L_tau$ 关于 $c$、$phi$、$y$ 取 Gateaux 导数以导出最优性条件。首先关于 $y in Y$ 求导给出状态方程：

#eqn($ partial/(partial y) L_tau (c, phi, y)[d y] = chevron.l tau^(-1) c + "div"(phi c) - "div"(D nabla c) - tau^(-1) c_1, d y chevron.r. $)

接着关于 $c in C subset.eq H^1(Omega)$ 沿方向 $d c in C$ 求导给出伴随方程：

#eqn($ partial/(partial c) L_tau (c, phi, y)[d c] = chevron.l c - c_2, d c chevron.r_(L^2(Omega)) + R_c (c, phi)[d c] + chevron.l tau^(-1) d c + "div"(phi d c) - "div"(D nabla d c), y chevron.r. $)

关于 $phi in Q subset.eq H("div", Omega)$ 沿方向 $d phi in Q$ 求导给出

#eqn($ partial/(partial phi) L_tau (c, phi, y)[d phi] = R_phi (c, phi)[d phi] + chevron.l "div"(c d phi), y chevron.r. $)

最后，我们需要选择正则化项 $R$。Andreev 等（2015）考虑了 $H("div")$ 正则化，这是速度场非常自然的 Sobolev 空间设置。为强制更多正则性，这里我们使用 $H^1$ 正则化：

#eqn($ R(c, phi) = R(phi) = 1/2 alpha (||phi||^2 + ||nabla phi||^2), $)

其中 $alpha >= 0$ 为正则化参数。因此 $R_c = 0$，而

#eqn($ R_phi (c, phi)[d phi] = alpha (chevron.l phi, d phi chevron.r + chevron.l nabla phi, nabla d phi chevron.r). $)

在做了这些假设并重命名检验函数后，我们得到如下时间无关但非线性的控制方程组，其中求 $c in C$、$phi in Q$、$y in Y$ 使得

#eqn($
chevron.l c, d chevron.r + chevron.l tau^(-1) d + "div"(phi d) - "div"(D nabla d), y chevron.r &= chevron.l c_2, d chevron.r, \
chevron.l "div"(c psi), y chevron.r + alpha (chevron.l phi, psi chevron.r + chevron.l nabla phi, nabla psi chevron.r) &= 0, \
chevron.l tau^(-1) c + "div"(phi c) - "div"(D nabla c), z chevron.r &= chevron.l tau^(-1) c_1, z chevron.r
$)

对所有 $d in C$、$z in Y$ 与 $psi in Q$ 成立。为降低正则性要求，我们对二阶导数分部积分。为处理由此产生的边界项，我们为浓度 $c$ 规定 Dirichlet 边界条件，并为伴随场 $y$ 规定相应的齐次 Dirichlet 条件：

#eqn($ c = c_2 quad y = 0 quad "on" partial Omega. $)

总之，对 OCD 方法，我们求解如下非线性变分表述：给定图像数据 $c_1, c_2 in L^2(Omega)$、时间步 $tau > 0$、扩散张量 $D in L^2(Omega)$、正则化参数 $alpha >= 0$，求 $c in H_(c_1)^1 (Omega)$、$y in H_0^1(Omega)$、$phi in H^1(Omega; RR^d)$ 使得

#eq("9.9a", $ chevron.l c, d chevron.r + chevron.l tau^(-1) d + "div"(phi d), y chevron.r + chevron.l D nabla d, nabla y chevron.r = chevron.l c_2, d chevron.r, $, above: 0.5em, below: 0.12em)
#eq("9.9b", $ chevron.l "div"(c psi), y chevron.r + alpha (chevron.l phi, psi chevron.r + chevron.l "div" phi, "div" psi chevron.r) = 0, $, above: 0.12em, below: 0.12em)
#eq("9.9c", $ chevron.l tau^(-1) c + "div"(phi c), z chevron.r + chevron.l D nabla c, nabla z chevron.r = chevron.l tau^(-1) c_1, z chevron.r $, above: 0.12em, below: 0.5em)

对所有 $d in H^1(Omega)$、$z in H_0^1(Omega)$、$psi in H^1(Omega; RR^d)$ 成立。我们用连续分片线性元对所有场离散该变分表述，并用 Newton 法求解所得非线性代数方程组。图像数据 $c_1$ 作为 $c$ 的初值、$phi = 0$ 作为 $phi$ 的初值，提供了自然的初始猜测。

=== 9.2.3　约化最优对流—扩散（rOCD）表述

与通过“全同时”Lagrange 乘子方法 (9.9) 求解 OCD 优化问题不同，我们可以考虑迭代的所谓约化方法（Farrell et al., 2013; Hinze et al., 2008）。为此，我们引入约化目标泛函 $tilde(J)$：把 $J$（见 (9.6)）仅视为控制参数 $phi$ 的函数，目标是寻找使 $tilde(J)$ 最小的 $phi$：

#eq("9.10", $ min_phi tilde(J)(phi) = J(c(phi), phi). $)

对流—扩散方程 (9.5) 定义了映射 $phi |-> c(phi)$。

为了数值求解 rOCD 问题，我们再次从 $t_1$ 到 $t_2$ 对对流—扩散方程时间离散，为简单起见仍使用图像之间的区间作为时间步 $tau = t_2 - t_1$。用隐式 Euler 格式，关于 $c approx c(t_2)$ 的方程变为

#eq("9.11", $ c - tau ("div"(phi c) - "div"(D nabla c)) = c_1 $)

初始条件为 $c(t_1) = c_1$。为了在空间上离散 (9.11)，我们可以使用标准有限元变分表述，并在 $partial Omega$ 上施加 Dirichlet 边界条件 $c = c_2$（见 9.2.2 节）。

然后我们可以用标准（无约束）优化算法求解优化问题 (9.10)，例如 Newton 或拟 Newton 方法（Al-Baali et al., 2014），如流行的 L-BFGS 算法（Liu and Nocedal, 1989）。在实践中，通过 dolfin-adjoint 库并分别以 FEniCS 或 Firedrake 作为有限元后端，很容易完成（Farrell et al., 2013）。

== 9.3　OMT、OCD 与 rOCD 方法的数值比较

为了研究不同算法（OMT、OCD 与 rOCD）的精度与可预测性，我们在此考虑一个具有制造解的数值测试案例（图 9.1，表 9.1）。有趣的是，我们观察到 OMT 速度（图 9.1D）在定性与定量上都与原始对流贡献显著不同，而且其范数随参数 $alpha$ 的选择强烈变化。另一方面，OCD 与 rOCD 速度场非常相似，在定性上与原始速度吻合良好，并且对较小和中等较小的 $alpha$ 的正则化参数具有鲁棒性，但二者都低估了速度大小，并表现出向浓度值较高区域的偏置。Vinje 等（2023）给出了把 OCD 与 rOCD 方法全面应用于从人脑类淋巴 MRI 图像识别对流性流场的案例。

#figimg("9.1", [已知数据下的速度场估计。考虑（无量纲）制造测试案例：给定速度场 $phi = (0.02, 0.02)$（A）与区域 $[0, 1]^2 subset RR^2$ 上的扩散系数 $D = 0.01$。光滑隆起函数（B）用作 $t_1 = 0$ 时的初始数据 $c_1$，而 (9.5) 在零边界条件下 $t_2 = 1$ 时的连续分片线性有限元/隐式 Euler 近似（C）用作人工生成的数据。D–F：分别由 OMT（D）、OCD（E）与 rOCD（F）方法恢复的速度场（$alpha = 10^(-3)$，$h = 1\/32$，场缩放 2 倍）。], "figures/fig9_1.svg", width: 88%)

#tab("9.1", [所有方法中，变化 $alpha$ 时 $n = 16$，变化 $n$ 时 $alpha = 10^(-3)$。$dagger$ 表示已达到最大迭代次数（500）。对 rOCD 方法，我们使用 L-BFGS 算法，gtol 设为 $10^(-12)$，最大迭代次数为 500。], grid(
  columns: (1fr, 1fr, 1fr), column-gutter: 9pt, row-gutter: 10pt,
  ..(
    ([A：OMT vs $alpha$], $alpha$, ("$10^0$", "0.0129", "0.0302", "0.1686"), ("$10^(-1)$", "0.0171", "0.0542", "0.2459"), ("$10^(-2)$", "0.0236", "0.0786", "0.3332"), ("$10^(-3)$", "0.0282", "0.0845", "0.4181"), ("$10^(-4)$", "0.0448", "0.0851", "0.6477"), ("$10^(-5)$", "0.0709", "0.1441", "0.6857")),
    ([B：OCD vs $alpha$], $alpha$, ("$10^0$", "0.0049", "0.0070", "0.0068"), ("$10^(-1)$", "0.0088", "0.0124", "0.0119"), ("$10^(-2)$", "0.0098", "0.0135", "0.0131"), ("$10^(-3)$", "0.0100", "0.0137", "0.0133"), ("$10^(-4)$", "0.0100", "0.0137", "0.0133"), ("$10^(-5)$", "0.0100", "0.0137", "0.0133")),
    ([C：rOCD vs $alpha$], $alpha$, ("$10^0$", "0.0049", "0.0070", "0.0068"), ("$10^(-1)$", "0.0088", "0.0124", "0.0119"), ("$10^(-2)$", "0.0099", "0.0136", "0.0131"), ("$10^(-3)$", "0.0103", "0.0139", "0.0131"), ("$10^(-4) dagger$", "0.0116", "0.0148", "0.0122"), ("$10^(-5) dagger$", "0.0029", "0.0069", "0.0208")),
    ([D：OMT vs $n$], $n$, ("4", "0.0129", "0.0402", "0.1574"), ("8", "0.0313", "0.0714", "0.4666"), ("16", "0.0282", "0.0845", "0.4181"), ("32", "0.0236", "0.0763", "0.3756"), ("64", "0.0217", "0.0714", "0.3568"), ("128", "0.0191", "0.0617", "0.3209")),
    ([E：OCD vs $n$], $n$, ("4", "0.0027", "0.0046", "0.0078"), ("8", "0.0095", "0.0132", "0.0131"), ("16", "0.0100", "0.0137", "0.0133"), ("32", "0.0103", "0.0140", "0.0134"), ("64", "0.0104", "0.0141", "0.0134"), ("128", "0.0104", "0.0141", "0.0134")),
    ([F：rOCD vs $n$], $n$, ("4", "0.0026", "0.0044", "0.0079"), ("8", "0.0093", "0.0130", "0.0132"), ("16", "0.0103", "0.0139", "0.0131"), ("32", "0.0101", "0.0139", "0.0136"), ("64", "0.0099", "0.0137", "0.0138"), ("128", "0.0100", "0.0138", "0.0138")),
  ).map(((title, sym, ..rows)) => block(width: 100%)[
    #set text(size: 6.9pt)
    #align(center)[#text(weight: "bold")[#title]]
    #v(0.15em)
    #table(
      columns: (auto, 1fr, 1fr, 1fr),
      align: (center + horizon, center + horizon, center + horizon, center + horizon),
      stroke: none,
      inset: (x: 2.5pt, y: 1.7pt),
      table.header([#sym], [$||phi||_(L^2)$], [$||phi||_(L^infinity)$], [$||phi||_(H_0^1)$]),
      tmid,
      ..rows.map(r => r.map(c => eval(c, mode: "markup"))).flatten(),
      tmid,
      [Exact], [0.0283], [0.0283], [0.0000],
      tbot,
    )
  ]).flatten(),
), size: 7.0pt)

== 9.4　结语与展望

总之，我们强调以下观察。首先，OMT 表述易于实现且相对便宜，但这里发现它对正则化参数选择与网格分辨率等数值参数敏感，并可能产生虚假的速度场模式。此外，该 OMT 表述没有直接考虑扩散。正则化或不平衡 OMT 表述（Chen et al., 2023, 2024）可能解决这些问题。另一方面，OCD 与 rOCD 方法也都易于实现，但计算上更昂贵，不过它们就数值参数而言产生更稳健的结果。非线性 OCD 问题（例如 Newton 法）的求解器可能容易不收敛，类似地，rOCD 方法可能需要很多优化迭代。最后注意，与例如 Glowinski 等（2022）的研究不同，这里考虑的所有方法都未强制体积守恒约束

#eq("9.12", $ "div" phi = 0 quad "in" Omega, quad t > 0, $)

#v(0.3em)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt)
  #text(weight: "bold", fill: c-main-d)[致谢]　作者衷心感谢 Vegard Vinje 博士与 Bastian Zapf 博士的宝贵讨论与建议。
]

== 参考文献

#reflist(refs-ch09)
