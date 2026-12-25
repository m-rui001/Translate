// 图 2.77 离散时间轴刻度
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 20 / 445, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(445, 20, wcm: 14)
  bg()
  ln(0, 10, 445, 10, lw: 1.2)
  for i in range(14) {
    let x = 20 + i * 31.5
    ln(x, 0, x, 16, lw: 0.8)
  }
})
