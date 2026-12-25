// =====================================================================
// 图 5.9 —— 杆中弯曲波频散关系：实根曲线与虚根/复根分支
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_9.png（594×408 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 594
#let Hp = 408
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let x0 = 12
#let y0 = 203
#let dx = 80.4
#let dy = 79
#let D(k, v) = P(x0 + k * dx, y0 - v * dy)
#let grey = luma(155)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 6), P(x0, 402), stroke: 0.6pt + grey)
  draw.line(P(10, y0), P(572, y0), stroke: 0.6pt + grey)
  draw.line(P(572, y0), P(561, y0 - 4), stroke: 0.6pt + grey)
  draw.line(P(572, y0), P(561, y0 + 4), stroke: 0.6pt + grey)

  // 横轴刻度 0..7
  for i in range(0, 8) {
    let x = x0 + i * dx
    draw.line(P(x, y0 - 5), P(x, y0 + 5), stroke: 0.5pt + grey)
    if i > 0 {
      draw.content(P(x, y0 + 18), text(size: 8pt)[#i], anchor: "center")
    }
  }
  draw.content(P(x0 - 4, y0 + 18), text(size: 8pt)[0], anchor: "center")
  for i in range(-2, 3) {
    let y = y0 - i * dy
    draw.line(P(x0 - 5, y), P(x0 + 5, y), stroke: 0.5pt + grey)
  }
  draw.content(P(588, y0 - 26), text(size: 9pt)[$x = k_i L$], anchor: "end")

  // 上下对称的主曲线（实线）
  let vf(k) = 1.38 * (1 - calc.exp(-1.2 * k))
  let n = 140
  for s in (1, -1) {
    for i in range(0, n) {
      let k1 = 7.2 * i / n
      let k2 = 7.2 * (i + 1) / n
      draw.line(D(k1, s * vf(k1)), D(k2, s * vf(k2)), stroke: 0.9pt)
    }
  }

  // 三条虚根分支（虚线）
  for (kc, sl) in ((0.0, 0.80), (2.85, 0.90), (6.05, 0.85)) {
    let k_top = kc + sl * 1.38
    let k_bot = kc - sl * 1.38
    draw.line(
      D(k_top, 1.38), D(k_bot, -1.38),
      stroke: (paint: black, thickness: 0.8pt, dash: (5pt, 4pt)),
    )
  }
})
