// =====================================================================
// 图 4.7 —— 布尔超立方体 {0,1}^{log n} 与扩展超立方体 F^{log n}
// 红框为扩展超立方体，蓝框为布尔超立方体，紫色虚线为挑战线 ℓ
// 原图：figures/fig4.7.png（996×426）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 996
#let H = 426
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, circle, txt) = (k.P, k.rect, k.ln, k.arr, k.circle, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

#let purple = rgb("#6a1b8f")
#let redc = rgb("#e02020")
#let bluec = rgb("#1f3fd0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框（扩展超立方体）与内框（布尔超立方体）
  rect(190, 155, 505, 390, stroke: st(redc, 1.8pt))
  rect(195, 205, 355, 355, stroke: st(bluec, 2.2pt))

  // 布尔超立方体中的采样点（原图散点位置）
  let pts = (
    (208, 212), (238, 222), (272, 235), (330, 228), (318, 250),
    (235, 250), (262, 252), (330, 272), (300, 282), (270, 280),
    (250, 292), (225, 300), (318, 315), (290, 320), (245, 310),
    (215, 332), (238, 338), (330, 345), (300, 350), (275, 350),
    (260, 330), (345, 300),
  )
  for (x, y) in pts { circle(x, y, 3.2, fill: ink, stroke: none) }

  // 挑战线（紫色虚线）
  ln((360, 125), (435, 385), stroke: st(purple, 1.8pt, dash: "dashed"))
  // 线上三点 b、ℓ(r*)、c
  circle(360, 160, 3.5, fill: ink, stroke: none)
  txt(378, 158, [$b$], size: 12pt)
  circle(393, 247, 4, fill: redc, stroke: none)
  txt(430, 242, [$ell(r^*)$], size: 12pt)
  circle(405, 330, 3.5, fill: ink, stroke: none)
  txt(422, 330, [$c$], size: 12pt)

  // 标签
  txt(255, 190, [$w$], size: 12pt)
  txt(365, 120, [$tilde(w)$], size: 12pt)
  txt(600, 135, [挑战线 $ell$], size: 12pt, fill: purple)
  txt(590, 230, [布尔超立方体], size: 12pt)
  txt(625, 262, [$ {0,1}^(log n) $], size: 12pt)
  txt(640, 325, [“扩展超立方体”], size: 12pt)
  txt(640, 365, [$ bb(F)^(log n) $], size: 12pt)

  // 指示箭头
  arr((545, 140), (378, 188), t: 1.3pt, scale: 0.5)
  arr((545, 248), (270, 332), t: 1.3pt, scale: 0.5)
  arr((545, 305), (495, 285), t: 1.3pt, scale: 0.5)
})
