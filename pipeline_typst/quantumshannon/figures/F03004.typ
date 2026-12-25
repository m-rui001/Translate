// F03004：纯态 |ψ⟩_{RA} 的 R（参考系）与 A 两部分分支示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 8cm * 258 / 392, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 392
#let H = 258
#let u = 8 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let purple = rgb("#92278f")
#let red = rgb("#e02020")
#let gray = rgb("#8c8c8c")

#let T(x, y, body, sz: 34) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧纯态标签 |ψ⟩_{RA}
  T(74, 148, [$|psi angle_(R A)$], sz: 40)

  // 上分支（紫，R）、下分支（红，A）、中间灰色虚线
  draw.line(P(150, 150), P(255, 50), P(392, 50), stroke: (paint: purple, thickness: L(6)), join: "round")
  draw.line(P(150, 150), P(255, 250), P(392, 250), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(150, 150), P(392, 150), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  T(320, 26, [$R$], sz: 36)
  T(320, 224, [$A$], sz: 36)
})
