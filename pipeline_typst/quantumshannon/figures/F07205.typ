// F07205：双信道 N1、N2 的广播信道：输入 U → (X1,X2)，输出 (Y1,Z1)、(Y2,Z2)
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 350 / 465, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 465
#let H = 350
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入 U 分叉
  T(22, 165, [$U$], sz: 32)
  draw.line(P(3, 164), P(123, 80), P(211, 80), stroke: (paint: bar, thickness: L(11)), join: "round")
  draw.line(P(3, 164), P(118, 251), P(208, 251), stroke: (paint: bar, thickness: L(11)), join: "round")

  // 两个信道箱
  Box(210, 27, 325, 136)
  T(267, 85, [$cal(N)_1$], sz: 50)
  Box(208, 193, 324, 304)
  T(266, 250, [$cal(N)_2$], sz: 50)

  // 输出线（每箱两条）
  draw.line(P(325, 51), P(464, 51), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(321, 118), P(464, 118), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(319, 215), P(464, 215), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(319, 281), P(464, 281), stroke: (paint: bar, thickness: L(11)))

  // 标签
  T(160, 52, [$X_1$], sz: 30)
  T(160, 222, [$X_2$], sz: 30)
  T(405, 20, [$Y_1$], sz: 30)
  T(405, 90, [$Z_1$], sz: 30)
  T(405, 185, [$Y_2$], sz: 30)
  T(405, 255, [$Z_2$], sz: 30)

  // 分界虚线
  draw.line(P(350, 8), P(350, 340), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
})
