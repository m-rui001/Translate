// 图 3.40 存储器访问能耗与访问时间随容量变化
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 470 / 648, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(648, 470, wcm: 12)
  bg()
  // 坐标轴
  arr(70, 400, 600, 400, lw: 0.9, scale: 0.35)
  arr(70, 400, 70, 30, lw: 0.9, scale: 0.35)
  // 网格
  for x in (180, 290, 400, 510, 600) {
    ln(x, 40, x, 400, stroke: rgb("#cccccc"), lw: 0.6)
  }
  for y in (60, 130, 200, 270, 340) {
    ln(70, y, 600, y, stroke: rgb("#cccccc"), lw: 0.6)
  }
  // 横轴刻度 Memory size [bytes]
  for (x, lab) in ((180, "128"), (290, "512"), (400, "2k"), (510, "8k"), (590, "32k")) {
    txt(x, 424, lab, px: 18)
  }
  txt(330, 452, [Memory size [bytes]], px: 20)
  // 红色实线 Energy [nJ]
  let epts = ((70, 362), (120, 356), (180, 344), (290, 330), (400, 300), (470, 250), (520, 180), (560, 100), (600, 30))
  curve(epts, stroke: red, lw: 1.1)
  txt(430, 60, [Energy [nJ]], px: 21)
  // 蓝色虚线 Access time [ns]
  let tpts = ((70, 360), (180, 350), (290, 332), (400, 308), (480, 272), (540, 230), (600, 196))
  curve(tpts, stroke: rgb("#2b4fa8"), lw: 1.0)
  txt(440, 116, [Access time [ns]], px: 21)
})
