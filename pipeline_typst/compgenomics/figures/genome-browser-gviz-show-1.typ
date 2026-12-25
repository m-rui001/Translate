// 全基因组范围的 CTCF 信号 track（Gviz 风格）：顶部染色体示意条与蓝色覆盖度峰。原图 1536×576。
#set page(width: 15cm, height: 5.625cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1536
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 576), fill: white, stroke: none)
  // 顶部灰色染色体条
  draw.line(P(130, 40), P(1495, 40), stroke: 24pt + rgb("#c8c2a8"))
  draw.line(P(138, 44), P(1495, 44), stroke: 6pt + rgb("#b0aa90"))
  // 染色体条上的刻度（10 mb / 30 mb / 70 mb）
  for (x, lab) in ((410, "10 mb"), (1000, "30 mb"), (1310, "70 mb")) {
    draw.line(P(x, 24), P(x, 44), stroke: 1.6pt + rgb("#555555"))
    draw.content(P(x, 14), text(size: 9pt)[#lab], anchor: "center")
  }
  // 左侧黑色轨标签
  draw.rect(P(0, 60), P(104, 560), fill: black, stroke: none)
  draw.content(P(34, 300), text(size: 15pt, fill: white, rot(-90deg, reflow: true)[CTCF]), anchor: "center")
  // 白色绘图区
  draw.rect(P(108, 62), P(1530, 552), fill: white, stroke: none)
  // 纵轴（黑条上的白色刻度）
  for (v, yy) in ((0, 542), (50, 452), (100, 368), (150, 284), (200, 200), (250, 116)) {
    draw.line(P(84, yy), P(108, yy), stroke: 2.0pt + white)
    draw.content(P(72, yy), text(size: 15pt, fill: white)[#v], anchor: "center")
  }
  draw.line(P(112, 542), P(1530, 542), stroke: 2.0pt + white)
  // 蓝色覆盖度尖峰：前 1/4 低，后 3/4 密集高尖峰
  let x0 = 188
  let x1 = 1524
  let base_y = 542
  for i in range(700) {
    let t = i / 699
    let x = x0 + (x1 - x0) * t
    let h_raw = 0.0
    if t > 0.30 { h_raw = 0.25 * rnd(i, 1) + if rnd(i, 2) > 0.45 { 0.3 + 0.65 * calc.pow(rnd(i, 3), 1.3) } else { 0 } }
    if t < 0.25 { h_raw = if rnd(i, 4) > 0.96 { 0.12 * rnd(i, 5) } else { 0.01 } }
    // 一些确定的显著峰
    if (i == 240) { h_raw = 0.64 }
    if (i == 395) { h_raw = 0.78 }
    if (i == 600) { h_raw = 0.97 }
    if (i == 430) { h_raw = 0.6 }
    let h = h_raw * 430
    if h > 4 { draw.line(P(x, base_y), P(x, base_y - h), stroke: 1.0pt + rgb("#1a7ae0")) }
  }
  draw.line(P(x0, base_y), P(x1, base_y), stroke: 1.6pt + rgb("#1a7ae0"))
})
