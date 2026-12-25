// 图 2.78 双向总线与两组三态驱动器（PU/PD、ena1/ena2）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 344 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 344, wcm: 14)
  bg()
  // 电源与地
  txt(290, 20, [VDD], px: 20, style: "italic")
  ln(80, 34, 610, 34, lw: 1.0)
  txt(280, 310, [GROUND], px: 20, style: "italic")
  ln(80, 296, 610, 296, lw: 1.0)
  // 左侧驱动器
  let andbox(x, y, lab) = {
    rect(x, y, x + 44, y + 34, fill: white, stroke: ink, lw: 0.9)
    txt(x + 22, y + 17, [&], px: 20)
  }
  andbox(100, 60, "")
  andbox(100, 190, "")
  txt(46, 66, $f_1$, px: 19, style: "italic")
  txt(20, 128, [ena1], px: 17)
  txt(40, 186, $overline(f_1)$, px: 19)
  arr(60, 76, 98, 76, lw: 0.8, scale: 0.3)
  arr(56, 128, 98, 128, lw: 0.8, scale: 0.3)
  arr(60, 206, 98, 206, lw: 0.8, scale: 0.3)
  ln(98, 128, 98, 76, lw: 0.7)
  ln(98, 128, 98, 206, lw: 0.7)
  // 串联的 PU1/PD1
  pl(((144, 76), (270, 76), (270, 60)), lw: 0.9)
  pl(((144, 206), (270, 206), (270, 232)), lw: 0.9)
  ln(270, 34, 270, 60, lw: 0.9)
  ln(270, 232, 270, 296, lw: 0.9)
  // MOS 管
  ln(262, 60, 262, 100, lw: 1.1)
  ln(254, 66, 254, 94, lw: 1.0)
  ln(262, 180, 262, 220, lw: 1.1)
  ln(254, 186, 254, 214, lw: 1.0)
  txt(280, 90, [PU1], px: 17)
  txt(280, 216, [PD1], px: 17)
  // 右侧对称
  andbox(540, 60, "")
  andbox(540, 190, "")
  txt(628, 66, $f_2$, px: 19, style: "italic")
  txt(622, 128, [ena2], px: 17)
  txt(622, 186, $overline(f_2)$, px: 19)
  arr(627, 76, 586, 76, lw: 0.8, scale: 0.3)
  arr(630, 128, 586, 128, lw: 0.8, scale: 0.3)
  arr(627, 206, 586, 206, lw: 0.8, scale: 0.3)
  ln(586, 128, 586, 76, lw: 0.7)
  ln(586, 128, 586, 206, lw: 0.7)
  pl(((540, 76), (420, 76), (420, 60)), lw: 0.9)
  pl(((540, 206), (420, 206), (420, 232)), lw: 0.9)
  ln(420, 34, 420, 60, lw: 0.9)
  ln(420, 232, 420, 296, lw: 0.9)
  ln(428, 60, 428, 100, lw: 1.1)
  ln(436, 66, 436, 94, lw: 1.0)
  ln(428, 180, 428, 220, lw: 1.1)
  ln(436, 186, 436, 214, lw: 1.0)
  txt(380, 90, [PU2], px: 17)
  txt(380, 216, [PD2], px: 17)
  // 中间总线
  ln(290, 132, 400, 132, lw: 1.6)
  txt(345, 118, [bus], px: 19)
  pl(((270, 132), (270, 132)), lw: 0.9)
  ln(270, 128, 270, 136, lw: 0.9)
  ln(420, 128, 420, 136, lw: 0.9)
})
