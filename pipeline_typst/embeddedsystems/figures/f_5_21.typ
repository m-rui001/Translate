// 图 5.21 热传导模型：截面积 A、长度 L 与温差 Δθ
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 188 / 351, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(351, 188, wcm: 12)
  bg()
  // 长方体（正面 + 顶面 + 侧面）
  pl(((20, 40), (220, 40), (300, 18), (100, 18)), close: true, fill: rgb("#f4f4f4"), stroke: ink, lw: 0.9)
  pl(((20, 40), (220, 40), (220, 140), (20, 140)), close: true, fill: white, stroke: ink, lw: 0.9)
  pl(((220, 40), (300, 18), (300, 118), (220, 140)), close: true, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.9)
  txt(120, 92, $A$, px: 26, style: "italic")
  // 长度 L 与温差 Δθ 标注
  txt(260, 160, $L$, px: 24, style: "italic")
  pl(((200, 150), (320, 150)), lw: 0.8, dash: (3pt, 2pt))
  txt(305, 106, $Delta theta$, px: 24)
  // 热流箭头
  arr(210, 120, 340, 120, lw: 1.0, scale: 0.4)
  arr(240, 164, 200, 140, lw: 0.8, scale: 0.3)
  arr(250, 84, 214, 108, lw: 0.8, scale: 0.3)
})
