// F00099：典型集在全序列集合中的大小示意（|T| ≈ 2^{nH(X)}，全集大小 2^{n log|X|}）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 630 / 1538, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1538
#let H = 630
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 26, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
// 带右下阴影的白色圆角矩形
#let RBox(x0, y0, x1, y1, rad: 22, sh: 8) = {
  draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), radius: L(rad), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: white, stroke: (paint: ink, thickness: L(3.2)))
}
// 水平箭头（细线 + 实心三角头）：x0 为尾，x1 为尖端
#let HArrow(x0, x1, y, w: 3.2) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  let head = 30
  draw.line(P(x0, y), P(x1 - dir * head * 0.6, y), stroke: (paint: ink, thickness: L(w)))
  draw.line(
    P(x1, y), P(x1 - dir * head, y - 14), P(x1 - dir * head * 0.72, y),
    P(x1 - dir * head, y + 14), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 全序列集合大框
  RBox(300, 22, 1057, 610, rad: 26)
  T(678, 82, "所有", sz: 28, fnt: "Arial")
  T(678, 128, "序列之集", sz: 28, fnt: "Arial")
  T(678, 232, [$cal(X)^n$], sz: 50)

  // 内部典型集小框
  RBox(430, 380, 694, 552, rad: 20, sh: 7)
  T(562, 462, "典型集", sz: 26, fnt: "Arial")

  // 指向典型集的方括号形引线
  draw.line(P(413, 362), P(377, 362), P(377, 569), P(413, 569), stroke: (paint: ink, thickness: L(3)))

  // 左侧：2^{nH(X)} → 典型集
  T(178, 448, [$2^(n H(X))$], sz: 36)
  HArrow(258, 382, 471)

  // 右侧：全集大小的尺寸线及标注
  draw.line(P(1121, 6), P(1121, 607), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1083, 6), P(1122, 6), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1083, 607), P(1122, 607), stroke: (paint: ink, thickness: L(3)))
  T(1390, 270, [$2^(n log abs(cal(X)))$], sz: 38)
  HArrow(1238, 1160, 306)
})
