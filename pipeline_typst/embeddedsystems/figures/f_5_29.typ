// 图 5.29 MTTF、MTTR 与 MTBF 的定义
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 216 / 627, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(627, 216, wcm: 14)
  bg()
  // 时间轴
  arr(20, 150, 600, 150, lw: 0.9, scale: 0.35)
  txt(610, 158, $t$, px: 21, style: "italic")
  // 正常-故障-正常波形
  pl(((20, 130), (240, 130), (240, 90), (370, 90), (370, 130), (620, 130)), lw: 1.1)
  // 顶部 MTTR
  arr(240, 60, 370, 60, lw: 0.9, both: true, scale: 0.3)
  txt(300, 44, [MTTR], px: 21)
  // 下方 MTTF / MTBF
  arr(20, 180, 240, 180, lw: 0.9, both: true, scale: 0.3)
  txt(120, 200, [MTTF], px: 21)
  arr(240, 180, 370, 180, lw: 0.9, both: true, scale: 0.3)
  arr(370, 180, 560, 180, lw: 0.9, both: true, scale: 0.3)
  txt(460, 200, [MTBF], px: 21)
  arr(20, 200, 560, 200, lw: 0.9, both: true, scale: 0.3)
  txt(100, 214, [MTBF], px: 21)
  // 竖虚线
  for x in (240, 370) {
    ln(x, 40, x, 210, lw: 0.7, dash: (3pt, 2pt))
  }
})
