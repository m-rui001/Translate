// F07208：经典侧信息 X 与两条扩张信道 U N1、U N2：A_i' → U N_i → B_i、E_i
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 9cm * 422 / 391, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 391
#let H = 422
#let u = 9 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 25) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 经典侧信息 X（深灰粗线）
  draw.line(P(3, 280), P(84, 50), P(390, 50), stroke: (paint: bar, thickness: L(10)), join: "round")
  T(138, 25, [$X$], sz: 30)

  // 红色 A' 分支
  draw.line(P(3, 280), P(95, 178), P(164, 178), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(3, 280), P(85, 354), P(164, 354), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(120, 146, [$A_1'$], sz: 28)
  T(120, 316, [$A_2'$], sz: 28)

  // 扩张信道箱
  Box(164, 118, 289, 228)
  T(226, 173, [$cal(U) cal(N)_1$], sz: 42)
  Box(164, 284, 295, 395)
  T(226, 339, [$cal(U) cal(N)_2$], sz: 42)

  // 输出 B_i（蓝）、E_i（紫）
  draw.line(P(289, 148), P(389, 148), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(285, 208), P(388, 208), stroke: (paint: purple, thickness: L(6)))
  draw.line(P(289, 317), P(385, 317), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(289, 377), P(383, 377), stroke: (paint: purple, thickness: L(6)))

  // 虚线框边界
  draw.line(P(315, 110), P(390, 110), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(308, 110), P(308, 420), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 输出标签
  T(350, 122, [$B_1$], sz: 28)
  T(350, 182, [$E_1$], sz: 28)
  T(350, 290, [$B_2$], sz: 28)
  T(350, 350, [$E_2$], sz: 28)
})
