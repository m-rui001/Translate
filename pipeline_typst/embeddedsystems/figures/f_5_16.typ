// 图 5.16 功耗测量：电源、分流电阻、电压表与被测设备
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 274 / 638, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(638, 274, wcm: 12)
  bg()
  // 被测设备
  box(10, 112, 140, 190, [Device to\nbe tested], px: 21, fill: white)
  // 电源
  box(200, 150, 330, 220, [Power\nsupply], px: 21, fill: white)
  // 分流器
  box(230, 90, 300, 120, [Shunt], px: 19, fill: white)
  // 右侧被测设备
  box(500, 112, 630, 190, [Device to\nbe tested], px: 21, fill: white)
  // 电压表
  circ(400, 30, 22, fill: white, lw: 0.9)
  txt(400, 30, [V], px: 20, style: "italic")
  // 连线
  pl(((75, 112), (75, 70), (240, 70), (240, 88)), lw: 0.9)
  pl(((140, 150), (200, 150)), lw: 0.9)
  pl(((300, 104), (352, 104), (352, 130), (378, 130), (378, 30), (378, 30)), lw: 0.9)
  pl(((422, 30), (422, 130), (500, 130)), lw: 0.9)
  pl(((240, 120), (240, 148)), lw: 0.9)
  pl(((330, 185), (420, 185), (420, 150), (500, 150)), lw: 0.9)
  // 仪表标签
  txt(452, 30, [V], px: 22, style: "italic")
  // 电流方向
  txt(40, 60, [I], px: 20, style: "italic")
})
