// =====================================================================
// 图 6.15 —— 糖酵解第 9 步：烯醇化酶（2-PG ⇌ PEP）
// 原图：figures/fig_6.15.png（745×335）
// 脱水反应，ΔG0 = +0.44 Kcal/mole。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 745
#let H = 335
#let k = kit(W, H, wcm: 13.0)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.52pt, lang: "zh", region: "cn")

#let green = rgb("#2a9a2a")
#let brown = rgb("#8a5a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(175, 50, [9.], size: 8.52pt, weight: "bold", fill: brown)
  txt(420, 50, [(X2) 2-PG], size: 8.52pt, weight: "bold")

  // 竖直双向箭头
  ln((360, 105), (360, 265), stroke: st(ink, 3pt),
     mark: (start: "stealth", end: "stealth", scale: 0.75, fill: ink))

  // 酶名与能量
  txt(185, 195, [烯醇化酶], size: 7.26pt, weight: "bold", fill: green)
  txt(465, 195, [ΔG#sub[0] = +0.44 Kcal/mole], size: 7.26pt, weight: "bold", anchor: "west")

  // 底部产物
  txt(360, 305, [PEP], size: 9.15pt, weight: "bold")
})
