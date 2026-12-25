// 图 12.44 六瓣指向性极坐标图 r = |sin 3θ|（带 0.2–1.0 径向刻度）
#set page(width: 12.2cm, height: 12.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 636
#let H = 637
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grid = luma(195)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 318
  let cy = 320
  let R = 270
  for k in range(1, 6) {
    draw.circle(P(cx, cy), radius: R * k / 5 * u, fill: none, stroke: 0.7pt + grid)
  }
  for k in range(12) {
    let a = k * 30deg
    draw.line(P(cx, cy), P(cx + R * calc.cos(a), cy - R * calc.sin(a)), stroke: 0.7pt + grid)
  }
  // 径向刻度标注（沿 60° 方向）
  let rlabs = ("0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(1, 6) {
    let a = 60deg
    draw.content(P(cx + R * k / 5 * calc.cos(a) + 6, cy - R * k / 5 * calc.sin(a)), anchor: "west", text(size: 10pt)[#rlabs.at(k - 1)])
  }
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = calc.abs(calc.sin(3 * th)) * R
    pts.push(P(cx + r * calc.cos(th), cy - r * calc.sin(th)))
  }
  draw.line(..pts, close: true, stroke: 1.6pt + ink)
})
