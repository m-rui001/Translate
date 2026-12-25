// F11207：Bell 态 |Φ⁺⟩_{AB} 经条件操作 X、Z 与信道 N_{A→B'} 后输出 B' 的示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 345 / 1096, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1096
#let H = 345
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 经典控制位 z、x（粗黑折线）
  draw.line(P(144, 29), P(430, 29), P(430, 91), stroke: (paint: bar, thickness: L(12)), join: "round")
  draw.line(P(144, 66), P(344, 66), P(344, 91), stroke: (paint: bar, thickness: L(12)), join: "round")
  T(120, 28, [$z$], sz: 32)
  T(118, 64, [$x$], sz: 32)

  // 左侧 Bell 态与分支顶点
  T(55, 238, [$|Phi^+ angle_(A B)$], sz: 34)
  let ax = 130
  let ay = 235
  draw.line(P(ax, ay), P(220, 155), P(302, 155), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(250, 130, [$A$], sz: 30)

  // X、Z 门与 N_{A→B'} 信道
  Box(302, 91, 378, 173)
  T(340, 132, [$X$], sz: 40)
  draw.line(P(378, 155), P(392, 155), stroke: (paint: red, thickness: L(6)))
  Box(392, 91, 470, 173)
  T(431, 132, [$Z$], sz: 40)
  draw.line(P(470, 155), P(515, 155), stroke: (paint: red, thickness: L(6)))
  Box(515, 73, 791, 196)
  T(653, 135, [$cal(N)_(A -> B')$], sz: 52)

  // 输出：红 → 蓝，经过分界虚线处进入 B'
  draw.line(P(791, 155), P(850, 155), P(945, 235), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(945, 235), P(990, 284), P(1094, 284), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(1035, 252, [$B'$], sz: 32)

  // 下支蓝线 B
  draw.line(P(ax, ay), P(220, 340), P(1094, 340), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(250, 313, [$B$], sz: 30)

  // 分界虚线
  draw.line(P(0, 235), P(1096, 235), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
})
