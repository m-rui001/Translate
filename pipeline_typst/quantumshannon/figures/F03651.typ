// F03651：信道 Δ_Z 的输出分为 A（直通）与 B（经参考系/环境）两支的冯·诺依曼链示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 241 / 562, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 562
#let H = 241
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 32) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入 A
  draw.line(P(8, 88), P(140, 88), stroke: (paint: red, thickness: L(6.5)))
  T(72, 62, [$A$], sz: 36)

  // Δ_Z 箱
  draw.rect(P(147, 28), P(304, 166), fill: shd, stroke: none)
  draw.rect(P(140, 21), P(297, 159), fill: white, stroke: (paint: ink, thickness: L(5)))
  T(218, 92, [$Delta_Z$], sz: 46)

  // 上支红线 A（直通）
  draw.line(P(297, 49), P(548, 49), stroke: (paint: red, thickness: L(6.5)))
  T(332, 22, [$A$], sz: 34)
  T(535, 20, [$A$], sz: 34)

  // 下支：红斜线 → 蓝斜线 + 水平线
  draw.line(P(297, 137), P(350, 137), P(416, 181), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(416, 181), P(472, 237), P(548, 237), stroke: (paint: blue, thickness: L(6.5)), join: "round")

  // 分界虚线
  draw.line(P(0, 181), P(562, 181), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(535, 212, [$B$], sz: 34)
})
