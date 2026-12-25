// 图 6.9  函数导数与极值（导数瞬时斜率）
// 原图 709×580
#import "_kit.typ": *
#fig(709, 580, wcm: 10, h => {
  let (P, circle, txt, arr, ln, curve) = (h.P, h.circle, h.txt, h.arr, h.ln, h.curve)
  let green = rgb("#1f7a3a")
  let redc = rgb("#e02020")
  let o = (86, 512)
  arr(o, (86, 8), col: ink, t: 1.3pt, scale: 0.45)
  arr(o, (690, 512), col: ink, t: 1.3pt, scale: 0.45)
  txt(10, 26, [$f(x)$], size: 12pt, anchor: "west")
  txt(676, 548, [$x$], size: 12pt)
  // 函数曲线采样（Catmull-Rom 平滑）
  let pts = ((137, 468), (168, 410), (200, 340), (232, 270), (258, 220), (282, 244), (312, 300), (350, 360), (395, 392), (432, 398), (475, 385), (515, 358), (550, 318), (578, 268), (600, 180))
  curve(pts, stroke: st(ink, 1.8pt))
  // 极大点 / 极小点
  circle(258, 220, 7, fill: green)
  circle(432, 398, 7, fill: green)
  ln((180, 222), (420, 222), stroke: st(green, 1.6pt))
  ln((340, 400), (490, 400), stroke: st(green, 1.6pt))
  // 红色切线与切点
  circle(560, 300, 7, fill: redc)
  ln((500, 422), (618, 162), stroke: st(redc, 1.6pt))
})
