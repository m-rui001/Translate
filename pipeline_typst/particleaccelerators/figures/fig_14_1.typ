// =====================================================================
// 图 14.2  长度 L = s_f - s_i 的漂移段及 (s,z) 平面中直线轨迹投影，
//           轨迹与 s 轴夹角为 z'（代表 x' 或 y'）
// 原图：fig_14_1.png（213×146 px，线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 146, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 146, fill: white, stroke: none)
  // 坐标轴
  ln((20, 112), (204, 112), stroke: 0.7pt)
  ln((20, 112), (20, 14), stroke: 0.7pt)
  txt(206, 112, [s], size: 6pt)
  txt(14, 12, [z], size: 6pt)
  // 直线轨迹
  ln((40, 96), (184, 42), stroke: st(mblue, 1.0pt))
  // 起点/终点辅助虚线
  ln((40, 96), (40, 112), stroke: st(gray, 0.4pt, dash: "dashed"))
  ln((184, 42), (184, 112), stroke: st(gray, 0.4pt, dash: "dashed"))
  ln((40, 96), (40, 44), stroke: st(gray, 0.4pt, dash: "dashed"))
  ln((40, 44), (184, 42), stroke: st(gray, 0.4pt, dash: "dashed"))
  // 角 z'
  curve(((74, 90), (90, 86), (104, 82)), stroke: st(ink, 0.5pt))
  txt(92, 96, [z'], size: 6pt)
  // 尺寸标注
  arr((40, 28), (184, 28), col: ink, t: 0.5pt, both: true)
  txt(112, 20, [L = s_f − s_i], size: 5.5pt)
  txt(36, 122, [s_i], size: 5pt)
  txt(180, 122, [s_f], size: 5pt)
  txt(28, 42, [z_i], size: 5pt)
  txt(192, 40, [z_f], size: 5pt)
  txt(120, 70, [轨迹], size: 5pt, fill: mblue, angle: -20deg)
})
