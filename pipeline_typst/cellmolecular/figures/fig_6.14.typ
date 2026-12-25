// =====================================================================
// 图 6.14 —— 糖酵解第 8 步：磷酸甘油酸变位酶（3-PG ⇌ 2-PG）
// 原图：figures/fig_6.14.png（807×294）
// 可逆异构化，ΔG0 = +1.06 Kcal/mole。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 807
#let H = 294
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.72pt, lang: "zh", region: "cn")

#let green = rgb("#2a9a2a")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(218, 45, [8.], size: 9.17pt, weight: "bold", fill: brown)
  txt(500, 45, [(X2) 3-PG], size: 9.17pt, weight: "bold")

  // 竖直双向箭头
  ln((360, 105), (360, 235), stroke: st(ink, 3pt),
     mark: (start: "stealth", end: "stealth", scale: 0.75, fill: ink))

  // 酶名与能量
  txt(185, 158, [磷酸甘油变位酶], size: 7.81pt, weight: "bold", fill: green)
  txt(465, 158, [ΔG#sub[0] = +1.06 Kcal/mole], size: 7.81pt, weight: "bold", anchor: "west")

  // 底部产物
  txt(370, 265, [2-PG], size: 9.85pt, weight: "bold")
})
