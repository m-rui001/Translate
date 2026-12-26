// 第 8 章 脑内示踪剂输运的双区室建模
#import "../template.typ": *
#import "refs_ch08.typ": refs-ch08

= 第 8 章　脑内示踪剂输运的双区室建模

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Jørgen N. Riseth、Timo Koch、Kent-Andre Mardal]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　理解脑内溶质输运与废物清除的机制，对于理解神经退行性疾病的病理生理学至关重要。此前基于类淋巴磁共振成像的脑尺度示踪剂输运研究得出结论：示踪剂从脑组织流入与流出的速率比单一连续介质扩散过程所预测的更快。本章描述一种用于钆布醇全脑输运的双区室扩散—弥散模型。脑组织被建模为两个相互作用的连续体，分别表示脑组织中的血管周围间隙（PVS）与细胞外间隙（ECS），其中 PVS 中的输运快于 ECS。模型方程用有限元方法求解，以模拟鞘内注射钆布醇后脑组织中的示踪剂输运。仿真结果表明，在相关参数范围内，ECS 与 PVS 之间迅速达到平衡。此外，示踪剂动力学显著受到血管周围扩散/弥散以及 PVS 与血液之间溶质转移速率的影响。
]

== 8.1　引言

类淋巴系统理论（Iliff et al., 2012; Xie et al., 2013）的提出在过去十年中引起了神经科学与睡眠研究的巨大变革。根据这一理论（另见 Rognes et al. (2024)），血管外流体动力学与溶质输运是脑废物清除的基本机制，而阿尔茨海默病、帕金森病等神经退行性疾病可以用脑组织中长期的废物积累来解释。

从流体力学的角度看，过去十年中已有若干有趣的观察。可用于流体与溶质输运的组织细胞外体积分数在睡眠期间增加最多达 60%（Xie et al., 2013，小鼠）。血管周围间隙（PVS）被描述为血管外输运的可能“高速公路”（Iliff et al., 2012; Jessen et al., 2015）。废物清除可能因心脏血管搏动（Mestre et al., 2018）以及呼吸（Vinje et al., 2019）和睡眠波（Bojarskaite et al., 2023）引起的较低频率搏动而增强。这些发现提示，脉管系统与 PVS 之间的流固耦合在脑内充满流体的空间中溶质的输运或混合中起重要作用（Bohr et al., 2022）。

类淋巴磁共振成像（MRI）数据（Ringstad et al., 2017, 2018）使我们能够在器官尺度（毫米到分米）上研究脑脊液（CSF）所携带示踪剂在人体内的输运。为了解释 MRI 观察到的输运现象，人们基于单一连续介质组织描述与对流—扩散—反应模型提出了若干数学模型（Ray et al., 2021; Valnes et al., 2020; Vinje et al., 2023）。

这些工作的主要结论是：溶质进入和清除脑组织的速度似乎比仅靠细胞外扩散所能解释的更快。然而，在单一连续介质描述下，无法区分潜在较快与较慢的通路，从而难以识别增强输运的底层机制与驱动力。

本章研究一个多区室扩散—弥散模型，其中给定脑组织体积在形式上被拆分为若干相互作用的连续体。#footnote[多区室模型可以通过均匀化技术在考虑组织微观结构（图 8.1）的情况下从数学上导出（Arbogast and Lehr, 2006; Shipley and Chapman, 2010），并已应用于脑研究，例如氧输运（Payne and Mai, 2023）、阿尔茨海默病进展（Vardakis et al., 2021）、肿瘤内输运（Baxter and Jain, 1989; Ehlers and Wagner, 2013; Shipley and Chapman, 2010）以及废物清除（Poulain et al., 2023）。] PVS 构成允许快速输运的通路，细胞外间隙（ECS）则以扩散输运为主（Holter et al., 2017）。遵循 Zapf 等（2024）概述的步骤，我们模拟脑组织中钆布醇的输运，并研究不同区室及其相互作用能否解释先前报道的非扩散机制的必要性。源代码以及运行仿真和绘制图形的说明已公开可得（Riseth, 2024）。

== 8.2　模型与方法

我们考虑图 8.1 所示的脑组织多区室描述，其中包括细胞与纤维（$s$）、血管（$b$）、PVS（$p$）与 ECS（$e$）；对每个区室 $K = {s, b, p, e}$，我们建模示踪剂浓度 $c_alpha = c_alpha(x, t)$、$alpha in K$ 的空间与时间演化。各区室占据的体积分数记为 $n_alpha$、$alpha in K$。我们作如下简化假设：

#glist(
  [A.1　示踪剂不进入细胞区室（$c_s = 0$）。],
  [A.2　进入血液的示踪剂清除快于所关注的时间尺度（$c_b = 0$）。],
  [A.3　在所关注的时间尺度上组织是刚性的，而快速的搏动性血管变形可能导致 PVS 区室中的混合增强，建模为弥散。],
  [A.4　ECS 与 PVS 中的对流输运可以忽略。],
  [A.5　ECS 到血液没有直接通路（示踪剂必须经过 PVS 区室）。],
)

PVS 与 ECS 区室之间的交换被建模为通过星形胶质细胞终足之间缝隙的扩散输运；这些终足在 PVS 周围形成连续的鞘（见 Koch et al. (2023) 及其中参考文献）。假定 PVS 与 ECS 充满类水的间质液，示踪剂浓度分别为 $c_p$ 与 $c_e$。

作为 A.1 与 A.2 的结果，我们只需平衡 ECS 与 PVS 区室中的示踪剂量，而向血液的转移则表现为 PVS 区室平衡中的汇项。因此，所得简化模型称为双区室模型。

#figcetz("8.1", [脑组织的多区室描述。微观结构包括细胞与纤维（白色）、血管（红色）、PVS（蓝色）以及 ECS。不同区室在形式上彼此分离——这里仅显示我们关注的主要区室，即 ECS 与 PVS——随后被描述为占据给定组织样本一定体积分数的重叠连续体。组织微观结构仅以模型参数的形式平均地进入模型。输运在不同区室内部及区室之间被描述。], canvas({
  import draw: *
  // ---- 左侧：脑与局部组织块 ----
  circle((0.75, 3.65), radius: (0.7, 0.5), fill: rgb("#d9d9d9"), stroke: 0.7pt + luma(90))
  line((0.2, 3.6), (0.55, 3.95), stroke: 0.6pt + luma(120))
  line((0.45, 3.35), (0.95, 3.85), stroke: 0.6pt + luma(120))
  line((0.8, 3.3), (1.25, 3.75), stroke: 0.6pt + luma(120))
  // 组织块
  rect((1.35, 1.25), (4.1, 3.95), fill: rgb("#ece1cc"), stroke: 1pt + luma(55))
  // 细胞/纤维（白色圆形与不规则形状）
  for (x, y, r) in ((1.8, 3.45, 0.26), (2.65, 3.6, 0.22), (3.55, 3.45, 0.27), (1.7, 2.3, 0.24), (2.4, 1.65, 0.25), (3.75, 2.35, 0.22)) {
    circle((x, y), radius: r, fill: rgb("#fbfbf8"), stroke: 0.5pt + luma(115))
  }
  // 血管与 PVS（两条分支）
  let vessel = ((1.55, 2.65), (2.6, 2.95), (3.1, 3.2), (4.0, 3.0))
  let branch = ((2.6, 2.95), (2.95, 2.25), (3.9, 1.8))
  line(..vessel, stroke: 4.2pt + rgb("#27b6c8"))
  line(..branch, stroke: 4.2pt + rgb("#27b6c8"))
  line(..vessel, stroke: 2.2pt + rgb("#c0392b"))
  line(..branch, stroke: 2.2pt + rgb("#c0392b"))
  content((4.35, 3.7), text(size: 9pt, {[$V$]}))
  // 虚线放大引线
  line((0.95, 4.05), (1.35, 3.95), stroke: 0.7pt + luma(60), dash: "dashed")
  line((0.95, 3.25), (1.35, 1.25), stroke: 0.7pt + luma(60), dash: "dashed")
  // ---- 中间：两个重叠连续体 ----
  line((4.25, 3.3), (4.85, 3.55), stroke: 1pt + luma(30), mark: (end: "stealth", fill: luma(30), scale: 0.55))
  line((4.25, 2.0), (5.15, 1.75), stroke: 1pt + luma(30), mark: (end: "stealth", fill: luma(30), scale: 0.55))
  rect((5.0, 3.1), (6.5, 4.55), fill: rgb("#f3ede1"), stroke: 0.8pt + luma(50))
  for (x, y, r) in ((5.35, 3.85, 0.2), (5.95, 4.15, 0.18), (6.15, 3.45, 0.22), (5.6, 3.35, 0.15)) {
    circle((x, y), radius: r, fill: white, stroke: 0.4pt + luma(140))
  }
  content((7.05, 4.25), text(size: 9pt, {[$V_"ecs"$]}))
  rect((5.5, 1.1), (7.0, 2.55), fill: rgb("#fbfbf8"), stroke: 0.8pt + luma(50))
  line((5.75, 1.35), (6.2, 1.85), (6.5, 1.6), stroke: 3.4pt + rgb("#27b6c8"))
  line((5.8, 2.35), (6.35, 2.05), (6.85, 2.35), stroke: 3.4pt + rgb("#27b6c8"))
  content((6.55, 0.72), text(size: 9pt, {[$V_"pvs"$]}))
  line((7.25, 3.4), (7.85, 3.1), stroke: 1pt + luma(30), mark: (end: "stealth", fill: luma(30), scale: 0.55))
  line((7.25, 1.55), (7.85, 1.7), stroke: 1pt + luma(30), mark: (end: "stealth", fill: luma(30), scale: 0.55))
  // ---- 右侧：体积分数堆叠柱 ----
  let bx0 = 8.25
  let bx1 = 11.05
  rect((bx0, 1.1), (bx1, 4.35), fill: white, stroke: 1pt + luma(40))
  // 白细胞/纤维层（顶部留白）
  rect((bx0, 3.55), (bx1, 4.35), fill: rgb("#fbfbf8"), stroke: 0.5pt + luma(150))
  rect((bx0, 2.55), (bx1, 3.55), fill: rgb("#e6d6bd"), stroke: 0.5pt + luma(150))
  rect((bx0, 1.72), (bx1, 2.55), fill: rgb("#27b6c8"), stroke: 0.5pt + luma(150))
  rect((bx0, 1.1), (bx1, 1.72), fill: rgb("#c0392b"), stroke: 0.5pt + luma(150))
  content(((bx0 + bx1) / 2, 3.05), text(size: 8.5pt, {[$V_"ecs" = n_e V$]}))
  content(((bx0 + bx1) / 2, 2.13), text(size: 8.5pt, {[$V_"pvs" = n_p V$]}))
  content(((bx0 + bx1) / 2, 1.41), text(size: 8.5pt, fill: white, {[$V_b$]}))
}), width: 96%)

=== 8.2.1　双区室 ECS–PVS 扩散—弥散模型

模型区域 $Omega$（人脑）中流体浓度 $c_alpha(x, t)$ 在时间区间 $[0, T]$ 上的空间演化遵循控制方程（称为双区室模型）：

#eq("8.1a", $ (partial (n_p c_p)) / (partial t) - "div"(n_p D_p^"eff" nabla c_p) = t_(e p)(c_e - c_p) - t_(p b) c_p, quad "in" Omega times (0, T], $, above: 0.5em, below: 0.12em)
#eq("8.1b", $ (partial (n_e c_e)) / (partial t) - "div"(n_e D_e^"eff" nabla c_e) = -t_(e p)(c_e - c_p), quad "in" Omega times (0, T], $, above: 0.12em, below: 0.35em)

并服从适当的边界条件与初始条件

#eq("8.1c", $ -n_p D_p^"eff" nabla c_p dot.op bold(n) = k_p (c_p - hat(c)), quad "on" partial Omega times (0, T], $, above: 0.3em, below: 0.12em)
#eq("8.1d", $ -n_e D_e^"eff" nabla c_e dot.op bold(n) = k_e (c_e - hat(c)), quad "on" partial Omega times (0, T], $, above: 0.12em, below: 0.12em)
#eq("8.1e", $ c_p(x, 0) = c_(p,0), quad c_e(x, 0) = c_(e,0), quad "in" Omega times {0}, $, above: 0.12em, below: 0.5em)

其中 $D_alpha^"eff"$ 是（区室 $alpha$ 中）模拟扩散与弥散的有效扩散系数，$n_alpha$ 是相应的体积分数，$t_(e p)$ 与 $t_(p b)$ 分别是星形胶质细胞终足鞘与血管壁的扩散转移系数。

(8.1a) 与 (8.1b) 左侧的项描述各区室经体积分数调整的扩散过程，而右侧表示与其他区室之间转移的溶质。我们强调，方程中的量应解释为均匀化、体积平均的量——尽管与特定区室相关，却定义在整个区域上。换言之，每个区室可视为占据区域内每一点的一部分。

对边界条件，$bold(n)$ 是区域边界 $partial Omega$ 上指向外侧的单位法向量，$k_alpha$ 是表面膜的电导率。注意极限 $k_alpha -> 0$ 对应不可渗透膜，而极限 $k_alpha -> infinity$ 建模无膜的情形。在所有情形中，$hat(c)$ 是脑组织周围 SAS、脑室与椎管中 CSF 的示踪剂浓度。

=== 8.2.2　与单区室扩散模型的关系

为了解释双区室模型的结果，我们建立与先前工作（Ray and Heys, 2019; Valnes et al., 2020; Vinje et al., 2023）中单区室模型的关系。我们作如下两个简化假设之一：

#glistm((
  ([SC1], [ECS–PVS 扩散转移系数 $t_(e p)$ 足够大，导致局部化学平衡 $c_e approx c_p$；]),
  ([SC2], [PVS 体积分数可忽略，$n_p approx 0$，或等价地 $D_p^"eff" approx D_e^"eff"$。]),
))

把各区室的平衡方程相加后，SC1 与 SC2 都导出如下形式的单区室模型：

#eq("8.2a", $ (partial (phi c_F)) / (partial t) - "div"(phi D^"eff" nabla c_F) + t_(p b) c_F = 0 quad "in" Omega times (0, T], $, above: 0.5em, below: 0.12em)
#eq("8.2b", $ -phi D^"eff" nabla c_F dot.op bold(n) = k (c_F - hat(c)) quad "on" partial Omega times (0, T], $, above: 0.12em, below: 0.12em)
#eq("8.2c", $ c_F(x, 0) = c_(F,0) quad "in" Omega times {0}, $, above: 0.12em, below: 0.5em)

其中 $phi := n_p + n_e$ 是 ECS 与 PVS 的联合体积分数，$c_F = c_e = c_p$ 表示流体浓度，$phi D^"eff" := sum_(alpha in K) n_alpha D_alpha^"eff" = n_p D_p^"eff" + n_e D_e^"eff"$，且 $k = k_p + k_e$。在体积分数空间常数的情形下，单区室模型也可以用总浓度 $c_T := sum_(alpha in K) n_alpha c_alpha = phi c_F$ 来写（Vinje et al., 2023）。我们注意到 SC1 导出 $phi D^"eff" = n_p D_p^"eff" + n_e D_e^"eff"$，而 SC2 导出 $D^"eff" = D_e^"eff"$，即 SC2 排除了 PVS 增强输运的效应。

=== 8.2.3　模型参数

表 8.1 总结了双区室模型参数值的估计，以及定义参考情景的标称值，作为探索输入参数空间的基础。下面各段中，所选参数范围由建模假设与文献中可用数据得到动机。图 8.2 给出了微观尺度构型的示意表示，用以说明区室间转移系数与表面电导率系数的来源。

#tab("8.1", [双区室扩散模型的模型参数值。标称值（NV）定义参考情景。范围列给出所定义、研究的范围（见 8.3 节），其中 GM 表示灰质，WM 表示白质，DTI 表示扩散张量成像，BBB 表示血脑屏障。], table(
  columns: (auto, 9.2em, 4.2em, 4.7em, 2.6em, 1fr),
  align: (left + horizon, left + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  stroke: none,
  inset: (x: 3.5pt, y: 3pt),
  table.header(
    [符号], [描述], [单位], [变化范围], [NV], [注释/文献范围],
  ),
  tmid,
  [$n_e$], [ECS 体积分数], [–], [固定], [0.20], [0.14–0.30（Syková and Nicholson, 2008; Xie et al., 2013）],
  [$n_p$], [PVS 体积分数], [–], [0.01–0.04], [0.02], [0.01–0.04（见 8.2 节）],
  [$D_e^"eff"$], [ECS 有效扩散系数], [$10^(-4) "mm"^2 \/ "s"$], [固定], [1.3], [$1.4 plus.minus 0.4$（GM），$1.1 plus.minus 0.3$（WM）（Valnes et al., 2020, DTI）；1.3 至 1.9（Syková and Nicholson, 2008）],
  [$D_p^"eff"$], [PVS 中有效扩散系数], [$10^(-4) "mm"^2 \/ "s"$], [1.3–130], [3.9], [下界对应单区室假设（SC2）],
  [$t_(e p)$], [ECS–PVS 扩散转移系数], [$10^(-2) "s"^(-1)$], [0.030–3.1], [2.9], [0.17–3.1（Koch et al., 2023）],
  [$t_(p b)$], [PVS–血液扩散转移系数], [$10^(-5) "s"^(-1)$], [0–2.3], [0.2], [2.3（Vinje et al., 2023）（上界）；0 表示 BBB 对钆布醇不可渗透],
  [$k_e$], [软脑膜表面电导率], [$10^(-5) "mm" dot.op "s"^(-1)$], [0.026–2600], [1.0], [1.9（Koch et al., 2023）（微动脉终足鞘，上界）],
  [$k_p$], [PVS Robin 系数], [$10^(-4) "mm" dot.op "s"^(-1)$], [0.9–7.4], [3.7], [0.9–7.4，使用式 (8.7)，$L = 20–40$ μm（Brøchner et al., 2015），$n_p$（0.01–0.04）],
  tbot,
), size: 7.5pt)

=== 8.2.4　细胞外与血管周围体积分数

细胞外体积分数 $n_e$ 在表现正常的成人脑组织中估计为 15–30%，典型值为 20%（Syková and Nicholson, 2008），并且在一日中及疾病状态下会变化。例如，在成年小鼠皮层脑组织中测得睡眠时差异为 23%、清醒时为 14%（Xie et al., 2013）。

脑 PVS 体积分数 $n_p$ 在体内难以量化，而且目前尚不清楚除最大血管外，其他血管周围是否存在具有显著尺寸的充满流体的空间。PVS 体积分数曾用 MRI 在白质中估计为 1.14 ± 0.43%，范围为 0.3–3.1%（Barisano et al., 2021），其中包括大到足以在 MRI 中可见的 PVS。

另外，如果假定管腔截面积正比于血管周围 PVS 的截面积，$n_p$ 可以由脑血体积分数 $n_b$ 估计。记 $psi$ 为 PVS 面积与血管面积之比，我们有 $n_p approx psi n_b$。基于 $n_b$ 的文献值#footnote[用正电子发射断层成像（PET）或 MRI 一致测得脑血体积分数在灰质中约 3–6%、白质中约 1–3%（Ito et al., 2001; Leenders et al., 1990; Muizelaar et al., 1997）。动脉约占血容量的 20–30%（Hua et al., 2019; Ito et al., 2001; Muizelaar et al., 1997），其余包含在毛细血管和静脉中。基于 PET 与 MRI 的方法不能分辨血管微观结构，需要关于血细胞比容的额外假设以及对流动伪影的校正（Muizelaar et al., 1997）。Lauwers 等（2008）由染色脑切片的三维血管重建（Duvernoy et al., 1981）确定灰质中血体积分数为 2.7%，高于小鼠皮层微观结构数据报道的 1.5%（Blinder et al., 2013）。物种间的比较请参阅 Schmid 等（2019）。]以及关于软脑膜血管 PVS 空间的可用数据#footnote[小鼠软脑膜血管中 PVS 面积与血管管腔面积之比估计为：软脑膜动脉 1.3–1.4（Mestre et al., 2018; Schain et al., 2017），静脉 0.3（Schain et al., 2017），毛细血管 0.07–0.3（Tithof et al., 2022），基于少量样本。小鼠软脑膜动脉中报道了该比值的宽分布，数值从 0.3 到 6，并得出结论：血管管腔面积与 PVS 面积仅轻度相关（比值为 1.66，$R^2 = 0.2$）（Raicevic et al., 2023）。不过，由于软脑膜血管位于 SAS 内，它们不属于我们的仿真区域。此外，功能组织紧密堆积，与 SAS 相比，细胞几乎不留出空间给充满流体的 PVS。]，我们估计 $n_p = 1%$（$psi = 0.3$，对 $n_b = 0.03$ 的所有血管）作为下界，$n_p = 4%$（$psi = 0.3$ 对静脉与毛细血管，且 $psi = 1.7$ 对贡献 $n_b = 0.06$ 中 30% 的动脉）作为上界。

=== 8.2.5　有效扩散与弥散系数

假定 ECS 中的输运主要因低 Péclet 数而通过扩散发生（Holter et al., 2017）。多孔介质中的扩散受孔隙空间曲折度的阻碍，我们按 Syková 和 Nicholson（2008）建模有效扩散系数：

#eq("8.3", $ D_e^"eff" = lambda_e^(-2) D^*, $)

其中 $lambda_e = sqrt(D^* \/ D_e^"eff")$ 表示曲折度，$D^*$ 是钆布醇在间质液中的二元扩散系数。利用 Stokes–Einstein 方程（它适用于低雷诺数液体中球形颗粒的扩散），我们可以估计 37 °C 水中钆布醇的二元扩散系数：

#eq("8.4", $ D^star = (k_B T) / (6 pi mu R) = 3.7 times 10^(-4) "mm"^2 \/ "s", $)

其中 $k_B = 1.38 times 10^(-23) "m"^2 "kg" \/ "s"^2 \/ "K"$，$T = 310.15 "K"$（$= 37 °"C"$），钆布醇的 $R = 0.9 "nm"$（Guthausen et al., 2015），$mu$ 为流体动力黏度（37 °C 水，$mu = 0.69 "mPa" dot.op "s"$）。利用实时离子导入法估计脑组织的曲折度在 1.4–1.7 范围（Syková and Nicholson, 2008），这对应 $D_e^"eff"$ 的范围为 1.3–1.9 mm²/s。这些值与扩散加权 MRI 序列的估计吻合良好。例如，Valnes 等（2020）用扩散张量成像估计灰质中 $D_e^"eff"$ 为 1.4 ± 0.4、白质中为 1.1 ± 0.3。

假定 PVS 中的输运同时通过扩散以及由血管运动引起的振荡速度场导致的弥散发生（Asgari et al., 2016; Bojarskaite et al., 2023; Keith Sharp et al., 2019）：

#eq("8.5", $ D_p^"eff" = lambda_p^(-2) D^* + D_"disp", $)

其中在简化几何中 $D_p^"eff"$ 曾被估计高达 $2 D^*$。在缺乏数据时，我们估计 $lambda_e >= lambda_p >= 1$。

在估计参数 $lambda_p$ 与 $D_"disp"$ 并与临床数据比较时，它们在结构上不可辨识，因为二者只出现在 $D_p^"eff"$ 的表达式中。因此，在参数变化研究中，我们改为考察比值 $gamma := D_p^"eff" \/ D_e^"eff"$ 的影响。若 SC1（或 SC2）成立，则单区室模型方程 (8.2) 的有效扩散系数用 $gamma$ 表示为 $D^"eff" = ((n_p gamma + n_e) / (n_p + n_e)) lambda_e^(-2) D^*$。在参数研究中，我们选择 $gamma$ 的下界为 1（对应 SC2 与 $D^"eff" = D_e^"eff"$），上界为 100（若 SC1 成立，对应单区室系数 $D^"eff" approx 5 D^*$）。

#figcetz("8.2", [边界条件与区室间转移。左：在脑组织与 SAS 的界面处，SAS 与 ECS 之间以及 SAS 与 PVS 之间的扩散输运被描述为跨膜层的扩散输运，其电导率分别为 $k_e$ 与 $k_p$。右：PVS 与血液之间以及 PVS 与 ECS 之间的区室间转移分别由转移系数 $t_(p b)$ 与 $t_(e p)$ 描述。], canvas({
  import draw: *
  // ================= 左图：组织—SAS 界面与边界电导率 =================
  let x0 = 0
  let x1 = 6.0
  // 上覆 SAS 与软脑膜层
  rect((x0, 4.5), (x1, 5.1), fill: rgb("#3f5866"), stroke: none)
  rect((x0, 3.95), (x1, 4.5), fill: rgb("#c0392b"), stroke: none)
  rect((x0, 3.15), (x1, 3.95), fill: rgb("#22b6c8"), stroke: none)
  // 胶质界膜/细胞层
  rect((x0, 2.1), (x1, 3.15), fill: rgb("#e5c9c3"), stroke: none)
  // 细胞层中的缝隙与终足条纹
  for i in range(8) {
    rect((0.15 + i * 0.72, 2.28), (0.5 + i * 0.72, 2.98), fill: rgb("#f4ebe6"), stroke: 0.4pt + luma(170), radius: 0.12)
  }
  // 细胞外间隙 ECS
  rect((x0, 0.2), (x1, 2.1), fill: rgb("#e8dcc8"), stroke: none)
  // 血管与 PVS 从 SAS 穿入组织
  let vx = 3.55
  rect((vx - 0.28, 0.15), (vx + 0.28, 5.1), fill: rgb("#22b6c8"), stroke: none)
  rect((vx - 0.12, 0.15), (vx + 0.12, 5.1), fill: rgb("#c0392b"), stroke: none)
  // 虚线分界
  line((0, 3.15), (6, 3.15), stroke: 0.7pt + luma(30), dash: "dashed")
  line((0, 2.1), (6, 2.1), stroke: 0.7pt + luma(30), dash: "dashed")
  // L 厚度双向箭头
  line((5.55, 2.1), (5.55, 3.15), stroke: 0.9pt + luma(30), mark: (start: "stealth", end: "stealth", fill: luma(30), scale: 0.5))
  content((5.85, 2.62), text(size: 8pt, {[$L$]}))
  // k_e 与 k_p 箭头
  line((1.35, 2.15), (1.35, 3.1), stroke: 1pt + luma(20), mark: (start: "stealth", end: "stealth", fill: luma(20), scale: 0.5))
  content((1.35, 1.72), text(size: 9pt, {[$k_e$]}))
  line((vx - 0.45, 2.95), (vx - 0.08, 3.75), stroke: 1pt + luma(20), mark: (end: "stealth", fill: luma(20), scale: 0.5))
  content((vx - 0.78, 2.55), text(size: 9pt, {[$k_p$]}))
  // 文字标注
  content((0.6, 3.55), text(size: 8pt, {[$bold("SAS")$]}))
  content((0.62, 1.3), text(size: 8pt, {[ECS]}))
  line((3.95, 1.0), (4.55, 1.35), stroke: 0.5pt + luma(60))
  content((4.95, 1.45), text(size: 8pt, {[$bold("PVS")$]}))
  content((0.5, 5.35), text(size: 7.5pt, {[蛛网膜下腔]}))
  content((0.55, 0.5), text(size: 7.5pt, {[细胞外间隙]}))
  // ================= 右图：PVS 与血液、ECS 的转移 =================
  let cx = 9.6
  let cy = 2.65
  // ECS 背景与星形胶质细胞终足轮廓
  circle((cx, cy), radius: 1.55, fill: rgb("#e8dcc8"), stroke: 0.5pt + luma(120))
  for a in range(0, 8) {
    let ang = a * 45deg
    let p1 = (cx + 1.25 * calc.cos(ang), cy + 1.25 * calc.sin(ang))
    let p2 = (cx + 1.5 * calc.cos(ang + 12deg), cy + 1.5 * calc.sin(ang + 12deg))
    line(p1, p2, stroke: 1.4pt + rgb("#d9cfb9"))
  }
  // PVS 环
  circle((cx, cy), radius: 1.15, fill: rgb("#22b6c8"), stroke: none)
  // 血管壁（黑色环）
  circle((cx, cy), radius: 0.86, fill: luma(20), stroke: none)
  // 血液
  circle((cx, cy), radius: 0.68, fill: rgb("#c0392b"), stroke: none)
  // 转移箭头
  line((cx - 0.95, cy - 0.1), (cx - 0.62, cy - 0.1), stroke: 0.9pt + luma(20), mark: (start: "stealth", end: "stealth", fill: luma(20), scale: 0.5))
  content((cx - 1.33, cy - 0.42), text(size: 8.5pt, {[$t_(p b)$]}))
  line((cx + 0.95, cy + 0.55), (cx + 1.75, cy + 1.25), stroke: 0.9pt + luma(20), mark: (end: "stealth", fill: luma(20), scale: 0.5))
  content((cx + 2.05, cy + 0.95), text(size: 8.5pt, {[$t_(e p)$]}))
  content((cx, cy + 1.0), text(size: 7.5pt, {[$bold("PVS")$]}))
  content((cx + 0.2, cy + 0.02), text(size: 8pt, fill: white, {[血液]}))
  content((cx + 1.3, cy + 1.75), text(size: 8pt, {[ECS]}))
}), width: 100%)

*区室间转移系数。*　我们用下式建模两个区室 $alpha$ 与 $beta$ 之间的转移系数：

#eq("8.6", $ t_(alpha beta) = sigma_(alpha beta) C_(alpha beta) D^*, $)

其中 $sigma_(alpha beta)$ 是区室间界面的体积比表面积（单位 $"m"^(-1)$），$C_(alpha beta)$（单位 $"m"^(-1)$）是正比于分子从区室 $alpha$ 到区室 $beta$ 所经平均路径长度倒数的系数。

血管的体积比表面积 $sigma_(b p)$ 在人类中被报道为 10 mm⁻¹ 到 13 mm⁻¹ 之间（Lauwers et al., 2008）。在健康组织中，通常假定血脑屏障实际上对钆布醇不可渗透（Jost et al., 2017; Weinmann et al., 1984）。然而，典型灌注 MRI 序列评估渗漏的时间尺度为分钟（Sourbron et al., 2009）。用类淋巴 MRI 分析示踪剂输运时，相关时间尺度为天，即使非常小的转移系数也可能对输运产生显著影响。Koch 等（2020）用微观尺度模型估计，相当于 $t_(p b) <= 1 times 10^(-5) "s"^(-1)$ 的转移系数不太可能在动态磁敏感对比 MR 灌注测量约 2 分钟持续时间内对信号产生显著渗漏效应。#footnote[把 1×10⁻¹⁰ m s⁻¹ 的扩散壁渗透率（Koch et al., 2020）与 10 mm⁻¹ 的体积比表面积（Lauwers et al., 2008）结合。] Chagnot 等（2021）综述了痴呆患者以及表现正常衰老人群中对比剂跨血脑屏障渗漏的动态对比增强（DCE）MRI 研究（采集时间 5–25 分钟），他们报道 $t_(p b)$ 的值在 $0.01–40 times 10^(-6) "s"^(-1)$ 范围，其中较大值归因于各种痴呆引起的血脑屏障破坏。#footnote[假定 $t_(p b)$ 等于 DCE MRI 信号分析中 Patlak 模型（Patlak et al., 1983; Sourbron et al., 2009）的 $K^"trans"$。注意 $t_(p b)$ 是微观尺度参数，可能大于相应的体素尺度 $t_(p b)$，后者包括 ECS 与星形胶质细胞终足鞘的阻力，并与平均区室间浓度梯度而非跨内皮的微观尺度梯度一起出现。] 与 MRI 数据比较，Vinje 等（2023，补充材料）用计算机仿真估计的最高清除率对应 $t_(p b) <= 2.1 times 10^(-5) "s"^(-1)$。这里我们取 $t_(p b)$ 在 $0–2.1 times 10^(-5) "s"^(-1)$ 范围。基于两个（小鼠）皮层血管网络的几何重建以及星形胶质细胞终足鞘几何的理论模型，Koch 等（2023）估计 $sigma_(e p) C_(e p)$ 的值为 $72–85 "mm"^(-2)$，对应转移系数 $t_(e p) = 2.7–3.1 times 10^(-2) "s"^(-1)$（使用 $D^* = 3.7 times 10^(-4) "mm"^2 \/ "s"$）。他们还估计，沿穿过 ECS 并跨过终足鞘的路径，（较长的）ECS 路径的有效渗透率大约等于（较短的）穿过终足鞘的路径，并会给 $t_(e p)$ 的估计增加约 0.5 的因子。此外，他们估计了微动脉、毛细血管和静脉的星形胶质细胞终足鞘 $C_(e p)$，数值在 $0.5–6 "mm"^(-1)$ 范围，最小值（对应微动脉）比网络平均值小一个数量级。对所有相关 PVS 假定该值，我们得到 $t_(e p) approx 1.7 times 10^(-3) "s"^(-1)$（$C_(e p) = 0.25 "mm"^(-1)$，$sigma_(e p) = 18 "mm"^(-1)$（Koch et al., 2023, Tab. 1），$D^* = 3.7 times 10^(-4) "mm"^2 \/ "s"$）。

*边界条件与表面膜。*　假定没有膜阻碍从 PVS 到 SAS 的通路，我们可以估计 PVS 的边界电导率为

#eq("8.7", $ k_p = n_p L^(-1) D^*, $)

其中 $L$ 是边界层厚度（见图 8.2）。成人脑的胶质界膜曾被估计为 20–40 μm（Brøchner et al., 2015）。假定 $L = 20$ μm、$n_p = 0.04$，得到 $k_p = 7.4 times 10^(-4) "mm" dot.op "s"^(-1)$。

ECS 与 SAS 之间构成 ECS 外边界的膜层电导率 $k_e$ 建模为

#eq("8.8", $ k_e = C_"pial" D^*, $)

其中 $C_"pial"$ 是膜系数，正比于跨层输运的可用孔隙空间，反比于其厚度。为估计 $C_"pial"$ 的上界，我们按 $C_"pial" = C_M h_"ES" L^(-1)$ 重新缩放最大穿通微动脉周围星形胶质细胞终足鞘的膜系数 $C_M = 0.5 "mm"$（相应鞘厚度#footnote[使用 Koch 等（2023）的公式 $h_"ES" = 1 + 0.15(r_v - 3)$，血管半径 $r_v = 15$ μm。] $h_"ES" approx 2.8$ μm），其中 $L$ 仍是边界层厚度。对 $L = 20$ μm，这对应上界 $k_e = 2.6 times 10^(-5) "mm" dot.op "s"^(-1)$。作为下界估计，我们考虑膜层实际上不可渗透，$k_e -> 0$。作为边界条件，我们考虑两种：基于 MRI 数据组织浓度估计的 Dirichlet 边界条件（等价于极限 $k_alpha -> infinity$），或假定 SAS 与脑室中给定示踪剂浓度的 Robin 边界条件。

在 Dirichlet 边界条件的情形下，我们使用 Zapf 等（2024）详细介绍的 MRI 数据插值 $u_d$。在具有数据的时间步（4 h、24 h、48 h、70 h）之间，在区域边界 $partial Omega$ 上对数值作时间线性插值。由于 $u_d$ 表示总浓度，该值必须除以 $phi$ 才能得到区室中的流体浓度。为唯一确定 MRI 信号中来自各区室的份额，我们假定各区室的流体浓度处于平衡，因此 $hat(c) = u_d / phi = u_d \/ (n_e + n_p)$。

在 Robin 边界条件的情形下，我们考虑不同表面区域 $partial Omega = partial Omega_"sas" union partial Omega_"vent"$，并用如下拟设建模软脑膜表面 $partial Omega_"sas"$ 与脑室表面 $partial Omega_"vent"$ 上 SAS 中的 CSF 浓度：

#eq("8.9", $ hat(c)(t, partial Omega_zeta) = a_zeta phi^(-1) (-e^(-t \/ tau_1) + e^(-t \/ tau_2)), quad zeta = {"sas", "vent"}, $)

其中 $tau_1 = 4.43 times 10^4 "s"$，$tau_2 = 8.5 times 10^4 "s"$，$a_"sas" = 0.52 "mm"^2 \/ "s"$，$a_"vent" = 0.2 "mm"^2 \/ "s"$。用式 (8.9) 计算的 CSF 浓度与插值 MRI 数据 $u_d$ 的表面平均浓度之间的比较见图 8.3。

*初始浓度。*　由于示踪剂通过鞘内注射给药，脑组织中初始没有示踪剂，$c_(p,0) = c_(e,0) = 0$。

== 8.3　结果

*参数变化。*　参考情景由按表 8.1 标称值选择参数来定义。这意味着采用上一节所述的 Robin 边界条件。除非另有明确说明，所有情形均使用 Robin 边界条件。

为研究双区室模型的参数敏感性，我们改变单个参数而保持其他参数固定（参考情景）。脑内总溶质含量随时间的演化见图 8.4。双区室模型对血管周围有效扩散系数 $D_p^"eff"$ 以及 PVS 到血液的转移系数 $t_(p b)$ 的变化最为敏感。对 $D_p^"eff"$，相对于参考情景（$D_p^"eff" = 3 D_e^"eff"$），峰值示踪剂含量分别增加 11%（$D_p^"eff" = 10 D_e^"eff"$）和 44%（$D_p^"eff" = 100 D_e^"eff"$）。对 PVS 到血液的转移系数，我们观察到分别减少 48%（$t_(p b) = 2.1 times 10^(-5) "s"^(-1)$）和增加 19%（$t_(p b) = 0 "s"^(-1)$）。对其余参数，峰值示踪剂含量最小值与最大值之间的相对差异为：血管周围体积分数 ≤5%，ECS 与 PVS 之间的转移 ≤1.5%，ECS 边界电导率 ≤4%，血管周围边界电导率 ≤8%。

#figimg("8.3", [估计的平均 SAS 示踪剂浓度与脑室中的平均示踪剂浓度（实线）同由 MRI 数据估计的边界数据（$u_d$）均值（虚线）的比较。首先，通过把式 (8.9) 拟合到 $u_d$ 的均值（左图）得到组织中的总浓度。其次，把脑表面 SAS 与脑室中的流体浓度通过除以脑内可供流体流动的体积分数 $phi = 0.2$ 来估计（右图）。], "figures/fig8_3.png", width: 86%)

#figimg("8.4", [双区室模型中不同参数下脑内总示踪剂含量随时间的变化。参数描述见表 8.1。每次改变一个参数，其他参数固定为表 8.1 列出的标称值。], "figures/fig8_4.png", width: 88%)

接下来，我们探索双区室模型（具有 PVS 与 ECS 之间的局部浓度差）与单区室模型（局部平衡）之间差异变得明显的各种情景。为此，我们同时改变 ECS 表面电导率 $k_e$ 与 ECS–PVS 转移系数 $t_(e p)$，其他参数保持参考情景不变。所得脑组织中示踪剂含量演化见图 8.5。降低 $k_e$ 会限制脑组织表面的示踪剂流入与流出速率，从而增加 PVS 通路的相对重要性；降低 $t_(e p)$ 会限制 ECS 与 PVS 区室之间的交换速率。

同时降低 ECS 表面电导率与 ECS–PVS 转移，我们看到示踪剂流入与流出速率相对于参考情景降低。对于较低的 $t_(e p)$，特别是随着 $k_e$ 减小，平衡模型 SC1（或具有大 $t_(e p)$ 的双区室模型）与双区室模型之间出现明显差异。正如预期，SC1 模型在 $t_(e p)$ 较高时与双区室模型结果吻合，而该极限正是其导出时所假设的。

图 8.6 展示了冠状切片中的空间浓度分布（$t_(e p) = 2.0 times 10^(-6) "s"^(-1)$，$k_e = 2.6 times 10^(-6) "mm" dot.op "s"^(-1)$），分别对应有血液清除（$t_(p b) = 0.2 times 10^(-5) "s"^(-1)$）与无血液清除（$t_(p b) = 0$）的情形。无血液清除时，在流入阶段（≤24 h），示踪剂浓度从边界向脑中心单调增加，而 ECS 中的浓度低于 PVS（$c_e - c_p < 0$）。然而，从 PVS 到血液的清除导致一种空间浓度分布：在脑深部 $c_e - c_p >= 0$，而 $c_e - c_p < 0$ 仅在靠近脑表面的小区域中出现（见图 8.6 第二行）。在流出阶段（> 24 h），形成单调剖面。示踪剂既被清除到血液中，也从表面清除到 CSF 中。在流出阶段，由于 PVS 区室的示踪剂清除快于 ECS 区室，处处有 $c_e - c_p <= 0$。

#figimg("8.5", [不同模型下，ECS 与 PVS 之间有效转移系数 $t_(e p)$ 以及细胞外表面层电导率 $k_e$ 不同时脑内总示踪剂含量。实线表示双区室模型，标为 SC1 与 SC2 的虚线表示式 (8.2) 所述的单区室模型。], "figures/fig8_5.png", width: 88%)

我们注意到，类似的定性观察对参考情景也成立，只是 PVS 与 ECS 区室之间的浓度差小得多（相对于 24 h 后最大浓度小于 0.1%）。因此，在参考情景中，两个区室的流体浓度处于平衡，假设 SC1 得到满足。

#figimg("8.6", [冠状切片上，在两个不同时间点、两种不同血液清除率（$t_(p b) = 0.2 times 10^(-5) "s"^(-1)$ 与 $t_(p b) = 0$）下，PVS 区室流体浓度 $c_p$ 与 ECS 区室流体浓度 $c_e$ 的空间分布。], "figures/fig8_6.png", width: 80%)

*与 MRI 数据的比较。*　我们分析了由边界上的 MRI 数据设定的 Dirichlet 边界条件（$k_alpha -> infinity$）所模拟的脑内示踪剂含量演化，并与脑组织内相应的基于 MRI 的示踪剂含量估计进行比较。参数设为参考情景（$k_alpha$ 除外）。图 8.7 显示了在横断面上 72 h 内由 MRI 数据估计并用双区室模型模拟的总浓度 $c_T$。

#figimg("8.7", [随时间变化，双区室（TC）模型（下）的总浓度 $c_T$ 与由 MRI 数据导出的浓度估计（上）的空间分布。真实值范围 $(-0.2, 1.2)$ 被截断到 $(-0.05, 0.15)$ 以去除影响视觉可解释性的离群值。负浓度源于 MRI 数据中的噪声，因为原始 MRI 数据信噪比低（Valnes et al., 2020）。], "figures/fig8_7.png", width: 74%)

图 8.8 显示了全脑以及分别灰质与白质中的总示踪剂含量。相对于双区室模型，SC2 模型的峰值示踪剂含量有所降低（全脑、灰质与白质分别降低 6%、3% 与 11%），而 SC1 与双区室模型重合，表明 ECS 与 PVS 浓度之间处于局部平衡。在没有系统优化参数的情况下，仿真结果与数据吻合良好。在参考参数配置下，模型在约 10–55 h 区间内相比数据高估了白质与灰质中的示踪剂含量。此外可以观察到，最大溶质含量的出现晚于 24 h（边界数据在 24 h 显示最大值）。由于血液清除（如图 8.6 所示），靠近表面的示踪剂浓度可能低于边界处规定的浓度，并在 24 h 时间点后数小时内保持较低，导致持续流入并延迟流出阶段的开始。

#figimg("8.8", [由 MRI 导出的数据与双区室、单区室模型仿真的全脑、灰质与白质总示踪剂含量。标签 TC 表示双区室模型，标签 SC1 与 SC2 表示式 (8.2) 所述相应的单区室模型。], "figures/fig8_8.png", width: 90%)

== 8.4　讨论

*PVS 与 ECS 之间的快速平衡。*　单区室模型（SC1）由双区室模型假定转移系数 $t_(e p)$ 足够高以使各区室处于平衡而导出，与 MRI 数据估计的浓度演化比较支持这一假设（图 8.7）。若要在 PVS 与 ECS 区室之间建立局部非平衡构型，转移系数 $t_(e p)$（正比于星形胶质细胞终足鞘渗透率）需要比文献数据所支持的下界估计小一个数量级（见表 8.1），即使对于脑表面较低的 ECS 电导率也是如此（图 8.5）。我们可以用简单的理论考虑来支持双区室模型的观察。跨星形胶质细胞终足鞘的 ECS–PVS 转移速率与 ECS 中横向扩散速率之比由 Damköhler 数给出，#footnote[在星形胶质细胞终足鞘界面 $Gamma$ 上平衡通量给出 $integral_Gamma -n_e D_e^"eff" (nabla c_e dot.op bold(n)) d s = integral_Omega t_(e p) (c_p - c_e) d x$。假定参数均匀且通量沿法向，我们可以积分并无量纲化（$nabla^star := L_(e p) nabla$，$c_alpha^star := C_0 c_alpha$，$sigma^star_(e p) := (integral_Gamma d s) (integral_Omega d x)^(-1)$），得到 $-nabla^star c_e^star dot.op bold(n) = "Da" (c_p^star - c_e^star)$，其中 $"Da" = t_(e p) L_(e p) (n_e D_e^"eff" sigma_(e p))^(-1)$。] $"Da" = t_(e p) L_(e p) (n_e D_e^"eff" sigma_(e p))^(-1)$，其中 $L_(e p)$ 是特征横向长度尺度（平均血管间距）。取 $L_(e p) = 50$ μm（作为平均血管间距），得到 $"Da" approx 0.3–3$，据此认为两种速率大致相等。相应的特征时间尺度为 $T = t_(e p)^(-1) approx 30–600 "s"$（使用表 8.1 的范围）。PVS 中纵向输运的时间尺度为 $T_d = L_ell^2 (D_p^"eff")^(-1)$，其中 $L_ell$ 为特征纵向长度尺度。取 $L_ell = 0.5$ cm、$D_e^"eff" <= D_p^"eff" < 100 D_e^"eff"$，得到 $T_d approx 2–200 times 10^3 "s"$。因此，即使对 $D_p^"eff"$ 取上限估计，横向输运速率仍主导纵向输运速率，导致 PVS 与 ECS 区室中的浓度快速达到平衡。

*脑表面膜对流入与流出速率影响甚微。*　把 PVS 表面电导率提高到标称值以上对脑内示踪剂含量影响很小（图 8.4），表明对 $k_p >= 1 times 10^(-4) "mm" \/ "s"$，表面膜对沿 PVS 的示踪剂流入不构成显著屏障。类似地，给定 ECS–PVS 快速交换，在文献值支持的范围内改变 ECS 表面膜电导率 $k_e$ 对脑内示踪剂含量影响很小。示踪剂可以绕过 ECS 表层，沿渗透性更高的 PVS 进入脑，再通过星形胶质细胞终足鞘扩散到 ECS。

*有效扩散率与血液清除。*　（在参考情景中）对双区室模型影响最大的两个参数是血管周围扩散系数 $D_p^"eff"$ 与 PVS–血液转移系数 $t_(p b)$（见图 8.5）。

单区室模型（SC1）的有效扩散系数 $D^"eff"$ 与各区室各自的扩散系数相关，$D^"eff" \/ D_e^"eff" = (n_p gamma + n_e) \/ (n_p + n_e)$（其中 $gamma = D_p^"eff" \/ D_e^"eff"$）。Ray 等（2021）基于小鼠 MRI 数据估计 $D^"eff" \/ D_e^"eff"$ 为 10–25，对应 $gamma = 100–265$（$n_e \/ n_p = 10$）。Vinje 等（2023）估计 $D^"eff" \/ D_e^"eff"$ 在 1.1 到 7.0 之间，对应 $gamma = 2–67$。对本文研究的单个受试者，我们在 $D^"eff" \/ D_e^"eff" = 1$ 时取得了数据与仿真之间良好的拟合。

PVS–血液转移系数 $t_(p b)$ 建模钆布醇跨血脑屏障的清除。参考值 $t_(p b) = 2.1 times 10^(-6) "s"^(-1)$ 落在 Chagnot 等（2021）综述文章所报道的钆基对比剂血液—脑输运系数范围内：正常衰老为 $0.01–34 times 10^(-6) "s"^(-1)$，脑小血管病为 $0.5–13 times 10^(-6) "s"^(-1)$，轻度认知障碍或阿尔茨海默病患者为 $0.01–40 times 10^(-6) "s"^(-1)$。多发性硬化与胶质瘤等疾病已知会导致血脑屏障破坏，使血管壁渗透率增加最多可达数个数量级。本研究所用 MRI 数据属于正常衰老类别。

== 8.5　结论

脑组织示踪剂输运的双区室模型使我们能够研究区室特异性扩散系数与膜特异性转移系数的影响，并把双区室模型的模型参数与先前采用的单区室模型联系起来。我们发现，在广泛的参数范围内，由于 ECS 与 PVS 区室之间通过星形胶质细胞终足鞘的快速转移，单区室模型（SC1）可作为双区室模型的良好近似。与参考 MRI 数据的浓度分布比较，我们发现细胞外扩散、ECS 与 PVS 区室之间的快速交换以及示踪剂向血液的清除相结合，提供了一个能够解释在鞘内注射钆基对比剂后 70 h 内患者个体化脑组织几何中示踪剂演化的模型。

== 参考文献

#reflist(refs-ch08)
