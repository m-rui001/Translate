// 图 3.35  两幅粒子轨道振荡波形图（绿色/蓝色曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 113
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2f8f5f")
#let blue = rgb("#2f5fc0")
#let panel(ox) = {
  draw.rect(P(ox, 22), P(ox + 140, 96), stroke: 0.5pt, fill: none)
  // 多组振荡曲线
  for j in range(3) {
    let pts = ()
    for k in range(61) {
      let t = k / 60
      let x = ox + 4 + t * 132
      let y = 70 - 18 * calc.sin(t * 12.5 * calc.pi + j * 1.2) * (0.5 + 0.2 * j)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: if j == 1 { blue } else { green }, thickness: 0.55pt))
  }
  for k in range(5) {
    let x = ox + 4 + k * 33
    draw.line(P(x, 96), P(x, 91), stroke: 0.3pt)
    draw.content(P(x, 103), anchor: "center", text(3.8pt)[#(k * 2)])
  }
  draw.content(P(ox + 70, 14), anchor: "center", text(4.2pt)[$Z$ [m]])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(8)
  panel(174)
  draw.content(P(4, 8), anchor: "west", text(4pt)[Zgoubi ...])
})
