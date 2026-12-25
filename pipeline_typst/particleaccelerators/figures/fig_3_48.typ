// 图 3.48  两面板：不同初始条件下的粒子轨道振荡波形（黑/红/蓝）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 109
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panel(ox) = {
    draw.rect(P(ox, 16), P(ox + 146, 86), stroke: 0.4pt, fill: none)
    for j in range(3) {
      let pts = ()
      for k in range(81) {
        let t = k / 80
        let x = ox + 4 + t * 138
        let amp = (26, 18, 10).at(j)
        let y = 50 - amp * calc.sin(t * 14 * calc.pi + j * 0.8) * (0.4 + 0.6 * (1 - t))
        pts.push(P(x, y))
      }
      draw.line(..pts, stroke: (paint: (rgb("#222"), red, blue).at(j), thickness: 0.42pt))
    }
    draw.content(P(ox + 73, 100), anchor: "center", text(4pt)[$t$ [s]])
    draw.content(P(ox + 73, 8), anchor: "center", text(4pt)[$X$ [m]])
  }
  panel(6)
  panel(170)
})
