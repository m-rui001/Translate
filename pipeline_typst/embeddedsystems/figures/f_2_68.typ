// 图 2.68 全加器（full_adder）端口框图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 173 / 602, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(602, 173, wcm: 12)
  bg()
  rect(220, 22, 400, 130, fill: white, stroke: ink, lw: 1.0)
  txt(310, 76, [full_adder], px: 26)
  txt(60, 40, [a], px: 24, style: "italic")
  txt(60, 80, [b], px: 24, style: "italic")
  txt(28, 136, [carry_in], px: 24, style: "italic")
  arr(85, 44, 216, 44, lw: 0.9, scale: 0.35)
  arr(85, 84, 216, 84, lw: 0.9, scale: 0.35)
  arr(130, 132, 216, 132, lw: 0.9, scale: 0.35)
  arr(404, 44, 520, 44, lw: 0.9, scale: 0.35)
  txt(582, 44, [sum], px: 24, style: "italic")
  arr(404, 108, 520, 108, lw: 0.9, scale: 0.35)
  txt(570, 108, [carry_out], px: 24, style: "italic")
})
