// =====================================================================
// p034_0 —— 农场现金收入变化折线图（1995–2016）
// 原图：p034_0.jpg（973×509）
// 内容：纵轴 Farm Cash Income ($) 0–280000（每 40000 一格），
//       横轴年份标注 1995–2015（每两年一个标签），蓝色折线。
// 说明：坐标按原图像素量取，折线顶点由原图蓝色像素逐点追踪得到。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 973
#let H = 509
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let axis-col = rgb("#8a8a8a")
#let line-col = rgb("#1f6fd0")

// 像素坐标：y 轴 0 在 y=437，280000 在 y=35；x 轴起点 x=285，终点 x=906
#let Y(v) = 437 - v * 402 / 280000

// 折线顶点（像素坐标，由原图追踪）
#let pts = (
  (298, 230), (328, 238), (358, 296), (376, 318), (390, 316),
  (412, 296), (430, 261), (452, 165), (468, 144), (479, 153),
  (500, 216), (527, 226), (552, 255), (579, 286), (605, 340),
  (616, 355), (626, 338), (640, 278), (662, 268), (682, 275),
  (697, 285), (710, 240), (724, 154), (735, 146), (750, 178),
  (779, 207), (800, 182), (812, 168), (832, 132), (862, 130),
  (880, 92), (893, 60),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(285, 437), P(910, 437), stroke: st(axis-col, 0.7pt))
  draw.line(P(285, 437), P(285, 34), stroke: st(axis-col, 0.7pt))

  // y 轴刻度：0, 40000, …, 280000
  for i in range(0, 8) {
    let v = i * 40000
    let y = Y(v)
    draw.line(P(275, y), P(285, y), stroke: st(axis-col, 0.7pt))
    txt(268, y, (if v == 0 {[0]} else {str(v)}), size: 9.5pt, anchor: "east")
  }
  // x 轴刻度：逐年短刻度（共 23 个）
  for i in range(0, 23) {
    let x = 286 + i * 28.2
    draw.line(P(x, 437), P(x, 443), stroke: st(axis-col, 0.7pt))
  }
  // 年份标签（仅偶数年：1995–2015）
  for i in range(0, 11) {
    let yr = 1995 + i * 2
    txt(300 + i * 61.4, 460, str(yr), size: 9.5pt)
  }
  // y 轴标题（两行，水平排布于左侧，与原图一致）
  txt(95, 228, weight: "bold")[农场现金]
  txt(95, 248, weight: "bold")[收入（\$）]

  // ---------------- 折线 ----------------
  pl(pts, stroke: st(line-col, 1.7pt))
})
