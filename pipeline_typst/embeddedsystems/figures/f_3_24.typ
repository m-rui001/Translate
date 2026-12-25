// 图 3.24 64 位指令中的四个 16 位字段
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 146 / 888, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(888, 146, wcm: 14)
  bg()
  // 顶部总宽箭头
  arr(100, 22, 890, 22, lw: 0.9, both: true, scale: 0.3)
  txt(495, 12, [64 bits], px: 21)
  // 四个 16 位字段
  let labels = ("16 bit value 3", "16 bit value 2", "16 bit value 1", "16 bit value 0")
  for i in range(4) {
    let x0 = 100 + i * 197.5
    rect(x0, 46, x0 + 190, 100, fill: rgb("#eeeeee"), stroke: ink, lw: 0.8)
    txt(x0 + 95, 73, labels.at(i), px: 21)
  }
})
