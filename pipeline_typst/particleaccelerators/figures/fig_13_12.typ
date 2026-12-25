// =====================================================================
// 图 13.13  GANIL DESIR 实验厅 LP2IB HRS 示意图：束流线关于中距离
//            横向平面（M）对称；标注各磁铁元件 M、D、PQ、FS、MQ 等
// 原图：fig_13_12.png（1181×546 px，彩色三维示意图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1181, 546, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#let box3(cx, cy, w, h, col, lab, labcol) = {
  // 轴测长方体：正面 + 顶面
  let dx = 26
  let dy = -16
  pl(((cx - w / 2, cy - h / 2), (cx + w / 2, cy - h / 2), (cx + w / 2, cy + h / 2), (cx - w / 2, cy + h / 2)),
     fill: col, stroke: st(rgb("#444444"), 0.5pt), close: true)
  pl(((cx - w / 2, cy - h / 2), (cx - w / 2 + dx, cy - h / 2 + dy), (cx + w / 2 + dx, cy - h / 2 + dy), (cx + w / 2, cy - h / 2)),
     fill: rgb("#d8d8d8"), stroke: st(rgb("#444444"), 0.5pt), close: true)
  txt(cx, cy, lab, size: 12pt, fill: labcol, weight: "bold")
}

#context canvas({
  rect(0, 0, 1181, 546, fill: white, stroke: none)
  // 束流参考线（浅灰粗带）
  pl(((40, 470), (180, 432), (420, 388), (700, 300), (930, 210), (1130, 160)), stroke: st(rgb("#c8c8c8"), 10pt))
  // 各元件沿束线分布
  box3(110, 456, 70, 46, rgb("#e8e8e8"), [SD], mblue)
  box3(220, 424, 86, 56, rgb("#e8e8e8"), [D], mblue)
  box3(340, 398, 76, 46, rgb("#e8e8e8"), [PQ], dgreen)
  box3(450, 376, 76, 46, rgb("#f4e0c8"), [FS], orange)
  box3(570, 345, 70, 46, rgb("#e8e8e8"), [M], dred)
  box3(690, 308, 86, 52, rgb("#e8e8e8"), [MQ], ink)
  box3(810, 268, 86, 52, rgb("#e8e8e8"), [Q], mblue)
  box3(930, 228, 76, 46, rgb("#e8e8e8"), [SD], dgreen)
  box3(1040, 196, 76, 46, rgb("#f4e0c8"), [DS], orange)
  box3(1120, 170, 66, 42, rgb("#e8e8e8"), [D], mblue)
  // 竖直线与尺寸标注
  ln((580, 470), (580, 510), stroke: st(gray, 0.6pt, dash: "dashed"))
  txt(580, 524, [M : 平面图 médian (symétrie)], size: 7pt)
  txt(60, 30, [HRS-DESIR  (LP2IB, GANIL)], size: 9pt, anchor: "left")
  txt(60, 52, [ligne de 传输 en 3 spectromètres], size: 7pt, anchor: "left")
})
