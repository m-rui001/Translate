// F07207：A 与两条扩张信道 U N1、U N2：A_i' → U N_i → B_i、E_i
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 9cm * 404 / 396, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 396
#let H = 404
#let u = 9 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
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

  // 红色 A 主线：apex → 斜上 → 水平
  draw.line(P(3, 255), P(95, 74), P(392, 74), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(146, 44, [$A$], sz: 30)

  // 红色 A' 分支
  draw.line(P(3, 255), P(85, 160), P(169, 160), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(3, 255), P(85, 320), P(166, 320), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(120, 126, [$A_1'$], sz: 28)
  T(120, 288, [$A_2'$], sz: 28)

  // 扩张信道箱 U N_i
  Box(169, 99, 294, 210)
  T(231, 154, [$cal(U) cal(N)_1$], sz: 42)
  Box(166, 265, 297, 376)
  T(231, 320, [$cal(U) cal(N)_2$], sz: 42)

  // 输出 B_i（蓝）、E_i（紫）
  draw.line(P(294, 129), P(391, 129), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(294, 191), P(389, 191), stroke: (paint: purple, thickness: L(6)))
  draw.line(P(297, 298), P(387, 298), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(297, 359), P(386, 359), stroke: (paint: purple, thickness: L(6)))

  // 虚线框边界
  draw.line(P(320, 100), P(392, 100), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(313, 100), P(313, 402), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 输出标签
  T(355, 108, [$B_1$], sz: 28)
  T(355, 168, [$E_1$], sz: 28)
  T(355, 272, [$B_2$], sz: 28)
  T(355, 332, [$E_2$], sz: 28)
})
