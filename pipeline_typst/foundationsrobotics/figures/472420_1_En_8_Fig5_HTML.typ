// 图 8.5  两轮自行车机器人的车轮配置（单前轮转向）
// 原图 1358×912
#import "_kit.typ": *
#fig(1358, 912, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc, lines, curve) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc, h.lines, h.curve)
  // ---- 尺寸标注 W / B / Rr ----
  ln((228, 0), (230, 130), stroke: st(ink, 1.4pt))
  ln((446, 0), (448, 130), stroke: st(ink, 1.4pt))
  arr((230, 56), (446, 56), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(338, 30, [$W$], size: 12pt)
  ln((0, 298), (55, 298), stroke: st(ink, 1.4pt))
  ln((0, 650), (55, 650), stroke: st(ink, 1.4pt))
  arr((28, 300), (28, 648), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(52, 474, [$B$], size: 12pt)
  // ---- 车体线 ----
  ln((305, 0), (305, 660), stroke: st(ink, 1.5pt))
  ln((150, 298), (465, 298), stroke: st(ink, 1.5pt))
  ln((200, 650), (435, 650), stroke: st(ink, 1.5pt))
  // 前轮：倾斜（/），中心在 (305,298)
  ln((278, 348), (332, 250), stroke: st(ink, 11pt))
  // 后轮：竖直
  ln((305, 616), (305, 688), stroke: st(ink, 12pt))
  // 支架小方框
  pl(((300, 286), (322, 286), (322, 310), (300, 310)), stroke: st(ink, 1.3pt), close: true)
  pl(((307, 636), (330, 636), (330, 660), (307, 660)), stroke: st(ink, 1.3pt), close: true)
  // 前轮方向延长线
  ln((240, 425), (365, 190), stroke: st(ink, 1.3pt))
  // ---- 角度 phi（上）与 alpha（下） ----
  arc(305, 298, 90, -90, -65.5, stroke: st(ink, 1.3pt))
  txt(345, 118, [$phi$], size: 12pt)
  arc(305, 298, 90, 68, 90, stroke: st(ink, 1.3pt))
  txt(385, 338, [$alpha$], size: 12pt)
  // ---- 瞬时旋转中心与虚线 ----
  let icr = (1340, 650)
  ln((305, 298), icr, stroke: st(ink, 1.2pt, dash: "dashed"))
  ln((305, 650), icr, stroke: st(ink, 1.2pt, dash: "dashed"))
  // 蓝色弧形箭头表示转向方向，箭头指向瞬时转动中心
  curve(((1292, 412), (1340, 470), (1358, 560), (1340, 646)), stroke: st(blue, 2pt), mark: (end: "stealth", scale: 0.7, fill: blue))
  // 底部 phi 弧
  arc(1100, 650, 100, -180, -133, stroke: st(ink, 1.3pt))
  txt(1052, 572, [$phi$], size: 12pt)
  // ---- 文字与 Rr ----
  lines(860, 380, ("瞬时转动", "中心"), size: 13pt, anchor: "west")
  ln((305, 690), (305, 900), stroke: st(ink, 1.4pt))
  ln((1346, 690), (1346, 900), stroke: st(ink, 1.4pt))
  arr((307, 850), (1344, 850), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(740, 820, [$R_r$], size: 12pt)
})
