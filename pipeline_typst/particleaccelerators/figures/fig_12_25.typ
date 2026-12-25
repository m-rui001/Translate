// =====================================================================
// 图 12.26  纳米探针离子束 QF-QD 终聚焦二阶消色差透镜原理方案
// 原图：fig_12_25.png（326×101 px）：物距 559 cm、间隙 4.9 cm、像距 25 cm
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 101, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 101, fill: white, stroke: none)
  // 光轴
  ln((8, 55), (320, 55), stroke: st(ink, 0.7pt, dash: "dashed"))
  // 四极 QF、QD（蓝框）
  rect(230, 10, 256, 94, fill: white, stroke: st(rgb("#2a3fd0"), 1.3pt))
  rect(262, 10, 282, 94, fill: white, stroke: st(rgb("#2a3fd0"), 1.3pt))
  txt(243, 4, [QF], size: 6pt)
  txt(272, 4, [QD], size: 6pt)
  // 物点与像点
  circle(18, 55, 2.5, fill: rgb("#c02020"), stroke: none)
  circle(304, 55, 2.5, fill: rgb("#c02020"), stroke: none)
  txt(10, 70, [物点], size: 5pt, anchor: "left")
  txt(304, 70, [像点], size: 5pt)
  // 光线：物→QF→QD→像
  for up in (1, -1) {
    curve(((18, 55), (120, 55 - up * 12), (228, 55 - up * 24)), stroke: st(rgb("#c03020"), 0.7pt))
    curve(((256, 55 - up * 24), (270, 55 - up * 12), (304, 55)), stroke: st(rgb("#c03020"), 0.7pt))
  }
  // 尺寸标注
  arr((18, 88), (230, 88), col: ink, t: 0.5pt, both: true, scale: 0.35)
  txt(124, 82, [559 cm], size: 5pt)
  arr((256, 88), (262, 88), col: ink, t: 0.5pt, both: true, scale: 0.3)
  txt(259, 98, [4.9 cm], size: 4.5pt)
  arr((282, 88), (304, 88), col: ink, t: 0.5pt, both: true, scale: 0.35)
  txt(293, 82, [25 cm], size: 5pt)
})
