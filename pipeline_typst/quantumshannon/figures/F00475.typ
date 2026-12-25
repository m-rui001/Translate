// F00475：单量子比特测量线路：|ψ⟩ → 测量表盘 → 经典输出 m
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 181 / 514, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 514
#let H = 181
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 36) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y = 90
  // 连线：输入细线，输出粗线（经典信息）
  draw.line(P(123, y), P(183, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(373, y), P(432, y), stroke: (paint: ink, thickness: L(12)))

  // 测量框
  Box(183, 13, 377, 167)

  // 表盘半圆弧
  let cx = 282
  let cy = 142
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 72 * calc.cos(ang), cy - 68 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4.5)))
  // 指针：由中心附近指向右上（宽底窄尖的楔形）
  draw.line(P(276, 132), P(318, 44), P(322, 52), close: true, fill: ink, stroke: none)

  // 输入态与输出经典比特
  T(34, y + 4, [$|psi angle$], sz: 42)
  T(472, y + 4, [$m$], sz: 42)
})
