// =====================================================================
// p071_0 —— 羊毛纤维沿长度方向直径变化的三种类型示意
// 原图：p071_0.jpg（905×595）
// 内容：Tip（梢部，左）到 Base（根部，右）三种纤维轮廓：
//       A 型：均匀 20 µm；B 型：23–16–23 µm（中部细，红色箭头标注）；
//       C 型：22–17–22 µm（中部细，红色箭头标注）。
// 说明：灰色带为矢量示意轮廓（按原图像素位置近似），文字/箭头位置一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 905
#let H = 595
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let fib = rgb("#b8c0c4")       // 纤维灰色
#let arrow-col = rgb("#e00000")

// 带圆角的折叠（多边形）填充
#let band(pts, fill: fib) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: none, close: true)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部方向标注 ----------------
  txt(138, 34, [毛尖], size: 18pt)
  txt(805, 34, [毛根], size: 18pt)

  // ---------------- A 型：均匀 20 µm ----------------
  rect(140, 100, 845, 130, fill: fib, stroke: none, radius: 8pt)
  txt(83, 123, [A], size: 18pt)
  txt(215, 114, [20µm], size: 18pt)
  txt(510, 114, [20µm], size: 18pt)
  txt(790, 114, [20µm], size: 18pt)

  // ---------------- B 型：中部变细（16 µm） ----------------
  // 轮廓：两端厚（约 38px）、中部薄（约 26px）
  band(((148, 252), (300, 258), (480, 276), (650, 274), (838, 268), (838, 300), (650, 300), (480, 303), (300, 292), (148, 288)))
  // 两端圆头
  circle(148, 270, 18, fill: fib, stroke: none)
  circle(838, 284, 16, fill: fib, stroke: none)
  txt(60, 285, [B], size: 18pt)
  txt(210, 275, [23µm], size: 18pt)
  txt(510, 285, [16µm], size: 18pt)
  txt(790, 283, [23µm], size: 18pt)
  // 红色向上箭头，指向中部变细处
  draw.line(P(465, 390), P(465, 315), stroke: st(arrow-col, 2.6pt), mark: (end: "stealth", scale: 1.4, fill: arrow-col))

  // ---------------- C 型：中部变细（17 µm） ----------------
  band(((155, 425), (300, 438), (490, 434), (700, 430), (840, 422), (840, 460), (700, 462), (490, 450), (300, 466), (155, 472)))
  circle(155, 448, 23, fill: fib, stroke: none)
  circle(840, 441, 19, fill: fib, stroke: none)
  txt(60, 448, [C], size: 18pt)
  txt(200, 448, [22µm], size: 18pt)
  txt(345, 450, [17µm], size: 18pt)
  txt(790, 440, [22µm], size: 18pt)
  // 红色向上箭头，指向中部变细处
  draw.line(P(330, 572), P(330, 468), stroke: st(arrow-col, 2.6pt), mark: (end: "stealth", scale: 1.4, fill: arrow-col))
})
