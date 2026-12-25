// 图 5.8 FIFO 替换：新项 c 进入并淘汰最旧项 f
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 64 / 680, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(680, 64, wcm: 14)
  bg()
  let a = ("{e}", "{a}", "{d}", "{f}")
  for i in range(4) {
    rect(10 + i * 65, 14, 65 + i * 65, 54, fill: white, stroke: ink, lw: 0.8)
    txt(37 + i * 65, 34, a.at(i), px: 19)
  }
  arr(290, 34, 340, 34, lw: 0.9, scale: 0.35)
  let b = ("{c}", "{e}", "{a}", "{d}")
  for i in range(4) {
    rect(360 + i * 65, 14, 415 + i * 65, 54, fill: white, stroke: ink, lw: 0.8)
    txt(387 + i * 65, 34, b.at(i), px: 19)
  }
})
