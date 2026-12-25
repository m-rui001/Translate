// =====================================================================
// 图 6.10 —— 糖酵解第 3 步：磷酸果糖激酶（F-6-P → F-1,6-diP）
// 原图：figures/fig_6.10.png（1021×656）
// 偶联 ATP 水解，ΔG0 = -3.7 Kcal/mole，为放能偶联反应（关键调控步）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1021
#let H = 656
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, txt, u) = (k.P, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.84pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let red = rgb("#e01010")
#let blue = rgb("#1a2ae0")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(265, 45, [3.], size: 9.95pt, weight: "bold", fill: brown)
  txt(540, 45, [Fructose-6-P], size: 9.95pt, weight: "bold")

  // 左侧 ATP / ADP 与偶联弧箭头
  txt(225, 140, [ATP], size: 8.17pt, weight: "bold", fill: red, anchor: "west")
  txt(225, 280, [ADP], size: 8.17pt, weight: "bold", anchor: "west")
  poly(((335, 150), (430, 150), (548, 180), (550, 225), (430, 270), (330, 270)),
       stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.65, fill: ink))

  // 主竖直箭头
  arr((550, 120), (550, 430), t: 3pt, scale: 0.8)
  // 底部产物
  txt(530, 492, [F1,6-diP], size: 10.3pt, weight: "bold")

  // 酶名
  txt(355, 240, [6-P-fructokinase], size: 7.81pt, weight: "bold", fill: purple)
  // 右侧能量标注
  txt(845, 205, [ΔG#sub[0] = −3.7 Kcal/mole], size: 8.17pt, weight: "bold", anchor: "west")
  draw.content(P(845, 255), anchor: "west", text(size: 7.81pt, weight: "bold")[
    a #text(fill: blue, style: "italic")[偶联的] \ #text(fill: blue, style: "italic")[放能反应]
  ])

  // 下方 Energetics 说明
  txt(560, 552, [能量学：], size: 7.81pt, weight: "bold", anchor: "west")
  txt(560, 590, [考虑以下两个反应：], size: 7.1pt, weight: "bold", anchor: "west")
  txt(200, 600, [F-6-P + HOH → F-1,6-diP + Pi     ΔG#sub[0] = +3.7 Kcal/mole], size: 5.33pt, weight: "bold")
})
