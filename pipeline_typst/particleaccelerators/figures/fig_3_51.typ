// 图 3.51  轨道闭合性/分量随参数变化的稀疏曲线（含虚线框与细线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.49cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 213
#let H = 145
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部刻度文字
  draw.content(P(106, 12), anchor: "center", text(4pt)[$alpha$ ...])
  // 大虚线框
  draw.rect(P(14, 22), P(198, 132), stroke: (paint: rgb("#333"), thickness: 0.4pt, dash: "dashed"), fill: none)
  draw.rect(P(96, 34), P(198, 116), stroke: (paint: rgb("#333"), thickness: 0.35pt, dash: "dashed"), fill: none)
  draw.line(P(96, 34), P(96, 132), stroke: (paint: rgb("#333"), thickness: 0.35pt, dash: "dashed"))
  // 细曲线/点线
  let pts = ()
  for k in range(41) {
    let t = k / 40
    let x = 14 + t * 184
    let y = 76 - 30 * t * t + 8 * calc.sin(t * 9)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#222"), thickness: 0.6pt))
  draw.content(P(26, 46), anchor: "west", text(4pt)[$y$])
  draw.content(P(190, 140), anchor: "east", text(4pt)[$s$ [m]])
})
