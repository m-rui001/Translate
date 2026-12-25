// 图 4.26  多组粒子轨迹随圈数的演化：前段聚束、后段分叉成若干支
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 256
#let H = 161
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#6a2f9c")
#let orange = rgb("#d07020")
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(16, 14), P(244, 132), stroke: 0.5pt, fill: none)
  // 横轴 Turn 0..4000
  for k in range(5) {
    let x = 16 + k * 57
    draw.line(P(x, 132), P(x, 127), stroke: 0.4pt)
    draw.content(P(x, 140), anchor: "center", text(4.5pt)[#(k * 1000)])
  }
  // 纵轴 -1..1
  for k in range(5) {
    let y = 132 - k * 27
    draw.line(P(16, y), P(21, y), stroke: 0.4pt)
    draw.content(P(12, y), anchor: "east", text(4.5pt)[#(-1 + k * 0.5)])
  }
  draw.content(P(130, 156), anchor: "center", text(5.5pt)[圈数])
  // 前段（Turn < 1900）: 多条曲线聚在 y≈1
  for j in range(4) {
    draw.line(P(18, 22 + j * 1.5), P(122, 22 + j * 1.5), stroke: (paint: (purple, orange, red, rgb("#222")).at(j), thickness: 0.6pt))
  }
  // 过渡区（1900–2100）快速下降并分叉
  for j in range(6) {
    let pts = ()
    for k in range(11) {
      let t = k / 10
      let x = 122 + t * 14
      let y = 22 + j * 2 + 70 * (0.3 + 0.12 * j) * calc.pow(t, 2.2)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (purple, orange, red, rgb("#222"), blue, purple).at(j), thickness: 0.55pt))
  }
  // 后段：6 条分支各自保持在固定纵值并伴随小幅振荡
  let levels = (56, 68, 80, 92, 104, 118)
  for j in range(6) {
    let pts = ()
    for k in range(61) {
      let t = k / 60
      let x = 136 + t * 106
      let y = levels.at(j) + 3.5 * calc.sin(t * 24 * calc.pi + j)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (purple, orange, red, rgb("#222"), blue, purple).at(j), thickness: 0.55pt))
  }
})
