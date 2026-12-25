// F11209：编码器 E^1..E^3、信道 N、解码器 D^1..D^3 串联的耦合/中继线路（含外部 M、M' 与参考 W 线）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 572 / 2148, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2148
#let H = 572
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let green = rgb("#2fa34a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(6)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两条主线的高度
  let yt = 238   // A' 行
  let ym = 343   // X / A / B 行
  let yb = 530   // B' 行

  // ===== 外部 M 大回路（粗深灰）=====
  draw.line(
    P(0, 143), P(95, 48), P(1955, 48), P(2148, 245), P(1952, 438), P(1872, 438),
    stroke: (paint: bar, thickness: L(14)), join: "round",
  )
  T(140, 18, [$M$], sz: 34)
  T(1930, 405, [$M'$], sz: 34)

  // ===== 左端彩色分支 =====
  draw.line(P(0, 143), P(95, yt), P(191, yt), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(0, 435), P(95, ym), P(191, ym), stroke: (paint: green, thickness: L(6.5)), join: "round")
  draw.line(P(0, 435), P(95, yb), P(581, yb), stroke: (paint: blue, thickness: L(6.5)), join: "round")

  // ===== 编码器 E^1..E^3、信道 N、解码器 D^1..D^3 =====
  for x in (191, 777, 1367) {
    Box(x, 110, x + 114, 275)
  }
  T(248, 192, [$cal(E)^1$], sz: 52)
  T(834, 192, [$cal(E)^2$], sz: 52)
  T(1424, 192, [$cal(E)^3$], sz: 52)

  for x in (394, 980, 1570) {
    Box(x - 2, 287, x + 114, 390)
  }
  T(452, 338, [$cal(N)$], sz: 56)
  T(1038, 338, [$cal(N)$], sz: 56)
  T(1628, 338, [$cal(N)$], sz: 56)

  for x in (581, 1167, 1758) {
    Box(x, 317, x + 115, 562)
  }
  T(638, 440, [$cal(D)^1$], sz: 58)
  T(1224, 440, [$cal(D)^2$], sz: 58)
  T(1815, 440, [$cal(D)^3$], sz: 58)

  // ===== 顶层 A' 红线 =====
  draw.line(P(305, yt), P(777, yt), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(891, yt), P(1367, yt), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(1481, yt), P(1569, yt), stroke: (paint: red, thickness: L(6.5)))
  T(155, 205, [$A_0'$], sz: 28)
  T(375, 205, [$A_1'$], sz: 28)
  T(950, 205, [$A_2'$], sz: 28)
  T(1530, 205, [$A_3'$], sz: 28)

  // ===== 中层：A（红）、X（绿）、B（蓝）=====
  // E^1→N1
  draw.line(P(305, ym), P(392, ym), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(510, ym), P(581, ym), stroke: (paint: blue, thickness: L(6.5)))
  draw.line(P(696, ym), P(777, ym), stroke: (paint: green, thickness: L(6.5)))
  // E^2→N2
  draw.line(P(891, ym), P(978, ym), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(1094, ym), P(1167, ym), stroke: (paint: blue, thickness: L(6.5)))
  draw.line(P(1282, ym), P(1367, ym), stroke: (paint: green, thickness: L(6.5)))
  // E^3→N3
  draw.line(P(1481, ym), P(1568, ym), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(1685, ym), P(1758, ym), stroke: (paint: blue, thickness: L(6.5)))

  T(130, 310, [$X_0$], sz: 28)
  T(350, 310, [$A_1$], sz: 28)
  T(545, 310, [$B_1$], sz: 28)
  T(738, 310, [$X_1$], sz: 28)
  T(935, 310, [$A_2$], sz: 28)
  T(1130, 310, [$B_2$], sz: 28)
  T(1325, 310, [$X_2$], sz: 28)
  T(1525, 310, [$A_3$], sz: 28)
  T(1720, 310, [$B_3$], sz: 28)

  // ===== 底层 B' 蓝线 =====
  draw.line(P(696, yb), P(1167, yb), stroke: (paint: blue, thickness: L(6.5)))
  draw.line(P(1282, yb), P(1758, yb), stroke: (paint: blue, thickness: L(6.5)))
  T(145, 498, [$B_1'$], sz: 28)
  T(725, 498, [$B_2'$], sz: 28)
  T(1320, 498, [$B_3'$], sz: 28)
})
