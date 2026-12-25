// =====================================================================
// 图 15.11 —— 不同组织/样品中峰值声压随源强的双对数关系（多组数据）
// 原图：figures/fig_15.11.png（749×617 px）
//   双对数坐标：纵轴 Pressure (MPa)（0.01–100），横轴 Source Intensity (W cm⁻²)（0.01–1000）
//   多条实线/虚线对应不同组织（Water、Liver、Fat、Brain、Kidney 等），
//   图例置于左上；曲线均呈低源强线性、高源强饱和的形态
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 749
#let H = 617
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 框：log x∈[-2,3] → px 95..730；log y∈[-2,2] → px 550..25
#let X(x) = 95 + (730 - 95) * (calc.log(x, base: 10) + 2) / 5
#let Y(v) = 550 - (550 - 25) * (calc.log(v, base: 10) + 2) / 4

// 饱和曲线组：不同 a / s0
#let curve(x, a, p, s0, q) = a * calc.pow(x, p) / (1 + calc.pow(x / s0, q))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(95, 25), P(95, 550), stroke: 1.4pt)
  draw.line(P(95, 550), P(735, 550), stroke: 1.4pt)

  // 纵轴刻度 100,10,1,0.1,0.01
  for (lab, v) in (("100", 100), ("10", 10), ("1", 1), ("0.1", 0.1), ("0.01", 0.01)) {
    draw.line(P(95, Y(v)), P(83, Y(v)), stroke: 1.2pt)
    draw.content(P(76, Y(v)), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  // 对数副刻度
  for d in range(-2, 2) {
    for m in range(2, 10) {
      let v = calc.pow(10, d) * m
      draw.line(P(95, Y(v)), P(89, Y(v)), stroke: 0.7pt)
    }
  }
  draw.content(P(24, 290), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[声压（MPa）]), anchor: "center")
  // 横轴刻度 0.01..1000
  for (lab, x) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100), ("1000", 1000)) {
    draw.line(P(X(x), 550), P(X(x), 538), stroke: 1.2pt)
    draw.content(P(X(x), 574), text(size: 10pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(415, 604), text(size: 11pt, weight: "bold")[Source Intensity (W cm#super[-2])], anchor: "center")

  // 六条曲线（5 条实线 + 1 条虚线）
  for (a, p, s0, q, dsh) in ((1.3, 0.46, 55, 0.72, ()), (1.05, 0.45, 65, 0.72, ()), (0.85, 0.45, 80, 0.74, ()), (0.70, 0.44, 100, 0.75, ()), (0.55, 0.44, 130, 0.76, (5pt, 4pt))) {
    let pts = ()
    for i in range(0, 261) {
      let x = 0.02 * calc.pow(50000, i / 260)
      if x > 1000 { break }
      pts.push((X(x), Y(curve(x, a, p, s0, q))))
    }
    pl(pts, stroke: 1.6pt, dash: dsh)
  }

  // 图例（左上）
  draw.rect(P(120, 42), P(380, 185), stroke: 1.4pt)
  let names = ("水", "肝", "脂肪", "脑", "肾")
  for (i, name) in names.enumerate() {
    let y = 62 + i * 25
    if i == 4 {
      draw.line(P(135, y), P(180, y), stroke: (paint: black, thickness: 1.4pt, dash: (5pt, 4pt)))
    } else {
      draw.line(P(135, y), P(180, y), stroke: 1.5pt)
    }
    draw.content(P(192, y), text(size: 10.5pt, weight: "bold")[#name], anchor: "west")
  }
})
