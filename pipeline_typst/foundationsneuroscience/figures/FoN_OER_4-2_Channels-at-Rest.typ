// ============================================================
//  图：静息状态下的膜通道与离子分布（FoN_OER_4-2_Channels-at-Rest，1281x~550）
//  脂双层上嵌有多种通道（绿色、黄色、蓝色，含一处蓝圈高亮）；
//  胞外高 Na+、Ca2+、Cl-，胞内高 K+、Cl-、A-。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let ion(x, y, kind) = {
  let (fill, lab) = {
    if kind == "Na" { (rgb("#28387a"), [Na#super[+]]) }
    else if kind == "Cl" { (rgb("#e8d43a"), [Cl#super[−]]) }
    else if kind == "Ca" { (rgb("#8a3a8a"), [Ca#super[2+]]) }
    else if kind == "K" { (rgb("#4aa85a"), [K#super[+]]) }
    else { (rgb("#7a7a7a"), [A#super[−]]) }
  }
  draw.circle(P(x, y), radius: 0.085, fill: fill, stroke: 1pt + black)
  T(P(x, y), lab, size: 7pt, fill: if kind == "Cl" { black } else { white })
}
// 通道：kind 0 蓝、1 绿（带圈）、2 黄
#let channel(x, y, kind, ring: false) = {
  let fill = if kind == 1 { rgb("#3f9a5a") } else if kind == 2 { rgb("#f0d040") } else { rgb("#3f6ac0") }
  if ring {
    draw.circle(P(x, y), radius: 0.11, fill: none, stroke: 1.8pt + rgb("#2a5ad0"))
  }
  draw.rect(P(x - 14, y - 18), P(x + 14, y + 18), radius: 0.06, fill: fill, stroke: 1.2pt + black)
  // 孔（白色细缝）
  draw.line(P(x, y - 10), P(x, y + 10), stroke: 3pt + white)
  draw.line(P(x, y - 10), P(x, y + 10), stroke: 1pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 脂双层 ----------
  for i in range(54) {
    let x = 16 + i * 23
    draw.circle(P(x, 215), radius: 0.05, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.circle(P(x, 255), radius: 0.05, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.line(P(x - 3, 220), P(x - 3, 250), stroke: 0.7pt + rgb("#7a7a7a"))
    draw.line(P(x + 3, 220), P(x + 3, 250), stroke: 0.7pt + rgb("#7a7a7a"))
  }
  // 通道序列（蓝、绿、蓝、绿、黄、蓝、黄、绿、绿、蓝、蓝、绿）
  let kinds = (0, 1, 0, 1, 2, 0, 2, 1, 1, 0, 0, 1)
  for (i, k) in kinds.enumerate() {
    channel(150 + i * 88, 235, k, ring: i == 10)
  }

  // ---------- 胞外离子 ----------
  let ext = (
    (80, 100, "Cl"), (240, 70, "Na"), (400, 95, "Cl"), (560, 60, "Na"), (720, 80, "Ca"), (880, 55, "K"), (1040, 70, "Na"), (1180, 95, "Cl"),
    (120, 160, "Na"), (280, 140, "Ca"), (420, 170, "Cl"), (600, 130, "Na"), (760, 150, "Ca"), (920, 135, "Na"), (1100, 160, "Ca"),
    (50, 190, "Na"), (360, 190, "Cl"), (680, 185, "Na"), (820, 180, "Cl"), (990, 190, "Na"), (1150, 185, "Cl"),
  )
  for (x, y, k) in ext { ion(x, y, k) }

  // ---------- 胞内离子 ----------
  let intr = (
    (70, 380, "K"), (200, 350, "A"), (340, 400, "K"), (480, 340, "A"), (620, 380, "K"), (760, 360, "Cl"), (900, 390, "K"), (1040, 350, "A"), (1180, 380, "K"),
    (110, 450, "A"), (260, 440, "K"), (420, 460, "K"), (560, 450, "A"), (700, 470, "K"), (840, 450, "Cl"), (980, 460, "A"), (1120, 450, "Cl"),
    (40, 320, "K"), (380, 320, "Cl"), (620, 320, "K"), (900, 320, "A"), (1250, 470, "A"),
  )
  for (x, y, k) in intr { ion(x, y, k) }

  // ---------- 标签 ----------
  T(P(40, 40), [静息], size: 22pt, anchor: "start", fill: rgb("#888888"))
  T(P(980, 60), [细胞外浓度高：], size: 15pt, anchor: "start")
  T(P(980, 92), [钠、钙、氯], size: 15pt, anchor: "start")
  T(P(1000, 470), [细胞内浓度高：], size: 15pt, anchor: "start")
  T(P(1000, 502), [钾、阴离子], size: 15pt, anchor: "start")
  T(P(330, 275), [细胞外液], size: 12pt, anchor: "end")
  T(P(330, 330), [细胞内液], size: 12pt, anchor: "end")
})
