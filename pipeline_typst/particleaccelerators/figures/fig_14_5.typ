// =====================================================================
// 图 14.6  偶极子 EFB 处的 B_y(s) 场衰减：铁轭 IRON、极面弧与
//           边缘场区中 B、B_s、B_y 分量
// 原图：fig_14_5.png（170×191 px，含坐标系）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(170, 191, wcm: 7)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 170, 191, fill: white, stroke: none)
  // 坐标轴 y (竖直) 与 s (水平)
  ln((26, 18), (26, 160), stroke: 0.7pt)
  ln((26, 100), (162, 100), stroke: 0.7pt)
  txt(20, 14, [y], size: 7pt)
  txt(160, 94, [s], size: 7pt)
  // 极面轮廓（上、下极靴）及铁轭
  pl(((26, 34), (62, 34), (74, 40), (80, 50), (88, 56), (98, 60), (104, 70), (106, 86), (108, 100),
      (106, 114), (104, 130), (98, 140), (88, 144), (80, 150), (74, 160), (62, 166), (26, 166)),
     stroke: st(ink, 0.9pt))
  // 磁力线（边缘场中的弧线）
  for r in range(0, 4) {
    curve(((72 + r * 9, 50), (86 + r * 8, 64), (94 + r * 8, 82), (96 + r * 8, 100), (94 + r * 8, 118), (86 + r * 8, 136), (72 + r * 9, 150)),
          stroke: st(gray, 0.4pt))
  }
  // B_y(s) 边缘衰减虚线
  curve(((74, 58), (96, 70), (116, 84), (132, 92), (150, 98), (162, 100)), stroke: st(mblue, 0.8pt, dash: "dashed"))
  txt(56, 80, [B_y(s)], size: 5.5pt, fill: mblue)
  // 矢量 B 与 B_s、B_y
  let v1 = (110, 64)
  arr((110, 78), (118, 54), col: ink, t: 0.7pt)
  txt(124, 52, [B], size: 6pt)
  arr((110, 78), (110, 46), col: ink, t: 0.4pt)
  txt(102, 42, [B_y], size: 5.5pt)
  arr((110, 78), (134, 78), col: ink, t: 0.4pt)
  txt(128, 84, [B_s], size: 5.5pt)
  // 下边缘矢量
  arr((112, 128), (106, 152), col: ink, t: 0.7pt)
  txt(112, 160, [B], size: 6pt)
  arr((112, 128), (112, 152), col: ink, t: 0.4pt)
  txt(102, 160, [B_y], size: 5pt)
  arr((112, 128), (136, 134), col: ink, t: 0.4pt)
  txt(132, 144, [B_s], size: 5pt)
  txt(36, 148, [铁], size: 6.5pt)
})
