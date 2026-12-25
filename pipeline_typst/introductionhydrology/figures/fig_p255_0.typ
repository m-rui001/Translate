// =====================================================================
// 图 p255_0 —— 单位圆与三角函数：r = 1，sin α，cos α
// 原图：figures/fig_p255_0.png（188 × 145 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let H = 145 / 188 * W
#let u = W / 188
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(188, 145), fill: white, stroke: none)

  let cx = 94
  let cy = 73
  let r = 47
  // 坐标轴
  draw.line(P(1, cy), P(187, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(cx, 1), P(cx, 144), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.6))
  // 单位圆
  draw.circle(P(cx, cy), radius: r * u, stroke: 0.75pt)

  // 半径（与 x 轴成 35°）
  let ang = 35deg
  let ex = cx + r * calc.cos(ang)
  let ey = cy - r * calc.sin(ang)
  draw.line(P(cx, cy), P(ex, ey), stroke: 0.8pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // 水平、竖直虚线投影
  draw.line(P(cx, ey), P(ex, ey), stroke: 0.65pt, dash: "dashed")
  draw.line(P(ex, ey), P(ex, cy), stroke: 0.65pt, dash: "dashed")
  // α 角弧
  draw.arc(P(cx, cy), start: 0deg, stop: 35deg, radius: 18 * u, stroke: 0.65pt)

  // 文字
  draw.content(P(68, 39), text(size: 7pt)[正弦α], anchor: "center")
  draw.content(P(102, 52), text(size: 7pt)[#emph[r] = 1], anchor: "center")
  draw.content(P(113, 65), text(size: 7pt)[α], anchor: "center")
  draw.content(P(137, 88), text(size: 7pt)[余弦α], anchor: "center")
})
