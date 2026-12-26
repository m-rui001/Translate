// 图 8.6  阿克曼驱动（双前轮转向）
// 原图 1358×844
#import "_kit.typ": *
#fig(1358, 844, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc, lines, curve) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc, h.lines, h.curve)
  // 尺寸标注
  ln((228, 10), (230, 130), stroke: st(ink, 1.4pt))
  ln((446, 10), (448, 130), stroke: st(ink, 1.4pt))
  arr((230, 56), (446, 56), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(338, 30, [$W$], size: 12pt)
  ln((0, 240), (55, 240), stroke: st(ink, 1.4pt))
  ln((0, 650), (55, 650), stroke: st(ink, 1.4pt))
  arr((28, 242), (28, 648), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(52, 448, [$B$], size: 12pt)
  // 车体
  ln((305, 200), (305, 660), stroke: st(ink, 1.5pt))
  ln((170, 200), (485, 200), stroke: st(ink, 1.5pt))
  ln((200, 650), (435, 650), stroke: st(ink, 1.5pt))
  // 前轮（两轮同向倾斜）
  ln((160, 260), (206, 158), stroke: st(ink, 11pt))
  ln((434, 246), (480, 148), stroke: st(ink, 11pt))
  // 后轮（两条竖轮）
  ln((128, 588), (128, 696), stroke: st(ink, 12pt))
  ln((498, 588), (498, 696), stroke: st(ink, 12pt))
  // 支架方块
  pl(((198, 190), (220, 190), (220, 214), (198, 214)), stroke: st(ink, 1.3pt), close: true)
  pl(((440, 190), (462, 190), (462, 214), (440, 214)), stroke: st(ink, 1.3pt), close: true)
  pl(((136, 636), (160, 636), (160, 660), (136, 660)), stroke: st(ink, 1.3pt), close: true)
  pl(((506, 636), (530, 636), (530, 660), (506, 660)), stroke: st(ink, 1.3pt), close: true)
  // 瞬时旋转中心
  let icr = (1340, 650)
  ln((188, 212), icr, stroke: st(ink, 1.2pt, dash: "dashed"))
  ln((456, 198), icr, stroke: st(ink, 1.2pt, dash: "dashed"))
  ln((305, 650), icr, stroke: st(ink, 1.2pt, dash: "dashed"))
  // 蓝色弧形箭头表示转向方向，箭头指向瞬时转动中心
  curve(((1292, 412), (1340, 470), (1358, 560), (1340, 646)), stroke: st(blue, 2pt), mark: (end: "stealth", scale: 0.7, fill: blue))
  // 瞬时转动中心处的夹角 φ
  arc(1100, 650, 100, -180, -133, stroke: st(ink, 1.3pt))
  txt(1052, 572, [$phi$], size: 12pt)
  // 文字与 Rr
  lines(850, 330, ("瞬时转动", "中心"), size: 13pt, anchor: "west")
  ln((305, 690), (305, 842), stroke: st(ink, 1.4pt))
  ln((1346, 690), (1346, 842), stroke: st(ink, 1.4pt))
  arr((307, 800), (1344, 800), col: ink, t: 1.2pt, scale: 0.45, both: true)
  txt(740, 770, [$R_r$], size: 12pt)
})
