// 图 3.4 带误差曲线 e(t) 的连续值曲线 D_V
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 220 / 374, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(374, 220, wcm: 12)
  bg()
  // 坐标轴
  arr(28, 180, 350, 180, lw: 1.0, scale: 0.35)
  arr(28, 180, 28, 20, lw: 1.0, scale: 0.35)
  txt(360, 186, [t], px: 22, style: "italic")
  txt(44, 26, [D], px: 26, style: "italic")
  txt(60, 30, [V], px: 24, style: "italic")
  // 曲线：从高处下降后缓慢回升，中间有起伏
  let pts = ((30, 70), (55, 95), (95, 122), (145, 128), (180, 120), (220, 104), (250, 100), (280, 92), (300, 70), (318, 42), (330, 54), (340, 76), (346, 100))
  curve(pts, lw: 1.0)
  // 垂直虚线采样点
  for x in (60, 108, 146, 190, 234, 274, 304, 332) {
    ln(x, 180, x, 150, lw: 0.6, dash: (2pt, 2pt))
    ln(x, 144, x, 104, lw: 0.6)
  }
  // e(t) 箭头指向曲线
  txt(300, 24, [e(t)], px: 24, style: "italic")
  arr(296, 38, 270, 92, lw: 0.9, scale: 0.35)
  // 右侧小坐标轴
  arr(330, 180, 330, 120, lw: 0.7, scale: 0.3)
  arr(330, 180, 372, 180, lw: 0.7, scale: 0.3)
})
