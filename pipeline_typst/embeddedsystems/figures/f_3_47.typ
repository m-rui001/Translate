// 图 3.47 单端信号驱动与接收（含地线）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 213 / 1046, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1046, 213, wcm: 14)
  bg()
  // 单端驱动器
  txt(25, 30, [single-ended\noutput], px: 20)
  pl(((40, 70), (40, 122), (90, 96)), close: true, fill: white, stroke: ink, lw: 0.9)
  // 地线
  txt(250, 146, [Ground], px: 20)
  ln(20, 134, 580, 134, lw: 1.0)
  pl(((90, 96), (125, 96)), lw: 0.9)
  // 波形
  pl(((145, 96), (165, 96), (165, 62), (190, 62), (190, 96), (210, 96), (210, 62), (225, 62), (225, 96), (250, 96)), lw: 0.9)
  // 标准输入接收器
  txt(300, 26, [standard input], px: 20)
  pl(((335, 70), (335, 122), (385, 96)), close: true, fill: white, stroke: ink, lw: 0.9)
  arr(285, 96, 330, 96, lw: 0.9, scale: 0.3)
  pl(((385, 96), (420, 96)), lw: 0.9)
  // 输出波形
  pl(((440, 96), (460, 96), (460, 62), (485, 62), (485, 96), (505, 96), (505, 62), (520, 62), (520, 96), (545, 96)), lw: 0.9)
})
