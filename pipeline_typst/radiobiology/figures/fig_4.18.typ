// =====================================================================
// 图 4.17 —— 单靶单次击中模型的指数存活曲线（Ln(S/S0) 对剂量）
// 原图：pipeline_typst/radiobiology/figures/fig_4.17.png（617×371 px）
// 纵轴 Ln(S/S0)，横轴 Dose (Gy)，蓝色直线斜率为负（无肩区）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 371 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 70, 150)

#context canvas({
  draw.rect(P(0, 0), P(617, 371), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(68, 330), P(68, 18), stroke: 2pt + black)
  draw.line(P(68, 18), P(61, 32), stroke: 2pt + black)
  draw.line(P(68, 18), P(75, 32), stroke: 2pt + black)
  draw.line(P(68, 330), P(610, 330), stroke: 2pt + black)
  draw.line(P(610, 330), P(596, 323), stroke: 2pt + black)
  draw.line(P(610, 330), P(596, 337), stroke: 2pt + black)

  // ---------- 回归直线（蓝色） ----------
  draw.line(P(88, 82), P(540, 332), stroke: 2.4pt + c-blue)

  // ---------- 轴标签 ----------
  draw.content(P(30, 172), rotate(-90deg, reflow: true, text(size: 13pt)[Ln(S/S0)]), anchor: "center")
  draw.content(P(330, 355), text(size: 13pt)[剂量 (Gy)], anchor: "center")
})
