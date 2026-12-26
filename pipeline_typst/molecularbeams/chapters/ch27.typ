#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 27 章　当液流化为气流：蒸发是否可能偏离麦克斯韦分布？
#byline([Gilbert M. Nathanson])
#align(center)[#block(below: 0.9em)[#text(size: 8.8pt, fill: luma(85))[威斯康星大学麦迪逊分校化学系，美国威斯康星州麦迪逊 1101 University Avenue，WI 53706　·　电子邮箱：nathanson\@chem.wisc.edu]]]

#abstract[奥托·斯特恩首次测量麦克斯韦速率分布时一个罕见的错误，导致他把密度与通量混为一谈。这个错误揭示了速率本身在斯特恩发展“分子射线方法”中的关键作用。如果气相速率分布从一开始就不是麦克斯韦分布，会怎样？斯特恩如此出色地推进的分子束技术，也可以用来探索从液体微射流蒸发出来的气体的速率分布——这是曼弗雷德·福贝尔开发的一种工具。我们使用含有溶解氦原子的液态水和烷烃微射流，监测蒸发进入真空的 He 原子的速率。虽然大多数溶解气体以麦克斯韦速率分布蒸发，但 He 的蒸发通量是超麦克斯韦分布的，能量比通量加权平均能量 $2 R T_"liq"$ 高至多 70%。对这种高能蒸发的解释涉及物理化学中两个优美的概念：He 原子蒸发与凝聚（从气体–表面碰撞开始）之间的细致平衡，以及作用在 He 原子上的平均力势（从刚好位于表面下方的 He 原子开始）。我们希望这些测量能继续实现斯特恩关于“分子射线方法的直接性与简洁性”的梦想。]

== 1　引言：J. C. 麦克斯韦与奥托·斯特恩

奥托·斯特恩 1920 年的第一篇论文描述了一种巧妙的科里奥利测量，用于测定从热炉发射的银原子麦克斯韦分布的均方根（rms）速率（“气体射线”）[1]。值得注意的是，此前竟没有人测量过这一分布；但更值得注意的是 1920 年晚些时候对斯特恩文章的更正。斯特恩的博士后导师阿尔伯特·爱因斯坦向斯特恩指出，他计算均方根速率 $overline(c^2)_"density"^(1\/2) = (3 R T \/ m)^(1\/2)$ 时用的是密度权重 $n(c)$，而不是通量（速度）加权平均 $overline(c^2)_"flux"^(1\/2) = (4 R T \/ m)^(1\/2)$，其中通量 $J(c) = c dot n(c)$。斯特恩立即发表了一篇更正，更接近他的测量值 [2]；27 年后又发表了完整分布的测量 [3]。知道连伟大的奥托·斯特恩也会犯错，令人欣慰——尽管需要像爱因斯坦这样地位的人来纠正他！（更多历史见第 5 章。）从某种意义上说，本章从斯特恩的错误出发，探讨速率分布的本质，但重点是溶解在真空中液体微射流里的蒸发气体的速率（“液体射线”）。我们对非麦克斯韦蒸发的讨论编织了一个包含物理化学两个优美概念的故事：凝聚与蒸发之间的细致平衡，以及溶液中溶解气体的平均力势。

数量密度分布与通量分布的麦克斯韦性质已由 David 和 Comsa 作了详尽总结，这是一篇我强烈推荐的综述 [4]。这两个分布可以用一只手上的手指来想象。把空气捧在拳头里：困在其中的分子具有由 $n(c) ~ c^2 e^(-m c^2 \/ 2 R T) n_"gas"$ 给出的麦克斯韦速率分布。这里 $n(c) dif c$ 是单位体积内速率窄区间 $dif c$ 中的分子数。现在用拇指和食指围成一个“O”：穿过这个“O”的分子的速率分布则是通量（速度加权）分布 $J(c, theta) ~ c^3 e^(-m c^2 \/ 2 R T) cos theta n_"gas"$，其中 $theta$ 是极角。此时 $J(c, theta) sin theta dif theta dif phi dif c$ 是每秒每单位面积、每单位速率和立体角区间穿过该面积的分子数。这一分布向更高速度移动（$c^3$ 对 $c^2$），因为快分子比慢分子更频繁地穿过“O”的面积。$J(c, theta)$ 还乘以 $cos theta$，因为法向速度 $c_z = c dot cos theta$ 是把气体分子输运到由“O”构成的表面的分量，因此与单位面积的积分气体–表面碰撞频率为 $(R T \/ 2 pi m)^(1\/2) n_"gas"$ [5]。接下来把“O”放在一杯水的表面上方：撞击表面的水蒸气或其他气体分子的通量（如图 1 所示）正是同一个 $J(c, theta)$。这篇综述讨论溶解与蒸发的概率如何随气体分子的平动能变化，以及这种依赖关系告诉我们哪些关于溶剂化机制的信息。

麦克斯韦 1860 年的开创性文章推导了以他和玻尔兹曼命名的分子数密度速率分布 [6]。在 1879 年的后续文章中，麦克斯韦加入了对分子与表面碰撞的评论 [7]。他把撞击表面的气体分子分为两种不同方式：吸附，指分子被捕获在表面（束缚在物理吸附或化学吸附势阱中）；反射，对应从表面立即直接的反弹。并非所有气体在撞击表面时都会黏附，这一点实际上已由 Estermann 和 Stern 在 1930 年著名的氦原子从氟化锂晶体表面衍射研究中证明 [8]。麦克斯韦与斯特恩的道路不止一次相交！

#let fig1 = canvas({
  import draw: *
  // 水面
  line((0.4, 1.2), (8.8, 1.2), stroke: 1pt + rgb("#3b7fbf"))
  content((4.6, 0.65), anchor: "center", text(size: 7.4pt, fill: luma(40))[水面])
  // 入射与出射分子
  line((1.0, 3.7), (4.1, 1.45), stroke: 0.9pt + rgb("#c0392b"), mark: (end: "stealth", fill: rgb("#c0392b")))
  line((5.1, 1.45), (8.2, 3.7), stroke: 0.9pt + rgb("#c0392b"), mark: (end: "stealth", fill: rgb("#c0392b")))
  content((1.6, 3.95), anchor: "center", text(size: 7.4pt, fill: rgb("#c0392b"))[凝聚（入射）])
  content((7.6, 3.95), anchor: "center", text(size: 7.4pt, fill: rgb("#c0392b"))[蒸发（出射）])
  // 入射分子的分布说明（置于入射箭头下方空白处，避免压线）
  content((1.7, 2.25), anchor: "center", text(size: 6.8pt)[余弦角分布])
  content((1.7, 1.85), anchor: "center", text(size: 6.8pt)[速度（通量）加权])
  content((1.7, 1.5), anchor: "center", text(size: 6.8pt)[麦克斯韦分布])
  // 角度弧与法线
  line((4.6, 1.2), (4.6, 3.2), stroke: 0.5pt + luma(110), dash: "dashed")
  line((4.6, 1.2), (6.35, 2.55), stroke: 0.5pt + luma(110))
  let arcpts = range(0, 14).map(i => {
    let a = (90 - i * 4.2) * 1deg
    (4.6 + 0.95 * calc.cos(a), 1.2 + 0.95 * calc.sin(a))
  })
  line(..arcpts, stroke: 0.5pt + luma(110))
  content((5.02, 1.9), anchor: "center", text(size: 7pt)[$theta$])
  content((6.35, 3.05), anchor: "center", text(size: 7pt)[$cos theta$ 分布])
  // 麦克斯韦分布小图
  let pts = range(0, 31).map(i => {
    let x = i * 0.1
    (6.85 + x * 1.55, 1.25 + 0.42 * x * calc.exp(1 - x))
  })
  line(..pts, stroke: 0.9pt + rgb("#1f3b63"))
  line((6.85, 1.25), (8.6, 1.25), stroke: 0.5pt + luma(80), mark: (end: "stealth", fill: luma(80), scale: 0.5))
  line((6.85, 1.25), (6.85, 2.75), stroke: 0.5pt + luma(80), mark: (end: "stealth", fill: luma(80), scale: 0.5))
  content((8.55, 2.15), anchor: "east", text(size: 6.6pt)[平动能])
  content((7.0, 2.72), anchor: "west", text(size: 6.6pt)[分布])
})

#figcetz("1", [凝聚与蒸发是互逆过程。水分子以余弦角分布和速度（通量）加权的麦克斯韦平动能量分布撞击表面。当每个接近的水分子都黏附时，蒸发分布同样是余弦分布与麦克斯韦分布。水表面的模拟快照经许可改编自 P. Jungwirth, Water's wafer-thin surface, Nature, 474, 168–169 (2011)], stack(dir: ttb, spacing: 0.3em,
  fig1,
  image("../figures/ch27_f01b.png", width: 7.2cm),
), width: 78%)

== 2　凝聚与蒸发是互逆过程

我们现在知道，与表面碰撞的分子会以多种方式相互作用，推荐的综述对此有总结 [9–18]。在一次或多次反弹的非反应性碰撞中，这些路径不仅包括平动能交换，还包括气相分子以及碰撞区内表面和次表面分子的振动、转动和电子跃迁（包括自旋–轨道）。能量交换范围可以从零（如衍射中的弹性碰撞）经过产生“热”吸附物种，到在基底温度下完全能量平衡（也称热化）以及在气体–表面势中的瞬时捕获（如果物种在表面停留很长时间，通常长于测量时间，则常称为黏附）。通常说，被捕获的分子在通过与表面原子的众多相互作用使其微观运动被打乱之后，“失去对其初始轨迹的记忆” [19, 20]。这些吸附分子随后可能以取决于表面温度、而不取决于其初始轨迹或内部态的速率解吸回气相（捕获–解吸 [21, 22]）。

我们还知道，当气体–固体或气体–液体系统达到平衡时，每种物种的出射与入射通量必须相等。朗缪尔在 1916 年以非凡的远见陈述了这一判据：“既然蒸发与凝聚一般是热力学可逆现象，蒸发的机制必定恰好是凝聚机制的逆过程，甚至精细到最小的细节。” [23] 用现代语言说，气体–固体或气体–液体碰撞的分子动力学模拟可以反向运行，以模拟每个内部态 [20, 24–26] 和速度分量 [4, 20] 的逆过程（见 nathanson.chem.wisc.edu 上 Varilly 和 Chandler 的水蒸发影片 [27]）。这种微观可逆性，即每种分子过程的细致平衡，在平衡时有一个惊人的推论：因为到达表面的分子通量是麦克斯韦分布和余弦分布，离开表面的分子通量也必定是麦克斯韦分布和余弦分布。如果捕获概率依赖于入射能量或角度，那么只有解吸分子的通量将是非麦克斯韦和非余弦的，其差额由直接从表面散射的分子补足！只有所有散射和解吸分子的总和才必须是麦克斯韦和余弦的。因此，如果只观察解吸分子，可能会测得非麦克斯韦、非余弦的分布，并由此推断经历捕获和溶剂化的入射分子的能量与角度分布。

如果假设真空腔中非平衡的出射分布与平衡时相同，那么确实可以在真空实验（几乎没有入射通量）中测量解吸分布。关于气体–固体相互作用这些概念的历史，Comsa 和 David [4] 以及 Kolasinski [20] 讲述得极为清晰且充满悬念。我也从若干原始文献 [28–30] 中学到了很多。

== 3　气体–表面能量传递与捕获的经验规则

气体–表面散射的三个关键概念和例子可用来理解细致平衡的含义，总结如下。

+ 碰撞的运动学决定能量传递：轻的气体原子或分子从重的表面原子或分子上反弹时，碰撞中只传递其平动能的一小部分 [31]。反过来，比表面物种更重的气体（液态水常属此例）会经历多次碰撞，导致高效的能量传递。对于一个与初始静止球体正面碰撞（零碰撞参数）的入射球体，能量传递为 $E \/ E_"inc" = 4 mu \/ (1 + mu)^2$，其中 $mu = m_"gas" \/ m_"surf"$，$E_"inc" = (1\/2) m_"gas" c_"inc"^2$。该方程也模拟一个原子沿垂直方向撞击平面立方体的情况。当 $mu = 1\/4$ 时，气体原子入射动能的 $64%$ 传递给表面原子；当 $mu = 1\/2$ 时升至 $89%$。大量实验证实，能量传递确实随气体变重和表面分子变轻而增加 [13, 32–34]。进一步研究表明，掠射碰撞（大碰撞参数）传递的能量较少，热运动一般也会降低总能量传递。人们已经发展了复杂的能量传递模型，考虑分子形状 [35]、表面及其内部激发，包括发展出“表面牛顿图” [18, 36]。

+ 吸引力产生气体–表面势能阱，使入射分子在经历一次或多次反弹耗散多余能量后能被瞬时捕获，如图 2 所示。对于上面的简单模型，逃离势能阱所需的最小初始平动能为

#eqn(1, $E_"min" = frac(4 mu, (1 - mu)^2) dot epsilon$)

其中 $epsilon$ 是势阱深度 [11, 30]。该表达式清晰地分离为运动学（质量）项和势能项。对于 $mu = 1\/4$、$epsilon = 20 "kJ/mol"$（气体与液体之间的一个氢键），$E_"min"$ 为 $36 "kJ/mol"$ 或 $300 "K"$ 下的 $14 R T_"liq"$——只有能量更高的气体会逃过热化和瞬时捕获。同样，实验证实重气体原子/轻表面原子以及强吸引力会通过试剂或产物解吸信号的强度增强捕获 [13, 33, 37]。我们注意到，由凹凸不平的表面、分子取向、不同接近角度和多次碰撞所产生的吸引力与碰撞参数固有分布，连同表面原子的热运动，会拓宽式 (1) 施加的陡峭截断。于是 $E_"min"$ 的值可以取在捕获概率曲线的中点附近 [20, 30]。

#set enum(start: 3)
+ 用平动能 $E$ 表示的麦克斯韦通量分布为 $J(E) = E \/ (R T)^2 e^(-E \/ R T)$。该函数在 $300 "K"$ 下于 $E = R T = 2.5 "kJ/mol"$ 处达到峰值，平均值为 $2 R T = 5.0 "kJ/mol"$（不是 $3\/2 R T$，后者是数密度分布的平均能量）。在上面的例子中，$300 "K"$ 时只有 $1\/120,000$ 的分子平动能大于 $36 "kJ/mol"$（只有 $1\/160$ 的能量大于 $18 "kJ/mol"$，$1\/8$ 的能量大于 $9 "kJ/mol"$）。这是一个普遍结果：虽然即使重气体在几十到几百 $"kJ/mol"$ 的高碰撞能量下也常常从表面直接散射，但这些能量在室温麦克斯韦分布中的概率低得可以忽略。对室温附近大多数表面上的大多数分子而言，完全能量耗散与捕获（吸附）是常规而非例外。

#let fig2top = canvas({
  import draw: *
  // 坐标轴
  line((0.8, 0.6), (6.6, 0.6), stroke: 0.6pt + luma(60), mark: (end: "stealth", fill: luma(60), scale: 0.55))
  line((0.8, 0.6), (0.8, 3.2), stroke: 0.6pt + luma(60), mark: (end: "stealth", fill: luma(60), scale: 0.55))
  content((6.6, 0.35), anchor: "east", text(size: 7pt)[平动能 $E$])
  content((1.0, 3.2), anchor: "west", text(size: 7pt)[$J(E)$])
  // J(E) 曲线
  let pts = range(0, 41).map(i => {
    let x = i * 0.1
    (0.8 + x * 1.55, 0.6 + 2.3 * x * calc.exp(1 - x))
  })
  line(..pts, stroke: 1pt + rgb("#1f3b63"))
  content((3.1, 3.2), anchor: "center", text(size: 7.4pt, fill: rgb("#1f3b63"))[300 K 麦克斯韦通量分布])
  line((3.3, 0.6), (3.3, 2.9), stroke: 0.4pt + luma(120), dash: "dashed")
  content((3.4, 2.2), anchor: "west", text(size: 6.8pt)[峰值 $E = R T$])
})

// 底部水表面与气体原子碰撞机制示意
#let fig2snap = canvas({
  import draw: *
  // 液相表层水分子（规则排列的分子示意）
  for row in range(0, 4) {
    for col in range(0, 11) {
      let x = 0.55 + col * 0.82 + (if calc.rem(row, 2) == 1 { 0.41 } else { 0 })
      let y = 0.55 + row * 0.55
      circle((x, y), radius: 0.23, fill: rgb("#d6eaf8"), stroke: 0.45pt + luma(135))
      circle((x - 0.09, y + 0.05), radius: 0.08, fill: rgb("#f5b7b1"), stroke: none)
    }
  }
  content((8.9, 0.3), anchor: "east", text(size: 6.8pt, fill: luma(85))[液相（体相）])
  content((0.35, 5.55), anchor: "west", text(size: 7pt, fill: luma(55))[气相])
  // 高能直接散射
  circle((1.1, 5.15), radius: 0.16, fill: rgb("#9fc0e0"), stroke: 0.4pt + rgb("#2b6cb0"))
  line((1.28, 5.02), (2.15, 2.92), stroke: 0.8pt + rgb("#2b6cb0"), mark: (end: "stealth", fill: rgb("#2b6cb0"), scale: 0.55))
  line((2.25, 2.88), (3.35, 4.65), stroke: 0.8pt + rgb("#2b6cb0"), mark: (end: "stealth", fill: rgb("#2b6cb0"), scale: 0.55))
  content((1.6, 5.75), anchor: "center", text(size: 7pt, fill: rgb("#2b6cb0"))[高能直接散射])
  // 低能捕获
  line((4.25, 5.15), (4.25, 2.95), stroke: 0.8pt + luma(55), mark: (end: "stealth", fill: luma(55), scale: 0.55))
  content((4.25, 5.75), anchor: "center", text(size: 7pt)[低能捕获])
  // 瞬时捕获
  line((5.55, 3.55), (5.05, 2.85), stroke: 0.7pt + luma(60), mark: (end: "stealth", fill: luma(60), scale: 0.55))
  content((5.55, 3.8), anchor: "center", text(size: 7pt)[瞬时捕获])
  // 解吸
  line((7.25, 2.95), (7.25, 5.15), stroke: 0.8pt + rgb("#c0392b"), mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
  content((7.25, 5.75), anchor: "center", text(size: 7pt, fill: rgb("#c0392b"))[解吸])
  // 溶解进入体相
  line((4.25, 2.5), (4.25, 1.2), stroke: 0.8pt + luma(55), mark: (end: "stealth", fill: luma(55), scale: 0.55))
  content((4.45, 1.55), anchor: "west", text(size: 7pt)[溶解进入体相])
})

#figcetz("2", [气体原子或分子溶解的两步机制。一般而言，高平动能和掠射碰撞导致从表面直接散射，而较低的入射能量和更垂直的碰撞导致能量损失与瞬时捕获。此捕获之后通常发生解吸返回气相，或扩散并溶解进入体相], stack(dir: ttb, spacing: 0.3em,
  fig2top,
  fig2snap,
), width: 80%)

== 4　细致平衡的含义

上述三条规则对气体从固体和液体蒸发有直接影响。根据细致平衡，解吸通量 $J_"des"$ 等于瞬时捕获在界面区的入射分子通量 $J_"trap"$。捕获概率 $beta(E, theta)$ 于是通过下式将解吸通量与入射通量联系起来 [30]：

#eqn(2, $J_"des"(E, theta) = J_"trap"(E, theta) = beta(E, theta) dot J_"inc"(E, theta) \
  = beta(E, theta) dot frac(E, (R T)^2) e^(-E \/ R T) dot frac(cos theta, 4 pi) dot n_"gas"$)

因此 $beta(E, theta)$ 既可视为捕获概率（$J_"trap" \/ J_"inc"$），也可视为蒸发概率（$J_"des" \/ J_"inc"$）。上面的经验规则表明，对大多数气体，$beta(E, theta)$ 将恒定且接近 1，尤其是当液体由水这类轻分子组成（此时 $mu$ 常超过 1），且存在色散、偶极和氢键相互作用时。因此，室温下从水和有机液体蒸发的大多数气体分子应具有接近麦克斯韦和余弦的分布，但也许从固体或液态金属蒸发时并非如此 [30, 38]。

偏离典型捕获规则的情况可以揭示潜在机制。一种偏离发生在 $beta(E, theta)$ 在麦克斯韦分布能量范围（$0$ 至约 $7 R T_"liq"$）内或掠射角处发生显著变化时，最可能归因于轻气体/重表面质量（小 $mu$）和弱吸引 $epsilon$。在这些情况下，低能碰撞应导致捕获，而分子在较高能量下会散射（如式 (1) 所预测）。于是细致平衡要求吸附物以偏向较低平动能的速率分布解吸，因为 $beta(E, theta)$ 随 $E$ 增大而从高值稳步下降到低值。Rettner 及其合作者确实展示了氢覆盖钨表面解吸氩原子的这种行为，其亚麦克斯韦解吸与瞬时捕获在表面的入射 Ar 原子分布相匹配 [30]。这项研究因其清晰和精确而值得精读。

反过来，设想一个 H2 分子在撞击金属（如铜）表面时解离。它必须有足够的平动能克服约 $20 "kJ/mol"$ 的势垒，以打断 H–H 键并形成表面 Cu–H 键。沿表面法线方向的高能量促进这种解离吸附。在逆过程结合解吸中，两个吸附的 H 原子结合生成一个 H2 分子，它突然发现自己与表面以排斥方式相靠近，于是以高能量、优先沿表面法线方向离开表面，与导致解离的入射能量相匹配。Cardillo 及其合作者以及其他人的开创性实验观察到了这种解离吸附与复合解吸的细致平衡 [4, 28]。

== 5　麦克斯韦蒸发与溶解的两步模型

现在回到本章的问题。从液体及溶解于其中的溶质蒸发时，是否也存在麦克斯韦分布的偏离？在 30 年的观测中，我们监测了甘油、乙二醇、烷烃和芳烃、氟化醚、硫酸中的水以及纯水和盐水本身的真空蒸发 [39–43]。我们还记录了溶质原子和分子的蒸发，如 Ar、N2、O2、HCl、HBr、HI、Cl2、Br2、BrCl、N2O5、HNO3、CO2、SO2、HC(O)OCH3、CH3OCH3、CH3NHCH3 以及丁醇从上述一种或多种溶剂和其他溶剂中的蒸发 [39, 40, 42, 44–48]。在所有情况下我们都观察到麦克斯韦速率分布（除非蒸气压高到气体发生超声速膨胀 [41, 49]）。这一观察与上面的论证一致，所以我们并不惊讶。对于溶剂蒸发和凝聚，蒸发溶剂的质量必然等于表面分子的质量（$mu = 1$）。在这种情况下，能量传递非常高效（就像台球一样），而把分子凝聚成液体的吸引力也会在溶剂气体分子撞击表面时将其捕获。对于氢键气体，吸引力也非常强，导致显著的捕获。

然而我们也发现，即使是从盐水中蒸发的 Ar 和 N2，也以麦克斯韦分布蒸发（在我们的信噪比范围内）[42, 43, 50]。根据细致平衡，这种麦克斯韦蒸发意味着 Ar 和 N2 在麦克斯韦分布所布居的能量下碰撞时必定热平衡。这种近乎完全的热化可能得益于由水和有机分子构成的表面的柔软性质（对液态金属则不成立）以及几个 $R T_"liq"$ 的弱吸引。

另外的研究为溶解与反应机制提供了见解。反应散射实验探测 HCl 与液态 D2O/D2SO4 碰撞中的 HCl → DCl 交换，以及 NaBr/甘油中 Cl2 → Br2 交换和 N2O5 → Br2 氧化 [39, 45, 46]。在三种情况下，产物 DCl 或 Br2 都以液体温度下的麦克斯韦分布蒸发。测量揭示，解吸产物与反应物捕获–解吸 (TD) 组分之比（$J_"product" \/ J_"TD"("reactant")$）与反应物碰撞能量无关，从近热到超热能量均如此。这些观察提示了一个溶解与反应的两步过程（如图 2 所示）：[39] (1) 入射分子要么从表面直接散射，要么耗散多余的平动能，瞬时被捕获在气体–表面势能阱中并失去初始轨迹的记忆；然后 (2) 这些被捕获的分子要么蒸发，要么以由气体和液体性质及温度决定、而非由初始轨迹决定的速率溶解进入体相。在这一两步过程中，反应发生在界面区内热化之后或体相更深处。对于非反应气体（如 Ar 或 CH3OCH3）的可逆溶剂化，蒸发沿逆路径发生：溶质分子先从体相扩散到表面，然后通过与表面分子多次能量交换碰撞，以麦克斯韦分布被抛射进入真空。这一两步机制可能适用于大多数气体溶质的溶解与蒸发，但有例外吗？

#let fig3 = canvas({
  import draw: *
  // 高压氦气储罐
  rect((0.4, 3.3), (2.5, 5.5), fill: rgb("#eef3f8"), stroke: 0.7pt + luma(70), radius: 0.12)
  for (x, y) in ((0.9, 4.9), (1.3, 4.4), (1.75, 4.85), (1.15, 3.85), (1.9, 4.15)) {
    circle((x, y), radius: 0.13, fill: rgb("#9fc0e0"), stroke: 0.4pt + luma(80))
  }
  content((1.45, 5.8), anchor: "center", text(size: 7.2pt)[高压氦气])
  // 水喷嘴
  rect((2.85, 4.0), (3.85, 4.65), fill: luma(225), stroke: 0.7pt + luma(70))
  content((3.35, 4.95), anchor: "center", text(size: 7.2pt)[水喷嘴])
  line((2.45, 4.2), (2.85, 4.2), stroke: 0.7pt + luma(60), mark: (end: "stealth", fill: luma(60), scale: 0.55))
  // 圆柱形微射流
  rect((3.85, 4.0), (9.2, 4.4), fill: rgb("#a8d5d1"), stroke: 0.6pt + rgb("#2b6f6b"))
  for x in (9.45, 9.78, 10.1, 10.42) {
    circle((x, 4.2), radius: 0.12, fill: rgb("#a8d5d1"), stroke: 0.5pt + rgb("#2b6f6b"))
  }
  content((6.4, 4.85), anchor: "center", text(size: 7.2pt)[圆柱形微射流（$10–35 "μm"$，约 $20 "m/s"$）])
  content((9.8, 4.65), anchor: "center", text(size: 6.8pt)[微滴])
  // 薄蒸气云
  line((4.1, 3.55), (9.3, 3.55), stroke: 0.5pt + luma(130), dash: "dashed")
  line((4.1, 4.85), (9.3, 4.85), stroke: 0.5pt + luma(130), dash: "dashed")
  content((6.4, 3.25), anchor: "center", text(size: 7pt, fill: luma(70))[薄蒸气云（蒸发水）])
  // 冷收集瓶
  rect((10.6, 2.2), (12.6, 4.25), fill: rgb("#fdebd0"), stroke: 0.7pt + luma(80), radius: 0.15)
  rect((11.0, 2.55), (12.2, 3.9), fill: rgb("#d6eaf8"), stroke: 0.5pt + luma(110))
  content((11.6, 1.9), anchor: "center", text(size: 7.2pt)[冷收集瓶])
  // 斩波轮
  circle((6.6, 1.7), radius: 0.62, fill: white, stroke: 0.8pt + luma(50))
  for ang in range(0, 8) {
    let a = ang * 45deg
    line((6.6 + 0.18 * calc.cos(a), 1.7 + 0.18 * calc.sin(a)), (6.6 + 0.62 * calc.cos(a), 1.7 + 0.62 * calc.sin(a)), stroke: 0.5pt + luma(70))
  }
  content((6.6, 0.75), anchor: "center", text(size: 7.2pt)[斩波轮（到达时间记录）])
  // 质谱仪
  rect((8.3, 1.2), (10.6, 2.2), fill: luma(215), stroke: 0.7pt + luma(70), radius: 0.1)
  content((9.45, 1.7), anchor: "center", text(size: 7.2pt)[质谱仪])
  // 红色虚线束路径
  line((9.0, 3.9), (6.65, 2.35), stroke: 0.8pt + rgb("#c0392b"), dash: "dashed", mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
  line((6.95, 1.85), (8.25, 1.85), stroke: 0.8pt + rgb("#c0392b"), dash: "dashed", mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
  line((9.45, 4.15), (10.5, 3.65), stroke: 0.8pt + rgb("#c0392b"), dash: "dashed", mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
})


== 6　发现非麦克斯韦蒸发！

Faubel 和 Kisters 于 1988 年首次观察到乙酸二聚体从水微射流的非麦克斯韦蒸发，他们将其归因于疏水二聚体在水表面的排斥性弹出 [51]。这一单一观察一直持续到我们 2014 年记录了氦原子的非麦克斯韦蒸发 [50]。我们的测量源于偶然：当时我们制备烷烃溶液的微射流 [42, 50, 52] 来模拟喷气燃料在真空中的蒸发，做法是用 Ar 或 N2 给密封液体储罐加压（由 Manfred Faubel 首创 [53, 54]，并在第 26 章描述）。如图 3 所示，加压液体随后从玻璃管喷出，管上有一个孔径窄至 $10 "μm"$ 的锥形孔。我们发现，用力摇晃储罐可使气体溶解到液体中，随后在细液体流离开喷嘴并穿过真空腔时蒸发。我们利用溶解 Ar 原子的麦克斯韦蒸发作为“氩射流温度计”，因为 Ar 速率分布给出射流的瞬时温度。

#figcetz("3", [纯水和盐水微射流中氦的真空蒸发。微射流是一股快速移动的细溶剂流，通常比一根头发还细。当射流半径显著小于 He–水平均自由程时，几乎所有 He 原子都避免与射流周围蒸气云中蒸发的水分子碰撞。射流直径为 10 至 35 μm，运动速度约 20 m/s。断裂长度从 252 K 纯水的不到 1 mm 到 235 K 下 7 M LiBr/H2O 的 7 mm 不等], fig3, width: 84%)

氦也可以用作加压气体来产生微射流。令我们惊愕的是，我们发现对于测试的每一种溶剂——包括辛烷、十二烷、角鲨烷、喷气燃料、乙二醇以及纯水和盐水（图 4 给出水中 7 M LiBr 和 7 M LiCl 的例子）[42, 43, 50]——He 的蒸发都是非麦克斯韦的。重要的是，其行为与预期相反：He 原子不是以较慢的亚麦克斯韦分布蒸发（如上述从钨解吸氩所预测），而是以明显更快的超麦克斯韦分布蒸发！非麦克斯韦行为的程度可由出射 He 原子的平均平动能衡量：$295 "K"$ 十二烷为 $1.14 dot (2 R T_"liq")$，$252 "K"$ 纯过冷水为 $1.37 dot (2 R T_"liq")$，$255 "K"$ 7 M LiBr/H2O 为 $1.70 dot (2 R T_"liq")$，分别比预期高 $14%$、$37%$ 和 $70%$ [42, 43]。

细致平衡提供了一种迷人的解释：He 原子的超麦克斯韦蒸发意味着 He 溶解的逆过程也必定是超麦克斯韦的。#footnote[我们注意到，He 从液体反向散射的实验很复杂，至少涉及四条路径：直接反冲、捕获–解吸、捕获–溶解–蒸发，以及“弹道式”进入与蒸发。迄今为止我们分离这些过程的尝试尚未成功，因为 TOF 谱由直接反冲主导。溶解似乎是罕见事件。] 溶解的 He 原子平动能向更高值移动，使得溶剂化概率——捕获概率的类比——随碰撞能量增加而增大。这一结果可以解释为：某些 He 原子通过“弹道穿透”溶解，在穿过界面区进入液体时把水分子稍稍推开！水中 7 M LiCl 和 LiBr 测得的相对蒸发概率 $beta(E)$ 示于图 4，根据细致平衡，它们也是 He 原子的相对溶剂化概率。#footnote[由于实验中我们只测量相对 He 通量而非绝对通量，图 4 中 $J_"des"(E)$ 和 $J_"inc"(E)$ 均按面积归一化，只有不同 $E$ 下 $beta(E)$ 的比值有意义。圆柱形微射流对 $beta(E, theta)$ 的角度平均在参考文献 [42, 43] 中描述。] 两条曲线都随蒸发能量（这也是反向轨迹的碰撞能量）增加而稳步上升。因此，许多 He 原子在穿过界面区时绕过了上述两步捕获–溶解机制。

但为什么呢？氦原子在周期表中极化率最低（$0.2 "Å"^3$）。反过来，He–表面势能可能非常浅（小于 $R T_"liq"$），吸引力无法把 He 原子在表面捕获足够长时间使其溶解——表面分子的热运动反而立刻把大多数 He 原子踢回气相。在这种情况下，很大一部分 He 原子无法经由吸附态进入液体，因为浅势阱不能捕获它们。我们知道 He 的高能蒸发并非源于其低质量，因为从水蒸发 H2 时观察到相反行为。对这种更轻的气体，蒸发确实是亚麦克斯韦的，正如运动学所预测：H2 与水之间的能量传递效率低（$mu = 0.11$），只有低能 H2 分子损失足够能量被捕获在 H2–水势能阱中（H2 的极化率是 He 的 4 倍）。我们还注意到，我们观察到的唯一表现出超麦克斯韦行为的其他气体是氖，它同样是弱极化的（$0.4 "Å"^3$）。

#figimg("4", "ch27_f04.png", [盐水氦蒸发示例。(a) 从 8 molal（7 M）LiBr（232 K）和 LiCl（237 K）蒸发的 He 原子的 TOF 谱，其峰出现在显著更短的到达时间（更高速度与动能）处，较各温度下的虚线麦克斯韦分布偏快。(b) 对应的 He 原子平动能分布，同样与麦克斯韦分布（虚线，此处称 PMB）比较。相对溶解概率 $beta(E)$（点划线）均随动能稳步上升（见脚注 2）。面板 c 显示 Skinner/Kann 模拟与测量之间的极好一致。本图转载自参考文献 [43]], width: 50%)

== 7　从内部看

细致平衡论证优美而严格，并与实验一致，但它们仍让我们渴望了解更多。溶解的 He 原子如何“知道”要以导致溶解的同一超麦克斯韦分布蒸发？必定如此，因为支配反向蒸发和凝聚过程的是同一个（但复杂的）He–水及水–水相互作用势能函数 [29]。Comsa 和 David [4] 引用早期先驱 Peter Clausing 的话，把凝聚与蒸发余弦角分布的细致平衡要求描述为“一台不可思议的奇妙机器”，但这句话同样适用于速率分布。我的理论同事 Jim Skinner 和他的学生 Zak Kann 着手让氦从水中蒸发变得可以理解，但他们的解释仍然充满奇妙。

Skinner 和 Kann 首先对溶解在纯液态水中的 He 原子进行了经典分子动力学模拟 [43]。他们的模拟确实表明，溶解的 He 原子在直到最上面一至两层水之前都保持麦克斯韦速率分布；在最上面两层，He 原子在与向外运动的水分子最后几次碰撞中被加速进入真空。我和学生们曾希望测得的 He 速率分布能揭示气体–水相互作用的新特征，但模拟与测量吻合得极好！Skinner 和 Kann 随后更进一步，计算了 He 原子上的平均力势（PMF）。该势等于 He 原子被无限缓慢地拖过界面进入体相时，沿途对所有水分子构型采样得到的自由能。纯水中 He 在 $255 "K"$ 下计算的自由能曲线（PMF）示于图 5。它在体相水中起始较高，下降到气相值：两条渐近线之差等于溶剂化自由能（非常正），在直径 $10 "μm"$ 微射流的过冷 $252 "K"$ 温度下约为 $9.5 "kJ/mol"$。

#figimg("5", "ch27_f05.png", [255 K 下 He 原子从水中被排出的平均力势（PMF）描述。黑色曲线为液态水密度，其 0 距离处为吉布斯分界面。蓝色曲线为计算得到的氦 PMF（溶剂化自由能），绿色曲线为平均力（PMF 的负导数），它在界面区出现尖峰。灰色曲线为由此得到的氦原子动能。对这些曲线，PMF 跨度为 0 至 10 kJ/mol，He 密度平均动能跨度为 $(3\/2)R T = 3.2 "kJ/mol"$ 至约 $1.5 times (3\/2)R T = 4.7 "kJ/mol"$，平均力跨度为 $-0.5$ 至 $+2.3 "kJ/mol/Å"$。1 Å 之后 He 动能的细小降落反映了 He 与表面水分子之间的弱吸引力在 He 原子离开时使其减速。本图改编自参考文献 [43]], width: 52%)

相应地，氦在水中的溶解度是任何气体中最低的，在 $252 "K"$ 时等于 $n_"water" \/ n_"gas" ~ 1\/100$。自由能曲线在表面与体相区之间可能有一个小势垒（$< 0.5 "kJ/mol"$），但在表面至多显示一个非常浅的极小值。这与 N2 或 O2 也不同：它们同样微溶，但与 H2O 的吸引力产生弱吸附势阱（$> 2 "kJ/mol"$）[55]。

那么，He 原子为何以高于麦克斯韦的平动能出现？自由能曲线的负导数正是与 PMF 相关的“平均力”——它是 He 原子无限缓慢穿过液体时作用在其本身上的排斥力！图 5 显示该平均力恰好在 He 原子被加速的界面处出现尖峰 [43]。关键点在于：如果 He 原子确实缓慢穿过界面区，它会在每一点与水分子发生足够多的能量交换碰撞以维持麦克斯韦分布。但 He 原子并不缓慢运动，而且在某一点，当界面密度变得较稀疏（如图 5）且没有足够的 He–H2O 碰撞吸收 He 原子多余能量时，它们就停止平衡。此时 He 原子从 PMF 上“脱离”并进入真空，携带着排斥力赋予的多余能量。某种意义上，当水–水氢键“愈合”到其天然结构时，水分子把侵入的 He 原子“挤”入真空。

我们注意到 PMF 只描述垂直于表面的力。Skinner 和 Kann 还研究了蒸发原子的角分布，并推断垂直分量甚至更加超麦克斯韦，但被亚麦克斯韦的平行分量部分抵消 [56]。这项研究广泛考察了溶质质量和溶质–溶剂吸引力对溶质蒸发的影响，包括证实 H2 是亚麦克斯韦而 Ne 是超麦克斯韦。Williams、Patel 和 Koehler 对 He 从十二烷蒸发的平行模拟给出了一种迷人的“锥与坑”机制：He 原子从表面暴露的锥体中被排出，锥壁可能向内凹成坑，从而把 He 原子从锥中加速 [57, 58]。

从这些研究中浮现出一条经验规则：气体越难溶，PMF 越陡峭，作用在蒸发气体原子上的力越大，He 原子越可能以非麦克斯韦分布出现。因此，He 原子出射能量越高应伴随在不同溶剂中溶解度越低，这是我们在实验中观察到的趋势 [43]。然而，这种相关性并非定量的，因为 PMF 描述的是一个缓慢移动、在穿过溶液时完全平衡并对所有水分子构型采样的溶质原子——正是这一图像在最外层区域因 He–水碰撞不足而失效，才产生了超额动能。相反，聚焦于平均力和界面碰撞提供了一个精致的统计框架，可指导未来研究。

== 8　未来非麦克斯韦探索

氦蒸发实验有哪些潜在新方向？超麦克斯韦 He 蒸发的证明，是我们最接近从周期性固体表面进行 He 原子衍射的一次。我们从液体 He 散射能学到什么，是我和学生 1988 年开始时提出的问题，直到现在才得以回答：从液体超麦克斯韦 He 蒸发反映了作用在液体最外层 He 原子上的力。Skinner 和 Kann 的成功模拟 [43] 表明，纯水和盐水的 He 蒸发也许不会为气体–水相互作用的精细图像增色多少，因为它们已经如此成功地复现了能量分布。但水几乎从来不是纯净的，甚至不只是盐水。海洋、湖泊、气溶胶颗粒和自来水含有众多有机物种，其中许多具有表面活性 [59–61]。我们希望在未来的研究中考察由可溶离子物种（如四丁基溴化铵）和中性物种（如丁醇或戊酸）制备的表面活性剂包覆微射流 [47]。从这些表面活性剂溶液蒸发的氦可能揭示气体如何穿过疏松到紧密堆叠的烷基链（取决于其体相浓度），从而为气体穿过单分子层的传输机制提供信息 [62]。模仿 Cardillo 和 Comsa 小组 [4, 28] 研究 H2 透过金属渗透与解吸的开创性工作也将引人入胜。我们可以在很宽的出射角范围内监测 He 原子穿过功能化有机聚合物薄膜乃至自组装单分子层的平行蒸发。想到斯特恩可能会喜欢这些研究，令人鼓舞——这是把他的“分子射线方法”扩展到真空中液体的延伸，“对此我 [斯特恩] 认为直接性和简洁性是其特征”。

`致谢`　本工作得到美国国家科学基金会（CHE-1152737）和美国空军科学研究办公室的支持。我感谢参与所述项目的众多学生的贡献，包括 Alexis Johnson、Diane Lancaster、Jennifer Faust、Christine Hahn 和 Tom Sobyra，他们都成为微射流大师，并投入无数小时使这些实验工作起来。我还要感谢 Zak Kann 和 Jim Skinner 的丰硕合作，以及教给我们统计力学所能提供的非凡洞见。感谢 Dudley Herschbach 把我引入奥托·斯特恩的生平，感谢 Dudley 和 Peter Toennies 担任奥托·斯特恩会议的名誉主席。特别感谢 Bretislav Friedrich 和 Horst Schmidt-Böcking 组织并指导会议的各个方面，涵盖科学、历史、哲学、音乐、科学普及以及一次令人眩目的莱茵河之旅。奥托·斯特恩通过深情的致敬、历史课程以及他创立的分子射线技术惊人丰富的应用跃然纸上。我们都瞥见了一个多维的人——一位极具洞见和无畏的科学家，以及在黑暗时代杰出而有道德的导师。他的言行已成为恒久的伴侣。

== 参考文献

#refs[
#ref(1, [O. Stern, A direct measurement of thermal molecular speed. Z. Phys. 2, 49–56 (1920)])
#ref(2, [O. Stern, Addition to my work “a direct measurement of thermal molecular speed”. Z. Phys. 3, 417–421 (1920)])
#ref(3, [I. Estermann, O.C. Simpson, O. Stern, The free fall of atoms and the measurement of the velocity distribution in a molecular beam of cesium atoms. Phys. Rev. 71, 238–249 (1947)])
#ref(4, [G. Comsa, R. David, Dynamical parameters of desorbing molecules. Surf. Sci. Rep. 5, 145–198 (1985)])
#ref(5, [A.H. Persad, C.A. Ward, Expressions for the evaporation and condensation coefficients in the Hertz–Knudsen relation. Chem. Rev. 116, 7727–7767 (2016)])
#ref(6, [J.C. Maxwell, Illustrations of the dynamical theory of gases—Part I. On the motions and collisions of perfectly elastic spheres. London, Edinburgh Dublin Phil. Mag. J. Sci. 19, 19–32 (1860)])
#ref(7, [J.C. Maxwell, VII. On stresses in rarefied gases arising from inequalities of temperature. Phil. Trans. 170, 231–256 (1879)])
#ref(8, [I. Estermann, O. Stern, Diffraction of molecular beams. Z. Phys. 61, 95–125 (1930)])
#ref(9, [J.A. Barker, D.J. Auerbach, Gas-surface interactions and dynamics; thermal energy atomic and molecular beam studies. Surf. Sci. Rep. 4, 1–99 (1985)])
#ref(10, [S.T. Ceyer, New mechanisms for chemical at surfaces. Science 249, 133–139 (1990)])
#ref(11, [C.T. Rettner, D.J. Auerbach, J.C. Tully, A.W. Kleyn, Chemical dynamics at the gas-surface interface. J. Phys. Chem. 100, 13021–13033 (1996)])
#ref(12, [G.M. Nathanson, Molecular beam studies of gas-liquid interfaces. Ann. Rev. Phys. Chem. 55, 231–255 (2004)])
#ref(13, [J.W. Lu, B.S. Day, L.R. Fiegland, E.D. Davis, W.A. Alexander, D. Troya, J.R. Morris, Interfacial energy exchange and reaction dynamics in collisions of gases on model organic surfaces. Prog. Surf. Sci. 87, 221–252 (2012)])
#ref(14, [H. Chadwick, R.D. Beck, Quantum state resolved gas-surface reaction dynamics experiments: a tutorial review. Chem. Soc. Rev. 45, 3576–3594 (2016)])
#ref(15, [M.A. Tesa-Serrate, E.J. Smoll, T.K. Minton, K.G. McKendrick, Atomic and molecular collisions at liquid surfaces, in Ann. Rev. Phys. Chem., vol. 67, ed. by M.A. Johnson, T.J. Martinez (2016), pp. 515–540])
#ref(16, [C.H. Hoffman, D.J. Nesbitt, Quantum state resolved 3D velocity map imaging of surface scattered molecules: incident energy effects in HCl plus self-assembled monolayer collisions. J. Phys. Chem. C 120, 16687–16698 (2016)])
#ref(17, [F. Zaera, Use of molecular beams for kinetic measurements of chemical reactions on solid surfaces. Surf. Sci. Rep. 72, 59–104 (2017)])
#ref(18, [W.A. Alexander, Particle beam scattering from the vacuum-liquid interface, in Physical Chemistry of Gas-Liquid Interfaces, ed. by J.A. Faust, J.E. House (Elsevier, The Netherlands, 2018), pp. 195–234])
#ref(19, [C.T. Rettner, D.J. Auerbach, Distinguishing the direct and indirect products of a gas-surface reaction. Science 263, 365–367 (1994)])
#ref(20, [K.W. Kolasinski, Surface Science: Foundations of Catalysis and Nanoscience, 3rd edn. (Wiley, United Kingdom, 2012). Ch. 3])
#ref(21, [J.E. Hurst, C.A. Becker, J.P. Cowin, K.C. Janda, L. Wharton, D.J. Auerbach, Observation of direct inelastic scattering in the presence of trapping-desorption scattering—XE ON Pt(111). Phys. Rev. Lett. 43, 1175–1177 (1979)])
#ref(22, [M.E. Saecker, G.M. Nathanson, Collisions of protic and aprotic gases with hydrogen-bonding and hydrocarbon liquids. J. Chem. Phys. 99, 7056–7075 (1993)])
#ref(23, [I. Langmuir, The constitution and fundamental properties of solids and liquids part I solids. J. Am. Chem. Soc. 38, 2221–2295 (1916)])
#ref(24, [D.F. Padowitz, S.J. Sibener, Sublimation of nitric oxide films—rotation and angular distributions of desorbing molecules. Surf. Sci. 217, 233–246 (1989)])
#ref(25, [H.A. Michelsen, C.T. Rettner, D.J. Auerbach, R.N. Zare, Effect of rotation on the translational and vibrational energy dependence of the dissociative adsorption of D2 on Cu(111). J. Chem. Phys. 98, 8294–8307 (1993)])
#ref(26, [M.J. Weida, J.M. Sperhac, D.J. Nesbitt, Sublimation dynamics of CO2 thin films: a high resolution diode laser study of quantum state resolved sticking coefficients. J. Chem. Phys. 105, 749–766 (1996)])
#ref(27, [P. Varilly, D. Chandler, Water evaporation: a transition path sampling study. J. Phys. Chem. B 117, 1419–1428 (2013)])
#ref(28, [M.J. Cardillo, M. Balooch, R.E. Stickney, Detailed balancing and quasi-equilibrium in adsorption of hydrogen on copper. Surf. Sci. 50, 263–278 (1975)])
#ref(29, [J.C. Tully, Dynamics of gas-surface interactions: thermal desorption of Ar and Xe from platinum. Surf. Sci. 111, 461–478 (1981)])
#ref(30, [C.T. Rettner, E.K. Schweizer, C.B. Mullins, Desorption and trapping of argon at a 2H–W(100) surface and a test of the applicability of detailed balance to a nonequilibrium system. J. Chem. Phys. 90, 3800–3813 (1989)])
#ref(31, [E.K. Grimmelmann, J.C. Tully, M.J. Cardillo, Hard-cube model analysis of gas-surface energy accommodation. J. Chem. Phys. 72, 1039–1043 (1980)])
#ref(32, [M.E. King, G.M. Nathanson, M.A. Hanninglee, T.K. Minton, Probing the microscopic corrugation of liquid surfaces with gas-liquid collisions. Phys. Rev. Lett. 70, 1026–1029 (1993)])
#ref(33, [M.E. Saecker, G.M. Nathanson, Collisions of protic and aprotic gases with a perfluorinated liquid. J. Chem. Phys. 100, 3999–4005 (1994)])
#ref(34, [B.G. Perkins, D.J. Nesbitt, Quantum-state-resolved CO2 scattering dynamics at the gas-liquid interface: Incident collision energy and liquid dependence. J. Phys. Chem. B 110, 17126–17137 (2006)])
#ref(35, [T.Y. Yan, W.L. Hase, J.C. Tully, A washboard with moment of inertia model of gas-surface scattering. J. Chem. Phys. 120, 1031–1043 (2004)])
#ref(36, [W.A. Alexander, J.M. Zhang, V.J. Murray, G.M. Nathanson, T.K. Minton, Kinematics and dynamics of atomic-beam scattering on liquid and self-assembled monolayer surfaces. Faraday Discuss. 157, 355–374 (2012)])
#ref(37, [T.B. Sobyra, M.P. Melvin, G.M. Nathanson, Liquid microjet measurements of the entry of organic acids and bases into salty water. J. Phys. Chem. C 121, 20911–20924 (2017)])
#ref(38, [M. Manning, J.A. Morgan, D.J. Castro, G.M. Nathanson, Examination of liquid metal surfaces through angular and energy measurements of inert gas collisions with liquid Ga, In, and Bi. J. Chem. Phys. 119, 12593–12604 (2003)])
#ref(39, [J.R. Morris, P. Behr, M.D. Antman, B.R. Ringeisen, J. Splan, G.M. Nathanson, Molecular beam scattering from supercooled sulfuric acid: collisions of HCl, HBr, and HNO3 with 70 wt % D2SO4. J. Phys. Chem. A 104, 6738–6751 (2000)])
#ref(40, [A.H. Muenter, J.L. DeZwaan, G.M. Nathanson, Collisions of DCl with pure and salty glycerol: enhancement of interfacial D → H exchange by dissolved NaI. J. Phys. Chem. B 110, 4881–4891 (2006)])
#ref(41, [S.M. Brastad, G.M. Nathanson, Molecular beam studies of HCl dissolution and dissociation in cold salty water. Phys. Chem. Chem. Phys. 13, 8284–8295 (2011)])
#ref(42, [D.K. Lancaster, A.M. Johnson, K. Kappes, G.M. Nathanson, Probing gas–liquid interfacial dynamics by helium evaporation from hydrocarbon liquids and jet fuels. J. Phys. Chem. A 14613–14623 (2015)])
#ref(43, [C. Hahn, Z.R. Kann, J.A. Faust, J.L. Skinner, G.M. Nathanson, Super-Maxwellian Helium evaporation from pure and salty water. J. Chem. Phys. 144 (2016)])
#ref(44, [B.R. Ringeisen, A.H. Muenter, G.M. Nathanson, Collisions of HCl, DCl, and HBr with liquid glycerol: gas uptake, D → H exchange, and solution thermodynamics. J. Phys. Chem. B 106, 4988–4998 (2002)])
#ref(45, [L.P. Dempsey, J.A. Faust, G.M. Nathanson, Near-interfacial halogen atom exchange in collisions of Cl2 with 2.7 M NaBr-glycerol. J. Phys. Chem. B 116, 12306–12318 (2012)])
#ref(46, [M.A. Shaloski, J.R. Gord, S. Staudt, S.L. Quinn, T.H. Bertram, G.M. Nathanson, Reactions of N2O5 with salty and surfactant-coated glycerol: interfacial conversion of Br- to Br2 mediated by alkylammonium cations. J. Phys. Chem. A 121, 3708–3719 (2017)])
#ref(47, [T.B. Sobyra, H. Pliszka, T.H. Bertram, G.M. Nathanson, Production of Br2 from N2O5 and Br- in salty and surfactant-coated water microjets. J. Phys. Chem. A 123, 8942–8953 (2019)])
#ref(48, [T. Krebs, G.M. Nathanson, Reactive collisions of sulfur dioxide with molten carbonates. Proc. Natl. Acad. Sci. U.S.A. 107, 6622–6627 (2010)])
#ref(49, [D.K. Lancaster, A.M. Johnson, D.K. Burden, J.P. Wiens, G.M. Nathanson, Inert gas scattering from liquid hydrocarbon microjets. J. Chem. Phys. Lett. 4, 3045–3049 (2013)])
#ref(50, [A.M. Johnson, D.K. Lancaster, J.A. Faust, C. Hahn, A. Reznickova, G.M. Nathanson, Ballistic evaporation and solvation of helium atoms at the surfaces of protic and hydrocarbon liquids. J. Phys. Chem. Lett. 5, 3914–3918 (2014)])
#ref(51, [M. Faubel, T. Kisters, Non-equilibrium molecular evaporation of carboxylic acid dimers. Nature 339, 527–529 (1989)])
#ref(52, [J.A. Faust, G.M. Nathanson, Microjets and coated wheels: versatile tools for exploring collisions and reactions at gas-liquid interfaces. Chem. Soc. Rev. 45, 3609–3620 (2016)])
#ref(53, [M. Faubel, S. Schlemmer, J.P. Toennies, A molecular beam study of the evaporation of water from a liquid jet. Z. Phys. D. 10, 269–277 (1988)])
#ref(54, [M. Faubel, Photoelectron spectroscopy at liquid surfaces, in Photoionization and Photodetachment: Part I, vol. 10A, ed. by C.-Y. Ng (World Scientific, Singapore, 2000), pp. 634–690])
#ref(55, [R. Vácha, P. Slavíček, M. Mucha, B.J. Finlayson-Pitts, P. Jungwirth, Adsorption of atmospherically relevant gases at the air/water interface: free energy profiles of aqueous solvation of N2, O2, O3, OH, H2O, HO2, and H2O2. J. Phys. Chem. A 108, 11573–11579 (2004)])
#ref(56, [Z.R. Kann, J.L. Skinner, Sub- and super-Maxwellian evaporation of simple gases from liquid water. J. Chem. Phys. 144, 154701 (2016)])
#ref(57, [S.V.P. Koehler, M.A. Williams, MD simulations of He evaporating from dodecane. Chem. Phys. Lett. 629, 53–57 (2015)])
#ref(58, [E.H. Patel, M.A. Williams, S.P.K. Koehler, Kinetic energy and angular distributions of He and Ar atoms evaporating from liquid dodecane. J. Phys. Chem. B 121, 233–239 (2017)])
#ref(59, [R.E. Cochran, O. Laskina, J.V. Trueblood, A.D. Estillore, H.S. Morris, T. Jayarathne, C.M. Sultana, C. Lee, P. Lin, J. Laskin, A. Laskin, J.A. Dowling, Z. Qin, C.D. Cappa, T.H. Bertram, A.V. Tivanski, E.A. Stone, K.A. Prather, V.H. Grassian, Molecular diversity of sea spray aerosol particles: impact of ocean biology on particle composition and hygroscopicity. Chem 2, 655–667 (2017)])
#ref(60, [T.H. Bertram, R.E. Cochran, V.H. Grassian, E.A. Stone, Sea spray aerosol chemical composition: elemental and molecular mimics for laboratory studies of heterogeneous and multiphase reactions. Chem. Soc. Rev. 47, 2374–2400 (2018)])
#ref(61, [K. Jardak, P. Drogui, R. Daghrir, Surfactants in aquatic and terrestrial environment: occurrence, behavior, and treatment processes. Environ. Sci. Pollut. Res. 23, 3195–3216 (2016)])
#ref(62, [G.T. Barnes, Permeation through Monolayers. Colloids Surf. A 126, 149–158 (1997)])
]

#notebox[开放获取　本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0）许可开放获取，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者和来源、提供许可协议链接并说明是否作出修改。本章中的图片或其他第三方材料均包含在本章知识共享许可之内，除非在材料署名中另有说明。]
