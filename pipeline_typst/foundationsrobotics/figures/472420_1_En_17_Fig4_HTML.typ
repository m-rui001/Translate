// 图 17.4  平面四连杆机械臂几何关系（原图 1358×1003）
// 语义：上半幅为「z 轴 + 四段连杆 a1–a4」的平面臂，标注关节 j1–j4、转角 q2–q4、
//       末端 EE (mx, z) 以及各段的水平/竖直投影 w2–w4、h2–h4；
//       下方两幅小图把第 3、4 段单独抽出，说明其倾角为 q2+q3 与 q2+q3+q4。
#import "_kit.typ": *

#fig(1358, 1003, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, arr, pl, arc, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.arr, h.pl, h.arc, h.txt, h.curve)
  rect(0, 0, 1358, 1003, fill: white)
  let blk = rgb("#111111")
  let link = rgb("#7a7a7a")
  let blue = rgb("#2a6fb0")
  let green = rgb("#4a9a3a")
  let red = rgb("#d62728")
  let gray_t = rgb("#555555")
  let dblue = (dash: "dashed",)
  let dgreen = (dash: "dashed",)
  let dblk = (dash: "dashed",)

  // ---------- 世界 z 轴与原点 ----------
  arr((44, 610), (44, 70), col: blk, t: 4pt, scale: 0.7)
  txt(60, 44, [$z$], size: 17pt, fill: blk)
  rect(36, 500, 52, 552, fill: white, stroke: st(blk, 1.6pt), radius: 4pt)
  txt(30, 520, [$0$], size: 14pt, fill: blk, anchor: "east")
  txt(82, 468, [$j_1$], size: 15pt, fill: blk, anchor: "west")

  // 关节位置
  let J2 = (430, 520)
  let J3 = (700, 290)
  let J4 = (1015, 470)
  let EE = (1190, 690)

  // 连杆（灰色粗线 + 灰色箭头）
  ln((52, 520), J2, stroke: st(link, 7pt))
  ln(J2, J3, stroke: st(link, 7pt))
  ln(J3, J4, stroke: st(link, 7pt))
  ln(J4, EE, stroke: st(link, 7pt))
  // a1 上的箭头
  arr((300, 520), (308, 520), col: link, t: 7pt, scale: 1.4)
  // 连杆名称
  txt(230, 482, [$a_1$], size: 15pt, fill: blk)
  txt(552, 398, [$a_2$], size: 15pt, fill: blk)
  txt(908, 398, [$a_3$], size: 15pt, fill: blk)
  txt(1120, 566, [$a_4$], size: 15pt, fill: blk)

  // 关节圆圈
  circle(J2.at(0), J2.at(1), 22, fill: white, stroke: st(blk, 2.4pt))
  circle(J3.at(0), J3.at(1), 22, fill: white, stroke: st(blk, 2.4pt))
  circle(J4.at(0), J4.at(1), 22, fill: white, stroke: st(blk, 2.4pt))
  txt(400, 482, [$j_2$], size: 15pt, fill: blk)
  txt(672, 252, [$j_3$], size: 15pt, fill: blk)
  txt(1052, 438, [$j_4$], size: 15pt, fill: blk)

  // 末端 EE
  circle(EE.at(0), EE.at(1), 16, fill: red, stroke: st(blk, 2pt))
  txt(1232, 672, [$(m x, z)$], size: 14pt, fill: blk, anchor: "west")
  txt(1150, 728, [EE], size: 15pt, fill: red)
  txt(1190, 672, [$(m x, z)$], size: 14pt, fill: blk)

  // mx 尺寸线（顶部红色双向箭头）
  arr((60, 132), (1184, 132), col: red, t: 2.4pt, scale: 0.55, both: true)
  txt(624, 106, [$m x$], size: 16pt, fill: blk)

  // 蓝色水平投影 w2, w3, w4
  ln(J2, (700, 520), stroke: st(blue, 2.6pt, dash: "dashed"))
  ln((700, 520), J3, stroke: st(blue, 2.6pt, dash: "dashed"))
  txt(612, 550, [$w_2$], size: 15pt, fill: blue)

  ln(J3, (1015, 290), stroke: st(blue, 2.6pt, dash: "dashed"))
  ln((1015, 290), J4, stroke: st(blue, 2.6pt, dash: "dashed"))
  txt(950, 256, [$w_3$], size: 15pt, fill: blue)

  ln(J4, (1015, 650), stroke: st(blue, 2.6pt, dash: "dashed"))
  ln((1015, 650), (1190, 650), stroke: st(blue, 2.6pt, dash: "dashed"))
  txt(1074, 682, [$w_4$], size: 15pt, fill: blue)

  // 绿色竖直投影 h2, h3, h4
  ln((700, 520), J3, stroke: st(green, 2.6pt, dash: "dashed"))
  txt(722, 420, [$h_2$], size: 15pt, fill: green)
  ln((1015, 290), J4, stroke: st(green, 2.6pt, dash: "dashed"))
  txt(1040, 356, [$h_3$], size: 15pt, fill: green)
  ln(J4, (1015, 650), stroke: st(green, 2.6pt, dash: "dashed"))
  txt(970, 580, [$h_4$], size: 15pt, fill: green)

  // 角度弧与参考虚线
  // q2（j2 处：竖直虚线）
  ln(J2, (430, 380), stroke: st(blk, 1.8pt, dash: "dashed"))
  arr((466, 480), (554, 362), col: blk, t: 1.6pt, scale: 0.45)
  txt(590, 392, [$q_2$], size: 15pt, fill: blk)
  // q3（j3 处：沿 a2 延长虚线 + 弧）
  ln(J3, (826, 166), stroke: st(blk, 2pt, dash: "dashed"))
  curve(((760, 250), (812, 244), (818, 300), (786, 326)), stroke: st(blk, 1.8pt))
  arr((780, 320), (762, 344), col: blk, t: 1.6pt, scale: 0.45)
  txt(868, 246, [$q_3$], size: 15pt, fill: blk)
  // q4（j4 处：沿 a3 延长虚线 + 弧）
  ln(J4, (1250, 568), stroke: st(blk, 2pt, dash: "dashed"))
  curve(((1128, 540), (1164, 536), (1170, 570), (1142, 586)), stroke: st(blk, 1.8pt))
  arr((1152, 582), (1118, 566), col: blk, t: 1.6pt, scale: 0.45)
  txt(1186, 580, [$q_4$], size: 15pt, fill: blk)

  // ---------- 左小图：第 3 段 ----------
  let A0 = (100, 682)
  let A1 = (570, 930)
  circle(A0.at(0), A0.at(1), 24, fill: white, stroke: st(blk, 2.4pt))
  ln(A0, A1, stroke: st(link, 7pt))
  circle(A1.at(0), A1.at(1), 24, fill: white, stroke: st(blk, 2.4pt))
  ln(A0, (570, 690), stroke: st(blue, 2.6pt, dash: "dashed"))
  ln((570, 690), A1, stroke: st(green, 2.6pt, dash: "dashed"))
  txt(360, 660, [$w_3$], size: 15pt, fill: blue)
  txt(588, 810, [$h_3$], size: 15pt, fill: green)
  txt(280, 830, [$a_3$], size: 15pt, fill: blk)
  // 角度弧 q2+q3
  curve(((380, 700), (430, 690), (442, 744), (404, 782)), stroke: st(blk, 1.8pt))
  arr((412, 778), (392, 806), col: blk, t: 1.6pt, scale: 0.45)
  txt(330, 756, [$q_2 + q_3$], size: 14pt, fill: blk)

  // ---------- 右小图：第 4 段 ----------
  let B0 = (866, 690)
  let B1 = (1040, 922)
  circle(B0.at(0), B0.at(1), 24, fill: white, stroke: st(blk, 2.4pt))
  ln(B0, B1, stroke: st(link, 7pt))
  circle(B1.at(0), B1.at(1), 16, fill: red, stroke: st(blk, 2pt))
  ln(B0, (1050, 700), stroke: st(blue, 2.6pt, dash: "dashed"))
  ln((866, 690), (866, 842), stroke: st(green, 2.6pt, dash: "dashed"))
  txt(894, 660, [$w_4$], size: 15pt, fill: blue)
  txt(786, 788, [$h_4$], size: 15pt, fill: green)
  txt(804, 808, [$a_4$], size: 15pt, fill: blk)
  curve(((1010, 704), (1050, 696), (1036, 752), (992, 790)), stroke: st(blk, 1.8pt))
  arr((1004, 784), (962, 818), col: blk, t: 1.6pt, scale: 0.45)
  txt(1056, 776, [$q_2 + q_3 + q_4$], size: 14pt, fill: blk)
  txt(1072, 942, [$(m x, z)$], size: 14pt, fill: blk, anchor: "west")
  txt(1000, 976, [EE], size: 15pt, fill: red)
})
