// 图 3.29  双对数图：ΔS vs E_k [MeV]（四条下降曲线/点列）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 284
#let H = 198
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(44, 20), P(258, 164), stroke: 0.5pt, fill: none)
  // 横轴 E_k [MeV] 0..5
  for k in range(11) {
    let x = 44 + k * 21.4
    draw.line(P(x, 164), P(x, 159), stroke: 0.4pt)
    draw.content(P(x, 172), anchor: "center", text(4.5pt)[#(k * 0.5)])
  }
  // 纵轴对数 0.01..1
  for k in range(3) {
    let y = 164 - k * 60
    draw.line(P(44, y), P(49, y), stroke: 0.4pt)
    draw.content(P(40, y), anchor: "east", text(4.5pt)[#(("0.01", "0.1", "1").at(k))])
  }
  draw.content(P(150, 188), anchor: "center", text(5.5pt)[$E_k$ [MeV]])
  draw.content(P(16, 92), anchor: "center", text(5.5pt, rotate(-90deg)[$Delta S / S$]))
  // 四条下降曲线（幂律）
  let curve(c0, p, col) = {
    let pts = ()
    for k in range(41) {
      let e = 0.2 + k * 4.8 / 40
      let v = c0 * calc.pow(e, -p)
      pts.push(P(44 + e / 5 * 214, 164 - (calc.ln(v / 0.01) / calc.ln(100)) * 120))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 0.7pt))
  }
  curve(0.62, 0.55, rgb("#222"))
  curve(0.42, 0.60, red)
  curve(0.28, 0.65, blue)
  curve(0.16, 0.55, rgb("#555"))
  // 数据点
  for k in range(8) {
    let e = 0.3 + k * 0.42
    draw.circle(P(44 + e / 5 * 214, 164 - 118 * calc.exp(-e * 0.4)), radius: 0.9 * u, fill: white, stroke: (paint: rgb("#222"), thickness: 0.5pt))
  }
  // 图例
  draw.content(P(180, 40), anchor: "west", text(4.5pt)[$Delta S / S$ ...])
  draw.content(P(180, 52), anchor: "west", text(4.2pt)[$G gamma = 0.7$])
  draw.line(P(170, 70), P(190, 70), stroke: (paint: red, thickness: 0.6pt))
  draw.content(P(194, 70), anchor: "west", text(4.2pt)[$G gamma$ ...])
})
