// 图 8.16  四旋翼飞行器的惯性坐标系与机体坐标系
// 原图 1181×500
#import "_kit.typ": *
#fig(1181, 500, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, arc, curve, lines) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.arc, h.curve, h.lines)
  let redc = rgb("#e02020")
  let bluec = rgb("#1f4e9c")
  let green = rgb("#1f8a3c")
  let fs = 11pt
  // ================= 左：惯性坐标系 =================
  let o = (150, 380)
  // 水平椭圆（俯仰/偏航参考）
  ellipse(o.at(0), o.at(1), 138, 36, fill: none, stroke: st(ink, 1.2pt))
  // 惯性轴
  arr(o, (10, 330), col: bluec, t: 1.8pt, scale: 0.5)
  arr(o, (306, 330), col: bluec, t: 1.8pt, scale: 0.5)
  arr(o, (150, 14), col: bluec, t: 1.8pt, scale: 0.5)
  arr(o, (150, 480), col: bluec, t: 1.8pt, scale: 0.5)
  txt(6, 332, [$z_I$], size: fs, fill: bluec)
  txt(322, 330, [$x_I$], size: fs, fill: bluec)
  txt(158, 12, [$y_I$], size: fs, fill: bluec)
  // 姿态角弧
  arc(o.at(0), o.at(1), 106, -72, -16, stroke: st(redc, 1.8pt))
  txt(292, 230, [$phi$], size: 12pt, fill: redc)
  txt(392, 318, [$psi$], size: 12pt, fill: redc)
  // 机体朝向线
  arr(o, (250, 236), col: redc, t: 2pt, scale: 0.5)
  txt(262, 206, [$theta$], size: 12pt, fill: redc)
  // 标题
  lines(260, 10, ("惯性坐标系",), size: 11pt, anchor: "center")

  // ================= 右：机体坐标系 =================
  let c = (880, 250)
  // 机臂 X 形
  for (dx, dy) in ((-1, -1), (1, -1), (-1, 1), (1, 1)) {
    ln(c, (c.at(0) + dx * 150, c.at(1) + dy * 78), stroke: st(ink, 5pt))
    // 旋翼椭圆与推力箭头
    let rx = c.at(0) + dx * 150
    let ry = c.at(1) + dy * 78
    ellipse(rx, ry, 62, 14, fill: none, stroke: st(ink, 1.2pt))
    arr((rx, ry), (rx, ry - 56), col: bluec, t: 1.8pt, scale: 0.5)
  }
  // 编号与角速度
  txt(716, 116, [$f_1, omega_1$], size: 10pt)
  txt(1040, 112, [$f_2, omega_2$], size: 10pt)
  txt(706, 398, [$f_4, omega_4$], size: 10pt)
  txt(1036, 400, [$f_3, omega_3$], size: 10pt)
  // 机体轴
  arr(c, (c.at(0) - 170, c.at(1) + 40), col: bluec, t: 1.8pt, scale: 0.5)
  arr(c, (c.at(0) + 170, c.at(1) + 40), col: bluec, t: 1.8pt, scale: 0.5)
  arr(c, (c.at(0), c.at(1) + 130), col: bluec, t: 1.8pt, scale: 0.5)
  txt(c.at(0) + 176, c.at(1) + 36, [$x_B$], size: fs, fill: bluec)
  txt(c.at(0) - 188, c.at(1) + 40, [$y_B$], size: fs, fill: bluec)
  txt(c.at(0) + 16, c.at(1) + 150, [$z_B$], size: fs, fill: bluec)
  // 力矩箭头（红色）
  arc(c.at(0), c.at(1), 66, 20, 110, stroke: st(redc, 2pt))
  txt(c.at(0) + 106, c.at(1) - 22, [$tau_M$], size: 11pt, fill: redc)
  // 标题
  lines(880, 452, ("机体坐标系",), size: 11pt, anchor: "center")
})
