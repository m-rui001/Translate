// =====================================================================
// 图 6.2 —— ATP 水解与合成的能量学（Energetics of ATP Hydrolysis and Synthesis）
// 原图：figures/fig_6.2.png（1305×963）
// 上半：ATP + H2O → ADP + Pi（放能，ΔG0 = -7.3 Kcal/mole）；
// 下半：ADP + Pi → H2O + ATP（吸能，ΔG0 = +7.3 Kcal/mole）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1305
#let H = 963
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.8pt, lang: "zh", region: "cn")

#let red = rgb("#e01010")
#let blue = rgb("#1a2ae0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(650, 68), anchor: "center", text(size: 9.08pt, weight: "bold")[
    Energetics of #text(fill: red)[ATP] Hydrolysis
  ])
  txt(650, 148, [和   合成], size: 9.08pt, weight: "bold")

  // ---------------- 水解反应 ----------------
  txt(650, 268, [水解], size: 8.73pt, weight: "bold")
  draw.content(P(12, 322), anchor: "west", text(size: 9.08pt, weight: "bold")[
    #text(fill: red)[ATP] + H#sub[2]O
  ])
  ln((378, 305), (928, 305), stroke: st(ink, 4pt),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((920, 345), (672, 345), stroke: st(ink, 4pt),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(952, 322, [ADP + Pi], size: 9.08pt, weight: "bold", anchor: "west")

  txt(620, 418, [ΔG#sub[0] = −7.3 Kcal/mole], size: 8.73pt, weight: "bold")
  draw.content(P(620, 485), anchor: "center", text(size: 8.73pt, weight: "bold")[
    an #text(fill: blue)[放能的] reaction
  ])

  // ---------------- therefore ----------------
  txt(625, 590, [因此，], size: 8.73pt, weight: "bold")

  // ---------------- 缩合反应 ----------------
  txt(640, 700, [缩合反应], size: 8.39pt, weight: "bold")
  txt(35, 755, [ADP + Pi], size: 9.08pt, weight: "bold", anchor: "west")
  ln((938, 735), (322, 735), stroke: st(ink, 4pt),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((680, 772), (930, 772), stroke: st(ink, 4pt),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.content(P(950, 755), anchor: "west", text(size: 9.08pt, weight: "bold")[
    H#sub[2]O + #text(fill: red)[ATP]
  ])

  txt(620, 842, [ΔG#sub[0] = +7.3 Kcal/mole], size: 8.73pt, weight: "bold")
  draw.content(P(620, 908), anchor: "center", text(size: 8.73pt, weight: "bold")[
    an #text(fill: blue)[吸能的] reaction
  ])
})
