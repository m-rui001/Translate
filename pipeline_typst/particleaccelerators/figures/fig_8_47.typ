// 图 8.47  水平与垂直相空间椭圆（Y',Y）与（Z',Z），菱形标记 + 中央数值框
// 原图 1358×433 px，双联 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18cm, height: 5.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1358
#let H = 433
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#let diamond(px, py, d) = {
  draw.line(P(px - d, py), P(px, py - d), P(px + d, py), P(px, py + d), P(px - d, py), stroke: (paint: blk, thickness: 0.55pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左图：Y' vs Y
  let x0 = 75
  let x1 = 560
  let y0 = 55
  let y1 = 375
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(v) = x0 + (v + 0.06) / 0.12 * (x1 - x0)
  let ym(v) = y1 - (v + 0.002) / 0.004 * (y1 - y0)
  for (v, lab) in ((-0.06, "-0.06"), (-0.03, "-0.03"), (0.0, "0.0"), (0.03, "0.03"), (0.06, "0.06")) {
    draw.line(P(xm(v), y1), P(xm(v), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(v), y1 + 16), anchor: "center", text(size: 6pt)[#lab])
  }
  for (v, lab) in ((-0.002, "-0.002"), (-0.001, "-0.001"), (0.0, "0.0"), (0.001, "0.001"), (0.002, "0.002")) {
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  for i in range(0, 28) {
    let t = 2 * calc.pi * i / 28
    let xx = 0.048 * calc.cos(t)
    let yy = 0.0016 * calc.sin(t)
    diamond(xm(xx), ym(yy), 4)
  }
  draw.content(P(318, 28), anchor: "center", text(size: 9pt)[Zgoubi|Zpop  07-10-2020])
  draw.content(P(318, 415), anchor: "center", text(size: 9pt)[$Y$ (m)])
  draw.content(P(30, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Y'$]))
  // 右图：Z' vs Z
  let a0 = 740
  let a1 = 1270
  let b0 = 55
  let b1 = 375
  draw.rect(P(a0, b0), P(a1, b1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let am(v) = a0 + (v + 0.06) / 0.12 * (a1 - a0)
  let bm(v) = b1 - (v + 0.002) / 0.004 * (b1 - b0)
  for (v, lab) in ((-0.06, "-0.06"), (-0.03, "-0.03"), (0.0, "0.0"), (0.03, "0.03"), (0.06, "0.06")) {
    draw.line(P(am(v), b1), P(am(v), b1 + 6), stroke: 0.6pt)
    draw.content(P(am(v), b1 + 16), anchor: "center", text(size: 6pt)[#lab])
  }
  for (v, lab) in ((-0.002, "-0.002"), (-0.001, "-0.001"), (0.0, "0.0"), (0.001, "0.001"), (0.002, "0.002")) {
    draw.line(P(a0, bm(v)), P(a0 - 6, bm(v)), stroke: 0.6pt)
    draw.content(P(a0 - 9, bm(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  for i in range(0, 32) {
    let t = 2 * calc.pi * i / 32
    let xx = 0.045 * calc.cos(t)
    let yy = 0.0017 * calc.sin(t)
    diamond(am(xx), bm(yy), 4)
  }
  // 中央白色数值框
  draw.rect(P(600, 140), P(720, 260), fill: white, stroke: (paint: blk, thickness: 0.7pt))
  draw.content(P(660, 170), anchor: "center", text(size: 6pt)[1.000000])
  draw.content(P(660, 200), anchor: "center", text(size: 6pt)[0.000000])
  draw.content(P(660, 230), anchor: "center", text(size: 6pt)[0.000000])
  draw.content(P(1000, 28), anchor: "center", text(size: 9pt)[Zgoubi|Zpop  07-10-2020])
  draw.content(P(1000, 415), anchor: "center", text(size: 9pt)[$Z$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z'$]))
})
