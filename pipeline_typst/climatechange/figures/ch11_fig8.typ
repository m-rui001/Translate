// =====================================================================
// 图 11-8 —— 利用碱性源、废水、CO₂ 与工业烟气进行 CO₂ 矿化
// 原图：figures/ch11_fig8.png（886×640）
// 四类原料（碱性源、废水、二氧化碳、工业烟道气）汇入碳化反应器，
// 生成碳酸盐矿物（CaCO₃、MgCO₃），用于建材与建筑。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 640
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 13.30cm, height: 9.46cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-green = rgb("#6fbf3f")
#let c-dark = rgb("#3a3a3a")
#let c-rock = rgb("#8a8a8a")
#let c-rock2 = rgb("#6a6a6a")
#let c-water = rgb("#4fa3d8")
#let c-cloud = rgb("#c8c8c8")

#let badge(x, y, n) = {
  circle(x, y, 14, fill: c-dark, stroke: st(white, 1.4pt))
  txt(x, y, str(n), size: 10pt, fill: white, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 碱性源（左上，矿石堆） ----
  txt(140, 38, [碱性来源], size: 12pt)
  pl(((55, 150), (90, 70), (115, 95), (140, 55), (170, 95), (200, 72), (230, 150)), fill: c-rock, stroke: st(c-rock2, 1.2pt), close: true)
  pl(((75, 150), (105, 105), (130, 125), (155, 90), (180, 120), (205, 150)), fill: c-rock2, stroke: none, close: true)
  badge(42, 112, 1)
  arr((185, 130), (380, 170), col: c-green, t: 4.0pt, scale: 0.75)

  // ---- 废水（左中，管道出水） ----
  txt(60, 362, [废水], size: 12pt)
  rect(20, 255, 115, 280, fill: c-dark, stroke: none, radius: 3pt)
  rect(30, 257, 105, 278, fill: c-water, stroke: none)
  pl(((115, 262), (150, 270), (150, 300), (115, 300)), fill: c-water, stroke: none, close: true)
  badge(28, 240, 2)
  arr((150, 290), (380, 225), col: c-green, t: 4.0pt, scale: 0.75)

  // ---- 二氧化碳（右上，云） ----
  txt(755, 40, [二氧化碳], size: 12pt)
  ellipse(755, 100, 55, 28, fill: c-cloud, stroke: st(rgb("#a8a8a8"), 1.0pt))
  ellipse(715, 88, 35, 24, fill: c-cloud, stroke: st(rgb("#a8a8a8"), 1.0pt))
  ellipse(795, 90, 38, 24, fill: c-cloud, stroke: st(rgb("#a8a8a8"), 1.0pt))
  txt(755, 100, [CO₂], size: 12pt, weight: "bold")
  badge(840, 100, 3)
  arr((710, 130), (530, 165), col: c-green, t: 4.0pt, scale: 0.75)

  // ---- 工业烟道气（右中，工厂） ----
  txt(760, 330, [工业烟囱], size: 12pt)
  txt(760, 352, [烟气], size: 12pt)
  rect(700, 230, 820, 310, fill: rgb("#7a7a7a"), stroke: none)
  rect(715, 190, 738, 230, fill: rgb("#6a6a6a"), stroke: none)
  rect(760, 205, 783, 230, fill: rgb("#6a6a6a"), stroke: none)
  rect(805, 180, 828, 230, fill: rgb("#6a6a6a"), stroke: none)
  // 烟
  for i in range(3) {
    ellipse(822 + i * 4, 168 - i * 14, 12, 9, fill: rgb("#d8d8d8"), stroke: none)
  }
  badge(852, 260, 4)
  arr((700, 250), (530, 210), col: c-green, t: 4.0pt, scale: 0.75)

  // ---- 中央碳化反应器 ----
  txt(460, 85, [碳酸化], size: 13pt, weight: "bold")
  // 立式罐体
  rect(398, 125, 522, 270, fill: rgb("#e8e8e8"), stroke: st(c-dark, 2.0pt), radius: 8pt)
  rect(408, 165, 512, 260, fill: rgb("#8fc8e8"), stroke: none, radius: 4pt)
  ellipse(460, 130, 62, 14, fill: rgb("#d0d0d0"), stroke: st(c-dark, 1.6pt))
  // 气泡
  for i in range(14) {
    dot(425 + calc.rem(i * 13, 70), 175 + calc.rem(i * 17, 75), 5, fill: rgb("#dff0fa"))
  }
  txt(460, 212, [CO₂ 矿化], size: 9.5pt, fill: rgb("#103a5a"), weight: "bold")
  // 支脚
  rect(410, 270, 425, 292, fill: c-dark, stroke: none)
  rect(495, 270, 510, 292, fill: c-dark, stroke: none)

  // 向下产物箭头
  arr((460, 292), (460, 385), col: c-green, t: 4.5pt, scale: 0.85)
  txt(460, 410, [碳酸盐矿物（CaCO₃、MgCO₃）], size: 12.5pt)

  // ---- 底部三种利用场景 ----
  // 1) 混凝土搅拌车（左）
  rect(75, 495, 175, 560, fill: rgb("#d8d8d8"), stroke: st(c-dark, 1.6pt), radius: 4pt)
  ellipse(122, 520, 40, 28, fill: rgb("#b0b0b0"), stroke: st(c-dark, 1.6pt))
  pl(((75, 505), (55, 520), (55, 545), (75, 548)), fill: rgb("#c0c0c0"), stroke: st(c-dark, 1.6pt), close: true)
  circle(95, 576, 16, fill: c-dark, stroke: none)
  circle(155, 576, 16, fill: c-dark, stroke: none)
  circle(95, 576, 7, fill: rgb("#c8c8c8"), stroke: none)
  circle(155, 576, 7, fill: rgb("#c8c8c8"), stroke: none)

  // 2) 建筑（中）
  rect(360, 480, 475, 585, fill: rgb("#e0e0e0"), stroke: st(c-dark, 1.8pt))
  rect(395, 450, 495, 585, fill: rgb("#d0d0d0"), stroke: st(c-dark, 1.8pt))
  for r in range(4) {
    for c in range(4) {
      rect(405 + c * 20, 462 + r * 28, 417 + c * 20, 480 + r * 28, fill: rgb("#7aa8c8"), stroke: none)
    }
  }
  rect(435, 550, 455, 585, fill: rgb("#5a5a5a"), stroke: none)

  // 3) 起重机与在建楼（右）
  ln((675, 585), (675, 450), stroke: st(rgb("#d9a400"), 4.0pt))
  ln((640, 452), (810, 452), stroke: st(rgb("#d9a400"), 4.0pt))
  ln((675, 470), (720, 452), stroke: st(rgb("#d9a400"), 2.5pt))
  ln((790, 452), (790, 500), stroke: st(c-dark, 1.6pt))
  rect(770, 500, 810, 520, fill: rgb("#7a7a7a"), stroke: st(c-dark, 1.2pt))
  rect(690, 500, 760, 585, fill: rgb("#cfcfcf"), stroke: st(c-dark, 1.8pt))
  for r in range(3) {
    for c in range(3) {
      rect(698 + c * 20, 512 + r * 24, 712 + c * 20, 530 + r * 24, fill: rgb("#8a8a8a"), stroke: none)
    }
  }
})
