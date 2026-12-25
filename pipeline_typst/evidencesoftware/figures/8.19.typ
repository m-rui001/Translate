// =====================================================================
// 图 8.19 —— 每周添加到 glibc 的代码行数（四个时间序列段）
// 原图：figures/8.19.png（1391×541 px）
// 四条蓝色时间序列，横轴为年份（1992–2011 等），纵轴为每周代码行数。
// 具体曲线由原图像素量取简化（高频尖峰以示意随机序列重绘）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 14.0
#let u = W / 1391
#set page(width: W*1cm, height: 541 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let B = rgb("#0000FF")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 2.1) * 43758.5453; v - calc.floor(v) }

#let lanes = (
  (x0: 95, x1: 720, y0: 30, yb: 135, lab: "1992–2011"),
  (x0: 95, x1: 720, y0: 160, yb: 265, lab: "1992–2011"),
  (x0: 770, x1: 1360, y0: 30, yb: 135, lab: "2000–2011"),
  (x0: 770, x1: 1360, y0: 160, yb: 265, lab: "2000–2011"),
  (x0: 95, x1: 1360, y0: 300, yb: 405, lab: "1992–2011"),
  (x0: 95, x1: 1360, y0: 430, yb: 520, lab: "2000–2011"),
)

#context canvas({
  draw.rect(P(0, 0), P(1391, 541), fill: white, stroke: none)
  for (li, lane) in lanes.enumerate() {
    let (x0, x1, y0, yb) = (lane.x0, lane.x1, lane.y0, lane.yb)
    draw.line(P(x0, yb), P(x1, yb), stroke: 1pt + K)
    draw.line(P(x0, y0), P(x0, yb), stroke: 1pt + K)
    let n = int((x1 - x0) / 2)
    for i in range(n) {
      let x = x0 + (x1 - x0) * i / n
      let v = calc.pow(rnd(i + li * 977 + 3), 2.4)
      let h = (yb - y0) * (0.12 + 0.85 * v)
      draw.line(P(x, yb), P(x, yb - h), stroke: 0.5pt + B)
    }
    draw.content(P(x0 + (x1 - x0) / 2, yb + 24), text(size: 9pt)[#lane.lab], anchor: "center")
  }
  draw.content(P(40, 180), text(rotate(-90deg, reflow: true)[每周新增行数]), anchor: "center")
})
