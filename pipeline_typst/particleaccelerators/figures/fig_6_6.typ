// 图 6.6  微加速器中的纵向（左轴，蓝线）与横向（右轴，红线）运动随路程 s 的演化
// 原图 256×181 px，双纵轴 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9.6cm, height: 6.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt)
#let W = 256
#let H = 181
#let u = 9.6 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blu = rgb("#2a3fd0")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 26，右 230，上 8，下 160
  let x0 = 26
  let x1 = 230
  let y0 = 8
  let y1 = 160
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.45pt), fill: none)
  let xm(s) = x0 + s / 7 * (x1 - x0)
  let yl(v) = y1 - v / 0.36 * (y1 - y0)
  let yr(v) = y1 - (v + 8e-5) / 1.8e-4 * (y1 - y0)
  for s in range(0, 8) {
    draw.line(P(xm(s), y1), P(xm(s), y1 + 2.5), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(xm(s), y1 + 6), anchor: "center", text(size: 4pt)[#s])
  }
  for (v, lab) in ((0.0, "0"), (0.05, "0.05"), (0.1, "0.1"), (0.15, "0.15"), (0.2, "0.2"), (0.25, "0.25"), (0.3, "0.3"), (0.35, "0.35")) {
    draw.line(P(x0, yl(v)), P(x0 - 2.5, yl(v)), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(x0 - 4, yl(v)), anchor: "east", text(size: 3.8pt)[#lab])
  }
  for (v, lab) in ((-8e-5, "-8e-5"), (-4e-5, "-4e-5"), (0, "0"), (4e-5, "4e-5"), (8e-5, "8e-5"), (1e-4, "1e-4")) {
    draw.line(P(x1, yr(v)), P(x1 + 2.5, yr(v)), stroke: (paint: blk, thickness: 0.35pt))
    draw.content(P(x1 + 4, yr(v)), anchor: "west", text(size: 3.8pt)[#lab])
  }
  // 蓝线：左轴 Y，近似抛物线下凹
  let blue = range(0, 200).map(i => {
    let s = i / 199 * 7
    let v = 0.012 + 0.0215 * calc.pow(s - 4.15, 2)
    P(xm(s), yl(calc.min(v, 0.355)))
  })
  draw.line(..blue, stroke: (paint: blu, thickness: 0.85pt))
  // 红线：右轴 Z，振幅随 s 增大的振荡
  let redpts = range(0, 400).map(i => {
    let s = i / 399 * 7
    let amp = 0.000018 + 0.000016 * s
    let v = (0.000006 + 0.000004 * s) + amp * calc.cos(2 * calc.pi * s / 0.86)
    P(xm(s), yr(v))
  })
  draw.line(..redpts, stroke: (paint: red, thickness: 0.85pt))
  // 图例
  draw.content(P(185, 14), anchor: "east", text(size: 3.6pt)[zpop1.plt : (M, 1) Y 随 s 变化])
  draw.content(P(185, 23), anchor: "east", text(size: 3.6pt)[zpop1.plt : (M, 2) Z 随 s 变化])
  // 轴标
  draw.content(P(128, 172), anchor: "center", text(size: 4.6pt)[s (m)])
  draw.content(P(6, 84), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.6pt)[Y (m)]))
  draw.content(P(248, 84), anchor: "center", rotate(-90deg, reflow: true, text(size: 4.6pt)[Z (m)]))
})
