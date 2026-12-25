// =====================================================================
// 图 6.9 —— 糖酵解第 2 步：磷酸葡萄糖异构酶（G-6-P ⇌ F-6-P）
// 原图：figures/fig_6.9.png（949×537）
// 可逆异构化，ΔG0 = +0.5 Kcal/mole，反应近平衡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 949
#let H = 537
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.84pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let green = rgb("#2a9a2a")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题：2. (X2?) G-6-P
  txt(220, 48, [2.], size: 9.95pt, weight: "bold", fill: brown)
  txt(460, 48, [G-6-P], size: 9.95pt, weight: "bold")

  // 右上行 F-6-P
  txt(690, 120, [F-6-P], size: 9.95pt, weight: "bold")
  // 主竖向可逆箭头
  ln((570, 165), (570, 395), stroke: st(ink, 2.6pt),
     mark: (start: "stealth", end: "stealth", scale: 0.65, fill: ink))

  // 酶名与 ΔG0
  txt(210, 285, [G-6-P异构酶], size: 7.81pt, weight: "bold", fill: green)
  txt(635, 275, [ΔG#sub[0] = +0.5 Kcal/mole], size: 8.17pt, weight: "bold", anchor: "west")
  draw.content(P(635, 325), anchor: "west", text(size: 7.81pt, weight: "bold")[
    a #text(fill: green, style: "italic")[接近平衡] reaction
  ])
})
