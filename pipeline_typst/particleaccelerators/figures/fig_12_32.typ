// =====================================================================
// 图 12.33  目标处的二维均匀束流横截面与投影直方图
// 原图：fig_12_32.png（213×145 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 145, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 145, fill: white, stroke: none)
  let x0 = 34
  let x1 = 154
  let y0 = 26
  let y1 = 114
  // 中央二维均匀方斑（彩色点阵）
  rect(x0 + 18, y0 + 8, x1 - 18, y1 - 8, fill: rgb("#f0e0e8"), stroke: st(rgb("#888888"), 0.5pt))
  for i in range(0, 9) {
    for j in range(0, 7) {
      circle(x0 + 26 + i * 8, y0 + 14 + j * 8, 1.2, fill: rgb("#c03050"), stroke: none)
    }
  }
  // 右侧投影（竖直均匀条）
  ln((x1 + 6, y0), (x1 + 6, y1), stroke: 0.6pt)
  ln((x1 + 6, y1), (x1 + 54, y1), stroke: 0.6pt)
  rect(x1 + 6, y0 + 8, x1 + 48, y1 - 8, fill: rgb("#d0d0d0"), stroke: st(ink, 0.7pt))
  // 上方投影（水平均匀条）
  ln((x0 + 12, y0 - 10), (x0 + 12, y1 - 10), stroke: 0.6pt)
  ln((x0 + 12, y1 - 10), (x1 - 12, y1 - 10), stroke: 0.6pt)
  rect(x0 + 18, y1 - 18, x1 - 18, y1 - 10, fill: rgb("#d0d0d0"), stroke: st(ink, 0.7pt))

  txt((x0 + x1) / 2, 138, [x (mm)], size: 5.5pt)
  txt(10, 70, [y (mm)], size: 5.5pt, angle: -90deg)
  txt((x0 + x1) / 2, 16, [x], size: 5pt)
  txt(x1 + 32, y0 - 2, [y], size: 5pt)
})
