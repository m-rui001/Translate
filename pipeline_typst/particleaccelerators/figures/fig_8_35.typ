// 图 8.35  左：Z 随动能 KinEnr 的包络演化；右：相空间散点与收拢椭圆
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
  // ===== 左：Z vs KinEnr =====
  let x0 = 75
  let x1 = 610
  let y0 = 55
  let y1 = 375
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(v) = x0 + (v - 0.2) / 0.8 * (x1 - x0)
  let ym(v) = y1 - (v + 0.02) / 0.04 * (y1 - y0)
  for i in range(0, 5) {
    let v = 0.2 + i * 0.15
    draw.line(P(xm(v), y1), P(xm(v), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(v), y1 + 16), anchor: "center", text(size: 6pt)[#calc.round(v, digits: 2)])
  }
  for (v, lab) in ((-0.02, "-0.02"), (-0.01, "-0.01"), (0.0, "0.0"), (0.01, "0.01"), (0.02, "0.02")) {
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  // 密集曲线族：包络随能量增大而衰减
  for k in range(0, 16) {
    let a = (k - 7.5) / 7.5
    let pts = range(0, 140).map(i => {
      let s = i / 139 * 0.8
      let env = 0.019 * calc.exp(-1.3 * s)
      let v = a * env * calc.cos(70 * s + k * 0.1) + 0.002 * calc.sin(20 * s)
      P(xm(0.2 + s), ym(v))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.35pt))
  }
  draw.content(P(340, 415), anchor: "center", text(size: 9pt)[动能])
  draw.content(P(30, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z$ (m)]))

  // ===== 右：散点 + 椭圆 =====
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
  // 外圈方块
  for i in range(0, 60) {
    let t = i * 0.47
    let vx = 0.055 * calc.cos(t)
    let vy = 0.0019 * calc.sin(t) * (0.6 + 0.4 * calc.abs(calc.sin(i * 0.3)))
    let px = am(vx)
    let py = bm(vy)
    draw.rect(P(px - 3, py - 3), P(px + 3, py + 3), fill: white, stroke: (paint: blue, thickness: 0.55pt))
  }
  // 内部十字
  for i in range(0, 26) {
    let t = i * 0.83
    let vx = 0.03 * calc.cos(t)
    let vy = 0.001 * calc.sin(t)
    let px = am(vx)
    let py = bm(vy)
    draw.line(P(px - 3, py), P(px + 3, py), stroke: (paint: blk, thickness: 0.5pt))
    draw.line(P(px, py - 3), P(px, py + 3), stroke: (paint: blk, thickness: 0.5pt))
  }
  // 中心圆与绿地
  draw.circle(P(am(0), bm(0)), radius: 5 * u, fill: rgb("#40b040"), stroke: (paint: blk, thickness: 0.6pt))
  draw.content(P(1000, 415), anchor: "center", text(size: 9pt)[$Z$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Z'$]))
  draw.content(P(780, 40), anchor: "center", text(size: 8pt)[漂移])
  draw.content(P(1000, 40), anchor: "center", text(size: 8pt)[二极磁铁])
  draw.content(P(1200, 40), anchor: "center", text(size: 8pt)[漂移])
})
