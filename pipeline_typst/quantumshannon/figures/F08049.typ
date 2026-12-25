// F08049：联合典型集、边缘典型集之积及全集（序列对）的大小关系示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 1050 / 2055, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2055
#let H = 1050
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let RBox(x0, y0, x1, y1, rad: 26, sh: 9, sw: 3.2) = {
  if sh > 0 { draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), radius: L(rad), fill: shd, stroke: none) }
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: white, stroke: (paint: ink, thickness: L(sw)))
}
// 实心三角箭头（从 x0 指向 x1）
#let HArrow(x0, x1, y, w: 6, head: 34) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x0, y), P(x1 - dir * head * 0.6, y), stroke: (paint: ink, thickness: L(w)))
  draw.line(
    P(x1, y), P(x1 - dir * head, y - 15), P(x1 - dir * head * 0.72, y),
    P(x1 - dir * head, y + 15), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 全集大框
  RBox(6, 6, 1555, 1025, rad: 34, sh: 12, sw: 3.4)
  T(780, 46, "所有序列对之集", sz: 28, fnt: "Arial")
  T(780, 126, [$cal(X)^n cal(Y)^n$], sz: 52)

  // 边缘典型集之积框
  RBox(579, 292, 955, 695, rad: 34, sh: 0, sw: 3)
  T(767, 362, "边际", sz: 26, fnt: "Arial")
  T(767, 416, "典型集", sz: 26, fnt: "Arial")
  T(767, 470, "之积", sz: 26, fnt: "Arial")

  // 联合典型集小框
  RBox(608, 510, 892, 658, rad: 20, sh: 0, sw: 2.6)
  T(750, 562, "联合", sz: 26, fnt: "Arial")
  T(750, 612, "典型集", sz: 26, fnt: "Arial")

  // 左侧箭头与 2^{nH(X,Y)}
  T(350, 578, [$2^(n H(X,Y))$], sz: 40)
  HArrow(496, 606, 585, w: 7)

  // 下方括号、箭头与 2^{n[H(X)+H(Y)]}
  draw.line(P(579, 792), P(579, 772), P(955, 772), P(955, 792), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(768, 908), P(768, 800), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(768, 792), P(752, 830), P(784, 830), close: true, fill: ink, stroke: none)
  T(768, 962, [$2^(n [H(X) + H(Y)])$], sz: 42)

  // 右侧全集大小尺寸线与 2^{n log|X||Y|}
  draw.line(P(1624, 10), P(1624, 1025), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1588, 10), P(1626, 10), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1588, 1025), P(1626, 1025), stroke: (paint: ink, thickness: L(3)))
  HArrow(1742, 1634, 491, w: 7)
  T(1900, 466, [$2^(n log abs(cal(X)) abs(cal(Y)))$], sz: 40)
})
