// 图 5.5  电子感应加速器中动能随圈数线性增长（zpop 绘图）
// 原图 213×163 px：gnuplot 白底、细黑框、蓝色直线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8.4cm, height: 6.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt)
#let W = 213
#let H = 163
#let u = 8.4 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#1a3fd0")
#let black = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题与日期
  draw.content(P(110, 13), anchor: "center", text(size: 5pt)[Zgoubi: Spop])
  draw.content(P(110, 27), anchor: "center", text(size: 4.4pt)[13-10-2023])
  draw.content(P(133, 44), anchor: "center", text(size: 5pt)[动能 (MeV) 随圈数变化])
  // 坐标框：左 x=62，右 x=207，上 y=52，下 y=138
  draw.rect(P(62, 52), P(207, 138), stroke: (paint: black, thickness: 0.45pt), fill: none)
  // 数据直线：0 → 3.5e6 圈，0 → 300 MeV
  draw.line(P(62, 138), P(207, 52), stroke: (paint: blue, thickness: 0.8pt))
  // y 刻度与标签
  for i in range(1, 7) {
    let yy = 138 - (i / 6) * 86
    draw.line(P(62, yy), P(65, yy), stroke: (paint: black, thickness: 0.4pt))
    draw.content(P(59, yy), anchor: "east", text(size: 4.2pt)[#(i * 50)])
  }
  // x 刻度与标签
  let xs = ((0, "0.0"), (5, "5.00001"), (10, "1."), (15, "1.5"), (20, "2."), (25, "2.5"), (30, "3."))
  for (k, lab) in xs {
    let xx = 62 + (k / 35) * 145
    draw.line(P(xx, 138), P(xx, 141), stroke: (paint: black, thickness: 0.4pt))
    draw.content(P(xx, 148), anchor: "center", text(size: 4pt)[#lab])
  }
  draw.content(P(190, 148), anchor: "center", text(size: 4pt)[E+6])
  draw.content(P(139, 154), anchor: "center", text(size: 4.5pt)[圈数])
})
