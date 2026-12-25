// =====================================================================
// 图 6.23 —— 柠檬酸循环（Krebs 循环）总览
// 原图：figures/fig_6.23.png（1322×1110）
// 顺时针环：柠檬酸 → 顺乌头酸 → 异柠檬酸 → α-酮戊二酸 → 琥珀酰-S-CoA
// → 琥珀酸 → 延胡索酸 → 苹果酸 → 草酰乙酸；蓝色为酶，绿色为氧化还原辅酶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1322
#let H = 1110
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, curve, txt, u) = (k.P, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.18pt, lang: "zh", region: "cn")

#let blue = rgb("#1a2ae0")
#let green = rgb("#2a8a2a")
#let red = rgb("#e01010")

// 主路径粗箭头（折线）
#let path(pts) = poly(pts, stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.55, fill: ink))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(700, 42, [概述], size: 11.91pt, weight: "bold")
  txt(700, 105, [柠檬酸（克雷布斯）循环], size: 11.91pt, weight: "bold")

  // ---------------- 入口：丙酮酸 → 乙酰辅酶 A ----------------
  txt(90, 185, [(3C) 丙酮酸], size: 10.72pt, weight: "bold", anchor: "west")
  path(((155, 225), (320, 295)))
  txt(175, 282, [丙酮酸\脱氢酶], size: 7.54pt, weight: "bold", fill: blue)
  // 氧化脱羧支路
  txt(330, 245, [NAD#super[+] + CoA-SH], size: 8.34pt, weight: "bold", fill: green)
  txt(350, 300, [NADH], size: 8.34pt, weight: "bold", fill: green)
  poly(((280, 250), (300, 285), (345, 292)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(375, 350, [CO#sub[2] (1C)], size: 9.13pt, weight: "bold")
  poly(((310, 305), (350, 325), (395, 342)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(345, 400, [(2C) 乙酰-S-辅酶A], size: 9.13pt, weight: "bold")

  // 柠檬酸合酶：乙酰辅酶A → 柠檬酸
  txt(340, 460, [柠檬酸合酶], size: 7.94pt, weight: "bold", fill: blue)
  poly(((390, 430), (500, 470), (600, 470), (650, 440)), stroke: st(ink, 3pt))
  // 柠檬酸
  txt(730, 415, [(6C) \柠檬酸盐], size: 9.93pt, weight: "bold")

  // 柠檬酸 → 顺乌头酸（脱水）
  poly(((790, 470), (840, 500), (875, 525)), stroke: st(ink, 3pt))
  txt(760, 520, [乌头酸酶], size: 7.94pt, weight: "bold", fill: blue)
  txt(870, 455, [H#sub[2]O], size: 9.53pt, weight: "bold")
  poly(((855, 470), (858, 500), (870, 520)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(875, 580, [顺式乌头酸酶], size: 9.93pt, weight: "bold")

  // 顺乌头酸 → 异柠檬酸（加水）
  path(((875, 600), (875, 645)))
  txt(770, 640, [乌头酸酶], size: 7.94pt, weight: "bold", fill: blue)
  txt(965, 650, [H#sub[2]O], size: 9.53pt, weight: "bold")
  poly(((935, 615), (940, 645), (955, 665)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(900, 705, [异柠檬酸], size: 9.93pt, weight: "bold")

  // 异柠檬酸 → α-酮戊二酸（脱羧、脱氢）
  path(((900, 730), (900, 765)))
  txt(1085, 715, [NAD#super[+]], size: 8.34pt, weight: "bold", fill: green)
  txt(755, 765, [异柠檬酸\脱氢酶], size: 7.54pt, weight: "bold", fill: blue)
  poly(((1050, 720), (1000, 735), (940, 755)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(1070, 805, [CO#sub[2],], size: 8.73pt, weight: "bold", anchor: "west")
  txt(1170, 805, [NADH], size: 8.73pt, weight: "bold", fill: green, anchor: "west")
  poly(((945, 775), (1010, 795), (1065, 800)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(905, 830, [α-酮戊二酸], size: 9.53pt, weight: "bold")

  // α-酮戊二酸 → 琥珀酰-S-CoA
  path(((905, 850), (905, 900)))
  txt(1040, 865, [NAD#super[+] + CoA-SH], size: 8.34pt, weight: "bold", fill: green)
  txt(750, 870, [α-酮戊二酸\脱氢酶], size: 7.54pt, weight: "bold", fill: blue)
  poly(((1000, 870), (950, 880), (915, 890)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(1090, 930, [CO#sub[2],], size: 8.73pt, weight: "bold", anchor: "west")
  txt(1190, 930, [NADH], size: 8.73pt, weight: "bold", fill: green, anchor: "west")
  poly(((925, 905), (1010, 920), (1085, 925)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(910, 960, [succinyl-S-CoA], size: 9.93pt, weight: "bold")

  // 琥珀酰-S-CoA → 琥珀酸（底物水平磷酸化）
  txt(660, 940, [琥珀酰辅酶A-\合酶], size: 7.54pt, weight: "bold", fill: blue)
  poly(((870, 970), (700, 1000), (560, 960)), stroke: st(ink, 3pt))
  txt(850, 1015, [GDP + Pi], size: 8.73pt, weight: "bold")
  poly(((850, 1020), (760, 1010), (690, 990)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(520, 1045, [GTP], size: 9.53pt, weight: "bold", fill: red)
  txt(650, 1045, [底物水平\磷酸化], size: 8.73pt, weight: "bold")
  // CoA-SH 释放
  txt(350, 985, [CoA-SH], size: 8.73pt, weight: "bold")
  poly(((620, 972), (520, 985), (430, 990)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))

  // ---------------- 底部：琥珀酸 → 延胡索酸 → 苹果酸 → 草酰乙酸 ----------------
  txt(430, 925, [琥珀酸], size: 9.93pt, weight: "bold")
  path(((430, 900), (390, 800)))
  txt(470, 885, [琥珀酸\脱氢酶], size: 7.54pt, weight: "bold", fill: blue)
  txt(210, 845, [FADH#sub[2]], size: 8.73pt, weight: "bold", fill: green)
  txt(270, 905, [FAD], size: 8.73pt, weight: "bold", fill: green)
  poly(((330, 900), (300, 870), (270, 850)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))

  txt(370, 775, [延胡索酸], size: 9.93pt, weight: "bold")
  path(((370, 750), (370, 705)))
  txt(410, 715, [延胡索酸酶], size: 7.94pt, weight: "bold", fill: blue)
  txt(300, 700, [H#sub[2]O], size: 9.53pt, weight: "bold")
  poly(((315, 712), (330, 728), (345, 738)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.4, fill: ink))

  txt(400, 645, [苹果酸], size: 9.93pt, weight: "bold")
  path(((405, 620), (430, 580)))
  txt(485, 615, [苹果酸\脱氢酶], size: 7.54pt, weight: "bold", fill: blue)
  txt(170, 580, [NADH], size: 8.73pt, weight: "bold", fill: green)
  txt(230, 635, [NAD#super[+]], size: 8.73pt, weight: "bold", fill: green)
  poly(((260, 635), (300, 610), (350, 595)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))
  poly(((300, 630), (240, 610), (190, 585)), stroke: st(ink, 2.2pt),
        mark: (end: "stealth", scale: 0.45, fill: ink))

  // 草酰乙酸 → 柠檬酸（闭合循环）
  txt(425, 550, [(4C) 草酰乙酸], size: 9.53pt, weight: "bold")
  poly(((505, 530), (590, 480), (660, 445)), stroke: st(ink, 3pt),
        mark: (end: "stealth", scale: 0.55, fill: ink))
})
