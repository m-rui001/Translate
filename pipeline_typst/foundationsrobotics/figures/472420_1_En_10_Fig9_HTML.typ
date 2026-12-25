// 图 10.9  2 自由度串联机械臂的几何与质量参数
// 原图 886×1164（连杆、质心、连杆长度与关节角标注）
#import "_kit.typ": *
#fig(886, 1164, wcm: 12, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc)
  let blk = rgb("#111111")
  let red = rgb("#e02020")
  let lw = st(blk, 1.8pt)
  // 基座方块（左下，带接地斜线）
  rect(22, 942, 285, 1138, fill: white, stroke: lw)
  for i in range(0, 4) {
    ln((28 + i * 28, 1138), (52 + i * 28, 1138), stroke: lw)
    ln((28 + i * 28, 1138), (10 + i * 28, 1160), stroke: lw)
  }
  // 关键点
  let O1 = (155, 1040)
  let J2 = (592, 590)
  let EE = (250, 72)
  // 两连杆方向单位向量与法向
  let dir1 = (0.697, -0.717)
  let n1 = (0.717, 0.697)
  let dir2 = (-0.549, -0.836)
  let n2 = (0.836, -0.549)
  // 连杆绘制：两条平行边 + 端部圆帽
  let link(a, b, d, n, hw) = {
    let a1 = (a.at(0) + n.at(0) * hw, a.at(1) + n.at(1) * hw)
    let a2 = (a.at(0) - n.at(0) * hw, a.at(1) - n.at(1) * hw)
    let b1 = (b.at(0) + n.at(0) * hw, b.at(1) + n.at(1) * hw)
    let b2 = (b.at(0) - n.at(0) * hw, b.at(1) - n.at(1) * hw)
    pl((a1, b1), stroke: lw)
    pl((a2, b2), stroke: lw)
    circle(a.at(0), a.at(1), hw, fill: white, stroke: lw)
    circle(b.at(0), b.at(1), hw, fill: white, stroke: lw)
  }
  // 连杆 1：O1 -> J2，半宽 47
  link(O1, J2, dir1, n1, 47)
  // 连杆 2：J2 -> EE，半宽 52
  link(J2, EE, dir2, n2, 52)
  // 关节 2 内圈
  circle(J2.at(0), J2.at(1), 38, fill: white, stroke: lw)
  circle(J2.at(0), J2.at(1), 16, fill: blk, stroke: none)
  // 基座关节
  circle(O1.at(0), O1.at(1), 47, fill: white, stroke: lw)
  circle(O1.at(0), O1.at(1), 20, fill: blk, stroke: none)
  // 末端黑点
  circle(EE.at(0) + 2, EE.at(1) - 2, 14, fill: blk, stroke: none)
  // 连杆中心虚线
  let dash = (dash: "dashed",)
  ln(O1, J2, stroke: st(blk, 1.2pt, dash: "dashed"))
  ln(J2, EE, stroke: st(blk, 1.2pt, dash: "dashed"))
  ln(J2, (886, 590), stroke: st(blk, 1.2pt, dash: "dashed"))
  // 质心
  let C1 = (388, 772)
  let C2 = (434, 350)
  circle(C1.at(0), C1.at(1), 16, fill: red, stroke: none)
  circle(C2.at(0), C2.at(1), 16, fill: red, stroke: none)
  txt(335, 840, [$m_1$], size: 16pt, style: "italic")
  txt(440, 300, [$m_2$], size: 16pt, style: "italic")
  // 质心连线（虚线）
  ln((305, 700), (470, 842), stroke: st(blk, 1.2pt, dash: "dashed"))
  ln((378, 258), (488, 438), stroke: st(blk, 1.2pt, dash: "dashed"))
  // 长度标注箭头
  // l1（连杆 1 右下侧）
  let p(d, off) = (d.at(0) + n1.at(0) * off, d.at(1) + n1.at(1) * off)
  arr(p(O1, 105), p(J2, 105), col: blk, t: 1.5pt, scale: 0.5, both: true)
  txt(438, 880, [$l_1$], size: 16pt, style: "italic")
  // r1（连杆 1 左上侧，从基座关节到质心 1）
  let q(d, off) = (d.at(0) - n1.at(0) * off, d.at(1) - n1.at(1) * off)
  arr(q(O1, 100), q(C1, 100), col: blk, t: 1.5pt, scale: 0.5, both: true)
  txt(196, 848, [$r_1$], size: 16pt, style: "italic")
  // l2（连杆 2 左上侧）
  let p2(d, off) = (d.at(0) + n2.at(0) * off, d.at(1) + n2.at(1) * off)
  arr(p2(EE, 105), p2(J2, 105), col: blk, t: 1.5pt, scale: 0.5, both: true)
  txt(300, 392, [$l_2$], size: 16pt, style: "italic")
  // r2（连杆 2 右侧，从关节 2 到质心 2）
  let q2(d, off) = (d.at(0) - n2.at(0) * off, d.at(1) - n2.at(1) * off)
  arr(q2(J2, 100), q2(C2, 100), col: blk, t: 1.5pt, scale: 0.5, both: true)
  txt(430, 520, [$r_2$], size: 16pt, style: "italic")
  // 坐标轴 x, y
  arr(O1, (590, 1040), col: blk, t: 1.8pt, scale: 0.55)
  txt(622, 1040, [$x$], size: 16pt, style: "italic")
  arr(O1, (155, 680), col: blk, t: 1.8pt, scale: 0.55)
  txt(122, 640, [$y$], size: 16pt, style: "italic")
  // 关节角 theta1 弧
  arc(O1.at(0), O1.at(1), 405, -46, 0, stroke: st(blk, 1.5pt))
  txt(520, 918, [$theta_1$], size: 16pt, style: "italic")
  // 关节角 theta2 弧
  arc(J2.at(0), J2.at(1), 300, -123.4, 0, stroke: st(blk, 1.5pt))
  txt(676, 396, [$theta_2$], size: 16pt, style: "italic")
  // 重力加速度 g 向下
  arr((40, 395), (40, 602), col: blk, t: 1.8pt, scale: 0.55)
  txt(18, 398, [$g$], size: 16pt, style: "italic")
  // 图例
  rect(485, 30, 835, 140, fill: white, stroke: lw)
  circle(510, 72, 15, fill: red, stroke: none)
  txt(545, 72, [质心], size: 16pt, anchor: "west", style: "italic")
})
