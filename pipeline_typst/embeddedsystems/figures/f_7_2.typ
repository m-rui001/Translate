// 图 7.2 时隙 j=0,1,2 与 k=0,1 的映射结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 585 / 279, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(279, 585, wcm: 10)
  bg()
  let rows = ((50, "j=0"), (200, "j=1"), (350, "j=2"))
  for r in rows {
    let y = r.at(0)
    txt(30, y + 60, r.at(1), px: 21, style: "italic")
    rect(90, y + 12, 240, y + 120, fill: white, stroke: ink, lw: 0.9)
    ln(90, y + 42, 240, y + 42, lw: 0.8)
    ln(90, y + 90, 240, y + 90, lw: 0.8)
    txt(165, y + 26, [....], px: 18)
    txt(165, y + 66, [k=0], px: 19)
    txt(165, y + 106, [k=1], px: 19)
    txt(165, y + 140, [....], px: 18)
  }
  // 左侧蓝色双向箭头
  for (y1, y2) in ((74, 194), (224, 344), (374, 494)) {
    arr(70, y1, 70, y2, lw: 0.9, both: true, scale: 0.3, col: blue)
  }
})
