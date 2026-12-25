// =====================================================================
// 图 12.3  二维均匀束流横截面及其投影密度
// 原图：fig_12_2.png（213×139 px）：均匀方斑，右侧/上方为均匀投影直方图。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 139, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 139, fill: white, stroke: none)
  let x0 = 26
  let x1 = 150
  let y0 = 12
  let y1 = 118
  // 主图：均匀方斑（点阵状）
  rect(x0 + 22, y0 + 18, x1 - 22, y1 - 18, fill: rgb("#e8e8e8"), stroke: st(rgb("#888888"), 0.5pt))
  for i in range(0, 11) {
    for j in range(0, 8) {
      circle(x0 + 28 + i * 7.4, y0 + 24 + j * 7.4, 1.2, fill: rgb("#333333"), stroke: none)
    }
  }
  // 右侧投影（均匀直方图）
  ln((x1 + 10, y0 + 15), (x1 + 10, y1 - 12), stroke: 0.7pt)
  ln((x1 + 10, y1 - 12), (x1 + 56, y1 - 12), stroke: 0.7pt)
  rect(x1 + 10, y0 + 18, x1 + 50, y1 - 18, fill: rgb("#d0d0d0"), stroke: st(ink, 0.7pt))
  // 上方投影（均匀直方图）
  ln((x0 + 18, y0 - 4), (x0 + 18, y1 - 22), stroke: 0.7pt)
  ln((x0 + 18, y1 - 22), (x1 - 18, y1 - 22), stroke: 0.7pt)
  rect(x0 + 22, y1 - 30, x1 - 22, y1 - 18, fill: rgb("#d0d0d0"), stroke: st(ink, 0.7pt))
  // 轴标签
  txt((x0 + x1) / 2, y1 + 10, [x (mm)], size: 5.5pt)
  txt(9, (y0 + y1) / 2, [y (mm)], size: 5.5pt, angle: -90deg)
  txt((x0 + x1) / 2, 4, [g(x)], size: 5pt)
  txt(x1 + 34, y0 + 8, [h(y)], size: 5pt)
})
