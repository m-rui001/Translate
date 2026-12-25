// F00473：幺正演化线路：|ψ⟩ → U → U|ψ⟩
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 190 / 597, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 597
#let H = 190
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 40) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let y = 92
  // 输入/输出连线
  draw.line(P(123, y), P(197, y), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(358, y), P(429, y), stroke: (paint: ink, thickness: L(6)))

  // 幺正 U 框
  Box(197, 11, 358, 174)
  T(277, y, [$U$], sz: 46)

  // 两侧态矢量
  T(36, y + 4, [$|psi angle$], sz: 42)
  T(500, y + 4, [$U|psi angle$], sz: 42)
})
