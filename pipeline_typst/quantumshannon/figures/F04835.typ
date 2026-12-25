// F04835：信道串联 (a) X→N1→Y→N2→Z 与带旁路参考系的 (b) 示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 417 / 1604, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1604
#let H = 417
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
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

  // 左右子图边框
  draw.rect(P(1, 1), P(704, 331), stroke: (paint: rgb("#999999"), thickness: L(2)))
  draw.rect(P(757, 1), P(1602, 331), stroke: (paint: rgb("#999999"), thickness: L(2)))
  T(352, 388, [(a)], sz: 32, fnt: "Arial")
  T(1178, 388, [(b)], sz: 32, fnt: "Arial")

  let y = 228
  // ============ (a) ============
  draw.line(P(71, y), P(151, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(268, y), P(416, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(533, y), P(634, y), stroke: (paint: bar, thickness: L(11)))
  Box(151, 173, 268, 285)
  T(210, y, [$cal(N)_1$], sz: 46)
  Box(416, 173, 533, 285)
  T(475, y, [$cal(N)_2$], sz: 46)
  T(110, 198, [$X$], sz: 32)
  T(342, 198, [$Y$], sz: 32)
  T(590, 198, [$Z$], sz: 32)

  // ============ (b) ============
  // 下路（信道链，整体右移 909）
  draw.line(P(973, y), P(1060, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(1177, y), P(1325, y), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(1442, y), P(1542, y), stroke: (paint: bar, thickness: L(11)))
  Box(1060, 173, 1177, 285)
  T(1119, y, [$cal(N)_1$], sz: 46)
  Box(1325, 173, 1442, 285)
  T(1384, y, [$cal(N)_2$], sz: 46)
  T(1015, 198, [$X'$], sz: 32)
  T(1250, 198, [$Y$], sz: 32)
  T(1500, 198, [$Z$], sz: 32)
  // 上路参考系：粗线由 apex 斜上再水平向右
  draw.line(P(908, 148), P(970, 74), P(1542, 74), stroke: (paint: bar, thickness: L(11)), join: "round")
  draw.line(P(908, 148), P(973, 225), stroke: (paint: bar, thickness: L(11)), join: "round")
  T(1030, 46, [$X$], sz: 32)
  // 灰色虚线
  draw.line(P(757, 148), P(1602, 148), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
})
