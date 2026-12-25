// =====================================================================
// 图 6.6 —— 葡萄糖进入糖原/淀粉合成支路（己糖激酶与磷酸葡萄糖变位酶）
// 原图：figures/fig_6.6.png（1063×483）
// D-glucose → G-6-P（己糖激酶，消耗 ATP）⇌ G-1-P（磷酸葡萄糖变位酶）；
// G-1-P 与糖原/淀粉之间可逆转化（进食/白天合成，餐间/夜间分解）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1063
#let H = 483
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, curve, txt, u) = (k.P, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.84pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let blue = rgb("#1a2ae0")
#let red = rgb("#e01010")
#let green = rgb("#1a8a1a")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(105, 28, [1.], size: 9.95pt, weight: "bold", fill: brown)
  txt(240, 28, [D-葡萄糖], size: 9.95pt, weight: "bold")

  // 左侧：葡萄糖 → G-6-P
  txt(112, 130, [偶联\反应], size: 7.46pt, weight: "bold", style: "italic", fill: blue)
  txt(120, 205, [己糖激酶], size: 7.81pt, weight: "bold", fill: purple)
  txt(380, 118, [ATP], size: 7.81pt, weight: "bold", fill: red)
  txt(480, 190, [ΔG#sub[0]=−4 Kcal/mole], size: 7.46pt, weight: "bold")
  txt(390, 265, [ADP], size: 7.81pt, weight: "bold")

  // 主竖箭头：D-glucose → G-6-P
  arr((260, 78), (260, 385), t: 3pt, scale: 0.75)
  // 偶联弧箭头：ATP → ADP
  poly(((330, 122), (280, 120), (245, 155), (240, 230), (255, 285), (290, 310)),
       stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.6, fill: ink))

  // 中间：G-6-P ⇌ G-1-P
  txt(245, 402, [G-6-P], size: 9.59pt, weight: "bold")
  txt(740, 402, [G-1-P], size: 9.59pt, weight: "bold")
  ln((320, 388), (715, 388), stroke: st(ink, 2.4pt),
     mark: (end: "stealth", scale: 0.6, fill: ink))
  ln((712, 406), (322, 406), stroke: st(ink, 2.4pt),
     mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(490, 458, [磷酸葡萄糖变位酶], size: 8.53pt, weight: "bold", fill: purple)

  // 进食/白天：G-6-P → 糖原（紫色虚线箭头）
  poly(((500, 370), (600, 315), (680, 240), (735, 145)),
       stroke: st(ink, 2pt, dash: (6pt, 5pt)), mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(610, 270, [进食后，\日光], size: 7.46pt, weight: "bold", style: "italic", fill: purple, angle: -32deg)

  // 右侧：糖原/淀粉
  txt(855, 95, [动物糖原], size: 7.81pt, weight: "bold")
  txt(845, 135, [淀粉 - 植物], size: 7.81pt, weight: "bold")
  // G-1-P ↔ 糖原（上下双箭头）
  arr((788, 385), (788, 110), t: 3pt, scale: 0.7)
  arr((802, 110), (802, 385), t: 3pt, scale: 0.7)

  // 餐间/夜间：糖原 → G-6-P（绿色虚线弧箭头）
  poly(((870, 175), (815, 190), (750, 235), (670, 300), (590, 355), (535, 382)),
       stroke: st(green, 2pt, dash: (7pt, 5pt)),
       mark: (end: "stealth", scale: 0.65, fill: green))
  txt(930, 215, [Pi、HOH、\两餐之间、\夜间], size: 7.46pt, weight: "bold", fill: purple)
})
