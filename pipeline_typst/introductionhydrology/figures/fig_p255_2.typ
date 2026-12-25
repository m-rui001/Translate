// =====================================================================
// 图 p255_2 —— 正切函数图像：y = tan x
// 原图：figures/fig_p255_2.png（248 × 183 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 183 / 248 * W
#let u = W / 248
#let P(x, y) = (x * u, -y * u)
#let pi = calc.pi

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(248, 183), fill: white, stroke: none)
  let cx = 124
  let cy = 92
  let s = 32

  // 坐标轴
  draw.line(P(10, cy), P(244, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, 178), P(cx, 6), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // 刻度
  for k in (-4, -3, -2, -1, 1, 2, 3, 4) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 8, cy - k * s), text(size: 5.5pt)[#k], anchor: "center")
  }
  draw.content(P(cx - pi * s, cy + 11), text(size: 6pt)[−π], anchor: "center")
  draw.content(P(cx + pi * s, cy + 11), text(size: 6pt)[π], anchor: "center")
  draw.content(P(cx - 7, cy + 9), text(size: 6pt)[0], anchor: "center")

  // 三支正切曲线（在渐近线 ±π/2 附近截断）
  let branches = ((-2.85, -pi / 2 - 0.07), (-pi / 2 + 0.07, pi / 2 - 0.07), (pi / 2 + 0.07, 2.85))
  for (x0, x1) in branches {
    let pts = ()
    for i in range(61) {
      let x = x0 + (x1 - x0) * i / 60
      let y = calc.tan(x)
      y = calc.min(calc.max(y, -4.4), 4.4)
      pts.push(P(cx + x * s, cy - y * s))
    }
    draw.line(..pts, stroke: 0.8pt)
  }
  // 函数标注
  draw.content(P(cx + 1.75 * s, cy - 2.4 * s), text(size: 7pt)[#emph[y] = tan #emph[x]], anchor: "center")
})
