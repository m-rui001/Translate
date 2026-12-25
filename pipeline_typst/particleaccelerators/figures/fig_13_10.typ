// =====================================================================
// 图 13.11  SPES II QDD 谱仪：三条不同参考动量光轴从目标（CIBLE）
//            经 CONCORDE 四极、A1/A2 偶极到达焦面
// 原图：fig_13_10.png（1358×761 px，工程布局线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1358, 761, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 1358, 761, fill: white, stroke: none)
  let cols = (rgb("#1f4fa8"), rgb("#2a8a3a"), rgb("#c02020"))
  // 目标点与三组光轴（不同动量、不同出射角）
  let T = (86, 300)
  let focal = ((1216, 600), (1216, 520), (1216, 440))
  for j in range(0, 3) {
    let dx = (j - 1) * 22
    let pts = ((T.at(0), T.at(1)), (210 + dx, T.at(1) - 14 + j * 8), (350 + dx, T.at(1) - 60 + j * 22),
               (520 + dx, 190 + j * 36), (760 + dx, 200 + j * 30), (980 + dx, 330 + j * 30),
               (1120, 430 + j * 40), (focal.at(j).at(0), focal.at(j).at(1)))
    curve(pts, stroke: st(cols.at(j), 0.8pt))
  }
  // CONCORDE 四极（大矩形极面 + 剖面线）
  rect(236, 150, 330, 432, fill: rgb("#ededed"), stroke: 0.9pt)
  for i in range(0, 28) {
    ln((240, 158 + i * 9.5), (326, 164 + i * 9.5), stroke: st(gray, 0.35pt))
  }
  txt(283, 470, [CONCORDE], size: 7pt)
  txt(283, 486, [(quadrupôle)], size: 6pt)
  // A1 偶极：大倾斜框（极面 + 磁轭）
  let A1 = ((430, 70), (760, 40), (840, 250), (510, 300))
  pl(A1, fill: rgb("#e3e3e3"), stroke: 1.0pt, close: true)
  for i in range(0, 30) {
    ln((446 + i * 11, 76 + i * -1), (540 + i * 11, 292 + i * -1.6), stroke: st(gray, 0.3pt))
  }
  txt(590, 40, [A1], size: 10pt)
  txt(590, 330, [(45 t)], size: 6.5pt)
  // A2 偶极
  let A2 = ((910, 260), (1230, 240), (1300, 460), (980, 490))
  pl(A2, fill: rgb("#e3e3e3"), stroke: 1.0pt, close: true)
  for i in range(0, 28) {
    ln((926 + i * 11, 266 + i * -0.6), (996 + i * 11, 484 + i * -0.6), stroke: st(gray, 0.3pt))
  }
  txt(1100, 530, [A2], size: 10pt)
  txt(1100, 550, [(60 t)], size: 6.5pt)
  // 焦面与探测器
  ln((1216, 380), (1262, 470), stroke: st(ink, 1.2pt))
  arr((1250, 620), (1290, 540), col: dred, t: 0.8pt)
  txt(1270, 470, [焦平面], size: 6.5pt)
  // 目标与标注
  circle(T.at(0), T.at(1), 3, fill: ink, stroke: none)
  arr((40, 340), (84, 305), col: ink, t: 0.7pt)
  txt(70, 352, [CIBLE], size: 7pt)
  txt(46, 660, [SPES II  (dipôle A1, A2 : 45 t, 60 t)], size: 6.5pt, anchor: "left")
  txt(46, 680, [+ CONCORDE  quadrupôle], size: 6.5pt, anchor: "left")
})
