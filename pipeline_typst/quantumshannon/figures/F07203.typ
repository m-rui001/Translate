// F07203：Alice 的输入 U 经两条信道 N1、N2 分别发送 X1、X2 给 Bob，输出 Y1、Y2
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 346 / 470, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 470
#let H = 346
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入 U 分叉
  T(22, 152, [$U$], sz: 34)
  draw.line(P(3, 155), P(80, 69), P(169, 69), stroke: (paint: bar, thickness: L(11)), join: "round")
  draw.line(P(3, 155), P(77, 241), P(170, 241), stroke: (paint: bar, thickness: L(11)), join: "round")

  // 两条信道
  Box(169, 16, 284, 127)
  T(226, 71, [$cal(N)_1$], sz: 52)
  Box(166, 182, 283, 294)
  T(224, 238, [$cal(N)_2$], sz: 52)

  // 输出
  draw.line(P(284, 69), P(469, 69), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(283, 241), P(469, 241), stroke: (paint: bar, thickness: L(11)))

  // 标签
  T(115, 40, [$X_1$], sz: 32)
  T(108, 212, [$X_2$], sz: 32)
  T(405, 40, [$Y_1$], sz: 32)
  T(405, 212, [$Y_2$], sz: 32)

  // 分界虚线
  draw.line(P(307, 8), P(307, 334), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
  T(145, 310, "Alice", sz: 30, fnt: "Arial")
  T(370, 310, "Bob", sz: 30, fnt: "Arial")
})
