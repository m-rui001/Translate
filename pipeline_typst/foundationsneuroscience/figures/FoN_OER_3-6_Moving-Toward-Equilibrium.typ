// ============================================================
//  图：趋向平衡电位（FoN_OER_3-6_Moving-Toward-Equilibrium，1281x~650）
//  A：Na+ 经通道内流，膜电位向 Na+ 平衡电位（+60 mV）去极化；
//  B：Cl- 经通道内流，膜电位趋向 Cl- 平衡电位（-65 mV）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let ion(x, y, kind) = {
  let (fill, lab, size) = {
    if kind == "Na" { (rgb("#28387a"), [Na#super[+]], 0.12) }
    else if kind == "Cl" { (rgb("#e8d43a"), [Cl#super[−]], 0.125) }
    else if kind == "Ca" { (rgb("#8a3a8a"), [Ca#super[2+]], 0.11) }
    else if kind == "K" { (rgb("#4aa85a"), [K#super[+]], 0.12) }
    else { (rgb("#7a7a7a"), [A#super[−]], 0.115) }
  }
  draw.circle(P(x, y), radius: size, fill: fill, stroke: 1pt + black)
  T(P(x, y), lab, size: 6.5pt, fill: if kind == "Cl" { black } else { white })
}
#let channel(x, y, kind) = {
  let fill = if kind == "green" { rgb("#3f9a5a") } else if kind == "yellow" { rgb("#f0d040") } else { rgb("#3f6ac0") }
  draw.rect(P(x - 17, y - 34), P(x + 17, y + 34), radius: 0.06, fill: fill, stroke: 1.2pt + black)
  draw.line(P(x - 12, y + 6), P(x - 6, y - 30), stroke: 1.4pt + black)
  draw.line(P(x + 12, y + 6), P(x + 6, y - 30), stroke: 1.4pt + black)
  draw.line(P(x - 10, y + 16), P(x + 10, y + 16), stroke: 1.4pt + black)
}
#let bilayer(y) = {
  for i in range(22) {
    let x = 30 + i * 25
    draw.circle(P(x, y - 20), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.circle(P(x, y + 20), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.line(P(x - 4, y - 12), P(x - 4, y + 12), stroke: 0.7pt + rgb("#7a7a7a"))
    draw.line(P(x + 4, y - 12), P(x + 4, y + 12), stroke: 0.7pt + rgb("#7a7a7a"))
  }
}
#let mini-graph(x0, y0, redtop, redbot) = {
  draw.line(P(x0, y0), P(x0, y0 - 120), P(x0 + 190, y0 - 120), stroke: 1.4pt + black)
  T(P(x0 - 14, y0 - 105), [-65], size: 9pt, anchor: "end")
  T(P(x0 - 14, y0 - 55), [-70], size: 9pt, anchor: "end")
  draw.content(P(x0 - 42, y0 - 60), text(size: 9.5pt, rotate(-90deg, reflow: true)[膜电位（mV）]))
  T(P(x0 + 95, y0 - 28), [时间（msec）], size: 10pt)
  // 红色上升线
  draw.line(P(x0 + 40, y0 - 55), P(x0 + 140, y0 - 115), stroke: 2pt + rgb("#c03030"))
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ================= A =================
  T(P(20, 40), [A], size: 20pt, anchor: "start")
  bilayer(195)
  let chsA = ((70, "blue"), (200, "yellow"), (330, "blue"), (460, "green"), (580, "yellow"))
  for (x, k) in chsA { channel(x, 195, k) }
  // 胞外离子
  for (x, y, k) in ((50, 65, "Cl"), (170, 75, "Na"), (290, 60, "Cl"), (430, 70, "K"), (550, 75, "Na"), (90, 125, "Na"), (240, 130, "Na"), (360, 115, "Na"), (480, 130, "Cl"), (600, 120, "Cl")) { ion(x, y, k) }
  // 胞内离子
  for (x, y, k) in ((80, 265, "Na"), (200, 270, "Cl"), (320, 280, "K"), (430, 270, "K"), (560, 285, "Cl"), (50, 330, "K"), (160, 340, "K"), (270, 325, "Cl"), (400, 330, "K"), (520, 315, "K")) { ion(x, y, k) }
  // 内流箭头
  ARR(P(70, 100), P(70, 290), stroke: 2pt + black, scale: 0.55)
  ARR(P(330, 100), P(330, 290), stroke: 2pt + black, scale: 0.55)
  T(P(70, 315), [细胞外液], size: 10pt, anchor: "start")
  T(P(70, 340), [细胞内液], size: 10pt, anchor: "start")
  T(P(430, 350), [细胞外液], size: 10pt, anchor: "start")
  T(P(430, 375), [细胞内液], size: 10pt, anchor: "start")
  mini-graph(760, 320, 0, 0)
  T(P(880, 355), [钠平衡], size: 11pt)
  T(P(880, 385), [电位 = +60 mV], size: 11pt)

  // 分隔线
  draw.line(P(20, 420), P(760, 420), stroke: 1.4pt + black)

  // ================= B =================
  T(P(20, 455), [B], size: 20pt, anchor: "start")
  bilayer(530)
  let chsB = ((70, "blue"), (200, "yellow"), (330, "blue"), (460, "green"), (580, "yellow"))
  for (x, k) in chsB { channel(x, 530, k) }
  // 胞外离子
  for (x, y, k) in ((50, 465, "Cl"), (170, 475, "Na"), (290, 460, "Cl"), (430, 470, "K"), (550, 475, "Na"), (90, 500, "Na"), (240, 505, "Na"), (360, 495, "Na"), (480, 505, "Cl"), (600, 498, "Cl")) { ion(x, y, k) }
  // 胞内离子
  for (x, y, k) in ((80, 600, "Na"), (200, 620, "Cl"), (320, 610, "K"), (430, 615, "K"), (550, 615, "Cl"), (50, 645, "K"), (160, 650, "K"), (470, 650, "Cl")) { ion(x, y, k) }
  // 内流箭头（Cl-）
  ARR(P(70, 470), P(70, 600), stroke: 2pt + black, scale: 0.5)
  ARR(P(330, 470), P(330, 600), stroke: 2pt + black, scale: 0.5)
  T(P(70, 585), [细胞外液], size: 10pt, anchor: "start")
  T(P(70, 610), [细胞内液], size: 10pt, anchor: "start")
  mini-graph(760, 640, 0, 0)
  T(P(880, 660), [氯平衡], size: 11pt)
  T(P(880, 690), [电位 = -65 mV], size: 11pt)
})
