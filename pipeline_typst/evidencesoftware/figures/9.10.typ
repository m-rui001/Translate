// =====================================================================
// 图 9.10 —— shapiro.test 正确拒绝/接受正态性的概率
// 原图：figures/9.10.png（750×746 px）
// 横轴：数据集中的项目（0–50）；纵轴：正确决策概率（0.0–1.0）。
// 十字点：指数（红）、均匀（绿）、对数正态（青）、正态（紫）；图例在左上。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.8
#let u = W / 750
#set page(width: W*1cm, height: 746 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff2020")
#let GR = rgb("#60e020")
#let CY = rgb("#20e0e0")
#let PU = rgb("#6030ff")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 7.3) * 43758.5453; v - calc.floor(v) }

#let plus(x, y, col, s: 9) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: 1.8pt + col)
  draw.line(P(x, y - s), P(x, y + s), stroke: 1.8pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(750, 746), fill: white, stroke: none)
  let x0 = 108
  let x1 = 718
  let y0 = 42
  let y1 = 660
  let X(t) = x0 + t / 50 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.6pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.6pt + K)
  for t in (0, 10, 20, 30, 40, 50) {
    draw.line(P(X(t), y1 - 8), P(X(t), y1), stroke: 1.3pt + K)
    draw.content(P(X(t), y1 + 28), text(size: 11pt)[#t], anchor: "center")
  }
  for (v, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 1.3pt + K)
    draw.content(P(x0 - 12, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P(420, 712), text(size: 12.5pt)[数据集中的项目], anchor: "center")
  draw.content(P(44, 350), text(size: 12.5pt, rotate(-90deg, reflow: true)[正确决策概率]), anchor: "center")
  // 数据点
  let funcs = (
    (RD, x => 1 / (1 + calc.exp(-(x - 10.5) / 2.8))),
    (GR, x => calc.min(1, 0.05 + 0.015 * x)),
    (CY, x => 1 / (1 + calc.exp(-(x - 7.0) / 2.4))),
    (PU, x => 0.035 + 0.0004 * x),
  )
  for (k, (col, fn)) in funcs.enumerate() {
    for i in range(0, 48) {
      let t = i + 0.5 + 0.3 * (rnd(k * 100 + i + 3) - 0.5)
      let v = fn(t) + 0.05 * (rnd(k * 100 + i + 40) - 0.5)
      let vv = calc.max(0.005, calc.min(1.0, v))
      plus(X(t), Y(vv), col)
    }
  }
  // 图例（左上）
  let lx = X(4.2)
  for (i, (col, lab)) in ((RD, "指数"), (GR, "均匀"), (CY, "对数正态"), (PU, "正态")).enumerate() {
    let ly = 0.955 - i * 0.065
    draw.rect(P(lx, Y(ly) + 11), P(lx + 26, Y(ly) - 11), fill: col, stroke: 1.6pt + K)
    draw.content(P(lx + 40, Y(ly)), text(size: 12pt)[#lab], anchor: "west")
  }
})
