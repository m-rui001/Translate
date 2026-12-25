// =====================================================================
//  图 ch12_fig06 —— 压阻式双晶片梁阵列与基底膜共振声学传感器实物
//  (a) 四个悬臂梁（Beam 1–4）的聚酰亚胺薄膜照片，标尺 500 μm；
//  (b) 基底膜共振声学传感器（BM Resonant Acoustic Sensor）与
//      声波入射示意图，以及测试夹具照片（标尺 2 cm）。照片以矢量示意近似。
//  原图：figures/ch12_fig06.png（685×686）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 686, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 686 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(685, 686), fill: white, stroke: none)

  // ================= (a) 梁阵列照片（棕黄色柔性薄膜） =================
  txt(6, 30, [(a)], size: 15pt)
  // 柔性基底外形
  poly(((62, 140), (72, 92), (660, 46), (682, 102), (676, 130), (88, 178), (64, 206)), fill: rgb("#9a5a2c"), stroke: st(rgb("#5e3214"), 1.0pt))
  // 上部细导线（多条平行铜线）
  for i in range(5) {
    draw.line(P(110 + i * 4, 108 + i * 6), P(660, 62 + i * 5), stroke: st(rgb("#d49a5a"), 1.3pt))
  }
  // 四个方形梁（深棕色悬臂片）
  for i in range(4) {
    let x = 112 + i * 136
    let y = 150 - i * 6
    poly(((x, y), (x + 96, y - 8), (x + 100, y + 104), (x + 4, y + 114)), fill: rgb("#8a4a20"), stroke: st(rgb("#5e3214"), 0.9pt))
    // 浅色高光
    draw.line(P(x + 10, y + 10), P(x + 86, y + 4), stroke: st(rgb("#b87a44"), 1.2pt))
    // 梁上方小亮孔
    rect(x + 44, y - 46 + i * 2, x + 54, y - 36 + i * 2, fill: rgb("#f0f0f0"), stroke: none)
    txt(x + 50, y + 136, [Beam #(i + 1)], size: 11pt, weight: "bold")
  }
  // 标尺 500 μm
  draw.line(P(380, 312), P(452, 312), stroke: st(ink, 4pt))
  txt(418, 340, [500 μm], size: 12pt)

  // ================= (b) 声波入射与共振传感器 =================
  txt(6, 388, [(b)], size: 15pt)
  txt(220, 390, [声波], size: 12pt, weight: "bold")
  // 声波弧形波前
  for r in (14, 26, 38) {
    draw.arc(P(290, 402), start: 25deg, stop: 100deg, radius: r * u, stroke: st(ink, 2pt))
  }
  // 声波入射粗箭头
  draw.line(P(268, 392), P(330, 356), stroke: st(rgb("#444444"), 5pt), mark: (end: "stealth", scale: 0.6, fill: rgb("#444444")))
  // 三角形共振膜（绿色基底 + 金色图案）
  poly(((38, 520), (290, 438), (330, 600)), fill: rgb("#1f7a4a"), stroke: st(rgb("#0e5230"), 1.2pt))
  // 金色内部共振结构（几条弯折条带）
  for i in range(6) {
    let x = 110 + i * 28
    draw.line(P(x, 512 - i * 3), P(x + 12, 486 - i * 3), P(x + 4, 520 - i * 3), P(x + 16, 548 - i * 3), stroke: st(rgb("#e8d060"), 2pt))
  }
  // 黄色网格线
  draw.line(P(80, 500), P(280, 560), stroke: st(rgb("#d0a030"), 1pt))
  draw.line(P(70, 540), P(270, 590), stroke: st(rgb("#d0a030"), 1pt))
  txt(188, 622, [基底膜谐振声学传感器], size: 11pt, weight: "bold")

  // ================= 右侧夹具照片（矢量示意） =================
  rect(352, 380, 682, 682, fill: rgb("#d8d8d8"), stroke: st(gray, 0.8pt))
  // 透明夹具框架结构
  for (x0, y0, x1, y1) in ((362, 392, 468, 510), (590, 392, 672, 520), (368, 540, 470, 664), (592, 540, 672, 664)) {
    rect(x0, y0, x1, y1, fill: rgb("#c0c0c0"), stroke: st(rgb("#888888"), 1pt), radius: 4pt)
  }
  // 绿色 PCB 与中央芯片
  rect(492, 406, 580, 610, fill: rgb("#1fa070"), stroke: st(rgb("#0e7048"), 1pt), radius: 5pt)
  rect(510, 452, 562, 556, fill: rgb("#e8e8e8"), stroke: st(rgb("#555555"), 1pt))
  // 引线排
  for i in range(9) {
    draw.line(P(502, 440 + i * 18), P(572, 440 + i * 18), stroke: st(rgb("#d0d0d0"), 1.1pt))
  }
  // 底部透镜/圆筒
  circle(536, 660, 42, fill: rgb("#b8b8b8"), stroke: st(rgb("#777777"), 1.5pt))
  circle(536, 660, 28, fill: rgb("#e0e0e0"), stroke: st(rgb("#999999"), 1pt))
  // 标尺 2 cm
  draw.line(P(356, 640), P(426, 640), stroke: st(ink, 4pt))
  txt(392, 670, [2 cm], size: 12pt)
})