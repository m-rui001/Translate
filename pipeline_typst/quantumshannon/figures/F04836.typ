// F04836：信道 N 与译码器 D 串联：X → N → Y → D → X̂
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 135 / 564, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 564
#let H = 135
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(6)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y = 63
  // 粗黑传输线
  draw.line(P(0, y), P(80, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(197, y), P(345, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(462, y), P(564, y), stroke: (paint: bar, thickness: L(11)))

  // 信道 N 与译码器 D 箱
  Box(80, 10, 197, 122)
  T(139, y, [$cal(N)$], sz: 50)
  Box(345, 10, 462, 122)
  T(404, y, [$cal(D)$], sz: 50)

  // 输入/中间/输出标签
  T(32, 38, [$X$], sz: 32)
  T(270, 38, [$Y$], sz: 32)
  T(505, 38, [$hat(X)$], sz: 32)
})
