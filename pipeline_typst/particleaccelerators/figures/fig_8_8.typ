// 图 8.8  横向相空间椭圆：dx/ds (mrad) vs x (mm)，标注 2、3、4、5、start、turn 1
// 原图 886×586 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 886
#let H = 586
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blue = rgb("#1a3fc0")
#let pur = rgb("#8a20b0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 85
  let x1 = 780
  let y0 = 60
  let y1 = 480
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(v) = x0 + (v + 40) / 80 * (x1 - x0)
  let ym(v) = y1 - (v + 40) / 80 * (y1 - y0)
  for i in (-40, -20, 0, 20, 40) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 10pt)[#i])
    draw.line(P(x0, ym(i)), P(x0 - 8, ym(i)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(i)), anchor: "east", text(size: 10pt)[#i])
  }
  draw.content(P(432, 530), anchor: "center", text(size: 12pt)[$x$ (mm)])
  draw.content(P(30, 270), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$d x slash d s$ (mrad)]))
  // 倾斜椭圆（点线与实线）
  let ell = range(0, 100).map(i => {
    let t = 2 * calc.pi * i / 100
    let xx = 30 * calc.cos(t)
    let yy = 24 * calc.cos(t) + 26 * calc.sin(t)
    P(xm(xx), ym(yy))
  })
  draw.line(..ell, close: true, stroke: (paint: blue, thickness: 1.4pt))
  // 沿椭圆离散点与标注
  let pts = ((2, 30, -2), (3, 22, 22), (4, 0, 34), (5, -22, 20), (6, -32, -4))
  for (lab, xx, yy) in pts {
    draw.circle(P(xm(xx), ym(yy)), radius: 4 * u, fill: red, stroke: none)
    draw.content(P(xm(xx) + 16, ym(yy) - 8), anchor: "center", text(size: 11pt)[#lab])
  }
  // start 与 turn 1 标注
  draw.circle(P(xm(28), ym(4)), radius: 4 * u, fill: blk, stroke: none)
  draw.content(P(xm(30) + 30, ym(12)), anchor: "center", text(size: 11pt)[开始])
  draw.circle(P(xm(-28), ym(-4)), radius: 4 * u, fill: pur, stroke: none)
  draw.content(P(xm(-30) - 40, ym(-16)), anchor: "center", text(size: 11pt)[圈数 1])
  // 顶部标题
  draw.content(P(432, 28), anchor: "center", text(size: 12pt)[dx/ds (mrad) 随 x (mm) 变化])
})
