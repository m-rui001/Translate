// 图 4.5：图 4a 构型下阴影及其周围亮环的示意图
#set page(width: 12cm, height: (12 * 969 / 976) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 976
#let H = 969
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框与径向辉光（红-黄圆环）
  let x0 = 70
  let x1 = 900
  let y0 = 40
  let y1 = 880
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt + ink)
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  let R = 350
  // 渐变背景：多层同心圆由深红到黑
  for k in range(0, 26) {
    let t = k / 25
    let rr = R * (1.0 - t * 0.95)
    let col = if t < 0.2 { rgb("#e31a1c") } else if t < 0.45 { rgb("#b30000") } else if t < 0.7 { rgb("#7a0000") } else { rgb("#3a0000") }
    draw.circle(P(cx, cy), radius: rr * u, fill: col, stroke: none)
  }
  // 黄色亮环
  draw.circle(P(cx, cy), radius: 0.78 * R * u, stroke: 3pt + rgb("#f4d03f"))
  for v in (-6, -4, -2, 0, 2, 4, 6) {
    let xx = cx + v / 6.3 * (x1 - x0) / 2
    draw.content(P(xx, y1 + 18), text(size: 9pt, str(v)))
  }
  for v in (-6, -4, -2, 0, 2, 4, 6) {
    let yy = cy - v / 6.3 * (y1 - y0) / 2
    draw.content(P(x0 - 16, yy), anchor: "east", text(size: 9pt, str(v)))
  }
})
