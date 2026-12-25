// F08048：Alice 用 f 编码、经 id 信道传给 Bob 解码为 f^{-1} 的示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 417 / 977, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 977
#let H = 417
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 24, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1, sw: 5) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}
#let Brace(x, y0, y1, dir: 1) = {
  let ym = (y0 + y1) / 2
  let d = 16 * dir
  draw.line(
    P(x, y0), P(x - d, y0 + 16), P(x - d, ym - 24), P(x - 2 * d, ym),
    P(x - d, ym + 24), P(x - d, y1 - 16), P(x, y1),
    stroke: (paint: ink, thickness: L(4)), join: "round",
  )
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 22), radius: L(4.5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  T(468, 30, "Alice", sz: 26, fnt: "Arial")
  T(868, 30, "Bob", sz: 26, fnt: "Arial")
  // 分界虚线
  draw.line(P(548, 12), P(548, 405), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 收入/输出花括号与 x^n
  Brace(92, 72, 358, dir: 1)
  Brace(900, 72, 358, dir: -1)
  T(28, 214, [$x^n$], sz: 30)
  T(958, 214, [$x^n$], sz: 30)

  // 5 条数据行的纵坐标
  let rows = (119, 156, 194, 309, 351)
  let idRows = (109, 204, 341)
  let leftl = ([$x_1$], [$x_2$], [$x_3$], [$x_(n-1)$], [$x_n$])
  let rightl = ([$x_1$], [$x_2$], [$x_3$], [$x_(n-1)$], [$x_n$])
  for (i, y) in rows.enumerate() {
    // 左侧输入粗线
    draw.line(P(196, y), P(271, y), stroke: (paint: bar, thickness: L(11)))
    // 右侧输出粗线
    draw.line(P(726, y), P(787, y), stroke: (paint: bar, thickness: L(11)))
    T(128, y, leftl.at(i), sz: 24)
    T(848, y, rightl.at(i), sz: 24)
  }

  // 编码器 f 与解码器 f^{-1}
  Box(271, 91, 387, 372)
  T(329, 234, [$f$], sz: 52)
  Box(609, 91, 726, 372)
  T(667, 234, [$f^(-1)$], sz: 50)

  // 三条经 id 的连线
  for y in idRows {
    draw.line(P(387, y), P(438, y), stroke: (paint: bar, thickness: L(10)))
    Box(438, y - 31, 505, y + 31, sw: 4.5)
    T(472, y, [id], sz: 20, fnt: "Arial")
    draw.line(P(505, y), P(609, y), stroke: (paint: bar, thickness: L(10)))
  }

  // 各行之间的省略号
  Dots(238, 250)
  Dots(462, 250)
  Dots(578, 250)
  Dots(772, 250)
  Dots(128, 250)
  Dots(848, 250)
})
