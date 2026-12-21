#import "../template.typ": *

= 第 18 章　估算射频线圈附近组织中的电场与 SAR

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Rosti Lemdiasov、Arun Venkatasubramanian、Ranga Jegadeesan]]

== 1　引言

用于提供电力和执行通信的感应系统在医疗植入物中已变得无处不在 \[1,2,3\]。在现代文献中\[4,5,6,7,8,9\]，有许多设计方法用于构建鲁棒的基于感应的无线链路，其中一些包括基于暴露规则的约束作为其设计方法的一部分。我们发现，人们非常依赖全波仿真工具（例如 Ansys HFSS、Remcom XFdtd 和 Zurich Med Tech SIM4LIFE）进行暴露评估。然而，在某些情况下，这可能是了解组织中电磁场分布的唯一方法，这是人体组织的非均匀色散行为及其相关的不规则分层几何形状的结果。然而，我们失去了从基本电磁原理的角度直观理解人体电磁现象的能力，例如\[10, 11\]中概述的那些。此外，使用全波仿真工具非常复杂，需要熟悉该工具，并且需要大量的设置时间和计算工作量。在本文中，我们提出了简化暴露评估的真诚尝试，以便可以显着减少所需的工作量，同时不影响结果的准确性。我们通过尝试估计人体中的电场来解决这个问题，因为附近的感应系统具有与人体相邻的射频线圈。然后可以使用公认的组织特性 \[12\] 根据第一原理计算比吸收率 (SAR) 和感应电流，并与监管限值进行比较。

== 2　组织中的 SAR

医疗植入物中使用的感应系统产生的磁场会在暴露于磁场的组织中感应出电流。这些电流会产生热量，如果不加以控制，可能会导致组织损伤。为了解决这个问题并规范感应技术的使用，以确保医疗设备的安全操作条件，美国食品和药物管理局 (FDA) 法规和欧盟 CE 法规强制执行暴露限制。两个监管机构都使用 SAR 指标作为评估电场暴露的关键标准。为了引用一般暴露的 SAR 监管限制，FDA 与联邦通信委员会 (FCC) 协调，将躯干和头部包含 1 g 组织质量的体积平均限制为 1.6 W/kg \[13\]。欧盟的相应限制是包含 10 克组织的体积的平均值为 2 W/kg \[14\]。

在典型的感应充电系统中，接收线圈是植入物的一部分，位于组织内一定深度（图 1）。植入物充电速率取决于发射频线圈和接收线圈之间的距离。在低频下（当组织中的趋肤深度与组织尺寸相比较大时），组织对生成的磁场的影响可以忽略不计。因此，为了估计充电率，不需要考虑组织，并且可以将系统视为存在于空气中。这也意味着磁场造成的组织损失仅占传递到植入物的功率的一小部分。因此，对于距发射频线圈的不同距离，可以简单地计算发射频线圈的磁场，就像在空气中一样。然而，组织损失虽然很小，但却是暴露评估的关键因素。

#figimg("1", [发射频线圈、接收线圈和生物组织], "figures/ch18_fig1.jpg", width: 84%)

为了评估这些损失，我们观察时变磁场产生的电场。电场导致循环涡流并引起加热。正是这种加热需要保持在一定限度内，这方面使用的度量标准是比吸收率，其定义为每公斤组织吸收的热能量，以 W/kg 表示。

为了估计由于位于组织附近的某个发射频线圈而产生的 SAR，通常需要使用 Ansys HFSS 等软件包对加载生物组织的线圈进行全波仿真。此外，需要对发射器和暴露组织之间的一系列距离进行此类模拟，以便可以估计安全间隔距离。对于每个距离，我们可以计算出与组织中最大允许 SAR 相对应的最大允许电流和输入射频功率。要完成这项工作，需要大量的计算资源和时间。有没有更简单的方法来估计组织中的电场和 SAR？

== 3　组织

人体中有四种丰富的组织对暴露评估特别感兴趣：皮肤、脂肪、肌肉和骨骼。这些组织中的每一种都表现出不同的与频率相关的材料特性，例如介电常数、电导率和质量密度。根据给定感兴趣频率下的组织特性，我们可以识别损耗最大的组织类型，该类型将表现出最高的单位场强 SAR。

作为示例，让我们选择 ISM 频率，例如 13.56 MHz。对于所选频率，肌肉组织消耗大部分功率。出于模拟目的，我们在发射频线圈旁边使用一块肌肉组织并研究加热效果。我们选择的频率下肌肉组织的相对介电常数为 138 \[14\]，这表明与空气中的电场相比，体内的电场衰减了多少。此外，肌肉组织的电导率为0.628 S/m。电导率还有助于衰减组织内的电场。下一章讨论电场及其组成部分。

== 4　组织内部电场的两个分量

从电磁学可知，电场可以表示为两个分量之和：

#eqn($ upright(bold(E)) = - nabla phi - j omega upright(bold(A)) $)

其中 φ 是标量电势（电荷作为源），A 是磁矢量势（电流作为源）。为了便于分析，我们将 − ∇ φ 称为“电荷”电场，将 − jω A 称为“电流”电场。那么，以下内容成立：

#eqn($ upright(bold(E)) = upright(bold(E))_(c h a r g e) + upright(bold(E))_(c u r r e n t) $)

无线充电系统中的发射频线圈在通电时会产生两种类型的电场。当发射频线圈接近生物组织时，电场的“电荷”和“电流”分量在组织内的表现截然不同。

=== 4.1　“电荷”电场

“电荷”电场线有起点（正电荷）和终点（负电荷）（图 2）。

#figimg("2", [电场的“电荷”分量], "figures/ch18_fig2.jpg", width: 84%)

当电荷在发射频线圈上积聚时，磁力线在线圈上开始并结束（在生物组织外部）。也就是说，每条“电荷”电场线都会进入组织块，然后离开组织块。这种“电荷”电场会因组织块表面积聚的电荷而显着衰减（通过复杂的因子 $epsilon_r - j frac(sigma, omega epsilon_0) = 138 - j 833$）（图 3）。

#figimg("3", [组织中“电荷”电场的衰减], "figures/ch18_fig3.jpg", width: 84%)

=== 4.2　“电流”电场

一般来说，“电流”电场并不是无发散的，因为线圈中的电流在环路的不同点处是不一样的。然而，如果发射频线圈的自谐振频率很高（与所选频率相比），则可以认为整个线圈的电流是相同的。让我们考虑一个电流 I 始终相同的环路，如下图所示（图 4）。

#figimg("4", [电流环路], "figures/ch18_fig4.jpg", width: 84%)

环路的“电流”电场可以写成如下：

#eqn($ upright(bold(E)) (upright(bold(r))) = - frac(j omega mu_0, 4 pi) I integral.cont frac(exp (- j k lr(|upright(bold(r))' - upright(bold(r))|)), lr(|upright(bold(r))' - upright(bold(r))|)) d arrow(l)' $)

可以证明，在自由空间中，电流回路的“电流”电场发散为零。这意味着该电场线没有起点也没有终点，也就是说，它们终止于自身。正如磁场 B 一样，电流环的“电流”电场由自终止磁力线组成（图 5）。

#figimg("5", [“电流”电场的场线], "figures/ch18_fig5.jpg", width: 84%)

其中一些线完全位于组织块内部。这些线不会因表面电荷而减弱，因为这些线从不穿过表面。如果圆形发射频线圈平行于组织块放置，则电场的“电流”分量在组织块内部不会衰减。因此，“电流”电场有助于组织加热 (SAR)。

=== 4.3　使用距组织 10 cm 处的发射频线圈的 HFSS 模拟来比较组织负载的效果

当没有组织（无负载）时，绘制距线圈 10 cm 的平面内的电场。当存在组织（加载）时，绘制直径 Ø40 厘米、高 6 厘米的肌肉组织圆柱体表面的电场，发射频线圈距离仍为 10 厘米。

从表 1 中我们观察到，如果引入组织，发射频线圈在距离发射频线圈 10 厘米的平面处产生的电场会有很大不同。组织的存在显着减弱了整体电场。根据我们之前对电场类型的定义，组织内部衰减的是“电荷”电场。

#tab("1", [加载与未加载仿真结果的比较], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*5,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[距离（cm）]], [#strong[HFSS 未加载仿真]], [#strong[]], [#strong[HFSS 加载仿真]], [#strong[]], [#strong[]], [#strong[圆形线圈电场]], [#strong[]], [#strong[圆形线圈电场]], [#strong[]], [#strong[]], [#strong[自由空间]], [#strong[数值（V/m）]], [#strong[数值（V/m）]], [#strong[加载人体组织]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [10],
  [#image("../figures/ch18_tab1a.png", width: 100%)],
  [5.62],
  [1.63],
  [#image("../figures/ch18_tab1b.png", width: 100%)],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

== 5　“均匀电流”近似

当射频线圈被激励时，线圈中会产生电流，并且线圈的不同部分上会积聚电荷。电流产生“电流”电场，电荷产生“电荷”电场。从前面的章节可以清楚地看出，射频线圈中流动的电流负责产生“电流”电场，而“电流”电场又对 SAR 产生影响。如果线圈的工作频率比自谐振频率低几倍，则假设流经射频线圈的电流均匀是很有意义的。线圈可以建模为短电流元件的组合（图 6）。

#figcetz("6", [电流元、电流区间与观察点], {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *

line((0.0, 2.2), (3.2, 4.6), stroke: 3.2pt + c-main-d, mark: (end: ">", fill: c-main-d, scale: 0.65))
content((-0.15, 5.25), text(size: 9.5pt)[电流元 $I d arrow(l)$])
line((0.9, 2.4), (5.2, 0.45), stroke: 1.6pt + c-accent, mark: (end: ">", fill: c-accent, scale: 0.55))
content((3.55, 2.15), text(size: 12pt, weight: "bold", fill: c-main-d)[$arrow(r)$])
circle((5.45, 0.25), radius: 0.16, fill: c-main-d, stroke: none)
content((7.15, 0.25), text(size: 9.2pt)[观察点])

  })
}, width: 92%)

来自短路电流元件的“电流”电场如下：

#eqn($ upright(bold(E)) = - frac(j omega mu_0, 4 pi) bullet I bullet arrow(bold(l)) / r bullet exp (- j k r) $)

每个元素都对“电流”电场做出贡献。将元素的贡献相加，可以计算并绘制“电流”电场，从而提供 SAR 的估计值。下图演示了如何通过小电流元件的排列形成射频线圈（图 7）。

#figcetz("7", [用于计算电流电场的射频线圈粗略示意图], {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *

let pts = ((0.0, 0.0), (2.2, 1.0), (4.4, 0.4), (4.8, -1.2), (2.6, -2.2), (0.3, -1.3))
let edges = ((0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 0))
for e in edges {
  let a = pts.at(e.at(0)); let b = pts.at(e.at(1))
  line(a, b, stroke: 2.4pt + c-main-d, mark: (end: ">", fill: c-main-d, scale: 0.55))
}
line((2.4, -0.3), (7.2, 0.85), stroke: 1.4pt + c-accent, mark: (end: ">", fill: c-accent, scale: 0.5))
content((4.95, 0.7), text(size: 11pt, weight: "bold", fill: c-main-d)[$arrow(r)$])
circle((7.35, 0.9), radius: 0.15, fill: c-main-d, stroke: none)
content((8.45, 0.9), text(size: 9pt)[观察点])
content((2.25, 1.55), text(size: 9pt, fill: c-main-d)[电流环路])

  })
}, width: 92%)

在执行功率传输计算时，我们在实践中使用了几种常见的线圈几何形状。可以编写代码（MATLAB、C++ 或其他）来通过短线元件的组合生成几种常用的线圈几何形状（图 8）。

#figcetz("8", [五种常见线圈], {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *

let lab(x, t) = content((x, -0.25), text(size: 8.0pt, fill: c-main-d)[#t])
// 1 圆形线圈
circle((-6.4, 1.0), radius: 0.95, stroke: 1.2pt + c-main-d)
lab(-6.4, [圆形线圈])
// 2 螺线管线圈
for k in range(6) {
  circle((-4.45 + k * 0.25, 1.0), radius: 0.68, stroke: 0.9pt + c-main-d)
}
lab(-3.2, [螺线管线圈])
// 3 平面螺旋线圈
for k in range(5) {
  circle((0.0, 1.0), radius: 0.22 + k * 0.18, stroke: 0.9pt + c-main-d)
}
lab(0.0, [平面螺旋线圈])
// 4 方形螺线管线圈
for k in range(5) {
  rect((2.55 - k * 0.13, 0.15 + k * 0.13), (3.85 + k * 0.13, 1.85 - k * 0.13), stroke: 0.85pt + c-main-d, radius: 0.01)
}
lab(3.2, [方形螺线管线圈])
// 5 方形螺旋线圈
for k in range(4) {
  rect((5.5 + k * 0.18, 0.16 + k * 0.18), (7.3 - k * 0.18, 1.84 - k * 0.18), stroke: 0.9pt + c-main-d, radius: 0.01)
}
lab(6.4, [方形螺旋线圈])

  })
}, width: 92%)

给定输入参数（半径、节距等），可以生成最常见的线圈几何形状。此外，对于此类线圈，可以计算空间中任意点的磁场和“电流”电场的值。

我们对此类线圈对附近人体组织（皮肤、肌肉、脂肪、骨骼）的影响感兴趣。正如已经讨论过的，“电流”电场在穿过空气与组织边界时可能不会衰减。最高的电场（和 SAR）出现在面向发射频线圈的身体表面。我们计算身体表面的电场并找到电场（和SAR）的最大值。

== 6　去除组织块

“电流”电场是组织加热 (SAR) 的主要贡献者，并且它不会在组织内部衰减。这意味着我们可以在没有组织的情况下使用“均匀电流”模拟对发射频线圈进行射频模拟，然后使用该模拟的结果（“电流”电场）来估计最大 SAR（图 9）。

#figimg("9", [用单个（非全波）卸载“均匀电流”模拟代替多个全波加载仿真], "figures/ch18_fig9.jpg", width: 84%)

我们计算距线圈不同距离的几个平面上每单位输入射频功率的 SAR 最大值。然后，我们调整输入射频功率，使 SAR 达到最大允许值。这样，对于距线圈的一定距离范围，可以获得给定发射频线圈的最大射频功率。

值得一提的是，HFSS 模拟在设置时间、模拟时间、数据处理和许可成本方面都很昂贵。对于这些术语中的每一项，“均匀电流”模拟都很便宜。

== 7　最大允许电流

当将发射频线圈移离组织块时，我们可以向线圈提供更多射频功率（这样就不会超过 SAR 限制）（图 10）。

#figimg("10", [到组织距离上的最大允许电流，I (d)], "figures/ch18_fig10.jpg", width: 84%)

组织距离线圈越远，在达到 SAR 限制之前可以承受的电流就越大。

== 8　验证：HFSS 与“均匀电流”

为了验证组织内发射频线圈的电场接近自由空间中的电场的想法，进行了两种类型的模拟：

#glist(
  [HFSS 全波模拟通过将圆形发射频线圈放置在距线圈几个距离的位置来绘制组织（直径 Ø40 厘米，高 6 厘米）表面上的圆形发射频线圈产生的电场。],
  [“均匀电流”模拟。我们定义一个带有均匀电流的圆形线圈，并在与线圈平行的几个平面上绘制电场。这不是全波模拟。])

我们使用一圈 Ø17 厘米圆形线圈。

电场最大值相差约 3%。

HFSS 模拟与“均匀电流”模拟之间的比较如表 2 所示。

#tab("2", [加载 HFSS 仿真与未加载“均匀电流”近似的比较], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*5,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[距离（cm）]], [#strong[HFSS 圆形线圈电场]], [#strong[]], [#strong[“均匀电流”近似圆形线圈电场]], [#strong[]], [#strong[]], [#strong[场图]], [#strong[数值（V/m）]], [#strong[数值（V/m）]], [#strong[场图]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [2],
  [#image("../figures/ch18_tab2a.png", width: 100%)],
  [8.01],
  [7.85],
  [#image("../figures/ch18_tab2b.png", width: 100%)],
  [4],
  [#image("../figures/ch18_tab2c.png", width: 100%)],
  [4.80],
  [4.71],
  [#image("../figures/ch18_tab2d.png", width: 100%)],
  [6],
  [#image("../figures/ch18_tab2e.png", width: 100%)],
  [3.18],
  [3.12],
  [#image("../figures/ch18_tab2f.png", width: 100%)],
  [8],
  [#image("../figures/ch18_tab2g.png", width: 100%)],
  [2.25],
  [2.19],
  [#image("../figures/ch18_tab2h.png", width: 100%)],
  [10],
  [#image("../figures/ch18_tab2i.png", width: 100%)],
  [1.63],
  [1.60],
  [#image("../figures/ch18_tab2j.png", width: 100%)],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

HFSS 完成的全波模拟计算量很大，并且需要相当长的时间才能执行。我们看到，相对简单的“均匀电流”模拟在不使用 HFSS 的情况下产生了大致相同的结果。

== 9　组织中的趋肤深度衰减

上面，我们假设组织的存在不会显着改变组织外部的场。我们什么时候可以做出这样的假设呢？我们的答案是，趋肤深度应明显大于组织厚度：δ ≫ t，这发生在低频情况下。在相反的极限情况（高频）下，趋肤深度很小，并且边界附近的外场有显着的衰减。这对应于金属（高导电材料）的情况，其中电场接近于零。如果趋肤深度与组织厚度相当，我们需要一个公式来描述边界附近外场的衰减。描述组织附近外场衰减的最简单方法可以通过引入指数 exp (− t / δ) 来完成。然而，如果我们规定衰减为 exp (− t #super[′] / δ)，其中 t #super[′] 是组织块 R 的厚度 t、距离 d 和半径（一半大小）的加权组合（逆加权），则我们与全波模拟会得到更好的一致性：$t' = 1 \/ (1 / t + 1 / d + 1 / R) .$ 以下是我们进行此类加权的基本原理：

#glist(
  [如果 t \< d 且 t \< R，我们会得到深度为 exp (− t / δ) 的场的直接指数衰减，即 t #super[′] ≈ t。])

#glist(
  [如果 d \< t 且 d \< R，则线圈布线靠近组织。体内几乎所有的感应电流都在线圈接线旁边流动。组织厚度 d 和组织尺寸 2 R 的影响非常小。所以 t#super[′] ≈ d。])

#glist(
  [如果 R ≪ r 且 R ≪ d，则电场从侧面渗透到组织中。所以R起到了厚度的作用：t #super[′] ≈ R。])

在下图中，我们绘制了最大电场对电导率的依赖性（图 11）。我们将“均匀电流”近似（理论）与 HFSS 模拟进行比较。在“均匀电流”近似中，我们首先计算最大电场，然后将其衰减因子 exp (− t #super[′] / δ)。在 HFSS 模拟中，我们使用直径为 2 R = 20 cm 的组织盘。

#grid(columns: (1fr,)*3, column-gutter: 0.5em, ..(
  [#align(center,image("../figures/ch18_subm.jpg", width: 100%))],
  [#align(center,image("../figures/ch18_subn.jpg", width: 100%))],
  [#align(center,image("../figures/ch18_subo.jpg", width: 100%))],
))
#v(0.35em)

#figimg("11", [一系列组织电导率 (0.002–100 S/m)、三种介电常数 (1、10、100)、三种线圈-组织距离 (2 cm、6 cm、10 cm) 和三种组织厚度 (4 cm、6 cm、8 cm) 的最大电场], "figures/ch18_fig11.jpg", width: 84%)

首先，我们从图中看到，增加 ε #sub[r] 的值会导致图左侧的 HFSS 曲线更加平坦（电导率较低）。这完全符合我们的观点，即高 ε #sub[r] 会导致“电荷”电场显着衰减。

其次，对于 HFSS 和理论估计（“均匀电流”模拟），我们观察到高电导率 (σ \> 1 S/m) 下的下降。作为参考，13.56 MHz 下的肌肉电导率为 0.628 S/m。我们认为，HFSS 模拟与“均匀电流”估计之间存在令人满意的一致性。

“均匀电流”估计可以很好地描述 RF 线圈附近组织表面上形成的最大电场（以及 SAR）。

当组织中的趋肤深度 δ 与 $1 \/ (1 / t + 1 / d + 1 / R)$ 相当时，左侧平坦响应（低 σ）和右侧指数衰减（高 σ）之间的过渡大致发生。

== 10　结论

我们证明，无需使用全波模拟软件，使用简单、省时和节能的方法就可以令人满意地估计体内电场。

谈到射频线圈与人体的相互作用，可以得出以下结论：

#glist(
  [电场的“电荷”分量在生物组织内显着衰减（如果 ε #sub[r] ≫ 1），通常造成的损失可以忽略不计。“电流”分量可能不会经历显着的衰减。],
  [它是电场的“电流”分量，主要负责加热组织。],
  [为了估计位于一定距离的组织块内的电场和 SAR，执行仅产生“电流”电场的无负载模拟（“均匀电流”模拟）可能就足够了。])

== 参考文献

#reflist((
  [Zeng, F. G., Rebscher, S., Harrison, W., Sun, X., & Feng, H. (2008). Cochlear implants: System design, integration, and evaluation. IEEE Reviews in Biomedical Engineering, 1, 115–142.],
  [Loeb, G. E., Peck, R. A., Moore, W. H., & Hood, K. (2001). BionTM system for distributed neural prosthetic interfaces. Medical Engineering & Physics, 23 (1), 9–18.],
  [Weiland, J. D., & Humayun, M. S. (2014). Retinal prosthesis. IEEE Transactions on Biomedical Engineering, 61 (5), 1412–1424.],
  [Lemdiasov, R., & Venkatasubramanian A. (2017). Transmit coil design for wireless power transfer for medical implants. In: 39th annual international conference of the IEEE engineering in medicine and biology society, July 11–15, 2017, Jeju Island, Korea.],
  [Jegadeesan, R., & Guo, Y.-X. (2012). Topology selection and efficiency improvement of inductive power links. IEEE Transactions on Antennas and Propagation, 60 (10), 4846–4854.],
  [RamRakhyani, A., & Lazzi, G. (2013). On the design of efficient multicoil telemetry system for biomedical implants. IEEE Transactions of Biomedical Circuits and Systems, 7 (1), 11–23.],
  [Jegadeesan, R., Nag, S., Agarwal, K., Thakor, N., & Guo, Y.-X. (2015). Enabling wireless powering and telemetry for peripheral nerve implants. IEEE Journal of Biomedical and Health Informatics, 19, 958–970.],
  [Christ, A., Douglas, M. G., Roman, J. M., Cooper, E. B., Sample, A. P., Waters, B. H., Smith, J. R., & Kuster, N. (2013). Evaluation of wireless resonant power transfer systems with human electromagnetic exposure limits. IEEE Transactions on Electromagnetic Compatibility, 55 (2), 265–274.],
  [Makarov, S., Horner, M., & Noetscher, G. (2018). Brain and human body modeling. Cham: Springer.],
  [Jackson, J. D. (1962). Classical electrodynamics. New York: John Wiley & Sons.],
  [Stratton, J. A. (1941). Electromagnetic theory. New York: John Wiley & Sons.],
  [“ http:\/\/niremf.ifac.cnr.it/tissprop ”. Accessed 6 Jan 6 2020.],
  [47 CFR 1.131, “ https:\/\/www.fcc.gov/general/fcc-policy-human-exposure ”. Accessed 6 Jan 2020.],
  [ICNIRP guidelines for limiting exposure to time-varying electric, magnetic and electromagnetic fields (up to 300 GHz), “ https:\/\/www.icnirp.org/cms/upload/publications/ICNIRPemfgdl.pdf ”. Accessed 6 Jan 2020.]))
