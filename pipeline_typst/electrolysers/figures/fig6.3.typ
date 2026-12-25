// 图 6.3：多孔电极有效电导率 κ/κ_m 随孔隙率 ε 的变化（文献数据与 Maxwell、Bruggeman 模型对比）
// 横轴 ε ∈ [0, 1]，纵轴 κ/κ_m ∈ [0, 1]；实线 Maxwell、虚线 Bruggeman；
// 图例：Slawinski ○、Clark +、Meredith □、DeLaRue (multi) ●、Neal and Nader ■、DeLaRue (mono) △。原图 1154 × 840 px
#set page(width: 13.5cm, height: 13.5 * 840 / 1154 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1154
#let H = 840
#let CW = 13.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-or = rgb("#f8caac")       // Slawinski
#let c-plus = rgb("#698ece")     // Clark
#let c-yel = rgb("#ffe699")      // Meredith
#let c-db = rgb("#4472c3")       // DeLaRue (multi)
#let c-bsq = rgb("#5b9ad4")      // Neal and Nader
#let c-tril = rgb("#dae2f2")     // DeLaRue (mono)

// 坐标映射：数据 (ε, v) → 像素
#let X(x0, e) = x0 + e * 856
#let Y(y0, v) = y0 - v * 607

// 实心圆点
#let dot(cx, cy, r, col) = draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
// 实心方块
#let sq(cx, cy, side, col) = draw.rect(P(cx - side / 2, cy - side / 2), P(cx + side / 2, cy + side / 2), fill: col, stroke: none)
// 实心正三角形（顶点朝上）
#let tri(cx, cy, side, col) = {
  let h = side * 0.866
  draw.line(P(cx, cy - h * 0.6), P(cx - side / 2, cy + h * 0.4), P(cx + side / 2, cy + h * 0.4),
    close: true, fill: col, stroke: none)
}
// 加号
#let plus(cx, cy, arm, col) = {
  draw.line(P(cx - arm, cy), P(cx + arm, cy), stroke: 1.1pt + col)
  draw.line(P(cx, cy - arm), P(cx, cy + arm), stroke: 1.1pt + col)
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框（绘图区 x: 202..1058, y: 67..674）
  draw.rect(P(202, 67), P(1058, 674), stroke: 1.6pt + c-ink)

  // x 轴刻度：主刻度 0.2（长 11px），次刻度 0.05（长 6px）
  for k in range(0, 21) {
    let x = 202 + 856 * k / 20
    let len = if calc.rem(k, 4) == 0 { 11 } else { 6 }
    draw.line(P(x, 674), P(x, 674 - len), stroke: 1.3pt + c-ink)
  }
  // y 轴刻度：每 0.1 一格，长 14px
  for k in range(0, 11) {
    let y = 674 - 607 * k / 10
    draw.line(P(202, y), P(202 + 14, y), stroke: 1.3pt + c-ink)
  }

  // Maxwell 模型（实线）：κ/κ_m = 2(1-ε)/(2+ε)
  let maxwell = range(0, 41).map(i => {
    let e = i / 40
    (X(202, e), Y(674, 2 * (1 - e) / (2 + e)))
  })
  draw.line(..maxwell.map(((a, b)) => P(a, b)), stroke: 1.4pt + c-ink)

  // Bruggeman 模型（虚线）：κ/κ_m = (1-ε)^{3/2}
  let brug = range(0, 41).map(i => {
    let e = i / 40
    (X(202, e), Y(674, calc.pow(1 - e, 1.5)))
  })
  draw.line(..brug.map(((a, b)) => P(a, b)),
    stroke: (paint: c-ink, thickness: 1.4pt, dash: (9pt, 5pt)))

  // 模型名（沿曲线方向倾斜）
  draw.content(P(735, 438), text(size: 16pt, rotate(-31deg, reflow: true)[麦克斯韦]), anchor: "center")
  draw.content(P(712, 512), text(size: 16pt, rotate(-31deg, reflow: true)[布鲁格曼]), anchor: "center")

  // ---- 数据点（按原图逐个量取；重叠处按可见位置重建）----
  // Slawinski：浅橙圆点
  for (cx, cy) in ((250, 148), (272, 160), (304, 182), (318, 198), (338, 226),
    (362, 244), (379, 254), (408, 280), (449, 317), (480, 340), (518, 372),
    (564, 402), (608, 440), (647, 460), (671, 481), (696, 501), (743, 523)) {
    dot(cx, cy, 11, c-or)
  }
  // Clark：蓝色加号
  for (cx, cy) in ((714, 499), (752, 512), (774, 523), (794, 531), (881, 599),
    (896, 606), (908, 614), (923, 619), (938, 628), (952, 634), (965, 644),
    (980, 650), (995, 656), (1010, 661)) {
    plus(cx, cy, 11, c-plus)
  }
  // Meredith：黄色方块
  for (cx, cy) in ((221, 90), (250, 112), (267, 135), (300, 168), (318, 183),
    (348, 205), (373, 234), (394, 259), (416, 276), (450, 293), (472, 312),
    (496, 329), (516, 348), (536, 363)) {
    sq(cx, cy, 22, c-yel)
  }
  // DeLaRue (multi)：深蓝圆点
  for (cx, cy) in ((244, 112), (326, 197), (343, 213), (434, 299), (486, 340), (549, 395)) {
    dot(cx, cy, 10, c-db)
  }
  // Neal and Nader：蓝色方块
  for (cx, cy) in ((733, 505), (761, 522), (782, 535), (797, 546), (813, 556), (835, 566)) {
    sq(cx, cy, 20, c-bsq)
  }
  // DeLaRue (mono)：浅蓝三角形
  for (cx, cy) in ((291, 164), (377, 243), (427, 290), (462, 318), (505, 350),
    (548, 378), (590, 416), (631, 444)) {
    tri(cx, cy, 25, c-tril)
  }

  // ---- 图例（右上方，标记在 x=656，文字自 x=710 起）----
  dot(656, 104, 11, c-or)
  plus(656, 152, 12, c-plus)
  sq(656, 192, 22, c-yel)
  dot(658, 236, 10, c-db)
  sq(656, 276, 20, c-bsq)
  tri(656, 324, 25, c-tril)
  draw.content(P(704, 104), text(size: 15pt)[斯拉文斯基], anchor: "west")
  draw.content(P(704, 152), text(size: 15pt)[克拉克], anchor: "west")
  draw.content(P(704, 196), text(size: 15pt)[梅雷迪思], anchor: "west")
  draw.content(P(704, 240), text(size: 15pt)[DeLaRue（复极式）], anchor: "west")
  draw.content(P(704, 284), text(size: 15pt)[尼尔和纳德], anchor: "west")
  draw.content(P(704, 328), text(size: 15pt)[DeLaRue（单极式）], anchor: "west")

  // ---- 轴标题与刻度数字 ----
  draw.content(P(88, 308), text(size: 16pt)[$frac(kappa, kappa_"m")$], anchor: "center")
  draw.content(P(600, 778), text(size: 16pt)[$epsilon$ [-] ], anchor: "center")
  // x 轴数字
  draw.content(P(202, 715), text(size: 15pt)[0], anchor: "center")
  draw.content(P(375, 715), text(size: 15pt)[0.2], anchor: "center")
  draw.content(P(545, 715), text(size: 15pt)[0.4], anchor: "center")
  draw.content(P(715, 715), text(size: 15pt)[0.6], anchor: "center")
  draw.content(P(885, 715), text(size: 15pt)[0.8], anchor: "center")
  draw.content(P(1055, 715), text(size: 15pt)[1], anchor: "center")
  // y 轴数字
  draw.content(P(176, 674), text(size: 15pt)[0], anchor: "east")
  draw.content(P(176, 553), text(size: 15pt)[0.2], anchor: "east")
  draw.content(P(176, 431), text(size: 15pt)[0.4], anchor: "east")
  draw.content(P(176, 310), text(size: 15pt)[0.6], anchor: "east")
  draw.content(P(176, 188), text(size: 15pt)[0.8], anchor: "east")
  draw.content(P(176, 67), text(size: 15pt)[1], anchor: "east")
})
