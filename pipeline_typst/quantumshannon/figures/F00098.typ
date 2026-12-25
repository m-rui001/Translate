// F00098：Alice 端编码器 E 经恒等信道 id 连到 Bob 端译码器 D 的示意图
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 417 / 1167, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1167
#let H = 417
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let gray = rgb("#9a9a9a")
#let shd = rgb("#c9c9c9")

// 文本辅助：以原图像素定位，内部字号放大 1.55 倍以贴合原图文字高度
#let T(x, y, body, sz: 24, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
// 带右下阴影的白色方框
#let Box(x0, y0, x1, y1, sh: 6, sw: 3) = {
  draw.rect(P(x0 + sh, y0 + sh), P(x1 + sh, y1 + sh), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(sw)))
}
// 竖排省略号
#let Dots(x, y, gap: 22) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * gap), radius: L(4.2), fill: ink, stroke: none) }
}
// 花括号：dir=1 左花括号（尖端向右），dir=-1 右花括号
#let Brace(x, y0, y1, dir: 1) = {
  let ym = (y0 + y1) / 2
  let d = 16 * dir
  draw.line(
    P(x, y0), P(x - d, y0 + 16), P(x - d, ym - 22), P(x - 2 * d, ym),
    P(x - d, ym + 22), P(x - d, y1 - 16), P(x, y1),
    stroke: (paint: ink, thickness: L(3.8)), join: "round",
  )
}

// 行位置：5 条数据线；id 位于第 1、3、n 行
#let rows = (112, 152, 193, 306, 347)
#let idRows = (111, 206, 341)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  T(422, 32, "Alice", sz: 26, fnt: "Arial")
  T(785, 32, "Bob", sz: 26, fnt: "Arial")

  // 左右花括号与 x^n
  Brace(72, 100, 358, dir: 1)
  Brace(1104, 100, 358, dir: -1)
  T(25, 228, [$x^n$], sz: 32)
  T(1146, 228, [$x^n$], sz: 28)

  // 左侧行标签（x1,x2,x3,x_{n-1},x_n）
  let leftl = ([$x_1$], [$x_2$], [$x_3$], [$x_(n-1)$], [$x_n$])
  let rightl = ([$x_1$], [$x_2$], [$x_3$], [$x_(n-1)$], [$x_n$])
  for (i, y) in rows.enumerate() {
    T(120, y, leftl.at(i), sz: 24)
    draw.line(P(196, y), P(275, y), stroke: (paint: ink, thickness: L(5)))
    draw.line(P(913, y), P(977, y), stroke: (paint: ink, thickness: L(5)))
    T(1005, y, rightl.at(i), sz: 24)
  }

  // 编码器 E 与译码器 D
  Box(275, 91, 385, 373, sw: 3.6)
  T(330, 236, [$cal(E)$], sz: 52)
  Box(799, 91, 913, 373, sw: 3.6)
  T(856, 236, [$cal(D)$], sz: 52)

  // 三条经 id 的信道线（第 1、3、n 行）
  for y in idRows {
    draw.line(P(385, y), P(524, y), stroke: (paint: ink, thickness: L(3.6)))
    Box(524, y - 32, 591, y + 32, sh: 5, sw: 2.6)
    T(557, y, [id], sz: 20, fnt: "Arial")
    draw.line(P(591, y), P(799, y), stroke: (paint: ink, thickness: L(3.6)))
  }

  // 省略号（输入线间、E–id 间、id–D 间、D 输出间、标签列）
  Dots(235, 250)
  Dots(455, 250)
  Dots(695, 250)
  Dots(940, 250)
  Dots(120, 250)
  Dots(1005, 250)

  // Alice/Bob 分界虚线
  draw.line(P(662, 14), P(662, 400), stroke: (paint: gray, thickness: L(3.2), dash: "dashed"))
})
