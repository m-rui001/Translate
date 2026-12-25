// 图 6.26 十个任务的执行时间表 C_T
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 396 / 154, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(154, 396, wcm: 10)
  bg()
  let cw = 40
  let rh = 32
  rect(30, 10, 30 + cw * 2, 10 + rh * 11, fill: white, stroke: ink, lw: 0.8)
  ln(30 + cw, 10, 30 + cw, 10 + rh * 11, lw: 0.8)
  for j in range(1, 11) { ln(30, 10 + j * rh, 30 + cw * 2, 10 + j * rh, lw: 0.7) }
  txt(30 + cw / 2, 10 + rh / 2, [Task], px: 18)
  txt(30 + cw * 1.5, 10 + rh / 2, $C_T$, px: 19)
  let vals = ("9", "13", "11", "8", "10", "9", "7", "5", "12", "7")
  for i in range(10) {
    txt(30 + cw / 2, 10 + rh * (i + 1) + rh / 2, str(i + 1), px: 17)
    txt(30 + cw * 1.5, 10 + rh * (i + 1) + rh / 2, vals.at(i), px: 17)
  }
})
