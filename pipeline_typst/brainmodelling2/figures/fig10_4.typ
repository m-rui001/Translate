// 图 10.4  离散 Fisher-KPP 方程积分得到的 83 个脑区毒性蛋白浓度演化
#set page(width: 12cm, height: 8.47cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 612
#let PXH = 432
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let rnd(i, s) = calc.abs(calc.rem(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453, 1))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let x0 = 54
  let x1 = 590
  let y0 = 392
  let y1 = 28
  let sx(t) = x0 + t / 50 * (x1 - x0)
  let sy(p) = y0 - p * (y0 - y1)

  // 坐标轴（带箭头）
  line(P(x0, y0), P(x1, y0), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
  line(P(x1, y0), P(x1 - 8, y0 - 4), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
  line(P(x1, y0), P(x1 - 8, y0 + 4), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
  line(P(x0, y1), P(x0 - 4, y1 + 8), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
  line(P(x0, y1), P(x0 + 4, y1 + 8), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))

  // x 轴刻度
  for k in range(1, 11) {
    let x = sx(k * 5)
    line(P(x, y0), P(x, y0 + 6), stroke: (paint: rgb(60, 60, 60), thickness: 0.55pt))
    content(P(x, y0 + 18), text(size: fs(20))[#(k * 5)])
  }
  // y 轴刻度
  for (v, lab) in ((0, "0"), (0.25, "0.25"), (0.5, "0.5"), (0.75, "0.75"), (1, "1")) {
    let y = sy(v)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: rgb(60, 60, 60), thickness: 0.55pt))
    content(P(x0 - 10, y), anchor: "east", text(size: fs(20))[#lab])
  }

  // 83 条 S 形曲线
  for i in range(83) {
    let t0 = 0.5 + 44 * rnd(i, 1)
    let k = 0.25 + 0.55 * rnd(i, 3)
    let h = 0.92 + 0.08 * rnd(i, 7)
    let pts = ()
    for j in range(0, 41) {
      let t = j / 40 * 50
      let p = h / (1 + calc.exp(-k * (t - t0)))
      if p < 0.004 { p = 0 }
      pts.push((sx(t), sy(p)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb(25, 25, 45), thickness: 0.5pt))
  }

  content(P(20, 48), text(size: fs(24))[$p_i (t)$])
  content(P(572, 412), text(size: fs(24))[$t$])
})
