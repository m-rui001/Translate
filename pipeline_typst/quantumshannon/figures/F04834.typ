// F04834：ln(x) 与其在 x=1 处的切线 x-1 的对比图（带图例）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 8cm * 420 / 560, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 560
#let H = 420
#let u = 8 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let green = rgb("#00c000")
#let blue = rgb("#0000ff")

#let T(x, y, body, sz: 8, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)

// 数据区：x∈[0,3] → 像素 [73,507]，y∈[-5,2] → 像素 [374,32]
#let X(x) = 73 + x / 3 * 434
#let Y(v) = 374 - (v + 5) / 7 * 342

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.rect(P(73, 32), P(507, 374), stroke: (paint: ink, thickness: L(1.1)))

  // x 轴刻度（每 0.5）与标签
  for i in range(7) {
    let xx = X(i / 2)
    draw.line(P(xx, 374), P(xx, 366), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(xx, 32), P(xx, 40), stroke: (paint: ink, thickness: L(1)))
    T(xx, 389, str(i / 2), sz: 9)
  }
  // y 轴刻度（-5..2）与标签
  for i in range(8) {
    let v = i - 5
    let yy = Y(v)
    draw.line(P(73, yy), P(81, yy), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(507, yy), P(499, yy), stroke: (paint: ink, thickness: L(1)))
    T(55, yy, str(v), sz: 9)
  }

  // ln(x) 实线（绿色），在 y=-5 处截断
  let pts = ()
  for i in range(800) {
    let x = 0.0067 + (3 - 0.0067) * i / 799
    let v = calc.log(x)
    if v >= -5 { pts.push(P(X(x), Y(v))) }
  }
  draw.line(..pts, stroke: (paint: green, thickness: L(1.5)))

  // 切线 x-1（蓝色虚线）
  draw.line(P(X(0), Y(-1)), P(X(3), Y(2)), stroke: (paint: blue, thickness: L(1.4), dash: "dashed"))

  // 图例框
  draw.rect(P(392, 308), P(475, 350), stroke: (paint: ink, thickness: L(1)))
  draw.line(P(399, 321), P(423, 321), stroke: (paint: green, thickness: L(1.5)))
  T(446, 321, [$ln(x)$], sz: 9)
  draw.line(P(399, 339), P(423, 339), stroke: (paint: blue, thickness: L(1.4), dash: "dashed"))
  T(446, 339, [$x-1$], sz: 9)

  // 轴标签
  T(X(1.5), 406, [$x$], sz: 11)
  draw.content(
    P(24, 203), anchor: "center",
    text(font: "Times New Roman", size: L(11 * 1.55), fill: ink, rotate(-90deg, reflow: true)[$f(x)$]),
  )
})
