// F08046：大数定律与样本熵（Sample Entropy）随序列长度变化的曲线（波动为确定性伪随机近似）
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

// 数据区：log10(x)∈[1,7] → 像素 [73,507]，y∈[0.4,1] → 像素 [374,32]
#let X(l) = 73 + (l - 1) / 6 * 434
#let Y(v) = 374 - (v - 0.4) / 0.6 * 342

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.rect(P(73, 32), P(507, 374), stroke: (paint: ink, thickness: L(1.1)))

  // 标题
  T(290, 14, "大数定律与样本熵", sz: 9)

  // x 轴（对数）：主刻度 10^1..10^7，次刻度 2..9
  for k in range(1, 8) {
    let xx = X(k)
    draw.line(P(xx, 374), P(xx, 363), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(xx, 32), P(xx, 43), stroke: (paint: ink, thickness: L(1)))
    draw.content(P(xx, 392), anchor: "center",
      text(font: "Times New Roman", size: L(9.5 * 1.55), fill: ink, [$10^#(k)$]))
    if k < 7 {
      for m in range(2, 10) {
        let xx2 = X(k + calc.log(m) / calc.log(10))
        draw.line(P(xx2, 374), P(xx2, 368), stroke: (paint: ink, thickness: L(0.8)))
        draw.line(P(xx2, 32), P(xx2, 38), stroke: (paint: ink, thickness: L(0.8)))
      }
    }
  }
  // y 轴：0.4..1.0 步长 0.1
  for i in range(7) {
    let v = 0.4 + i * 0.1
    let yy = Y(v)
    draw.line(P(73, yy), P(84, yy), stroke: (paint: ink, thickness: L(1)))
    draw.line(P(507, yy), P(496, yy), stroke: (paint: ink, thickness: L(1)))
    T(56, yy, str(calc.round(v, digits: 1)), sz: 9.5)
  }

  // 样本熵曲线：随 log10(n) 增大，伪随机波动按指数衰减，收敛到 ~0.81
  let pts = ()
  let N = 2600
  for i in range(N) {
    let l = 1 + 6 * i / (N - 1)
    let amp = if l <= 1.22 { 0.30 } else { 0.30 * calc.exp(-1.05 * (l - 1.22)) }
    let noise = (
      calc.sin(l * 47.3) + 0.72 * calc.sin(l * 113.9 + 1.3) + 0.48 * calc.sin(l * 251.7 + 2.4)
    ) / 2.0
    let v = 0.81 + amp * noise
    if v > 0.975 { v = 0.975 }
    if v < 0.49 { v = 0.49 }
    pts.push(P(X(l), Y(v)))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: L(1)))

  // 轴标签
  T(X(4), 408, "序列长度", sz: 10)
  draw.content(
    P(24, 203), anchor: "center",
    text(font: "Times New Roman", size: L(10 * 1.55), fill: ink, rotate(-90deg, reflow: true)[样本熵]),
  )
})
