// =====================================================================
// 图 7.4 —— 有机碳的氧化与无机碳的还原（呼吸作用 vs. 光合作用）
// 原图：figures/fig_7.4.png（859×820）
// 上：glucose → CO2 + H2O，释放能量到 ATP；下：CO2 + H2O → glucose，
// 利用可见光能量（黄色星形）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 859
#let H = 820
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.67pt, lang: "zh", region: "cn")

#let green = rgb("#1a8a1a")
#let red = rgb("#e01010")
#let yellow = rgb("#f0e010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 上半：有机碳氧化 ----------------
  draw.content(P(430, 45), anchor: "center", text(size: 10.01pt, weight: "bold")[
    Oxidation of #text(fill: green)[有机] Carbon
  ])
  txt(430, 108, [呼吸], size: 9.01pt, weight: "bold", style: "italic")
  // 顶部弧形括号
  curve(((110, 190), (150, 155), (430, 140), (720, 150), (800, 180)), stroke: st(ink, 2.8pt),
        mark: (end: "stealth", scale: 0.6, fill: ink))

  txt(110, 225, [葡萄糖], size: 10.01pt, weight: "bold")
  arr((225, 215), (330, 215), t: 3.6pt, scale: 0.7)
  txt(282, 192, [糖酵解], size: 6.34pt, weight: "bold")
  arr((350, 215), (470, 215), t: 3.6pt, scale: 0.7)
  txt(415, 180, [克雷布斯\循环], size: 6.34pt, weight: "bold")
  arr((490, 215), (600, 215), t: 3.6pt, scale: 0.7)
  txt(545, 180, [ETS, \ OP], size: 6.34pt, weight: "bold")
  draw.content(P(615, 225), anchor: "west", text(size: 10.01pt, weight: "bold")[
    CO#sub[2], H#sub[2]O
  ])

  // 三个红色下行箭头
  for x in (285, 435, 570) {
    arr((x, 245), (x + 28, 310), col: red, t: 3.2pt, scale: 0.6)
  }
  txt(430, 350, [ATP中的自由能], size: 9.68pt, weight: "bold", fill: red)

  // ---------------- 下半：无机碳还原 ----------------
  draw.content(P(430, 465), anchor: "center", text(size: 10.01pt, weight: "bold")[
    Reduction of #text(fill: green)[无机] Carbon
  ])
  txt(430, 515, [光合作用], size: 9.01pt, weight: "bold", style: "italic")

  txt(105, 610, [CO#sub[2], H#sub[2]O], size: 10.01pt, weight: "bold")
  txt(330, 610, [e#super[−]], size: 9.34pt, weight: "bold")
  txt(730, 610, [葡萄糖], size: 10.01pt, weight: "bold")
  // 顶部弧形主箭头（底物 → 葡萄糖）
  curve(((145, 575), (200, 545), (400, 535), (620, 545), (735, 580)), stroke: st(ink, 3pt),
        mark: (end: "stealth", scale: 0.65, fill: ink))
  // 电子进入箭头
  curve(((325, 575), (360, 550), (420, 540)), stroke: st(ink, 3pt),
        mark: (end: "stealth", scale: 0.55, fill: ink))

  // 红色光能箭头（从黄色星形指入）
  curve(((485, 650), (520, 610), (555, 565)), stroke: st(red, 3.2pt),
        mark: (end: "stealth", scale: 0.65, fill: red))

  // 黄色星形（可见光）
  let star = ()
  for i in range(24) {
    let a = i * 360deg / 24
    let r = if calc.even(i) { 120 } else { 72 }
    star.push((430 + r * calc.cos(a), 735 + r * 0.8 * calc.sin(a)))
  }
  poly(star, fill: yellow, stroke: st(rgb("#c8b400"), 1pt), close: true)
  txt(430, 688, [来自......的自由能], size: 9.01pt, weight: "bold", fill: red)
  txt(430, 730, [可见阳光], size: 9.01pt, weight: "bold", fill: red)
})
