// =====================================================================
// 图 4.3 —— 杆件的拉伸变形（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_3.png（544×405 px）
//
// 杆件截面高 h，原长 l，受拉后伸长 Δl（内部虚线表示原始长度），
// 变形后长度标为 l-Δl（按原图文字照录）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 544
#let H = 405
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 3pt)
#let thin = stroke(paint: ink, thickness: 1.4pt)
#let dash = (paint: ink, thickness: 1.4pt, dash: (5pt, 4pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 杆件矩形（粗细线） ----------
  draw.line(P(224, 88), P(525, 88), P(525, 310), P(224, 310), close: true, stroke: st)
  // 原始长度虚线（内部两条竖线）
  draw.line(P(267, 90), P(267, 308), stroke: dash)
  draw.line(P(490, 90), P(490, 308), stroke: dash)

  // ---------- 上方长度 l ----------
  draw.line(P(224, 8), P(224, 42), stroke: thin)
  draw.line(P(525, 8), P(525, 42), stroke: thin)
  draw.line(P(228, 28), P(366, 28), stroke: thin, mark: (start: "stealth", scale: 0.85))
  draw.line(P(438, 28), P(521, 28), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(402, 28), text(size: 13pt, fill: ink, style: "italic", font: "Times New Roman")[l], anchor: "center")

  // ---------- 左侧高度 h ----------
  draw.line(P(2, 90), P(224, 90), stroke: thin)
  draw.line(P(2, 304), P(224, 304), stroke: thin)
  draw.line(P(24, 94), P(24, 300), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.85))
  draw.content(P(6, 196), text(size: 14pt, fill: ink, style: "italic", font: "Times New Roman")[h], anchor: "center")

  // ---------- 下方 l-Δl ----------
  draw.line(P(267, 345), P(267, 390), stroke: thin)
  draw.line(P(490, 345), P(490, 390), stroke: thin)
  draw.line(P(272, 372), P(340, 372), stroke: thin, mark: (start: "stealth", scale: 0.85))
  draw.line(P(418, 372), P(486, 372), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(378, 372), text(size: 11.5pt, fill: ink, font: "Times New Roman")[l − Δl], anchor: "center")
})
