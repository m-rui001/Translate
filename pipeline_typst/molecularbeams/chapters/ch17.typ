#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 17 章　以粒子运动为时钟揭示量子系统中的超快动力学

#byline([M. S. Schöfﬂer　L. Ph. H. Schmidt　S. Eckart　R. Dörner　A. Czasch　O. Jagutzki　T. Jahnke　J. Ullrich　R. Moshammer　R. Schuch　H. Schmidt-Böcking#footnote[德国法兰克福大学核物理研究所，60348 法兰克福，德国；电子邮箱：hsb\@atom.uni-frankfurt.de、schmidtb\@atom.uni-frankfurt.de。A. Czasch、O. Jagutzki、H. Schmidt-Böcking 另属德国凯尔克海姆 Roentdek 公司（65779）；J. Ullrich 属德国不伦瑞克联邦物理技术研究院（PTB）；R. Moshammer 属德国海德堡马克斯·普朗克核物理研究所；R. Schuch 属瑞典斯德哥尔摩大学物理系（Alba Nova，107 67 斯德哥尔摩）。© 作者 2021。B. Friedrich 与 H. Schmidt-Böcking 编，《物理与化学中的分子束》，https://doi.org/10.1007/978-3-030-63963-1\_17。]])

#abstract[要探索量子系统中的超快动力学，需要能够在阿秒量级进行时间测量的探测方案。近几十年来，泵浦-探测双脉冲激光技术已在飞秒和阿秒时间分辨的超快动力学研究中提供了里程碑式的结果。如今，由于完整的泵浦-探测系统已可商业购得，该技术被应用于全球许多实验室。然而，较少为人所知、甚至已被遗忘的是，早在此前数十年，人们就已经在离子-原子碰撞过程中以仄秒分辨研究了超快动力学。本文介绍若干此类历史性实验，其中把粒子运动（由于其速度极快）用作计时器，以确定量子反应过程中的超短时间延迟。最后，本文展望了在不远将来相对论重离子束可用时，能够对分子系统开展一种新型“泵浦-探测”实验，其分辨可达数仄秒。然而，这类实验只有在能够通过最先进的多粒子符合技术、以高动量分辨成像整个多粒子碎裂过程的前提下才可行。]

== 1　引言

为了探索原子物质的本质，科学家们在过去一个世纪里发展出精巧的方法，以揭示物质的微观结构以及原子之间、乃至原子与分子内部的动力学。分子系统静态结构特征的解析能力——例如通过冷冻电子显微术 [1] 或 X 射线光谱学 [2] 测得——目前处于几个 $10^(-10) "m"$ 的范围，约为单个原子直径的数倍。在这些测量方法中，探测的是电子或光子在分子对象上散射后的动量。所测得的动量分布通过傅里叶变换转换到坐标空间，从而给出分子结构的空间图像。

要探索量子对象之间反应的动力学，或揭示量子对象内部的电子动力学，实验者通常先在第一步（激发或电离步骤）让一个快速射弹（光子、电子、离子等）与量子对象相互作用，然后在非常短的时间延迟（通常为阿秒量级）之后观测电子和离子碎片的发射。这样，实验者便获得了关于对象动态变化的终态、甚至中间态的信息。

为了揭示同一分子内部“纠缠”的电子动力学，仅对同一分子对象在两个紧邻时刻进行单参数测量通常是不够的。要揭示纠缠动力学，必须同时探测从同一个单分子发射出的所有碎片的动量。因此，需要一种能够以高分辨成像完整动量空间的多碎片符合测量。此类高分辨多符合探测系统大约在二十年前就已出现：COLTRIMS 反应显微镜 C-REMI 具备开展此类高分辨多符合研究所需的全部性能 [3]。

人们关心的时间延迟 $t$ 有多大？化学反应持续时间通常为皮秒量级，因此原子核在飞秒的时间间隔内可视为局部冻结的 [4]。所以，要探索这类核过程，需要约 1 飞秒（$10^(-15) "s"$）的时间分辨。这正是现代飞秒激光泵浦-探测方案能够可视化化学反应、几何变化及其动力学的标准时间范围 [5]。原子内部或分子内部的过程进行得更快。离子-原子或离子-分子碰撞中的电荷转移过程持续时间取决于射弹速度以及准分子推广路径 [6]，它可短至 1 阿秒（$10^(-18) "s"$）。光子激发分子中的空穴迁移也可在阿秒范围进行，原子内或分子内的库仑空位或能量转移同样如此。原子间（或分子间）电子衰变过程发生在从数飞秒到数皮秒的宽广时间范围内 [7]。例如叶绿素光合作用中的能量转移过程就在飞秒的上限水平进行。

在快速离子-原子碰撞中，原子内和分子内动力学甚至可以发生在更低的仄秒量级（$10^(-19) "s"$），比典型飞秒激光脉冲所能分辨的时间短约 4 个数量级 [8–12]。在如此短的时间间隔里，光仅传播 $0.3 "Å"$ 的距离。要可视化这些超快动力学，需要能够显现其时间依赖性的探测方法，例如在量子拍这样的干涉结构中显现。如下文将表明的那样，当动力学过程经由两条不同路径进行时，它们会积累不同的相位，从而产生特征性的干涉结构。由这些结构可以确定相位差；而如前所述，若已知快速离子的速度，甚至可以推算出仄秒量级的时间延迟 [9]。

低于 1 阿秒的超短时间尺度在原子物理中是否有任何意义，也许更多是一个理论与哲学问题。但毫无疑问，这些时间尺度在一般量子物理中具有高度意义。例如，会出现一些基本问题：波函数的所谓“坍缩”是否是一个局域过程，它始于分子内部的某一处，然后以光速穿过整个分子系统？若是如此，“坍缩”要横跨一个简单分子将历时约 300 仄秒。抑或坍缩是一个非局域过程，瞬间便存在于分子的每一处？具有 10 仄秒时间分辨的测量将使我们能够探索这样一个基本问题，例如在具有非线性几何构型的三原子分子中（见第 3.3 节）。

== 2　利用快速运动粒子作为时钟的超快计时机制

Burgdörfer 等人 [8] 最近发表了一篇综述，回顾了在离子-原子碰撞和短脉冲激光物理领域所开展的阿秒物理的历史发展与现状。通过讨论理论方面，他们揭示了离子诱导过程与激光诱导过程的相似性。由于多光子泵浦-探测技术的计时方案已在 [5, 8, 12] 中广泛讨论，本文重点放在离子碰撞诱导的电离过程上，其中粒子的运动提供了超快计时器。

将量子对象“泵浦”到激发态或电离态、并对该激发态进行“探测”（即观测延迟后的碎片或光子发射）的方法，一般而言是量子粒子之间一切反应测量的原理。所谓“泵浦-探测”测量如今通常指双脉冲激光泵浦-探测方法，其中两个激光脉冲之间极短的时间延迟 $Delta t$ 可以通过两条不同的几何路径加以良好调节，从而获得飞秒乃至阿秒范围的时间分辨。在这种激光泵浦-探测方案中，探测由一束延迟的第二光子脉冲完成，延迟时间可由实验者选择。

在离子-原子碰撞中，实验者永远无法制备出两个射弹离子，使它们以相同的碰撞参数、以精确受控到阿秒精度的时间延迟与同一个原子或分子相互作用，从而像激光物理中那样实现泵浦-探测过程。离子-原子碰撞中的“泵浦-探测”过程必须由同一个离子在分子中的两个不同位置诱导。由于分子中原子间的相对位置可精确到约 0.1 a.u.，因此两个不同位置处离子反应之间的延迟时间可以通过改变离子速度来调节——而通常可达到的离子速度对应于 10 仄秒的泵浦-探测分辨。

=== 2.1　纳秒与皮秒精度的历史性寿命测量

早在 100 年前就已进行过时间延迟测定的测量，例如 Stern 与 Volmer [13] 测量了光子激发的 $op("I")_2$ 分子的平均衰变时间（图 1）。由于本书（奥托·斯特恩会议论文集）中的许多文章都与奥托·斯特恩的科学工作有关，这里我们也简要讨论一下 Stern 与 Volmer 测量激发分子寿命的开创性工作。Stern 与 Volmer 把蒸气分子的热运动用作计时器。被激发的分子从直径仅数微米的微小相互作用光斑处逸出，并按其热运动扩散（即分子的运动造成了条纹拖尾）。Stern 与 Volmer 用光学显微镜观测分子的激发位置与衰变位置。从激发光斑向外延伸的翼部，Stern 与 Volmer 推得了激发态衰变过程的平均寿命，时间分辨约 2 ns。

#figcetz("1", [玻璃管内，$op("I")_2$ 分子由固态碘蒸发而来。一束很窄的准直光子束（直径 1 $mu "m"$）激发这些分子（小方框）。由于被激发分子的热运动，荧光在更大的晕区被观测到。该晕分布用透镜系统测量。根据晕分布与热学性质，确定了平均衰变寿命 [13]。], canvas({
  import draw: *
  let glass = rgb("#7a8a99")
  // 玻璃管：水平主管
  rect((-4.3, 0), (2.2, 1.4), stroke: 0.9pt + glass, radius: 0.15)
  // 右侧向下的支管（白底覆盖主管下边框）
  rect((1.35, -2.6), (2.2, 0.08), stroke: none, fill: white)
  line((1.35, 0), (1.35, -2.6), stroke: 0.9pt + glass)
  line((2.2, 0), (2.2, -2.6), stroke: 0.9pt + glass)
  line((1.35, -2.6), (2.2, -2.6), stroke: 0.9pt + glass)
  // 固态碘
  rect((1.44, -2.52), (2.11, -1.85), fill: rgb("#4a3b2f"), stroke: none)
  // 左端透镜
  circle((-4.3, 0.7), radius: (0.13, 0.52), fill: rgb("#dceafa"), stroke: 0.7pt + luma(75))
  // 激发小方框
  rect((-1.85, 0.42), (-1.38, 0.9), stroke: 0.7pt + luma(35), fill: rgb("#f2e6a0"))
  // 光子束（自上而下穿过小方框）
  line((-1.61, 2.55), (-1.61, -0.65), stroke: (paint: rgb("#b03030"), thickness: 0.8pt, dash: (3pt, 2pt)), mark: (end: "stealth", fill: rgb("#b03030")))
  // 荧光（从激发区射向透镜）
  line((-1.85, 0.66), (-4.2, 1.12), stroke: 0.55pt + rgb("#d0a030"))
  line((-1.85, 0.66), (-4.2, 0.28), stroke: 0.55pt + rgb("#d0a030"))
  line((-1.85, 0.66), (-3.9, 0.72), stroke: 0.4pt + rgb("#e2c26a"))
  // 中文标注
  content((-1.61, 2.88), text(size: 8pt, fill: rgb("#b03030"))[光子束])
  content((-3.45, 1.72), text(size: 8pt, fill: luma(55))[透镜])
  line((-3.35, 1.55), (-4.12, 1.0), stroke: 0.45pt + luma(90))
  content((-2.55, 0.28), text(size: 8pt, fill: luma(45))[荧光])
  content((0.45, 0.72), text(size: 8pt, fill: luma(45))[碘蒸气])
  content((1.78, -3.05), text(size: 8pt, fill: luma(45))[固态碘])
}))

过去已发展并应用了许多方法来测量衰变时间并探索原子与分子系统中的动力学。出于历史原因，这里还介绍所谓的“束箔”技术 [14]。一束快速离子束（动能通常为 0.1 至 10 MeV/u）穿过一层极薄的箔。离子在箔内被激发，并在下游随运动束流衰变。发射出的荧光光子由位置灵敏光子探测器探测。索勒缝系统只允许横向发射的光子到达探测器。

这样，便测得了指数衰变分布随距箔距离（即衰变时间）的变化。由指数斜率可以计算出具有皮秒精度的时间延迟（“束箔”技术见图 2）[14]。这是一种条纹技术：根据可观测的位置（箔与衰变位置）以及离子速度，用宏观方法推算出衰变时间。

#figcetz("2", [使用快速离子的束箔光谱学 [14]。], canvas({
  import draw: *
  // 快速束流：箔前为蓝色，箔后被激发的束流为黄色
  line((-4.7, 0.7), (-0.55, 0.7), stroke: 5.5pt + rgb("#4f81bd"))
  line((-0.4, 0.7), (3.7, 0.7), stroke: 5.5pt + rgb("#f2dd45"))
  line((3.55, 0.7), (4.55, 0.7), stroke: 1.8pt + rgb("#4f81bd"), mark: (end: "stealth", fill: rgb("#4f81bd"), scale: 1.8))
  // 薄箔
  line((-0.5, -0.35), (-0.5, 2.05), stroke: 1.6pt + rgb("#d03030"))
  content((-0.5, 2.32), text(size: 8pt, fill: luma(30))[薄箔])
  // 光子发射点
  circle((1.15, 0.7), radius: 0.09, fill: rgb("#d03030"), stroke: none)
  line((1.15, 0.58), (1.15, -1.55), stroke: 0.9pt + rgb("#d03030"), mark: (end: "stealth", fill: rgb("#d03030")))
  content((1.35, 1.35), text(size: 8pt, fill: luma(30))[光子发射])
  // 索勒缝
  for i in range(0, 58) {
    let x = -1.7 + i * 0.092
    line((x, -0.12), (x, -1.02), stroke: 1.05pt + luma(20))
  }
  content((4.15, -0.55), text(size: 8pt, fill: luma(30))[索勒缝])
  // 位置灵敏光子探测器
  rect((-1.85, -1.72), (3.55, -1.28), fill: rgb("#f5b942"), stroke: 0.5pt + rgb("#c89020"))
  content((0.85, -2.08), text(size: 8pt, fill: luma(30))[位置灵敏光子探测器])
  // 束流标注
  content((-3.9, 1.3), text(size: 8pt, fill: rgb("#2f5597"))[快速束流])
}))

如果箔内两个相邻的离子能级能够被同时激发，那么从这些相干激发能级发射出的时间分辨荧光会显示出特征性的量子拍结构。

=== 2.2　作为超快计时器的量子拍结构

超短时间间隔的测量也可以用快速运动的粒子来进行。这里把离子的快速运动用作“时钟”，其轨迹可以被视为经典的。测量由两个空间局域相互作用区产生的跃迁概率时，两个跃迁振幅会发生干涉，形成特征性的干涉图样。由于时间延迟可由离子的经典运动以及发生跃迁的位置计算出来，因此可由测得的干涉图样确定相位，进而得到有关反应过程动力学的信息。

#figcetz("3", [Ramsey“分离振荡场”装置的原理示意图。一个快速运动对象（此处标作分子束）分别在 $t_0$ 和 $t_1$ 时刻穿过两个相干谐振腔，并可在 $t_0$ 和 $t_1$ 时刻被激发。由激发概率中测得的干涉结构（见右侧），可以确定两个振幅的相位差 $Delta phi$ [15]。], canvas({
  import draw: *
  let red = rgb("#d02020")
  let lw = luma(55)
  // 左侧：分子束穿过两个分离的振荡场区
  circle((-5.35, 1.05), radius: 0.13, fill: red, stroke: none)
  line((-5.2, 1.05), (-4.65, 1.05), stroke: 1.5pt + red, mark: (end: "stealth", fill: red))
  content((-4.95, 1.55), text(size: 7.6pt, fill: red)[分子束])
  // 第一个振荡场区（竖直波纹线）
  line((-4.55, 1.05), (-4.25, 1.05), stroke: 0.8pt + lw)
  for k in range(0, 4) {
    let xc = -4.35 + k * 0.16
    let pts = range(0, 21).map(i => {
      let y = 0.05 + i * 0.1
      (xc + 0.075 * calc.sin(calc.pi * (y - 0.05) / 0.25), y)
    })
    line(..pts, stroke: 0.8pt + lw)
  }
  line((-3.83, 1.05), (-1.18, 1.05), stroke: 0.8pt + lw)
  // 第二个振荡场区
  for k in range(0, 4) {
    let xc = -1.08 + k * 0.16
    let pts = range(0, 21).map(i => {
      let y = 0.05 + i * 0.1
      (xc + 0.075 * calc.sin(calc.pi * (y - 0.05) / 0.25), y)
    })
    line(..pts, stroke: 0.8pt + lw)
  }
  line((-0.58, 1.05), (-0.32, 1.05), stroke: 0.8pt + lw)
  // 探测器
  rect((-0.32, 0.86), (-0.12, 1.24), fill: rgb("#3a6ea8"), stroke: none, radius: 0.03)
  content((-0.22, 0.5), text(size: 7pt, fill: rgb("#2f5597"))[探测器])
  // Δx 与 x0、x1
  line((-4.35, 2.15), (-0.38, 2.15), stroke: 0.9pt + red, mark: (both: "stealth", fill: red))
  content((-4.35, 2.48), text(size: 8pt, weight: "bold")[$x_0$])
  content((-0.38, 2.48), text(size: 8pt, weight: "bold")[$x_1$])
  content((-2.35, 1.8), text(size: 8pt, fill: red)[$Delta x$])
  // 下方时间标尺 t0、T、t1
  let yb = -0.55
  line((-4.55, yb), (-3.83, yb), stroke: 0.65pt + lw, mark: (both: "stealth", fill: lw, scale: 0.6))
  line((-3.83, yb), (-1.18, yb), stroke: 0.65pt + lw, mark: (both: "stealth", fill: lw, scale: 0.6))
  line((-1.18, yb), (-0.58, yb), stroke: 0.65pt + lw, mark: (both: "stealth", fill: lw, scale: 0.6))
  line((-4.55, yb - 0.12), (-4.55, yb + 0.12), stroke: 0.65pt + lw)
  line((-3.83, yb - 0.12), (-3.83, yb + 0.12), stroke: 0.65pt + lw)
  line((-1.18, yb - 0.12), (-1.18, yb + 0.12), stroke: 0.65pt + lw)
  line((-0.58, yb - 0.12), (-0.58, yb + 0.12), stroke: 0.65pt + lw)
  content((-4.2, -0.95), text(size: 8pt)[$t_0$])
  content((-2.5, -0.95), text(size: 8pt)[$T$])
  content((-0.88, -0.95), text(size: 8pt)[$t_1$])
  // 右侧：跃迁概率干涉结构
  let px0 = 0.48
  let pw = 4.3
  let py0 = 0.25
  let ph = 1.55
  let mapx(x) = px0 + (x + 4) / 8 * pw
  let mapy(y) = py0 + y / 0.8 * ph
  // 坐标框与刻度
  rect((px0, py0), (px0 + pw, py0 + ph), stroke: 0.7pt + lw)
  for i in range(-4, 5) {
    let xp = mapx(i)
    line((xp, py0), (xp, py0 - 0.06), stroke: 0.55pt + lw)
    if calc.rem(i, 2) == 0 {
      content((xp, py0 - 0.22), text(size: 6.6pt)[#i])
    }
  }
  for i in range(0, 9) {
    let yv = i / 10
    let yp = mapy(yv)
    line((px0, yp), (px0 + 0.08, yp), stroke: 0.55pt + lw)
    if i in (0, 2, 4, 6, 8) {
      content((px0 - 0.2, yp), text(size: 6.4pt)[#(i / 10)])
    }
  }
  content((px0 + pw / 2, py0 - 0.47), text(size: 7pt)[$[(omega - omega_0) t_0 slash pi]$])
  content((px0, py0 + ph + 0.24), text(size: 7pt)[跃迁概率], anchor: "south-west")
  // 曲线：不同振荡场数目的 Ramsey 干涉图样
  let bump(x, c, w) = {
    let d = calc.abs(x - c)
    if d >= w { 0 } else { calc.pow(calc.cos(calc.pi * d / (2 * w)), 2) }
  }
  let xs = range(0, 241).map(i => -4 + 8 * i / 240)
  let curve2(x) = 0.43 * bump(x, 0, 0.85) + 0.40 * bump(x, 1.75, 0.75) + 0.40 * bump(x, -1.75, 0.75) + 0.015
  let curve3(x) = 0.65 * bump(x, 0, 0.72) + 0.30 * bump(x, 4.05, 2.55) + 0.30 * bump(x, -4.05, 2.55)
  let curve4(x) = 0.69 * bump(x, 0, 0.62) + 0.27 * bump(x, 1.02, 0.55) + 0.27 * bump(x, -1.02, 0.55) + 0.10 * bump(x, 1.95, 0.7) + 0.10 * bump(x, -1.95, 0.7) + 0.32 * bump(x, 4.05, 2.35) + 0.32 * bump(x, -4.05, 2.35)
  let curveinf(x) = 0.75 * bump(x, 0, 0.52) + 0.12 * bump(x, 0.88, 0.5) + 0.12 * bump(x, -0.88, 0.5) + 0.32 * bump(x, 4.05, 2.55) + 0.32 * bump(x, -4.05, 2.55) + 0.02
  let plot(xs, f, stroke) = line(..xs.map(x => (mapx(x), mapy(f(x)))), stroke: stroke)
  plot(xs, curve3, (paint: luma(110), thickness: 0.55pt))
  plot(xs, curve4, (paint: luma(50), thickness: 0.6pt, dash: (2.2pt, 1.6pt)))
  plot(xs, curveinf, (paint: luma(20), thickness: 0.6pt, dash: (4pt, 1.4pt, 1pt, 1.4pt)))
  plot(xs, curve2, (paint: luma(10), thickness: 0.8pt))
  // 图例（绘图区右侧，避免压线）
  let lx = px0 + pw + 0.18
  let ly = py0 + ph - 0.1
  line((lx, ly), (lx + 0.42, ly), stroke: 0.8pt + luma(10))
  content((lx + 0.5, ly), text(size: 6.4pt)[2 个振荡场])
  line((lx, ly - 0.22), (lx + 0.42, ly - 0.22), stroke: 0.55pt + luma(110))
  content((lx + 0.5, ly - 0.22), text(size: 6.4pt)[3 个振荡场])
  line((lx, ly - 0.44), (lx + 0.42, ly - 0.44), stroke: (paint: luma(50), thickness: 0.6pt, dash: (2.2pt, 1.6pt)))
  content((lx + 0.5, ly - 0.44), text(size: 6.4pt)[4 个振荡场])
  line((lx, ly - 0.66), (lx + 0.42, ly - 0.66), stroke: (paint: luma(20), thickness: 0.6pt, dash: (4pt, 1.4pt, 1pt, 1.4pt)))
  content((lx + 0.5, ly - 0.66), text(size: 6.4pt)[$infinity$ 个振荡场])
}))

这种针对在 $t_0$ 和 $t_1$ 时刻发射的运动原子的两个波振幅的叠加方案（见图 3）早已应用于 Ramsey 的“分离振荡场方法”，而该方法正是原子钟的基础 [15]。在 Ramsey 的开创性实验中，一个运动对象（图 3 中标作分子束）穿过两个谐振腔，它可以在 $t_0$ 或 $t_1$ 时刻被激发。由于实验者不知道激发发生在哪个腔中，$t_0$ 与 $t_1$ 处的两个激发振幅会相干叠加。由激发概率中测得的干涉结构（见图 3 右侧），可以确定两个振幅的相位差 $Delta phi$。由 $Delta phi$ 和已知的时间延迟 $T$，就能高精度地推得跃迁能量。

== 3　离子-原子/分子碰撞中量子拍测量的实验实例

=== 3.1　准分子 X 射线发射中的量子拍

在特别制备的离子-原子碰撞过程中，可以把离子的快速经典运动用作极快的时钟，乃至以更低的仄秒量级的时间分辨来显现电子动力学。通过测量准分子 X 射线发射谱中的量子拍结构，Schuch 等人 [9] 在快速离子-原子碰撞中甚至获得了接近 10 仄秒的时间分辨。反应中发射的 X 射线显现了双中心离子-原子核势对准分子轨道的条纹作用，该势提供了非常快且随时间变化的条纹力。因此，X 射线光子能量编码了发射瞬间条纹力强度的指纹，并给出关于 $t$ 的信息。

#figcetz("4", [离子-原子散射过程示意图。], canvas({
  import draw: *
  let red = rgb("#d03030")
  // 入射离子轨迹（近乎直线）
  line((-4.6, 1.35), (4.6, 1.5), stroke: 0.9pt + red, mark: (end: "stealth", fill: red))
  // 离子
  circle((-1.5, 1.42), radius: 0.12, fill: red, stroke: none)
  content((-1.5, 1.95), text(size: 8pt, fill: red)[速度为 $v$ 的离子])
  // 靶原子或分子
  circle((0.75, -0.35), radius: 0.15, fill: rgb("#3a6ea8"), stroke: none)
  content((0.85, -0.85), text(size: 8pt, fill: rgb("#2f5597"))[实验室系中静止的原子或分子])
  // 靶的参考线
  line((-4.6, -0.2), (4.4, -0.2), stroke: (paint: luma(120), thickness: 0.5pt, dash: (2pt, 2pt)))
  // 碰撞参数 b
  line((-3.0, -0.2), (-3.0, 1.39), stroke: 0.8pt + luma(20), mark: (both: "stealth", fill: luma(20)))
  content((-3.0, 0.6), text(size: 8pt)[碰撞参数 $b$], anchor: "east")
  // 核间距 R 标注框
  line((-1.38, 1.38), (0.62, -0.28), stroke: 0.6pt + red, mark: (both: "stealth", fill: red, scale: 0.7))
  rect((-2.75, 0.08), (-1.0, 0.95), fill: white, stroke: 0.8pt + red, radius: 0.12)
  content((-1.875, 0.52), text(size: 7.8pt, fill: red)[核间距 $R$])
  line((-1.0, 0.52), (-0.3, 0.52), stroke: 0.6pt + red)
  // 散射角 δ
  line((3.6, 1.47), (4.6, 1.5), stroke: 0.7pt + red)
  line((4.25, 1.49), (4.25, 1.49), stroke: 0.5pt + red)
  line((4.25, 1.22), (4.25, 1.72), stroke: 0.6pt + red, mark: (both: "stealth", fill: red, scale: 0.6))
  content((4.3, 2.05), text(size: 8pt, fill: red)[散射角])
  content((4.3, 1.78), text(size: 8pt, fill: red)[$delta$])
}))

Schuch 等人 [9] 实验的目的是测量寿命极短的准分子 $1s sigma$ 态的束缚能，该态在快速离子-原子碰撞中仅存在约 1 阿秒。三十多年前，若干研究组——准分子辐射 [10] 与 K-K 空位共享 [11]——就已测量到离子-原子碰撞中在阿秒和仄秒范围的振荡量子拍结构。由这些量子拍的干涉结构确定了相位差，从而获得能量域或时间域的信息。图 4 给出了这种离子-原子散射过程的示意图。要揭示给定碰撞参数下的量子拍结构，需要做 X 射线与散射射弹的符合测量。用 20 世纪 80 年代的探测技术探测如此短寿命的准分子态极其困难，因为当时达到的准分子 X 射线/散射射弹符合率每小时只有几个真计数。在实验室系中，射弹离子沿准直线绕过原子（偏转角很小，约 1°，通过探测散射射弹的偏转角来确定）。由偏转角可以推得碰撞参数 $b$。由于离子速度已知，因此可以计算核间距 $R$（矢量）作为相对碰撞时间 $t$ 的函数（$t_0 = 0$ 为最近接近时刻）。

如果 $R$ 远小于射弹离子或靶原子的 K 壳层半径，那么由于射弹核与靶核的库仑势叠加，即使是内层电子轨道，也会在这段极短（亚阿秒）的碰撞时间里不断趋近联合原子的电子态。于是，叠加的核势随 $R = R(t)$ 对束缚准分子态的能量值产生“条纹”调制（见图 5）。

#figimg("5", "ch17_f05.svg", [#chem("Cl^16+") 轰击 Ar 的准分子相关图，作为核间距 $R$ 的函数。碰撞期间，一个来自 $2p pi$ 轨道的电子可以跃迁进入 $1s sigma$ 轨道并发射 X 射线。X 射线跃迁能即为该特定 $R$ 值处 $2p pi$ 与 $1s sigma$ 轨道的能量差 [9]。], width: 96%)

要显现被条纹化的准分子能量值，必须把射弹制备成一种非常特殊的离子组态，以产生可观测的量子拍结构。如果用类氢的 #chem("Cl^16+") 射弹离子轰击 Ar 原子，那么在碰撞的入射段已经存在一个 $1s sigma$ 空位，相同的 X 射线可以在进入碰撞途中（$-t$ 值）和离开碰撞途中（$+t$ 值）发射。这样，碰撞前半段（进入碰撞）的跃迁振幅就与后半段的跃迁振幅发生干涉。如同双缝实验（见 Ramsey 原子钟 [15] 的“分离振荡场方法”）一样，确实会在碰撞期间发射的准分子 X 射线谱中观测到特征性的量子拍结构（见图 6）。由于量子拍结构随碰撞参数变化，X 射线必须与散射射弹作符合探测，以选取某一给定散射角（即固定的碰撞参数范围）。此处观测到的 X 射线跃迁过程是准分子 $K alpha$ 跃迁（电子从 $2p pi$ 跃迁到 $1s sigma$ 准分子态）。在极小核间距下的联合原子极限（$Z_"UA" = Z_"溴" = Z_chem("Cl") + Z_chem("Ar") = 35$），$K alpha$ 跃迁能约为 12 keV（见图 7）。按定义，这些 X 射线在 $t_0$ 时刻发射。能量较低的 X 射线则在较大的核间距 $R$ 发射，即对应较大的 $-t$ 或 $+t$ 值（见图 5）。因此，碰撞时间参数在联合原子的 $E_x$ 处（$E_x = 12$ keV）$t = R(t)$ 为零，并随 $R$ 增大（即 X 射线能量降低）而增大。

#figimg("6", "ch17_f06.svg", [在固定碰撞参数下测得的 #chem("Cl^16+")-Ar 碰撞中 $2p pi$–$1s sigma$ 准分子跃迁的 X 射线谱 [9]。X 射线能量由 Si(Li) 探测器直接测量，并可通过相关图（图 5）转换为核间距 $R$。由核间距 $R$ 与离子速度即可标定时间标度。], width: 96%)

由图 7 可推知，每个 X 射线跃迁能量对应一个确定的核间距，因而对应一个确定的碰撞时刻。这样，我们就能以接近 10 仄秒的分辨显现准分子库仑势的变化。此外，观测到的量子拍结构还给出相位信息 $phi(t) = integral_0^t E_x (R(t)) slash ℏ dif t$。最高的 X 射线能量对应 $R_min$ 或 $t = 0$。根据 [9]，现在反过来可以确定跃迁能 $E_x (R(t))$ 作为碰撞时间（即核间距 $R$）的函数。最终结果见图 7：其中由全部测得谱（不同碰撞参数与不同碰撞能量），展示出准分子能量值作为核间距的函数。

#figimg("7", "ch17_f07.svg", [$1s sigma$ 与 $2p pi$ 准分子态之间的跃迁能作为核间距 $R$ 的函数。点划线来自 $1s sigma$–$2p pi$ 跃迁的 DFS 计算；实线和虚线分别由 #chem("H+") + H 的 $2p sigma$–$1s sigma$ 和 $2p pi$–$1s sigma$ 跃迁缩放而来 [9]。时间标度对应 5 MeV 碰撞能量。], width: 70%)

量子拍分析表明，$E_x$ 作为 $R$ 的函数得到一条普适曲线，与离子-原子碰撞能量（即与条纹时间）无关。对于 20 MeV 的碰撞能量，图 7 中的 $R$ 标度（从 $R = 0$ 到 0.1 a.u.）对应 500 仄秒；对于 5 MeV，则对应 1 阿秒。这些测量 [9–11] 表明，利用离子-原子碰撞，可以 10 仄秒的分辨探索准分子态的动力学。

=== 3.2　慢速 #chem("H2+") + He 碰撞中的杨氏型干涉结构

Schmidt 等人 [6] 研究了 10 keV $op("H")_2^+ + chem("He") => op("H")_2^* + chem("He+") => "H" + "H" + chem("He+")$ 碰撞（相对速度 $v = 0.45$ a.u.）中的“杨氏型干涉结构”。他们采用 C-REMI 方法符合测量了终态所有反应碎片的动量矢量。由此对每个事件确定了 $op("H")_2^+$ 分子相对于射弹动量矢量的取向，得到作为角度 $theta$ 函数的 #chem("He+") 散射分布（图 8）。

#figcetz("8", [核散射示意图。在逆运动学中，He 靶原子与 $op("H")_2^+$ 分子离子碰撞，并把一个电子转移给 $op("H")_2$ 分子，后者碎裂成中性 H 原子。两个 H 原子在前向小散射角处被探测。#chem("He+") 离子用 C-REMI 在 90° 方向探测。He 被散射到方位角 $phi$。分子相对于 He 入射方向的取向由角 $theta$ 定义。时间差 $t_2 - t_1$ 可由测得的角 $phi$ 与离子速度确定。], canvas({
  import draw: *
  let purple = rgb("#8e3fa8")
  let red = rgb("#d03030")
  let blue = rgb("#3a6ea8")
  // 灰色反应平面
  line((-3.9, -0.55), (-0.2, 0.85), (3.55, 0.25), (0.9, -1.7), close: true, fill: rgb("#e8e8e8"), stroke: 0.4pt + luma(180))
  // 束流方向（黑色）
  line((-4.1, -0.2), (2.55, -0.62), stroke: 0.8pt + luma(25), mark: (end: "stealth", fill: luma(25)))
  content((-3.5, 0.05), text(size: 7.6pt)[束流方向])
  // H2+ 分子（两个黑核 + 化学键）
  let h1 = (-0.55, 0.04)
  let h2 = (0.28, 0.28)
  line(h1, h2, stroke: 1.6pt + luma(20))
  circle(h1, radius: 0.09, fill: luma(15), stroke: none)
  circle(h2, radius: 0.09, fill: luma(15), stroke: none)
  content((0.42, 0.72), text(size: 7.6pt)[$op("H")_2^+$])
  // 氦入射（紫色箭头，自左下射向分子）
  line((-1.55, -1.65), (-0.25, -0.28), stroke: 1.1pt + purple, mark: (end: "stealth", fill: purple))
  content((-1.25, -1.65), text(size: 7.8pt, fill: purple)[He])
  // 两个散射位置 t1、t2（红色虚线与标注）
  line((-0.38, 0.12), (0.15, -0.55), stroke: (paint: red, thickness: 0.55pt, dash: (2pt, 1.5pt)))
  line((0.1, 0.22), (0.62, -0.42), stroke: (paint: red, thickness: 0.55pt, dash: (2pt, 1.5pt)))
  // 散射后的 He 轨迹
  line((-0.25, -0.28), (2.05, 0.95), stroke: 1.0pt + red, mark: (end: "stealth", fill: red))
  content((0.5, -0.95), text(size: 7.4pt, fill: red)[$t_1$])
  content((1.3, -0.72), text(size: 7.4pt, fill: red)[$t_2$])
  // 角度 θ（He 入射方向与束流/分子取向之间）
  let th = range(0, 15).map(i => {
    let a = 15deg + i * 5deg
    (0.15 + 1.0 * calc.cos(a), -0.35 + 1.0 * calc.sin(a))
  })
  line(..th, stroke: 0.6pt + luma(40))
  content((0.95, 0.1), text(size: 7.8pt)[$theta$])
  // 蓝色探测平面与 He+ 命中点
  line((2.55, -0.25), (4.25, 0.45), (4.15, 1.95), (2.45, 1.25), close: true, fill: rgb("#dbe7f5"), stroke: 0.6pt + blue)
  let o = (3.05, 0.7)
  line(o, (3.05, 1.65), stroke: 0.6pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
  line(o, (3.9, 0.98), stroke: 0.6pt + blue, mark: (end: "stealth", fill: blue, scale: 0.7))
  content((2.92, 1.78), text(size: 7.2pt, fill: blue)[$x'$])
  content((4.05, 0.95), text(size: 7.2pt, fill: blue)[$y'$])
  circle((3.45, 1.08), radius: 0.07, fill: blue, stroke: none)
  content((3.85, 1.48), text(size: 7.4pt, fill: blue)[$op(chem("He"))^+$])
  line((3.52, 1.11), (3.72, 1.38), stroke: 0.45pt + blue)
  // He+ 飞向探测平面的蓝色箭头
  line((0.45, -0.18), (3.35, 1.0), stroke: 1.0pt + blue, mark: (end: "stealth", fill: blue))
  // 方位角 φ（探测平面内）
  let ph = range(0, 10).map(i => {
    let a = 25deg + i * 5deg
    (o.at(0) + 0.42 * calc.cos(a), o.at(1) + 0.42 * calc.sin(a))
  })
  line(..ph, stroke: 0.55pt + blue)
  content((3.6, 0.82), text(size: 7.2pt, fill: blue)[$phi$])
  // 探测平面说明
  content((3.35, -0.35), text(size: 7.4pt, fill: blue)[探测器平面])
}))

在运动的射弹系中，He 原子可以被 $op("H")_2^+$ 射弹的两个氢核散射（双缝）（见图 8）。于是，散射的 #chem("He+") 动量波函数是两个来自两个 H 核散射中心的振幅的相干叠加。由 #chem("He+") 散射分布中所得的干涉结构，可以推得两个振幅之间的相移随 $phi$ 的关系，从而显现 He 原子与第一个 H 原子（$t_1$）和第二个 H 原子（$t_2$）相互作用之间的微小时间延迟（见图 8）。

由于分子取向 $theta$ 引起的两个振幅之间的相位差，正比于可测量的延迟时间（$Delta t = t_2 - t_1$）。在多粒子符合测量中，也可以直接由测得的角 $theta$ 和离子速度 $v$ 计算它。

#figimg("9", "ch17_f09.png", [垂直于射弹动量矢量的平面内的双缝干涉图样，对应三个不同的 $theta$ 角。a 分子取向角（相对于束流方向）为 80° 至 90°、KER\* 值为 1 至 2 eV 的事件；该 KER 对应 $R$ 值为 2.3 至 2.9 a.u.。b 分子取向角为 50° 至 60°、KER 为 3 至 4 eV 的事件；该 KER 对应 $R$ 值为 2.3 至 2.9 a.u.。c 分子取向角为 80° 至 90°、KER 为 3 至 4 eV 的事件；该 KER 对应 $R$ 值为 1.7 至 2.0 a.u. [6]。], width: 96%)

图 9 清楚地表明，干涉图样随 $theta$ 变化，甚至也随 KER 值（电子激发）变化。Schmidt 等人提出了在两个 H 原子处散射振幅叠加的模型计算（图 10 中红色虚线）。微分散射截面可表示为 $dif sigma slash dif phi tilde cos^2 (beta slash 2)$，其中相移 $beta$ 为 $beta = pi + R dot Delta p_chem("He") slash ℏ + Delta E dot Delta t slash ℏ$。相位跳变 $pi$ 对应于电子跃迁中分子对称性的反转，第二项则对应散射引起的 He 动量 $Delta p_chem("He")$ 的变化，这导致被散射 He 的德布罗意波长发生变化；再有 $Delta E dot Delta t slash ℏ$ 一项，它对应所谓平移因子的修正，其中 $Delta t = t_2 - t_1$（见图 8）为 He 射弹与两个 H 原子相互作用的时间差。

#figimg("10", "ch17_f10.png", [相对截面作为角 $phi$ 的函数，与模型计算（红色虚线）及完整理论（实线）的比较 [6]。左列表示 $theta$ 为 85–90° 的碰撞，中列为 $theta$ 为 55–60°，右列为 $theta$ 为 45–50°。各行给出不同横向动量及略有不同的 KER 值的数据。], width: 100%)

在图 10 中，将测得的干涉图样与这些模型计算（红色虚线）以及完整理论（黑线）[6] 进行比较。数据是在给定极散射角（即碰撞参数）下作为方位角 $phi$ 的函数给出的。在图 10 的左列（a + d + g）中，数据对应 $theta = 90°$ 且 $Delta t = 0$。中列（b + e + h）对应 $theta = 60°$，右列（c + f + i）的数据则对应 $theta = 45°$，此时延迟 $Delta t$ 对散射以及电子激发的影响变得非常明显。Schmidt 等人 [6] 的数据令人信服地证明，电子激发过程确实随延迟 $Delta t$ 变化。

完整理论（仅考虑相位变化，未包括跃迁概率的电子动力学）相当好地描述了测得的相位变化（g 和 h 除外）。模型计算（红色虚线）未包含核的时间 $Delta t$ 相位效应，它们向较大角度偏移了约 20°，表明 $Delta t$ 对相位有很大影响。完整理论在相位上的良好吻合证明，由几何和离子速度计算出的时间延迟已被正确地纳入。由碰撞几何（见图 8）导出的时间延迟 $Delta t$ 对于 $theta$ 在 45° 至 50° 之间时为
$Delta t = R dot sin(45°) slash v_chem("He") = 2.3 "a.u." dot sin(45°) slash 0.45 "a.u." = 3.6 "a.u." = 87 "阿秒"$。绝对高度上的不一致表明，电子动力学也随 $Delta t$ 变化。测得的数据还包含此类反应中电子动力学的信息。

由实验观测到的相移确定 $Delta t$ 的分辨极限，可以从图 10 的数据以及与理论计算的比较来估计。确定相位的分辨约为 3°。对于 10 keV He 轰击 $op("H")_2$ 的碰撞系统，这对应于此类碰撞中 10 阿秒的时间分辨。如果离子速度提高，基于离子运动的时钟分辨率还会提高。Schmidt 等人 [6] 研究的 He 与 $op("H")_2$ 碰撞系统清楚地表明，两个散射振幅之间时间延迟的效应在干涉结构中得到清晰显现。然而，两个 H 原子在不同终态激发下的绝对散射强度与数据仅勉强一致。需要注意的是，Schmidt 等人只测量了终态 H 碎片保持基态的通道。要观测极性分子两个原子激发方面更显著的差别，应研究具有更高 $Z$ 值的分子种类。

由于总体动量分辨如此出色，这些散射过程中的不同电子激发通道也可以逐事件分辨，并且可以识别碰撞期间不同的电子推广通道。由图 11 可推知，对于每个事件，不同的电子推广通道（不同分子轨道，见图 12 和图 13）在 KER 与 Q 值上完全分开。不同的电子推广路径用字母“a”到“f”以及“A”和“B”标出。在三体（He 与两个质子核）散射过程中，#chem("He+") 离子大多被散射出平面，进入角度 $phi$。

#figimg("11", "ch17_f11.png", [不同电子激发通道的终态 KER–Q 值相关图。线 a 至 f 标示不同的激发态。通道 A 和 B 将在后面的图 12 和图 13 中更详细地讨论 [6]。], width: 92%)

在 10 keV $op("H")_2^+ + chem("He") => op("H")_2^* + chem("He+") => "H" + "H" + chem("He+")$ 电子转移过程中，一个 He 电子被俘获到亚稳的 $op("H")_2^*$ 振动态（H(1s) + H(2l)），其能量极小值约在 $R = 2$ a.u. [6]。由于核间距 $R$ 是时间的函数，$op("H")_2^*$ 碎裂过程也提供了一个快速时钟。因此可以估计，俘获的时间（在 He–$op("H")_2$ 系统中）仅持续约几百阿秒。在此反应通道中，这些态的一部分 $op(chem("He"))^+ => "H" + "H" + chem("He+")$ 在碰撞后的持续库仑爆炸（持续约数十飞秒）过程中，通过发射光子（图 13 中的绿色振荡 $ℏ omega$）衰变到 H(1s) + H(1s) 基态，并伴随可变的 KER 能量（见图 11 通道 A）。剩余的少量能量（相对于基态 H(1s) + H(1s)）可作为终态 KER 值探测到。

#figimg("12", "ch17_f12.svg", [图 11 中区域 B 的电子推广与碎裂示意图 [6]。], width: 56%)

在 10 keV $op("H")_2^+$ 与 He 的碰撞中，一个 He 电子也可以被俘获到 H(1s) + H(1s) 基态（图 12 中红色箭头）（图 11 区域 B）[6]。与区域 A 类似，这次电子转移发生在持续朝向 H(1s) + H(1s) 基态的库仑爆炸过程中。剩余能量（相对于 H(1s) + H(1s) 基态）转化为终态 KER。

#figimg("13", "ch17_f13.svg", [图 11 中区域 A 的电子推广与碎裂示意图 [6]。], width: 56%)

针对更高 $Z$ 值分子的类似实验最近由 Iskandar 等人 [16] 完成。Iskandar 等人研究了低能 #chem("Ar^9+") 离子与 #chem("Ar2") 二聚体靶的碰撞，并符合测量了所有离子碎片。由测得的反冲离子动量，可以逐事件测量二聚体相对于射弹方向的取向、核横向动量转移（碰撞参数）以及 KER 值。他们找到了明确证据：从二聚体中先被击中的原子发生的俘获更占优势。由于二聚体中两个原子间距较大，高电荷离子更倾向于只与其中一个原子相互作用，且多次俘获概率很高。随后在两个 Ar 原子之间的分子内空位共享概率较低，因为二聚体中两原子距离很大。他们在“越垒模型”中分析了数据，发现描述俘获过程的理论与实验相当一致。由于他们的动量分辨不够好，无法区分准分子推广路径，因此未能探索快速的电子动力学。

=== 3.3　一项提议：接近 10 仄秒时间分辨的离子-原子/分子泵浦-探测技术方案

如上文已指出的，离子-原子/分子泵浦-探测方案与激光泵浦-探测方案几乎没有共同之处；在激光方案中，两个激光脉冲可以作为互锁的一对产生。实验者无法制备出一束离子束，使其中总有两个离子作为一个群体运动，时间延迟调节到 1 阿秒精度，并沿完全相同的轨迹穿过一个分子。即使能够制备这样一对离子，这两个离子也会立即因核库仑力而相互排斥。因此，用离子实现泵浦-探测过程只能依靠单个（唯一的）运动离子，在同一个分子中的两个不同位置发生相互作用。这些位置（例如同一分子中的两个不同原子）必须能以亚原子精度探测。于是，实验者必须能够测量射弹-分子反应的位置（碰撞参数 $arrow.r.double$ 转移的动量）以及离子轨迹相对于分子结构的取向。通过多符合方法以高动量分辨测量终态所有离子碎片的动量，可以同时推得取向和碰撞参数。这样，实验者就知道离子与分子中不同原子相互作用的时间顺序与时间延迟。例如，采用 C-REMI 方法确实可以满足这些要求。

由于分子中原子之间的相对距离可以计算到约 0.1 a.u. 的精度，而且快速离子（特别是相对论运动的重离子）沿完美的经典直线轨迹运动，因此分子中两个不同原子处撞击之间的相对时间延迟可以确定到数仄秒的分辨。但是，如何利用这种计时来研究离子-分子碰撞中的电子动力学呢？

以相对论速度运动（$v_"ion" => c$，光速）的离子通过一个非常尖锐的推迟类偶极电场与原子或分子相互作用，其张角按 $1 slash gamma$ 缩放，其中 $gamma = 1 slash sqrt(1 - (v slash c)^2)$。对于 $gamma = 20$，张角约为 20°，从而产生更低的仄秒量级的短相互作用时间。如 [17] 所示，相对论重离子射弹的虚光子场非常强。它几乎同时与分子中的所有电子相互作用，导致离子碎片的多重电离。为控制这种碰撞中的电子动力学，所有被弹出电子的动量也必须符合测量。因此，本文提出的离子诱导泵浦-探测测量方案需要一种多符合探测方法，它必须对离子和电子同时具有高探测效率和优异的动量分辨。

#figcetz("14", [离子-分子泵浦-探测方案。], canvas({
  import draw: *
  let red = rgb("#d03030")
  let blue = rgb("#3a6ea8")
  let green = rgb("#3a9a5a")
  // 离子轨迹
  line((-4.6, 0.75), (4.3, 0.75), stroke: 1.2pt + red, mark: (end: "stealth", fill: red))
  circle((-3.6, 0.75), radius: 0.12, fill: red, stroke: none)
  content((-3.05, 0.28), text(size: 8pt, fill: red)[离子撞击])
  // 虚光子场锥（两条直线在撞击点交叉，张角 δ）
  line((-4.15, 3.15), (-3.1, -1.45), stroke: 0.9pt + red)
  line((-3.85, 3.15), (-3.37, -1.45), stroke: 0.9pt + red)
  line((-4.3, 2.95), (-4.04, 2.95), stroke: 0.7pt + red, mark: (end: "stealth", fill: red, scale: 0.6))
  line((-3.65, 2.95), (-3.91, 2.95), stroke: 0.7pt + red, mark: (end: "stealth", fill: red, scale: 0.6))
  content((-3.98, 3.35), text(size: 8pt, fill: red)[宽度 $delta$])
  content((-3.6, -1.82), text(size: 8pt, fill: red)[虚光子场锥])
  // 三原子分子 A-B-C（非线性构型）
  let A = (-1.15, 3.55)
  let B = (0.1, 4.25)
  let C = (1.2, 3.4)
  line(A, B, stroke: 5pt + rgb("#f0d040"))
  line(B, C, stroke: 5pt + rgb("#f0d040"))
  circle(A, radius: 0.23, fill: blue, stroke: 0.5pt + white)
  circle(B, radius: 0.23, fill: red, stroke: 0.5pt + white)
  circle(C, radius: 0.23, fill: green, stroke: 0.5pt + white)
  content(A, text(size: 8.5pt, fill: white, weight: "bold")[A])
  content(B, text(size: 8.5pt, fill: white, weight: "bold")[B])
  content(C, text(size: 8.5pt, fill: white, weight: "bold")[C])
  // 分子内距离 Δs
  line((-1.15, 2.9), (1.2, 2.9), stroke: 0.9pt + blue, mark: (both: "stealth", fill: blue, scale: 0.7))
  content((-0.05, 2.55), text(size: 8pt, fill: blue)[分子内距离 $Delta s$])
  // 泵浦-探测延迟时间
  content((2.55, 1.85), text(size: 9pt, fill: red)[泵浦与探测延迟时间])
  content((2.55, 1.15), text(size: 13pt, fill: red)[$Delta t = Delta s slash v_"ion"$])
}))

图 14 给出了离子-分子泵浦-探测测量的方案。入射离子束的方向被精确制备，然而（气相中出现的）分子取向是随机的。

这里以三原子分子为例，其中不同原子 A、B、C 以非线性构型结合。分子中原子之间的距离通常在 2 至 3 a.u. 量级。在所示的例子中，一个以光速运动的离子先与原子 A 相互作用（泵浦过程），并诱导分子基态波函数发生“坍缩”。经过约
$Delta t = Delta s slash c approx 3 "a.u." slash 137 "a.u." approx 0.022 "a.u." approx 480 "仄秒"$
的时间延迟后，同一离子接近原子 C。一个有趣的问题是：原子 C 何时“知道”原子 A 的波函数已经坍缩？如果坍缩瞬间存在于分子各处，那么当离子在约 460 仄秒后于位置 C 处与分子相互作用时，原子 C 很有可能处于激发态。然而，如果坍缩从原子 A 以光速扩展，那么坍缩信息经原子 B 传递到原子 C 至多同时到达，但很可能略晚于相对论射弹离子。于是，观测到的碎片 C 的终态可能依赖于坍缩的扩展时间。

要探索坍缩扩展的本质，必须对分子相对于射弹离子飞行方向的所有取向，符合测量终态所有离子碎片和所有发射电子的动量。C-REMI 为每个碎片探测提供接近 $4 pi$ 的立体角，每个碎片的探测效率约为 50%。因此总的多符合探测效率相当高（对于三个离子碎片和 3 个电子，总符合效率仍约 2%）。不过，通过优化单粒子探测效率——把微通道板的传输率和开孔面积提高到 90% [18]——这种多粒子探测效率可以大幅提高。反应过程的总体终态可能强烈依赖于离子与分子中各原子相互作用的顺序。总体终态甚至可能因射弹速度矢量镜像而不同。

这里首先提出一个“简单”实验：比较射弹从“左”侧和从“右”侧入射时的终态离子态 A\* 和 C\*。把离子速度降低到远低于光速，可以扩展时间延迟范围。这种测量在今天就可能为仄秒电子动力学范围提供新见解。这里提出的利用近光速运动离子作为超快时钟的方法，可以研究量子系统中“局域性”或“非局域性”的基本特征，即这类系统中的信息交换是瞬时的，还是仅以光速进行。

理论家或许确信这里提出的问题早已解决。但无论如何，任何基本理论预测都应经过实验检验。1920 年奥托·斯特恩决定做“斯特恩-格拉赫实验” [19]，后来又于 1933 年测量质子磁矩 [20] 时，理论家曾试图说服他：既然理论已经回答了这些问题，就不必做如此困难的实验。尽管如此，他还是完成了里程碑式的测量，并能够证伪理论。

== 4　结论

本文表明，100 多年来，原子、分子或离子的运动一直被成功用于测量量子系统中的动力学特征（如寿命、相移等）。早在 30 多年前，就已能测得分辨达 10 仄秒的量子拍结构，比现有泵浦-探测双脉冲激光技术所能达到的时间短约 100 到 1000 倍。未来的重离子装置 FAIR [21] 将提供相对论重离子束，从而可以实施本文提出的离子-原子/分子泵浦-探测技术，以探索仄秒量级的动力学。

#subhead[致谢]

我们感谢 Siegbert Hagmann、Hans Jürgen Lüdde、John Briggs、Mike Prior 和 C. L. Cocke 的有益讨论。此外，我们感谢德国研究基金会（DFG）和 BMFT 的资助，以及 Roentdek 公司在实验技术方面的支持。

== 参考文献

#refs[
#ref(1, [W. Kühlbrandt, The resolution revolution. Science, 343, 1443 (2014) and other references therein])
#ref(2, [F. Calegari, G. Sansone, M. Nisoli, Attosecond Pulses for Atomic and Molecular Physics (2014) Book Lasers in Materials Science, pp. 125–141, Springer International Publishing; A. L. Cavaleri et al., Nature (London) 449, 1029 (2007)])
#ref(3, [R. Dörner, V. Mergel, O. Jagutzki, L. Spielberger, J. Ullrich, R. Moshammer, H. Schmidt-Böcking, Cold target recoil ion momentum spectroscopy: a ‘momentum microscope’ to view atomic collision dynamics. Phys. Rep. 330, 95–192 (2000); R. Dörner, T. Weber, M. Achler, V. Mergel, L. Spielberger, O. Jagutzki, F. Afaneh, M.H. Prior, C.L. Cocke, H. Schmidt-Böcking, 3-D coincident imaging spectroscopy for ions and electrons, imaging in chemical dynamics, in ACS Symposium Series, vol. 770, ed. by A. Suits, R. E. Continetti, (Oxford Univ. Press, 2001), pp. 339–349; R. Dörner, H. Schmidt-Böcking, V. Mergel, Th. Weber, L. Spielberger, O. Jagutzki, A. Knapp, H.P. Bräuning, From atoms to molecules. Many Part. Quantitative Dynamic Atomic Molecular Fragm., ed. by V.P. Shevelko, J. Ullrich (Springer Verlag, 2002); J. Ullrich, R. Moshammer, A. Dorn, R. Dörner, L.Ph.H. Schmidt, H. Schmidt-Böcking Recoil-ion and electron momentum spectroscopy: reaction-microscopes. Rep. Prog. Phys. 66 1463–1545 (2003)])
#ref(4, [M. Born, R. Oppenheimer, Zur Quantentheorie der Molekeln. Ann. Phys. 389(20), 457–484 (1927)])
#ref(5, [A.H. Zewail, Femtochemistry: recent progress in studies of dynamics and control of reactions and their transition states. J. Phys. Chem. (Centennial Issue) 100, 12701 (1996); A.H. Zewail, Femtochemistry: atomic-scale dynamics of the chemical bond†. J. Phys. Chem. A. 104(24), 5660–5694 (2000), adapted from the Nobel Lecture; F. Krausz and M. Ivanov, 2009 Rev. Mod. Phys. 81, 163; M. Drescher, M. Hentschel, R. Kienberger, G. C. Tempea, C. Spielmann, G.A. Reider, P.B. Corkum, F. Krausz, Science 291, 1923 (2001)])
#ref(6, [L.Ph.H. Schmidt, S. Schössler, F. Afaneh, M. Schöfﬂer, K. Stiebing, H. Schmidt-Böcking, R. Dörner, Young-type interference in collisions between hydrogen molecular ions and helium. Phys. Rev. Lett. 101, 173202 (2008)])
#ref(7, [T. Jahnke, L. Cederbaum T. Jahnke, A. Czasch, M. S. Schöfﬂer, S. Schössler, A. Knapp, M. Käsz, J. Titze, C. Wimmer, K. Kreidi, R. E. Grisenti, A. Staudte, O. Jagutzki, U. Hergenhahn, H. Schmidt-Böcking, R. Dörner, Experimental observation of interatomic coulombic decay in neon dimers. Phys. Rev. Lett. 93, 163401 (2004); T. Jahnke, A. Czasch, M. Schöfﬂer, S. Schössler, M. Käsz, J. Titze, K. Kreidi, R.E. Grisenti, A. Staudte, O. Jagutzki, L.Ph.H. Schmidt, Th. Weber, H. Schmidt-Böcking, K. Ueda, R. Dörner, Experimental separation of virtual photon exchange and electron transfer in interatomic coulombic decay of neon dimers. Phys. Rev. Lett. 99, 153401 (2007); L.S. Cederbaum, J. Zobeley, and F. Tarantelli; Giant intermolecular decay and fragmentation of clusters. Phys. Rev. Lett. 79, 4778 (1997)])
#ref(8, [J. Burgdörfer, C. Lemmel, X. Tong, Invited Lecture at ICPEAC 2019, arXiv:2001.02900v1 [quant-ph] 9 Jan 2020])
#ref(9, [R. Schuch, M. Meron, B.M. Johnson, K.W. Jones, R. Hoffmann, H. Schmidt-Böcking, I. Tserruya, Quasimolecular X-ray spectroscopy for slow Cl16+-Ar collisions. Phys. Rev. A 37, 3313 (1988)])
#ref(10, [I. Tserruya, R. Schuch, H. Schmidt-Böcking, J. Barrette, Wang Da-Hai, B.M. Johnson, M. Meron, K.W. Jones, Interference effects in the quasimolecular K X-ray production probability for 10 MeV Cl16+-Ar collisions. Phys. Rev. Lett. 50, 30 (1983); R. Schuch, H. Schmidt-Böcking, I. Tserruya, B.M. Johnson, K.W. Jones, M. Meron, X-ray spectroscopy of Cl-Ar molecular orbitals from 1sσ-2pπ transitions. Z. Phys. A 320, 185 (1985)])
#ref(11, [R. Schuch, H. Ingwersen, E. Justiniano, H. Schmidt-Böcking, M. Schulz, F. Ziegler, Interference effects in K-vacancy transfer of hydrogen like S Ions with Ar. J. Phys. B 17, 2319 (1984); R. Schuch, H. Ingwersen, E. Justiniano, H. Schmidt-Böcking, M. Schulz, F. Ziegler, Experiments with decelerated S15+-beams: interferences in K-shell to K-shell charge transfer, atomic and nuclear heavy ion interactions. Centr. Inst. of Phys. (1986); S. Hagmann, J. Ullrich, S. Kelbch, H. Schmidt-Böcking, C.L. Cocke, P. Richard, R. Schuch, A. Skutlartz, B. Johnson, M. Meron, K. Jones, D. Trautmann, F. Rösel, K-K-charge transfer and electron emission for 0.13 MeV/u F8+ + Ne collisions. Phys. Rev. A 36, 2603 (1987); R. Schuch, M. Schulz, Y.S. Kozhedub, V.M. Shabaev, I.I. Tupitsyn, G. Plunien, P. H. Mokler, H. Schmidt-Böcking, Quantum Interference of K Capture in Energetic Ge31+(1s)-Kr Collisions)])
#ref(12, [J.M. Dahlström, A.I. Huillier, A. Maquet Introduction to attosecond delays in photoionization. J. Phys. B. At. Mol. Opt. Phys. 45, 183001 (2012); J.M. Dahlström and E. Lindroth, Study of attosecond delays using perturbation diagrams and exterior complex scaling, J. Phys. B: Atomic Mol. Opt. Phys. 47, 124012 (2014)])
#ref(13, [O. Stern, M. Volmer, Über die Abklingungszeit der Fluoreszenz. Physik. Z. 20, 183–188 (1919)])
#ref(14, [S. Bashkin, Nucl. Instrum. Methods 28: 88 (1964); S. Bashkin, ed., Beam-Foil Spectroscopy (Gordon and Breach, New York 1968); S. Bashkin and I. Martinson, J. Opt. Soc. Am. 61: 1686 (1971); S. Bashkin (ed.), Beam-Foil Spectroscopy Springer, Berlin (1976); H G Berry 1977 Rep. Prog. Phys. 40, 155. View the article online for updates and enhancements. Related content])
#ref(15, [N.F. Ramsey, A molecular beam resonance method with separated oscillating ﬁelds. Phys. Rev. 78, 695 (1950); N. Ramsey, Rev. of Mod. Phys. 62(3) 541–552 (1990)])
#ref(16, [W. Iskandar, J. Matsumoto, A. Leredde, X. Fléchard, B. Gervais, S. Guillous, Atomic site-sensitive processes in low energy ion-dimer collisions. Phys Rev Lett. 113, 14, 143201])
#ref(17, [R. Moshammer, J. Ullrich, H. Kollmus, W. Schmitt, M. Unverzagt, H. Schmidt-Böcking, R.E. Olson, The dynamics of target single and double ionization induced by the virtual photon ﬁeld of fast heavy ions, X-ray and inner-shell processes. AIP Conf. Proc. 389, 153 (1996); R. Moshammer, W. Schmitt, J. Ullrich, H. Kollmus, A. Cassimi, R. Dörner, O. Jagutzki, R. Mann, R.E. Olson, H.T. Prinz, H. Schmidt- Böcking, L. Spielberger, Ionization of helium in the attosecond equivalent light pulse of 1 GeV/nucleon U92+ projectiles. Phys. Rev. Lett. 79, 3621 (1997); R. Moshammer, J. Ullrich, W. Schmitt, H. Kollmus, A. Cassimi, R. Dörner, R. Dreizler, O. Jagutzki, S. Keller, H.J. Lüdde, R. Mann, V. Mergel, R.E. Olson, Th. Prinz, H. Schmidt-Böcking, L. Spielberger, Photodisintegration of atoms in the attosecond equivalent light pulse of highly charged relativistic ions. Phys. Rev. Lett. 79, 3621 (1997); C.F. von Weizsäcker, Z. Phys. 88, 612 (1934); E. J. Williams, Kgl. Danske Videnskab. Selskab Mat.-fys. Medd. 13(4) (1935)])
#ref(18, [K. Fehre, D. Trojanowskaja, J. Gatzke, M. Kunitski, F. Trinter, S. Zeller, LPhH Schmidt, J. Stohner, R. Berger, A. Czasch, O. Jagutzki, T. Jahnke, R. Dörner, M.S. Schöfﬂer, Absolute ion detection efﬁciencies of microchannel plates and funnel microchannel plates for multi-coincidence detection. Rev. Sci. Instrum. 89, 045112 (2018)])
#ref(19, [O. Stern, Ein Weg zur experimentellen Prüfung der Richtungsquantelung im Magnetfeld. Z. Physik 7, 249–253 (1921)])
#ref(20, [ETH-Bibliothek Zürich, Archive, http://www.sr.ethbib.ethz.ch/, Otto Stern tape-recording Folder» ST-Misc.«, 1961 at E.T.H. Zürich by Res Jost])
#ref(21, [https://www.gsi.de/forschungbeschleuniger/fair.htm])
]
