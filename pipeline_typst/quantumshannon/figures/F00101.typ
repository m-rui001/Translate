// F00101：经典信道编码示意（Alice 用 E 编码，经 n 条独立信道 N 传输，Bob 用 D 译码）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 532 / 1082, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1082
#let H = 532
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 24, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
#let Box(x0, y0, x1, y1, sh: 5, sw: 3.2) = {
  draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}
#let Dots(x, y, gap: 20) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * gap), radius: L(4), fill: ink, stroke: none) }
}

// 5 条数据线的纵坐标（原图像素）
#let rows = (111, 172, 237, 409, 475)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(350, 35, "Alice", sz: 26, fnt: "Arial")
  T(815, 35, "Bob", sz: 26, fnt: "Arial")

  // 编码器 E、译码器 D 高框
  Box(73, 90, 187, 496, sw: 3.6)
  T(130, 293, [$cal(E)$], sz: 52)
  Box(903, 90, 1020, 496, sw: 3.6)
  T(962, 293, [$cal(D)$], sz: 52)

  // 消息 m 的输入/输出线
  T(30, 262, [$m$], sz: 26)
  draw.line(P(0, 291), P(73, 291), stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1020, 291), P(1082, 291), stroke: (paint: ink, thickness: L(4)))
  T(1052, 262, [$m$], sz: 26)

  let xl = ([$x_1$], [$x_2$], [$x_3$], [$x_(n-1)$], [$x_n$])
  let yl = ([$y_1$], [$y_2$], [$y_3$], [$y_(n-1)$], [$y_n$])
  for (i, y) in rows.enumerate() {
    T(250, y - 28, xl.at(i), sz: 24)
    T(850, y - 28, yl.at(i), sz: 24)
    draw.line(P(187, y), P(488, y), stroke: (paint: ink, thickness: L(4.5)))
    Box(488, y - 32, 555, y + 32, sh: 4, sw: 2.6)
    T(521, y, [$cal(N)$], sz: 34)
    draw.line(P(555, y), P(903, y), stroke: (paint: ink, thickness: L(4.5)))
  }

  // 行间省略号
  Dots(247, 323)
  Dots(540, 323)
  Dots(847, 323)

  // Alice/Bob 分界虚线
  draw.line(P(550, 10), P(550, 522), stroke: (paint: gray, thickness: L(3.2), dash: "dashed"))
})
