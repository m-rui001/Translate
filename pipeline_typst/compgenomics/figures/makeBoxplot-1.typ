// 两组随机样本的箱线图（base R graphics 风格，灰色箱体）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 90), text(size: 8.5pt, weight: "bold")[随机样本的箱线图], anchor: "center")
  let x0 = 158
  let x1 = 878
  let y0 = 155
  let y1 = 764
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  let py(v) = y1 - (y1 - y0) * (v + 2.6) / 5.0
  for (cx, med, q1, q3, lo, hi) in (
    (348, 0.0, -0.77, 0.67, -2.55, 1.72),
    (700, 0.09, -0.80, 0.93, -2.12, 2.14),
  ) {
    // 虚线须
    draw.line(P(cx, py(lo)), P(cx, py(q1)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
    draw.line(P(cx, py(q3)), P(cx, py(hi)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
    draw.line(P(cx - 80, py(lo)), P(cx + 80, py(lo)), stroke: 1.6pt + black)
    draw.line(P(cx - 80, py(hi)), P(cx + 80, py(hi)), stroke: 1.6pt + black)
    draw.rect(P(cx - 133, py(q3)), P(cx + 133, py(q1)), fill: rgb("#d0d0d0"), stroke: 1.6pt + black)
    draw.line(P(cx - 133, py(med)), P(cx + 133, py(med)), stroke: 5.0pt + black)
    draw.line(P(cx, y1), P(cx, y1 + 14), stroke: 1.6pt + black)
  }
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 6.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
})
