// =====================================================================
// 图 p257_0 —— 对数函数图像：y = ln x
// 原图：figures/fig_p257_0.png（301 × 246 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.5
#let H = 246 / 301 * W
#let u = W / 301
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(301, 246), fill: white, stroke: none)
  let cx = 108
  let cy = 128
  let s = 38

  // 坐标轴
  draw.line(P(10, cy), P(294, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, 240), P(cx, 5), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // 刻度与数字
  for k in (-1, 1, 2, 3, 4) {
    draw.line(P(cx + k * s, cy - 3), P(cx + k * s, cy + 3), stroke: 0.5pt)
  }
  for k in (-1, 0, 1, 2, 3) {
    draw.content(P(cx + k * s, cy + 11), text(size: 6pt)[#k], anchor: "center")
  }
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 9, cy - k * s), text(size: 6pt)[#k], anchor: "center")
  }

  // y = ln x（x 从 e^-2.7 ≈ 0.067 到 4.6，截断 y≤2.7）
  let pts = ()
  for i in range(121) {
    let x = calc.exp(-2.7) + (4.55 - calc.exp(-2.7)) * i / 120
    let y = calc.ln(x)
    pts.push(P(cx + x * s, cy - y * s))
  }
  draw.line(..pts, stroke: 0.8pt)

  // 函数标注
  draw.content(P(cx + 2.7 * s, cy - 1.1 * s), text(size: 7.5pt)[#emph[y] = ln #emph[x]], anchor: "center")
})
