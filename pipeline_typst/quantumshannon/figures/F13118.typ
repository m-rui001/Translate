// F13118：三维量子/经典通信速率与纠缠消耗区域（SD、TP、ED 顶点与 CEF 曲线，黄/红/绿/蓝四色面）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下），三维为手写斜二测投影
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 685 / 1123, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1123
#let H = 685
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let T(x, y, body, sz: 22, anchor: "center", rot: 0deg) = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: "Arial", size: L(sz), fill: ink, body))
)

// 三维 (q, c, e) -> 屏幕像素
#let Q3(q, c, e) = ((330 + q * 210 - c * 80) * u * 1cm, -(400 + q * 18 + c * 70 - e * 170) * u * 1cm)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 坐标轴 =====
  let O = Q3(-0.5, 0, -1.0)
  draw.line(O, Q3(3, -0.2, -0.9), stroke: (paint: ink, thickness: L(2.5)))
  draw.line(O, Q3(-0.5, 3.2, -0.9), stroke: (paint: ink, thickness: L(2.5)))
  draw.line(O, Q3(-0.5, 0, 1.0), stroke: (paint: ink, thickness: L(2.5)))
  for i in range(6) {
    let q = -0.5 + i * 0.5
    T(330 + q * 210, 400 + q * 18 - 1.0 * 170 + 26, str(calc.round(q * 10) / 10), sz: 18)
  }
  for i in range(7) {
    let c = i * 0.5
    T(330 - 0.5 * 210 - c * 80 - 10, 400 - 0.5 * 18 + c * 70 - 1.0 * 170 + 20, str(calc.round(c * 10) / 10), sz: 18)
  }
  for i in range(5) {
    let e = -1.0 + i * 0.5
    T(330 - 0.5 * 210 - 44, 400 - 0.5 * 18 - e * 170 + 4, str(calc.round(e * 10) / 10), sz: 18)
  }
  T(690, 590, "经典通信速率", sz: 24)
  T(250, 640, "量子通信速率", sz: 24)
  T(70, 280, "纠缠消耗速率", sz: 24, rot: -90deg)

  // ===== 顶点 =====
  let SD = Q3(0.2, 0.2, 0.85)
  let TP = Q3(2.9, 1.0, 0.9)
  let ED = Q3(0.9, 1.8, -0.55)
  let cef = (t) => {
    let q = 0.75 + 0.45 * t
    let c = 0.45 + 0.3 * t
    let e = 0.05 - 0.35 * t
    Q3(q, c, e)
  }
  let cpts = range(0, 21).map(i => cef(i / 20))

  // 红色上表面 SD-TP-CEF
  let top = (SD, TP) + cpts.rev()
  draw.line(..top, close: true, fill: rgb("#e0603a"), stroke: (paint: ink, thickness: L(2)))
  // 黄色左侧面 SD-CEF-ED
  draw.line(SD, cpts.at(0), cpts.at(20), ED, close: true, fill: rgb("#e8c060"), stroke: (paint: ink, thickness: L(2)))
  // 绿色右侧面 TP-ED-CEF
  let right = (TP,) + cpts.rev() + (ED,)
  draw.line(..right, close: true, fill: rgb("#8fd18f"), stroke: (paint: ink, thickness: L(2)))
  // 蓝色底扇形（CEF→ED）
  let fan = (ED,)
  for p in cpts { fan.push(p) }
  draw.line(..fan, close: true, fill: rgb("#7b7be0"), stroke: (paint: ink, thickness: L(1.5)))
  // 红色网格线
  for i in range(1, 10) {
    draw.line(SD, cpts.at(i * 2 - 1), stroke: (paint: rgb("#c04020"), thickness: L(1.2)))
  }
  // CEF 曲线
  draw.line(..cpts, stroke: (paint: rgb("#1a3e8e"), thickness: L(4)))

  // 标签
  T(330 + 0.2 * 210 - 0.2 * 80 - 18, 400 + 0.2 * 18 + 0.2 * 70 - 0.85 * 170 - 8, "SD", sz: 24)
  T(330 + 2.9 * 210 - 1.0 * 80 + 28, 400 + 2.9 * 18 + 1.0 * 70 - 0.9 * 170 - 6, "TP", sz: 24)
  T(330 + 0.9 * 210 - 1.8 * 80 + 4, 400 + 0.9 * 18 + 1.8 * 70 + 0.55 * 170 + 24, "ED", sz: 24)
  T(330 + 0.975 * 210 - 0.6 * 80 + 45, 400 + 0.975 * 18 + 0.6 * 70 - (-0.1) * 170 - 8, "CEF 曲线", sz: 22)
})
