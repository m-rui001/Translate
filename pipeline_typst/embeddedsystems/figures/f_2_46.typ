// 图 2.46 列车单线轨道占用示意图（顶部右侧高亮）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 291 / 713, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(713, 291, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  let hi = (1, 3)
  txt(150, 32, [train wanting to go right], px: 17)
  txt(400, 32, [train going], px: 17)
  txt(440, 52, [to the right], px: 17)
  txt(520, 32, [train going], px: 17)
  arr(265, 58, 265, 80, col: c, lw: 0.7, scale: 0.3, dash: (3pt, 2pt))
  arr(500, 58, 500, 80, col: c, lw: 0.7, scale: 0.3, dash: (3pt, 2pt))
  // 节点
  rect(128, 128, 154, 198, fill: white, stroke: c, lw: 0.85)
  rect(600, 128, 626, 198, fill: white, stroke: c, lw: 0.85)
  rect(360, 98, 418, 134, fill: white, stroke: c, lw: 0.85)
  rect(360, 200, 418, 236, fill: white, stroke: c, lw: 0.85)
  let circles = ((240, 86), (480, 86), (560, 122), (240, 232), (480, 232), (555, 200))
  for i in range(circles.len()) {
    circ(circles.at(i).at(0), circles.at(i).at(1), 13, fill: white, stroke: c, lw: 0.85)
    if i in hi { circ(circles.at(i).at(0), circles.at(i).at(1), 3.5, fill: c, stroke: none) }
  }
  circ(445, 168, 12, fill: white, stroke: c, lw: 0.85)
  circ(445, 168, 5, fill: c, stroke: none)
  // 连线
  pl(((154, 150), (240, 232)), stroke: c, lw: 0.75)
  pl(((628, 150), (555, 200)), stroke: c, lw: 0.75)
  pl(((240, 86), (360, 110)), stroke: c, lw: 0.75)
  pl(((418, 110), (480, 86), (560, 122)), stroke: c, lw: 0.75)
  pl(((418, 220), (480, 232), (555, 200)), stroke: c, lw: 0.75)
  pl(((240, 232), (360, 220)), stroke: c, lw: 0.75)
  pl(((445, 156), (445, 110)), stroke: c, lw: 0.75)
  pl(((445, 180), (445, 214)), stroke: c, lw: 0.75)
  txt(480, 174, [track available], px: 18)
  txt(370, 268, [train going], px: 17)
  txt(410, 286, [to the left], px: 17)
})
