// ============================================================
//  图：跨膜电化学梯度（FoN_OER_3-5_Gradients-Across-Membrane，1281x~550）
//  静息时：Na+ 梯度的方向指向胞内（蓝色向下箭头），
//  K+ 梯度的方向指向胞外（绿色向上箭头）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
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

  // 脂双层（左半部分）
  for i in range(36) {
    let x = 12 + i * 25
    draw.circle(P(x, 232), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.circle(P(x, 282), radius: 0.055, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.line(P(x - 4, 240), P(x - 4, 274), stroke: 0.7pt + rgb("#7a7a7a"))
    draw.line(P(x + 4, 240), P(x + 4, 274), stroke: 0.7pt + rgb("#7a7a7a"))
  }
  let chs = ((70, "green"), (180, "green"), (300, "yellow"), (420, "blue"), (520, "yellow"), (630, "green"), (730, "green"), (850, "green"))
  for (x, k) in chs { channel(x, 257, k) }

  // 胞外离子（稀疏）
  let ext = (
    (40, 90, "Cl"), (150, 110, "Na"), (250, 50, "Cl"), (360, 100, "Na"), (470, 55, "Ca"), (560, 115, "Cl"), (660, 60, "K"), (760, 100, "Na"), (860, 45, "Ca"), (900, 115, "Cl"),
    (70, 180, "Na"), (190, 210, "Ca"), (340, 180, "Na"), (480, 150, "Cl"), (640, 175, "Na"), (780, 195, "Ca"), (880, 175, "Na"),
  )
  for (x, y, k) in ext { ion(x, y, k) }

  // 胞内离子（稀疏）
  let intr = (
    (45, 380, "A"), (150, 420, "K"), (250, 370, "Cl"), (360, 440, "A"), (470, 390, "K"), (570, 450, "Cl"), (670, 395, "A"), (770, 440, "K"), (870, 380, "A"),
    (80, 470, "K"), (200, 480, "K"), (310, 485, "A"), (420, 470, "Cl"), (530, 480, "K"), (640, 490, "A"), (740, 485, "K"), (850, 470, "K"),
  )
  for (x, y, k) in intr { ion(x, y, k) }

  // 右侧：电化学梯度箭头
  T(P(1060, 55), [电化学], size: 14pt)
  T(P(1060, 88), [梯度], size: 14pt)
  // Na+ 蓝色向下大箭头
  draw.line(..(P(1000, 150), P(1030, 150), P(1030, 400), P(1055, 400), P(1015, 460), P(975, 400), P(1000, 400)), close: true, fill: rgb("#2a5ad0"), stroke: 2pt + rgb("#2a5ad0"))
  T(P(1000, 130), [钠], size: 14pt, fill: rgb("#2a5ad0"), weight: "bold")
  // K+ 绿色向上大箭头
  draw.line(..(P(1120, 460), P(1090, 460), P(1090, 210), P(1065, 210), P(1105, 150), P(1145, 210), P(1120, 210)), close: true, fill: rgb("#3f9a5a"), stroke: 2pt + rgb("#3f9a5a"))
  T(P(1120, 505), [钾], size: 14pt, fill: rgb("#2f8a4a"), weight: "bold")

  T(P(50, 60), [静息], size: 16pt, anchor: "start")
})
