// =====================================================================
// 图 9.14 —— 将四个分布拟合到 3n+1 程序长度数据
// 原图：figures/9.14.png（758×517 px）
// 灰色直方图 + 四条拟合曲线：正态（红）、泊松（绿）、对数正态（青）、负二项（紫）。
// 横轴：代码行数（0–120）；纵轴：程序数（0–300）；图例在右上角。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.5
#let u = W / 758
#set page(width: W*1cm, height: 517 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GRY = rgb("#b8b8b8")
#let RD = rgb("#d04040")
#let GR = rgb("#28a040")
#let CY = rgb("#20a0a8")
#let PUR = rgb("#8030a8")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 8.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(758, 517), fill: white, stroke: none)
  let x0 = 80; let y0 = 30; let x1 = 710; let y1 = 410
  let X(v) = x0 + v / 120 * (x1 - x0)
  let Y(v) = y1 - v / 300 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for v in (0, 20, 40, 60, 80, 100, 120) {
    draw.line(P(X(v), y1), P(X(v), y1 + 6), stroke: 1pt + K)
    draw.content(P(X(v), y1 + 22), [#v], anchor: "center")
  }
  for v in (0, 50, 100, 150, 200, 250, 300) {
    draw.line(P(x0 - 6, Y(v)), P(x0, Y(v)), stroke: 1pt + K)
    draw.content(P(x0 - 10, Y(v)), [#v], anchor: "east")
  }
  // 直方图（右偏）
  let hist(x) = 238 * calc.exp(-calc.pow((x - 26) / 15, 2) / 2) + 55 * calc.exp(-calc.pow((x - 58) / 18, 2) / 2)
  for b in range(40) {
    let xv = b * 3
    let hh = calc.max(4, hist(xv + 1.5) * (0.86 + 0.28 * rnd(b + 5)))
    draw.rect(P(X(xv), Y(calc.min(300, hh))), P(X(xv + 3), y1), fill: GRY, stroke: 0.5pt + rgb("#666666"))
  }
  // 四条拟合曲线
  let mk(fn, col) = {
    let pts = ()
    for i in range(0, 121) {
      let xv = i
      let v = calc.max(0, fn(xv))
      pts.push(P(X(xv), Y(calc.min(300, v))))
    }
    for i in range(120) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.7pt + col) }
  }
  mk(xv => 225 * calc.exp(-calc.pow((xv - 28) / 16, 2) / 2), RD)
  mk(xv => 300 * calc.exp(-calc.pow(xv - 42, 2) / (2 * 42)), GR)
  mk(xv => 165 * calc.exp(-calc.pow((calc.ln(xv + 8) - calc.ln(28)) / 0.55, 2) / 2), CY)
  mk(xv => 170 * calc.exp(-calc.pow((calc.ln(xv + 5) - calc.ln(27)) / 0.62, 2) / 2), PUR)
  // 图例（右上角）
  for (i, (col, lab)) in ((RD, "正态"), (GR, "泊松"), (CY, "对数正态"), (PUR, "负二项")).enumerate() {
    let ly = 62 + i * 34
    draw.rect(P(596, ly - 15), P(620, ly + 9), fill: col, stroke: 1pt + K)
    draw.content(P(628, ly - 3), text(size: 9.5pt)[#lab], anchor: "west")
  }
  draw.content(P(395, 495), [代码行数], anchor: "center")
  draw.content(P(22, 220), text(rotate(-90deg, reflow: true)[程序数]), anchor: "center")
})
