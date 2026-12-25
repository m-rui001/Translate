#import "../template.typ": *

#h1[第 1 章　星形胶质细胞膜特性与脑组织微观流体流动]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 11.4pt, fill: luma(35))[Nigar Abbasova, Adyant Balaji, Elena Bernardelli, Ada J. Ellingsrud, Marte J. Sætra]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.5pt, fill: luma(75))
    #set par(leading: 0.68em, spacing: 0.25em)
    Nigar Abbasova：挪威奥斯陆大学物理系；Adyant Balaji：美国加州大学圣迭戈分校生物工程系；\
    Elena Bernardelli：意大利特伦托大学数学系；Ada J. Ellingsrud、Marte J. Sætra：\
    挪威 Simula 研究实验室数值分析与科学计算系。\
    通讯作者：Marte J. Sætra（#link("mailto:martejulie@simula.no")[#text("martejulie@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　星形胶质细胞网络在脑容量稳态与废物清除中的作用尚未得到神经科学界的足够重视。然而，近期的研究表明，胶质细胞对于脑组织中的液体流动至关重要，参与废物清除与脑容量的维持。我们通过计算建模考察各种胶质协同转运体对细胞内、外体积分数的时空变化以及流体动力学的作用。该模型被纳入 Kirchhoff–Nernst–Planck 电扩散框架，并同时考虑离子电扩散与流体动力学。我们的研究表明，除涉及 $"HCO"_3^-$ 动力学的模型外，所有模型配置都表现出相似的液体通量。包含 NBC 协同转运体的模型配置具有最大的细胞内总容量加权流体速度，为 $16$ µm/s。
]

== 1.1　引言

尽管星形胶质细胞占哺乳动物脑内胶质细胞群体的很大一部分 [1]，但星形胶质细胞网络的作用尚未受到神经科学界的足够重视。不过，近期关于星形胶质细胞网络与脑清除通路的研究表明，星形胶质细胞很可能对脑组织中的液体流动至关重要，而这些流动主要参与脑容量稳态与废物清除 [2]。一个尚待理解的关键问题涉及星形胶质细胞膜的作用，以及它如何影响跨膜和区室内的液体流动。另一个密切相关现象是神经元刺激期间神经元与周围星形胶质细胞之间的细胞外间隙收缩 [3]。

Østby 等人（2009）[3] 通过研究星形胶质细胞膜机制，考察了神经活动诱导的细胞外间隙收缩。他们报告称，$"Na"^+ slash "K"^+ slash "Cl"^-$（NKCC1）和 $"Na"^+ slash "HCO"_3^-$（NBC）协同转运体似乎是实现可测量幅度的细胞外间隙（ECS）收缩的关键因素。Jin 等人 [4] 研究了神经刺激期间细胞外 $"K"^+$ 离子的动力学以及星形胶质细胞中膜水通道 aquaporin-4（AQP4）的作用。然而，上述两项工作（[3, 4]）都未考虑空间效应，因而无法考察区室内的梯度。此后，Sætra 等人（2023）[2] 引入了一个计算框架，用于刻画神经活动触发的星形胶质细胞网络的时空动力学。不过，作者成功估计了星形胶质细胞网络各腔室内的电化学—力学响应以及水的运动，却没有研究不同膜机制的影响。

在本工作中，我们在 Sætra 等人（2023）[2] 的框架中实现了其他膜机制，并评估它们如何影响脑组织中的微观流体流动。为此，我们分析星形胶质细胞网络及其周围细胞外间隙中的流体速度，并考察新的膜机制对细胞内、外体积分数的时空动力学的影响。我们的基础膜机制模型包括 $"Na"^+$、$"K"^+$ 和 $"Cl"^-$ 漏通道以及一个 $"Na"^+ slash "K"^+$ 泵。我们通过向基础模型添加 $"K"^+$ 偶联的 $"Cl"^-$ 转运体（KCC1）、$"Na"^+$ 偶联的 $"HCO"_3^-$ 转运体（NBC）以及 $"Na"^+ slash "K"^+ slash "Cl"^-$ 协同转运体（NKCC1）的不同组合，探索其他模型配置。这些不同的模型配置取自 Østby 等人（2009）[3]。我们的研究表明，除涉及 $"HCO"_3^-$ 动力学的模型外，所有模型都表现出相似的离子通量。此外，这些模型配置在细胞内和细胞外空间中都具有最高的总流体速度。所观察到的最高细胞内和细胞外流体速度出现在包含 NBC 协同转运体的模型配置中，为 $16$ µm/min。

== 1.2　方法

=== 1.2.1　星形胶质细胞网络中的流体流动建模

我们的目标是预测体积分数 $alpha_r$、离子浓度 $["Na"^+]_r$、$["K"^+]_r$、$["Cl"^-]_r$ 和 $["HCO"_3^-]_r$、电势 $phi_r$ 以及静水压 $p_r$ 在细胞内间隙（ICS，$r = i$）和细胞外间隙（ECS，$r = e$）中的时空演化。为此，我们建立在 Sætra 等人 [2] 所发展的模型之上；该模型把系统表示为长度为 $300$ µm 的一维区域，代表两条血管之间的组织。图 1.1 给出了该系统的可视化示意。

为了对区室内的流体流动建模，我们采用 Sætra 等人（2023）[2] 中的 M3 模型情景。细胞内流体流动由静水力和渗透力驱动，而细胞外流体流动由静水力和电渗透力驱动。该模型的基本基础是电扩散的 Kirchhoff–Nernst–Planck 框架，模型动力学由耦合偏微分方程描述。更多细节参见 Sætra 等人（2023）[2] 第 4.2 节。

#let fig1_body = canvas({
  import draw: *
  // ---------- A：脑组织示意 ----------
  content((-6.95, 5.35), text(size: 9.5pt, weight: "bold", {[A]}))
  rect((-6.4, 2.85), (6.4, 5.15), fill: rgb("#eef5f8"), stroke: 0.7pt + luma(150), radius: 2pt)
  rect((-6.05, 3.05), (-5.55, 4.95), fill: rgb("#f3c6c6"), stroke: 0.6pt + rgb("#b05a5a"), radius: 1pt)
  rect((5.55, 3.05), (6.05, 4.95), fill: rgb("#f3c6c6"), stroke: 0.6pt + rgb("#b05a5a"), radius: 1pt)
  content((-5.8, 5.35), text(size: 6.8pt, {[血管]}))
  content((5.8, 5.35), text(size: 6.8pt, {[血管]}))
  for (x, y, r) in ((-4.35, 4.15, 0.44), (-3.05, 3.38, 0.48), (-2.1, 4.35, 0.4), (3.0, 4.2, 0.44), (4.25, 3.45, 0.48), (2.25, 3.22, 0.4)) {
    circle((x, y), radius: r, fill: rgb("#d9c2e6"), stroke: 0.6pt + rgb("#7d5a96"))
    for a in (0, 60, 120, 180, 240, 300) {
      line((x, y), (x + 0.88 * r * calc.cos(a * 1deg), y + 0.88 * r * calc.sin(a * 1deg)), stroke: 0.5pt + rgb("#7d5a96"))
    }
  }
  for (x, y) in ((-1.05, 3.98), (0.05, 3.3), (1.05, 4.1), (0.3, 4.6)) {
    circle((x, y), radius: 0.22, fill: rgb("#c9cdd2"), stroke: 0.5pt + luma(110))
    line((x, y), (x + 0.42, y - 0.36), stroke: 0.45pt + luma(110))
  }
  rect((-1.5, 3.05), (1.5, 4.85), fill: rgb("#fbe7c8").transparentize(40%), stroke: 0.55pt + rgb("#c58b2c"), radius: 2pt)
  content((0, 2.58), text(size: 6.9pt, {[星形胶质细胞（紫）· 神经元（灰）· 细胞外间隙（浅蓝）· 输入区（黄）]}))
  // ---------- B：一维计算域 ----------
  content((-6.95, 2.58), text(size: 9.5pt, weight: "bold", {[B]}))
  let x0 = -6.0
  let x1 = 6.0
  let ytop = 1.72
  let ymid = 1.0
  let ybot = 0.28
  rect((x0, ymid), (x1, ytop), fill: rgb("#ece0f3"), stroke: 0.7pt + rgb("#7d5a96"))
  rect((x0, ybot), (x1, ymid), fill: rgb("#e3f0f6"), stroke: 0.7pt + rgb("#4c7f9b"))
  line((x0, ymid), (x1, ymid), stroke: 1.15pt + rgb("#b05a5a"))
  rect((-1.3, ybot - 0.04), (1.3, ytop + 0.04), fill: rgb("#fbe7c8").transparentize(60%), stroke: none)
  rect((x0 - 0.32, ybot), (x0, ytop), fill: rgb("#f3c6c6"), stroke: 0.5pt + rgb("#b05a5a"))
  rect((x1, ybot), (x1 + 0.32, ytop), fill: rgb("#f3c6c6"), stroke: 0.5pt + rgb("#b05a5a"))
  content((x0 + 1.55, 1.36), text(size: 6.9pt, fill: rgb("#5d3f73"), {[ICS（星形胶质细胞）]}))
  content((x0 + 1.55, 0.64), text(size: 6.9pt, fill: rgb("#2e5f7a"), {[ECS（细胞外间隙）]}))
  content((-6.5, 1.98), text(size: 6.3pt, {[左血管]}))
  content((6.5, 1.98), text(size: 6.3pt, {[右血管]}))
  content((0, 2.12), text(size: 6.9pt, fill: rgb("#8a5e12"), {[输入区 $[L_1, L_2]$　$j_"input"^"K" = -j_"input"^"Na"$]}))
  line((0, 1.93), (0, 1.74), stroke: 0.7pt + rgb("#c58b2c"), mark: (end: "stealth", scale: 0.5))
  line((1.9, 1.36), (3.1, 1.36), stroke: 0.7pt + rgb("#7d5a96"), mark: (end: "stealth", scale: 0.5))
  content((3.45, 1.36), text(size: 7.2pt, {[$bold(u)_i$]}))
  line((2.1, 0.64), (3.2, 0.64), stroke: 0.7pt + rgb("#2e5f7a"), mark: (end: "stealth", scale: 0.5))
  line((3.5, 0.64), (4.6, 0.64), stroke: 0.7pt + rgb("#2e5f7a"), mark: (end: "stealth", scale: 0.5))
  content((5.25, 0.56), text(size: 6.1pt, {[$j_"decay"^"K"$, $j_"decay"^"Na"$]}))
  line((4.25, 0.08), (5.1, 0.08), stroke: 0.7pt + rgb("#4c7f9b"), mark: (end: "stealth", scale: 0.5))
  content((5.5, 0.08), text(size: 7.2pt, {[$bold(u)_e$]}))
  content((0, -0.42), text(size: 6.8pt, fill: luma(60), {[跨膜转运：漏通道 $j_"leak"^"Na", j_"leak"^"K", j_"leak"^"Cl"$；$"Na"^+ slash "K"^+$ 泵 $j_"pump"$；跨膜水流 $w_m$]}))
  content((0, -0.9), text(size: 6.9pt, {[$x = 0$（左血管）至 $300$ µm（右血管）]}))
})
#figblock("1.1", [由 Sætra 等人构建的模型示意图（经 Sætra 等人 2023 [2] 许可转载）。A：两条血管之间的脑组织，含星形胶质细胞（紫色）、神经元（灰色），以及中部具有神经元活动的细胞外间隙。B：系统表示为一维区域，包括 ICS（星形胶质细胞）与 ECS。神经元活动由输入区内 $"Na"^+$ 和 $"K"^+$ 的输入电流（$j_"input"^"K"$ 与 $j_"input"^"Na"$）以及整个区域上的衰减电流（$j_"decay"^"K"$ 与 $j_"decay"^"Na"$）表示。跨膜电流建模为内向整流 $"K"^+$ 电流（$j_"Kir"$）、$"Na"^+$ 与 $"Cl"^-$ 漏电流（$j_"leak"^"Na"$ 与 $j_"leak"^"Cl"$），以及 $"Na"^+ slash "K"^+$ 泵电流（$j_"pump"$）。细胞内与细胞外电流（$j_i^k$ 与 $j_e^k$）由电扩散和对流驱动。细胞内、外空间中的区室流体流动分别记为 $bold(u)_i$ 与 $bold(u)_e$，跨膜流体流动记为 $w_m$。], {
  align(center, box(width: 100%, fig1_body))
})

=== 1.2.2　神经元活动建模

Sætra 等人（2023）将神经元活动建模为一种刺激：在输入区内，$"K"^+$ 离子作为外部输入通量进入 ECS，同时从活动神经元中移除 $"Na"^+$ 离子。我们实现了相同的方法，输入区定义在区间 $[L_1, L_2]$ 内，其中 $L_1 = 1.35 times 10^(-4)$ m，$L_2 = 1.65 times 10^(-4)$ m，作用时间区间为 $[10 "s", 20 "s"]$。我们按照如下相同框架对输入通量建模：

#eq("1.1", $j_"input"^"K" = -j_"input"^"Na" = j_"in".$)

这里 $j_"input"^"K"$ 是钾的输入通量，$j_"input"^"Na"$ 是钠的输入通量，而 $j_"in"$（mol/(m²s)）为常数。

同样地，由于神经元泵和协同转运体，这两种离子从细胞外间隙中的衰减由衰减通量表示：

#eq("1.2", $j_"decay"^"K" = -j_"decay"^"Na" = -k_"dec"(["K"^+]_e - ["K"^+]_(e,"init")),$)

其中衰减电流 $j_"decay"^"K"$ 定义在整个区域上：$j_"decay"^"K" : Omega times (0, T] -> RR$（mol/(m²s)）。此处的 $k_"dec"$ 表示细胞外钾浓度 $["K"^+]_e$ 的衰减因子，$["K"^+]_(e,"init")$ 是初始细胞外钾浓度。

=== 1.2.3　膜机制

表 1.1 总结了取自 Østby 等人（2009）[3] 研究的膜机制。我们按照每种模型配置的描述，修改各离子物种 $k$ 的跨膜通量密度 $j_m^k$。

#tab("1.1", [本研究中实现的模型配置。], table(
  columns: (auto, 1fr),
  stroke: 0.5pt + line-soft,
  inset: (x: 6pt, y: 4pt),
  align: (left + horizon, left + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*模型配置*], [*膜机制*]),
  [MC1（基础模型）], [$"Na"^+, "K"^+, "Cl"^-$ 漏通道 $+$ $"Na"^+ slash "K"^+$ 泵],
  [MC2], [MC1 $+$ 协同转运体 KCC1],
  [MC3], [MC1 $+$ 协同转运体 NBC],
  [MC4], [MC1 $+$ 协同转运体 NKCC1],
  [MC5], [MC1 $+$ 协同转运体 NBC 和 NKCC1],
))

以下各节中的所有参数，请参见第 1.2.4 节中的表 1.2。

==== 1.2.3.1　模型配置 1

模型配置 1（MC1）对水通过膜渗透的输运以及静水压梯度进行建模。我们还采用离子输运机制，例如 $"Na"^+$ 漏通道、$"Cl"^-$ 漏通道、$"K"^+$ 漏通道和 $"Na"^+ slash "K"^+$ 泵。膜通量密度（mol/(m²s)）由下式给出：

#eq("1.3", $j_m^"Na" = g_"Na"/(F z_"Na") (phi_m - E_"Na") + 3 j_"pump",$)
#eq("1.4", $j_m^"K" = g_"K"/(F z_"K") (phi_m - E_"K") - 2 j_"pump",$)
#eq("1.5", $j_m^"Cl" = g_"Cl"/(F z_"Cl") (phi_m - E_"Cl").$)

反转电位由 Nernst 方程给出：

#eq("1.6", $E_k = (R T)/(F z_k) ln (([k]_e)/([k]_i)),$)

其中 $R$ 为气体常数，$T$ 为计算反转电位时的温度；泵通量密度 $j_"pump"$ 为：

#eq("1.7", $j_"pump" = rho_"pump" ((["Na"^+]_i^(1.5))/(["Na"^+]_i^(1.5) + P_"Nai"^(1.5))) ((["K"^+]_e)/(["K"^+]_e + P_"Ke")),$)

其中 $rho_"pump"$ 为最大泵速率，$P_"Nai"$ 为 $["Na"^+]_i$ 阈值，$P_"Ke"$ 为 $["K"^+]_e$ 阈值。

==== 1.2.3.2　模型配置 2

模型配置 2（MC2）是 MC1 的派生，增加了一个协同转运体 KCC1，负责 $"K"^+$ 和 $"Cl"^-$ 跨神经元膜向内和向外的输运。我们通过修改方程 (1.4) 和 (1.5)，添加一个描述 $"K"^+$ 和 $"Cl"^-$ 离子经该协同转运体通量的项来实现它：

#eq("1.8", $J_"KCC1" = (g_"KCC1")/F (R T)/F ln ((["K"^+]_e ["Cl"^-]_e)/(["K"^+]_i ["Cl"^-]_i)).$)

==== 1.2.3.3　模型配置 3

模型配置 3（MC3）是 MC1 的派生，增加了一个协同转运体 NBC，负责 $"Na"^+$ 和 $"HCO"_3^-$ 跨神经元膜向内的输运。我们通过修改方程 (1.3)，添加描述 $"Na"^+$ 通量的项来实现该协同转运体：

#eq("1.9", $J_"NBC" = (g_"NBC")/(F z_"NBC") (phi_m - E_"NBC"),$)

并引入一个描述 $"HCO"_3^-$ 离子通量的新方程：

#eq("1.10", $j_m^("HCO"_3^-) = 2 J_"NBC".$)

这里 $g_"NBC"$ 是 NBC 协同转运体单位面积的电导。NBC 的反转电位为：

#eq("1.11", $E_"NBC" = (R T)/(z_"NBC" F) ln (((["Na"^+]_e ["HCO"_3^-]_e^2))/((["Na"^+]_i ["HCO"_3^-]_i^2))),$)

其中 $z_"NBC"$ 是 NBC 协同转运体复合物的有效价态，这里取为 $-1$，即令 $z_"NBC" = -(n - 1) = -1$，其中 $n$ 为化学计量数，并取 $n = 2$。

==== 1.2.3.4　模型配置 4

模型配置 4（MC4）是 MC1 的派生，增加了一个协同转运体 NKCC1，负责 $"Na"^+$、$"K"^+$ 和 $"Cl"^-$ 的输运。我们通过修改方程 (1.3) 和 (1.4)，添加描述 $"Na"^+$ 与 $"K"^+$ 离子通量的项来实现该协同转运体：

#eq("1.12", $J_"NKCC1" = (g_"NKCC1")/F (R T)/F ln ((["Na"^+]_e ["K"^+]_e)/(["Na"^+]_i ["K"^+]_i) ((["Cl"^-]_e)/(["Cl"^-]_i))^2 ).$)

我们还修改方程 (1.5)，加入乘以 2 的 (1.12)，以描述两个 $"Cl"^-$ 离子的通量。这里 $g_"NKCC1"$ 是 NKCC1 协同转运体单位面积的电导。

==== 1.2.3.5　模型配置 5

模型配置 5（MC5）是 MC1 的派生，增加了两个协同转运体 NBC 和 NKCC1，负责 $"Na"^+$、$"K"^+$、$"Cl"^-$ 和 $"HCO"_3^-$ 跨神经元膜向内的输运。我们通过修改方程 (1.3)、(1.4) 和 (1.5)，加入描述 $"Na"^+$、$"K"^+$ 与 $"Cl"^-$ 通量的两个项（即 (1.12)），并采用 (1.10) 中描述 $"HCO"_3^-$ 离子通量的新方程来实现 MC5。

=== 1.2.4　模型实现

==== 1.2.4.1　边界条件

模型中纳入的边界条件取自 Sætra 等人（2023）[2]。其中包括封闭端边界条件，以确保没有离子或流体从边界 $Gamma$ 进入或离开系统：

#eq("1.13", $alpha_r j_r^k dot.op n_Gamma = 0 quad "on" quad Gamma,$)
#eq("1.14", $alpha_r bold(u)_r dot.op n_Gamma = 0 quad "on" quad Gamma,$)

其中 $n_Gamma$ 为向外指向的法向量。

我们通过要求下式来约束电势：

#eq("1.15", $integral_Omega phi_e dif x = 0,$)

其中 $phi_e$ 为细胞外电势。为施加这一零平均约束，我们引入一个额外的未知 Lagrange 乘子 $c_e$，如 Sætra 等人（2023）第 4.7 节所述。按照 [2] 中细胞外静水压 $p_e$ 的相同设置，我们令：

#eq("1.16", $p_e = 0 quad "on" quad Gamma_"right".$)

==== 1.2.4.2　初始条件

我们首先从表 1.2 和表 1.3 所示的离子浓度经验测量中设定一组预先确定的初始值。然后通过运行 $10^4$ s 的仿真对模型进行校准，取 $N = 400$、$Delta t = 10^(-2)$，并将跨膜水通透性 $eta_m$ 设为零。随后把最终时间步的细胞内、外离子浓度值作为本文其余部分的初始条件。在带刺激运行仿真时，我们按表 1.2 将水通透性设为非零值，并把时间步长从 $Delta t = 10^(-2)$ 改为 $Delta t = 10^(-3)$，总仿真时间为 $60$ s。

==== 1.2.4.3　模型参数

我们采用表 1.2 所示的模型参数。

#tab("1.2", [模型参数。], table(
  columns: (auto, 1fr, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 5pt, y: 2.8pt),
  align: (left + horizon, left + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*符号*], [*定义*], [*取值*], [*参考文献*]),
  [$L$], [区域长度], [$3.0 dot 10^(-4)$ m], [[2]],
  [$F$], [Faraday 常数], [$96485.3$ C/mol], [],
  [$R$], [气体常数], [$8.314$ J/(mol·K)], [],
  [$T$], [温度], [$300$ K], [],
  [$D_"Na"$], [$"Na"^+$ 扩散常数], [$1.33 dot 10^(-9)$ m²/s], [[2]],
  [$D_"K"$], [$"K"^+$ 扩散常数], [$1.96 dot 10^(-9)$ m²/s], [[2]],
  [$D_"Cl"$], [$"Cl"^-$ 扩散常数], [$2.03 dot 10^(-9)$ m²/s], [[2]],
  [$D_"HCO3"$], [$"HCO"_3^-$ 扩散常数], [$1.09 dot 10^(-9)$ m²/s], [[3]],
  [$z_"Na"$], [$"Na"^+$ 价态], [$1$], [],
  [$z_"K"$], [$"K"^+$ 价态], [$1$], [],
  [$z_"Cl"$], [$"Cl"^-$ 价态], [$-1$], [],
  [$z_("HCO"_3^-)$], [$"HCO"_3^-$ 价态], [$-1$], [],
  [$z_"NBC"$], [NBC 协同转运体价态], [$-1$], [],
  [$g_"Na"$], [$"Na"^+$ 膜电导], [$1$ S/m²], [[2]],
  [$g_"K"$], [$"K"^+$ 膜电导], [$16.96$ S/m²], [[5]],
  [$g_"Cl"$], [$"Cl"^-$ 膜电导], [$1$ S/m²], [[2]],
  [$g_"NKCC1"$], [$g_"NKCC1"$ 的膜电导], [$2 dot 10^(-2)$ S/m²], [[3]],
  [$g_"KCC1"$], [$g_"KCC1"$ 的膜电导], [$7 dot 10^(-1)$ S/m²], [[3]],
  [$g_"NBC"$], [$g_"NBC"$ 的膜电导], [$8 dot 10^(-1)$ S/m²], [[3]],
  [$rho_"pump"$], [最大泵速率], [$1.12 dot 10^(-6)$ mol/(m²·s)], [[2]],
  [$P_"Nai"$], [$"Na"^+ slash "K"^+$ 泵的 $["Na"^+]_i$ 阈值], [$10$ mol/m³], [[2]],
  [$P_"Ke"$], [$"Na"^+ slash "K"^+$ 泵的 $["K"^+]_e$ 阈值], [$1.5$ mol/m³], [[2]],
  [$j_"in"$], [常数输入通量密度], [$9.05 dot 10^(-7)$ mol/(m²·s)], [],
  [$k_"dec"$], [$["K"^+]_e$ 的衰减因子], [$2.9 dot 10^(-8)$ m/s], [[2]],
), size: 8.3pt)

所实现的代码公开可获取于 #link("https://github.com/hittheant/Simula_Summer_Project_1")[https://github.com/hittheant/Simula_Summer_Project_1]。

== 1.3　结果

=== 1.3.1　校准

我们按照“方法”一节所述对系统进行校准。图 1.2 展示了模型校准后、在没有刺激的情况下对基础模型 MC1 运行 30 s 仿真时系统的时空动力学。

#figimg("1.2", [无刺激条件下模型配置 1（MC1）校准后的系统动力学。此仿真中水通透性设为零。左侧两列：校准后的空间动力学，在仿真结束时（$t = 30$ s）测量；右侧两列：在 $L = 1.50 dot 10^(-4)$ m 处测量的时间演化。], "figures/ch1_fig1_2.svg", width: 96%)

当不施加刺激时，我们预期离子浓度在时间和空间上保持恒定，这正是我们在 MC1 中观察到的情况（图 1.2 C–D）。我们预期系统对其他物理量也会在空间和时间上表现出相同的行为，例如跨膜静水压差的变化（图 1.2 G）、膜电位（图 1.2 H）以及区室体积分数（图 1.2 E–F）。对于所有模型设置，预期结果都是相同的；不过这里仅展示 MC1 的结果，因为其他模型配置在校准后表现相同。

校准后的离子浓度汇总在表 1.3 中。我们观察到，不同离子物种的浓度在不同模型之间没有剧烈变化。最大差异出现在 MC2 与 MC5 之间：MC5 的细胞内 $"Na"^+$ 浓度最低，为 $14.873$ mM；MC2 的细胞内 $"Na"^+$ 浓度最高，为 $16.017$ mM。在这两个模型配置中，所有离子物种都呈现类似模式：MC2 的所有细胞内离子浓度最高，而 MC5 最低。我们还注意到，MC3 和 MC4 的所有离子基线浓度几乎相同，仅细胞内 $"K"^+$ 浓度以及细胞外 $"Na"^+$、$"K"^+$ 浓度存在 $0.001$ mM 的小差异。

#tab("1.3", [不同模型情景校准后的离子浓度。经验浓度取自 [5] 和 [6]，并用作模型校准前的初始值。], table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  stroke: 0.5pt + line-soft,
  inset: (x: 3.2pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 or y == 1 { luma(238) } else { none },
  table.header([], [$["Na"^+]_i$ (mM)], [$["K"^+]_i$ (mM)], [$["Cl"^-]_i$ (mM)], [$["HCO"_3^-]_i$ (mM)], [$["Na"^+]_e$ (mM)], [$["K"^+]_e$ (mM)], [$["Cl"^-]_e$ (mM)], [$["HCO"_3^-]_e$ (mM)]),
  [经验值], [$15.189$], [$99.959$], [$5.145$], [$11.300$], [$144.662$], [$3.082$], [$133.71$], [$15.000$],
  [MC1], [$15.510$], [$99.190$], [$5.064$], [—], [$146.580$], [$3.019$], [$133.872$], [—],
  [MC2], [$16.017$], [$101.812$], [$8.178$], [—], [$140.498$], [$2.844$], [$127.644$], [—],
  [MC3], [$15.510$], [$99.189$], [$5.064$], [$8.416$], [$146.581$], [$3.020$], [$133.872$], [$14.069$],
  [MC4], [$15.510$], [$99.190$], [$5.064$], [—], [$146.580$], [$3.019$], [$133.872$], [—],
  [MC5], [$14.873$], [$98.520$], [$3.691$], [$8.526$], [$149.173$], [$3.040$], [$136.618$], [$13.848$],
), size: 7.4pt)

各模型的膜电位也非常相似，均为 $phi_m = -85$ mV，唯一例外是 MC2，其 $phi_m = -86$ mV（表 1.4）。我们同样观察到 MC2 和 MC5 相比其他配置在 $j_"pump"$ 取值上的偏差：具体而言，MC2 的 $j_"pump"$ 值为 $0.491$ mol/m²s，而 MC5 的 $j_"pump"$ 值最低，为 $0.483$ mol/m²s。总体而言，膜电位 $phi_m$、泵通量 $j_"pump"$ 及各离子物种的反转电位似乎都保持在相近的范围内（表 1.4）。表 1.4 还显示，$"Cl"^-$ 的反转电位在不同模型之间变化很大，最高与最低的 $E_"Cl"$ 值相差 $22$ mV。

#tab("1.4", [不同模型情景校准后的物理量。], table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
  stroke: 0.5pt + line-soft,
  inset: (x: 5pt, y: 3pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 or y == 1 { luma(238) } else { none },
  table.header([], [$phi_m$ (mV)], [$j_"pump"$ (mol/m²s)], [$E_"Na"$ (mV)], [$E_"K"$ (mV)], [$E_"Cl"$ (mV)]),
  [MC1], [$-85$], [$0.493$], [$-58$], [$90$], [$85$],
  [MC2], [$-86$], [$0.491$], [$-56$], [$92$], [$71$],
  [MC3], [$-85$], [$0.493$], [$-58$], [$90$], [$85$],
  [MC4], [$-85$], [$0.493$], [$-58$], [$90$], [$85$],
  [MC5], [$-85$], [$0.483$], [$-60$], [$90$], [$93$],
))

=== 1.3.2　刺激动力学

图 1.3 和图 1.4 给出了每种模型配置（MC1–MC5）在施加刺激时的仿真结果。这两幅图分别展示了 ICS 和 ECS 中离子浓度随时间与空间的变化。图 1.5 的子图 a 和 b 则分别给出了 ICS 与 ECS 体积分数变化的时间演化。

#figblock("1.3", [不同模型配置（MC1–MC5）下 ICS 和 ECS 中离子浓度变化的时间动力学。系统仿真 $60$ s，刺激在 $[10 "s", 20 "s"]$ 内激活。在 $L = 1.50 dot 10^(-4)$ m 处测量系统。$"HCO"_3^-$ 浓度变化仅对 MC3 和 MC5 展示。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch1_fig1_3_a.svg", sub: [(a) ICS 中 $"Na"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_b.svg", sub: [(b) ECS 中 $"Na"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_c.svg", sub: [(c) ICS 中 $"K"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_d.svg", sub: [(d) ECS 中 $"K"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_e.svg", sub: [(e) ICS 中 $"Cl"^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_f.svg", sub: [(f) ECS 中 $"Cl"^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_g.svg", sub: [(g) ICS 中 $"HCO"_3^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_3_h.svg", sub: [(h) ECS 中 $"HCO"_3^-$ 浓度的变化。]),
  )
})

我们预期在施加刺激之前，各腔室中的离子浓度将保持恒定。图 1.3 中所有模型配置都体现了这一点。例如，在子图 a 中可以看到，所有模型配置的细胞内 $"Na"^+$ 浓度在刺激开始前保持不变。可以观察到，MC3 与 MC5 在所有离子物种的时间演化过程中行为非常相似（图 1.3，子图 a–h）。$["K"^+]_e$ 和 $["K"^+]_i$ 的增加在 MC1 与 MC2 中最为显著，并且这两种模型在细胞外和细胞内 $["Na"^+]$ 方面也表现出类似的刺激效应。在不模拟 $"HCO"_3^-$ 动力学的模型（MC1、MC2 和 MC4）中，MC4 的 $["Cl"^-]_e$ 变化幅度最小。包含 $"HCO"_3^-$ 的 NBC 协同转运体的模型配置（MC3 和 MC5）表现出低得多的 $"Cl"^-$ 内流。

#figblock("1.4", [不同模型配置（MC1–MC5）下 ICS 和 ECS 中离子浓度变化的空间分布。系统仿真 $60$ s，刺激在 $[10 "s", 20 "s"]$ 内激活。在刺激结束时（$t = 20$ s）测量系统。$"HCO"_3^-$ 浓度变化仅对 MC3 和 MC5 展示。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch1_fig1_4_a.svg", sub: [(a) ICS 中 $"Na"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_b.svg", sub: [(b) ECS 中 $"Na"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_c.svg", sub: [(c) ICS 中 $"K"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_d.svg", sub: [(d) ECS 中 $"K"^+$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_e.svg", sub: [(e) ICS 中 $"Cl"^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_f.svg", sub: [(f) ECS 中 $"Cl"^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_g.svg", sub: [(g) ICS 中 $"HCO"_3^-$ 浓度的变化。]),
    panel("figures/ch1_fig1_4_h.svg", sub: [(h) ECS 中 $"HCO"_3^-$ 浓度的变化。]),
  )
})

在空间动力学方面，从图 1.4 可以看到，除子图 f 所示的细胞外 $"Cl"^-$ 浓度外，MC3、MC4 和 MC5 在 ICS 与 ECS 中所有离子浓度的行为都相似。

在子图 a 和 b 中，体积分数在施加刺激前都如预期保持恒定。施加刺激后，我们可以看到细胞内间隙的体积分数增加，而细胞外间隙的体积分数减少。事实上，响应离子变化，MC3 与 MC5 的细胞内腔室体积增加了 $6%$ 以上。增幅最小的两种模型配置是 MC1 与 MC2。反之，响应离子变化，MC3 与 MC5 的细胞外腔室体积减少到 $12.5%$（原文如此，指减少幅度达 $12.5%$——译注）。与之前一样，降幅最小的模型配置是 MC1 与 MC2。

#figblock("1.5", [所有模型配置（MC1–MC5）下 ICS 和 ECS 中体积分数 $alpha_r$ 随时间的变化。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch1_fig1_5_a.svg", sub: [(a) 有刺激时 ICS 体积分数变化的时间演化，在 $L = 1.50 dot 10^(-4)$ m 处测量。]),
    panel("figures/ch1_fig1_5_b.svg", sub: [(b) 有刺激时 ECS 体积分数变化的时间演化，在 $L = 1.50 dot 10^(-4)$ m 处测量。]),
  )
})

图 1.6 的子图 a 和 b 分别给出了刺激结束时（$t = 20$ s）观察到的细胞内和细胞外总容量加权流体速度。所有流体速度都乘以各自腔室的体积分数，从而得到容量加权结果。表 1.5 还汇总了所有模型配置在 ICS 中的最大容量加权流体速度。可以看到，MC1 与 MC2 在 ICS 中具有同样低的最大水流速度，而 MC3、MC4 和 MC5 具有同样高的最大值（其中 MC3 与 MC5 的 ICS 最大水流速度为 $16$ µm/min）。我们还注意到，MC3 与 MC5 的流体速度图几乎相同。所有模型都显示流体沿相同方向流动：在 $x > 150$ µm 处细胞内流体速度为正值，在 $x < 150$ µm 处为负值；细胞外速度则相反。

#figblock("1.6", [所有模型配置（MC1–MC5）下 ICS 和 ECS 中总容量加权流体速度的空间分布。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch1_fig1_6_a.svg", sub: [(a) ICS 中总容量加权流体速度的空间分布，在刺激结束时（$t = 20$ s）测量。]),
    panel("figures/ch1_fig1_6_b.svg", sub: [(b) ECS 中总容量加权流体速度的空间分布，在刺激结束时（$t = 20$ s）测量。]),
  )
})

#tab("1.5", [神经元刺激期间不同模型配置（MC1–MC5）在刺激结束（$t = 20$ s）时测得的最大总区室容量加权流体速度。], table(
  columns: (auto, 1fr),
  stroke: 0.5pt + line-soft,
  inset: (x: 6pt, y: 3.2pt),
  align: (left + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*模型配置*], [$u_(i,"max")$ (µm/min)]),
  [MC1], [$0.96$],
  [MC2], [$1.1$],
  [MC3], [$16$],
  [MC4], [$14$],
  [MC5], [$16$],
))

图 1.7 还给出了 MC1 与 MC3 的 ICS 流体速度的渗透分量与静水压力分量。比较最大速度最高的模型 MC3 与最大速度最低的模型 MC1 的 ICS 流体速度的渗透分量和静水压力分量，可以看出 MC3 中更高的总 ICS 速度源于渗透贡献与静水贡献之比。

#figimg("1.7", [MC1 与 MC3 的细胞内流体速度中容量加权的渗透分量与静水压力分量的比较。], "figures/ch1_fig1_7.svg", width: 66%)

== 1.4　讨论

我们在先前用于预测脑组织中离子电扩散与流体动力学的计算模型基础上，加入了胶质 KCC1、NBC 和 NKCC1 协同转运体，从而扩展了该模型。进一步地，我们评估了各种协同转运体如何影响诸如维持平衡所需的能量、离子的时空动力学以及神经活动期间的水流速度等特征。我们的结果表明，在没有刺激时，MC5 的 $"Na"^+ slash "K"^+$ 泵通量值低于其他模型，由此可以推断，在这种膜机制配置下星形胶质细胞消耗较少的能量。当施加刺激时，MC1、MC2 和 MC4 在所有离子浓度动力学方面表现出最大的相似性。我们还发现 MC3 具有最高的总细胞内速度，为 $16$ µm/s。

=== 1.4.1　校准与零刺激动力学

在没有刺激时，我们发现各模型配置的稳态离子浓度值非常相似，唯一的例外是细胞内和细胞外 $"Cl"^-$ 浓度（其中 MC2 的 $["Cl"^-]_e$ 和 $["Cl"^-]_i$ 偏差最大：但不显著，$p > 0.05$）。$"Na"^+ slash "K"^+$ 泵是我们模型中唯一需要化学能以逆浓度梯度搬运离子的离子输运机制。因此，我们有兴趣考察通过 $"Na"^+ slash "K"^+$ 泵的通量（$j_"pump"$）在不同模型配置的平衡状态下是否具有不同取值。从表 1.4 可以看到，MC5 的泵通量值显著低于其他模型（$p < 0.05$）。由于 MC5 同时具有 NBC 和 NKCC1 两种协同转运体，这种低泵通量可归因于它们在平衡状态下的净作用。MC1、MC3 和 MC4 的通量值在三位有效数字内相同，而 MC5 的通量值最低。这很有趣，因为 MC5 同时具有 NBC 与 NKCC1 两种协同转运体，并因其低泵通量而需要最少能量来维持平衡。

=== 1.4.2　刺激动力学

聚焦于图 1.3 中的 $"Na"^+ slash "K"^+$ 时间动力学，我们可以看到，由于代表刺激的神经元活动引起钠离子外流，细胞外间隙中的 $"Na"^+$ 离子浓度下降。如图 a 所示，$["Na"^+]_i$ 的下降是由于细胞外间隙收缩（进而星形胶质细胞体积膨胀）导致 $"Na"^+$ 浓度降低（尽管在刺激期间 $["Na"^+]_e > ["Na"^+]_i$，仍有 $"Na"^+$ 离子流入）。

神经刺激导致 $["K"^+]_i$ 以快于 $["Na"^+]_i$ 下降的速率增加。这产生了向外的静电梯度。为了平衡该梯度，我们看到所有模型配置中都有 $"Cl"^-$ 离子内流。MC3 和 MC5 的行为不同：与其他模型一样，$["Cl"^-]_e$（子图 f）先呈指数下降，随后在刺激剩余期间呈线性增加，并在恒定刺激期结束时呈指数增加至基线浓度以上，然后衰减回平衡态。我们认为这归因于 $"HCO"_3^-$ 的动力学（子图 g 和 h），它呈指数流入，在某种意义上扮演了其他模型所见的 $"Cl"^-$ 的角色。因此，由于刺激期间 $"Cl"^-$ 从星形胶质细胞膜向外流出，细胞内 $"HCO"_3^-$ 浓度在整个刺激期间持续指数增加。分析子图 g 和 h，MC3 与 MC5 的细胞内和细胞外 $"HCO"_3^-$ 浓度相当相似。这意味着 NKCC1 协同转运体并不影响 $"HCO"_3^-$ 浓度变化的空间动力学。

如图 1.7 所示，MC1 中 ICS 的渗透流与静水流幅度几乎相等且方向相反。然而 MC3 并非如此：其渗透流强于静水流，从而导致更高的净水流速度。渗透水流速度取决于不可移动离子。由于 MC3、MC4 和 MC5 的净流体流动与 MC1、MC2 相比同样较高，我们认为前者之间共同的因子之一可能是涉及 $"Na"^+$ 离子的协同转运体。$"HCO"_3^-$ 离子的存在及其对不可移动离子价态和数目的影响可能导致渗透流增加。这可以解释表 1.5 中观察到的 MC3 与 MC5 更高的总水流速度。

我们选择调整离子的初始浓度，以获得各模型配置的新稳态，同时根据经验设定每个离子通道的膜电导。这是一个有意的选择；也可以反过来，用经验方法设定浓度并调整膜电导以达到平衡（如 Østby 等人 2009 [3] 所做的那样）。

尽管我们的各模型配置之间的比较是有用的，但用经验数据进行验证可能提供更具生物学相关性的信息。虽然我们能够确定不同机制的作用及其对收缩的影响，但未来的目标是将这些结果与体内实验以及体积变化测量（结合基因敲除实验）进行比较，以确定每种膜机制的贡献并验证我们模型的有效性。扩展该模型的未来目标包括纳入星形胶质细胞中发现的其他膜过程，例如 [2] 中描述的通过 NKCC1 通道的主动水转运以及内向整流 $"K"^+$ 电流。

== 1.5　结论

总之，我们的研究强调了星形胶质细胞网络和胶质协同转运体在脑容量调节与废物清除中的作用。通过我们在 Kirchhoff–Nernst–Planck 电扩散框架内的计算模型，我们确定 NBC 协同转运体是一个关键参与者，具有最高的流体速度。这些发现凸显了靶向胶质协同转运体以调节脑容量稳态和废物清除的意义，为神经科学研究提供了新的方向。

== 参考文献

#reflist((
  [Sara Mederos, Candela González-Arias, and Gertrudis Perea. Astrocyte–Neuron Networks: A Multilane Highway of Signaling for Homeostatic Brain Function. *Frontiers in Synaptic Neuroscience*, 10, 2018.],
  [Marte J. Sætra, Ada Johanne Ellingsrud, and Marie E. Rognes. Neural activity induces strongly coupled electro-chemo-mechanical interactions and fluid flow in astrocyte networks and extracellular space – a computational study. *PLoS Computational Biology*, 19:e1010996, 07/2023 2023.],
  [Ivar Østby, Leiv Øyehaug, Gaute T. Einevoll, Erlend A. Nagelhus, Erik Plahte, Thomas Zeuthen, Catherine M. Lloyd, Ole P. Ottersen, and Stig W. Omholt. Astrocytic Mechanisms Explaining Neural-Activity-Induced Shrinkage of Extraneuronal Space. *PLOS Computational Biology*, 5(1):e1000272, January 2009. Publisher: Public Library of Science.],
  [Byung-Ju Jin, Hua Zhang, Devin K. Binder, and A. S. Verkman. Aquaporin-4-dependent K(+) and water transport modeled in brain extracellular space following neuroexcitation. *The Journal of General Physiology*, 141(1):119–132, January 2013.],
  [G Halnes, I Østby, KH Pettersen, SW Omholt, and GT Einevoll. Electrodiffusive model for astrocytic and neuronal ion concentration dynamics. *PLoS Comput Biol.*, 2013.],
  [C. K. Tong and M. Chesler. Modulation of spreading depression by changes in extracellular ph. *Journal of Neurophysiology*, 84(5):2449–2457, 2000. PMID: 11067987.],
))
