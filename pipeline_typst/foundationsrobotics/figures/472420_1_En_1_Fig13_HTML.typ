// 图 1.13  佩戴头部机械装置的女子（原图 1181×837，黑白照片矢量示意近似）
// 语义：浅灰白背景的黑白侧面肖像：女子盘发、面朝右，头上戴金属头箍与多根连杆/线缆，
//       颈后与肩部悬挂电机与电路盒，导线垂落；无文字标注。
#import "_kit.typ": *

#fig(1181, 837, wcm: 13.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt, h.curve)
  // 背景（浅灰渐变用色带近似）
  rect(0, 0, 1181, 837, fill: rgb("#e6e6e5"))
  for i in range(0, 10) {
    rect(0, i * 84, 1181, i * 84 + 84, fill: rgb("#ececeb"), stroke: none)
  }

  let skin = rgb("#c9c9c6")
  let skin-d = rgb("#a3a3a0")
  let hair = rgb("#1f1e1c")
  let shirt = rgb("#181817")
  let metal = rgb("#7d7d7a")
  let metal-l = rgb("#c8c8c4")
  let metal-d = rgb("#4a4a47")

  // 身体/上衣（黑色 T 恤，背对镜头略侧）
  let body = (
    (404, 520), (452, 470), (520, 450), (590, 470), (648, 520), (690, 600),
    (742, 700), (794, 780), (820, 837), (350, 837), (332, 760), (344, 640),
  )
  curve(body, fill: shirt, stroke: st(rgb("#0d0d0c"), 1.6pt), close: true)
  // 肩/手臂轮廓（浅肤色）
  curve(((360, 700), (390, 646), (450, 636), (486, 680), (480, 760), (470, 837), (352, 837)), fill: skin-d, stroke: st(rgb("#777672"), 1.2pt), close: true)
  // 衣褶
  for i in range(0, 3) {
    curve(((430 + i * 40, 560), (410 + i * 40, 640), (430 + i * 44, 720)), stroke: st(rgb("#2a2a28"), 2pt))
  }

  // 颈部（深色金属环/颈托）
  pl(((520, 356), (588, 348), (600, 442), (556, 470), (512, 436)), fill: metal, stroke: st(metal-d, 1.6pt), close: true)
  curve(((536, 370), (540, 420), (556, 452)), stroke: st(metal-l, 3pt))
  // 颈托螺纹
  for i in range(0, 5) {
    ln((528, 382 + i * 14), (590, 376 + i * 14), stroke: st(metal-d, 1.4pt))
  }

  // 头部（侧面轮廓，朝右）
  let face = (
    (500, 150), (540, 110), (600, 96), (650, 110), (678, 150), (690, 190),
    (702, 214), (700, 236), (682, 250), (684, 276), (672, 300), (650, 316),
    (636, 350), (610, 382), (572, 396), (536, 380), (506, 344), (488, 290),
    (484, 228),
  )
  curve(face, fill: skin, stroke: st(rgb("#8d8d89"), 1.4pt), close: true)
  // 面部亮部
  ellipse(598, 190, 46, 34, fill: rgb("#d8d8d5"), stroke: none)
  // 耳朵
  ellipse(578, 262, 16, 22, fill: skin, stroke: st(rgb("#888884"), 1.2pt))
  // 闭眼/睫毛线
  curve(((646, 214), (664, 210), (678, 216)), stroke: st(rgb("#2a2a28"), 2pt))
  // 眉毛
  curve(((640, 190), (660, 182), (682, 186)), stroke: st(rgb("#3a3a38"), 2.4pt))
  // 嘴唇
  curve(((636, 322), (660, 320), (676, 326)), stroke: st(rgb("#4a4a47"), 2.2pt))
  // 发髻（高盘发）
  circle(416, 156, 74, fill: hair, stroke: st(rgb("#0d0d0c"), 1.6pt))
  ellipse(432, 150, 58, 48, fill: rgb("#2e2d2b"), stroke: none)
  // 头发覆盖头顶向后
  let hairline = (
    (486, 270), (476, 210), (494, 156), (536, 112), (596, 88), (652, 92),
    (684, 128), (684, 170), (656, 130), (610, 114), (556, 122), (516, 164), (500, 226),
  )
  curve(hairline, fill: hair, stroke: st(rgb("#0d0d0c"), 1.4pt), close: true)
  // 发丝高光
  for pts in (
    ((500, 150), (540, 116), (590, 100)),
    ((512, 190), (546, 146), (592, 128)),
  ) {
    curve(pts, stroke: st(rgb("#4a4946"), 2pt))
  }

  // ---------- 头部机械装置 ----------
  // 头箍（沿额头/头顶的黑色带）
  curve(((486, 238), (488, 160), (536, 106), (600, 88), (660, 106), (696, 164)), stroke: st(rgb("#161615"), 8pt))
  curve(((520, 210), (556, 168), (606, 148), (656, 164), (684, 212)), stroke: st(rgb("#333331"), 3pt))
  // 额前金属板与横向连杆
  pl(((660, 186), (748, 176), (756, 198), (668, 210)), fill: metal-l, stroke: st(metal-d, 1.4pt), close: true)
  // 面颊/嘴部连杆
  ln((676, 204), (736, 214), stroke: st(metal-d, 5pt))
  ln((676, 204), (736, 214), stroke: st(metal-l, 2pt))
  circle(736, 214, 8, fill: metal-l, stroke: st(metal-d, 1.2pt))
  // 下颌托架（黑色）
  pl(((530, 332), (622, 338), (668, 366), (644, 410), (566, 408), (522, 372)), fill: rgb("#1a1a19"), stroke: st(rgb("#0d0d0c"), 1.6pt), close: true)
  // 后脑横向金属杆（多根）
  let bar(y0, y1, x1) = {
    ln((318, y0), (x1, y1), stroke: st(metal-d, 9pt))
    ln((318, y0), (x1, y1), stroke: st(metal-l, 4pt))
  }
  bar(274, 286, 566)
  bar(300, 322, 604)
  bar(250, 224, 538)
  // 杆上滑座与接头（深色方块）
  for (x, y, w, h) in ((322, 262, 42, 34), (388, 274, 34, 40), (462, 250, 38, 36), (416, 300, 30, 30)) {
    rect(x, y, x + w, y + h, fill: rgb("#2c2c2a"), stroke: st(rgb("#0d0d0c"), 1.4pt), radius: 3pt)
  }
  // 耳后竖板
  pl(((486, 260), (520, 250), (530, 336), (500, 346)), fill: metal-l, stroke: st(metal-d, 1.4pt), close: true)
  // 颈侧电机
  rect(540, 396, 622, 456, fill: metal, stroke: st(metal-d, 1.6pt), radius: 4pt)
  rect(548, 404, 592, 448, fill: rgb("#2c2c2a"), stroke: st(rgb("#0d0d0c"), 1.2pt))
  circle(596, 436, 16, fill: metal-l, stroke: st(metal-d, 1.4pt))
  circle(596, 436, 5, fill: rgb("#2c2c2a"), stroke: none)
  // 肩前电子盒
  rect(680, 500, 790, 566, fill: metal-l, stroke: st(metal-d, 1.6pt), radius: 4pt)
  rect(700, 510, 742, 552, fill: rgb("#dcdcd8"), stroke: st(metal-d, 1.2pt))
  ln((748, 548), (806, 524), stroke: st(metal-d, 4pt))
  // 线缆（黑色细线长垂）
  let wires = (
    (((330, 280), (300, 360), (296, 460), (284, 560), (294, 660), (268, 740), (272, 837)), 2.6pt),
    (((360, 300), (350, 400), (378, 500), (366, 600), (392, 700), (378, 820), (396, 837)), 2.2pt),
    (((370, 316), (410, 420), (420, 520), (438, 620), (428, 720), (452, 837)), 2.4pt),
    (((620, 450), (596, 520), (592, 600), (612, 700), (640, 790), (668, 837)), 3.0pt),
    (((676, 520), (652, 590), (660, 690), (700, 770), (736, 837)), 2.6pt),
    (((700, 548), (732, 600), (748, 690), (772, 780), (800, 837)), 2.2pt),
    (((540, 440), (520, 500), (508, 580), (498, 660), (494, 760), (512, 837)), 2.6pt),
  )
  for (pts, w) in wires {
    curve(pts, stroke: st(rgb("#181817"), w))
  }
  // 线缆上的小卡扣
  for (x, y) in ((300, 480), (384, 560), (600, 560), (508, 620), (660, 640), (744, 700)) {
    rect(x - 9, y - 5, x + 9, y + 5, fill: rgb("#2c2c2a"), stroke: st(rgb("#0d0d0c"), 1pt), radius: 2pt)
  }
})
