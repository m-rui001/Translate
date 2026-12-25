// 图 3.44  两面板：多粒子轨道坐标随时间的密集振荡曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 3.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 327
#let H = 116
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let cols = (rgb("#2f8f5f"), rgb("#2f5fc0"), rgb("#c0392b"), rgb("#c09a20"), rgb("#7a3fa8"))
#let panel(ox, n) = {
  draw.rect(P(ox, 14), P(ox + 150, 100), stroke: 0.4pt, fill: none)
  for j in range(n) {
    let pts = ()
    for k in range(101) {
      let t = k / 100
      let x = ox + 4 + t * 142
      let y = 54 - (8 + calc.rem(j, 3) * 10) * calc.sin(t * 30 * calc.pi + j * 0.5) - (j - 1.5) * 8
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: cols.at(calc.rem(j, 5)), thickness: 0.32pt))
  }
  draw.content(P(ox + 75, 108), anchor: "center", text(3.5pt)[$t$ [s]])
  draw.content(P(ox + 75, 6), anchor: "center", text(3.5pt)[$Z$ [m]])
  draw.rect(P(ox + 86, 18), P(ox + 146, 38), stroke: 0.3pt, fill: white)
  for j in range(4) {
    draw.line(P(ox + 90, 22 + j * 4), P(ox + 104, 22 + j * 4), stroke: (paint: cols.at(j), thickness: 0.4pt))
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(4, 5)
  panel(170, 5)
})
