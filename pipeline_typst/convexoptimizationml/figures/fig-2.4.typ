// 图 2.4 集合 S 包含 (0, p*) 以及任意满足 t' ≥ p* 的 (0, t')
#set page(width: 12.4cm, height: 5.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 832
#let Hpx = 392
#let u = 12.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cBlue = rgb("#2e7ed6")

  // 坐标轴
  arr(228, 320, 228, 28, color: cBlue, thick: 2.0pt)
  lbl(270, 30, [$t$], size: 17pt)
  arr(228, 320, 795, 320, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(802, 322, [$v$], size: 17pt)

  // 最优值点 (0, p*)
  circ(228, 190, 5, fill: purple, stroke-color: purple, thick: 1pt)
  lbl(195, 222, [$p^*$], size: 17pt)
})
