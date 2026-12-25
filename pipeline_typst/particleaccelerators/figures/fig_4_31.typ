// 图 4.31  双面板：左：振荡状态曲线；右：不同条件（130 kA / 2 MeV / 20 MeV）的轨道曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 124
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2f9a5f")
#let orange = rgb("#d07020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左面板
  draw.rect(P(34, 18), P(150, 96), stroke: 0.4pt, fill: none)
  for j in range(4) {
    let pts = ()
    for k in range(61) {
      let t = k / 60
      let x = 38 + t * 108
      let y = 58 - (12 - j * 2) * calc.sin(t * 5 * calc.pi + j * 0.3) * (0.5 + 0.8 * t) + (j - 1.5) * 4
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (green, rgb("#2f5fc0"), orange, rgb("#222")).at(j), thickness: 0.45pt))
  }
  draw.content(P(92, 106), anchor: "center", text(4pt)[$R$ [cm]])
  draw.content(P(92, 10), anchor: "center", text(4pt)[初始 ...])
  // 右面板
  draw.rect(P(176, 18), P(318, 96), stroke: 0.4pt, fill: none)
  for j in range(4) {
    let pts = ()
    for k in range(41) {
      let t = k / 40
      let x = 180 + t * 134
      let y = 94 - 72 * calc.pow(calc.min(1, t * 1.15), 1.4 / (0.8 + j * 0.25))
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: green, thickness: 0.5pt))
  }
  draw.content(P(246, 106), anchor: "center", text(4pt)[$R$ [cm]])
  draw.content(P(184, 34), anchor: "west", text(3.8pt)[130 kA])
  draw.content(P(184, 48), anchor: "west", text(3.8pt)[2 MeV])
  draw.content(P(184, 62), anchor: "west", text(3.8pt)[20 MeV])
})
