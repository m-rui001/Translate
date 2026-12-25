// 图 3.43  左：局部圆弧轨道段；右：两幅多色振荡波形（含图例）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 4.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.2pt)
#let W = 327
#let H = 115
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#8a3fa8")
#let teal = rgb("#2f9a9a")
#let blue = rgb("#2f5fc0")
#let gold = rgb("#c09a20")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：局部圆弧
  draw.rect(P(4, 8), P(44, 108), stroke: 0.4pt, fill: none)
  draw.line(P(20, 88), P(24, 66), P(26, 60), P(28, 66), stroke: (paint: purple, thickness: 0.8pt))
  draw.line(P(34, 70), P(38, 44), P(40, 36), P(42, 44), stroke: (paint: teal, thickness: 0.8pt))
  draw.content(P(24, 112), anchor: "center", text(3.8pt)[$X_("Lab")$ [m]])
  // 右：两幅波形
  let panel(ox, oy) = {
    draw.rect(P(ox, oy), P(ox + 110, oy + 84), stroke: 0.4pt, fill: none)
    for j in range(3) {
      let pts = ()
      for k in range(81) {
        let t = k / 80
        let x = ox + 4 + t * 102
        let y = oy + 42 - (20 - j * 6) * calc.sin(t * 10 * calc.pi + j * 0.7)
        pts.push(P(x, y))
      }
      draw.line(..pts, stroke: (paint: (purple, teal, blue).at(j), thickness: 0.4pt))
    }
    draw.content(P(ox + 55, oy - 4), anchor: "center", text(3.5pt)[$Z$ [m]])
  }
  panel(56, 22)
  panel(210, 22)
  draw.content(P(160, 14), anchor: "center", text(3.5pt)[$theta$ [rad]])
  draw.content(P(70, 14), anchor: "center", text(3.5pt)[$t$ [s]])
  draw.content(P(280, 14), anchor: "center", text(3.5pt)[$t$ [s]])
})
