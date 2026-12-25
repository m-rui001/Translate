// 图 8.43  V 形自旋共振曲线：s_z 随 Gγ 在 3.11155 附近的下凹（绿：理论；紫方块：数值）
// 原图 1063×741 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 741
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let grn = rgb("#2a9a2a")
#let pur = rgb("#8a20b0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105
  let x1 = 950
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(g) = x0 + (g - 3.109) / 0.004 * (x1 - x0)
  let ym(v) = y1 - (v - 0.15) / 0.85 * (y1 - y0)
  for i in range(0, 9) {
    let g = 3.109 + i * 0.0005
    draw.line(P(xm(g), y1), P(xm(g), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(g), y1 + 22), anchor: "center", text(size: 8.5pt)[#calc.round(g, digits: 3)])
  }
  for (v, lab) in ((0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
  }
  let vfun(d) = 1 - calc.exp(-calc.pow(calc.abs(d) / 0.0007, 1.2))
  // 绿色理论曲线
  let th = range(0, 400).map(i => {
    let g = 3.109 + i / 399 * 0.004
    let d = g - 3.11155
    P(xm(g), ym(calc.max(0.0, vfun(d))))
  })
  draw.line(..th, stroke: (paint: grn, thickness: 1.4pt))
  // 紫色方块数值点（共振中心略偏）
  for i in range(0, 46) {
    let d = -0.0024 + i * 0.000105
    let g = 3.11155 + d
    let v = calc.max(0.0, vfun(d) - 0.02 * calc.exp(-calc.pow(d / 0.0003, 2)))
    draw.line(P(xm(g) - 4, ym(v) - 4), P(xm(g) + 4, ym(v) + 4), stroke: (paint: pur, thickness: 0.45pt))
    draw.line(P(xm(g) - 4, ym(v) + 4), P(xm(g) + 4, ym(v) - 4), stroke: (paint: pur, thickness: 0.45pt))
  }
  draw.content(P(xm(3.11155), y1 + 44), anchor: "center", text(size: 10pt)[3.11155])
  draw.content(P(520, 700), anchor: "center", text(size: 12pt)[$G dot gamma$])
  draw.content(P(38, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
  draw.content(P(460, 140), anchor: "center", text(size: 11pt, fill: grn)[理论])
  draw.content(P(600, 200), anchor: "center", text(size: 11pt, fill: pur)[数值])
})
