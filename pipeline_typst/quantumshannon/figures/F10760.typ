// F10760：每个 E_i 对应两个信道 N 与两个输出 A'（并行使用两次信道）的示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 451 / 780, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 780
#let H = 451
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 21), radius: L(5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(270, 26, "Alice", sz: 26, fnt: "Arial")
  T(600, 26, "Bob", sz: 26, fnt: "Arial")
  draw.line(P(468, 4), P(468, 445), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // M 输入/输出与左右总线
  draw.line(P(0, 239), P(127, 239), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(647, 239), P(779, 239), stroke: (paint: bar, thickness: L(11)))
  T(38, 194, [$M$], sz: 32)
  T(742, 194, [$M'$], sz: 32)
  draw.line(P(123, 113), P(123, 389), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(652, 113), P(652, 389), stroke: (paint: bar, thickness: L(11)))

  // 三个 E_i / D_i 大框（每个对应两个信道）
  let boxRows = (113, 214, 389)
  let el = ([$cal(E)_1$], [$cal(E)_2$], [$cal(E)_n$])
  let dl = ([$cal(D)_1$], [$cal(D)_2$], [$cal(D)_n$])
  for (i, y) in boxRows.enumerate() {
    draw.line(P(123, y), P(186, y), stroke: (paint: bar, thickness: L(10)))
    draw.line(P(601, y), P(652, y), stroke: (paint: bar, thickness: L(10)))
    Box(186, y - 46, 253, y + 46)
    T(219, y, el.at(i), sz: 40)
    Box(533, y - 46, 601, y + 46)
    T(567, y, dl.at(i), sz: 40)
  }

  // 每个 E 两个信道行
  let nRows = (88, 137, 188, 237, 367, 416)
  for y in nRows {
    draw.line(P(253, y), P(306, y), stroke: (paint: red, thickness: L(5.5)))
    Box(306, y - 21, 356, y + 21)
    T(331, y, [$cal(N)$], sz: 28)
    draw.line(P(356, y), P(463, y), stroke: (paint: red, thickness: L(5.5)))
    draw.line(P(463, y), P(533, y), stroke: (paint: blue, thickness: L(5.5)))
    T(290, y - 19, [$A'$], sz: 22)
    T(498, y - 19, [$B$], sz: 22)
  }

  // 省略号
  for x in (222, 289, 355, 498, 566) { Dots(x, 305) }
})
