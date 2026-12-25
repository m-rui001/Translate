// 图 10.9：区域 A 以红色表示，其纠缠 S_A 由 (62) 给出
#set page(width: 8cm, height: (8 * 343 / 344) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 344
#let H = 343
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 菱形时空区域（红边）
  let cx = 175
  let cy = 175
  let R = 120
  draw.line(P(cx, cy - R), P(cx + R, cy), P(cx, cy + R), P(cx - R, cy), close: true, fill: rgb("#f3e3e3"), stroke: 1.2pt + red)
  // 边界上的两条对角线
  draw.line(P(cx - R, cy), P(cx + R, cy), stroke: 0.8pt + ink)
  draw.line(P(cx, cy - R), P(cx, cy + R), stroke: 0.8pt + ink)
  // 区域 A 的红色标记
  draw.line(P(cx - 70, cy - 30), P(cx - 70, cy + 30), stroke: 2pt + rgb("#c0392b"))
  draw.content(P(cx - 90, cy - 10), text(size: 9pt)[$A$])
  draw.content(P(cx + 90, cy - 10), text(size: 9pt)[$overline(A)$])
  draw.content(P(cx, cy - 150), text(size: 10pt)[$t_b$])
  draw.content(P(cx - 10, cy - 10), text(size: 9pt)[$t = 0$])
})
