// 图 6.28 调度剖面：截止期 20 处的层次任务分布
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 331 / 166, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(166, 331, wcm: 10)
  bg()
  for i in range(5) {
    let y = 40 + i * 70
    ln(30, y, 154, y, stroke: rgb("#cccccc"), lw: 0.5)
    txt(12, y, str(i * 10), px: 15)
  }
  arr(30, 30, 30, 320, lw: 0.8, scale: 0.3)
  txt(14, 326, $t$, px: 17, style: "italic")
  let bars = (
    (1, 3, 10, 8), (2, 6, 10, 8), (5, 8, 10, 8), (3, 14, 10, 8),
    (4, 18, 10, 8), (6, 3, 18, 8), (7, 8, 24, 8), (8, 14, 24, 8),
    (9, 18, 26, 8), (10, 26, 26, 8),
  )
  for b in bars {
    let y = 40 + b.at(1) * 7
    let x = 30 + b.at(2) * 2.8
    rect(x, y, x + 28, y + 12, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.6)
    txt(x + 14, y - 6, str(b.at(0)), px: 14)
  }
  // 红竖线
  ln(30 + 20 * 2.8, 30, 30 + 20 * 2.8, 300, stroke: red, lw: 0.9)
})
