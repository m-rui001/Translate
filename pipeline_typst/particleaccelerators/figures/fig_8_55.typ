// 图 8.55  左：Z 随圈数的阻尼振荡；右：相空间散点（红方块外圈、蓝十字内圈、中心红虚轴）
// 原图 1358×447 px，双联 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18cm, height: 5.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1358
#let H = 447
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：Z vs Turn =====
  let x0 = 75
  let x1 = 600
  let y0 = 55
  let y1 = 375
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(t) = x0 + t / 64000 * (x1 - x0)
  let ym(v) = y1 - (v + 0.02) / 0.04 * (y1 - y0)
  for i in range(0, 7) {
    draw.line(P(xm(i * 10000), y1), P(xm(i * 10000), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(i * 10000), y1 + 16), anchor: "center", text(size: 6pt)[#(i * 10000)])
  }
  for (v, lab) in ((-0.02, "-0.02"), (-0.01, "-0.01"), (0.0, "0.0"), (0.01, "0.01"), (0.02, "0.02")) {
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  // 多条阻尼振荡轨迹（包络衰减、周期变化）
  for k in range(0, 5) {
    let pts = range(0, 500).map(i => {
      let t = i / 499 * 64000
      let env = 0.016 * calc.exp(-t / 52000) * (0.7 + 0.3 * calc.sin(k * 0.7))
      let v = env * calc.cos(t * 0.0019 + k * 0.06 + 0.0000006 * t * t) + 0.0005 * calc.sin(t * 0.0003 + k)
      P(xm(t), ym(v))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.4pt))
  }
  draw.content(P(338, 415), anchor: "center", text(size: 9pt)[圈数])
  draw.content(P(34, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z$ (m)]))

  // ===== 右图：相空间 =====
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
  // 中心红色虚线十字轴
  draw.line(P(am(-0.055), bm(0)), P(am(0.055), bm(0)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(am(0), bm(-0.0018)), P(am(0), bm(0.0018)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  // 外圈红方块
  for i in range(0, 42) {
    let t = 2 * calc.pi * i / 42
    let px = am(0.052 * calc.cos(t))
    let py = bm(0.00175 * calc.sin(t))
    draw.rect(P(px - 3, py - 3), P(px + 3, py + 3), fill: white, stroke: (paint: red, thickness: 0.55pt))
  }
  // 内圈蓝十字
  for i in range(0, 26) {
    let t = 2 * calc.pi * i / 26
    let px = am(0.028 * calc.cos(t))
    let py = bm(0.00085 * calc.sin(t))
    draw.line(P(px - 3, py), P(px + 3, py), stroke: (paint: blue, thickness: 0.6pt))
    draw.line(P(px, py - 3), P(px, py + 3), stroke: (paint: blue, thickness: 0.6pt))
  }
  draw.content(P(1000, 28), anchor: "center", text(size: 9pt)[Zgoubi|Zpop  07-10-2020])
  draw.content(P(1000, 415), anchor: "center", text(size: 9pt)[$Z$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z'$]))
})
