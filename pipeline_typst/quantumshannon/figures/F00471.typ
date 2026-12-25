// F00471：单量子比特线路：态制备 → |ψ⟩ → 幺正 U → U|ψ⟩ → 测量 → m
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 191 / 1401, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1401
#let H = 191
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 24, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 带阴影白框
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 6, y0 + 6), P(x1 + 6, y1 + 6), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y = 92   // 线路中心线的纵坐标

  // 输入粗线与各段连接线
  draw.line(P(0, y), P(104, y), stroke: (paint: ink, thickness: L(12)))
  draw.line(P(267, y), P(390, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(465, y), P(587, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(750, y), P(820, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1010, y), P(1069, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1266, y), P(1319, y), stroke: (paint: ink, thickness: L(12)))

  // 态制备框
  Box(104, 10, 267, 175)
  T(185, 68, "态", sz: 24, fnt: "Arial")
  T(185, 120, "制备", sz: 24, fnt: "Arial")

  // 态 |ψ⟩
  T(418, y, [$|psi angle$], sz: 38)

  // 幺正变换 U 框
  Box(587, 11, 750, 174)
  T(668, y, [$U$], sz: 48)

  // 变换后的态 U|ψ⟩
  T(915, y, [$U|psi angle$], sz: 38)

  // 测量框：半圆弧表盘 + 指针
  Box(1069, 16, 1266, 171)
  let cx = 1178
  let cy = 140
  // 表盘半圆（y 向下坐标：从左侧到右侧经过顶部）
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 76 * calc.cos(ang), cy - 70 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  // 指针
  draw.line(P(cx - 4, cy - 4), P(cx + 24, cy - 92), stroke: (paint: ink, thickness: L(9)))

  // 经典输出 m
  T(1348, y, [$m$], sz: 36)
})
