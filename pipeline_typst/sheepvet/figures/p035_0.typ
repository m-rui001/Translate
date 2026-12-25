// =====================================================================
// p035_0 —— 能源成本（EMI）年度变化折线图（1988–2017）
// 原图：p035_0.jpg（974×542）
// 内容：纵轴 EMI (c/kg clean) 0–2000（每 400 一格），横轴 Year，
//       标注 1988–2018（每 5 年一个标签），蓝色折线。
// 说明：坐标按原图像素量取，折线顶点由原图蓝色像素追踪得到。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 974
#let H = 542
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let axis-col = rgb("#8a8a8a")
#let line-col = rgb("#1f6fd0")

// y 轴：0 在 y=436，2000 在 y=45
#let Y(v) = 436 - v * 391 / 2000

// 折线顶点（像素坐标，由原图追踪）
#let pts = (
  (235, 232), (259, 234), (280, 258), (303, 304), (324, 324),
  (346, 341), (362, 338), (368, 333), (389, 292), (401, 306),
  (412, 318), (433, 318), (454, 308), (477, 332), (498, 316),
  (520, 290), (539, 278), (562, 235), (575, 250), (589, 281),
  (605, 291), (627, 297), (650, 273), (672, 257), (694, 282),
  (710, 278), (721, 263), (739, 207), (750, 215), (760, 224),
  (783, 228), (804, 230), (824, 204), (846, 184), (858, 163),
  (871, 136),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(235, 436), P(910, 436), stroke: st(axis-col, 0.7pt))
  draw.line(P(235, 436), P(235, 44), stroke: st(axis-col, 0.7pt))

  // y 轴刻度：0, 400, …, 2000
  for i in range(0, 6) {
    let v = i * 400
    let y = Y(v)
    draw.line(P(225, y), P(235, y), stroke: st(axis-col, 0.7pt))
    txt(218, y, (if v == 0 {[0]} else {str(v)}), size: 9.5pt, anchor: "east")
  }
  // x 轴刻度：每年短刻度（1988–2018）
  for i in range(0, 31) {
    let x = 235 + i * 21.9
    draw.line(P(x, 436), P(x, 442), stroke: st(axis-col, 0.7pt))
  }
  // 年份标签：1988, 1993, …, 2018
  for i in range(0, 7) {
    txt(240 + i * 109.5, 462, str(1988 + i * 5), size: 9.5pt)
  }
  // 轴标题
  txt(565, 505, [年份], size: 10pt)
  // y 轴标题（两行水平排布，与原图一致）
  txt(95, 236, weight: "bold")[EMI（美分/千克]
  txt(95, 256, weight: "bold")[净毛）]

  // ---------------- 折线 ----------------
  pl(pts, stroke: st(line-col, 1.7pt))
})
