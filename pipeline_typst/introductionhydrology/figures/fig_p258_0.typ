// =====================================================================
// 图 p258_0 —— 导数的几何意义：曲线切线与增量 Δx、Δf(x)
// 原图：figures/fig_p258_0.png（324 × 238 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 238 / 324 * W
#let u = W / 324
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(324, 238), fill: white, stroke: none)
  let cx = 188
  let cy = 160
  let s = 36

  // 坐标轴
  draw.line(P(44, cy), P(318, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, 226), P(cx, 6), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // x 轴刻度 -1,1,2,3；y 轴刻度 -1,1,2,3
  for k in (-1, 1, 2, 3) {
    draw.line(P(cx + k * s, cy - 3), P(cx + k * s, cy + 3), stroke: 0.5pt)
    draw.content(P(cx + k * s, cy + 11), text(size: 6pt)[#k], anchor: "center")
  }
  for k in (-1, 1, 2, 3) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 9, cy - k * s), text(size: 6pt)[#k], anchor: "center")
  }

  // 抛物线 y = x²（x 从 -1.05 到 2.55，截断 y≤3.2）
  let pts = ()
  for i in range(121) {
    let x = -1.05 + 2.95 * i / 120
    let y = x * x
    if y <= 3.55 { pts.push(P(cx + x * s, cy - y * s)) }
  }
  draw.line(..pts, stroke: 0.8pt)

  // 红色切线（近似经过 (0.3, -1.0) 与 (2.6, 2.7) 的直线）
  let red = rgb("#c0392b")
  draw.line(P(cx + 0.30 * s, cy + 1.02 * s), P(cx + 2.62 * s, cy - 2.72 * s), stroke: 0.8pt + red)

  // 增量 Δx 的虚线竖线（x = 2.25 附近）
  let x0 = 2.18
  draw.line(P(cx + x0 * s, cy - 2.5 * s), P(cx + x0 * s, cy), stroke: 0.6pt + red, dash: "dashed")

  // 标注
  draw.content(P(cx + 2.42 * s, cy - 1.15 * s), text(size: 7.5pt)[Δ#emph[x]], anchor: "center")
  draw.content(P(cx + 2.05 * s, cy - 0.15 * s), text(size: 7pt, style: "italic")[Δf(x)], anchor: "center")
  draw.content(P(cx + 1.15 * s, cy - 2.1 * s), text(size: 7.5pt)[#emph[y] = #emph[x]²], anchor: "center")
})
