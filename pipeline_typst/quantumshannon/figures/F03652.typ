// F03652：H + CNOT + id_{A'→B} 线路（与 F03376 类似的纠缠制备线路，无 H 标注于独立框）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 12cm * 462 / 860, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 860
#let H = 462
#let u = 12 / W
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

  // 初态
  T(48, 32, [$|psi angle_A$], sz: 36)
  T(48, 242, [$|0 angle_(A')$], sz: 36)

  // 上比特红线（存在控制点）
  draw.line(P(67, 27), P(855, 27), stroke: (paint: red, thickness: L(6.5)))
  draw.circle(P(253, 27), radius: L(13), fill: ink, stroke: none)
  draw.line(P(253, 27), P(253, 242), stroke: (paint: ink, thickness: L(5)))

  // 下比特：⊕ 目标 + id 箱
  draw.line(P(67, 242), P(232, 242), stroke: (paint: red, thickness: L(6.5)))
  draw.circle(P(253, 242), radius: L(22), fill: white, stroke: (paint: ink, thickness: L(5)))
  draw.line(P(233, 242), P(273, 242), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(253, 222), P(253, 262), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(275, 242), P(311, 242), stroke: (paint: red, thickness: L(6.5)))
  draw.rect(P(318, 200), P(479, 301), fill: shd, stroke: none)
  draw.rect(P(311, 193), P(472, 294), fill: white, stroke: (paint: ink, thickness: L(5)))
  T(391, 245, [$op("id")_(A' -> B)$], sz: 46)
  draw.line(P(472, 242), P(520, 242), P(618, 355), stroke: (paint: red, thickness: L(6.5)), join: "round")

  // 分界虚线
  draw.line(P(0, 355), P(860, 355), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 蓝色部分
  draw.line(P(618, 355), P(722, 460), P(855, 460), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(835, 430, [$B$], sz: 36)
})
