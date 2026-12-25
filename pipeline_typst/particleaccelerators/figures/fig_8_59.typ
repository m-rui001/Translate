// 图 8.59  平均极化分量 <s_z> 随 Gγ 的台阶式下降：各共振位置以竖直虚线标注
// 原图 1063×763 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 10.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1063
#let H = 763
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 95
  let x1 = 950
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(g) = x0 + (g - 0) / 35 * (x1 - x0)
  let ym(v) = y1 - (v + 1.05) / 2.1 * (y1 - y0)
  for i in (0, 5, 10, 15, 20, 25, 30, 35) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 9pt)[#i])
  }
  for (v, lab) in ((-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
  }
  // 共振位置（竖直虚线）
  let res = (7.4, 8.6, 14.9, 16.4, 23.4, 24.4, 31.6, 32.5)
  for r in res {
    draw.line(P(xm(r), y0), P(xm(r), y1), stroke: (paint: blk, thickness: 0.55pt, dash: "dotted"))
  }
  for (r, lab) in ((7.4, "7.4"), (8.6, "8.6"), (14.9, "14.9"), (16.4, "16.4"), (23.4, "23.4"), (24.4, "24.4"), (31.6, "31.6"), (32.5, "32.5")) {
    draw.content(P(xm(r), y0 - 14), anchor: "center", text(size: 7.5pt)[#lab])
  }
  // 阶梯下降的 <s_z> 曲线
  let pts = range(0, 500).map(i => {
    let g = i / 499 * 35
    let v = 1.0
    for r in res {
      v = v - 2.0 / res.len() / (1 + calc.exp(-(g - r) * 5))
    }
    P(xm(g), ym(v))
  })
  draw.line(..pts, stroke: (paint: blue, thickness: 1.1pt))
  draw.content(P(522, 690), anchor: "center", text(size: 12pt)[$G dot gamma$])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$angle.s_z$]))
  draw.content(P(520, 24), anchor: "center", text(size: 10pt)[Zgoubi / Zpop])
})
