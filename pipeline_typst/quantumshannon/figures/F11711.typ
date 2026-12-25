// F11711：压缩/解压缩编码线路（解压线经过 U_m^†，两层参考系 R_1 与 R^n 保持）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 833 / 1601, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1601
#let H = 833
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 8, y0 + 8), P(x1 + 8, y1 + 8), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧文字
  T(120, 22, "参考", sz: 30, fnt: "Arial")
  T(120, 812, "参考", sz: 30, fnt: "Arial")
  T(105, 342, "Alice", sz: 30, fnt: "Arial")
  T(105, 620, "Bob", sz: 30, fnt: "Arial")
  T(85, 590, [$|phi angle_(A^n B^n R^n)$], sz: 32)

  // 虚线分界
  draw.line(P(0, 195), P(W, 195), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(990, 411), P(W, 411), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(990, 411), P(990, 519), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(0, 519), P(W, 519), stroke: (paint: gray, thickness: L(5), dash: "dashed"))
  draw.line(P(0, 739), P(W, 739), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  // 紫色 R_1（上）与 R^n（下）
  draw.line(P(185, 195), P(284, 92), P(1340, 92), P(1533, 300), stroke: (paint: purple, thickness: L(6.5)), join: "round")
  T(320, 62, [$R_1$], sz: 32)
  draw.line(P(185, 741), P(285, 810), P(1510, 810), P(1578, 741), stroke: (paint: purple, thickness: L(6.5)), join: "round")
  T(320, 782, [$R^n$], sz: 32)

  // 红色 A1 线
  draw.line(P(185, 195), P(284, 298), P(1533, 300), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(320, 268, [$A_1$], sz: 32)

  // 红色 A^n → U_m
  draw.line(P(185, 519), P(284, 415), P(384, 415), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(315, 388, [$A^n$], sz: 30)

  // 蓝色 B^n：apex → 水平至测量箱
  draw.line(P(185, 519), P(292, 622), P(1134, 622), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(310, 592, [$B^n$], sz: 30)

  // U_m 与 Compress
  Box(384, 376, 462, 457)
  T(423, 417, [$U_m$], sz: 28)
  draw.circle(P(421, 298), radius: L(13), fill: ink, stroke: none)
  draw.line(P(421, 298), P(421, 376), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(462, 415), P(508, 415), stroke: (paint: red, thickness: L(6.5)))
  Box(508, 376, 699, 456)
  T(604, 417, "压缩", sz: 26, fnt: "Arial")

  // 压缩红斜线 → 蓝线进入 Decompress
  draw.line(P(699, 415), P(760, 415), P(890, 565), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(890, 565), P(902, 565), stroke: (paint: blue, thickness: L(6.5)))
  Box(902, 536, 1112, 597)
  T(1007, 567, "解压", sz: 26, fnt: "Arial")
  draw.line(P(1112, 565), P(1134, 565), stroke: (paint: blue, thickness: L(6.5)))

  // 测量箱
  Box(1134, 536, 1273, 647)
  let cx = 1204
  let cy = 640
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 36 * calc.cos(ang), cy - 34 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1204, 632), P(1228, 572), P(1234, 578), close: true, fill: ink, stroke: none)

  // 解压蓝线 → U_m^† → 汇入下顶点
  draw.line(P(1273, 565), P(1320, 565), stroke: (paint: blue, thickness: L(6.5)))
  Box(1320, 526, 1398, 607)
  T(1359, 567, [$U_m^dagger$], sz: 28)
  draw.line(P(1398, 565), P(1464, 565), P(1578, 741), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  draw.line(P(1273, 622), P(1464, 622), P(1578, 741), stroke: (paint: blue, thickness: L(6.5)), join: "round")

  // |0⟩ 辅助比特 B1 与 CNOT / 控制点
  T(995, 466, [$|0 angle$], sz: 34)
  draw.line(P(1055, 467), P(1468, 467), stroke: (paint: blue, thickness: L(6.5)))
  T(1140, 442, [$B_1$], sz: 30)
  draw.circle(P(1204, 467), radius: L(14), fill: white, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1188, 467), P(1220, 467), stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1204, 451), P(1204, 483), stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1204, 483), P(1204, 536), stroke: (paint: ink, thickness: L(4.5)))
  draw.circle(P(1359, 467), radius: L(13), fill: ink, stroke: none)
  draw.line(P(1359, 467), P(1359, 526), stroke: (paint: ink, thickness: L(4.5)))

  // B1 右端斜上至右侧顶点
  draw.line(P(1468, 467), P(1533, 300), stroke: (paint: blue, thickness: L(6.5)), join: "round")
})
