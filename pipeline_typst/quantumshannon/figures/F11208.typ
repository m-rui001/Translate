// F11208：两种编码/解码顺序 (a)、(b) 的线路对比：U(s(m)) 与 U^T(s(m))、U_N、测量
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 559 / 2489, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2489
#let H = 559
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 26, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let Gauge(cx, cy, r, tipx, tipy) = {
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + r * calc.cos(ang), cy - r * 0.94 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(cx - r * 0.12, cy - r * 0.1), P(tipx, tipy), P(tipx + 6, tipy + 5), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两子图标签
  T(269, 27, "编码", sz: 26, fnt: "Arial")
  T(1555, 27, "编码", sz: 26, fnt: "Arial")
  T(640, 520, [(a)], sz: 30, fnt: "Arial")
  T(1930, 520, [(b)], sz: 30, fnt: "Arial")

  // ================= (a) =================
  // m 粗线与垂直下行
  draw.line(P(162, 131), P(438, 131), P(438, 196), stroke: (paint: bar, thickness: L(12)), join: "round")
  T(135, 100, [$m$], sz: 32)
  // |φ⟩ 与分支
  T(95, 278, [$|phi angle_(A^n B^n)$], sz: 28)
  let ax = 169
  let ay = 297
  draw.line(P(ax, ay), P(294, 197), P(348, 197), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(315, 170, [$A^n$], sz: 30)
  T(740, 138, [$E^n$], sz: 30)
  // U(s(m)) 与 U_N 箱
  Box(348, 158, 513, 240)
  T(430, 199, [$U(s(m))$], sz: 24)
  draw.line(P(513, 197), P(548, 197), stroke: (paint: red, thickness: L(6)))
  Box(548, 137, 708, 262)
  T(628, 199, [$U_cal(N)$], sz: 44)
  // E^n：红 → 紫
  draw.line(P(708, 165), P(802, 165), stroke: (paint: red, thickness: L(6)))
  draw.line(P(802, 165), P(978, 165), stroke: (paint: purple, thickness: L(6)))
  // 下路：红斜线 → 蓝水平线
  draw.line(P(708, 232), P(775, 232), P(843, 348), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(843, 348), P(961, 348), stroke: (paint: blue, thickness: L(6)))
  T(888, 320, [$B''^n$], sz: 28)
  // B^n 蓝色支路
  draw.line(P(ax, ay), P(280, 405), P(961, 405), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(310, 378, [$B^n$], sz: 30)
  // 分界虚线
  draw.line(P(0, 301), P(1300, 301), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(802, 4), P(802, 348), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  // U_N 与测量箱
  Box(961, 319, 1101, 430)
  T(1031, 375, [$U_cal(N)$], sz: 38)
  draw.line(P(1101, 377), P(1158, 377), stroke: (paint: bar, thickness: L(12)))
  T(1185, 345, [$m$], sz: 32)

  // ================= (b) =================
  draw.line(P(1415, 131), P(1690, 131), P(1690, 365), stroke: (paint: bar, thickness: L(12)), join: "round")
  T(1385, 100, [$m$], sz: 32)
  T(1348, 278, [$|phi angle_(A^n B^n)$], sz: 28)
  let bx = 1420
  let by = 297
  draw.line(P(bx, by), P(1545, 197), P(1837, 197), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(1590, 170, [$A^n$], sz: 30)
  T(2170, 138, [$E^n$], sz: 30)
  Box(1837, 137, 1997, 262)
  T(1915, 199, [$U_cal(N)$], sz: 44)
  // E^n 输出：红 → 紫
  draw.line(P(1997, 165), P(2091, 165), stroke: (paint: red, thickness: L(6)))
  draw.line(P(2091, 165), P(2268, 165), stroke: (paint: purple, thickness: L(6)))
  // 下路：红斜线 → 蓝水平线
  draw.line(P(1997, 232), P(2062, 232), P(2130, 348), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(2130, 348), P(2250, 348), stroke: (paint: blue, thickness: L(6)))
  T(2180, 320, [$B''^n$], sz: 28)
  // B^n 蓝色支路穿过 U^T(s(m)) 箱
  draw.line(P(bx, by), P(1530, 405), P(1637, 405), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(1560, 378, [$B^n$], sz: 30)
  Box(1637, 365, 1806, 447)
  T(1721, 406, [$U^T(s(m))$], sz: 24)
  draw.line(P(1806, 405), P(2250, 405), stroke: (paint: blue, thickness: L(6)))
  // 分界虚线
  draw.line(P(1250, 301), P(2489, 301), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(2091, 4), P(2091, 348), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  // 测量箱
  Box(2250, 319, 2390, 430)
  Gauge(2320, 415, 38, 2355, 345)
  draw.line(P(2390, 377), P(2445, 377), stroke: (paint: bar, thickness: L(12)))
  T(2470, 345, [$m$], sz: 32)
})
