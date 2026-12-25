// F11206：含辅助输入 T_A、T_B 的 Alice–Bob 信道线路：E、D 两个大框与三路 id 信道
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 546 / 847, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 847
#let H = 546
#let u = 11 / W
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
#let Box(x0, y0, x1, y1, sw: 5.5) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 22), radius: L(5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(330, 32, "Alice", sz: 28, fnt: "Arial")
  T(720, 32, "Bob", sz: 28, fnt: "Arial")

  // 分界虚线：竖直 x=590 与左下水平 y=420
  draw.line(P(590, 6), P(590, 538), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
  draw.line(P(0, 420), P(590, 420), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))

  // E、D 大框
  Box(274, 91, 390, 373, sw: 5.5)
  T(332, 232, [$cal(E)$], sz: 72)
  Box(661, 89, 778, 533, sw: 5.5)
  T(720, 311, [$cal(D)$], sz: 72)

  // M 输入粗线（左）与 M' 输出粗线（右）
  draw.line(P(130, 231), P(278, 231), stroke: (paint: bar, thickness: L(11)))
  T(235, 194, [$M$], sz: 32)
  draw.line(P(772, 310), P(846, 310), stroke: (paint: bar, thickness: L(11)))
  T(820, 274, [$M'$], sz: 32)

  // T_A 红色支路进入 E，T_B 蓝色支路进入 D
  draw.line(P(105, 418), P(195, 326), P(274, 326), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(238, 302, [$T_A$], sz: 30)
  draw.line(P(105, 418), P(195, 506), P(661, 506), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(238, 484, [$T_B$], sz: 30)

  // 三路 id 信道
  let rows = (109, 205, 341)
  for y in rows {
    draw.line(P(390, y), P(457, y), stroke: (paint: red, thickness: L(6)))
    Box(457, y - 31, 522, y + 31, sw: 4.5)
    T(489, y, [id], sz: 22, fnt: "Arial")
    draw.line(P(522, y), P(590, y), stroke: (paint: red, thickness: L(6)))
    draw.line(P(590, y), P(661, y), stroke: (paint: blue, thickness: L(6)))
    T(420, y - 30, [$A'$], sz: 28)
    T(620, y - 30, [$B$], sz: 28)
  }

  // 省略号
  Dots(422, 273)
  Dots(482, 273)
  Dots(630, 273)
})
