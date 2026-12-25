// 图 6.27 任务调度甘特图（时间 0–40）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 362 / 179, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(179, 362, wcm: 10)
  bg()
  // 时间网格
  for i in range(5) {
    let y = 40 + i * 70
    ln(30, y, 165, y, stroke: rgb("#cccccc"), lw: 0.5)
    txt(12, y, str(i * 10), px: 15)
  }
  arr(30, 30, 30, 350, lw: 0.8, scale: 0.3)
  txt(14, 356, $t$, px: 17, style: "italic")
  // 任务色块（编号 + 条）
  let bars = (
    (1, 2, 10, 10), (2, 4, 12, 10), (5, 4, 18, 10), (4, 6, 16, 10),
    (6, 8, 24, 10), (9, 8, 26, 10), (3, 12, 18, 10), (7, 16, 22, 10),
    (8, 20, 22, 10), (10, 28, 26, 10),
  )
  for b in bars {
    let y = 40 + b.at(1) * 7
    let x = 30 + b.at(2) * 3.0
    let w = b.at(3) * 1.5
    rect(x, y, x + 26, y + 12, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.6)
    txt(x + 13, y - 6, str(b.at(0)), px: 14)
  }
})
