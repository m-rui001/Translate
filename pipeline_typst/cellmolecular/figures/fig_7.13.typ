// =====================================================================
// 图 7.13 —— 卡尔文循环（Calvin Cycle）三阶段总览
// 原图：figures/fig_7.13.png（1033×960）
// Stage 1 碳固定（RuBisCO）；Stage 2 3-PGA 还原（耗 ATP/NADPH）；
// Stage 3 RuBP 再生。红框为中间物，绿底为阶段标题，黄底为能量分子。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1033
#let H = 960
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.21pt, lang: "zh", region: "cn")

#let red = rgb("#e01010")
#let green = rgb("#5aa82a")
#let purple = rgb("#8a2aa8")
#let yellow = rgb("#f5c018")
#let grayc = rgb("#808080")

// 灰色主循环粗箭头
#let gpath(pts) = poly(pts, stroke: st(grayc, 6pt), mark: (end: "stealth", scale: 0.75, fill: grayc))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 中央标题 ----------------
  txt(515, 520, [卡尔文循环], size: 12.03pt, weight: "bold")

  // ---------------- 阶段标题（绿底） ----------------
  rect(650, 40, 800, 180, fill: green, stroke: none)
  txt(725, 62, [第1阶段：\碳\固定], size: 8.82pt, weight: "bold", style: "italic")
  rect(650, 748, 840, 930, fill: green, stroke: none)
  txt(745, 770, [第2阶段：\ 3-PGA \还原], size: 8.82pt, weight: "bold", style: "italic")
  rect(15, 520, 280, 650, fill: green, stroke: none)
  txt(148, 542, [第3阶段：RuBP\再生], size: 8.82pt, weight: "bold", style: "italic")

  // ---------------- Stage 1 ----------------
  // CO2 框
  rect(430, 140, 600, 210, fill: white, stroke: st(red, 2.4pt))
  draw.content(P(515, 175), anchor: "center", text(size: 8.82pt, weight: "bold")[
    3 molecules of \ CO#sub[2]
  ])
  // RuBisCO
  rect(470, 282, 612, 322, fill: rgb("#f5d8b8"), stroke: none)
  txt(540, 302, [RuBisCO], size: 8.82pt, weight: "bold")
  // RuBP 框
  rect(230, 10, 380, 390, fill: white, stroke: st(red, 2.6pt))
  let f(x, y, body) = draw.content(P(x, y), anchor: "center", text(size: 8.42pt, weight: "bold", body))
  f(300, 34, [#text(fill: green)[CH#sub[2]O-P]])
  ln((300, 50), (300, 65), stroke: st(ink, 2pt))
  f(300, 80, [C=O])
  ln((300, 96), (300, 115), stroke: st(ink, 2pt))
  f(300, 135, [CHOH])
  ln((300, 150), (300, 175), stroke: st(ink, 2pt))
  f(300, 195, [CHOH])
  ln((300, 210), (300, 240), stroke: st(ink, 2pt))
  f(300, 262, [#text(fill: green)[CH#sub[2]O-P]])
  txt(300, 340, [3个分子\ RuBP], size: 8.82pt, weight: "bold")
  // 3-PGA 框
  rect(660, 215, 800, 470, fill: white, stroke: st(red, 2.6pt))
  f(730, 245, [COO-])
  ln((730, 260), (730, 278), stroke: st(ink, 2pt))
  f(730, 300, [CHOH])
  ln((730, 316), (730, 340), stroke: st(ink, 2pt))
  f(730, 358, [#text(fill: green)[CH#sub[2]O-P]])
  txt(730, 425, [6个分子\ 3-PGA], size: 8.82pt, weight: "bold")

  // 箭头：RuBP → RuBisCO → 3-PGA
  gpath(((385, 300), (465, 300)))
  gpath(((540, 215), (540, 280)))
  gpath(((615, 300), (655, 300)))

  // ---------------- Stage 2 ----------------
  // 3-PGA → GA3P 大弧箭头
  gpath(((790, 472), (800, 600), (760, 720), (612, 815)))
  // ATP / ADP
  rect(840, 455, 955, 487, fill: yellow, stroke: none)
  txt(897, 471, [6 ATP], size: 8.82pt, weight: "bold")
  curve(((835, 492), (770, 495), (750, 510), (790, 525), (830, 530)), stroke: st(red, 2.4pt),
        mark: (end: "stealth", scale: 0.55, fill: red))
  txt(900, 545, [6 ADP], size: 8.02pt, weight: "bold")
  // NADPH
  rect(785, 675, 930, 707, fill: yellow, stroke: none)
  txt(857, 691, [6 NADPH], size: 8.42pt, weight: "bold")
  curve(((785, 705), (700, 710), (680, 725), (720, 740), (780, 748)), stroke: st(red, 2.4pt),
        mark: (end: "stealth", scale: 0.55, fill: red))
  txt(900, 770, [6 NADP#super[+] + H#super[+]], size: 8.02pt, weight: "bold")
  // GA3P 框
  rect(440, 670, 600, 890, fill: white, stroke: st(red, 2.6pt))
  f(520, 700, [CHO])
  ln((520, 715), (520, 735), stroke: st(ink, 2pt))
  f(520, 755, [CHOH])
  ln((520, 771), (520, 795), stroke: st(ink, 2pt))
  f(520, 815, [#text(fill: green)[CH#sub[2]O-P]])
  txt(520, 860, [6个分子\ GA3P], size: 8.82pt, weight: "bold")

  // ---------------- Stage 3 ----------------
  // GA3P 的 5 分子流向 RuBP 再生
  gpath(((470, 780), (300, 760), (255, 680), (250, 560), (255, 470), (292, 398)))
  // 5 分子 GA3P 标签
  rect(165, 640, 420, 676, fill: white, stroke: st(red, 2.4pt))
  txt(292, 658, [5个GA3P分子], size: 8.42pt, weight: "bold")
  // 1 分子 GA3P
  gpath(((330, 762), (300, 795)))
  rect(185, 800, 410, 840, fill: white, stroke: st(red, 2.4pt))
  txt(297, 820, [1分子GA3P], size: 8.42pt, weight: "bold")
  gpath(((295, 842), (295, 875)))
  rect(185, 880, 495, 925, fill: white, stroke: st(red, 2.4pt))
  draw.content(P(340, 902), anchor: "center", text(size: 8.42pt, weight: "bold")[
    ½ molecule glucose \ of (C#sub[6]H#sub[12]O#sub[6])
  ])

  // Stage 3 耗能：3 ATP → 3 ADP
  txt(140, 445, [3 ADP], size: 8.02pt, weight: "bold")
  rect(115, 465, 190, 497, fill: yellow, stroke: none)
  txt(152, 481, [3 ATP], size: 8.42pt, weight: "bold")
  curve(((285, 462), (245, 478), (205, 490), (190, 492)), stroke: st(red, 2.4pt),
        mark: (end: "stealth", scale: 0.55, fill: red))
})
