// F00476：两比特寄存器上应用 X 门的三种情况 (a)(b)(c)
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 548 / 1639, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1639
#let H = 548
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 34, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 带阴影白框
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(4.5)))
}
// 两比特左花括号
#let Brace(x, y0, y1) = {
  let ym = (y0 + y1) / 2
  let d = 16
  draw.line(
    P(x + d, y0), P(x, y0 + 14), P(x, ym - 20), P(x - d, ym),
    P(x, ym + 20), P(x, y1 - 14), P(x + d, y1),
    stroke: (paint: ink, thickness: L(4.5)), join: "round",
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- (a) 上比特作用 X ----------------
  T(48, 196, [$|xi angle$], sz: 38)
  Brace(112, 62, 342)
  draw.line(P(142, 96), P(215, 96), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(377, 96), P(448, 96), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(142, 312), P(448, 312), stroke: (paint: ink, thickness: L(5)))
  Box(215, 15, 377, 177)
  T(296, 96, [$X$], sz: 40)
  T(290, 505, [(a)], sz: 34, fnt: "Arial")

  // ---------------- (b) 下比特作用 X ----------------
  T(635, 196, [$|xi angle$], sz: 38)
  Brace(707, 64, 345)
  draw.line(P(737, 78), P(1043, 78), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(737, 295), P(811, 295), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(972, 295), P(1043, 295), stroke: (paint: ink, thickness: L(5)))
  Box(811, 213, 972, 378)
  T(892, 295, [$X$], sz: 40)
  T(847, 505, [(b)], sz: 34, fnt: "Arial")

  // ---------------- (c) 两个比特均作用 X ----------------
  T(1205, 196, [$|xi angle$], sz: 38)
  Brace(1300, 80, 365)
  draw.line(P(1333, 93), P(1407, 93), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(1570, 93), P(1638, 93), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(1333, 309), P(1407, 309), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(1570, 309), P(1638, 309), stroke: (paint: ink, thickness: L(5)))
  Box(1407, 12, 1570, 176)
  T(1488, 93, [$X$], sz: 40)
  Box(1407, 228, 1570, 391)
  T(1488, 309, [$X$], sz: 40)
  T(1455, 505, [(c)], sz: 34, fnt: "Arial")
})
