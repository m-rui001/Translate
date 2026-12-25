// 图 8.34  水平与垂直相空间椭圆（Y,Y'）与（Z,Z'），菱形/三角标记
// 原图 1360×436 px，双联 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18cm, height: 5.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1360
#let H = 436
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：Y' vs Y，x -0.06..0.06，y -0.002..0.002
  let x0 = 75
  let x1 = 600
  let y0 = 55
  let y1 = 375
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(v) = x0 + (v + 0.06) / 0.12 * (x1 - x0)
  let ym(v) = y1 - (v + 0.002) / 0.004 * (y1 - y0)
  for (v, lab) in ((-0.06, "-0.06"), (-0.03, "-0.03"), (0.0, "0.0"), (0.03, "0.03"), (0.06, "0.06")) {
    draw.line(P(xm(v), y1), P(xm(v), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(v), y1 + 16), anchor: "center", text(size: 6pt)[#lab])
  }
  for (v, lab) in ((-0.001, "-0.001"), (-0.0005, "-0.0005"), (0.0, "0.0"), (0.0005, "0.0005"), (0.001, "0.001")) {
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  // 倾斜椭圆（虚线）
  let e1 = range(0, 80).map(i => {
    let t = 2 * calc.pi * i / 80
    let xx = 0.048 * calc.cos(t)
    let yy = 0.0002 * calc.cos(t) + 0.0014 * calc.sin(t)
    P(xm(xx), ym(yy))
  })
  draw.line(..e1, stroke: (paint: blue, thickness: 0.9pt, dash: "dotted"))
  // 菱形标记沿椭圆
  for i in range(0, 36) {
    let t = 2 * calc.pi * i / 36
    let xx = 0.048 * calc.cos(t)
    let yy = 0.0002 * calc.cos(t) + 0.0014 * calc.sin(t)
    let px = xm(xx)
    let py = ym(yy)
    let d = 4 * u
    draw.line(P(px - d / u, py), P(px, py - d / u), P(px + d / u, py), P(px, py + d / u), P(px - d / u, py),
      stroke: (paint: blk, thickness: 0.55pt))
  }
  draw.content(P(338, 28), anchor: "center", text(size: 9pt)[Zgoubi|Zpop  07-10-2020])
  draw.content(P(338, 415), anchor: "center", text(size: 9pt)[$Y$ (m)])
  draw.content(P(30, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Y'$]))

  // 右：Z' vs Z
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
  for (v, lab) in ((-0.001, "-0.001"), (-0.0005, "-0.0005"), (0.0, "0.0"), (0.0005, "0.0005"), (0.001, "0.001")) {
    draw.line(P(a0, bm(v)), P(a0 - 6, bm(v)), stroke: 0.6pt)
    draw.content(P(a0 - 9, bm(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  let e2 = range(0, 80).map(i => {
    let t = 2 * calc.pi * i / 80
    let xx = -0.002 * calc.cos(t) + 0.046 * calc.sin(t)
    let yy = 0.0015 * calc.cos(t) + 0.0003 * calc.sin(t)
    P(am(xx), bm(yy))
  })
  draw.line(..e2, stroke: (paint: blue, thickness: 0.9pt, dash: "dotted"))
  for i in range(0, 36) {
    let t = 2 * calc.pi * i / 36
    let xx = -0.002 * calc.cos(t) + 0.046 * calc.sin(t)
    let yy = 0.0015 * calc.cos(t) + 0.0003 * calc.sin(t)
    let px = am(xx)
    let py = bm(yy)
    let d = 4 * u
    draw.line(P(px - d / u, py), P(px, py - d / u), P(px + d / u, py), P(px, py + d / u), P(px - d / u, py),
      stroke: (paint: blk, thickness: 0.55pt))
  }
  draw.content(P(1000, 28), anchor: "center", text(size: 9pt)[Zgoubi|Zpop  07-10-2020])
  draw.content(P(1000, 415), anchor: "center", text(size: 9pt)[$Z$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z'$]))
})
