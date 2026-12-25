// F12436：带参考系 R 的量子隐私放大/通信线路（E/D 两端，中间 N 信道，虚线分隔 Alice/Bob）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 13cm * 575 / 972, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 972
#let H = 575
#let u = 13 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")

// 文本 helper：默认 Times New Roman，按像素字号换算
#let T(x, y, body, sz: 30, fnt: "Times New Roman", anchor: "center", fill: ink) = draw.content(
  P(x, y), anchor: anchor, text(font: fnt, size: L(sz), fill: fill, body)
)
// 黑框矩形（白底）
#let Box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
// 文本 helper（无衬线，用于 Alice/Bob/Reference）
#let TA(x, y, body, sz: 30, fnt: "Arial", anchor: "center") = T(x, y, body, sz: sz, fnt: fnt, anchor: anchor)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部：参考系 R 与左侧通信线路 =====
  T(65, 24, "参考", sz: 26, fnt: "Arial", anchor: "start")
  T(205, 48, [$R$], sz: 30)
  // 紫色参考系：左顶点 → 上水平段 → 右顶点
  draw.line(P(27, 215), P(200, 68), P(830, 68), P(965, 205), stroke: (paint: purple, thickness: L(6)), join: "round")

  // 红色 E 输入：apex 斜向下进入 E
  draw.line(P(27, 215), P(180, 368), P(253, 368), stroke: (paint: red, thickness: L(6)), join: "round")
  T(225, 238, [$A_1$], sz: 30)
  T(45, 75, [$A_1$], sz: 28)

  // ===== E 与 D 方框 =====
  Box(253, 250, 367, 527)
  T(310, 388, [$cal(E)$], sz: 44)
  Box(640, 250, 754, 527)
  T(697, 388, [$cal(D)$], sz: 44)

  // ===== 三条信道 N（x 436..500），三条线路 A' -> N -> B =====
  let rows = (266, 362, 498)
  for i in range(3) {
    let y = rows.at(i)
    // E → N 的红色输出线
    draw.line(P(367, y), P(436, y), stroke: (paint: red, thickness: L(5)))
    // N → D：先红后蓝
    draw.line(P(500, y), P(570, y), stroke: (paint: red, thickness: L(5)))
    draw.line(P(570, y), P(640, y), stroke: (paint: blue, thickness: L(5)))
    // 方框 N
    Box(436, y - 29.5, 500, y + 29.5)
    T(468, y, [$cal(N)$], sz: 34)
    // 线上标注 A'、B
    T(420, y - 22, [$A'_(#(i + 1))$], sz: 26)
    T(548, y - 22, [$B_(#(i + 1))$], sz: 26)
  }

  // ===== D 输出：蓝线向右再斜上至右顶点 =====
  draw.line(P(754, 367), P(820, 367), P(965, 205), stroke: (paint: blue, thickness: L(5)), join: "round")
  T(790, 325, [$B_1$], sz: 28)

  // ===== 虚线分隔（Alice / Bob 与 Eve 区域） =====
  draw.line(P(0, 218), P(W, 218), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(565, 218), P(565, H), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // ===== 省略号（E 与 N 之间下方） =====
  for x in (405, 458, 520) {
    for y in (400, 412, 424) {
      draw.circle(P(x, y), radius: L(3.2), fill: ink, stroke: none)
    }
  }

  // ===== 角色标签 =====
  TA(25, 390, "Alice", sz: 28, anchor: "start")
  TA(830, 390, "Bob", sz: 28, anchor: "start")
})
