// 图 3.64 电池充放电曲线（bound charge / available charge）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 264 / 886, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(886, 264, wcm: 12)
  bg()
  let yl = rgb("#f5e6a8")
  // 顶部分段箭头
  arr(20, 24, 420, 24, lw: 0.9, both: true, scale: 0.3)
  txt(240, 14, $l-c$, px: 21, style: "italic")
  arr(470, 24, 640, 24, lw: 0.9, both: true, scale: 0.3)
  txt(555, 14, $c$, px: 21, style: "italic")
  // 填充区域：bound charge y2
  pl(((20, 60), (420, 60), (420, 210), (20, 210)), close: true, fill: yl, stroke: ink, lw: 0.9)
  pl(((420, 210), (470, 210), (470, 130), (640, 130), (640, 210), (780, 210), (780, 210), (886, 210)), lw: 0.9)
  pl(((420, 210), (470, 210), (470, 130), (640, 130), (640, 210), (780, 210), (780, 210)), close: true, fill: yl, stroke: none)
  // 轴与标注
  arr(20, 230, 850, 230, lw: 0.9, scale: 0.3)
  txt(865, 236, [t], px: 20, style: "italic")
  txt(120, 150, $y_2$, px: 21, style: "italic")
  txt(60, 190, [bound charge], px: 19)
  txt(520, 190, [available charge], px: 19)
  txt(560, 150, $y_1$, px: 21, style: "italic")
  txt(300, 248, $k$, px: 20, style: "italic")
})
