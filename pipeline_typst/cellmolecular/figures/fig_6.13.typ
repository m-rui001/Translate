// =====================================================================
// 图 6.13 —— 糖酵解第 7 步：磷酸甘油酸激酶（1,3diPG → 3PG）
// 原图：figures/fig_6.13.jpeg（662×661）
// 底物水平磷酸化：2 ADP → 2 ATP，ΔG0 = -4.5 Kcal/mole（放能偶联）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 662
#let H = 661
#let k = kit(W, H, wcm: 12.0)
#let (P, ln, arr, poly, txt, u) = (k.P, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.05pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let green = rgb("#2a9a2a")
#let blue = rgb("#1a2ae0")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(165, 55, [7.], size: 9.92pt, weight: "bold", fill: brown)
  txt(385, 55, [(X2) 1,3-二磷酸甘油], size: 9.92pt, weight: "bold")

  // 主竖直箭头（上下双向）
  ln((357, 120), (357, 462), stroke: st(ink, 3pt),
     mark: (start: "stealth", end: "stealth", scale: 0.8, fill: ink))

  // 顶部 H2O 曲线 → 主箭头
  txt(205, 165, [H#sub[2]O], size: 8.78pt, weight: "bold")
  poly(((330, 130), (298, 150), (285, 165)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.55, fill: ink))

  // 中上部 ADP 弧箭头
  txt(48, 215, [ADP], size: 8.78pt, weight: "bold", anchor: "west")
  poly(((345, 190), (250, 185), (105, 215)), stroke: st(ink, 2.8pt),
       mark: (end: "stealth", scale: 0.65, fill: ink))

  // 酶名
  txt(205, 290, [磷酸甘油酸\激酶], size: 8.4pt, weight: "bold", fill: green)

  // ATP 弧箭头（向左）
  txt(35, 368, [ATP], size: 8.78pt, weight: "bold", fill: red, anchor: "west")
  poly(((345, 340), (250, 355), (105, 368)), stroke: st(ink, 2.8pt),
       mark: (end: "stealth", scale: 0.65, fill: ink))

  // 底部 H2O 曲线
  txt(200, 405, [H#sub[2]O], size: 8.78pt, weight: "bold")
  poly(((330, 430), (298, 415), (285, 402)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.55, fill: ink))

  // 右侧能量标注
  txt(445, 245, [ΔG#sub[0]:], size: 9.16pt, weight: "bold", anchor: "west")
  txt(360, 285, [−4.5 Kcal/摩尔], size: 8.78pt, weight: "bold", anchor: "west")
  draw.content(P(455, 335), anchor: "west", text(size: 8.01pt, weight: "bold")[
    a #text(fill: blue, style: "italic")[偶联的，] \ #text(fill: blue, style: "italic")[放能的] \ #text(fill: blue, style: "italic")[反应]
  ])

  // 底部产物与说明
  txt(330, 500, [3PG], size: 11.45pt, weight: "bold")
  txt(330, 585, [底物水平\磷酸化], size: 8.78pt, weight: "bold", fill: blue)
})
