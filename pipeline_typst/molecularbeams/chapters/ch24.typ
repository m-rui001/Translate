#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 24 章　奥托·斯特恩的量子光学遗产：物质波与偏转测量

#byline([Stefan Gerlich#footnote[维也纳大学物理学院，Boltzmanngasse 5，1090 维也纳，奥地利；巴塞尔大学，St. Johannsring 19，4056 巴塞尔，瑞士。通信作者电子邮箱：`markus.arndt@univie.ac.at`；`marcel.mayor@unibas.ch`。]　Yaakov Y. Fein　Armin Shayeghi　Valentin Köhler　Marcel Mayor　Markus Arndt])

#abstract[奥托·斯特恩因分子束物理、物质波研究以及电子自旋的发现而闻名，他的工作指引了数代物理学家和化学家。本文讨论他的遗产如何启发了通用干涉仪的实现，这些干涉仪能从原子、分子、团簇乃至最终纳米粒子的束流中制备物质波。此类通用干涉仪已被证明是量子辅助力测量的灵敏工具，其基础是斯特恩在电偏转测量与磁偏转测量方面的开创性工作。通过外部电场、磁场或光场对干涉条纹进行受控移动与去相位，已在统一的实验框架中用于确定一大类粒子的内部性质。]

== 1　从奥托·斯特恩到通用分子干涉测量

我们的贡献纪念奥托·斯特恩的遗产；他为 100 年来关于原子与分子束、自旋物理以及物质波干涉测量的激动人心的研究铺平了道路。他的许多思想和原始方法至今仍在我们当下的实验中得到应用。一方面，这些领域自斯特恩时代以来取得了如此巨大的进展，令人印象深刻；但另一方面，意识到即使在今天最先进的实验中，斯特恩的许多实验挑战依然存在，也令人心生谦卑。

=== 1.1　斯特恩在分子束偏转中的遗产

看一看斯特恩的一篇早期论文《论分子射线方法》（Zur Methode der Molekularstrahlen）[1] 会很有启发；他在文中描述了原子与分子束偏转测量术的最初应用，并提出了达到尽可能高计量灵敏度的判据。他的想法直截了当，图 1(a) 概述了这一想法：一束原子或分子被发射进高真空，经准直，由外场偏转，并在下游以位置分辨方式探测。按照斯特恩的记号，质量为 $m$ 的粒子在均匀力场 $K$ 中以速度 $v$ 行进距离 $l$ 后的偏转 $s$ 为

#eqn("1", $s = frac(1, 2) frac(K, m) frac(l^2, v^2).$)

已知束流速度、几何布局和有关场，就很容易提取原子或分子的电子性质或磁性质，因为这些性质包含在 $K$ 中。斯特恩提出了实现高灵敏度偏转测量的三条判据#footnote[由于奥托·斯特恩的早期论文以德文撰写，凡标明明文引用的地方，我们采用自己的译文。]：

+ *窄束宽*：“把束流做得尽可能窄，因为它越窄，我们能测量的偏转 $s$ 就越小。”
+ *大偏转区*：“让穿过场的路径 $l$ 尽可能长，因为 $s tilde l^2$。”
+ *强场*：“让力 $K$ 尽可能大，因为 $s tilde K$。”

由于前两条判据会降低被探测粒子的通量，斯特恩提出：“……在极靴上并排布置 100 条相同的凹槽，全部指向同一探测器区域，使它们的像彼此叠加，从而把强度增加到所需程度。”

斯特恩预见到了他的束流偏转装置具有深远应用，例如测量核磁矩#footnote[斯特恩 1943 年的诺贝尔奖是因其测量质子磁矩而授予的。]、感生矩、电偶极矩以及高阶矩。我们许多关于原子、分子和团簇的实验都植根于这些思想。

=== 1.2　斯特恩在物质波研究中的遗产

我们的实验还基于奥托·斯特恩的第二系列开创性研究：虽然教科书正确地把物质波衍射的首次演示归功于戴维森与革末的电子实验 [3]，但值得注意的是，埃斯特曼与斯特恩早在 1926 年就已经在朝物质波实验努力。1930 年，他们成功演示了原子（He）和分子（#chem("H2")）从晶体表面的首次衍射 [4]。

#figcetz("1", [(a) 按照奥托·斯特恩精神的分子束偏转实验，由强束源、窄准直器、非均匀偏转场和位置分辨探测器组成。(b) 近场塔尔博特-劳干涉仪（TLI）中的偏转测量：第一个光栅 G1 从最初不相干的束流中制备横向相干性，而第二个光栅把动量叠加施加到离域的物质波上。干涉表现为粒子密度图样，其周期与光栅相同，可通过扫描第三个光栅并计数透射粒子来探测。(c) 近场干涉测量需要相干源或吸收性第一光栅 G1。这可以通过材料掩膜或分子束在驻波光栅中的光致耗尽来实现 [2]。第 2 节将讨论塔尔博特-劳干涉仪的不同变体，包括全光学的 OTIMA 实验，以及卡皮察-狄拉克塔尔博特-劳方案；后者是 (b) 与 (c) 的混合体，其中 G1 和 G3 是材料光栅，而 G2 是光学相位光栅。], canvas({
  import draw: *
  let ink = luma(30)
  let lw = 0.65pt
  let blue = rgb("#1f4e8c")
  let red = rgb("#b04a2f")

  // ============ 面板 (a)：斯特恩式分子束偏转 ============
  content((0.05, 5.75), text(size: 8pt)[(a)])
  // 束源
  line((0.2, 4.55), (0.95, 4.55), (0.95, 5.15), (0.2, 5.15), close: true, fill: rgb("#c94a3a"), stroke: lw + ink)
  line((0.95, 4.65), (1.25, 4.72), (1.25, 5.0), (0.95, 5.07), close: true, fill: rgb("#c94a3a"), stroke: lw + ink)
  content((0.55, 5.42), text(size: 7pt)[分子束源])
  // 准直器
  line((1.55, 4.3), (1.55, 4.72), stroke: 1.1pt + ink)
  line((1.55, 4.95), (1.55, 5.4), stroke: 1.1pt + ink)
  content((1.95, 5.75), text(size: 7pt)[准直器])
  // 束流
  line((1.2, 4.85), (6.6, 4.85), mark: (end: "stealth"), stroke: 0.9pt + blue)
  // 非均匀磁场
  line((2.7, 4.98), (4.1, 4.98), (4.25, 5.28), (2.85, 5.28), close: true, fill: luma(120), stroke: lw + ink)
  line((2.7, 4.72), (4.1, 4.72), (3.95, 4.42), (2.55, 4.42), close: true, fill: luma(120), stroke: lw + ink)
  content((3.45, 5.55), text(size: 7pt)[非均匀磁场])
  content((3.0, 5.14), text(size: 6.5pt, white)[N])
  content((3.0, 4.5), text(size: 6.5pt, white)[S])
  // 位置灵敏探测器
  line((6.75, 4.2), (6.75, 5.55), stroke: 1.8pt + ink)
  content((7.55, 5.1), text(size: 7pt)[位置灵敏探测器])
  // 偏转后的两条路径
  line((4.1, 4.85), (6.72, 5.05), stroke: 0.7pt + red, mark: (end: "stealth"))
  line((4.1, 4.85), (6.72, 4.6), stroke: 0.7pt + red, mark: (end: "stealth"))

  // ============ 面板 (b)：材料光栅 TLI ============
  content((0.1, 3.55), text(size: 8pt)[(b)])
  // 束流
  line((0.2, 2.2), (9.0, 2.2), stroke: 0.8pt + blue)
  // G1
  for i in range(7) {
    line((1.1 + i * 0.13, 1.2), (1.1 + i * 0.13, 2.5), stroke: 0.7pt + ink)
  }
  content((1.45, 2.78), text(size: 7.5pt)[G₁])
  // G2
  for i in range(7) {
    line((3.1 + i * 0.13, 1.2), (3.1 + i * 0.13, 2.5), stroke: 0.7pt + ink)
  }
  content((3.45, 2.78), text(size: 7.5pt)[G₂])
  // 场块（G2 与 G3 之间）
  line((3.9, 2.42), (5.2, 2.42), (5.35, 2.95), (4.05, 2.95), close: true, fill: luma(105), stroke: lw + ink)
  content((4.6, 3.25), text(size: 7pt)[偏转场])
  line((3.9, 1.98), (5.2, 1.98), (5.05, 1.45), (3.75, 1.45), close: true, fill: luma(105), stroke: lw + ink)
  // G3
  for i in range(7) {
    line((5.65 + i * 0.13, 1.2), (5.65 + i * 0.13, 2.5), stroke: 0.7pt + ink)
  }
  content((6.0, 2.78), text(size: 7.5pt)[G₃])
  // 粒子密度条纹示意
  for i in range(11) {
    let xx = 7.4 + i * 0.12
    line((xx, 2.02), (xx, 2.12), stroke: 0.5pt + red)
    line((xx, 2.28), (xx, 2.38), stroke: 0.5pt + red)
  }
  content((7.9, 2.78), text(size: 7pt)[粒子密度条纹])
  // 探测器
  line((8.65, 1.15), (8.65, 2.55), stroke: 1.8pt + ink)
  content((9.15, 2.78), text(size: 7pt)[探测器])

  // ============ 面板 (c)：光学光栅近场干涉 ============
  content((0.05, 1.05), text(size: 8pt)[(c)])
  // G1 驻波光栅（用圆波纹表示）
  circle((1.1, 0.1), radius: 0.55, stroke: 0.8pt + blue)
  circle((1.1, 0.1), radius: 0.38, stroke: 0.6pt + blue)
  circle((1.1, 0.1), radius: 0.2, stroke: 0.6pt + blue)
  for i in range(6) {
    line((0.65 + i * 0.16, -0.42), (0.65 + i * 0.16, 0.5), stroke: 0.5pt + rgb("#8fb3d9"))
  }
  content((1.15, -0.82), text(size: 7pt)[G₁：材料掩膜或驻波光栅])
  // 波包与 G2
  circle((3.3, 0.1), radius: 0.5, stroke: 0.8pt + blue)
  for i in range(6) {
    line((2.85 + i * 0.16, -0.4), (2.85 + i * 0.16, 0.46), stroke: 0.5pt + rgb("#8fb3d9"))
  }
  content((3.4, 0.8), text(size: 7pt)[G₂])
  // 场块
  line((4.0, 0.32), (5.0, 0.32), (5.15, 0.75), (4.15, 0.75), close: true, fill: luma(105), stroke: lw + ink)
  line((4.0, -0.12), (5.0, -0.12), (4.85, -0.55), (3.85, -0.55), close: true, fill: luma(105), stroke: lw + ink)
  // G3
  circle((5.75, 0.1), radius: 0.45, stroke: 0.8pt + blue)
  for i in range(6) {
    line((5.35 + i * 0.16, -0.35), (5.35 + i * 0.16, 0.42), stroke: 0.5pt + rgb("#8fb3d9"))
  }
  content((5.85, 0.8), text(size: 7pt)[G₃])
  // 两条路径
  line((1.6, 0.1), (7.6, 0.3), stroke: 0.8pt + red)
  line((1.6, 0.1), (7.6, -0.1), stroke: 0.8pt + blue)
  // 探测器与正弦条纹
  line((7.65, -0.5), (7.65, 0.7), stroke: 1.6pt + ink)
  // 画出正弦曲线
  let pts_red = ()
  let pts_blue = ()
  for i in range(41) {
    let t = i / 40
    let x = 7.8 + t * 1.3
    pts_red.push((x, 0.1 + 0.4 * calc.sin(t * 6 * calc.pi)))
    pts_blue.push((x, 0.1 + 0.4 * calc.sin(t * 6 * calc.pi + 1.2)))
  }
  line(..pts_red, stroke: 0.6pt + red)
  line(..pts_blue, stroke: 0.6pt + blue)
  content((8.45, 0.8), text(size: 7pt)[探测器])
  content((7.9, -0.8), text(size: 7pt)[相位移动的干涉条纹])
}))

自那时起，基于改进的束源、纳米机械光栅、激光物理和光束分束技术，原子干涉测量取得了巨大进展。该领域的重要里程碑包括：大卫·普里查德小组首次在光学光栅 [5, 6] 和纳米机械光栅 [7] 上实现原子衍射；他还用自由悬空的纳米机械光栅实现了首个原子干涉仪 [8]。克里斯蒂安·博尔德意识到单光子吸收可以充当原子的相干分束器 [9]，并把早期关于 #chem("SF6") 的光谱学实验 [10] 重新解释为拉姆齐-博尔德干涉测量。马克·卡塞维奇与史蒂文·朱建造了基于拉曼跃迁的时域原子干涉仪 [11]，它成为世界上许多原子干涉仪实现的范本。

原子干涉测量如今是一个蓬勃发展的物理学领域，应用范围从基础物理的精密检验到量子计量、大地测量和惯性导航。一些值得注意的应用包括测量地球重力 [12]、万有引力常数 $G$ [13]、检验弱等效原理与自由落体的普遍性 [14]、测量精细结构常数 [15] 以及旋转传感 [16, 17]。人们还提出了用于引力波探测 [18] 以及暗物质 [19] 和暗能量 [20, 21] 搜寻的干涉测量实验。涵盖这些主题的综述见文献 [22–24]。随着超冷量子简并气体和玻色-爱因斯坦凝聚 [25, 26] 的出现，广泛的介观物质波实验也成为可能，例子多得无法在此一一列举；分子量子气体也是如此 [27, 28]。

自斯特恩早期 #chem("H2") 实验以来，分子干涉测量也取得了显著进展。纳米机械掩膜上的衍射是发现结合极弱的氦二聚体 #chem("He2") [29] 的关键，也是用 #chem("Na2") 进行马赫-曾德尔干涉测量的基础 [30]。拉姆齐-博尔德干涉仪中四个 $pi / 2$ 脉冲分束器的组合已在 #chem("I2") 上得到演示 [31]。关于这些主题的更多内容，请参见本书中扬-彼得·托尼斯、维兰德·舍尔科普夫和大卫·普里查德的贡献。

斯特恩最初的想法是利用束流偏转测量术作为了解原子和分子内部结构与物理的工具，而原子干涉测量技术已使许多此类测量成为可能。#chem("He2") 的成键性质 [32] 是通过从光栅上的量子反射测得的，因为其他技术对于探测极脆弱的键而言会过于侵入。钠 [33]、锂 [34] 及其他碱金属原子 [35] 的静态极化率已用原子干涉测量测得；长程势性质 [36]、范德瓦耳斯系数 [37]、原子消光波长 [38] 与跃迁矩阵元 [39, 40] 以及表面激发 [41]，也都已通过物质波衍射进行了研究。

== 2　研究“万物波动性”的干涉仪概念

在原子与二聚体工作的基础上，并受激光与纳米技术进展的推动，到 20 世纪末，研究更重物体量子性质已成为可能。

富勒烯 #chem("C60") 是第一个在远场衍射中演示了德布罗意干涉的复杂分子 [42]。富勒烯特别适合束流实验，因为它们热稳定，并且可以在简单的炉中蒸发。由于热源既缺乏横向相干性也缺乏纵向相干性，粒子先被送过一对准直狭缝，以产生所需的横向相干性，然后在周期为 $d = 100 "nm"$ 的纳米加工光栅上衍射。远场衍射图样是单缝与多缝图样的卷积，正如光学教科书中所熟悉的那样，此处的相关波长为 $lambda_("dB") = h / m v$。分子密度图样通过把紧聚焦的绿色激光扫描过分子束来探测，激光引起热电离并产生可计数的离子 [43]。该实验如图 2 所示。初看之下，令人好奇的是，尽管分子被加热到约 900 K，从而激发了许多转动和振动能级，却仍能观察到高对比度干涉。虽然每个分子因其独特的内部状态而彼此可区分，但仍观察到干涉，因为每个粒子与自身干涉，而其振动与转动模式的演化同时沿着干涉仪的每条臂发生。质心运动是唯一相关的自由度——只要与环境耦合能够被抑制。

#figcetz("2", [在维也纳实现的周期 100 nm 纳米机械光栅上的富勒烯衍射 [42, 44]。对于 136 m/s 的中心速度，德布罗意波长为 4 pm，因此小于分子直径的 200 倍。两条宽 10 μm、相距 104 cm 的狭缝制备了照亮光栅若干狭缝所需的横向相干性。], {
  grid(columns: (1.45fr, 1fr), column-gutter: 0.6em, align: bottom,
    canvas({
      import draw: *
      let ink = luma(30)
      let blue = rgb("#1f4e8c")
      let red = rgb("#b04a2f")
      // 诺森池
      line((0.1, 1.5), (0.95, 1.5), (1.15, 1.68), (1.15, 2.12), (0.95, 2.3), (0.1, 2.3), close: true, fill: rgb("#3b4d8c"), stroke: 0.6pt + ink)
      content((0.62, 1.15), text(size: 6.8pt)[诺森池])
      // 第一对狭缝
      line((1.75, 1.25), (1.75, 1.85), stroke: 1.1pt + ink)
      line((1.75, 2.07), (1.75, 2.7), stroke: 1.1pt + ink)
      line((2.75, 1.25), (2.75, 1.85), stroke: 1.1pt + ink)
      line((2.75, 2.07), (2.75, 2.7), stroke: 1.1pt + ink)
      content((2.25, 0.95), text(size: 6.8pt)[相干制备与准直])
      content((2.15, 3.0), text(size: 6pt, align(center)[两条 10 μm 狭缝\ 相距 104 cm]))
      // 入射束（橙色）
      line((1.15, 1.9), (5.2, 2.55), stroke: 1.0pt + rgb("#d2782a"))
      // 富勒烯示意
      circle((2.85, 2.05), radius: 0.16, stroke: 0.5pt + luma(80))
      for k in range(5) {
        line((2.85, 2.05), (2.85 + 0.16 * calc.cos(k * 72deg), 2.05 + 0.16 * calc.sin(k * 72deg)), stroke: 0.35pt + luma(80))
      }
      // 光栅（5 条竖直板）
      for i in range(5) {
        line((3.65 + i * 0.14, 0.98), (3.65 + i * 0.14, 2.82), stroke: 1.2pt + luma(90))
      }
      content((4.35, 0.62), text(size: 6.8pt)[SiN 衍射光栅])
      content((4.35, 0.34), text(size: 6.5pt)[$d = 100 "nm", s = 50 "nm"$])
      // 穿过光栅后的束
      line((4.9, 2.48), (6.5, 2.95), stroke: 1.0pt + rgb("#d2782a"))
      line((4.9, 2.48), (6.6, 2.4), stroke: 0.7pt + rgb("#d2782a"), mark: (end: "stealth"))
      line((4.9, 2.48), (6.55, 3.35), stroke: 0.7pt + rgb("#d2782a"), mark: (end: "stealth"))
      // 扫描激光
      line((5.75, 1.55), (5.75, 3.55), stroke: 1.2pt + rgb("#2e8b57"), mark: (end: "stealth"))
      content((5.45, 3.85), text(size: 6.8pt)[绿色扫描激光])
      // 激光器透镜
      circle((5.75, 3.25), radius: 0.22, fill: luma(230), stroke: 0.6pt + ink)
      content((6.25, 1.45), text(size: 6.8pt)[激光加热与热电离])
      content((6.25, 1.15), text(size: 6.8pt)[离子计数])
      content((0.15, 3.45), text(size: 7pt)[富勒烯束])
    }),
    canvas({
      import draw: *
      let ink = luma(30)
      let blue = rgb("#1f4e8c")
      let red = rgb("#b04a2f")
      // 坐标框
      line((0.7, 0.55), (5.9, 0.55), stroke: 0.6pt + ink)
      line((0.7, 0.55), (0.7, 3.6), stroke: 0.6pt + ink)
      for i in range(-3, 4) {
        let x = 0.7 + (i + 3) / 6 * 5.0
        line((x, 0.55), (x, 0.48), stroke: 0.5pt + ink)
        content((x, 0.28), text(size: 5.8pt)[#(i * 50)])
      }
      for y in (0, 100, 200, 300, 400) {
        let yy = 0.55 + y / 400 * 2.75
        line((0.7, yy), (0.63, yy), stroke: 0.5pt + ink)
        content((0.35, yy), text(size: 5.8pt)[#y])
      }
      content((3.3, 0.02), text(size: 6.5pt)[聚焦激光束位置（μm）])
      content((0.15, 3.75), text(size: 6.5pt)[离子计数])
      content((3.3, 3.35), text(size: 7pt, fill: red)[衍射图样])
      let f(x) = 70 + 290 * calc.exp(-calc.pow(x / 9, 2)) + 130 * (calc.exp(-calc.pow((x - 50) / 9, 2)) + calc.exp(-calc.pow((x + 50) / 9, 2))) + 48 * (calc.exp(-calc.pow((x - 100) / 8, 2)) + calc.exp(-calc.pow((x + 100) / 8, 2))) + 10 * calc.exp(-calc.pow((x - 25) / 5, 2)) + 10 * calc.exp(-calc.pow((x + 25) / 5, 2))
      let X(x) = 0.7 + (x + 150) / 300 * 5.0
      let Y(y) = 0.55 + y / 400 * 2.75
      let pts = ()
      for i in range(-15, 16) {
        let x = i * 10
        pts.push((X(x), Y(f(x))))
        circle((X(x), Y(f(x))), radius: 0.035, fill: blue)
      }
      line(..pts, stroke: 0.45pt + blue)
      // 富勒烯小图标
      circle((1.55, 2.75), radius: 0.25, stroke: 0.5pt + red)
      for k in range(6) {
        line((1.55, 2.75), (1.55 + 0.25 * calc.cos(k * 60deg), 2.75 + 0.25 * calc.sin(k * 60deg)), stroke: 0.35pt + red)
      }
    })
  )
})

揭示分子波粒二象性的一种更直观方式是通过荧光成像。从一个微米尺度的激光发射源出发，分子在纳米机械掩膜上衍射，并沉积在石英载玻片上，在那里通过空间分辨率约 10 nm 的荧光显微镜实时探测 [45]。

质量为 $m approx 1000 "Da"$、以 100–300 m/s 运动的粒子，其德布罗意波长为 $lambda_("dB") approx 10^(-12) "m"$ 量级。典型光栅——无论是纳米机械掩膜还是驻波——的周期为 $d approx 100 "nm"$ 或更大，由此产生约 10 μrad 的衍射角。分辨这样小的角度需要准直以及探测器具有几 μrad 的角分辨率。因此，把质量增加 10 倍，就需要把准直和探测器分辨率提高同样的倍数。

于是，教科书式的远场衍射对于高质量粒子束很快变得不切实际。然而，近场光学提供了可行的解决方案。无透镜光栅自成像现象最早由亨利·福克斯·塔尔博特于 1836 年用光观察到 [46]，后来由恩斯特·劳扩展到不相干源 [47]。

塔尔博特-劳干涉仪（TLI）依赖于这种自成像现象，可以如图 1(b) 所示用两个光栅构成。在对称配置中，两个相同光栅相距塔尔博特长度的整数倍，$L_T = d^2 / lambda_("dB")$，其中 $d$ 是光栅周期。一般而言，近场衍射会在第二个光栅后面的光或物质波束中印上一种复杂图样，称为塔尔博特地毯。在特定距离处（对称情况下正是与 G1–G2 间距相同的距离），图样是第二个光栅的精确自像，即周期为 $d$ 的条纹。可以使用具有相同周期的第三个光栅来探测这个自像：沿横向扫描它，就会在空间积分探测器所探测的通量中产生正弦调制。

TLI 方案对有质量粒子干涉测量有若干优点。与马赫-曾德尔干涉仪等远场方案相比，TLI 对横向相干性的要求较宽松，允许使用准直程度相对较低的分子束。这是因为第一个光栅的每个开口都充当第二个光栅的相干源，而装置的对称性确保从第一个光栅发出的许多干涉仪轨迹在第三个光栅位置同相复合。换句话说，塔尔博特-劳方案在很大程度上受益于多路复用，这正是斯特恩在偏转测量中已经设想过的策略。通量的大幅提高是一项重要资产，尤其是在处理大型（有机）分子时，这些分子通常非常脆弱，难以完整挥发，导致束流强度低。

使用近场干涉仪的另一个原因是它们随粒子质量具有有利的标度关系，正如克劳泽所指出的 [48]。对于给定长度的装置，可分辨的最小德布罗意波长与 $d^2$ 成标度关系，而远场衍射中则与 $d$ 成标度关系。把 $m$ 增加 100 倍——从而使 $lambda_("dB")$ 减小同样的倍数——在近场方案中需要周期 $d$ 小 10 倍的光栅，而在远场中若要观察到相同质量的衍射，光栅周期必须小 100 倍。因此，塔尔博特-劳干涉测量使我们即使使用中等的干涉仪基线和光栅周期，也能进入高质量范围。

在实验室中实现光栅有多种方式，但有一个限制：G1 和 G3 必须是透射掩膜，以分别履行在空间上限制束流和在空间上过滤束流的角色。

纳米加工掩膜可用于多种多样的粒子，因为它们的作用不依赖于任何特定的粒子内部性质或跃迁。富勒烯再次成为维也纳大学三光栅 TLI#footnote[从此以后，TLI 指用三个纳米机械光栅实现的塔尔博特-劳干涉仪。] 中研究的第一个物种 [49]。TLI 装置也被用来观察四苯基卟啉（TPP）和氟代富勒烯 #chem("C60F48") 的波动性质 [50]，并演示分子光刻的前景 [51]。

然而，材料光栅也会对物质波施加强烈依赖于速度（色散）的卡西米尔-波尔德相移，这限制了最大条纹对比度，尤其是对高度可极化、速度慢的分子 [52]。这种粒子-壁相互作用也可能因制造过程中沉积的局部电荷而增强。表面效应可以通过减小光栅厚度部分缓解，但即使达到由单层石墨烯制成的原子级薄衍射光栅这一极限 [53]，仍会留下可观的相移。

光学分束器对分子干涉测量特别有吸引力，因为它们不受表面几何与质量、污染和电荷的影响，而且可以在空间和时间上精确定义。在驻光波上的衍射最初由卡皮察与狄拉克针对布拉格区中的电子提出 [54]。它首次在拉曼-纳斯区中用非共振光学偶极大力相位光栅在原子中实现 [5]#footnote[现代物质波文献常把卡皮察和狄拉克的名字与薄偶极大力相位光栅上的衍射联系在一起，尽管他们最初的想法适用于不可极化的电子在与光场相互作用产生的有质动力势上发生的衍射。]。卡皮察-狄拉克衍射于 2001 年在电子 [55] 和富勒烯 [56] 上都得到演示。

虽然原子的极化率在光学共振附近会变化几个数量级，但对于复杂的温热分子或纳米粒子，它在光学光谱的大部分区域内通常变化不超过 50%。因此，固定波长的光学相位光栅可以作为多种多样粒子的通用相干分束器。然而，这种通用性是有代价的：没有共振增强时，极化率仍然适中，而该过程需要高激光强度。还应选择波长以避免光子吸收和再发射过程，这些过程往往会降低干涉对比度。

光学光栅与近场干涉测量的优点共同促成了这样一种塔尔博特-劳干涉仪的提议：其中心元件 G2 是光学相位光栅（见图 1）[57]。在这个方案即卡皮察-狄拉克塔尔博特-劳干涉仪（KDTLI）中，第一个和最后一个光栅仍是材料掩膜，而中心光栅由薄的驻光波构成，其周期与外层两个光栅的周期匹配。这样的干涉仪已经建成，并成功用于多种质量高达 $10^4 "Da"$ 的复杂分子 [52, 58, 59]。

当卡西米尔-波尔德势变得足够强（对于慢速、高度可极化的分子）以至于粒子被完全偏转到光栅壁而无法通过时，把纳米机械光栅用于 G1 和 G3 终将受到限制。因此，人们提出用驻光波来形成透射光栅。这可以通过光致电离实现：穿过驻光波波腹的粒子被电离并从束流中移除，从而把每个波节留下有效的光栅狭缝 [2]。如果光子能量超过电离能，并且吸收截面足够高，使得每个波腹中能吸收多于一个光子，这一过程效果最好；例如富含色氨酸的肽或低功函数金属团簇就可以满足这些条件。

光学时域物质波干涉仪（OTIMA）是一种使用时域脉冲吸收光学光栅的干涉仪 [60, 61]。由于脉冲源的所有粒子同时与同一光栅脉冲相互作用，与其位置无关，各种色散相移都被消除，其中最显著的是与地球重力加速度有关的相移：$Delta phi prop k g T^2$，其中 $k = 4 pi / lambda_L$ 是光学光栅的波数，$T$ 是脉冲间隔时间。然而，显式依赖速度的相移仍然存在，例如地球自转引起的科里奥利相移，$Delta phi prop k (2 vec(v) times vec(Omega)_E) T^2$。

光致耗尽光栅已在原子干涉测量中得到广泛研究 [62, 63]。对于分子量子光学，我们正在开发能够作用于尽可能广泛粒子的机制。OTIMA 实验中的氟分子（#chem("F2")）光栅激光波长为 $lambda_L = 157.6 "nm"$（7.9 eV）。这足以电离芳香族蒽和咖啡因的范德瓦耳斯团簇 [61, 64] 以及富含色氨酸的多肽 [65]。结合超快解吸技术 [65]，最近在该实验中首次演示了一种天然抗生素多肽——短杆菌肽 A1（Gramicidin A1）的干涉 [66]（见图 3a）。

光致碎裂是另一种可用于实现光学透射光栅的机制，已用六氟苯的范德瓦耳斯团簇得到演示 [64]。一个主要目标是开发带标签生物聚合物的单光子切割，用于未来与蛋白质和 DNA 的干涉实验。切割机制本身最近已用功能化胰岛素成功演示 [68]。

由于 KDTLI 和 OTIMA 的光栅周期已经处于商用高功率激光器的下限，进一步推进高质量量子实验需要增加光栅之间的飞行时间。这可以通过先进的粒子冷却方案或增加干涉仪长度来实现。长基线通用物质波干涉仪（LUMI）是 KDTLI 实验十倍延长的实现。该仪器接受低至 35 fm 的德布罗意波长，并且已经演示了与一个中心质量约 27,000 Da 的分子库的干涉，库中典型分子由近 2000 个原子组成并以 260 m/s 运动 [67]（见图 3b）。这些分子是在巴塞尔大学专为这些干涉实验合成的，如第 3.2 节所述。迄今为止，它们是已演示量子干涉的最重、最复杂的物体。

#figimg("3", "ch24_f03.png", [(a) 抗生素十五肽短杆菌肽 A1 是迄今物质波实验中最复杂的天然生物分子 [66]。(b) 全氟烷基功能化低聚卟啉分子库创造了迄今在物质波干涉中所见最重粒子的当前纪录 [67]。], width: 78%)

LUMI 的设计是模块化的：中心光栅可以在纳米机械光栅和光学相位光栅之间互换。该方案的推广版本，包括光学透射光栅和表面探测，也在理论上得到了研究 [69]。目前的 LUMI 实验兼容原子和复杂分子，目前正在实施的一项升级将使其也能用于大质量金属团簇。在这个意义上，LUMI 是一个真正“通用”的干涉仪，同时也是用于计量研究的强大仪器。

== 3　原子与复杂分子的量子辅助偏转测量

奥托·斯特恩证明了分子束方法能够提高测量原子与分子性质、外力或基本常数的精度。斯特恩-格拉赫实验已成为标准教科书内容，而他的电偏转实验为随后几十年物理学和化学中的广泛研究铺平了道路。

经典束流偏转测量测量的是紧密准直的分子束因与外部场相互作用而产生的位移（见图 1 和式 (1)）[70–74]。位移的大小编码了关于场以及分子与场耦合的信息。束流偏转测量还可用于分离异构体 [72, 75, 76] 或按量子态对分子进行分类 [77]。经典测量的灵敏度由束宽和探测器分辨率决定。束流通量要求通常把束宽限制在 $> 10 "μm"$，而位置灵敏飞行时间质谱仪通常能分辨 $> 50 "μm"$ 的位移 [78]。

这里我们评述一种提高束流偏转测量空间分辨率和通量的方法：量子辅助偏转测量。这项技术特别适合用来向奥托·斯特恩致敬，因为它把束流偏转测量与物质波衍射结合起来，而这两个领域都曾由他帮助开创。结合这些技术可把空间分辨率提高若干数量级，使我们能够分辨纳米而非微米的偏转。

如第 2 节所述，分子在广义塔尔博特-劳干涉仪（例如 TLI、KDTLI、OTIMA、LUMI）中的相干演化表现为印在分子束中的密度条纹。在对称装置中，这些条纹的周期与干涉仪光栅相同，OTIMA 中 $d = 79 "nm"$，KDTLI 和 LUMI 中 $d = 266 "nm"$。在纳米尺度上追踪条纹移动的能力赋予该技术高空间分辨率，从而能够测量用经典束流偏转方法几乎不可能分辨的微小力。类比于式 (1)，沿整个干涉仪横向作用的均匀力引起的条纹移动为

#eqn("2", $s = k frac(K, m) T^2 = k frac(K, m) frac(L^2, v^2)$)

其中 $k = 2 pi / d$，$T$ 是光栅之间的时间（对于 OTIMA 这类脉冲实验），$L$ 是光栅间距。

=== 3.1　量子偏转与经典偏转

在本文描述的物质波偏转测量实验中，对分子施加力，并探测由此产生的干涉条纹相移。考虑均匀电场梯度中的粒子束。根据粒子具有永久电偶极矩还是仅仅可极化，它将被展宽和/或移动。在量子辅助偏转测量中，这对应于对比度降低和条纹图样的偏转，其中条纹提供了具有高空间分辨率的尺子。

塔尔博特-劳偏转测量方案可以与使用马赫-曾德尔干涉测量 [33] 和经典莫尔偏转测量 [79] 的类似实验相比较。这三种方案是同一物理装置的极限情形：分子束穿过三个周期均为 $d$ 的光栅，每个光栅相隔距离 $L$。相关长度尺度是塔尔博特长度 $L_T = d^2 / lambda_("dB")$ 和“孔径塔尔博特长度”$L_a = a^2 / lambda_("dB")$，其中 $a$ 是第一个光栅处束流的宽度。

+ 当光栅间距满足 $L >> L_a$ 时，达到远场（马赫-曾德尔）区。在此极限下，衍射级从 G1 以分明的部分光束出现，被 G2 衍射回来，并由 G3 复合。孤立的部分光束可以与势局部相互作用，从而在干涉图样中引起可测量的相移。这种设置已在最初的原子干涉 [8] 和计量 [33] 实验中实现。
+ 如果光栅间距满足 $L_a / N > L > L_T$，其中 $N$ 是被照亮的栅缝数，那么装置实现塔尔博特-劳干涉仪 [80, 81]，这正是我们的分子干涉实验所处区域。每个分子仍在空间上离域于若干（在某些情况下多达 100 个）光栅周期 [82]。然而，分子束如此之宽、衍射角如此之小，以至于所有这些部分干涉仪彼此重叠。虽然这使人们无法分别寻址各个部分光束，但干涉仪的对称性确保所有部分波都会聚于第三个光栅的位置，从而产生高对比度干涉条纹。可以在干涉仪内施加势梯度，以引起干涉条纹的包络相移。
+ 第三种极限是经典莫尔偏转测量，其中 $L_a, L_T >> L$。在此设置下，源于 G1 的小波演化得不够快，无法相干地覆盖 G2 中的两个狭缝。即使在这个经典区域，灵敏的力传感仍然可能 [79]。这是最接近斯特恩所提出的经典束流多路复用的实现。

在三种不同区域中，只有远场马赫-曾德尔具有良好分离的干涉仪臂，并且它仍保持着最灵敏极化率测量的纪录 [33–35]。在这一区域，还可以探索拓扑与几何相位，例如阿哈罗诺夫-玻姆相位 [83]、阿哈罗诺夫-卡舍相位 [84]、贝里相位 [85] 以及何-麦凯勒-威尔肯斯相位 [86]。

另一方面，TLI 区域在这三种极限中具有最好的质量可扩展性，因此它目前是唯一与大分子量子增强测量兼容的设置。在远场和近场极限（上述 1 和 2）中，对外力的灵敏度取决于所包围的干涉仪面积以及探测到的信噪比。与经典莫尔偏转计相比，TLI 采用更小的光栅周期和/或更长的机器长度，因此对微小条纹位移具有内在更好的灵敏度。

=== 3.2　用于干涉测量的分子：选择、合成与源

==== 3.2.1　一般策略

在所有纳米尺度粒子中，分子因其单分散性而特别适合物质波实验。由于几乎完全相同，它们还表现出非常窄的同位素体质量分布，通常在几个道尔顿以内。多年来，我们探索了多种多样的结构，从市售分子到为特定实验优化性质而定制的模型化合物。实验物理学家与合成化学家之间的合作，使人们能够进入更高质量区域并开发新的衍射机制。

为干涉实验选择分子时需要考虑三个挑战：制备中性粒子束、新型衍射机制以及具有高灵敏度和高分辨率的探测方案。对于不同的分子，可能适用不同的技术；一个研究目标是找到最通用的组合，以处理尽可能大的粒子类别。

虽然从诺森池热蒸发是一种简单的实验技术，但它要求分子的升华温度低于其降解温度，以保证发射出组成和质量已知的单个完整分子。这要求分子设计具有热稳定性且分子间吸引最小。同样具有挑战性的判据是提供足够数量（几克）的这些物质，以在足够长的时间内实现恒定束流，从而能够进行准直和干涉实验。虽然“大规模可得性”的要求限制了合适结构的多样性，但巧妙的设计与合成使我们能够把质量极限推到超过 10 kDa [59]。功能化分子从薄表面上的脉冲激光解吸 [87] 已被证明更经济，并且适用于更大范围的潜在结构。

为了最小化分子间吸引并改善分子的挥发性，在其外围用高度氟化的烷基链进行修饰是一种成功策略。氟原子的强吸电子特性使电子密度局域化并降低电子迁移率。因此，全氟烷基链的修饰增加了目标结构的质量，同时保持极化率和感生偶极相互作用较低；当人们关注“重”粒子时，这是一个特别有吸引力的特点。此外，C-F 键的稳定性优于 C-H 键，而且由于氟是单同位素元素，质谱保持干净。该策略已成功应用于多种模型化合物，从偶氮苯 [88]、卟啉 [58, 89, 90] 和酞菁 [45] 等简单染料，到相互连接的苯亚基 [91]，以及推动衍射实验极限的先进分子库 [59, 67]。

使用含色氨酸三肽的衍生物研究了热肽束的可行性。虽然未受保护的丙氨酸-色氨酸-丙氨酸（Ala-Trp-Ala）在真空紫外后电离质谱（$lambda = 157 "nm"$）中只显示碎片，但在通过乙酰化和酰胺化修饰末端、并对肽酰胺质子进行甲基化以去除内部电荷与氢键供体之后，可以观察到完整的分子离子 [92, 93]。尽管分子质量增加，但在 N 端或两端引入氟烷基链仍显著提高了分子离子的相对强度。当引入氟烷基链并省去 N-甲基化时，获得了碎片最少的最佳结果。甚至更重的肽构建体也可以在飞秒激光解吸下发射并进行真空紫外电离，其中经氟烷基链广泛修饰的 50 个氨基酸 Trp-Lys 构建体质量甚至超过 20 kDa [65]。

分子设计中必须考虑的第二个关键因素是探测方法。在低束流密度下观察中性分子具有挑战性，而无碎片的后续电离通常随分子质量增加而更加困难 [94]。然而，通过分子设计可以大幅改善可探测性。合适的发色团的存在使人们能够通过荧光观察单个分子，从而在远场衍射实验中实现实时单分子成像 [45]。大型富电子 $pi$ 体系对于光致后电离也很有吸引力 [87]。带有色氨酸单元的寡肽尤其适合光致电离质谱，因为吲哚亚基具有高吸收截面；吲哚亚基是所有天然氨基酸中唯一能在 157 nm 处发生单光子电离的基团 [66, 93]。高色氨酸密度甚至允许真空紫外电离质量超过 20 kDa 的肽构建体，从而比此前生物分子的标准超过一个数量级 [65]。通过质谱探测很有吸引力，因为它放宽了对单分散性的要求，从而允许基于分子库的新方法。这些分子集合具有不同数目的相同亚基，质量范围更宽，但质量定义明确且彼此分离良好。

==== 3.2.2　具体例子

富勒烯被用于最早的有机分子衍射实验 [42]，此后也用于许多校准实验。它们的高热稳定性有利于从简单诺森池产生强热束，而且可以通过电子碰撞电离或在强激光场中热电离 [43, 95] 随后进行离子计数来探测。纯富勒烯粉末也容易以散装量获得。将粉末加热到 900 K 可达到约 0.1 hPa 的蒸气压，从而产生速度在 100–200 m/s 范围内的强分子束。

维生素和维生素原，例如 α-生育酚（维生素 E）、β-胡萝卜素（维生素 A 原）、7-脱氢胆固醇（吸收紫外光后转化为维生素 D₃ 原）以及叶绿醌（维生素 K₁），已在 KDTLI 实验中实现了干涉与偏转。这类脆弱生物分子的热升华总是与碎片化竞争。在 500 K 时，束流通常只能维持约 30 分钟。

天然肽在连续热源中不会完整蒸发或升华。然而，如果它们立即被夹带入绝热膨胀的种子气体，就可以通过纳秒 [96] 或飞秒脉冲激光解吸源发射。这最近使 OTIMA 实验中 15 个氨基酸的多肽——短杆菌肽 A 的干涉成为可能。大型肽的脆弱性、复杂肽有限的（光学光栅和后电离质谱所需的）光致电离截面以及载气速度，是短杆菌肽 A 成为迄今物质波实验中最复杂天然肽的原因 [66]（图 3a）。

功能化三肽的热束：肽是非常脆弱的化合物——甚至简单的二肽也几乎无法承受建立分子束实验所需蒸气压的温度。有趣的是，全氟烷基功能化可以促进甚至三肽热束的形成 [97]，其程度使物质波干涉成为可能 [93]（见图 6e）。

大型定制多肽的激光解吸束：氟烷基修饰与超快（飞秒）激光解吸到冷种子气体的结合，使人们能够发射甚至由多达 50 个氨基酸组成的复杂中性肽 [65]。要用 157 nm 单光子电离成功探测完整分子，需要优化肽以实现高达 50% 的色氨酸含量。

修饰生物聚合物的电喷雾：我们最近开始研究一种利用生物偶联技术产生中性生物分子束的新方法。通过用 N-羟基琥珀酰亚胺酯（NHS 酯）对表面氨基进行酰胺化而引入可光切割标签的肽，可以在电喷雾源中容易地挥发和电离。产生的离子可以用电场引导和操控，甚至可以在缓冲气体中冷却。随后可以通过在强脉冲激光场中选择性光切割标签来实现中和。这一机制已在多种肽 [98] 甚至人胰岛素 [68] 上得到演示。

分子库已被开发并优化用于高质量干涉测量。其概念如图 6f 所示。合成了一种暴露许多五氟苯基、易于电离的卟啉结构作为纯化合物。在随后的芳香亲核取代反应中，氟原子被高度氟化的烷基硫醇链取代。由于每个反应恰好用一个氟化烷基硫醇链替换一个氟原子，因此产生了一个完整的分子库，其质量精确已知，彼此相差 $(M("氟化烷基硫醇链") - M("FH"))$ 的值。电子碰撞电离质谱（EI-QMS）允许选择性探测特定的质量范围。

近场干涉测量甚至能容忍超过 $Delta m / m approx 10%$ 的质量分布，而且异构体和同位素都不会损害实验。每个分子构成自己的德布罗意波，只要电磁性质相似，干涉条纹就会出现在相同位置。这样的分子库首先围绕一个带有 20 个可取代氟原子的四(五氟苯基)卟啉建立 [89]（见图 6f），并成功用于 KDTLI 干涉测量 [59]。具有 60 个可取代氟原子的树枝状卟啉结构提供了更大的分子库，使我们能够在 LUMI 中把质量纪录推到超过 25 kDa [67]（见图 3b）。

=== 3.3　分子干涉实验

在量子辅助测量中已经探测了许多分子性质。这里我们仅限于维也纳大学进行的实验。它们都依赖于广义塔尔博特-劳干涉仪中干涉对比度和条纹偏转的测量。实验结果分为四类：电子性质、磁性质、光学性质以及惯性力测量，总结于表 1。

#tabcap("1", [在维也纳进行的量子辅助偏转实验列表，按测量类型（电、磁、光和惯性）分类。给出了所测量的粒子性质、进行实验的干涉仪以及所用粒子类型。])

#booktable(
  columns: (1.55fr, 1.25fr, 1.55fr),
  table.header([*性质*], [*干涉仪*], [*粒子*]),
  table.cell(colspan: 3)[*电子性质*],
  [静态极化率（\*包括动态电偶极矩）], [TLI、LUMI], [#chem("C60")、#chem("C70") [101, 102]],
  [], [KDTLI], [全氟烷基化偶氮苯\* [88]],
  [], [KDTLI], [β-胡萝卜素\*、维生素 E 和 K\* [103]],
  [], [LUMI], [全氟烷基化三肽\* [93]],
  [永久偶极矩], [KDTLI], [Fe-TPP-Cl [104]],
  [碎片分析], [KDTLI], [全氟烷基化钯配合物及碎片 [105]],
  [构造异构体], [KDTLI], [#chem("C49H16F52") [91]],
  table.cell(colspan: 3)[*磁性质*],
  [抗磁化率（原子）], [LUMI], [钡和锶 [82]],
  [抗磁化率（分子）], [LUMI], [蒽和金刚烷 [106]],
  table.cell(colspan: 3)[*光学性质*],
  [光学极化率], [KDTLI], [#chem("C60")、#chem("C70") [107]],
  [], [KDTLI], [#chem("C60")、#chem("C70")、#chem("C60F36")、#chem("C60F48") [108]],
  [], [KDTLI], [β-胡萝卜素、维生素 E 和 K [103]],
  [吸收截面], [KDTLI，光栅相互作用], [#chem("C60")、#chem("C70")、#chem("C60F36")、#chem("C60F48") [108, 109]],
  [], [KDTLI，反冲光谱], [#chem("C60") [110]],
  [构象异构体选择（提议）], [远场，偶极相位光栅衍射], [苯乙胺 [111]],
  [光谱技术（提议）], [OTIMA，通过反冲与耗尽], [\[112\]],
  table.cell(colspan: 3)[*惯性力*],
  [重力/弱等效原理], [OTIMA], [TPP 及其衍生物 [113]],
  [重力-科里奥利补偿], [LUMI], [#chem("C60") [114]],
)

==== 3.3.1　电子性质

电偏转实验需要一个提供均匀力场的电极。对可极化粒子（无永久偶极矩）的横向力于是由下式给出

#eqn("3", $F_x = - nabla U_("ind") = - nabla frac(1, 2) vec(d)_("ind") dot vec(E) = alpha_0 (E dot nabla) E_x.$)

这里我们包括热诱导偶极矩 $d_("ind") = alpha_0 E$ 的可能性。因子 $1 / 2$ 来自场诱导偶极矩所做的功，而 $x$ 是同时垂直于分子束和光栅条的方向。式 (3) 表明，满足 $(vec(E) dot nabla) E_x = "const."$ 的场给出与粒子静态极化率 $alpha_0$ 成正比的恒定横向力。人们设计并制造了具有定制几何形状的电极来提供这样的力，如文献 [99] 所述（见图 4a）。

#figimg("4", "ch24_f04.svg", [我们 TLI、KDTLI 和 LUMI 实验中的偏转器。(a) 用于测量极化率和感生偶极矩的均匀 $(vec(E) dot nabla) E_x$ 场 [99]。(b) 具有均匀 $(vec(B) dot nabla) B_x$ 的改进型哈尔巴赫阵列，用于在 LUMI 中测量磁化率 [100]。(c) 具有均匀 $nabla B_x$ 的反亥姆霍兹线圈，用于在 LUMI 中探测永久磁矩（图像：S. Pedalino）。], width: 84%)

#figimg("5", "ch24_f05.png", [(a) LUMI 实验中 #chem("C60") 的电偏转。(b) 条纹移动显示，对于一组选定的不同分子束速度，其随电极电压呈预期的二次方依赖关系。], width: 78%)

*静态极化率*：塔尔博特-劳干涉测量中的首批极化率测量是用富勒烯进行的 [101]。这些测量在 LUMI 实验中以改进的精度和准确度重复进行 [102]。在这里，我们利用了用原子铯原位校准装置的能力；原子铯的极化率已用马赫-曾德尔干涉测量精确测量 [35, 115]（见图 5）。若要把精度进一步提高到远优于 1%，只有对内部状态控制更好的冷分子才有意义。

构造异构体具有相同的化学组成和质量，但几何结构与电子性质不同（见图 6c）。我们考虑两种专门合成的异构体，它们的磁化率相差超过 20%，因为图 6c 左侧的分子具有广泛离域的电子体系，而右侧分子中的电子离域则被限制在苯环上。这在 KDTLI 偏转测量中可以很容易地区分 [91]。

*动态偶极矩*：富勒烯是刚性、各向同性的物体，可以用标量静态极化率 $alpha_0$ 很好地刻画；而像全氟烷基功能化偶氮苯 [88] 这样的柔性分子则不然（见图 6a）。在 500 K 的源温度下，这些分子在皮秒时间尺度上经历快速的构象变化，这些变化使静态和光学极化率几乎保持不变，但可能使瞬时电偶极矩 $d_e$ 变化多达 300%。这按照下式对净电子磁化率作出贡献：

#eqn("4", $chi_("elec") = alpha_0 + frac(chevron.l d_e^2 chevron.r_T, 3 k_B T),$)

其中第二项来自偶极矩的热平均值 [116]。在本文描述的电偏转测量实验中，测量的是总磁化率；借助从头算分子动力学模拟，可以分离出静态极化率与热平均感生偶极矩的相对贡献 [88, 103]。有趣的是，主要关心中心运动的德布罗意干涉测量，仍然可以通过快速构象变化对分子在电场中响应的影响，揭示这些变化的作用。预计分子序列异构体将表现出不同的动态偶极矩，并可在信噪比良好的实验中加以分离 [117]。

#figimg("6", "ch24_f06.svg", [干涉辅助偏转测量被用来阐明：(a) 功能化偶氮苯的动态偶极矩 [88]；(b) 钯催化剂前体的碎片化 [105]；(c) 构造异构体中的电子离域 [91]；(d) 卟啉衍生物中的永久电偶极矩 [104]；(e) 为分子束形成和探测同时优化的三肽 [93]；(f) 通过用高度氟化烷基链随机取代氟原子而产生的、分子量定义明确的分子库 [89]。], width: 62%)

*永久偶极矩*：具有永久电偶极矩的分子，其条纹图样会经历依赖于分子取向的移动。由于大多数束源发射的分子具有随机初始取向，且处于热激发转动状态的混合中，每个分子在电场中翻滚时因其取向不同而经历不同的移动。因此，具有永久电偶极矩的分子表现出降低的干涉对比度，这可用于把它们与没有永久矩的可极化粒子区分开来。这一点已用卟啉衍生物 Fe-TPP 和 Fe-TPP-Cl 得到演示（见图 6d）；二者仅相差一个氯原子和一个 $2.7 "D"$ 的偶极矩。测量条纹偏转随电极电压的变化表明，两种化合物具有相似的极化率，而测量干涉对比度则揭示出极性化合物的对比度衰减快得多 [104]。

==== 3.3.2　磁性质

磁偏转比电偏转更能体现奥托·斯特恩对实验物理学格局的巨大影响，并引发了许多斯特恩-格拉赫型束流实验 [118–120]。然而，直到最近，才在分子干涉测量中进行了类似实验。

量子辅助磁偏转测量的概念设计与电偏转相同。这里我们旨在测量粒子在均匀力作用下的磁化率，该力通过专门设计的永磁体哈尔巴赫阵列引入 [100]，如图 4b 所示。磁体可以移入和移出分子束，从而使我们能够进行相对于无场情况的差分相位测量。

类比于电偏转，我们需要一个满足

#eqn("5", $(vec(B) dot nabla) B_x = "const."$)

的区域，使得没有永久磁矩的磁化粒子经历均匀横向力。具有永久磁矩的物种，即顺磁粒子，会表现出降低的干涉对比度，这就是为什么该技术最适合测量抗磁偏转或二阶顺磁贡献（与温度无关的顺磁性 [116]）。

#figimg("7", "ch24_f07.png", [在 LUMI 实验中，我们进行了首批测量原子和分子抗磁化率的束流偏转实验。在首次演示 [82] 中，碱土金属原子钡和锶被用于 TLI 方案。这里既可以看到锶的偶数同位素（#super[86]Sr 和 #super[88]Sr）的抗磁偏转，也可以看到 #super[87]Sr 的干涉条纹被完全洗掉；后者由于一个未配对核自旋而具有很小的永久磁矩。参考数据以蓝色显示，偏转数据以红色显示。], width: 78%)

在文献 [100] 所述磁偏转器上的首批测量是在 LUMI 实验中进行的，利用长干涉仪基线观察碱土金属原子钡和锶热束的微小抗磁偏转 [82]。测得的磁化率与计算值吻合良好，代表了对孤立粒子基态抗磁性的首次直接测量。通过证明钡和锶的奇数同位素（含有一个未配对核自旋）干涉对比度完全丧失，进一步说明了该方法的灵敏度，表明即使只有核磁子量级的永久矩，也足以使干涉条纹完全退相干。

这项工作最近扩展到了分子 [106]；由于与转动状态的耦合以及分子束中的取向效应，分子情况比原子更复杂。在这项工作中，我们测量了平面芳香分子蒽和四面体对称分子金刚烷的抗磁偏转。我们观察到金刚烷符合预言的各向同性平均磁化率，但蒽的值却大得惊人，这与平面分子在超声膨胀中呈侧立取向排列相符。这种排列导致蒽在穿过偏转区域时，宽面取向被过度代表。由于蒽的芳香性，其分子平面的磁化率张量分量明显大于其他取向，从而导致观测到的偏转大于各向同性值。

与电偏转实验的差异显然在于存在非零磁矩，例如存在未配对核自旋或电子自旋时。在这种情况下，正如具有开创性的斯特恩-格拉赫实验一样，磁矩的量子化在粒子于磁场中的行为中起作用。当暴露于 $(vec(B) dot nabla) B_x$ 场时，不同的投影将向不同方向偏转，除非在干涉仪中选定并保持一个自旋态，否则会导致干涉对比度降低（见图 7）。然而，恒定的 $nabla B_x$ 场（使得永久矩所受的力在整个束流中均匀）可以在磁子能级移动光栅周期整数倍时导致干涉可见度复现。这已在 LUMI 实验中用反亥姆霍兹线圈（如图 4c 所示）在原子铯中观察到 [121]，而观察三线态激发富勒烯中该效应的实验正在进行。

==== 3.3.3　光学性质

利用量子辅助测量可以提取分子的若干光学性质。这可以通过类比前述偏转测量实验，在干涉仪中引入附加激光并进行反冲光谱来实现，如文献 [122] 所提议。文献 [110] 在 KDTLI 实验中用该技术演示了稀薄 #chem("C70") 富勒烯束绝对吸收截面的提取。

探测光学性质的另一种方法是利用在带光学光栅的干涉仪方案中总会发生的物质-光相互作用。由于 KDTLI 实验中获得的对比度取决于分子在光栅波长处的交流极化率，因此这可作为光学极化率的测量，正如文献 [107, 108] 所做的那样。

KDTLI 方案对光学极化率的灵敏度还可用于研究分子碎片化 [105]。通过测量干涉对比度随光学光栅功率的变化，提取了钯催化剂 #chem("C96H48C12F102P2Pd") 某一碎片的光学极化率。将测得的极化率与完整粒子及碎片的极化率相比较，可以确定分子是在源中就已经碎片化，还是仅在探测过程中、穿过干涉仪之后才碎片化。经典束流偏转测量无法区分碎片化的来源，因为偏转只取决于极化率与质量之比，而母体分子及其碎片的这一比值几乎相同。在这里，由于第二个光栅印上的相位只取决于光学极化率，因此可以确定分子是在源中而非探测器中碎片化的。

测量光学极化率也有助于估计分子的静态极化率，因为对于富勒烯和许多其他大型有机分子，我们发现静态极化率与光学极化率的近似程度在百分之几十以内。这与以下观察一致：这一复杂度类别中大多数分子的光学跃迁宽度为 30–50 nm。

人们还提出了若干其他方法来利用分子衍射对光学相互作用的灵敏依赖。在 OTIMA 实验背景下提出了若干光谱学方案，包括多光子反冲与极化率光谱 [112]。在远场衍射实验中，近共振紫外光学光栅有可能用于高效分选构象异构体 [111]。也有人提出利用光学螺旋度条纹来产生可区分手性对映体的衍射光栅 [123]。

==== 3.3.4　惯性力

干涉仪长期以来一直被用作惯性传感器，从用光的萨尼亚克环路干涉仪到用原子干涉仪制造的灵敏重力与重力梯度传感器。分子干涉仪由于信噪比相对较差、包围面积较小，在灵敏度上无法竞争，但它们仍然对这些效应敏感。文献 [114] 中，富勒烯因科里奥利效应和重力产生的竞争相移被绘制为不同干涉仪装置滚转角度下速度的函数（见图 8）。分子干涉测量还使弱等效原理测量能够覆盖比原子干涉实验更广泛的物种、内部能量和性质。这在 OTIMA 实验中通过比较四苯基卟啉不同同位素体的重力相移得到了演示 [113]。

#figimg("8", "ch24_f08.svg", [时间分辨干涉扫描显示了重力相移与科里奥利相移的竞争效应随干涉仪滚转角的变化。在最左侧，重力造成大的剪切；在最右侧，光栅几乎与重力对齐，剪切由科里奥利力造成。文献 [114] 中利用这两种相移被动地相互补偿，但类似技术也可用于直接测量重力相位或萨尼亚克相位。], width: 84%)

== 4　展望

分子干涉测量与偏转测量受到奥托·斯特恩 100 年前开始的工作的启发。此后该领域的大部分研究都可以看作是对奥托·斯特恩思想的一个非常扩展的脚注。然而，我们仍预见到未来多年激动人心的研究：尝试把物质波干涉测量推向越来越高的质量和复杂度，并进一步探索与化学、生物学以及经典世界的接口。

奥托·斯特恩在他的多篇著作中都提到制备分子束的独特挑战。正是在这里，量子光学与化学找到了非常富有成果的交汇点，我们仍然期待令人兴奋的发展：按照量子光学的需要定制分子，以及利用量子光学获取关于分子的信息，是一个前景广阔的新研究领域。

#notebox[
#set text(size: 9.6pt)
*致谢*　我们感谢欧洲研究理事会（项目编号 320694）、奥地利科学基金（FWFP-30176、P-32543-N）、瑞士国家基金（项目编号 200020159730）、SNI 博士生院（P1403）的资助，以及多年来为各种分子干涉仪和分子科学干涉仪应用作出贡献的许多硕士生、博士生和博士后研究员的不懈努力。
]

== 参考文献

#refs[
#ref(1, [O. Stern, Zeitschrift für Physik 39, 751–763 (1926)])
#ref(2, [E. Reiger, L. Hackermüller, M. Berninger, M. Arndt, Opt. Commun. 264(2), 326 (2006)])
#ref(3, [C. Davisson, L.H. Germer, Phys. Rev. 30, 705 (1927)])
#ref(4, [I. Estermann, O. Stern, Z. Phys. 61, 95 (1930)])
#ref(5, [P.E. Moskowitz, P.L. Gould, S.R. Atlas, D.E. Pritchard, Phys. Rev. Lett. 51, 370 (1983)])
#ref(6, [P.L. Gould, G.A. Ruff, D.E. Pritchard, Phys. Rev. Lett. 56, 827 (1986)])
#ref(7, [D.W. Keith, M.L. Schattenburg, H.I. Smith, D.E. Pritchard, Phys. Rev. Lett. 61, 1580 (1988)])
#ref(8, [D.W. Keith, C.R. Ekstrom, Q.A. Turchette, D.E. Pritchard, Phys. Rev. Lett. 66(21), 2693 (1991)])
#ref(9, [C.J. Bordé, Phys. Lett. A 140, 10 (1989)])
#ref(10, [C.J. Bordé, S. Avrillier, A. Van Lerberghe, C. Salomon, D. Bassi, G. Scoles, J. Phys. Coll. 42(C8), 15 (1981)])
#ref(11, [M. Kasevich, D.S. Weiss, E. Riis, K. Moler, S. Kasapi, S. Chu, Phys. Rev. Lett. 66, 2297 (1991)])
#ref(12, [A. Peters, K. Yeow-Chung, S. Chu, Nature 400, 849 (1999)])
#ref(13, [G. Lamporesi, A. Bertoldi, L. Cacciapuoti, M. Prevedelli, G. Tino, Phys. Rev. Lett. 100, 5 (2008)])
#ref(14, [P. Asenbaum, C. Overstreet, M. Kim, J. Curti, M.A. Kasevich, arXiv:2005.11624v1 (2020)])
#ref(15, [R.H. Parker, C. Yu, W. Zhong, B. Estey, H. Müller, Science 360(6385), 191 (2018)])
#ref(16, [I. Dutta, D. Savoie, B. Fang, B. Venon, C.L. Garrido Alzar, R. Geiger, A. Landragin, Phys. Rev. Lett. 116(18), 183003 (2016)])
#ref(17, [D. Savoie, M. Altorio, B. Fang, L.A. Sidorenkov, R. Geiger, A. Landragin, Sci. Adv. 4, 7948 (2018)])
#ref(18, [W. Chaibi, R. Geiger, B. Canuel, A. Bertoldi, A. Landragin, P. Bouyer, Phys. Rev. D 93(2), 021101 (2016)])
#ref(19, [Y.A. El-Neaj, C. Alpigiani, S. Amairi-Pyka, H. Araújo, A. Balaž, A. Bassi, L. Bathe-Peters, B. Battelier, A. Belić, E. Bentine, J. Bernabeu, A. Bertoldi, R. Bingham, D. Blas, V. Bolpasi, K. Bongs, S. Bose, P. Bouyer, T. Bowcock, W. Bowden, O. Buchmueller, C. Burrage, X. Calmet, B. Canuel, L.I. Caramete, A. Carroll, G. Cella, V. Charmandaris, S. Chattopadhyay, X. Chen, M.L. Chiofalo, J. Coleman, J. Cotter, Y. Cui, A. Derevianko, A. De Roeck, G.S. Djordjevic, P. Dornan, M. Doser, I. Drougkakis, J. Dunningham, I. Dutan, S. Easo, G. Elertas, J. Ellis, M. El Sawy, F. Fassi, D. Felea, C.H. Feng, R. Flack, C. Foot, I. Fuentes, N. Gaaloul, A. Gauguet, R. Geiger, V. Gibson, G. Giudice, J. Goldwin, O. Grachov, P.W. Graham, D. Grasso, M. van der Grinten, M. Gündogan, M.G. Haehnelt, T. Harte, A. Hees, R. Hobson, J. Hogan, B. Holst, M. Holynski, M. Kasevich, B.J. Kavanagh, W. von Klitzing, T. Kovachy, B. Krikler, M. Krutzik, M. Lewicki, Y.H. Lien, M. Liu, G.G. Luciano, A. Magnon, M.A. Mahmoud, S. Malik, C. McCabe, J. Mitchell, J. Pahl, D. Pal, S. Pandey, D. Papazoglou, M. Paternostro, B. Penning, A. Peters, M. Prevedelli, V. Puthiya-Veettil, J. Quenby, E. Rasel, S. Ravenhall, J. Ringwood, A. Roura, D. Sabulsky et al., EPJ Quant. Technol. 7, 1 (2020)])
#ref(20, [C. Burrage, E.J. Copeland, E.A. Hinds, J. Cosmol. Astroparticle Phys. 2015(03), 042 (2015)])
#ref(21, [P. Hamilton, M. Jaffe, P. Haslinger, Q. Simmons, H. Müller, J.T. Khoury, Science 349, 849 (2015)])
#ref(22, [P.R. Berman, B. Dubetsky, Phys. Rev. A 59, 2269 (1999)])
#ref(23, [A.D. Cronin, J. Schmiedmayer, D.E. Pritchard, Rev. Mod. Phys. 81(3), 1051 (2009)])
#ref(24, [G. Tino, M. Kasevich, Atom interferometry, in Proceedings of the International School of Physics “Enrico Fermi”, vol. 188 (IOS, Varenna, 2014)])
#ref(25, [M.H. Anderson, J.R. Ensher, M.R. Matthews, C.E. Wieman, E.A. Cornell, Science 269, 198 (1995)])
#ref(26, [K.B. Davis, M.O. Mewes, M.R. Andrews, N.J. van Druten, D.S. Durfee, D.M. Kurn, W. Ketterle, Phys. Rev. Lett. 75, 3969 (1995)])
#ref(27, [J. Herbig, T. Kraemer, M. Mark, T. Weber, C. Chin, H.C. Nagerl, R. Grimm, Science 301, 1510 (2003)])
#ref(28, [C. Kohstall, S. Riedl, E.R. Sánchez Guajardo, L.A. Sidorenkov, J. Hecker Denschlag, R. Grimm, New. J. Phys. 13(6), 065027 (2011)])
#ref(29, [W. Schöllkopf, J.P. Toennies, Science 266, 1345 (1994)])
#ref(30, [M.S. Chapman, T.D. Hammond, A. Lenef, J. Schmiedmayer, R.A. Rubenstein, E. Smith, D.E. Pritchard, Phys. Rev. Lett. 75, 3783 (1995)])
#ref(31, [C. Bordé, N. Courtier, F.D. Burck, A. Goncharov, M. Gorlicki, Phys. Lett. A 188, 187 (1994)])
#ref(32, [B.S. Zhao, G. Meijer, W. Schoellkopf, Science 331(6019), 892 (2011)])
#ref(33, [C. Ekstrom, J. Schmiedmayer, M. Chapman, T. Hammond, D. Pritchard, Phys. Rev. A 51(5), 3883 (1995)])
#ref(34, [A. Miffre, M. Jacquey, M. Büchner, G. Trenec, J. Vigue, Phys. Rev. A 73, 011603(R) (2006)])
#ref(35, [M.D. Gregoire, I. Hromada, W.F. Holmgren, R. Trubko, A.D. Cronin, Phys. Rev. A 92, 5 (2015)])
#ref(36, [J. Schmiedmayer, M. Chapman, C. Ekstrom, T. Hammond, S. Wehinger, D. Pritchard, Phys. Rev. Lett. 74(7), 1043 (1995)])
#ref(37, [V.P.A. Lonij, Atom optics, core electrons, and the van der Waals potential. Thesis (2011)])
#ref(38, [R. Trubko, J. Greenberg, M.T.S. Germaine, M.D. Gregoire, W.F. Holmgren, I. Hromada, A.D. Cronin, Phys. Rev. Lett. 114, 14 (2015)])
#ref(39, [A. Fallon, C. Sackett, Atoms 4, 2 (2016)])
#ref(40, [C. Lisdat, M. Frank, H. Knöckel, M.L. Almazor, E. Tiemann, Eur. Phys. J. D 12, 235 (2000)])
#ref(41, [P. Rousseau, H. Khemliche, A.G. Borisov, P. Roncin, Phys. Rev. Lett. 98, 1 (2007)])
#ref(42, [M. Arndt, O. Nairz, J. Voss-Andreae, C. Keller, G. van der Zouw, A. Zeilinger, Nature 401, 680 (1999)])
#ref(43, [D. Ding, J. Huang, R. Compton, C. Klots, R. Haufler, Phys. Rev. Lett. 73(8), 1084 (1994)])
#ref(44, [O. Nairz, M. Arndt, A. Zeilinger, Am. J. Phys. 71(4), 319 (2003)])
#ref(45, [T. Juffmann, A. Milic, M. Müllneritsch, P. Asenbaum, A. Tsukernik, J. Tüxen, M. Mayor, O. Cheshnovsky, M. Arndt, Nature Nanotech. 7, 297 (2012)])
#ref(46, [W.H.F. Talbot, Philos. Mag. 9, 401 (1836)])
#ref(47, [E. Lau, Ann. Phys. 6, 417 (1948)])
#ref(48, [J. Clauser, De Broglie-Wave Interference of Small Rocks and Live Viruses (Kluwer Academic, 1997), pp. 1–11])
#ref(49, [B. Brezger, L. Hackermüller, S. Uttenthaler, J. Petschinka, M. Arndt, A. Zeilinger, Phys. Rev. Lett. 88, 100404 (2002)])
#ref(50, [L. Hackermüller, S. Uttenthaler, K. Hornberger, E. Reiger, B. Brezger, A. Zeilinger, M. Arndt, Phys. Rev. Lett. 91(9), 090408 (2003)])
#ref(51, [T. Juffmann, S. Truppe, P. Geyer, A.G. Major, S. Deachapunya, H. Ulbricht, M. Arndt, Phys. Rev. Lett. 103, 26 (2009)])
#ref(52, [S. Gerlich, L. Hackermüller, K. Hornberger, A. Stibor, H. Ulbricht, M. Gring, F. Goldfarb, T. Savas, M. Müri, M. Mayor, M. Arndt, Nat. Phys. 3(10), 711 (2007)])
#ref(53, [C. Brand, M. Sclafani, C. Knobloch, Y. Lilach, T. Juffmann, J. Kotakoski, C. Mangler, A. Winter, A. Turchanin, J. Meyer, O. Cheshnovsky, M. Arndt, Nat. Nanotechnol. 10, 845 (2015)])
#ref(54, [P.L. Kapitza, P.A.M. Dirac, Proc. Camb. Philos. Soc. 29, 297 (1933)])
#ref(55, [D.L. Freimund, K. Aflatooni, H. Batelaan, Nature 413, 142 (2001)])
#ref(56, [O. Nairz, B. Brezger, M. Arndt, A. Zeilinger, Phys. Rev. Lett. 87, 160401 (2001)])
#ref(57, [B. Brezger, M. Arndt, A. Zeilinger, J. Opt. B. 5, 82 (2003)])
#ref(58, [S. Gerlich, S. Eibenberger, M. Tomandl, S. Nimmrichter, K. Hornberger, P. Fagan, J. Tüxen, M. Mayor, M. Arndt, Nat. Commun. 2, 263 (2011)])
#ref(59, [S. Eibenberger, S. Gerlich, M. Arndt, M. Mayor, J. Tüxen, Phys. Chem. Chem. Phys. 15, 14696 (2013)])
#ref(60, [S. Nimmrichter, K. Hornberger, P. Haslinger, M. Arndt, Phys. Rev. A 83, 043621 (2011)])
#ref(61, [P. Haslinger, N. Dörre, P. Geyer, J. Rodewald, S. Nimmrichter, M. Arndt, Nat. Phys. 9, 144–148 (2013)])
#ref(62, [R. Abfalterer, S. Bernet, C. Keller, M. Oberthaler, J. Schmiedmayer, A. Zeilinger, Act. Phys. Slov. 47(3/4), 165 (1997)])
#ref(63, [S. Fray, C.A. Diez, T.W. Hänsch, M. Weitz, Phys. Rev. Lett. 93, 24 (2004)])
#ref(64, [N. Dörre, J. Rodewald, P. Geyer, B. von Issendorff, P. Haslinger, M. Arndt, Phys. Rev. Lett. 113, 233001 (2014)])
#ref(65, [J. Schätti, P. Rieser, U. Sezer, G. Richter, P. Geyer, G.G. Rondina, D. Häussinger, M. Mayor, A. Shayeghi, V. Köhler, M. Arndt, Commun. Chem. 1(1), 93 (2018)])
#ref(66, [A. Shayeghi, P. Rieser, G. Richter, U. Sezer, J. Rodewald, P. Geyer, T. Martinez, M. Arndt, Nat. Commun. 11, 144 (2020)])
#ref(67, [Y.Y. Fein, P. Geyer, P. Zwick, F. Kiałka, S. Pedalino, M. Mayor, S. Gerlich, M. Arndt, Nat. Phys. (2019)])
#ref(68, [J. Schätti, M. Kriegleder, M. Debiossac, M. Kerschbaum, P. Geyer, M. Mayor, M. Arndt, V. Köhler, Chem. Commun. (Camb) 55(83), 12507 (2019)])
#ref(69, [F. Kiałka, B. Stickler, K. Hornberger, Y.Y. Fein, P. Geyer, L. Mairhofer, S. Gerlich, M. Arndt, Physica Scripta (2018)])
#ref(70, [R. Schäfer, S. Schlecht, J. Woenckhaus, J.A. Becker, Phys. Rev. Lett. 76(3), 471 (1996)])
#ref(71, [K. Bonin, V. Kresin, Electric-Dipole Polarizabilities of Atoms, Molecules and Clusters (World Scientific, 1997)])
#ref(72, [R. Antoine, I. Compagnon, D. Rayane, M. Broyer, P. Dugourd, N. Sommerer, M. Rossignol, D. Pippen, F.C. Hagemeister, M.F. Jarrold, Anal. Chem. 75, 5512 (2003)])
#ref(73, [W.A. de Heer, V.V. Kresin, Electric and Magnetic Dipole Moments of Free Nanoclusters (CRC Press, 2011), pp. 10/1–13])
#ref(74, [T.M. Fuchs, R. Schäfer, Phys. Rev. A 98, 6 (2018)])
#ref(75, [F. Filsinger, J. Kupper, G. Meijer, J.L. Hansen, J. Maurer, J.H. Nielsen, L. Holmegaard, H. Stapelfeldt, Angew Chem. Int. Ed. Engl. 48(37), 6900 (2009)])
#ref(76, [Y.P. Chang, K. Dlugolecki, J. Küpper, D. Rösch, D. Wild, S. Willitsch, Science 342(6154), 98 (2013)])
#ref(77, [E. Gershnabel, M. Shapiro, I. Averbukh, J. Chem. Phys. 135(19), 194310 (2011)])
#ref(78, [M. Abd El Rahim, R. Antoine, L. Arnaud, M. Barbaire, M. Broyer, C. Clavier, I. Compagnon, P. Dugourd, J. Maurelli, D. Rayane, Rev. Sci. Instrum. 75(12), 5221 (2004)])
#ref(79, [M.K. Oberthaler, S. Bernet, E.M. Rasel, J. Schmiedmayer, A. Zeilinger, Phys. Rev. A 54, 3165 (1996)])
#ref(80, [J.F. Clauser, S. Li, Phys. Rev. A 49, R2213 (1994)])
#ref(81, [K. Hornberger, S. Gerlich, P. Haslinger, S. Nimmrichter, M. Arndt, Rev. Mod. Phys. 84, 157 (2012)])
#ref(82, [Y.Y. Fein, A. Shayeghi, L. Mairhofer, F. Kiałka, P. Rieser, P. Geyer, S. Gerlich, M. Arndt, Phys. Rev. X 10, 011014 (2020)])
#ref(83, [M.A. Bouchiat, C. Bouchiat, Phys. Rev. A 83, 5 (2011)])
#ref(84, [K. Zeiske, G. Zinner, F. Riehle, J. Helmcke, Appl. Phys. B 60, 205 (1995)])
#ref(85, [E. Cohen, H. Larocque, F. Bouchard, F. Nejadsattari, Y. Gefen, E. Karimi, Nat. Rev. Phys. 1(7), 437 (2019)])
#ref(86, [S. Lepoutre, A. Gauguet, M. Büchner, J. Vigué, Phys. Rev. A 88, 4 (2013)])
#ref(87, [U. Sezer, L. Wörner, J. Horak, L. Felix, J. Tüxen, C. Götz, A. Vaziri, M. Mayor, M. Arndt, Anal. Chem. 87, 5614–5619 (2015)])
#ref(88, [M. Gring, S. Gerlich, S. Eibenberger, S. Nimmrichter, T. Berrada, M. Arndt, H. Ulbricht, K. Hornberger, M. Müri, M. Mayor, M. Böckmann, N.L. Doltsinis, Phys. Rev. A 81, 031604(R) (2010)])
#ref(89, [J. Tüxen, S. Eibenberger, S. Gerlich, M. Arndt, M. Mayor, Eur. J. Organ. Chem. (25), 4823 (2011)])
#ref(90, [P. Schmid, F. Stöhr, M. Arndt, J. Tüxen, M. Mayor, J. Am. Soc. Mass Spectrom. 24(4), 602 (2013)])
#ref(91, [J. Tüxen, S. Gerlich, S. Eibenberger, M. Arndt, M. Mayor, Chem. Commun. 46(23), 4145 (2010)])
#ref(92, [B.C. Das, S.D. Gero, E. Lederer, Biochem. Biophys. Res. Commun. 29(2), 211 (1967)])
#ref(93, [J. Schätti, V. Köhler, M. Mayor, Y.Y. Fein, P. Geyer, L. Mairhofer, S. Gerlich, M. Arndt, J. Mass Spectrom. 55(6), e4514 (2020). E4514 JMS-19-0196.R2])
#ref(94, [A. Akhmetov, J.F. Moore, G.L. Gasper, P.J. Koin, L. Hanley, J. Mass Spectrom. 45(2), 137 (2010)])
#ref(95, [O. Nairz, M. Arndt, A. Zeilinger, J. Modern Opt. 47(14–15), 2811 (2000)])
#ref(96, [M. Marksteiner, P. Haslinger, M. Sclafani, H. Ulbricht, M. Arndt, J. Phys. Chem. A 113(37), 9952 (2009)])
#ref(97, [J. Schätti, U. Sezer, S. Pedalino, J.P. Cotter, M. Arndt, M. Mayor, V. Köhler, J. Mass Spectrom. 52, 550 (2017)])
#ref(98, [M. Debiossac, J. Schätti, M. Kriegleder, P. Geyer, A. Shayeghi, M. Mayor, M. Arndt, V. Köhler, Phys. Chem. Chem. Phys. 20, 11412 (2018)])
#ref(99, [A. Stefanov, M. Berninger, M. Arndt, Meas. Sci. Technol. 19, 5 (2008)])
#ref(100, [L. Mairhofer, S. Eibenberger, A. Shayeghi, M. Arndt, Entropy 20, 516 (2018)])
#ref(101, [M. Berninger, A. Stefanov, S. Deachapunya, M. Arndt, Phys. Rev. A 76, 013607 (2007)])
#ref(102, [Y.Y. Fein, P. Geyer, F. Kiałka, S. Gerlich, M. Arndt, Phys. Rev. Res. 1, 033158 (2019)])
#ref(103, [L. Mairhofer, S. Eibenberger, J.P. Cotter, M. Romirer, A. Shayeghi, M. Arndt, Angew. Chem. Int. Ed. 56, 10947 (2017)])
#ref(104, [S. Eibenberger, S. Gerlich, M. Arndt, J. Tüxen, M. Mayor, New J. Phys. 13(4), 043033 (2011)])
#ref(105, [S. Gerlich, M. Gring, H. Ulbricht, K. Hornberger, J. Tüxen, M. Mayor, M. Arndt, Angew Chem. Int. Ed. Engl. 47(33), 6195 (2008)])
#ref(106, [Y.Y. Fein, A. Shayeghi, F. Kiałka, P. Geyer, S. Gerlich, M. Arndt, Phys. Chem. Chem. Phys. pp. 14,036–14,041 (2020)])
#ref(107, [L. Hackermüller, K. Hornberger, S. Gerlich, M. Gring, H. Ulbricht, M. Arndt, Appl. Phys. B 89(4), 469 (2007)])
#ref(108, [K. Hornberger, S. Gerlich, H. Ulbricht, L. Hackermüller, S. Nimmrichter, I. Goldt, O. Boltalina, M. Arndt, New J. Phys. 11, 043032 (2009)])
#ref(109, [J.P. Cotter, S. Eibenberger, L. Mairhofer, X. Cheng, P. Asenbaum, M. Arndt, K. Walter, S. Nimmrichter, K. Hornberger, Nat. Commun. 6, 7336 (2015)])
#ref(110, [S. Eibenberger, X. Cheng, J.P. Cotter, M. Arndt, Phys. Rev. Lett. 112, 250402 (2014)])
#ref(111, [C. Brand, B.A. Stickler, C. Knobloch, A. Shayegh, K. Hornberger, M. Arndt, Phys. Rev. Lett. 121, 173002 (2018)])
#ref(112, [J. Rodewald, P. Haslinger, N. Dörre, B.A. Stickler, A. Shayeghi, K. Hornberger, M. Arndt, Appl. Phys. B 123(1), 3 (2017)])
#ref(113, [J. Rodewald, N. Dörre, A. Grimaldi, P. Geyer, L. Felix, M. Mayor, A. Shayeghi, M. Arndt, New J. Phys. 20, 033016 (2018)])
#ref(114, [Y.Y. Fein, F. Kiałka, P. Geyer, S. Gerlich, M. Arndt, New J. Phys. 22, 033013 (2020)])
#ref(115, [M. Gregoire, N. Brooks, R. Trubko, A. Cronin, Atoms 4(3), 21 (2016)])
#ref(116, [J.V. Vleck, The Theory of Electric and Magnetic Susceptibilities (Oxford University Press London, 1965)])
#ref(117, [H. Ulbricht, M. Berninger, S. Deachapunya, A. Stefanov, M. Arndt, Nanotechnology 19, 045502 (2008)])
#ref(118, [W.D. Knight, R. Monot, E.R. Dietz, A.R. George, Phys. Rev. Lett. 40, 1324 (1978)])
#ref(119, [U. Rohrmann, R. Schafer, Phys. Rev. Lett. 111(13), 133401 (2013)])
#ref(120, [O. Amit, Y. Margalit, O. Dobkowski, Z. Zhou, Y. Japha, M. Zimmermann, M.A. Efremov, F.A. Narducci, E.M. Rasel, W.P. Schleich, R. Folman, Phys. Rev. Lett. 123, 083601 (2019)])
#ref(121, [Y.Y. Fein, Long-baseline universal matter-wave interferometry. Thesis (2020)])
#ref(122, [S. Nimmrichter, K. Hornberger, Phys. Rev. A 78, 023612 (2008)])
#ref(123, [R.P. Cameron, S.M. Barnett, A.M. Yao, New J. Phys. 16 (2014)])
]

#notebox[
#set text(size: 9pt)
*开放获取*　本章依据知识共享署名 4.0 国际许可协议（Creative Commons Attribution 4.0 International License，`http://creativecommons.org/licenses/by/4.0/`）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者和来源、提供知识共享许可协议的链接，并说明是否作出修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议之内，除非材料署名中另有说明。如果某材料未包含在本章的知识共享许可协议之内，且你的预期用途不被法定法规允许或超出许可范围，则需直接向版权持有人取得许可。
]
