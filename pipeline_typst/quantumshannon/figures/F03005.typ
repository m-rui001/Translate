// F03005：Stinespring 等距扩张 U^N_{A→BE}：A 的输入经扩张后输出 B、E 与参考系
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 409 / 794, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 794
#let H = 409
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let purple = rgb("#92278f")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 带阴影白框 U^N_{A→BE}
  draw.rect(P(134 + 7, 52 + 7), P(438 + 7, 215 + 7), fill: shd, stroke: none)
  draw.rect(P(134, 52), P(438, 215), fill: white, stroke: (paint: ink, thickness: L(5)))
  T(286, 132, [$U_(A -> B E)^cal(N)$], sz: 62)

  // 输入 A（红）
  draw.line(P(0, 91), P(134, 91), stroke: (paint: red, thickness: L(6.5)))
  T(75, 70, [$A$], sz: 34)

  // 上路输出 E：红 → 紫
  draw.line(P(438, 91), P(614, 91), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(614, 91), P(793, 91), stroke: (paint: purple, thickness: L(6.5)))
  T(760, 46, [$E$], sz: 34)

  // 下路输出 B：红斜线 → 蓝斜线 + 水平线
  draw.line(P(438, 170), P(500, 170), P(614, 305), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(614, 305), P(714, 405), P(793, 405), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(760, 360, [$B$], sz: 34)

  // 分界虚线（竖直 x=614 与水平 y=305）
  draw.line(P(614, 0), P(614, 305), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(0, 305), P(850, 305), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
})
