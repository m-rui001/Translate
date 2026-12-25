// 图 8.39  61 条轨迹的 s_z 随 Gγ 的阶梯跃迁（自旋共振去极化）
// 原图 1057×718 px，单面板多曲线 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1057
#let H = 718
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 960
  let y0 = 45
  let y1 = 640
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(g) = x0 + (g - 1) / 32 * (x1 - x0)
  let ym(v) = y1 - (v + 1.05) / 2.1 * (y1 - y0)
  for i in (1, 5, 9, 13, 17, 21, 25, 29) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 10pt)[#i])
  }
  for (v, lab) in ((-1.0, "-1.0"), (-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 61 条轨迹：在 Gγ ≈ 7..22 之间依次跃迁到 -1
  for k in range(0, 61) {
    let thr = 6.8 + k * 0.25
    let pts = range(0, 160).map(i => {
      let g = 1 + i / 159 * 31.5
      let sig = 1 / (1 + calc.exp((g - thr) * 6))
      let v = 1.0 - 2 * sig
      P(xm(g), ym(v))
    })
    draw.line(..pts, stroke: (paint: red, thickness: 0.45pt))
  }
  // 共振线标注（竖直虚线）
  for (g, lab) in ((7.4, "7.4"), (8.6, "8.6"), (14.9, "14.9"), (16.4, "16.4"), (23.4, "23.4"), (24.4, "24.4"), (31.6, "31.6"), (32.5, "32.5")) {
    draw.line(P(xm(g), y1), P(xm(g), y1 - 14), stroke: (paint: blk, thickness: 0.6pt, dash: "dotted"))
  }
  draw.content(P(520, 690), anchor: "center", text(size: 12pt)[$G dot gamma$])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
  draw.content(P(520, 24), anchor: "center", text(size: 10pt)[Zgoubi / Zpop])
})
