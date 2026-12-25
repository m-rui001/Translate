// F10761：单一编码器 E 与单一解码器 D 经三条并行信道 N（各传输 A'→B）的示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 417 / 716, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 716
#let H = 417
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
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 21), radius: L(5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(230, 40, "Alice", sz: 28, fnt: "Arial")
  T(558, 40, "Bob", sz: 28, fnt: "Arial")
  draw.line(P(450, 6), P(450, 410), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // M 输入/输出与总线
  draw.line(P(0, 231), P(144, 231), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(645, 231), P(716, 231), stroke: (paint: bar, thickness: L(11)))
  T(105, 190, [$M$], sz: 32)
  T(680, 190, [$M'$], sz: 32)

  // E、D 大框
  Box(144, 91, 258, 371)
  T(201, 232, [$cal(E)$], sz: 72)
  Box(531, 91, 645, 371)
  T(588, 232, [$cal(D)$], sz: 72)

  // 三条并行信道
  let rows = (109, 205, 339)
  for y in rows {
    Box(327, y - 31, 393, y + 31)
    T(360, y, [$cal(N)$], sz: 44)
    draw.line(P(258, y), P(327, y), stroke: (paint: red, thickness: L(6)))
    draw.line(P(393, y), P(531, y), stroke: (paint: blue, thickness: L(6)))
    T(292, y - 30, [$A'$], sz: 28)
    T(497, y - 30, [$B$], sz: 28)
  }

  // 省略号
  Dots(294, 272)
  Dots(500, 272)
})
