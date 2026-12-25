// 图 3.10 量化电平数轴（0、Vref/2、Vref）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 94 / 430, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(430, 94, wcm: 14)
  bg()
  // 主数轴
  ln(10, 26, 360, 26, lw: 1.0)
  // 0 到 1/2 Vref 用粗蓝线表示量化区间
  ln(22, 26, 165, 26, stroke: rgb("#2b6cb0"), lw: 2.6)
  // 中点刻度
  ln(165, 12, 165, 40, lw: 1.2)
  ln(360, 12, 360, 40, lw: 1.2)
  ln(22, 12, 22, 40, lw: 1.0)
  txt(22, 68, [0], px: 24)
  txt(165, 74, $1/2 V_"ref"$, px: 26)
  txt(340, 74, $V_"ref"$, px: 26)
  txt(408, 68, [h], px: 26, style: "italic")
})
