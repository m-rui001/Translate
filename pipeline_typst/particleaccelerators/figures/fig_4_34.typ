// 图 4.34  闭环轨道径向偏差随 R 的 V/U 形曲线（空心方块）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 6.40cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt)
#let W = 256
#let H = 149
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(26, 16), P(214, 120), stroke: 0.5pt, fill: none)
  // 横轴 R [cm] 260..360
  for k in range(11) {
    let x = 26 + k * 18.8
    draw.line(P(x, 120), P(x, 115), stroke: 0.4pt)
    if calc.rem(k, 2) == 0 { draw.content(P(x, 128), anchor: "center", text(4.2pt)[#(260 + k * 10)]) }
  }
  // 纵轴 -0.006..0.005
  for k in range(12) {
    let y = 120 - k * 8.5
    draw.line(P(26, y), P(31, y), stroke: 0.35pt)
    if calc.rem(k, 2) == 0 { draw.content(P(22, y), anchor: "east", text(4pt)[#(-0.006 + k * 0.001)]) }
  }
  draw.content(P(122, 142), anchor: "center", text(5pt)[$R$ [cm]])
  draw.content(P(10, 68), anchor: "center", text(4.5pt, rotate(-90deg)[$Delta R_{"eq"}$]))
  // 开口方块散点（左支下降，右支上升）
  for k in range(8) {
    let t = k / 7
    let x = 272 + t * 24
    let y = 0.0042 - 0.0095 * t * t
    draw.rect(P(x - 1.1, 120 - (y + 0.006) / 0.011 * 98 - 1.1), P(x + 1.1, 120 - (y + 0.006) / 0.011 * 98 + 1.1),
      fill: white, stroke: (paint: rgb("#222"), thickness: 0.35pt))
  }
  for k in range(8) {
    let t = k / 7
    let x = 322 + t * 32
    let y = -0.0052 + 0.010 * t * t + 0.004 * t
    draw.rect(P(x - 1.1, 120 - (y + 0.006) / 0.011 * 98 - 1.1), P(x + 1.1, 120 - (y + 0.006) / 0.011 * 98 + 1.1),
      fill: white, stroke: (paint: rgb("#222"), thickness: 0.35pt))
  }
  // 虚线
  draw.line(P(26, 120 - 0.006 / 0.011 * 98), P(214, 120 - 0.006 / 0.011 * 98), stroke: (paint: rgb("#555"), thickness: 0.3pt, dash: "dashed"))
  draw.content(P(150, 22), anchor: "center", text(4pt)[before/after R-Bρ 260-350 cm])
})
