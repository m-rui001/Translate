// 图 1.17 最小二乘解背后的几何直观（d=1 与 d=2 两个子图）
#set page(width: 15cm, height: 5.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1102
#let Hpx = 413
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let c-blue = rgb("#2f4bb5")

  // ---------------- (a) d = 1 ----------------
  arr(12, 300, 305, 300, color: ink, thick: 1.0pt, scale: 0.28)
  lbl(305, 278, [$a_1$], size: 13pt)
  // 从原点到 b 的斜线
  arr(12, 300, 207, 80, color: ink, thick: 0.9pt, scale: 0.28)
  lbl(218, 62, [$b$], size: 14pt)
  // b 到列空间的正交距离
  seg(210, 78, 210, 300, color: c-blue, thick: 2.2pt)
  lbl(260, 172, [距离], size: 12pt, fill: c-blue, anchor: "west")
  // 直角标记
  poly(((210, 300), (228, 300), (228, 282)), fill: none, stroke-color: ink, thick: 1.0pt, close: false)
  lbl(202, 325, [$a_1 x^*$], size: 13pt)
  lbl(150, 372, [(a) $d = 1$], size: 13pt)

  // ---------------- (b) d = 2 ----------------
  // 列空间 range(A) 平行四边形（灰色填充）
  poly(((388, 290), (540, 75), (1100, 75), (948, 290)), fill: rgb("#c9c9c9"), stroke-color: ink, thick: 1.1pt)
  // 原点与基向量
  circ(590, 235, 3.2, fill: ink, stroke-color: ink, thick: 0.4pt)
  arr(590, 235, 880, 235, color: ink, thick: 1.0pt, scale: 0.3)
  arr(590, 235, 512, 132, color: ink, thick: 1.0pt, scale: 0.3)
  lbl(905, 232, [$a_1$], size: 13pt, anchor: "west")
  lbl(498, 102, [$a_2$], size: 13pt)
  lbl(430, 252, [$"range"(A)$], size: 12pt, anchor: "west")
  // 从原点到 b 的斜线
  arr(590, 235, 746, 22, color: ink, thick: 0.9pt, scale: 0.28)
  lbl(758, 30, [$b$], size: 14pt, anchor: "west")
  // 垂线 b → Ax*（蓝色）
  seg(748, 22, 748, 158, color: c-blue, thick: 2.2pt)
  // 垂足 Ax*
  circ(748, 158, 3.0, fill: ink, stroke-color: ink, thick: 0.4pt)
  lbl(770, 178, [$A x^*$], size: 13pt, anchor: "west")
  // 直角标记
  poly(((748, 158), (768, 158), (768, 138)), fill: none, stroke-color: ink, thick: 1.0pt, close: false)
  lbl(780, 112, [距离], size: 12pt, fill: c-blue, anchor: "west")
  lbl(700, 372, [(b) $d = 2$], size: 13pt)
})
