// 图 4.28  一族嵌套的等势线/轨道曲线（绿色，标记 1–6）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.35cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 204
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2f8f7f")
#let purple = rgb("#7a3fa8")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(24, 18), P(232, 168), stroke: 0.5pt, fill: none)
  // 横轴 X_Lab [m] 0..2.5
  for k in range(6) {
    let x = 24 + k * 41.6
    draw.line(P(x, 168), P(x, 163), stroke: 0.4pt)
    draw.content(P(x, 176), anchor: "center", text(4.5pt)[#(k * 0.5)])
  }
  // 纵轴 Y_Lab [m] 0..2.5
  for k in range(6) {
    let y = 168 - k * 28.5
    draw.line(P(24, y), P(29, y), stroke: 0.4pt)
    draw.content(P(20, y), anchor: "east", text(4.5pt)[#(k * 0.5)])
  }
  draw.content(P(128, 196), anchor: "center", text(5.5pt)[$X_("Lab")$ [m]])
  draw.content(P(8, 94), anchor: "center", text(5.5pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
  // 6 条嵌套曲线（双曲线形：从左侧水平向右上弯折）
  for m in range(1, 7) {
    let pts = ()
    let x0 = 30 + m * 6
    let y0 = 162 - m * 20
    for k in range(41) {
      let t = k / 40
      let x = x0 + t * (198 - m * 6)
      let y = y0 - 108 * calc.pow(t, 2.2 / (0.6 + m * 0.12))
      if y < 20 { y = 20 }
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: if m == 1 { purple } else { green }, thickness: 0.8pt))
    draw.content(P(x0 + 14, y0 + 8), anchor: "center", text(4.5pt)[#m])
  }
})
