// =====================================================================
// 图 3.6 —— 选择与遗传漂变对固定概率的影响（二维热图）
// 原图：pipeline_typst/bacterialgenomes/figures/fig3.6.png（1100×1100 左右）
// 横轴 Log10(-s)（0.0–1.7），纵轴 Log10 Ne（1.0–12.0）；
// 颜色表示 Log10(P)（深蓝 -20 → 白 → 黄 -1.3），黑色表示 P=1（中性/漂变主导区）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1100
#set page(width: W * 1cm, height: 1100 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 颜色映射：t=0 深蓝，t=0.5 白，t=1 黄；t<0 黑色
#let blend(a, b, f) = rgb(
  int(a.at(0) + (b.at(0) - a.at(0)) * f),
  int(a.at(1) + (b.at(1) - a.at(1)) * f),
  int(a.at(2) + (b.at(2) - a.at(2)) * f),
)
#let colmap(d) = {
  if d <= 0 { rgb("#000000") }
  else {
    let t = calc.exp(-d * 1.45)
    if t < 0.5 { blend((0, 0, 139), (255, 255, 255), t / 0.5) }
    else { blend((255, 255, 255), (255, 255, 0), (t - 0.5) / 0.5) }
  }
}

// 绘图区：x 0.0..1.75 → 74..1068；y 1.0..12.0 → 1020..74
#let px(x) = 74 + x / 1.75 * (1068 - 74)
#let py(y) = 1020 - (y - 1.0) / 11 * (1020 - 74)

#context canvas({
  draw.rect(P(0, 0), P(1100, 1100), fill: white, stroke: none)

  // 热图网格
  let nx = 110
  let ny = 86
  for i in range(nx) {
    let x0 = i / nx * 1.75
    let x1 = (i + 1) / nx * 1.75
    let xm = (x0 + x1) / 2
    for j in range(ny) {
      let y0 = 1.0 + j / ny * 11
      let y1 = 1.0 + (j + 1) / ny * 11
      let ym = (y0 + y1) / 2
      // 黑色边界：在 y 较大且 x 较大处（约 y > 12.4 - 6.6*x）
      let d = (12.45 - 6.6 * xm) - ym
      let c = colmap(d)
      draw.rect(P(74 + i / nx * 994, 1020 - (j + 1) / ny * 946), P(74 + (i + 1) / nx * 994, 1020 - j / ny * 946), fill: c, stroke: none)
    }
  }

  // 坐标轴
  draw.line(P(74, 74), P(74, 1020), stroke: 1pt)
  draw.line(P(74, 1020), P(1068, 1020), stroke: 1pt)
  // y 轴刻度（1.0..12.0 每 0.1）
  for k in range(0, 111, step: 10) {
    let v = 1.0 + k / 10
    let yy = py(v)
    draw.line(P(74, yy), P(68, yy), stroke: 0.5pt)
    draw.content(P(64, yy), text(size: 4.4pt)[#(calc.round(v, digits: 1))], anchor: "east")
  }
  // x 轴刻度（0.0..1.7 每 0.05）
  for k in range(0, 35) {
    let v = k * 0.05
    let xx = px(v)
    draw.line(P(xx, 1020), P(xx, 1026), stroke: 0.5pt)
    draw.content(P(xx, 1036), text(size: 4.4pt, rotate(90deg, reflow: true)[#(calc.round(v, digits: 2))]), anchor: "center")
  }
  // 轴标题
  draw.content(P(570, 1080), text(size: 13pt)[Log₁₀(-s)], anchor: "center")
  draw.content(P(24, 550), text(size: 13pt, rotate(-90deg, reflow: true)[Log₁₀Ne]), anchor: "center")

  // 顶部色标
  draw.content(P(96, 22), text(size: 16pt)[Log₁₀P], anchor: "west")
  for i in range(56) {
    let t = i / 55
    let c = if t < 0.5 { blend((0, 0, 139), (255, 255, 255), t / 0.5) } else { blend((255, 255, 255), (255, 255, 0), (t - 0.5) / 0.5) }
    draw.rect(P(96 + i * 2, 50), P(98 + i * 2, 60), fill: c, stroke: none)
  }
  draw.content(P(80, 55), text(size: 6pt)[-20], anchor: "east")
  draw.content(P(210, 55), text(size: 6pt)[-1.3], anchor: "west")
})
