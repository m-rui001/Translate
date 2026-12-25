// 图 3.59 PWM 占空比 25% 与 75% 的波形
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 226 / 350, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(350, 226, wcm: 12)
  bg()
  // 25% 波形
  ln(10, 100, 320, 100, lw: 0.9)
  pl(((20, 100), (20, 90), (48, 90), (48, 100), (100, 100), (100, 90), (128, 90), (128, 100), (180, 100), (180, 90), (208, 90), (208, 100), (260, 100), (260, 90), (288, 90), (288, 100), (320, 100)), lw: 1.0)
  pl(((20, 100), (20, 90), (48, 90), (48, 100)), close: true, fill: rgb("#b0b0b0"), stroke: ink, lw: 0.9)
  pl(((100, 100), (100, 90), (128, 90), (128, 100)), close: true, fill: rgb("#b0b0b0"), stroke: ink, lw: 0.9)
  txt(150, 76, [25 %], px: 24)
  // 75% 波形
  ln(10, 196, 320, 196, lw: 0.9)
  pl(((20, 196), (20, 150), (100, 150), (100, 196), (180, 196), (180, 150), (260, 150), (260, 196), (320, 196)), lw: 1.0)
  pl(((20, 196), (20, 150), (100, 150), (100, 196)), close: true, fill: rgb("#b0b0b0"), stroke: ink, lw: 0.9)
  pl(((180, 196), (180, 150), (260, 150), (260, 196)), close: true, fill: rgb("#b0b0b0"), stroke: ink, lw: 0.9)
  txt(150, 172, [75 %], px: 24)
  // PWM period 双向箭头
  arr(185, 50, 345, 50, lw: 0.9, both: true, scale: 0.3)
  txt(220, 36, [[PWM period]], px: 18)
  ln(185, 40, 185, 130, lw: 0.8, dash: (3pt, 2pt))
  // 时间轴
  arr(20, 214, 330, 214, lw: 0.9, scale: 0.3)
  txt(336, 214, $t$, px: 20, style: "italic")
})
