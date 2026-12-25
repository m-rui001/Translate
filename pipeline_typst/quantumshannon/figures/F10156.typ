// F10156：典型子空间测量 + 编码等距 U_f + id 信道 + 解码等距 D 的示意（输入 ρ^n）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 479 / 1114, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1114
#let H = 479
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
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let Brace(x, y0, y1, dir: 1) = {
  let ym = (y0 + y1) / 2
  let d = 16 * dir
  draw.line(
    P(x, y0), P(x - d, y0 + 16), P(x - d, ym - 24), P(x - 2 * d, ym),
    P(x - d, ym + 24), P(x - d, y1 - 16), P(x, y1),
    stroke: (paint: ink, thickness: L(4.5)), join: "round",
  )
}
#let Dots(x, y) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * 22), radius: L(4.5), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题与分界虚线
  T(525, 32, "Alice", sz: 26, fnt: "Arial")
  T(925, 32, "Bob", sz: 26, fnt: "Arial")
  draw.line(P(668, 8), P(668, 470), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 左右花括号与 ρ^n
  Brace(92, 90, 362, dir: 1)
  Brace(1043, 90, 362, dir: -1)
  T(24, 214, [$rho^n$], sz: 32)
  T(1092, 214, [$rho^n$], sz: 32)

  // 5 条数据行
  let rows = (119, 156, 194, 309, 351)
  let leftl = ([$rho_1$], [$rho_2$], [$rho_3$], [$rho_(n-1)$], [$rho_n$])
  let rightl = ([$rho_1$], [$rho_2$], [$rho_3$], [$rho_(n-1)$], [$rho_n$])
  for (i, y) in rows.enumerate() {
    draw.line(P(196, y), P(268, y), stroke: (paint: bar, thickness: L(11)))
    draw.line(P(857, y), P(924, y), stroke: (paint: bar, thickness: L(11)))
    T(135, y, leftl.at(i), sz: 24)
    T(985, y, rightl.at(i), sz: 24)
  }

  // 三个主方框：典型子空间测量、编码等距 U_f、解码等距 D
  Box(268, 91, 387, 373)
  Box(408, 91, 524, 373)
  Box(746, 91, 863, 373)

  // 测量表盘（位于第一个框内）
  let cx = 328
  let cy = 250
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 42 * calc.cos(ang), cy - 38 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(330, 240), P(364, 168), P(370, 174), close: true, fill: ink, stroke: none)

  T(466, 228, [$U_f$], sz: 54)
  T(805, 228, [$cal(D)$], sz: 56)

  // 测量框与 U_f 框之间的两段短粗线
  draw.line(P(387, 111), P(408, 111), stroke: (paint: bar, thickness: L(10)))
  draw.line(P(387, 344), P(408, 344), stroke: (paint: bar, thickness: L(10)))

  // U_f → id → D 的三条连线
  let idRows = (108, 204, 340)
  for y in idRows {
    draw.line(P(524, y), P(575, y), stroke: (paint: bar, thickness: L(10)))
    Box(575, y - 31, 642, y + 31)
    T(608, y, [id], sz: 20, fnt: "Arial")
    draw.line(P(642, y), P(746, y), stroke: (paint: bar, thickness: L(10)))
  }

  // 省略号
  Dots(238, 250)
  Dots(608, 250)
  Dots(718, 250)
  Dots(885, 250)
  Dots(135, 250)
  Dots(985, 250)

  // 三个方框下方说明文字
  T(328, 402, "典型", sz: 20, fnt: "Arial")
  T(328, 434, "Subspace", sz: 20, fnt: "Arial")
  T(328, 466, "测量", sz: 20, fnt: "Arial")
  T(466, 402, "编码", sz: 20, fnt: "Arial")
  T(466, 434, "等距映射", sz: 20, fnt: "Arial")
  T(805, 402, "解码", sz: 20, fnt: "Arial")
  T(805, 434, "等距映射", sz: 20, fnt: "Arial")
})
