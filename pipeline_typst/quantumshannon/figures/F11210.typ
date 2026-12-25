// F11210：纠缠辅助经典容量（Entanglement–Assisted Classical Capacity）随信道参数变化（四类信道）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下），曲线由原图采样值拟合
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 680 / 799, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 799
#let H = 680
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let blue = rgb("#0000ff")
#let green = rgb("#1a9a1a")
#let red = rgb("#e01010")
#let cyan = rgb("#00a0b0")

#let T(x, y, body, sz: 16, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 数据区：p∈[0,1] → 像素 [111,789]，容量∈[0,2] → 像素 [597,62]
#let X(p) = 111 + p * 678
#let Y(c) = 597 - c / 2 * 535

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  draw.rect(P(111, 62), P(789, 597), stroke: (paint: ink, thickness: L(1.6)))

  // 标题
  T(450, 24, "纠缠辅助经典容量", sz: 20, fnt: "Arial")

  // x 轴刻度 0..1 步长 0.2
  for i in range(6) {
    let p = i / 5
    let xx = X(p)
    draw.line(P(xx, 597), P(xx, 587), stroke: (paint: ink, thickness: L(1.6)))
    draw.line(P(xx, 62), P(xx, 72), stroke: (paint: ink, thickness: L(1.6)))
    T(xx, 620, str(calc.round(p, digits: 2)), sz: 18)
  }
  // y 轴刻度 0..2 步长 0.2
  for i in range(11) {
    let c = i * 0.2
    let yy = Y(c)
    draw.line(P(111, yy), P(122, yy), stroke: (paint: ink, thickness: L(1.6)))
    draw.line(P(789, yy), P(778, yy), stroke: (paint: ink, thickness: L(1.6)))
    T(88, yy, if i == 0 { "0" } else if i == 5 { "1" } else if i == 10 { "2" } else { str(calc.round(c, digits: 1)) }, sz: 16)
  }

  // 四条曲线
  // 1) Erasure：2(1-p)（绿色点线）
  draw.line(P(X(0), Y(2)), P(X(1), Y(0)), stroke: (paint: green, thickness: L(2.6), dash: (array: (1.2pt, 3.2pt), phase: 0pt)))
  // 2) Dephasing：1 + 0.8(1-p)^2（青色虚线）
  let cy = ()
  for i in range(200) {
    let p = i / 199
    cy.push(P(X(p), Y(1 + 0.8 * (1 - p) * (1 - p))))
  }
  draw.line(..cy, stroke: (paint: cyan, thickness: L(3.2), dash: (array: (6pt, 4pt), phase: 0pt)))
  // 3) Amplitude Damping：三次多项式拟合（蓝色实线）
  let ad = ()
  for i in range(200) {
    let p = i / 199
    let q = 1 - p
    let c = 1.6605 * q * q * q - 2.4519 * q * q + 2.7296 * q + 0.0451
    if c < 0 { c = 0 }
    if c > 2 { c = 2 }
    ad.push(P(X(p), Y(c)))
  }
  draw.line(..ad, stroke: (paint: blue, thickness: L(3.6)))
  // 4) Depolarizing：2(1-p)^2.1（红色点划线）
  let dp = ()
  for i in range(200) {
    let p = i / 199
    let c = 2 * calc.pow(1 - p, 2.1)
    dp.push(P(X(p), Y(c)))
  }
  draw.line(..dp, stroke: (paint: red, thickness: L(3.2), dash: (array: (8pt, 3pt, 1.5pt, 3pt), phase: 0pt)))

  // 图例
  draw.rect(P(507, 73), P(775, 182), fill: white, stroke: (paint: ink, thickness: L(1.4)))
  let lx0 = 513
  let lx1 = 571
  let tx = 578
  let rows = (88, 114, 140, 166)
  draw.line(P(lx0, rows.at(0)), P(lx1, rows.at(0)), stroke: (paint: blue, thickness: L(3.6)))
  T(tx, rows.at(0), "振幅阻尼", sz: 16, fnt: "Arial")
  draw.line(P(lx0, rows.at(1)), P(lx1, rows.at(1)), stroke: (paint: green, thickness: L(2.6), dash: (array: (1.2pt, 3.2pt), phase: 0pt)))
  T(tx, rows.at(1), "擦除", sz: 16, fnt: "Arial")
  draw.line(P(lx0, rows.at(2)), P(lx1, rows.at(2)), stroke: (paint: red, thickness: L(3.2), dash: (array: (8pt, 3pt, 1.5pt, 3pt), phase: 0pt)))
  T(tx, rows.at(2), "去极化", sz: 16, fnt: "Arial")
  draw.line(P(lx0, rows.at(3)), P(lx1, rows.at(3)), stroke: (paint: cyan, thickness: L(3.2), dash: (array: (6pt, 4pt), phase: 0pt)))
  T(tx, rows.at(3), "退相位", sz: 16, fnt: "Arial")

  // 轴标签
  T(450, 655, "信道参数", sz: 20, fnt: "Arial")
  draw.content(
    P(20, 330), anchor: "center",
    text(font: "Arial", size: L(20 * 1.55), fill: ink, rotate(-90deg, reflow: true)[容量]),
  )
  draw.content(
    P(50, 330), anchor: "center",
    text(font: "Arial", size: L(13 * 1.55), fill: ink, rotate(-90deg, reflow: true)[（比特/信道使用）]),
  )
})
