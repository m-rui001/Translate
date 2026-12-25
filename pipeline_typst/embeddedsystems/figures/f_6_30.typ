// 图 6.30 调度甘特图（第二个调度示例）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 344 / 165, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(165, 344, wcm: 10)
  bg()
  for i in range(5) {
    let y = 40 + i * 70
    ln(30, y, 154, y, stroke: rgb("#cccccc"), lw: 0.5)
    txt(12, y, str(i * 10), px: 15)
  }
  arr(30, 30, 30, 330, lw: 0.8, scale: 0.3)
  txt(14, 336, $t$, px: 17, style: "italic")
  let bars = (
    (1, 3, 10, 8), (2, 6, 8, 8), (4, 8, 8, 8), (5, 4, 16, 8),
    (3, 12, 14, 8), (6, 16, 12, 8), (9, 16, 22, 8), (7, 22, 16, 8),
    (8, 26, 20, 8), (10, 32, 26, 8),
  )
  for b in bars {
    let y = 40 + b.at(1) * 6.4
    let x = 30 + b.at(2) * 2.9
    rect(x, y, x + 26, y + 11, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.6)
    txt(x + 13, y - 5, str(b.at(0)), px: 14)
  }
})
