// 图 17.3  俯视图中的机器人腿：末端执行器 (x, y) 位置与各关节 j2–j4
// 原图 886×892
#import "_kit.typ": *
#fig(886, 892, wcm: 12, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let gray = rgb("#7f7f7f")
  let red = rgb("#e02020")
  // 坐标轴
  arr((780, 820), (6, 820), col: blk, t: 7pt, scale: 0.6)
  arr((780, 820), (780, 10), col: blk, t: 7pt, scale: 0.6)
  txt(862, 826, [$j_1$], size: 30pt)
  txt(18, 862, [$Y$], size: 30pt)
  txt(852, 28, [$X$], size: 30pt)
  // 基座圆
  circle(780, 820, 28, fill: white, stroke: st(blk, 3pt))
  // 腿（粗灰线）
  let d1 = (582, 218)
  ln((782, 814), d1, stroke: st(gray, 10pt))
  // 末端红点
  circle(d1.at(0), d1.at(1), 19, fill: red, stroke: st(blk, 2pt))
  // 投影虚线
  ln(d1, (860, 218), stroke: st(rgb("#b0b0b0"), 2.4pt, dash: "dotted"))
  ln(d1, (582, 800), stroke: st(rgb("#b0b0b0"), 2.4pt, dash: "dotted"))
  txt(670, 218, [$(x, y)$], size: 30pt)
  // 关节刻度条（垂直于腿的白色小矩形）
  let dir = (d1.at(0) - 780, d1.at(1) - 820)
  let len = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / len
  let uy = dir.at(1) / len
  let nx = -uy
  let ny = ux
  let tick(t, half) = {
    let cx = 780 + dir.at(0) * t
    let cy = 820 + dir.at(1) * t
    pl(((cx - nx * 26 - ux * 7, cy - ny * 26 - uy * 7), (cx + nx * 26 - ux * 7, cy + ny * 26 - uy * 7),
        (cx + nx * 26 + ux * 7, cy + ny * 26 + uy * 7), (cx - nx * 26 + ux * 7, cy - ny * 26 + uy * 7)),
      fill: white, stroke: st(blk, 2.4pt), close: true)
  }
  tick(0.34, 1)
  tick(0.51, 1)
  tick(0.68, 1)
  tick(0.84, 1)
  txt(808, 620, [$j_2$], size: 30pt)
  txt(706, 456, [$j_3$], size: 30pt)
  txt(648, 302, [$j_4$], size: 30pt)
  // q1 角弧（虚线）
  let arc-pts = ()
  for i in range(0, 25) {
    let a = 180 + (282 - 180) * i / 24
    arc-pts.push((780 + 385 * calc.cos(a * 1deg), 820 + 385 * calc.sin(a * 1deg)))
  }
  // 注意屏幕坐标 y 向下：角度从 180°(左) 到约 282°(上偏右)
  for i in range(0, 24) {
    if calc.rem(i, 2) == 0 {
      ln(arc-pts.at(i), arc-pts.at(i + 1), stroke: st(blk, 3pt))
    }
  }
  // 箭头
  arr(arc-pts.at(22), (632, 448), col: blk, t: 3.4pt, scale: 0.65)
  txt(718, 330, [$q_1$], size: 30pt)
  // Motor Axis 箭头
  arr((526, 690), (446, 272), col: blk, t: 4pt, scale: 0.65)
  // 文字说明
  txt(390, 468, "电机轴（长度 mx）", size: 27pt)
  txt(386, 542, "定义基于腿的长度", size: 27pt)
  txt(386, 574, "执行器旋转", size: 27pt)
})
