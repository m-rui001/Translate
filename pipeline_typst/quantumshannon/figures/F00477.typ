// F00477：两比特受控门 (a) CNOT 与 (b) 受控 U 门
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 505 / 1044, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1044
#let H = 505
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 34, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(4.5)))
}
#let Brace(x, y0, y1) = {
  let ym = (y0 + y1) / 2
  let d = 16
  draw.line(
    P(x + d, y0), P(x, y0 + 14), P(x, ym - 20), P(x - d, ym),
    P(x, ym + 20), P(x, y1 - 14), P(x + d, y1),
    stroke: (paint: ink, thickness: L(4.5)), join: "round",
  )
}
#let Dots(x, y, gap: 22) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * gap), radius: L(4.5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- (a) CNOT ----------------
  T(48, 160, [$|xi angle$], sz: 38)
  Brace(112, 38, 284)
  // 上比特：控制点
  draw.line(P(142, 51), P(448, 51), stroke: (paint: ink, thickness: L(5)))
  draw.circle(P(296, 51), radius: L(13), fill: ink, stroke: none)
  // 竖直控制线与下比特目标 ⊕
  draw.line(P(296, 51), P(296, 267), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(142, 267), P(275, 267), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(319, 267), P(448, 267), stroke: (paint: ink, thickness: L(5)))
  draw.circle(P(297, 267), radius: L(22), fill: white, stroke: (paint: ink, thickness: L(5)))
  draw.line(P(276, 267), P(318, 267), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(297, 246), P(297, 288), stroke: (paint: ink, thickness: L(5)))
  T(292, 448, [(a)], sz: 34, fnt: "Arial")

  // ---------------- (b) 受控 U ----------------
  T(635, 160, [$|xi angle$], sz: 38)
  Brace(707, 38, 284)
  // 上比特：控制点与竖直连线
  draw.line(P(737, 51), P(1043, 51), stroke: (paint: ink, thickness: L(5)))
  draw.circle(P(892, 51), radius: L(13), fill: ink, stroke: none)
  draw.line(P(892, 51), P(892, 190), stroke: (paint: ink, thickness: L(5)))
  // 下比特：受控 U 方框
  draw.line(P(737, 267), P(819, 267), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(974, 267), P(1043, 267), stroke: (paint: ink, thickness: L(5)))
  Box(815, 185, 978, 349)
  T(896, 267, [$U$], sz: 46)
  T(895, 448, [(b)], sz: 34, fnt: "Arial")
})
