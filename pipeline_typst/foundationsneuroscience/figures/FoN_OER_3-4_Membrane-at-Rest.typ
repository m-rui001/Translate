// ============================================================
//  图：静息状态下的膜与离子分布（FoN_OER_3-4_Membrane-at-Rest，1281x~550）
//  脂双层嵌有多种通道；胞外高 Na+、Ca2+、Cl-，胞内高 K+ 与阴离子 A-。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 离子：kind = "Na"/"Cl"/"Ca"/"K"/"A"
#let ion(x, y, kind) = {
  let (fill, lab, size) = {
    if kind == "Na" { (rgb("#28387a"), [Na#super[+]], 0.115) }
    else if kind == "Cl" { (rgb("#e8d43a"), [Cl#super[−]], 0.12) }
    else if kind == "Ca" { (rgb("#8a3a8a"), [Ca#super[2+]], 0.105) }
    else if kind == "K" { (rgb("#4aa85a"), [K#super[+]], 0.115) }
    else { (rgb("#7a7a7a"), [A#super[−]], 0.11) }
  }
  draw.circle(P(x, y), radius: size, fill: fill, stroke: 1pt + black)
  T(P(x, y), lab, size: 6.5pt, fill: if kind == "Cl" { black } else { white })
}
// 通道：kind = "green"/"yellow"/"blue"
#let channel(x, y, kind) = {
  let fill = if kind == "green" { rgb("#3f9a5a") } else if kind == "yellow" { rgb("#f0d040") } else { rgb("#3f6ac0") }
  draw.rect(P(x - 16, y - 34), P(x + 16, y + 34), radius: 0.06, fill: fill, stroke: 1.2pt + black)
  draw.line(P(x - 12, y + 6), P(x - 6, y - 30), stroke: 1.4pt + black)
  draw.line(P(x + 12, y + 6), P(x + 6, y - 30), stroke: 1.4pt + black)
  draw.line(P(x - 10, y + 16), P(x + 10, y + 16), stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 脂双层 ----------
  for i in range(50) {
    let x = 14 + i * 25.5
    draw.circle(P(x, 232), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.circle(P(x, 282), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.line(P(x - 4, 240), P(x - 4, 274), stroke: 0.7pt + rgb("#7a7a7a"))
    draw.line(P(x + 4, 240), P(x + 4, 274), stroke: 0.7pt + rgb("#7a7a7a"))
  }
  // 通道（按原图位置与颜色）
  let chs = ((90, "green"), (270, "green"), (450, "yellow"), (630, "green"), (820, "blue"), (990, "yellow"), (1160, "green"))
  for (x, k) in chs { channel(x, 257, k) }

  // ---------- 胞外离子 ----------
  let ext = (
    (50, 90, "Cl"), (170, 70, "Na"), (300, 95, "Cl"), (430, 45, "K"), (560, 65, "Ca"), (700, 40, "Na"), (830, 75, "Cl"), (960, 55, "Ca"), (1090, 50, "Na"), (1200, 100, "Cl"),
    (110, 150, "Na"), (180, 190, "Ca"), (330, 165, "Na"), (490, 130, "Cl"), (650, 145, "Na"), (790, 160, "Ca"), (930, 150, "Na"), (1070, 155, "Cl"), (1190, 180, "Ca"),
    (40, 215, "Na"), (260, 220, "Cl"), (620, 215, "Na"), (900, 220, "Cl"), (1010, 205, "Na"),
  )
  for (x, y, k) in ext { ion(x, y, k) }

  // ---------- 胞内离子 ----------
  let intr = (
    (45, 420, "K"), (130, 380, "A"), (240, 430, "K"), (330, 365, "K"), (420, 440, "Cl"), (510, 395, "A"),
    (600, 450, "K"), (700, 400, "Cl"), (790, 435, "K"), (880, 385, "A"), (960, 445, "K"), (1050, 390, "A"), (1140, 430, "K"),
    (80, 480, "A"), (200, 470, "K"), (360, 490, "K"), (480, 485, "A"), (580, 390, "Cl"), (660, 480, "K"), (760, 490, "Na"), (850, 495, "A"), (1010, 490, "A"), (1180, 500, "K"),
    (270, 390, "Cl"), (530, 440, "K"), (930, 470, "K"),
  )
  for (x, y, k) in intr { ion(x, y, k) }

  // ---------- 标签 ----------
  T(P(40, 60), [静息], size: 16pt, anchor: "start")
  T(P(520, 340), [细胞外液], size: 11pt, anchor: "start")
  T(P(520, 375), [细胞内液], size: 11pt, anchor: "start")
  T(P(1000, 30), [细胞外浓度高：], size: 14pt, anchor: "start")
  T(P(1000, 62), [钠、钙、氯], size: 14pt, anchor: "start")
  T(P(1010, 500), [细胞内浓度高：], size: 14pt, anchor: "start")
  T(P(1010, 532), [钾、阴离子], size: 14pt, anchor: "start")
})
