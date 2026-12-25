// =====================================================================
// 图 14.7  离开中平面的场分量，在偶极末端边缘场区域（y>0）：
//           B_x 通过 v×B 分力对正电荷产生垂直偏转；边缘场聚焦/散焦示意
// 原图：fig_14_6.png（213×152 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 152, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 152, fill: white, stroke: none)
  // 磁铁边界与弯曲极面
  curve(((48, 20), (72, 28), (96, 46), (110, 70), (112, 94), (104, 112), (88, 124), (70, 132)),
        stroke: st(ink, 0.9pt))
  ln((18, 20), (48, 20), stroke: 0.8pt)
  ln((18, 132), (70, 132), stroke: 0.8pt)
  ln((18, 20), (18, 132), stroke: 0.8pt)
  // 两束轨迹（上、下）经过边缘区
  curve(((12, 62), (62, 62), (96, 66), (126, 74)), stroke: st(mblue, 0.8pt))
  curve(((12, 88), (62, 88), (96, 84), (126, 78)), stroke: st(mblue, 0.8pt))
  // 标注文本
  mono(62, 100, (
    [B_x, B_z  force],
    [vertical focusing],
    [horizontal defocusing],
  ), size: 4.8pt, lh: 9)
  mono(144, 34, (
    [B_x, B_z  force],
    [vertical],
    [defocusing],
    [horizontal],
    [focusing],
  ), size: 4.8pt, lh: 9)
  txt(18, 10, [EFB], size: 5.5pt)
  txt(100, 144, [edge field region], size: 5pt)
})
