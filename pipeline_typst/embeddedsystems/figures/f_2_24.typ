// 图 2.24 SDL 图元图例（初始状态、状态、输入、输出）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 111 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 111, wcm: 14)
  bg()
  // 初始状态：椭圆
  ell(55, 30, 42, 20, fill: white, lw: 0.8)
  txt(120, 30, [identifies initial state], px: 14, anchor: "west")
  // 状态：圆角矩形
  ell(55, 82, 42, 18, fill: white, lw: 0.8, angle: 0deg)
  rect(300, 66, 380, 98, fill: white, stroke: ink, lw: 0.8, radius: 0.2cm)
  txt(392, 82, [state], px: 14, anchor: "west")
  // 输入：内凹五边形（左侧缺口）
  pl(((20, 86), (110, 86), (110, 106), (20, 106), (34, 96)), close: true, stroke: ink, lw: 0.8)
  txt(128, 96, [input], px: 14, anchor: "west")
  // 输出：右指向五边形
  pl(((302, 90), (374, 90), (390, 106), (374, 122), (302, 122)), close: true, stroke: ink, lw: 0.8)
  txt(400, 106, [output], px: 14, anchor: "west")
})
