// 图 6.15 释放时刻、执行时间与周期：t2 + kTi 偏移
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 179 / 592, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(592, 179, wcm: 14)
  bg()
  // 基线
  ln(20, 96, 560, 96, lw: 0.9)
  // 四个灰色执行块
  let starts = (40, 180, 320, 460)
  let labels = ("$t_2$", "$t_2+C_i$", "$t_2+2T_i$", "$t_2+kT_i$")
  for i in range(4) {
    let x = starts.at(i)
    rect(x, 60, x + 60, 80, fill: rgb("#cccccc"), stroke: ink, lw: 0.7)
    txt(x, 40, labels.at(i), px: 18, style: "italic")
    arr(x, 80, x, 94, lw: 0.7, scale: 0.22)
  }
  txt(320, 130, $tau_i$, px: 20, style: "italic")
  arr(300, 124, 70, 98, lw: 0.8, scale: 0.28)
  arr(300, 124, 220, 98, lw: 0.8, scale: 0.28)
  arr(320, 124, 550, 98, lw: 0.8, scale: 0.28)
  arr(300, 124, 340, 98, lw: 0.8, scale: 0.28)
})
