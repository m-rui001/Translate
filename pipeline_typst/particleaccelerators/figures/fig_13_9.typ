// =====================================================================
// 图 13.10  入口、出口 EFB 按四次多项式建模设计的偶极磁体
//            （绿色磁轭/线圈、红色绕组，中央为束流气隙）
// 原图：fig_13_9.png（1358×837 px，彩色轴测图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1358, 837, wcm: 14)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 1358, 837, fill: white, stroke: none)
  // 轴测投影：把 (x, y, z) 映射到像素
  let Q(x, y, z) = (330 + 0.85 * x + 0.42 * y, 250 - 0.28 * x + 0.62 * y - 0.80 * z)
  let green = rgb("#3aa648")
  let dgreen = rgb("#1f7a30")
  let red = rgb("#c0392b")
  let pink = rgb("#e05a4a")
  let grayc = rgb("#b8b8b8")
  // 下层绿色磁轭板（长方体）
  pl((Q(20, 20, 0), Q(360, 20, 0), Q(360, 140, 0), Q(20, 140, 0)), fill: dgreen, stroke: 0.6pt, close: true)
  pl((Q(20, 140, 0), Q(360, 140, 0), Q(360, 140, 60), Q(20, 140, 60)), fill: green, stroke: 0.6pt, close: true)
  pl((Q(360, 20, 0), Q(360, 140, 0), Q(360, 140, 60), Q(360, 20, 60)), fill: rgb("#2a8a38"), stroke: 0.6pt, close: true)
  // 上层绿色磁轭板
  pl((Q(20, 20, 160), Q(360, 20, 160), Q(360, 140, 160), Q(20, 140, 160)), fill: green, stroke: 0.6pt, close: true)
  pl((Q(20, 140, 160), Q(360, 140, 160), Q(360, 140, 220), Q(20, 140, 220)), fill: rgb("#2a8a38"), stroke: 0.6pt, close: true)
  pl((Q(20, 20, 160), Q(360, 20, 160), Q(360, 20, 220), Q(20, 20, 220)), fill: rgb("#4cb85a"), stroke: 0.6pt, close: true)
  // 红色绕组：中间包围气隙的线圈（正面和顶面）
  pl((Q(40, 40, 60), Q(340, 40, 60), Q(340, 120, 60), Q(40, 120, 60)), fill: red, stroke: 0.6pt, close: true)
  for i in range(0, 11) {
    ln(Q(50 + i * 28, 40, 60), Q(50 + i * 28, 120, 60), stroke: st(rgb("#8a1f15"), 0.7pt))
  }
  // 气隙（白色长条）与极面
  pl((Q(90, 60, 90), Q(300, 60, 90), Q(300, 100, 90), Q(90, 100, 90)), fill: white, stroke: 0.7pt, close: true)
  pl((Q(90, 60, 90), Q(300, 60, 90), Q(300, 60, 120), Q(90, 60, 120)), fill: grayc, stroke: 0.5pt, close: true)
  // 磁极头（灰色块）
  pl((Q(90, 55, 60), Q(300, 55, 60), Q(300, 105, 60), Q(90, 105, 60)), fill: rgb("#8a8a8a"), stroke: 0.5pt, close: true)
  // 引出标注
  txt(520, 430, [线圈 (vert)], size: 7pt, fill: dgreen)
  txt(430, 580, [pôle], size: 6.5pt)
  txt(430, 620, [entrefer], size: 6.5pt)
  arr((600, 420), (690, 380), col: dgreen, t: 0.7pt)
  arr((450, 570), (560, 540), col: ink, t: 0.7pt)
  arr((470, 615), (590, 555), col: ink, t: 0.7pt)
})
