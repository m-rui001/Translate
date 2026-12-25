// ROC 曲线：Sensitivity 对 1 - Specificity，对角灰线为随机猜测。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 166
  let x1 = 884
  let y0 = 80
  let y1 = 798
  let px(v) = x0 + (x1 - x0) * v
  let py(v) = y1 - (y1 - y0) * v
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt + black)
  // 对角线（随机猜测）
  draw.line(P(px(0), py(0)), P(px(1), py(1)), stroke: 0.9pt + rgb("#666666"))
  // ROC 曲线
  draw.line(P(px(0), py(0)), P(px(0.05), py(0.9)), P(px(0.08), py(1.0)), P(px(1), py(1.0)), stroke: 2.6pt + black)
  // 刻度
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 1.0pt + black)
    draw.content(P(px(v), y1 + 30), text(size: 13pt)[#v], anchor: "center")
    draw.line(P(x0, py(v)), P(x0 - 8, py(v)), stroke: 1.0pt + black)
    draw.content(P(x0 - 22, py(v)), text(size: 13pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(34, 440), text(size: 15pt, rot(-90deg, reflow: true)[Sensitivity]), anchor: "center")
  draw.content(P(525, 946), text(size: 15pt)[1 - 特异度], anchor: "center")
})
