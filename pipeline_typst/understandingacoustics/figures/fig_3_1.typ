// =====================================================================
// 图 3.1 —— 弦微元的受力与几何（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_1.png（668×467 px）
//
// 粗线为弦上一小段（x 到 x+dx），两端张力 T 沿切线方向；标注倾角 θ(x)、
// θ(x+dx)、纵向段 dx、横向落差 dy 以及节点处的横向受力 F_y(x)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 668
#let H = 467
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)
#let dash = (paint: ink, thickness: 1.0pt, dash: (2.4pt, 2.2pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(20, 452), P(20, 14), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.line(P(20, 452), P(660, 452), stroke: st, mark: (end: "stealth", scale: 0.8))

  // ---------- 辅助虚线 ----------
  draw.line(P(20, 190), P(410, 190), stroke: dash)   // 左端水平线
  draw.line(P(20, 65), P(540, 65), stroke: dash)     // 右端水平线
  draw.line(P(225, 14), P(225, 452), stroke: (paint: ink, thickness: 0.9pt, dash: (1.5pt, 2.5pt)))
  draw.line(P(388, 14), P(388, 452), stroke: (paint: ink, thickness: 0.9pt, dash: (1.5pt, 2.5pt)))

  // ---------- 弦微元（粗线） ----------
  draw.line(P(225, 190), P(388, 87), stroke: stroke(paint: ink, thickness: 4.5pt))

  // ---------- 两端张力（虚线延长 + 箭头） ----------
  // 左下 T
  draw.line(P(225, 190), P(78, 308), stroke: (paint: ink, thickness: 1.6pt, dash: (5pt, 3pt)), mark: (end: "stealth", scale: 1.0))
  draw.content(P(72, 334), text(size: 10pt, fill: ink, $T$), anchor: "center")
  // 右上 T
  draw.line(P(388, 87), P(522, 18), stroke: (paint: ink, thickness: 1.6pt, dash: (5pt, 3pt)), mark: (end: "stealth", scale: 1.0))
  draw.content(P(528, 22), text(size: 10pt, fill: ink, $T$), anchor: "center")

  // ---------- 角度标注 ----------
  draw.content(P(160, 212), text(size: 10pt, fill: ink, $theta (x)$), anchor: "center")
  draw.content(P(538, 62), text(size: 10pt, fill: ink, $theta (x + d x)$), anchor: "center")

  // ---------- dy ----------
  draw.line(P(430, 74), P(430, 112), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.line(P(430, 150), P(430, 186), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(432, 132), text(size: 10pt, fill: ink, $d y$), anchor: "center")

  // ---------- dx ----------
  draw.line(P(308, 245), P(248, 245), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.line(P(308, 245), P(372, 245), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(340, 245), text(size: 10pt, fill: ink, $d x$), anchor: "center")

  // ---------- F_y(x) ----------
  draw.line(P(238, 192), P(238, 300), stroke: stroke(paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.9))
  draw.content(P(240, 322), text(size: 10pt, fill: ink, $F_y (x)$), anchor: "center")
})
