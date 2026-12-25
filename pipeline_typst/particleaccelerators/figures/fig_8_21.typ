// 图 8.21  垂直极化分量 |S_y| 随 Δ/εR 的变化（S 形饱和曲线，±7 处达 0.99）
// 原图 1063×591 px，光滑曲线 + 水平虚线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 7.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
#let W = 1063
#let H = 605
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 100，右 840，上 20，下 520
  let x0 = 100
  let x1 = 840
  let y0 = 20
  let y1 = 520
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt, fill: none)
  let xm(v) = x0 + (v + 8) / 16 * (x1 - x0)
  let ym(v) = y1 - v / 1.0 * (y1 - y0)
  for i in (-8, -6, -4, -2, 0, 2, 4, 6, 8) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 1.0pt)
    draw.content(P(xm(i), y1 + 26), anchor: "center", text(size: 11pt)[$#i$])
  }
  for i in range(0, 6) {
    let v = i / 5
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 1.0pt)
    draw.content(P(x0 - 14, ym(v)), anchor: "east", text(size: 11pt)[$#v$])
  }
  // 曲线 |Sy| = 0.99 * sqrt(x²/(x²+1))
  let curve = range(0, 321).map(i => {
    let xv = -7 + i / 320 * 14
    let yv = 0.99 * calc.sqrt(xv * xv / (xv * xv + 1))
    P(xm(xv), ym(yv))
  })
  draw.line(..curve, stroke: (paint: blk, thickness: 2.2pt))
  // 竖直虚线 ±7
  draw.line(P(xm(-7), y1), P(xm(-7), ym(0.99)), stroke: (paint: blk, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(xm(7), y1), P(xm(7), ym(0.99)), stroke: (paint: blk, thickness: 1.4pt, dash: "dashed"))
  draw.content(P(xm(-7) + 10, ym(0.99) + 26), anchor: "west", text(size: 11pt)[$0.99$])
  draw.content(P(xm(7) - 10, ym(0.99) + 26), anchor: "east", text(size: 11pt)[$0.99$])
  draw.content(P((x0 + x1) / 2, y1 + 52), anchor: "center", text(size: 13pt)[$Delta slash epsilon_R$])
  draw.content(P(44, (y0 + y1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 13pt)[$abs(S_y)$]))
})
