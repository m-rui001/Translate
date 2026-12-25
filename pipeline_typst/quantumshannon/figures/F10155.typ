// F10155：含参考系 R^n 的编码–恒等信道–解码示意图：R^n 保持、A^n → E → id → D → B'^n
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 587 / 1199, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1199
#let H = 587
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 24), radius: L(6), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 参考系 R^n 的紫色大回路
  draw.line(P(25, 215), P(198, 45), P(985, 45), P(1155, 215), stroke: (paint: purple, thickness: L(6)), join: "round")
  T(248, 22, [$R^n$], sz: 30)
  T(218, 122, "参考", sz: 30, fnt: "Arial")

  // 水平分界虚线 y=215 与竖直分界虚线 x=660
  draw.line(P(0, 215), P(1199, 215), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(660, 215), P(660, 585), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  // Alice / Bob 标签
  T(205, 288, "Alice", sz: 28, fnt: "Arial")
  T(942, 288, "Bob", sz: 28, fnt: "Arial")

  // 红色 A^n 输入支路
  draw.line(P(25, 215), P(198, 395), P(267, 395), stroke: (paint: red, thickness: L(6)), join: "round")
  T(235, 360, [$A^n$], sz: 30)

  // 编码器 E 与解码器 D 高框
  Box(267, 259, 385, 535)
  T(326, 398, [$cal(E)$], sz: 58)
  Box(795, 259, 912, 535)
  T(853, 398, [$cal(D)$], sz: 58)

  // 三条经 id 的连线（第 1、中间、n 行）
  let rows = (278, 373, 505)
  for y in rows {
    draw.line(P(385, y), P(519, y), stroke: (paint: ink, thickness: L(5)))
    Box(519, y - 31, 586, y + 31)
    T(552, y, [id], sz: 22, fnt: "Arial")
    draw.line(P(586, y), P(795, y), stroke: (paint: ink, thickness: L(5)))
  }

  // 省略号
  Dots(425, 440)
  Dots(560, 436)
  Dots(770, 432)

  // 蓝色 B'^n 输出支路
  draw.line(P(912, 397), P(985, 397), P(1155, 215), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(962, 360, [$B'^n$], sz: 30)
})
