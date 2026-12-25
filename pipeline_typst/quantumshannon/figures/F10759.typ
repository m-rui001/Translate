// F10759：Alice 侧编码 E_i、信道 N、Bob 侧解码 D_i（逐分量并行）的总线路示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 417 / 780, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 780
#let H = 417
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 21), radius: L(4.5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标签与分界虚线
  T(270, 30, "Alice", sz: 26, fnt: "Arial")
  T(600, 30, "Bob", sz: 26, fnt: "Arial")
  draw.line(P(470, 4), P(470, 410), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // M 输入/输出粗线与左右总线
  draw.line(P(0, 231), P(127, 231), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(647, 231), P(779, 231), stroke: (paint: bar, thickness: L(11)))
  T(38, 186, [$M$], sz: 32)
  T(742, 186, [$M'$], sz: 32)
  draw.line(P(123, 111), P(123, 341), stroke: (paint: bar, thickness: L(11)))
  draw.line(P(652, 111), P(652, 341), stroke: (paint: bar, thickness: L(11)))

  let rows = (111, 205, 341)
  let el = ([$cal(E)_1$], [$cal(E)_2$], [$cal(E)_n$])
  let dl = ([$cal(D)_1$], [$cal(D)_2$], [$cal(D)_n$])
  for (i, y) in rows.enumerate() {
    // 总线到各模块的粗线
    draw.line(P(123, y), P(186, y), stroke: (paint: bar, thickness: L(10)))
    draw.line(P(599, y), P(652, y), stroke: (paint: bar, thickness: L(10)))
    // 编码器、信道、解码器
    Box(186, y - 26, 252, y + 26)
    T(219, y, el.at(i), sz: 34)
    Box(327, y - 31, 393, y + 31)
    T(360, y, [$cal(N)$], sz: 40)
    Box(533, y - 26, 599, y + 26)
    T(566, y, dl.at(i), sz: 34)
    // 红/蓝传输线
    draw.line(P(252, y), P(327, y), stroke: (paint: red, thickness: L(6)))
    draw.line(P(393, y), P(533, y), stroke: (paint: blue, thickness: L(6)))
    T(290, y - 30, [$A'$], sz: 28)
    T(498, y - 30, [$B$], sz: 28)
  }

  // 省略号
  for x in (221, 289, 354, 500, 566) { Dots(x, 273) }
})
