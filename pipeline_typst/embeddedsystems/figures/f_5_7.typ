// 图 5.7 LRU 替换：将最近使用的 e 移到最近使用端
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 65 / 658, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(658, 65, wcm: 14)
  bg()
  let items = ("{a}", "{d}", "{f}", "{e}")
  for i in range(4) {
    rect(10 + i * 65, 14, 65 + i * 65, 54, fill: white, stroke: ink, lw: 0.8)
    txt(37 + i * 65, 34, items.at(i), px: 19)
  }
  arr(290, 34, 340, 34, lw: 0.9, scale: 0.35)
  let items2 = ("{e}", "{a}", "{d}", "{f}")
  for i in range(4) {
    rect(360 + i * 65, 14, 415 + i * 65, 54, fill: white, stroke: ink, lw: 0.8)
    txt(387 + i * 65, 34, items2.at(i), px: 19)
  }
})
