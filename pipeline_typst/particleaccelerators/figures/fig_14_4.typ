// =====================================================================
// 图 14.5  左：调焦楔（ε<0，打开扇区增加水平聚焦）；
//           右：散焦楔（ε>0，关闭扇区降低水平聚焦）
// 原图：fig_14_4.png（327×99 px，两栏）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 99, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 99, fill: white, stroke: none)
  // ---- 左：调焦楔 ----
  let cx = 40
  let cy = 14
  // 扇形极区边界
  curve(((20, 82), (30, 56), (46, 40), (68, 30), (102, 22)), stroke: st(ink, 0.8pt))
  curve(((20, 90), (32, 68), (50, 54), (74, 46), (106, 38)), stroke: st(ink, 0.8pt))
  // 边缘楔角（两条斜边）
  ln((20, 82), (14, 90), stroke: st(ink, 0.8pt))
  ln((20, 90), (14, 82), stroke: st(ink, 0.8pt))
  txt(28, 80, [α], size: 5.5pt)
  // 粒子轨迹（蓝虚线）：负楔角，会聚（聚焦）
  curve(((6, 58), (36, 56), (70, 50), (104, 40)), stroke: st(mblue, 0.8pt, dash: "dashed"))
  curve(((6, 76), (36, 68), (70, 54), (104, 40)), stroke: st(mblue, 0.8pt, dash: "dashed"))
  txt(30, 24, [ε < 0], size: 6pt, fill: mblue)
  txt(56, 94, [(champ ajouté)], size: 4.8pt)
  // 尺寸 D 与偏转 x
  arr((22, 6), (102, 6), col: ink, t: 0.45pt, both: true)
  txt(62, 2, [D], size: 5pt)
  txt(112, 42, [x], size: 5pt)

  // ---- 右：散焦楔 ----
  curve(((186, 82), (198, 56), (214, 42), (238, 34), (276, 30)), stroke: st(ink, 0.8pt))
  curve(((186, 90), (198, 68), (216, 54), (240, 46), (276, 42)), stroke: st(ink, 0.8pt))
  ln((186, 82), (194, 90), stroke: st(ink, 0.8pt))
  ln((186, 90), (194, 82), stroke: st(ink, 0.8pt))
  txt(188, 80, [α], size: 5.5pt)
  curve(((172, 56), (204, 60), (238, 60), (276, 54)), stroke: st(mblue, 0.8pt, dash: "dashed"))
  curve(((172, 76), (204, 72), (238, 64), (276, 54)), stroke: st(mblue, 0.8pt, dash: "dashed"))
  txt(206, 24, [ε > 0], size: 6pt, fill: mblue)
  txt(222, 94, [(champ manquant)], size: 4.8pt)
  arr((188, 6), (274, 6), col: ink, t: 0.45pt, both: true)
  txt(230, 2, [D], size: 5pt)
  txt(282, 56, [x], size: 5pt)
})
