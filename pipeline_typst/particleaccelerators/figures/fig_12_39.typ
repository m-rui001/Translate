// =====================================================================
// 图 12.40  初始分布：上=水平角 T0、中=垂直角 P0 的高斯分布；
//            下=表 12.14 MCOBJET 定义的均匀动量分布 dp/p
// 原图：fig_12_39.png（213×404 px，三个上下排列直方图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 404, wcm: 8.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 404, fill: white, stroke: none)
  let x0 = 20
  let x1 = 206
  let cy = 58
  // 1) 水平角 T0 高斯（红）
  rect(x0, 12, x1, 104, fill: none, stroke: 0.6pt)
  let g1 = ((24, 52), (40, 56), (60, 48), (80, 36), (100, 22), (112, 14), (124, 12), (136, 16), (148, 26), (168, 40), (188, 48), (204, 52))
  curve(g1, stroke: st(rgb("#c02020"), 1.0pt))
  txt(x0 + 3, 18, [T0 (mrad)], size: 5.5pt, anchor: "left")
  // 2) 垂直角 P0 高斯（蓝）
  rect(x0, 128, x1, 220, fill: none, stroke: 0.6pt)
  let g2 = ((24, 168), (44, 172), (64, 164), (84, 150), (96, 134), (108, 130), (120, 134), (136, 148), (156, 162), (176, 170), (204, 168))
  curve(g2, stroke: st(rgb("#1f4fa8"), 1.0pt))
  txt(x0 + 3, 134, [P0 (mrad)], size: 5.5pt, anchor: "left")
  // 3) 均匀动量分布 dp/p（黑，平顶）
  rect(x0, 244, x1, 336, fill: none, stroke: 0.6pt)
  pl(((30, 328), (36, 276), (90, 274), (180, 276), (186, 328)), stroke: st(ink, 1.0pt))
  txt(x0 + 3, 250, [dp/p], size: 5.5pt, anchor: "left")
  // 轴标签
  txt((x0 + x1) / 2, 394, [数值], size: 6pt)
  txt(6, 180, [计数], size: 5.5pt, angle: -90deg)
})
