// F10762：含经典侧信息 X 与解码器 D1、D2 的四阶段（σ、ω、θ、τ）信道电路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 457 / 791, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 791
#let H = 457
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 26, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 经典侧信息 X（深灰粗折线）
  draw.line(P(4, 238), P(70, 49), P(791, 49), stroke: (paint: bar, thickness: L(10)), join: "round")
  T(120, 24, [$X$], sz: 30)

  // 虚线框边界（右上角）
  draw.line(P(311, 82), P(311, 430), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(311, 82), P(791, 82), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  // 红色 A1'、A2' 分支
  draw.line(P(4, 238), P(85, 172), P(166, 172), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(4, 238), P(85, 339), P(166, 339), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(122, 136, [$A_1'$], sz: 28)
  T(122, 302, [$A_2'$], sz: 28)

  // 扩张信道箱 U N1、U N2
  Box(166, 118, 294, 227)
  T(230, 172, [$cal(U) cal(N)_1$], sz: 44)
  Box(166, 285, 294, 393)
  T(230, 339, [$cal(U) cal(N)_2$], sz: 44)

  // 输出：B_i（蓝）、E_i（紫）
  draw.line(P(294, 143), P(400, 143), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(294, 206), P(791, 206), stroke: (paint: purple, thickness: L(6)))
  draw.line(P(294, 315), P(791, 315), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(294, 374), P(791, 374), stroke: (paint: purple, thickness: L(6)))

  // 解码器 D1、D2 与经典线 Y
  Box(400, 104, 498, 185)
  T(449, 145, [$cal(D)_1$], sz: 42)
  draw.line(P(498, 145), P(594, 145), stroke: (paint: bar, thickness: L(11)))
  Box(594, 104, 691, 185)
  T(642, 145, [$cal(D)_2$], sz: 42)
  draw.line(P(691, 145), P(786, 145), stroke: (paint: purple, thickness: L(6)))

  // 线路标签
  T(345, 118, [$B_1$], sz: 28)
  T(345, 184, [$E_1$], sz: 28)
  T(345, 270, [$B_2$], sz: 28)
  T(345, 352, [$E_2$], sz: 28)
  T(540, 118, [$Y$], sz: 28)
  T(740, 116, [$E_1'$], sz: 28)

  // 底部阶段标记 σ、ω、θ、τ
  T(140, 428, [$sigma$], sz: 30)
  T(390, 428, [$omega$], sz: 30)
  T(545, 428, [$theta$], sz: 30)
  T(688, 428, [$tau$], sz: 30)
})
