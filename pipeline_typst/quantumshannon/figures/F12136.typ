// F12136：A'、U 两方与 E 的通信线路（红色 A 线、蓝色 B 线，三条 B 通道进入 D）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 13cm * 694 / 1261, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1261
#let H = 694
#let u = 13 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#7a7a7a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman", anchor: "center") = draw.content(
  P(x, y), anchor: anchor, text(font: fnt, size: L(sz), fill: ink, body)
)
#let TA(x, y, body, sz: 30, anchor: "center") = T(x, y, body, sz: sz, fnt: "Arial", anchor: anchor)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左右标签 =====
  TA(30, 30, "Alice", sz: 28, anchor: "start")
  TA(30, 672, "Bob", sz: 28, anchor: "start")

  // ===== 紫色 R：左顶点 → 水平顶线 → 右顶点 =====
  draw.line(P(18, 70), P(190, 22), P(990, 22), P(1068, 30), stroke: (paint: purple, thickness: L(6)), join: "round")
  T(230, 30, [$R$], sz: 34)

  // ===== A' / U 方框（两列，各 3 个） =====
  let rows = (95, 190, 325)
  for i in range(3) {
    let y = rows.at(i)
    Box(240, y - 35, 330, y + 35)
    T(285, y, [$A'_(#(i + 1))$], sz: 26)
    Box(385, y - 35, 470, y + 35)
    T(427, y, [$U_(#(i + 1))$], sz: 26)
    // A' → U 的短线
    draw.line(P(330, y), P(385, y), stroke: (paint: red, thickness: L(4.5)))
    // A' 左侧输入（红）
    draw.line(P(190, y), P(240, y), stroke: (paint: red, thickness: L(4.5)))
  }
  // 左顶点到 A'_1 的斜线
  draw.line(P(18, 70), P(190, 95), stroke: (paint: red, thickness: L(6)), join: "round")

  // ===== U 输出：红线汇聚后斜下进入 D =====
  draw.line(P(470, 95), P(535, 95), P(575, 95), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(470, 190), P(535, 190), P(575, 190), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(470, 325), P(535, 325), P(575, 325), stroke: (paint: red, thickness: L(6)), join: "round")
  // B 三路：红→蓝，斜向下进入 D（D 输入行 y=412, 520, 660）
  let dRows = (412, 520, 660)
  for i in range(3) {
    let y0 = rows.at(i)
    let y1 = dRows.at(i)
    draw.line(P(535, y0), P(590, y0), P(900, y1 - 12), stroke: (paint: red, thickness: L(5)), join: "round")
    draw.line(P(900, y1 - 12), P(945, y1), P(952, y1), stroke: (paint: blue, thickness: L(5)), join: "round")
    T(700, y0 - 22, [$B_(#(i + 1))$], sz: 26)
  }

  // ===== D 方框与输出 =====
  Box(952, 398, 1069, 681)
  T(1010, 540, [$cal(D)$], sz: 46)
  draw.line(P(1069, 538), P(1138, 538), stroke: (paint: ink, thickness: L(9)))
  draw.line(P(1085, 525), P(1125, 552), stroke: (paint: ink, thickness: L(6)))
  T(1155, 520, [$M'$], sz: 32)

  // ===== 省略号（左下） =====
  for x in (425, 490, 530) {
    for y in (560, 572, 584) {
      draw.circle(P(x, y), radius: L(3), fill: ink, stroke: none)
    }
  }

  // ===== 虚线分界 =====
  draw.line(P(0, 155), P(W, 155), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(915, 0), P(915, 694), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
})
