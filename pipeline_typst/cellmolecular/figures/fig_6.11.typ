// =====================================================================
// 图 6.11 —— 糖酵解第 4 步：果糖二磷酸醛缩酶（F1,6-diP → G3P + DHAP）
// 原图：figures/fig_6.11.png（1011×713）
// 裂解反应，ΔG0 = +5.7 Kcal/mole（吸能），生成两分子三碳糖。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1011
#let H = 713
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.04pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let green = rgb("#2a9a2a")
#let blue = rgb("#1a2ae0")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(195, 45, [4.], size: 10.63pt, weight: "bold", fill: brown)
  txt(525, 45, [F1,6-diP], size: 10.63pt, weight: "bold")

  // 主竖直箭头（向下）
  arr((520, 125), (520, 430), t: 3pt, scale: 0.8)

  // 酶名（左侧）
  txt(270, 265, [F1,6-diP \醛醇酶], size: 9.11pt, weight: "bold", fill: purple)

  // 右侧能量标注
  txt(705, 235, [ΔG#sub[0] = +5.7 Kcal/mole], size: 8.73pt, weight: "bold", anchor: "west")
  draw.content(P(705, 290), anchor: "west", text(size: 8.35pt, weight: "bold")[
    an #text(fill: blue, style: "italic")[吸能的] \ #text(fill: blue, style: "italic")[反应]
  ])

  // 底部产物
  txt(520, 505, [G3P + DHAP], size: 11.01pt, weight: "bold")
})
