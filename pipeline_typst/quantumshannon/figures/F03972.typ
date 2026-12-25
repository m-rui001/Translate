// F03972：含 Eve 的量子信道场景：Alice 经 U 输出 A、B；Eve 截获 E；Bob 端 Quantum Ops 与未知操作 ?
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 12cm * 817 / 1218, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1218
#let H = 817
#let u = 12 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#777777")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1, sw: 5) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // Alice/Bob 分界虚线
  draw.line(P(0, 497), P(1218, 497), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(78, 342, "Alice", sz: 30, fnt: "Arial")
  T(340, 635, "Bob", sz: 30, fnt: "Arial")

  // Eve 的灰色虚线区域与文字
  draw.rect(P(605, 120), P(1010, 497), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(1010, 310), P(1215, 310), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(670, 352, "Eve", sz: 30, fnt: "Arial")

  // 红色 A：外部环回路径
  draw.line(P(27, 120), P(100, 45), P(1050, 45), P(1190, 310), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(142, 22, [$A$], sz: 34)
  // 红色：进入 U 的输入
  draw.line(P(27, 120), P(100, 190), P(169, 190), stroke: (paint: red, thickness: L(6.5)), join: "round")

  // Alice 端的 U 箱
  Box(169, 174, 284, 455)
  T(226, 315, [$cal(U)$], sz: 64)
  T(302, 288, [$B$], sz: 30)

  // U 上输出：红 → 紫（E 分支）
  draw.line(P(284, 234), P(605, 234), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(605, 234), P(834, 234), P(965, 497), stroke: (paint: purple, thickness: L(6.5)), join: "round")
  T(780, 210, [$E$], sz: 34)

  // U 下输出：红斜线 → 蓝斜线进入 Quantum Ops
  draw.line(P(284, 318), P(330, 318), P(494, 497), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(494, 497), P(600, 585), P(632, 585), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(614, 572, [$B$], sz: 30)

  // Quantum Ops 箱（竖排文字）与 ? 箱
  Box(632, 521, 718, 803)
  draw.content(
    P(675, 662), anchor: "center",
    text(font: "Arial", size: L(27 * 1.55), fill: ink, rotate(-90deg, reflow: true)[量子操作]),
  )
  Box(768, 521, 876, 803)
  T(822, 660, [$?$], sz: 60)

  // 两条蓝色输出 B2（上）、B1（下）及标签
  draw.line(P(718, 560), P(768, 560), stroke: (paint: blue, thickness: L(6.5)))
  draw.line(P(718, 616), P(768, 616), stroke: (paint: blue, thickness: L(6.5)))
  draw.line(P(876, 560), P(930, 560), P(965, 497), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  draw.line(P(876, 616), P(1037, 616), P(1190, 310), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(742, 532, [$B_2$], sz: 28)
  T(742, 598, [$B_1$], sz: 28)
  T(902, 532, [$B_2$], sz: 28)
  T(902, 598, [$B_1$], sz: 28)
})
