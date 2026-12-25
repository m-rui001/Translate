// 图 8.32  垂直轨道 Z(s) 的振荡（实线与点线为两组相邻初始条件）
// 原图 1064×706 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1064
#let H = 706
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 950
  let y0 = 24
  let y1 = 630
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 30 * (x1 - x0)
  let ym(z) = y1 - (z + 0.001) / 0.002 * (y1 - y0)
  for i in (0, 5, 10, 15, 20, 25, 30) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 10pt)[#i])
  }
  for (v, lab) in ((-0.001, "-0.001"), (-0.0005, "-0.0005"), (0.0, "0.0"), (0.0005, "0.0005"), (0.001, "0.001")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 两条高频振荡曲线，振幅被缓慢调制
  let c1 = range(0, 900).map(i => {
    let s = i / 899 * 30
    let amp = 0.00095 * (0.45 + 0.55 * calc.abs(calc.sin(0.35 * s + 0.3)))
    let z = amp * calc.cos(2 * calc.pi * s / 1.55)
    P(xm(s), ym(z))
  })
  draw.line(..c1, stroke: (paint: blk, thickness: 0.8pt))
  let c2 = range(0, 900).map(i => {
    let s = i / 899 * 30
    let amp = 0.00095 * (0.45 + 0.55 * calc.abs(calc.sin(0.35 * s + 0.3)))
    let z = amp * calc.cos(2 * calc.pi * s / 1.55 + 0.6)
    P(xm(s), ym(z))
  })
  draw.line(..c2, stroke: (paint: blue, thickness: 0.7pt, dash: "dotted"))
  draw.content(P(530, 680), anchor: "center", text(size: 12pt)[$s$ (m)])
  draw.content(P(42, 330), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$Z$ (m)]))
})
