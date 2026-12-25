// 图 2.69 full_adder 的内部结构（两个 half_adder 与一个 or_gate）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 282 / 1023, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1023, 282, wcm: 14)
  bg()
  rect(180, 10, 720, 272, fill: white, stroke: ink, lw: 1.0)
  txt(450, 34, [full_adder], px: 22)
  // 两个半加器
  rect(240, 62, 360, 146, fill: white, stroke: ink, lw: 0.9)
  txt(300, 92, [I1:], px: 18)
  txt(300, 120, [half_adder], px: 18)
  rect(460, 146, 580, 230, fill: white, stroke: ink, lw: 0.9)
  txt(520, 176, [I2:], px: 18)
  txt(520, 204, [half_adder], px: 18)
  // or 门
  rect(680, 74, 775, 136, fill: white, stroke: ink, lw: 0.9)
  txt(727, 94, [I3:], px: 17)
  txt(727, 114, [or], px: 17)
  txt(727, 132, [gate], px: 17)
  // 输入信号
  txt(150, 78, [a], px: 20, style: "italic")
  txt(150, 120, [b], px: 20, style: "italic")
  txt(150, 248, [carry_in], px: 20, style: "italic")
  arr(170, 84, 238, 84, lw: 0.8, scale: 0.3)
  arr(170, 126, 238, 126, lw: 0.8, scale: 0.3)
  arr(226, 248, 238, 248, lw: 0.8, scale: 0.3)
  pl(((238, 248), (238, 214), (458, 214)), lw: 0.8)
  arr(456, 214, 460, 214, lw: 0.8, scale: 0.3)
  // I1 输出 x 与 y
  txt(396, 72, [x], px: 18, style: "italic")
  arr(360, 84, 414, 84, lw: 0.8, scale: 0.3)
  pl(((414, 84), (430, 84), (430, 176), (458, 176)), lw: 0.8)
  arr(456, 176, 460, 176, lw: 0.8, scale: 0.3)
  txt(396, 162, [y], px: 18, style: "italic")
  pl(((360, 128), (430, 128), (430, 190), (458, 190)), lw: 0.8)
  arr(456, 190, 460, 190, lw: 0.8, scale: 0.3)
  // I2 -> sum / carry_out
  arr(580, 160, 640, 160, lw: 0.8, scale: 0.3)
  txt(610, 146, [z], px: 18, style: "italic")
  arr(575, 210, 830, 210, lw: 0.8, scale: 0.35)
  txt(845, 210, [sum], px: 21)
  // x/y/carry -> or_gate
  pl(((430, 120), (480, 120), (480, 140), (488, 140), (488, 96), (678, 96)), lw: 0.8)
  arr(676, 96, 682, 96, lw: 0.8, scale: 0.3)
  pl(((488, 128), (520, 128)), lw: 0.8)
  // carry_out
  arr(775, 110, 830, 110, lw: 0.8, scale: 0.35)
  txt(876, 110, [carry_out], px: 21)
})
