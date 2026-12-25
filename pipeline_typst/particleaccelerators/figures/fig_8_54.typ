// 图 8.54  垂直轨道 Z(s) 的周期正弦振荡（±0.05 m，黑色实线 + 蓝色细点）
// 原图 1064×732 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1064
#let H = 732
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 105
  let x1 = 950
  let y0 = 45
  let y1 = 630
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 900 * (x1 - x0)
  let ym(v) = y1 - (v + 0.055) / 0.11 * (y1 - y0)
  for i in range(0, 10) {
    draw.line(P(xm(i * 100), y1), P(xm(i * 100), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i * 100), y1 + 22), anchor: "center", text(size: 10pt)[#(i * 100)])
  }
  for (v, lab) in ((-0.05, "-0.05"), (-0.025, "-0.025"), (0.0, "0.0"), (0.025, "0.025"), (0.05, "0.05")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 正弦曲线：周期约 216 m，幅度略大于 0.05（顶部平截）
  let curve = range(0, 500).map(i => {
    let s = i / 499 * 880
    let v = 0.0515 * calc.cos(2 * calc.pi * s / 216)
    P(xm(s), ym(calc.max(-0.052, calc.min(0.05, v))))
  })
  draw.line(..curve, stroke: (paint: blk, thickness: 0.8pt))
  // 蓝色细点（沿曲线）
  for i in range(0, 400) {
    let s = i / 399 * 880
    let v = 0.0515 * calc.cos(2 * calc.pi * s / 216)
    draw.circle(P(xm(s), ym(calc.max(-0.052, calc.min(0.05, v)))), radius: 0.7 * u, fill: blue, stroke: none)
  }
  draw.content(P(528, 690), anchor: "center", text(size: 12pt)[$s$ (m)])
  draw.content(P(38, 330), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$Z$ (m)]))
  draw.content(P(520, 24), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
})
