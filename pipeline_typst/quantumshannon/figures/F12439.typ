// F12439：去极化信道量子数据率（线性尺度与对数尺度两幅子图，绿=上曲线，蓝=下曲线）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13.5cm, height: 13.5cm * 493 / 1117, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1117
#let H = 493
#let u = 13.5 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let blue = rgb("#1a1ae6")
#let green = rgb("#1a8c1a")

// 曲线模型（两幅子图共用）：q = p_c - p，p_c = 0.25245
// 由原图采样点最小二乘拟合的三次多项式（线性/对数两图一致）
#let pc = 0.25245
#let gval(q) = 21.754 * q * q * q - 2.062 * q * q + 3.027 * q + 0.0001
#let bval(q) = 11.676 * q * q * q - 1.698 * q * q + 0.4542 * q - 0.0002

// 左图：x = 145+p*373, y = 418 - v*374
#let XL(p) = 145 + p * 373
#let YL(v) = 418 - v * 374
// 右图：对数纵轴 y = 418 - (log10(v)+4)/4*374；横轴 p: x = 666 + (p-0.24)*14600
#let XR(p) = 666 + (p - 0.24) * 14600
#let YR(v) = 418 - (calc.log(v, base: 10) + 4) / 4 * 374

#let T(x, y, body, sz: 26, anchor: "center", rot: 0deg) = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: "Arial", size: L(sz), fill: ink, body))
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 标题 =====
  T(332, 18, "线性尺度", sz: 30)
  T(824, 18, "对数尺度", sz: 30)

  // ===== 左子图坐标框 =====
  draw.rect(P(145, 44), P(518, 418), fill: none, stroke: (paint: ink, thickness: L(3)))
  for i in range(6) {
    let p = i / 5
    draw.line(P(XL(p), 0), P(XL(p), 10), stroke: (paint: ink, thickness: L(2.5)))
    T(XL(p), 438, if i == 0 { "0" } else if i == 5 { "1" } else { str(calc.round(p, digits: 3)) }, sz: 25)
    let v = i / 5
    draw.line(P(145, YL(v)), P(155, YL(v)), stroke: (paint: ink, thickness: L(2.5)))
    T(132, YL(v), if i == 0 { "0" } else if i == 5 { "1" } else { str(v) }, sz: 25, anchor: "end")
  }
  T(332, 470, "去极化参数", sz: 29)
  T(93, 231, "量子数据率", sz: 29, rot: -90deg)

  // ===== 左子图曲线 =====
  let sg = ()
  let sb = ()
  for i in range(201) {
    let p = i / 200
    let q = calc.max(0, pc - p)
    sg.push(P(XL(p), YL(gval(q))))
    sb.push(P(XL(p), YL(bval(q))))
  }
  draw.line(..sg, stroke: (paint: green, thickness: L(3.5)))
  draw.line(..sb, stroke: (paint: blue, thickness: L(3.5)))

  // ===== 右子图坐标框 =====
  draw.rect(P(637, 44), P(1010, 418), fill: none, stroke: (paint: ink, thickness: L(3)))
  for i in range(5) {
    let p = 0.24 + 0.005 * i
    draw.line(P(XR(p), 0), P(XR(p), 10), stroke: (paint: ink, thickness: L(2.5)))
    T(XR(p), 438, str(calc.round(p, digits: 3)), sz: 25)
  }
  for i in range(5) {
    let y = 44 + i * 93.5
    draw.line(P(637, y), P(647, y), stroke: (paint: ink, thickness: L(2.5)))
    T(628, y + 2, [$10^(#(4 - i))$], sz: 25, anchor: "end")
  }
  T(824, 470, "去极化参数", sz: 29)
  T(585, 231, "量子数据率", sz: 29, rot: -90deg)

  // ===== 右子图曲线（对数纵轴，限制在 p ∈ [0.238, 0.2519]）=====
  let rg = ()
  let rb = ()
  for i in range(131) {
    let p = 0.238 + (0.2519 - 0.238) * i / 130
    let q = pc - p
    rg.push(P(XR(p), YR(gval(q))))
  }
  for i in range(131) {
    let p = 0.238 + (0.2515 - 0.238) * i / 130
    let q = pc - p
    rb.push(P(XR(p), YR(bval(q))))
  }
  draw.line(..rg, stroke: (paint: green, thickness: L(3.5)))
  draw.line(..rb, stroke: (paint: blue, thickness: L(3.5)))
})
