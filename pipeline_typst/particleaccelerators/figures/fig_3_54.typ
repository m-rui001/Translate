// 图 3.54  两面板：倒 U 形（抛物线）分布曲线与散点（棕色/黑色）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 327
#let H = 112
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let brown = rgb("#8a5a2b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panel(ox, col, title) = {
    draw.rect(P(ox, 20), P(ox + 146, 92), stroke: 0.4pt, fill: none)
    let pts = ()
    for k in range(41) {
      let t = k / 40
      let x = ox + 4 + t * 138
      let y = 88 - 62 * calc.sin(t * calc.pi)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
    for k in range(15) {
      let t = (k + 0.5) / 15
      draw.circle(P(ox + 4 + t * 138, 88 - 62 * calc.sin(t * calc.pi)), radius: 0.65 * u, fill: col, stroke: none)
    }
    for k in range(5) {
      draw.content(P(ox + 4 + k * 34.5, 100), anchor: "center", text(3.5pt)[#(k)])
    }
    draw.content(P(ox + 73, 8), anchor: "center", text(3.8pt)[#title])
  }
  panel(8, brown, [Zgoubi ...])
  panel(170, rgb("#222"), [Zgoubi ...])
})
