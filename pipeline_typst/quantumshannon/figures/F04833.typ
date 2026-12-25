// F04833：二元熵函数 H(p) = -p log_2 p - (1-p) log_2(1-p)（单位：比特）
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
#let blue = rgb("#0000ff")

#let T(x, y, body, sz: 8, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)

// 数据区：p∈[0,1] → 像素 [73,507]，H∈[0,1] → 像素 [374,32]
#let X(p) = 73 + p * 434
#let Y(v) = 374 - v * 342

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.rect(P(73, 32), P(507, 374), stroke: (paint: ink, thickness: L(1.1)))

  // x 轴刻度（每 0.1）与标签
  for i in range(11) {
    let xx = X(i / 10)
    draw.line(P(xx, 374), P(xx, 366), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(xx, 32), P(xx, 40), stroke: (paint: ink, thickness: L(1)))
    T(xx, 389, str(i / 10), sz: 9)
  }
  // y 轴刻度（每 0.1）与标签
  for i in range(11) {
    let yy = Y(i / 10)
    draw.line(P(73, yy), P(81, yy), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(507, yy), P(499, yy), stroke: (paint: ink, thickness: L(1)))
    T(57, yy, str(i / 10), sz: 9)
  }

  // 熵曲线
  let pts = ()
  for i in range(600) {
    let p = 0.0005 + (0.999 - 0.0005) * i / 599
    let h = (-p * calc.log(p) - (1 - p) * calc.log(1 - p)) / calc.log(2)
    pts.push(P(X(p), Y(h)))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: L(1.5)))

  // 轴标签
  T(X(0.5), 406, [$p$], sz: 11)
  draw.content(
    P(24, 203), anchor: "center",
    text(font: "Times New Roman", size: L(11 * 1.55), fill: ink, rotate(-90deg, reflow: true)[$H(p)$]),
  )
})
