// 图 12.45 四瓣指向性极坐标图 r = |cos 2θ|
#set page(width: 10.4cm, height: 10.27cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 401
#let H = 396
#let u = 10.4 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grid = luma(195)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 200
  let cy = 198
  let R = 165
  for k in range(1, 5) {
    draw.circle(P(cx, cy), radius: R * k / 4 * u, fill: none, stroke: 0.7pt + grid)
  }
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(cx, cy), P(cx + R * calc.cos(a), cy - R * calc.sin(a)), stroke: 0.7pt + grid)
  }
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = calc.abs(calc.cos(2 * th)) * R
    pts.push(P(cx + r * calc.cos(th), cy - r * calc.sin(th)))
  }
  draw.line(..pts, close: true, stroke: 1.5pt + ink)
})
