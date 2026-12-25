// =====================================================================
// 图 6.17 —— 完全糖酵解（生成乳酸）与不完全糖酵解（生成丙酮酸）的能量效率
// 原图：figures/fig_6.17.png（1134×828）
// 上：2 ATP + 2 lactate，ΔG0 = -50 Kcal/mole，效率 14.6/50 = 29%；
// 下：2 ATP + 2 pyruvate + 2NADH + 2H+，ΔG0 = -44 Kcal/mole，效率 33%。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1134
#let H = 828
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.8pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let green = rgb("#2a8a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 完全糖酵解（乳酸） ----------------
  txt(570, 42, [完全糖酵解（例如，生成乳酸）], size: 9.43pt, weight: "bold")
  txt(570, 100, [无净氧化], size: 8.73pt, weight: "bold")
  arr((575, 150), (575, 260), t: 3.2pt, scale: 0.8)
  txt(610, 205, [ΔG#sub[0] = −50 Kcal/mole], size: 8.39pt, weight: "bold", anchor: "west")

  draw.content(P(570, 305), anchor: "center", text(size: 9.08pt, weight: "bold")[
    #text(fill: red)[2 ATP] + 2 lactate
  ])
  draw.content(P(570, 372), anchor: "center", text(size: 9.08pt, weight: "bold")[
    efficiency of #text(fill: red)[ATP] production=14.6/50=29%
  ])

  // ---------------- 不完全糖酵解（丙酮酸） ----------------
  txt(575, 475, [不完全糖酵解生成丙酮酸], size: 9.43pt, weight: "bold")
  txt(575, 530, [净氧化], size: 8.73pt, weight: "bold")
  arr((575, 575), (575, 685), t: 3.2pt, scale: 0.8)
  txt(615, 630, [ΔG#sub[0] = −44 Kcal/mole], size: 8.39pt, weight: "bold", anchor: "west")

  draw.content(P(575, 735), anchor: "center", text(size: 8.73pt, weight: "bold")[
    #text(fill: red)[2 ATP] + 2 pyruvate + #text(fill: green)[2NADH + 2 H#super[+]]
  ])
  draw.content(P(575, 800), anchor: "center", text(size: 9.08pt, weight: "bold")[
    efficiency of #text(fill: red)[ATP] production=14.6/44=33%
  ])
})
