// F12437：含 Eve 的量子通信线路（E^n / B''n / B3 与测量、U_m、Z_j）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 842 / 2081, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2081
#let H = 842
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#7a7a7a")

#let T(x, y, body, sz: 42, fnt: "Times New Roman", anchor: "center") = draw.content(
  P(x, y), anchor: anchor, text(font: fnt, size: L(sz), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(6)))
// 测量表盘：圆 + 指针
#let Gauge(cx, cy, r, a: -40) = {
  draw.circle(P(cx, cy), radius: L(r), fill: white, stroke: (paint: ink, thickness: L(4.5)))
  let ang = a * 1deg
  draw.line(P(cx, cy), P(cx + r * calc.cos(ang) * 0.9, cy + r * calc.sin(ang) * 0.9), stroke: (paint: ink, thickness: L(4)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部参考系 R（紫）与左侧文字 =====
  T(70, 24, "参考", sz: 42, fnt: "Arial", anchor: "start")
  T(225, 78, [$R$], sz: 44)
  draw.line(P(139, 191), P(234, 78), P(2011, 78), P(2081, 191), stroke: (paint: purple, thickness: L(8)), join: "round")
  T(78, 347, "Alice", sz: 42, fnt: "Arial", anchor: "start")
  T(78, 694, "Bob", sz: 42, fnt: "Arial", anchor: "start")

  // ===== A1 红线：apex → 水平 → 右上测量箱 =====
  draw.line(P(139, 191), P(234, 300), P(1812, 300), stroke: (paint: red, thickness: L(8)), join: "round")
  T(269, 270, [$A_1$], sz: 42)

  // ===== A2 红线：|0> → CNOT → E → U^N =====
  T(173, 425, [$|0 angle$], sz: 52)
  T(269, 370, [$A_2$], sz: 42)
  draw.line(P(208, 425), P(442, 425), stroke: (paint: red, thickness: L(8)))
  // CNOT：控制点 + 竖线 + 目标 ⊕
  draw.line(P(373, 300), P(373, 425), stroke: (paint: ink, thickness: L(7)))
  draw.circle(P(373, 300), radius: L(11), fill: ink, stroke: none)
  draw.circle(P(378, 425), radius: L(17), fill: white, stroke: (paint: ink, thickness: L(6)))
  draw.line(P(361, 425), P(395, 425), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(378, 408), P(378, 442), stroke: (paint: ink, thickness: L(6)))
  // E 方框
  Box(442, 338, 564, 477)
  T(503, 407, [$cal(E)$], sz: 64)
  // E 输出 A''n → U^N
  draw.line(P(564, 425), P(642, 425), stroke: (paint: red, thickness: L(8)))
  T(598, 372, [$A''^n$], sz: 40)
  // U^N 大方框
  Box(642, 338, 988, 477)
  T(815, 407, [$U hat(dot(cal(N)))_(A' -> B E)$], sz: 48)

  // ===== U^N 上输出：E^n 红→紫，伸向右下顶点 =====
  draw.line(P(988, 385), P(1127, 385), stroke: (paint: red, thickness: L(8)))
  draw.line(P(1127, 385), P(1630, 385), P(1778, 520), stroke: (paint: purple, thickness: L(8)), join: "round")
  T(1215, 350, [$E^n$], sz: 42)

  // ===== U^N 下输出：B''n（红斜线 + 蓝线）进入测量箱 =====
  draw.line(P(988, 434), P(1075, 434), P(1136, 529), stroke: (paint: red, thickness: L(8)), join: "round")
  draw.line(P(1136, 529), P(1262, 598), stroke: (paint: blue, thickness: L(8)))
  T(1165, 500, [$B''^n$], sz: 42)

  // ===== 中间测量箱与 U_m =====
  Box(1262, 546, 1408, 650)
  Gauge(1335, 618, 34, a: -50)
  Box(1456, 546, 1543, 711)
  T(1500, 628, [$U_m$], sz: 44)
  // U_m 输出 B3 蓝线 + 斜上到顶点
  draw.line(P(1543, 598), P(1630, 598), P(1778, 520), stroke: (paint: blue, thickness: L(8)), join: "round")
  T(1604, 555, [$B_3$], sz: 42)

  // ===== Bob 输入：|0> B2 与 |0> B1 =====
  T(1144, 694, [$|0 angle$], sz: 52)
  T(1231, 664, [$B_2$], sz: 42)
  draw.line(P(1178, 694), P(1456, 694), stroke: (paint: blue, thickness: L(8)))
  T(1144, 780, [$|0 angle$], sz: 52)
  T(1231, 765, [$B_1$], sz: 42)
  draw.line(P(1178, 780), P(1812, 780), stroke: (paint: blue, thickness: L(8)))

  // 竖向 CNOT：测量箱底 → B2 ⊕ → B1 ⊕
  draw.line(P(1335, 650), P(1335, 780), stroke: (paint: ink, thickness: L(7)))
  draw.circle(P(1335, 694), radius: L(17), fill: white, stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1318, 694), P(1352, 694), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1335, 677), P(1335, 711), stroke: (paint: ink, thickness: L(6)))
  draw.circle(P(1335, 780), radius: L(17), fill: white, stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1318, 780), P(1352, 780), stroke: (paint: ink, thickness: L(6)))
  draw.line(P(1335, 763), P(1335, 797), stroke: (paint: ink, thickness: L(6)))
  // U_m 到 B1 的控制点
  draw.line(P(1509, 711), P(1509, 780), stroke: (paint: ink, thickness: L(7)))
  draw.circle(P(1509, 780), radius: L(11), fill: ink, stroke: none)

  // ===== 右上测量箱（A1）与 Z_j，及粗黑输出线 =====
  Box(1812, 269, 1890, 338)
  Gauge(1851, 312, 26, a: -50)
  draw.line(P(1851, 338), P(1851, 746), stroke: (paint: bar, thickness: L(16)))
  Box(1812, 746, 1890, 815)
  T(1851, 782, [$Z_j$], sz: 44)
  // Z_j 输出蓝线 → 右顶点
  draw.line(P(1890, 780), P(1934, 780), P(2081, 191), stroke: (paint: blue, thickness: L(8)), join: "round")

  // ===== 虚线区域：外层虚线框 + Eve 内框 =====
  draw.line(P(0, 191), P(1934, 191), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(1934, 191), P(1934, 520), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(0, 520), P(1934, 520), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.rect(P(1075, 355), P(1795, 520), fill: none, stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  T(1335, 442, "Eve", sz: 42, fnt: "Arial")
})
