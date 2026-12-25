// =====================================================================
// 图 9.10 —— 半径为 R 的圆管/球腔截面及热边界层厚度 δκ
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_10.png（544×574 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 574
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  let cx = 290
  let cy = 260
  let R = 200
  // 外圆（粗线）与内圆（虚线，半径 R-δ）
  draw.circle(P(cx, cy), radius: R * u, stroke: 3.2pt + ink, fill: white)
  draw.circle(P(cx, cy), radius: (R - 18) * u, stroke: (paint: ink, thickness: 1.6pt, dash: (8pt, 5pt)), fill: none)

  // δκ 标注与两个指示箭头（指向环形间隙）
  draw.content(P(40, 104), text(size: 17pt)[$delta_kappa$], anchor: "center")
  // 外箭头（从上左指向外圆）
  draw.line(P(84, 96), P(124, 118), stroke: 1.4pt + ink)
  draw.line(P(124, 118), P(108, 118), stroke: 1.4pt + ink)
  draw.line(P(124, 118), P(116, 132), stroke: 1.4pt + ink)
  // 内箭头（从内侧指向内虚线圆）
  draw.line(P(168, 168), P(132, 140), stroke: 1.4pt + ink)
  draw.line(P(132, 140), P(148, 138), stroke: 1.4pt + ink)
  draw.line(P(132, 140), P(138, 154), stroke: 1.4pt + ink)

  // 2R 尺寸标注（底部，跨越外径）
  draw.line(P(cx - R, 484), P(cx - R, 560), stroke: 0.9pt + ink)
  draw.line(P(cx + R, 484), P(cx + R, 560), stroke: 0.9pt + ink)
  draw.line(P(cx - R, 522), P(cx - 70, 522), stroke: 0.9pt + ink)
  draw.line(P(cx + 70, 522), P(cx + R, 522), stroke: 0.9pt + ink)
  draw.line(P(cx - R, 522), P(cx - R + 26, 506), stroke: 0.9pt + ink)
  draw.line(P(cx - R, 522), P(cx - R + 26, 538), stroke: 0.9pt + ink)
  draw.line(P(cx + R, 522), P(cx + R - 26, 506), stroke: 0.9pt + ink)
  draw.line(P(cx + R, 522), P(cx + R - 26, 538), stroke: 0.9pt + ink)
  draw.content(P(cx, 518), text(size: 18pt)[$2 R$], anchor: "center")
})
