// =====================================================================
// 图 6.11 —— 圆形与矩形房间模态数对比（散点与线性拟合）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_11.png（665×521 px）
// 数据点按原图位置量取；拟合 N_circ(f)/f = 1.280 f − 0.505，R² = 0.977
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 665
#let Hp = 521
#let Wc = 12.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)
#let x0 = 58
#let y0 = 455
#let sx = 108
#let sy = 63
#let X(v) = x0 + v * sx
#let Y(v) = y0 - v * sy

#let diamond(x, y, r: 5.5) = {
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 10), P(x0, 500), stroke: 0.7pt + ink)
  draw.line(P(8, y0), P(660, y0), stroke: 0.7pt + ink)
  // x 刻度 0..5
  for i in range(0, 6) {
    draw.line(P(X(i), y0 - 5), P(X(i), y0 + 5), stroke: 0.6pt + ink)
    draw.content(P(X(i), y0 + 18), text(size: 10pt)[#i], anchor: "center")
  }
  // y 刻度（无数字）0..7
  for j in range(0, 8) {
    draw.line(P(x0 - 5, Y(j)), P(x0 + 5, Y(j)), stroke: 0.6pt + ink)
  }
  draw.content(P(520, y0 + 46), text(size: 10pt)[$f = f_"inc" \/ f_c$], anchor: "center")
  draw.content(P(18, 230), text(size: 10pt, rotate(-90deg)[$N_"circ"(f) \/ f$]), anchor: "center")

  // 散点（按原图量取）
  let pts = (
    (0.45, 0.05), (0.95, 0.70), (1.35, 1.15), (1.50, 1.38), (1.72, 1.58),
    (1.82, 1.70), (2.02, 1.88), (2.10, 2.00), (2.22, 2.12), (2.30, 2.25),
    (2.55, 2.50), (2.65, 2.62), (2.78, 2.75), (2.90, 2.92), (3.05, 3.08),
    (3.15, 3.20), (3.25, 3.34), (3.45, 3.52), (3.55, 3.62), (3.68, 3.80),
    (3.80, 3.95), (3.92, 4.08), (4.05, 4.20), (4.15, 4.38), (4.28, 4.50),
    (4.42, 4.70), (4.52, 4.88), (4.62, 5.00), (4.72, 5.18), (4.82, 5.22),
    (4.90, 5.35),
  )
  for (px, py) in pts {
    diamond(X(px), Y(py))
  }

  // 拟合直线 y = 1.280 x - 0.505
  draw.line(P(X(0.0), Y(-0.505)), P(X(5.0), Y(1.280 * 5.0 - 0.505)), stroke: 1.0pt + ink)

  // 公式标注
  draw.content(P(236, 150), text(size: 11pt)[$N_"circ"(f) \/ f = 1.280 thin f - 0.505$], anchor: "west")
  draw.content(P(268, 186), text(size: 11pt)[$R^2 = 0.977$], anchor: "west")
})
