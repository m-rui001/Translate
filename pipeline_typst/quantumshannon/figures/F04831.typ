// F04831：信息量函数 I(p) = -log_2(p) 随概率 p 变化的曲线
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 8cm * 350 / 421, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 421
#let H = 350
#let u = 8 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let blue = rgb("#0000ff")

#let T(x, y, body, sz: 8, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)

// 数据区：x∈[0,1] → 像素 [55,381]，y∈[0,10] → 像素 [312,26]
#let X(p) = 55 + p * 326
#let Y(v) = 312 - v / 10 * 286

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  draw.rect(P(55, 26), P(381, 312), stroke: (paint: ink, thickness: L(1.1)))

  // x 轴刻度与标签（刻度每 0.1，标注每 0.2）
  for i in range(11) {
    let xx = X(i / 10)
    draw.line(P(xx, 312), P(xx, 305), stroke: (paint: ink, thickness: L(1)))
  }
  for i in range(6) {
    let xx = X(i / 5)
    draw.line(P(xx, 26), P(xx, 33), stroke: (paint: ink, thickness: L(1)))
    T(xx, 326, str(i / 5), sz: 8.5)
  }
  // y 轴刻度与标签 0..10
  for i in range(11) {
    let yy = Y(i)
    draw.line(P(55, yy), P(62, yy), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(381, yy), P(374, yy), stroke: (paint: ink, thickness: L(1)))
    T(40, yy, str(i), sz: 8.5)
  }

  // 信息量曲线（在 y≤10 范围截断）
  let pts = ()
  for i in range(2000) {
    let t = i / 1999
    let p = 0.0026 * calc.pow(1 / 0.0026, t)
    let v = -calc.log(p) / calc.log(2)
    if v <= 10 { pts.push(P(X(p), Y(v))) }
  }
  draw.line(..pts, stroke: (paint: blue, thickness: L(1.4)))

  // 轴标签
  T(X(0.5), 342, [$p$], sz: 10)
  draw.content(
    P(16, 170), anchor: "center",
    text(font: "Times New Roman", size: L(10 * 1.55), fill: ink, rotate(-90deg, reflow: true)[信息量]),
  )
})
