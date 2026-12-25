// =====================================================================
// 图 6.3 —— 细胞利用营养物质自由能合成 ATP
// 原图：figures/fig_6.3.png（1344×671）
// 葡萄糖氧化：6O2 + C6H12O6 → 6CO2 + 6H2O（ΔG0 = -686 Kcal/mole）；
// 通过底物水平磷酸化与氧化磷酸化生成 36 ATP（36×7.3 = 263 Kcal/mole）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1344
#let H = 671
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, poly, txt, u) = (k.P, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let red = rgb("#e01010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(670, 45, [细胞利用营养物质的自由能合成 ATP], size: 8.6pt, weight: "bold")
  txt(670, 128, [糖酵解、TCA循环、], size: 7.42pt, weight: "bold", style: "italic", fill: purple)
  txt(670, 165, [电子传递], size: 7.42pt, weight: "bold", style: "italic", fill: purple)

  // ---------------- 葡萄糖氧化反应式 ----------------
  let y = 218
  txt(8, y, [6O#sub[2]+C#sub[6]H#sub[12]O#sub[6]], size: 8.6pt, weight: "bold", anchor: "west")
  ln((300, y), (985, y), stroke: st(ink, 4pt, dash: (6pt, 4pt)),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(1000, y, [6CO#sub[2] + 6H#sub[2]O], size: 8.21pt, weight: "bold", anchor: "west")
  txt(675, 272, [ΔG#sub[0] = −686 Kcal/mole glucose oxidized], size: 7.81pt, weight: "bold")

  // ---------------- 红色能量转化曲线 ----------------
  poly(((660, 300), (615, 320), (600, 355), (560, 380), (555, 420), (505, 445),
        (500, 485), (455, 500), (455, 535), (560, 548), (600, 575), (640, 560)),
       stroke: st(red, 3.6pt), mark: (end: "stealth", scale: 0.75, fill: red))

  // ---------------- ATP 生成说明 ----------------
  txt(670, 555, [底物水平和], size: 7.03pt, weight: "bold", style: "italic", fill: purple)
  txt(670, 590, [氧化磷酸化], size: 7.03pt, weight: "bold", style: "italic", fill: purple)

  // ---------------- 底部 ATP 计量 ----------------
  txt(8, 608, [36 ADP+ 36 Pi], size: 7.81pt, weight: "bold", anchor: "west")
  ln((350, 610), (950, 610), stroke: st(ink, 4pt, dash: (6pt, 4pt)),
     mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(965, 608, [36ATP + 36 H#sub[2]O], size: 7.81pt, weight: "bold", anchor: "west")
  txt(670, 648, [36×7.3 = 263 kcal/mol 葡萄糖氧化], size: 7.81pt, weight: "bold")
})
