// 图 12.19 心形指向性 r = 0.5(1 + cosθ)：极坐标网格与角度标注
#set page(width: 12.0cm, height: 11.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 534
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let grid = luma(195)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 256
  let cy = 270
  let R = 210
  // 极坐标网格圆
  for k in range(1, 5) {
    draw.circle(P(cx, cy), radius: R * k / 4 * u, fill: none, stroke: 0.8pt + grid)
  }
  // 辐射线（每 30°）
  for k in range(12) {
    let a = k * 30deg
    draw.line(P(cx, cy), P(cx + R * calc.cos(a), cy - R * calc.sin(a)), stroke: 0.8pt + grid)
    let lx = cx + (R + 30) * calc.cos(a)
    let ly = cy - (R + 30) * calc.sin(a)
    draw.content(P(lx, ly), anchor: "center", text(size: 9.5pt)[#(k * 30)])
  }
  // 心形曲线 r = 0.5(1 + cosθ)
  let pts = ()
  for i in range(361) {
    let th = i * 1deg
    let r = 0.5 * (1 + calc.cos(th)) * R
    pts.push(P(cx + r * calc.cos(th), cy - r * calc.sin(th)))
  }
  draw.line(..pts, stroke: 1.8pt + ink)
})
