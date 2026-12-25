// 图 8.29  不同动量偏移下的轨道 Y(s)：dp/p = +0.001、0、-0.001 m 三条水平曲线
// 原图 1064×725 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)
#let W = 1064
#let H = 725
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(532, 42), anchor: "center", text(size: 12pt)[Zgoubi|Zpop  07-10-2020  01-10-2020])
  let x0 = 105
  let x1 = 900
  let y0 = 70
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(v) = x0 + (v - 2) / 13.5 * (x1 - x0)
  let ym(v) = y1 - (v + 0.05) / 0.10 * (y1 - y0)
  for i in range(2, 16) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 24), anchor: "center", text(size: 10pt)[#i])
  }
  for (v, lab) in ((-0.04, "-0.04"), (-0.02, "-0.02"), (0.0, "0.0"), (0.02, "0.02"), (0.04, "0.04")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 三条曲线
  let c0 = range(0, 120).map(i => {
    let x = 2.5 + i / 119 * 13.0
    let y = 0.0 + 0.0006 * calc.sin((x - 2.5) * 1.9)
    P(xm(x), ym(y))
  })
  draw.line(..c0, stroke: (paint: blk, thickness: 0.9pt))
  let c1 = range(0, 120).map(i => {
    let x = 2.5 + i / 119 * 13.0
    let y = 0.011 + 0.001 * calc.sin((x - 2.5) * 1.6)
    P(xm(x), ym(y))
  })
  draw.line(..c1, stroke: (paint: blk, thickness: 0.8pt, dash: "dashed"))
  let c2 = range(0, 120).map(i => {
    let x = 2.5 + i / 119 * 13.0
    let y = -0.044 + 0.0016 * calc.sin((x - 2.5) * 1.4)
    P(xm(x), ym(y))
  })
  draw.line(..c2, stroke: (paint: blk, thickness: 0.8pt, dash: "dashed"))
  // 标签
  draw.content(P(xm(9.0), ym(0.035)), anchor: "center", text(size: 12pt)[$d p slash p = 0.001$])
  draw.content(P(xm(9.0), ym(-0.015)), anchor: "center", text(size: 12pt)[$d p slash p = 0$])
  draw.content(P(xm(9.0), ym(-0.03)), anchor: "center", text(size: 12pt)[$d p slash p = -0.001$])
  draw.content(P(550, 690), anchor: "center", text(size: 12pt)[$s$ (m)])
  draw.content(P(40, 350), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$Y$ (m)]))
})
