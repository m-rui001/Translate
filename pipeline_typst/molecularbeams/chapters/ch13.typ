#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 13 章　利用连续斯特恩-格拉赫效应的彭宁阱精密物理
#byline([Klaus Blaum　Günter Werth])

== 1　引言

“一个永远漂浮在自由空间中的静止单个原子粒子”（H. Dehmelt）将是精密测量原子性质与检验基本理论的理想对象。当然，这样的理想最终永远无法真正实现。离子阱使我们能够非常接近这一理想：在离子阱中，电磁力把带电粒子约束在良好受控的条件下，约束时间实际上可以无限长。与此同时，人们发展出了灵敏的探测方法，可以观测单个被囚禁的离子。还可以采用多种冷却方法，使被囚禁的离子几乎静止。在各种离子阱的实现方案中，本章讨论所谓彭宁阱（Penning trap），它利用静电场和静磁场来约束离子。在简要讨论彭宁阱的性质之后，我们考察包括应用“连续斯特恩-格拉赫效应”在内的各种实验；这些实验近来使人们能够精确测定粒子与反粒子的质量和磁矩。这些测定结果为检验基本理论和对称性提供了输入。

== 2　彭宁阱的性质

本文所述实验中所用的彭宁阱由一组对称堆叠的圆柱形电极构成，如图 1 所示。

#figimg("1", "ch13_f01.png", [我们的圆柱形彭宁阱示意图；该电极构型可用于囚禁单个高电荷离子。], width: 56%)

外电极（彼此相连）与中心环电极之间施加静态电压。当端帽电极处于正极性时，带正电的粒子在轴向上受到约束。沿阱轴方向的均匀磁场阻止粒子沿径向逃逸。施加在所谓校正电极（位于环电极与端帽之间）上的附加电压，用来提供一种电势：至少在被囚禁粒子振幅较小时，该电势仅依赖于到阱中心距离的平方。这是高分辨率测定被囚禁离子运动频率的前提。此外，还要求避免被约束离子与背景气体分子碰撞而受到扰动。在我们的装置中，阱电极及其容器盒与液氦浴保持热接触。低温泵吸使残余气压低于 $10^(-16) "mbar"$。因此，在典型长达数月的囚禁时间内，甚至没有观测到被囚禁离子与中性分子发生一次碰撞。

如上所述，离子在这种阱结构中的运动可以解析求解。结果得到三种简谐振荡的叠加：一种是频率为 $nu_z$ 的轴向振荡，它依赖于离子质量 $M$、阱的尺寸和电压；另外两种是频率分别为 $nu_+$ 和 $nu_-$ 的径向振荡。频率 $nu_+$ 接近自由离子在磁场 $B$ 中的回旋频率 $nu_c = q B \/ (2 pi M)$（离子电荷为 $q$），只是受电约束场存在的影响而略有微扰。这种运动的中心绕阱中心以较低的“磁控管频率” $nu_-$ 作轨道运动。图 2 给出了离子运动的示意图。一个重要的关系把运动频率与自由离子的回旋频率联系起来 [1]：

#eqn("1", $ nu_+^2 + nu_-^2 + nu_z^2 = nu_c^2 . $)

关于彭宁阱的更多细节可参见文献 [2, 3]。

#figcetz("2", [彭宁阱中离子运动的示意图。详见正文。], canvas({
  import draw: *
  let ox = 3.6
  let oy = 3.5
  // 磁控管轨道：倾斜椭圆，蓝色虚线，带箭头
  let a = 2.5
  let b = 1.15
  let ang = 22deg
  let pts = range(0, 61).map(k => {
    let i = k * 6
    let t = i * 1deg
    let x = a * calc.cos(t)
    let y = b * calc.sin(t)
    (ox + x * calc.cos(ang) - y * calc.sin(ang), oy + x * calc.sin(ang) + y * calc.cos(ang))
  })
  line(..pts, close: true, stroke: (paint: rgb("#2a5bd7"), thickness: 1.2pt, dash: "dashed"))
  // 轨道上的小回旋圈
  for t in (35deg, 100deg, 165deg, 230deg, 295deg) {
    let x = a * calc.cos(t)
    let y = b * calc.sin(t)
    let cx = ox + x * calc.cos(ang) - y * calc.sin(ang)
    let cy = oy + x * calc.sin(ang) + y * calc.cos(ang)
    circle((cx, cy), radius: 0.13, stroke: (paint: rgb("#2a5bd7"), thickness: 1.1pt))
  }
  // 轨道方向箭头
  let i1 = 2
  let d1 = (pts.at(i1).at(0) - pts.at(i1 + 1).at(0), pts.at(i1).at(1) - pts.at(i1 + 1).at(1))
  line(pts.at(i1), (pts.at(i1).at(0) + d1.at(0), pts.at(i1).at(1) + d1.at(1)), stroke: rgb("#2a5bd7"), mark: (end: "stealth", fill: rgb("#2a5bd7"), scale: 0.6))
  let i2 = 30
  let d2 = (pts.at(i2 - 1).at(0) - pts.at(i2).at(0), pts.at(i2 - 1).at(1) - pts.at(i2).at(1))
  line(pts.at(i2), (pts.at(i2).at(0) + d2.at(0), pts.at(i2).at(1) + d2.at(1)), stroke: rgb("#2a5bd7"), mark: (end: "stealth", fill: rgb("#2a5bd7"), scale: 0.6))
  // 红色离子点
  let t0 = 62deg
  let rx = ox + a * calc.cos(t0) * calc.cos(ang) - b * calc.sin(t0) * calc.sin(ang)
  let ry = oy + a * calc.cos(t0) * calc.sin(ang) + b * calc.sin(t0) * calc.cos(ang)
  line((ox, oy), (rx, ry), stroke: (paint: rgb("#c0392b"), thickness: 1.4pt), mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.65))
  circle((rx, ry), radius: 0.1, fill: rgb("#c0392b"))
  // 绿色轴向运动（光滑正弦波）
  line((ox, oy), (ox, oy + 3.2), stroke: (paint: rgb("#2e8b57"), thickness: 1.2pt), mark: (both: "stealth", fill: rgb("#2e8b57"), scale: 0.55))
  let zpts = range(0, 49).map(k => {
    let t = k / 48
    (ox - 0.48 + t * 0.96, oy + 2.15 + 0.12 * calc.sin(t * 8 * calc.pi))
  })
  line(..zpts, stroke: (paint: rgb("#2e8b57"), thickness: 1.1pt))
  // 坐标三轴
  line((0.5, 0.4), (2.1, 1.1), stroke: (paint: black, thickness: 1.1pt), mark: (end: "stealth", fill: black, scale: 0.55))
  line((0.5, 0.4), (-0.5, 1.15), stroke: (paint: black, thickness: 1.1pt), mark: (end: "stealth", fill: black, scale: 0.55))
  line((0.5, 0.4), (0.5, 2.3), stroke: (paint: black, thickness: 1.1pt), mark: (end: "stealth", fill: black, scale: 0.55))
  // 标注
  content((2.05, 1.25), $x$)
  content((0.8, 1.35), $y$)
  content((0.68, 1.85), $z$)
  content((ox - 0.2, oy - 2.15), text(size: 8pt, fill: rgb("#2a5bd7"))[磁控管运动])
  content((ox + 2.25, oy - 2.3), text(size: 8pt, fill: rgb("#2a5bd7"))[修正回旋运动])
  content((ox + 2.1, oy + 2.55), text(size: 8pt, fill: rgb("#2e8b57"))[轴向运动])
  content((ox - 1.95, oy + 1.05), text(size: 8pt, fill: rgb("#2a5bd7"))[$nu_-$])
  content((rx + 0.55, ry + 0.15), text(size: 8pt, fill: rgb("#2a5bd7"))[$nu_+$])
  content((ox + 0.55, oy + 2.85), text(size: 8pt, fill: rgb("#2e8b57"))[$nu_z$])
  // 物理量标注：ρ_- 为磁控管轨道半径（中心到引导中心），ρ_+ 为小回旋半径，z 为轴向振幅
  content((ox - 1.05, oy + 0.75), text(size: 8pt, fill: rgb("#c0392b"))[$rho_-$])
  content((ox + 2.15, oy - 0.35), text(size: 8pt, fill: rgb("#2a5bd7"))[$rho_+$])
  content((ox - 0.28, oy + 1.55), text(size: 8pt, fill: rgb("#2e8b57"))[$z$])
  // 引线：磁控管运动 → 大椭圆轨道；修正回旋运动 → 小回旋圈
  line((ox + 0.1, oy - 1.85), (ox + 0.43, oy - 1.08), mark: (end: "stealth", fill: rgb("#2a5bd7"), scale: 0.45), stroke: (paint: rgb("#2a5bd7"), thickness: 0.7pt))
  line((ox + 2.15, oy - 1.85), (pts.at(58).at(0) + 0.05, pts.at(58).at(1) - 0.12), mark: (end: "stealth", fill: rgb("#2a5bd7"), scale: 0.45), stroke: (paint: rgb("#2a5bd7"), thickness: 0.7pt))
}), width: 72%)

== 3　由感应镜像电流探测单离子

要在阱实验中达到高精度，必须使用单个被囚禁粒子，以避免与其他离子的库仑相互作用造成扰动。探测单个被囚禁粒子的标准方法是观察激光诱导荧光。然而，这要求离子中存在处于激光波长范围内的光学跃迁。对于高电荷离子或电子、质子及其反粒子等基本粒子，情况并非如此。在这种情况下，可以通过振荡离子在阱电极中感应的镜像电流进行探测 [4]。该电流量级为几 fA，需要非常灵敏的探测方法。这可以用超导高 $Q$ 谐振回路（tank circuit）实现；谐振回路保持在周围氦浴的温度下，并被调谐到离子振荡的共振频率。图 3 给出了径向频率探测方案。回路的噪声功率可以经放大后作傅里叶分析。如果阱中存在离子，傅里叶谱就会在离子振荡的共振频率处出现一个极大值，如图 4 所示。

#figcetz("3", [通过连接到阱的分段环电极各段的超导谐振回路探测径向离子振荡的方案。], canvas({
  import draw: *
  let wire = rgb("#1f8a9a")
  let gray = rgb("#9a9a9a")
  // 分段环电极（上下各留缝的分段）
  rect((4.3, 2.65), (4.9, 3.4), fill: gray, stroke: black)
  rect((4.3, 3.6), (4.9, 4.35), fill: gray, stroke: black)
  rect((6.6, 2.65), (7.2, 3.4), fill: gray, stroke: black)
  rect((6.6, 3.6), (7.2, 4.35), fill: gray, stroke: black)
  content((5.8, 4.9), text(size: 8pt)[分段环电极])
  // 阱内离子与径向振荡
  circle((5.75, 3.5), radius: 0.1, fill: rgb("#c0392b"))
  content((5.75, 4.25), text(size: 8pt)[单离子])
  line((5.3, 3.5), (6.2, 3.5), stroke: (paint: rgb("#c0392b"), thickness: 1pt), mark: (both: "stealth", fill: rgb("#c0392b"), scale: 0.5))
  // 左电极导线至谐振回路
  line((4.3, 3.5), (3.5, 3.5), stroke: wire)
  line((3.5, 3.5), (3.5, 5.0), stroke: wire)
  line((3.5, 5.0), (1.6, 5.0), stroke: wire)
  line((1.6, 5.0), (1.6, 4.75), stroke: wire)
  // 电感线圈
  arc((1.6, 4.75), radius: 0.22, start: 0deg, stop: 180deg, stroke: wire)
  arc((1.6, 4.55), radius: 0.22, start: 0deg, stop: 180deg, stroke: wire)
  arc((1.6, 4.35), radius: 0.22, start: 0deg, stop: 180deg, stroke: wire)
  arc((1.6, 4.15), radius: 0.22, start: 0deg, stop: 180deg, stroke: wire)
  line((1.6, 4.15), (1.6, 3.35), stroke: wire)
  // 电容
  line((1.15, 3.25), (2.05, 3.25), stroke: wire)
  line((1.15, 3.08), (2.05, 3.08), stroke: wire)
  line((1.6, 3.08), (1.6, 2.35), stroke: wire)
  // 接地
  line((1.15, 2.35), (2.05, 2.35), stroke: wire)
  line((1.3, 2.18), (1.9, 2.18), stroke: wire)
  line((1.45, 2.02), (1.75, 2.02), stroke: wire)
  content((0.35, 3.95), text(size: 8pt)[谐振回路])
  content((0.15, 1.7), text(size: 7pt)[接地])
  // 节点到放大器
  line((1.6, 3.25), (2.85, 3.25), stroke: wire)
  line((2.85, 2.75), (2.85, 3.75), stroke: black)
  line((2.85, 2.75), (3.95, 3.25), stroke: black)
  line((2.85, 3.75), (3.95, 3.25), stroke: black)
  content((3.15, 3.95), text(size: 8pt)[放大器])
  // 放大器输出到 FFT 分析框
  line((3.95, 3.25), (4.15, 3.25), stroke: wire)
  line((4.15, 3.25), (4.15, 1.95), stroke: wire)
  line((4.15, 1.95), (4.5, 1.95), stroke: wire)
  rect((4.5, 1.25), (6.6, 2.25), stroke: black, radius: 0.06)
  content((5.55, 1.75), text(size: 8pt)[FFT 分析])
  // 右电极导线至 FFT 框
  line((7.2, 3.5), (8.1, 3.5), stroke: wire)
  line((8.1, 3.5), (8.1, 1.75), stroke: wire)
  line((8.1, 1.75), (6.6, 1.75), stroke: wire)
  content((7.35, 1.25), text(size: 7.5pt)[频谱])
}), width: 76%)

#figimg("4", "ch13_f04.png", [轴向探测谐振回路的傅里叶分析：在探测回路的约翰逊噪声之上，显示出单个被囚禁离子感应的镜像电流。], width: 66%)

离子信号（如图 4 所示）表明离子的动能远高于回路的熱能。为了降低离子能量以满足高精度测量的需要，让离子与回路保持共振。此时热离子传递给回路的额外能量耗散到氦浴中（电阻冷却）[5]。结果，离子达到环境的温度。此时信号转化为噪声谱中的一个极小值，如图 5 所示。这可以这样理解：振荡离子的等效电子电路是一个串联谐振电路，它在其共振频率处将探测回路的噪声功率短路。

#figimg("5", "ch13_f05.png", [单个离子与浸没在液氦浴中的探测系统处于热平衡时，其轴向共振的信号。], width: 66%)

== 4　质子与反质子的质量

图 5 所示的离子信号可用于高精度质量测量。作为近期的例子，我们考虑质子与反质子的原子质量。它们的比较可作为对 CPT 不变性定理的检验。原子质量的一般测定需要与标准原子质量——碳原子——进行比较。这种比较通过测量所研究粒子的回旋频率 $nu_c(P) = e B \/ (2 pi M_P)$（例如质量为 $M_P$ 的质子 $P$）与电荷态为 $q$ 的碳离子的回旋频率 $nu_c(C^(q+)) = q B \/ (2 pi M_C^(q+))$ 来实现；二者处于同一超导螺线管提供的同一磁场 $B$ 中。对质子，我们使用 $C^(6+)$，并根据缺失电子的质量及其各自的结合能修正所测频率：

#eqn("2", $ M_P = frac(e, q) frac(nu_c (C), nu_c (P)) M_C $)

通过分辨如图 5 所示的离子探测信号的中央部分，我们可以以几 mHz 的不确定度确定中心频率。在我们的实验中，我们只测量轴向频率。为了按式 (1) 确定回旋频率所需的径向频率，我们通过向阱电极施加一个附加射频场，其频率为径向频率与轴向频率之差，从而把径向频率与轴向频率耦合起来。这导致轴向探测信号发生分裂，从而能够以同样的不确定度确定径向频率。

为了在同一磁场位置测量各自的回旋频率，我们用若干附加电极扩展了彭宁阱。在不同的势极小值处，我们可以同时存储单个质子和单个碳离子。通过改变电极上的电势，我们可以把其中一个离子输运到阱结构的中心部分（那里磁场均匀性最高），而另一个离子则存储在其余某个势极小值处。频繁交换质子与碳离子，在很大程度上消除了超导磁体所提供的磁场可能随时间变化的影响。图 6 给出了完整装置。

#figimg("6", "ch13_f06.png", [用于测定质子原子质量的阱构型装置。左侧部分通过电子轰击靶产生质子和碳离子。产生离子并去除不需要的种类后，单个离子被输运到某个势极小值处。测量在位于磁场最均匀部分的所谓测量阱中进行。图中显示了连接到测量阱电极、分别调谐到质子和 $C^(6+)$ 不同轴向频率的谐振回路。阱构型放置在与液氦浴热接触的密封容器中。容器壁的低温通过低温冷冻提供低于 $10^(-16) "mbar"$ 的真空。在数月期间，被存储粒子与背景分子不发生碰撞，因此可实现几乎无限长且无扰动的存储时间。], width: 96%)

包括统计和系统不确定度在内，我们得到的质子原子质量为 [6]

#eqn("3", $ M_P = 1.007 276 466 583(15)(29) "u". $)

即达到了 $3 times 10^(-11)$ 的相对质量不确定度。它把先前的结果改进了 3 倍，并确定了最新 CODATA 基本常数汇编中的质子质量值 [7]（图 7）。

#figimg("7", "ch13_f07.png", [质子质量测定结果的历史（承蒙 F. Heiße 提供）。], width: 64%)

一个使用几乎相同装置的类似实验已在 CERN/日内瓦完成，那里约束了单个反质子并测量了它们的回旋频率 [8]。主要区别在于：为了与参考质量比较，不能使用碳离子，因为粒子电荷符号不同，需要改变阱上电压的符号。这又可能引入不可控的误差。因此，CERN 实验改用负氢离子 $H^-$。考虑到 2 个额外电子的质量、它们的结合能 $E_a$ 和 $E_b$，以及 $H^-$ 的极化率 $alpha_("pol", H^-)$，反质子的质量可以通过下式与质子质量进行比较：

#eqn("4", $ m_(H^-) = m_(a p) (1 + frac(2 m_e, m_p) + frac(alpha_("pol", H^-) B_0^2, m_p) - frac(E_b, m_p) - frac(E_a, m_p)) $)

质子/反质子质量比的结果为

#eqn("5", $ frac((q \/ m)_(a p), (q \/ m)_p) = -1.000 000 000 001 (69) $)

相对不确定度为 $7 times 10^(-11)$。这一结果是重子部门中对 CPT 不变性最严格的检验。

== 5　束缚电子的 $g$ 因子

电子的 $g$ 因子是一个无量纲常数，它把电子的磁矩 $mu_s$ 与自旋 $S$ 以及玻尔磁子 $mu_B$ 联系起来：

#eqn("6", $ mu_s = g mu_B S $)

狄拉克对自由电子的相对论处理预言 $g = 2$。实验上发现了偏离 2 的偏差，这与其他因素一道促成了量子电动力学（QED）理论的诞生；QED 通过交换虚光子来描述带电粒子与电磁场的相互作用。把费曼图计算到高阶，能够以极高精度计算自由电子的 $g$ 因子 [9]：$(g - 2) \/ 2 = 0.001 159 652 181 78 (77)$。它与实验值 [10]：$(g - 2) \/ 2 = 0.001 159 652 180 73 (28)$ 符合得很好。这种一致性代表了弱外场中 QED 的最佳检验。

与自由电子不同，束缚在原子核上的电子经历极强的电场。对核电荷为 $Z$ 的类氢离子中单个束缚于 1S 态的电子，场强从氦离子（$Z = 2$）中的 $10^9 "V/cm"$ 到类氢铀（$Z = 92$）中的 $> 10^(15) "V/cm"$（图 8）。这引起多种新效应。束缚电子 $g$ 因子的最大变化由 Breit（1928）从狄拉克方程解析导出：$g_"Breit" = 2/3 (1 + 2 sqrt(1 - (Z alpha)^2)) approx 2(1 - 1/3 (Z alpha)^2)$ [11]，其中 $alpha approx 1\/137$ 为精细结构常数。原子内部极强的电场还要求采用不同的方法计算 QED 对电子磁矩的贡献。费曼图必须用狄拉克方程的解作为电子传播子来计算。已有若干作者计算了 $(Z alpha)$ 的高阶贡献 [12]。此外，还必须考虑核结构与反冲效应 [13]。图 9 总结了类氢离子基态中电子 $g$ 因子的各项贡献随核电荷 $Z$ 的变化。

#figimg("8", "ch13_f08.png", [类氢离子 1S 态和 2S 态处的电场强度随核电荷 $Z$ 的变化。], width: 52%)

#figimg("9", "ch13_f09.png", [束缚态 QED、核尺寸、核结构和反冲对束缚于类氢离子中的电子 $g$ 因子的贡献随核电荷 $Z$ 的变化（承蒙 Z. Harmann 提供）。], width: 72%)

== 6　连续斯特恩-格拉赫效应

测定电子 $g$ 因子需要测量自旋进动（拉莫尔）频率 $omega_L$：

#eqn("7", $ omega_L = frac(g, 2) frac(e, m_e) B $)

磁场强度 $B$ 可由第 4 节所述三个运动频率的测量导出。然而，自旋进动不影响离子在均匀磁场中的运动，因此在我们的实验装置中，仅通过观测轴向离子共振（见第 3 节）无法探测它。把自旋运动与离子振荡耦合起来，可以靠磁场的不均匀性来提供。磁场不均匀性 $"grad" B$ 对与自旋相关的磁矩 $mu_S$ 施加的力 $F = mu_S "grad" B$，会依自旋方向的不同而增大或减小彭宁阱的电约束力。因此，自旋方向的改变会导致离子轴向频率发生变化。这种方法最早由 Dehmelt 用于其自由电子 $g$ 因子的实验，并被称为“连续斯特恩-格拉赫效应” [14]。后来它被应用于高电荷离子的实验 [15]。

自旋方向改变时轴向频率的变化量由下式给出：

#eqn("8", $ Delta omega_z = frac(g mu_B B_2, M omega_z) $)

其中 $M$ 是离子质量，$B_2$ 是磁场级数展开 $B_Z = B_0 + B_2 z^2 + dots$ 中的二次项。在我们的实验中，磁场不均匀性由彭宁阱组件中的铁磁中心环电极（镍）产生。它产生瓶形磁场。级数展开中的奇次项消失。我们的阱中 $B_2$ 的测量值为 $10 "mT/mm"^2$。例如，对类氢 $""^28 chem("Si^13+")$，计算得到的轴向频率变化为总振荡频率 $412 "kHz"$ 中的 $240 "mHz"$。探测如此小的频率变化要求电约束场具有高稳定性。图 10 表明，由阱中微波场诱导的自旋方向变化可以接近 $100%$ 的概率被明确无误地探测到。

#figcetz("10", [单个被囚禁的 $""^28 chem("Si^13+")$ 在微波诱导自旋翻转跃迁时轴向频率的变化。详见正文。], canvas({
  import draw: *
  // 坐标轴
  line((1.3, 0.9), (1.3, 5.9), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.5))
  line((1.3, 0.9), (9.7, 0.9), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.5))
  content((0.55, 5.95), text(size: 8pt)[轴向频率])
  content((9.8, 0.55), text(size: 8pt)[时间])
  // 噪声台阶信号
  let base = 2.55
  let step = 0.42
  let n = 190
  let sig = range(0, n + 1).map(k => {
    let x = 1.55 + k * 0.041
    let y = base + (if calc.abs(k - 96) < 12 { step } else { 0 }) + 0.11 * calc.sin(k * 2.7) + 0.08 * calc.sin(k * 1.31 + 1.2) + 0.06 * calc.sin(k * 3.9)
    (x, y)
  })
  line(..sig, stroke: (paint: black, thickness: 0.75pt))
  // 水平虚线
  line((5.35, base), (6.45, base), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt, dash: "dashed"))
  line((5.35, base + step), (6.45, base + step), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt, dash: "dashed"))
  // 双向箭头标注 240 mHz
  line((6.55, base), (6.55, base + step), stroke: (paint: rgb("#c0392b"), thickness: 1.6pt), mark: (both: "stealth", fill: rgb("#c0392b"), scale: 0.7))
  content((7.6, base + step + 0.35), text(size: 8pt, fill: rgb("#c0392b"))[240 mHz])
}), width: 62%)

== 7　$g$ 因子的测量

我们对连续斯特恩-格拉赫效应的首次应用，是测定类氢离子中束缚电子的 $g$ 因子。我们观测如图 10 所示的诱导自旋翻转，同时改变微波场的频率。当微波频率 $omega$ 与拉莫尔进动频率 $omega_L$ 重合时，自旋翻转概率最大。当磁场 $B$ 已知时，$g$ 因子可由式 (9) 导出。$B$ 由第 3 节和第 4 节所述离子振荡频率处的单离子探测信号获得。于是 $g$ 因子由 $omega_L$ 和 $omega_c$ 的测量得到：

#eqn("9", $ g = 2 frac(omega_L, omega_c) frac(q_"ion", m_"ion") frac(m_e, e) = 2 Gamma frac(q_"ion", m_"ion") frac(m_e, e) $)

$Gamma$ 是所施加微波频率 $omega$ 与所测回旋频率之比。然而，为了获得 $g$ 因子测定的高精度，我们面临相互冲突的要求：连续斯特恩-格拉赫效应要求离子位置处存在强磁场不均匀性，以便以高概率探测诱导自旋翻转；另一方面，磁场测定的高精度又要求离子位置处磁场非常均匀。为解决这一矛盾，我们采用了与图 6 类似的彭宁阱构型，但作了一项修改：在其中一个存储阱中引入镍环电极，以提供所需的磁场不均匀性。测量过程的第一步，是在不均匀阱中通过诱导自旋翻转并观察轴向振荡频率的变化来确定离子的自旋方向，如图 10 所示。在自旋方向已知后，离子被输运到测量阱，在那里测定振荡频率 $omega_c$。同时用微波场照射离子，试图改变其自旋方向。随后离子被输运回不均匀阱，并像第一步那样再次确定其自旋方向。在测量阱中成功诱导的自旋翻转，通过轴向频率的相应变化在不均匀阱中被监测到。通过改变微波频率并监测不同频率下的自旋翻转概率，反复执行这一过程，就得到一条在拉莫尔进动频率 $omega_L$ 处有极大值的共振曲线。$omega_L$ 与 $omega_c$ 在同一位置、同一时间测得，这在很大程度上消除了磁场随时间涨落带来的不确定度。图 11 给出了对类氢 $""^28 chem("Si^13+")$ 测量的一个例子，其中自旋翻转概率相对于频率比 $Gamma = omega \/ omega_c$ 作图。极大值位于 $Gamma = omega_L \/ omega_c$ 处。

对 $""^28 chem("Si^13+")$ 测定单个束缚电子 $g$ 因子的实验结果为 $g_"exp" = 1.995 348 958 7(5)(3)(8)$ [16]。括号中的数字分别对应系统不确定度、统计不确定度，以及取自 CODATA 2012 基本常数表的电子质量误差 [17]。该结果与理论值 $g_"theo" = 1.995 348 958 0(17)$ [18] 符合得很好，代表了对强外场中 QED 计算最严格的检验。

#figimg("11", "ch13_f11.png", [所测 $""^28 chem("Si^13+")$ 自旋翻转概率随频率比 $Gamma = omega \/ omega_c$ 的变化。极大值出现在 $Gamma = omega_L \/ omega_c$ 处。$Gamma_"theo"$ 是理论预言的数值。系统效应造成的移动尚未修正。], width: 68%)

在类氢 $""^12 chem("C^5+")$ [19] 和 $""^16 chem("O^7+")$ [20] 上，也获得了精度相当的类似结果。此外，还进行了使用类锂离子 $""^40 chem("Ca^17+")$ 和 $""^48 chem("Ca^17+")$ [21] 以及 $""^28 chem("Si^11+")$ [22] 的实验。在这里，额外 2 个束缚电子的相互作用会稍微改变 $g$ 因子的值。理论与实验之间的比较检验了对电子间相互作用的计算。最近，类硼离子 $""^40 chem("Ar^13+")$ 的 $g$ 因子已被高精度测定 [23]。实验结果能够区分关于电子-电子相互作用贡献的相互冲突的理论预言。

与电子 $g$ 因子类似，也获得了质子与反质子的磁矩。这些实验的特殊挑战在于，这些粒子的磁矩比电子小约 500 倍。根据式 (8)，相应的轴向频率变化显著小于类氢离子的情况。要观测它，要求阱参数具有极高的稳定性。为了在自旋翻转时获得可测量的频率变化，我们把阱直径做得比先前实验小约 3 倍，并用 CoFe 环替换了 Ni 环，从而获得更大的磁场不均匀性。质子与反质子磁矩的结果为 $mu_p = 2.792 847 344 62(82) mu_N$ [24] 和 $mu_"antip" = -2.792 847 344 1(42) mu_N$ [25]，其中 $mu_N$ 为核磁子。两个值在误差范围内一致，这检验了 CPT 不变性定理。

== 8　电子质量

从 $""^28 chem("Si^13+")$ 的 $g$ 因子测定结果可以明显看出，误差预算中最大的贡献来自取自 CODATA 2012 基本常数汇编的电子质量不确定度。类氢离子电子 $g$ 因子的 QED 贡献大约随核电荷 $Z$ 的平方标度。既然对 $Z = 14$ 的 $""^28 chem("Si^13+")$，我们发现理论与实验在 $10^(-10)$ 水平上一致，就可以合理假定：对 $Z = 6$ 的类氢 $""^12 chem("C^5+")$，$g$ 因子的 QED 贡献已被正确计算。因此，我们可以把式 (9) 中 $g$ 因子与电子质量之间的关系改写为

#eqn("10", $ m_e = frac(g, 2) frac(e, q) frac(nu_"cyc", nu_L) m_"ion" equiv frac(g, 2) frac(e, q) frac(1, Gamma) m_"ion" $)

现在我们取理论给出的 $g$ 因子，并确定电子质量。$""^12 chem("C^5+")$ 是当然的选择，因为它的质量实际上没有不确定度。在我们的实验中 [26]，我们得到电子质量的新值 $m_e = 0.000 548 579 909 067(14)(9)(2) "a.u."$。前两个误差分别是测量的统计和系统不确定度，第三个代表理论预言的 $g$ 因子以及碳离子中电子结合能的不确定度。新值比 CODATA 2012 文献值提高了 13 倍，并成为最新一次基本常数调整的基础 [7]。

== 9　下一步是什么？

在海德堡马克斯·普朗克核物理研究所，电子束离子阱（EBIT）[27] 将能够产生核电荷 $Z$ 高达 $""^208 chem("Pb^81+")$ 的类氢离子。它们可以从 EBIT 中引出，并注入位于超导磁体中心的改进型彭宁阱装置（ALPHATRAP）[28]。在那里，拉莫尔频率与回旋频率之比的测量可以达到 $d g \/ g approx 10^(-12)$ 的精度水平。从图 8 和图 9 可以明显看出，这将为检验极强电场中束缚态 QED 对电子 $g$ 因子的贡献提供更严格的检验。此外，通过比较理论与实验结果，似乎还可能获得精细结构常数 $alpha$ 的新测定。图 12 给出了该装置的示意图。

#figimg("12", "ch13_f12.png", [海德堡 MPIK 的 ALPHATRAP 装置示意图：由 EBIT 产生高核电荷类氢离子，注入彭宁阱装置以测定 $g$ 因子 [28]。对离子 $""^40 chem("Ar^13+")$ 的首次实验已成功完成 [23]。], width: 50%)

== 10　总结

彭宁阱中的谱学即使在奇异体系上也已达到惊人的精度水平，并开辟了许多新的研究领域。本章总结了近期实验的结果。迄今为止，它们提供了电子、质子和反质子原子质量最精确的值，质子和反质子最精确的磁矩，并且通过对各种类氢和类锂高电荷离子的 $g$ 因子测量，对强电场中束缚态量子电动力学关于电子磁矩贡献的计算作出了最严格的检验。

#subhead[致谢] 我们衷心感谢与 Z. Harman、Ch. Keitel、F. Köhler、W. Quint、V. Shabaev、D. Glazov 和 S. Sturm 的出色合作。感谢马克斯·普朗克学会、IMPRS-PTFS 和 IMPRS-QD、欧盟（ERC 资助 AdG 832848—FunI）以及德国科学基金会（DFG）合作研究中心“SFB 1225 (ISOQUANT)”提供的经费支持。

== 参考文献

#refs[
  #ref(1, [L.S. Brown, G. Gabrielse, Rev. Mod. Phys. 58, 233–311 (1986)])
  #ref(2, [F.G. Major, V. Gheorghe, G. Werth, Charged Particle Traps (Springer, Heidelberg, 2002)])
  #ref(3, [K. Blaum, Y.N. Novikov, G. Werth, Contemp. Phys. 51, 149 (2010)])
  #ref(4, [M. Diederich et al., Hyperfine Interact. 115, 185 (1998)])
  #ref(5, [D. Wineland, H. Dehmelt, J. Appl. Phys. 46, 919 (1975)])
  #ref(6, [F. Heiße et al., Phys. Rev. Lett. 119, 033001 (2017)])
  #ref(7, [CODATA Recommended Values of the Fundam. Phys. Const.: 2018 NIST SP 961 (2019)])
  #ref(8, [S. Ulm et al., Nature 524, 196 (2015)])
  #ref(9, [T. Aoyama et al., Phys. Rev. Lett. 109, 111807 (2012)])
  #ref(10, [D. Hanneke et al., Phys. Rev. A 83, 052122 (2011)])
  #ref(11, [G. Breit, Nature 122, 649 (1928)])
  #ref(12, [V.A. Yerokhin, Z. Harman, Phys. Rev. A 88, 042502 (2013), and references therein])
  #ref(13, [V.A. Yerokhin, C.H. Keitel, Z. Harman, J. Phys. B 46, 245002 (2013)])
  #ref(14, [H. Dehmelt, Proc. Natl. Acad. Sci. U.S.A. 83, 2291 (1986)])
  #ref(15, [N. Hermanspahn et al., Phys. Rev. Lett. 84, 427 (2000)])
  #ref(16, [S. Sturm et al., Phys. Rev. A 87, 030501(R) (2013)])
  #ref(17, [P.J. Mohr, B.N. Taylor, D.B. Newell, CODATA recommended values of the fundamental physical constants. Rev. Mod. Phys. 84, 1527 (2012)])
  #ref(18, [D.A. Glazov et al., Phys. Rev. Lett. 123, 173001 (2019)])
  #ref(19, [H. Häffner et al., Phys. Rev. Lett. 85, 5308 (2000)])
  #ref(20, [J. Verdu et al., Phys. Rev. Lett. 92, 093002 (2004)])
  #ref(21, [F. Köhler et al., Nature Comm. 7, 10264 (2016)])
  #ref(22, [A. Wagner et al., Phys. Rev. Lett. 110, 033003 (2013)])
  #ref(23, [I. Arapoglou et al., Phys. Rev. Lett. 122, 253001 (2019)])
  #ref(24, [G. Schneider et al., Science 358, 1081 (2017)])
  #ref(25, [Ch. Smorra et al., Nature 550, 371 (2017)])
  #ref(26, [S. Sturm et al., Nature 506, 467 (2014)])
  #ref(27, [J.C. López-Urrutia et al., J. Phys. Conf. Ser. 2, 42 (2004)])
  #ref(28, [S. Sturm et al., Eur. Phys. J. 227, 1425 (2019)])
]
