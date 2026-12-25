// 图 6.5  平面旋转与极坐标
// 原图 709×580
#import "_kit.typ": *
#fig(709, 580, wcm: 10, h => {
  let (P, circle, txt, arr, ln, arc, pl) = (h.P, h.circle, h.txt, h.arr, h.ln, h.arc, h.pl)
  let o = (96, 510)
  // 坐标轴
  arr(o, (90, 24), col: ink, t: 1.3pt, scale: 0.45)
  arr(o, (676, 510), col: ink, t: 1.3pt, scale: 0.45)
  txt(84, 42, [$Y$], size: 12pt)
  txt(690, 520, [$X$], size: 12pt)
  txt(14, 536, [$(0,0)$], size: 11pt, anchor: "west")
  let pp = (528, 374)
  let pq = (424, 206)
  // 向量 r 与 P
  arr(o, pq, col: ink, t: 1.6pt, scale: 0.5)
  arr(o, pp, col: ink, t: 1.6pt, scale: 0.5)
  circle(pp.at(0), pp.at(1), 5, fill: ink)
  circle(pq.at(0), pq.at(1), 5, fill: ink)
  txt(336, 314, [$r$], size: 12pt)
  txt(540, 372, [$P(x, y)$], size: 11pt, anchor: "west")
  txt(438, 190, [$P'(x', y')$], size: 11pt, anchor: "west")
  // P' 到 P 的虚线（垂直）
  ln(pq, pp, stroke: st(ink, 1.3pt, dash: "dashed"))
  // 原点到 PP' 直线的垂线（虚线）
  let foot = (476, 290)
  arr(o, foot, col: ink, t: 1.4pt, scale: 0.5, dash: "dashed")
  // 直角标记
  pl(((466, 280), (476, 290), (486, 280)), stroke: st(ink, 1.2pt))
  // 角度弧：alpha（X 轴到 P 方向）
  arc(o.at(0), o.at(1), 150, -19.3, 0, stroke: st(ink, 1.4pt))
  pl(((236, 478), (230, 500), (214, 492)), fill: ink, stroke: none, close: true)
  txt(296, 452, [$alpha$], size: 12pt)
  // theta（r 到垂线方向）
  arc(o.at(0), o.at(1), 178, -42.8, -30, stroke: st(ink, 1.4pt))
  pl(((302, 288), (286, 278), (308, 266)), fill: ink, stroke: none, close: true)
  txt(360, 292, [$theta$], size: 12pt)
})
