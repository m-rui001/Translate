// =====================================================================
// 图 7.14 —— 卡尔文循环的化学计量（Calvin Cycle Arithmetic!）
// 原图：figures/fig_7.14.jpeg（1260×1085）
// 基本反应：RubP(5C) + CO2(1C) → 2 G-3-P(6C)；
// 生成 1 葡萄糖 + 再生 5 RubP：6RubP + 6CO2 → 12 G-3-P → 2 G-3-P(葡萄糖)
// + 10 G-3-P(再生 6RubP)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1260
#let H = 1085
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, txt, u) = (k.P, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.33pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(640, 45, [卡尔文循环的算术！], size: 10.19pt, weight: "bold")
  txt(640, 130, [如何合成一个葡萄糖分子并再生], size: 8.44pt, weight: "bold")
  txt(640, 185, [5个核酮糖-1,5-二磷酸分子], size: 8.44pt, weight: "bold")

  // ---------------- 基本反应 ----------------
  txt(15, 270, [基本反应：], size: 8.73pt, weight: "bold", anchor: "west")
  draw.content(P(22, 340), anchor: "west", text(size: 8.44pt, weight: "bold")[
    RubP  +  CO#sub[2]  ------>  unknown intermediate  ------>  2 G-3-P
  ])
  txt(85, 400, [5C], size: 8.73pt, weight: "bold")
  txt(230, 400, [1C], size: 8.73pt, weight: "bold")
  txt(1155, 400, [total=6C], size: 8.73pt, weight: "bold", anchor: "east")

  // ---------------- 生成葡萄糖并再生 RubP ----------------
  txt(15, 478, [合成葡萄糖和再生RuBP：], size: 8.73pt, weight: "bold", anchor: "west")
  draw.content(P(20, 548), anchor: "west", text(size: 8.44pt, weight: "bold")[
    6RubP + 6CO#sub[2]  ---->  unknown intermediates  ---->  12 G-3-P
  ])
  txt(85, 612, [5C], size: 8.73pt, weight: "bold")
  txt(220, 612, [1C], size: 8.73pt, weight: "bold")
  txt(1248, 612, [total=36C], size: 8.73pt, weight: "bold", anchor: "east")

  // 分流箭头：36C → 2 G-3-P 与 10 G-3-P
  arr((1125, 650), (430, 718), t: 2.4pt, scale: 0.55)
  arr((1125, 650), (800, 718), t: 2.4pt, scale: 0.55)

  // 左支：葡萄糖
  txt(350, 718, [2 G-3-P], size: 10.19pt, weight: "bold")
  txt(350, 780, [6C], size: 8.73pt, weight: "bold")
  ln((350, 805), (350, 950), stroke: st(ink, 3pt, dash: (6pt, 4pt)),
     mark: (end: "stealth", scale: 0.65, fill: ink))
  txt(350, 980, [葡萄糖], size: 10.19pt, weight: "bold")
  txt(350, 1042, [6C], size: 8.73pt, weight: "bold")

  // 右支：再生 RubP
  txt(855, 718, [10 G-3-P], size: 10.19pt, weight: "bold")
  txt(855, 780, [30C], size: 8.73pt, weight: "bold")
  ln((855, 805), (855, 950), stroke: st(ink, 3pt, dash: (6pt, 4pt)),
     mark: (end: "stealth", scale: 0.65, fill: ink))
  txt(855, 980, [6RubP], size: 10.19pt, weight: "bold")
  txt(850, 1042, [30C], size: 8.73pt, weight: "bold")
})
