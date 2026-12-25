// =====================================================================
// 图 6.16 —— 糖酵解第 10 步：丙酮酸激酶（PEP → pyruvate）
// 原图：figures/fig_6.16.png（910×387）
// 偶联 ADP → ATP，ΔG0 = -7.2 Kcal/mole（放能偶联反应）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 910
#let H = 387
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, txt, u) = (k.P, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.72pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let green = rgb("#2a9a2a")
#let blue = rgb("#1a2ae0")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(205, 48, [10.], size: 9.17pt, weight: "bold", fill: brown)
  txt(470, 48, [(X2) PEP], size: 9.17pt, weight: "bold")

  // 主竖直箭头
  arr((480, 108), (480, 325), t: 3pt, scale: 0.8)

  // ADP → ATP 偶联弧箭头
  txt(190, 135, [ADP], size: 7.81pt, weight: "bold", anchor: "west")
  txt(200, 270, [ATP], size: 7.81pt, weight: "bold", fill: red, anchor: "west")
  poly(((292, 135), (390, 140), (478, 170), (478, 230), (390, 265), (290, 270)),
       stroke: st(ink, 2.8pt), mark: (end: "stealth", scale: 0.65, fill: ink))

  // 酶名与耦合说明
  txt(325, 195, [丙酮酸\激酶], size: 7.48pt, weight: "bold", fill: green)
  txt(80, 200, [偶联\反应], size: 7.48pt, weight: "bold", fill: blue)

  // 右侧能量
  txt(500, 210, [ΔG#sub[0] = −7.2 Kcal/mole], size: 7.81pt, weight: "bold", anchor: "west")

  // 底部产物
  txt(475, 355, [丙酮酸], size: 9.85pt, weight: "bold")
})
