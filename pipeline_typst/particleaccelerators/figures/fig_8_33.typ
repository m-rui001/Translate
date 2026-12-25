// 图 8.33  轨道坐标 Y,Z(s)（左）与诺化量 Y²/εY, Z²/εZ（右）：漂移段与偶极子段
// 原图 1360×443 px，双联 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18cm, height: 5.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1360
#let H = 443
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blu = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板 =====
  let x0 = 75
  let x1 = 600
  let y0 = 55
  let y1 = 385
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(s) = x0 + (s - 1) / 9 * (x1 - x0)
  let ym(v) = y1 - (v + 0.5) / 1.0 * (y1 - y0)
  for i in range(1, 11) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(i), y1 + 16), anchor: "center", text(size: 6pt)[#i])
  }
  for (v, lab) in ((-0.5, "-0.5"), (-0.25, "-0.25"), (0.0, "0.0"), (0.25, "0.25"), (0.5, "0.5")) {
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#lab])
  }
  // 红色与蓝色交叉直线族（左右漂移段与中间偶极子段）
  for k in range(0, 5) {
    let off = -0.4 + k * 0.2
    draw.line(P(xm(1), ym(off)), P(xm(5), ym(off + 0.35)), stroke: (paint: red, thickness: 0.6pt))
    draw.line(P(xm(5), ym(off + 0.35)), P(xm(10), ym(off - 0.15)), stroke: (paint: red, thickness: 0.6pt))
    draw.line(P(xm(1), ym(off + 0.2)), P(xm(5), ym(off - 0.15)), stroke: (paint: blu, thickness: 0.6pt))
    draw.line(P(xm(5), ym(off - 0.15)), P(xm(10), ym(off + 0.2)), stroke: (paint: blu, thickness: 0.6pt))
  }
  draw.content(P(320, 28), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(330, 420), anchor: "center", text(size: 9pt)[$s$ (m)])
  draw.content(P(34, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[Y, Z (m)]))
  draw.content(P(150, 40), anchor: "center", text(size: 8pt)[漂移])
  draw.content(P(345, 42), anchor: "center", text(size: 8pt)[二极磁铁])
  draw.content(P(520, 40), anchor: "center", text(size: 8pt)[漂移])

  // ===== 右面板 =====
  let a0 = 740
  let a1 = 1270
  let b0 = 55
  let b1 = 385
  draw.rect(P(a0, b0), P(a1, b1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let am(s) = a0 + (s - 1) / 9 * (a1 - a0)
  let bm(v) = b1 - v / 2.5 * (b1 - b0)
  for i in range(1, 11) {
    draw.line(P(am(i), b1), P(am(i), b1 + 6), stroke: 0.6pt)
    draw.content(P(am(i), b1 + 16), anchor: "center", text(size: 6pt)[#i])
  }
  for i in range(0, 6) {
    draw.line(P(a0, bm(i * 0.5)), P(a0 - 6, bm(i * 0.5)), stroke: 0.6pt)
    draw.content(P(a0 - 9, bm(i * 0.5)), anchor: "east", text(size: 6pt)[#(i * 0.5)])
  }
  // 蓝色椭圆包络与红色交织线（绘图区裁剪到 a0..a1）
  let ell = range(0, 80).map(i => {
    let t = 2 * calc.pi * i / 80
    let s = 5.5 + 4.5 * calc.cos(t)
    let v = 1.2 + 0.55 * calc.sin(t)
    P(am(s), bm(calc.max(0, v)))
  })
  draw.line(..ell, stroke: (paint: blu, thickness: 0.8pt))
  for k in range(0, 6) {
    let off = 0.15 + k * 0.35
    draw.line(P(am(1), bm(off)), P(am(5.5), bm(off + 0.9)), stroke: (paint: red, thickness: 0.55pt))
    draw.line(P(am(5.5), bm(off + 0.9)), P(am(10), bm(off + 0.1)), stroke: (paint: red, thickness: 0.55pt))
  }
  draw.content(P(1005, 28), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(1000, 420), anchor: "center", text(size: 9pt)[$s$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$Y^2 slash epsilon_Y, Z^2 slash epsilon_Z$ ($pi$ m)]))
  draw.content(P(800, 42), anchor: "center", text(size: 8pt)[漂移])
  draw.content(P(1010, 42), anchor: "center", text(size: 8pt)[二极磁铁])
  draw.content(P(1200, 42), anchor: "center", text(size: 8pt)[漂移])
})
