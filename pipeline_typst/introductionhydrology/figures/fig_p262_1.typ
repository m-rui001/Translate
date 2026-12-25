// =====================================================================
// 图 p262_1 —— 黎曼和：y = x² 在 [0, 2] 上的矩形逼近（右端点取样）
// 原图：figures/fig_p262_1.png（375 × 314 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let H = 314 / 375 * W
#let u = W / 375
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(375, 314), fill: white, stroke: none)
  let cx = 192
  let cy = 268
  let s = 58

  // 坐标轴
  draw.line(P(18, cy), P(366, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, 308), P(cx, 6), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // 刻度：x 为 -2,-1,0,1,2；y 为 1..4
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx + k * s, cy - 3), P(cx + k * s, cy + 3), stroke: 0.5pt)
    draw.content(P(cx + k * s, cy + 11), text(size: 6pt)[#k], anchor: "center")
  }
  for k in (1, 2, 3, 4) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 9, cy - k * s), text(size: 6pt)[#k], anchor: "center")
  }
  draw.content(P(cx - 8, cy + 10), text(size: 6pt)[0], anchor: "center")

  // 矩形条（10 等分，右端点高度 (x_i)²），灰度由浅到深
  let n = 10
  let dx = 2 / n
  for i in range(n) {
    let x0 = i * dx
    let x1 = (i + 1) * dx
    let h = x1 * x1
    let g = 0.92 - 0.045 * i
    draw.rect(P(cx + x0 * s, cy), P(cx + x1 * s, cy - h * s),
      fill: rgb(int(g * 255), int(g * 255), int(g * 255)), stroke: 0.6pt)
  }

  // 抛物线 y = x²（x 从 -2 到 2）
  let pts = ()
  for i in range(121) {
    let x = -2 + 4 * i / 120
    pts.push(P(cx + x * s, cy - x * x * s))
  }
  draw.line(..pts, stroke: 0.85pt)

  // 增量 dx 标注（x≈1.55，底部的水平双箭头）
  draw.line(P(cx + 1.4 * s, cy + 20), P(cx + 1.8 * s, cy + 20), stroke: 0.6pt,
    mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.content(P(cx + 1.6 * s, cy + 31), text(size: 7pt, style: "italic")[dx], anchor: "center")

  // 函数标注
  draw.content(P(cx + 1.1 * s, cy - 1.55 * s), text(size: 7.5pt)[#emph[y] = #emph[x]²], anchor: "center")
})
