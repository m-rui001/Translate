// 图 3.30 Cortex-A7 与 Cortex-A15 的功耗/性能折中
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 507 / 902, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(902, 507, wcm: 12)
  bg()
  // 坐标轴
  arr(110, 450, 430, 450, lw: 0.9, scale: 0.35)
  arr(110, 450, 110, 30, lw: 0.9, scale: 0.35)
  txt(250, 478, [Performance], px: 21)
  txt(50, 40, [Power], px: 21, angle: 90deg)
  // 两条折线：Cortex-A7 与 Cortex-A15
  let a7 = ((125, 430), (230, 392), (285, 360), (320, 320))
  let a15 = ((330, 330), (360, 250), (382, 190), (400, 110), (430, 52))
  pl(a7, stroke: rgb("#2b6cb0"), lw: 1.1)
  pl(a15, stroke: red, lw: 1.1)
  for p in a7 { circ(p.at(0), p.at(1), 4, fill: rgb("#2b6cb0"), stroke: none) }
  for p in a15 { circ(p.at(0), p.at(1), 4, fill: red, stroke: none) }
  // 最低/最高工作点标注
  txt(145, 420, [Lowest Cortex A-7 Operating Point], px: 18, angle: 58deg)
  txt(90, 150, [Highest Cortex A-7 Operating Point], px: 18, angle: 80deg)
  txt(190, 300, [Cortex A-7], px: 22)
  txt(385, 310, [Cortex A-15], px: 22, angle: -35deg)
  txt(320, 120, [Highest Cortex A-15 Operating Point], px: 18, angle: 75deg)
  txt(345, 70, [Overdrive Condition], px: 18)
  // 连接两个最高点的虚线
  pl(((320, 320), (430, 52)), lw: 0.8, dash: (5pt, 3pt))
  txt(240, 370, [Power benefit from Cortex A-7 at the same desired performance], px: 17)
})
