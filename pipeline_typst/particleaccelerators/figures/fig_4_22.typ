// 图 4.22  两面板：左：不同初始条件的轨道曲线；右：密集的径向振荡波形
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 3.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 98
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：多曲线
  draw.rect(P(34, 14), P(108, 78), stroke: 0.4pt, fill: none)
  for j in range(3) {
    let pts = ()
    for k in range(41) {
      let t = k / 40
      let x = 36 + t * 68
      let y = 60 - (10 - j * 2) * calc.sin(t * 4 * calc.pi + j * 0.8) + 8 * t
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (rgb("#2f8f5f"), rgb("#2f5fc0"), rgb("#c0392b")).at(j), thickness: 0.4pt))
  }
  draw.content(P(70, 90), anchor: "center", text(3.8pt)[$R$ [cm]])
  // 右：密集振荡
  draw.rect(P(140, 14), P(320, 78), stroke: 0.4pt, fill: none)
  for j in range(4) {
    let pts = ()
    for k in range(161) {
      let t = k / 160
      let x = 142 + t * 174
      let y = 46 + (12 + j * 3) * calc.sin(t * 40 * calc.pi + j * 0.4) * (0.5 + 0.5 * t)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (rgb("#2f8f5f"), rgb("#2f5fc0"), rgb("#c0392b"), rgb("#222")).at(j), thickness: 0.35pt))
  }
  draw.content(P(230, 90), anchor: "center", text(3.8pt)[$s$ [m]])
  draw.content(P(230, 8), anchor: "center", text(4pt)[Zgoubi ...])
})
