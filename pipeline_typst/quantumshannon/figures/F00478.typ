// F00478：Bell 态 |Φ⁺⟩_{AB} 的两条分支（红/蓝）与中间虚线（条件标注示意）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 8cm * 258 / 457, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 457
#let H = 258
#let u = 8 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")

#let T(x, y, body, sz: 28) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧 Bell 态标签
  T(100, 154, [$|Phi^+ angle_(A B)$], sz: 34)

  // 红、蓝两条分支（由同一顶点张开）
  draw.line(P(214, 150), P(320, 50), P(452, 50), stroke: (paint: red, thickness: L(5.5)), join: "round")
  draw.line(P(214, 150), P(320, 255), P(452, 255), stroke: (paint: blue, thickness: L(5.5)), join: "round")

  // 中间灰色虚线
  draw.line(P(215, 150), P(452, 150), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))

  // 上、下分支标签
  T(378, 24, [$A$], sz: 34)
  T(390, 228, [$B$], sz: 34)
})
