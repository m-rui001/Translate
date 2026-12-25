// =====================================================================
// 图 6.12 —— 糖酵解第 6 步：甘油醛-3-磷酸脱氢酶（G-3-P → 1,3diPG）
// 原图：figures/fig_6.12.png（1112×637）
// 消耗 Pi 还原 NAD+ → NADH + H+，ΔG0 = +1.5 Kcal/mole（吸能）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1112
#let H = 637
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, txt, u) = (k.P, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.84pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let green = rgb("#2a9a2a")
#let blue = rgb("#1a2ae0")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(205, 45, [6.], size: 9.95pt, weight: "bold", fill: brown)
  txt(625, 45, [(X2) G-3-P], size: 9.95pt, weight: "bold")

  // 主竖直箭头
  arr((590, 120), (590, 405), t: 3pt, scale: 0.8)

  // 右侧红色氧化还原弧箭头：2NAD+ + 2Pi → 2NADH + 2H+
  txt(765, 150, [2NAD#super[+] + 2Pi], size: 7.46pt, weight: "bold", fill: green, anchor: "west")
  txt(765, 200, [2NADH + 2H#super[+]], size: 7.46pt, weight: "bold", fill: green, anchor: "west")
  poly(((745, 160), (670, 160), (610, 175), (610, 195), (670, 210), (745, 212)),
       stroke: st(red, 2.8pt), mark: (end: "stealth", scale: 0.6, fill: red))

  // 酶名
  txt(285, 240, [G-3-P \脱氢酶], size: 8.53pt, weight: "bold", fill: purple)

  // 能量标注
  txt(815, 285, [ΔG#sub[0] = +1.5 Kcal/mole], size: 8.17pt, weight: "bold", anchor: "west")
  draw.content(P(815, 340), anchor: "west", text(size: 7.81pt, weight: "bold")[
    an #text(fill: blue, style: "italic")[吸能的] \ #text(fill: blue, style: "italic")[反应]
  ])

  // 底部产物
  txt(650, 475, [1,3diPG], size: 10.3pt, weight: "bold")
})
