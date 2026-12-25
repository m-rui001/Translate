// F07206：经典侧信息 X 与两条量子信道 N1、N2 的广播：A_i' → N_i → B_i
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 9cm * 422 / 393, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 393
#let H = 422
#let u = 9 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 26) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 经典侧信息 X（深灰粗线）
  draw.line(P(3, 275), P(83, 50), P(390, 50), stroke: (paint: bar, thickness: L(10)), join: "round")
  T(146, 24, [$X$], sz: 30)

  // 红色 A' 分支
  draw.line(P(3, 275), P(95, 175), P(169, 175), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(3, 275), P(85, 351), P(166, 351), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(120, 136, [$A_1'$], sz: 28)
  T(120, 310, [$A_2'$], sz: 28)

  // 两个信道箱
  Box(169, 118, 283, 227)
  T(226, 174, [$cal(N)_1$], sz: 46)
  Box(166, 284, 283, 394)
  T(224, 340, [$cal(N)_2$], sz: 46)

  // 红 → 蓝输出线
  draw.line(P(283, 175), P(310, 175), stroke: (paint: red, thickness: L(6)))
  draw.line(P(310, 175), P(391, 175), stroke: (paint: blue, thickness: L(6)))
  draw.line(P(283, 347), P(310, 347), stroke: (paint: red, thickness: L(6)))
  draw.line(P(310, 347), P(387, 347), stroke: (paint: blue, thickness: L(6)))

  // 右侧虚线框边界（竖线 + 顶部短横线）
  draw.line(P(315, 112), P(391, 112), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(308, 112), P(308, 420), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 输出标签
  T(350, 134, [$B_1$], sz: 30)
  T(350, 306, [$B_2$], sz: 30)
})
