// 两组数值的箱线图（ggplot2 风格，白色箱体）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 82
  let x1 = 938
  let y0 = 18
  let y1 = 852
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let py(v) = y1 - (y1 - y0) * (v + 2.9) / 5.15
  // 网格
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + white)
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 14pt)[#v], anchor: "east")
  }
  for (cx, lab, med, q1, q3, lo, hi) in (
    (320, "x", -0.05, -0.77, 0.66, -2.55, 1.72),
    (660, "y", 0.09, -0.80, 0.93, -2.12, 2.14),
  ) {
    draw.line(P(cx, py(lo)), P(cx, py(q1)), stroke: 1.6pt + black)
    draw.line(P(cx, py(q3)), P(cx, py(hi)), stroke: 1.6pt + black)
    draw.rect(P(cx - 152, py(q3)), P(cx + 152, py(q1)), fill: white, stroke: 2.6pt + black)
    draw.line(P(cx - 152, py(med)), P(cx + 152, py(med)), stroke: 5.0pt + black)
    draw.line(P(cx, y1), P(cx, y1 + 8), stroke: 0.9pt + black)
    draw.content(P(cx, y1 + 24), text(size: 14pt)[#lab], anchor: "center")
  }
  draw.content(P(32, 440), text(size: 16pt, rot(-90deg, reflow: true)[数值]), anchor: "center")
  draw.content(P(510, 920), text(size: 16pt)[分组], anchor: "center")
})
