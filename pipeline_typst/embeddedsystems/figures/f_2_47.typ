// 图 2.47 列车单线轨道占用示意图（右上与中心高亮）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 291 / 717, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(717, 291, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  let hi = (1, 2)
  txt(120, 32, [train wanting to go right], px: 17)
  txt(390, 32, [train going], px: 17)
  txt(430, 52, [to the right], px: 17)
  txt(550, 32, [train going], px: 17)
  txt(292, 150, [track available], px: 17)
  arr(260, 58, 260, 80, col: c, lw: 0.7, scale: 0.3, dash: (3pt, 2pt))
  arr(508, 58, 508, 80, col: c, lw: 0.7, scale: 0.3, dash: (3pt, 2pt))
  rect(128, 128, 154, 198, fill: white, stroke: c, lw: 0.85)
  rect(640, 128, 666, 198, fill: white, stroke: c, lw: 0.85)
  rect(320, 98, 378, 134, fill: white, stroke: c, lw: 0.85)
  rect(450, 200, 508, 236, fill: white, stroke: c, lw: 0.85)
  let circles = ((240, 86), (470, 86), (550, 122), (250, 232), (480, 232), (600, 200))
  for i in range(circles.len()) {
    circ(circles.at(i).at(0), circles.at(i).at(1), 13, fill: white, stroke: c, lw: 0.85)
    if i in hi { circ(circles.at(i).at(0), circles.at(i).at(1), 3.5, fill: c, stroke: none) }
  }
  circ(420, 168, 12, fill: white, stroke: c, lw: 0.85)
  circ(420, 168, 5, fill: c, stroke: none)
  pl(((154, 150), (250, 232)), stroke: c, lw: 0.75)
  pl(((666, 150), (600, 200)), stroke: c, lw: 0.75)
  pl(((240, 86), (320, 110)), stroke: c, lw: 0.75)
  pl(((378, 110), (470, 86), (550, 122)), stroke: c, lw: 0.75)
  pl(((470, 86), (420, 156)), stroke: c, lw: 0.75)
  pl(((378, 220), (420, 180), (480, 232), (600, 200)), stroke: c, lw: 0.75)
  pl(((250, 232), (450, 218)), stroke: c, lw: 0.75)
  txt(380, 268, [train going], px: 17)
  txt(420, 286, [to the left], px: 17)
})
