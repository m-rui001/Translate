// 图 5.22 热等效电路：功率源、芯片热阻、风扇热阻与参考温度
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 210 / 453, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(453, 210, wcm: 14)
  bg()
  // 功率源（圆形电流源）
  circ(85, 82, 22, fill: white, lw: 0.9)
  pl(((78, 70), (78, 94)), lw: 0.8)
  pl(((92, 70), (92, 94)), lw: 0.8)
  txt(40, 86, $P_"th"$, px: 21, style: "italic")
  // 回路导线
  pl(((85, 60), (85, 24), (150, 24)), lw: 0.9)
  pl(((85, 104), (85, 146), (150, 146)), lw: 0.9)
  // 两个热阻
  rect(150, 12, 190, 36, fill: white, stroke: ink, lw: 0.9)
  rect(150, 134, 190, 158, fill: white, stroke: ink, lw: 0.9)
  txt(210, 24, $R_("th,chip")$, px: 21, style: "italic")
  txt(210, 146, $R_("th,fan")$, px: 21, style: "italic")
  pl(((190, 24), (240, 24)), lw: 0.9)
  pl(((190, 146), (240, 146)), lw: 0.9)
  // 右侧温差箭头
  arr(300, 24, 300, 146, lw: 0.9, both: true, scale: 0.3)
  txt(330, 50, $Delta theta$, px: 21, style: "italic")
  arr(250, 24, 250, 80, lw: 0.8, both: true, scale: 0.25)
  txt(268, 90, $Delta theta_("fan")$, px: 19, style: "italic")
  // 参考地
  txt(20, 160, [ground = reference temperature], px: 22)
  pl(((85, 146), (140, 170)), lw: 0.8)
  arr(138, 168, 154, 160, lw: 0.8, scale: 0.3)
})
