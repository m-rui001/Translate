// F13114：随时间 t 演化的量子通信线路（E 编码/信道 N/解码 D，Alice 与 Bob 两端，参考系 R）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 874 / 1256, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1256
#let H = 874
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#7a7a7a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28, fnt: "Times New Roman", anchor: "center") = draw.content(
  P(x, y), anchor: anchor, text(font: fnt, size: L(sz), fill: ink, body)
)
#let TA(x, y, body, sz: 28, anchor: "center") = T(x, y, body, sz: sz, fnt: "Arial", anchor: anchor)
#let Box(x0, y0, x1, y1, r: 0) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none, radius: r * u * 1cm)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)), radius: r * u * 1cm)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部参考系 R、时间轴标注 t、t_f =====
  T(55, 26, "参考", sz: 26, fnt: "Arial", anchor: "start")
  T(160, 28, [$t$], sz: 32)
  T(1190, 28, [$t_f$], sz: 32)
  T(408, 86, [$R$], sz: 30)
  draw.line(P(50, 150), P(170, 60), P(1150, 60), P(1248, 150), stroke: (paint: purple, thickness: L(7)), join: "round")

  // ===== 角色 =====
  TA(8, 205, "Alice", sz: 26, anchor: "start")
  TA(8, 505, "Bob", sz: 26, anchor: "start")

  // ===== 虚线分界 =====
  draw.line(P(0, 170), P(W, 170), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(0, 490), P(W, 490), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  draw.line(P(1150, 170), P(1150, 490), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // ===== A_1 红线：左顶点 → 长水平 → 斜下到 D 顶 =====
  draw.line(P(50, 150), P(150, 215), P(930, 215), P(1000, 310), stroke: (paint: red, thickness: L(6)), join: "round")
  T(190, 250, [$A_1$], sz: 28)
  T(190, 185, [$A_1$], sz: 28)

  // ===== E 方框（圆角）及左侧输入 M、T_A =====
  Box(350, 220, 470, 480, r: 18)
  T(410, 350, [$cal(E)$], sz: 56)
  T(290, 320, [$M$], sz: 30)
  draw.line(P(312, 345), P(350, 345), stroke: (paint: ink, thickness: L(7)))
  T(295, 415, [$T_A$], sz: 28)
  draw.line(P(312, 415), P(350, 415), stroke: (paint: red, thickness: L(6)))

  // ===== E 输出：4 行 A' → N → B（红）；上方标注 S_A =====
  T(690, 195, [$S_A$], sz: 28)
  let rows = (285, 330, 372, 425)
  for i in range(4) {
    let y = rows.at(i)
    draw.line(P(470, y), P(520, y), stroke: (paint: red, thickness: L(5)))
    Box(520, y - 22, 578, y + 22)
    T(549, y, [$cal(N)$], sz: 28)
    T(495, y - 22, [$A'_#(i + 1)$], sz: 22)
    draw.line(P(578, y), P(640, y), stroke: (paint: red, thickness: L(5)))
    T(610, y - 20, [$B_(#(i + 1))$], sz: 22)
    // B 线向右延伸后斜向下汇入 D 顶部
    draw.line(P(640, y), P(900, y), P(990, 385), stroke: (paint: red, thickness: L(4.5)), join: "round")
  }
  // 省略号
  for y in (368, 378, 388) { draw.circle(P(549, y + 50), radius: L(3), fill: ink, stroke: none) }

  // ===== T_B 蓝线：左下 → 进入 D 底部 =====
  T(292, 540, [$T_B$], sz: 28)
  draw.line(P(318, 540), P(360, 540), P(960, 540), stroke: (paint: blue, thickness: L(6)), join: "round")
  draw.line(P(360, 540), P(360, 578), P(960, 578), stroke: (paint: blue, thickness: L(6)), join: "round")

  // ===== 底部黑色粗线：E 底 → D 底 =====
  draw.line(P(470, 450), P(900, 530), stroke: (paint: ink, thickness: L(10)), join: "round")
  draw.line(P(470, 470), P(900, 565), stroke: (paint: ink, thickness: L(10)), join: "round")
  T(460, 500, [$L$], sz: 28)

  // ===== D 方框 =====
  Box(960, 385, 1035, 585, r: 6)
  T(998, 485, [$cal(D)$], sz: 48)
  // D 左侧输入行 B_1..B_n（蓝短线）
  for i in range(4) {
    let y = 430 + i * 32
    draw.line(P(900, y), P(960, y), stroke: (paint: blue, thickness: L(5)))
    T(920, y - 18, [$B_#(i + 1)$], sz: 20)
  }
  // D 顶部输入箭头与 S_B
  T(905, 335, [$S_B$], sz: 24)
  draw.line(P(975, 340), P(960, 385), stroke: (paint: ink, thickness: L(4)), mark: (end: "stealth", length: L(12), width: L(8)))
  // D 右侧输出 M
  draw.line(P(1035, 545), P(1120, 545), stroke: (paint: ink, thickness: L(6)), mark: (end: "stealth", length: L(14), width: L(9)))
  T(1085, 520, [$M$], sz: 30)

  // 右侧蓝线：D 输出向右 → 斜上至右顶点
  draw.line(P(1035, 420), P(1120, 420), P(1248, 150), stroke: (paint: blue, thickness: L(7)), join: "round")
  T(1120, 390, [$B_1$], sz: 26)
})
