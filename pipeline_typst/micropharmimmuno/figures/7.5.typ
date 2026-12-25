// =====================================================================
// 图 7.5 —— 耳部检查与分泌性感染：
//   (a) 耳镜下的鼓膜（红肿、可见脓点/气泡）；
//   (b) 耳部检查照片（耳镜锥管置入外耳道，见脓性分泌物）；
//   (c) 脓液革兰染色示意：粉色中性粒细胞背景中的革兰阳性球菌簇
//       （右上角放大：成簇的紫色球菌）
// 原图：7.5.png（630×365）；照片/显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 630
#let H = 365
#let k = kit(W, H, wcm: 13.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 耳镜下的鼓膜示意 =================
  // 黑色镜筒背景
  circle(85, 172, 80, fill: rgb("#1a1414"), stroke: st(rgb("#5a3a3a"), 3pt))
  // 鼓膜（粉红色圆盘，略偏下）
  circle(88, 184, 66, fill: rgb("#e0a898"), stroke: st(rgb("#a85a50"), 2.4pt))
  circle(84, 180, 58, fill: rgb("#eab8a8"), stroke: none)
  // 锤骨柄/光锥（白色反光）
  curve(((104, 138), (92, 154), (96, 176)), stroke: st(rgb("#c87868"), 3pt))
  curve(((112, 176), (98, 198), (82, 210), (64, 214)), stroke: st(rgb("#fbf4ec"), 7pt))
  // 充血血管纹（红）
  for i in range(6) {
    curve(((52 + i * 6, 152 + i * 3), (66 + i * 4, 166 + i * 4), (74 + i * 3, 184 + i * 4)), stroke: st(rgb("#c05048"), 2pt))
  }
  // 小脓点/气泡（黄白色小圆）
  for (dx, dy, r) in ((150, 152, 6), (156, 166, 5), (140, 132, 4.5), (54, 214, 6), (68, 224, 4.5)) {
    circle(dx, dy, r, fill: rgb("#f4e8a8"), stroke: st(rgb("#c0a040"), 1.2pt))
  }
  txt(85, 358, [(a)], size: 9pt)

  // ================= (b) 耳部检查照片示意 =================
  // 肤色背景（检查者手/面部）
  draw.rect(P(176, 106), P(322, 320), fill: rgb("#c89068"), stroke: none)
  // 背景较暗皮肤
  curve(((176, 106), (240, 104), (300, 116), (322, 150), (322, 320), (200, 320)), fill: rgb("#b88058"), stroke: none)
  // 头发（右侧深褐）
  for i in range(26) {
    let yy = 120 + i * 7
    curve(((262, yy), (286, yy + 6), (310, yy - 2), (322, yy + 4)), stroke: st(rgb("#3a2a1e"), 4pt))
  }
  // 耳廓（肉色椭圆轮廓）
  curve(((204, 158), (222, 136), (252, 132), (272, 152), (278, 196), (270, 242), (250, 274),
         (224, 280), (206, 258), (198, 214)),
        fill: rgb("#e0a880"), stroke: st(rgb("#a87048"), 2pt), close: true)
  // 耳甲腔（暗部）
  curve(((222, 190), (240, 172), (258, 184), (262, 216), (252, 246), (234, 252), (220, 232)),
        fill: rgb("#b87a58"), stroke: st(rgb("#8a5038"), 1.6pt), close: true)
  // 耳镜锥管（白色/金属，插入外耳道口）：梯形锥体
  pl(((200, 272), (236, 240), (250, 256), (224, 292)), fill: rgb("#e8e4dc"), stroke: st(rgb("#7a7068"), 2pt), close: true)
  pl(((206, 266), (232, 244), (240, 254), (218, 280)), fill: rgb("#f8f6f0"), stroke: none, close: true)
  // 锥管手柄/检查者手（左下白色手套）
  curve(((168, 268), (190, 250), (214, 262), (224, 292), (210, 316), (182, 314), (166, 294)),
        fill: rgb("#f0ece4"), stroke: st(rgb("#b0a898"), 1.8pt), close: true)
  draw.rect(P(176, 292), P(212, 320), fill: rgb("#f0ece4"), stroke: st(rgb("#b0a898"), 1.8pt))
  // 脓性分泌物（淡黄白色，自耳道口流出）
  curve(((238, 246), (252, 250), (262, 264), (258, 280), (246, 286), (236, 272)),
        fill: rgb("#f4e8b8"), stroke: st(rgb("#c8b070"), 1.6pt), close: true)
  // 白色棉签/引流条（左下）
  draw.rect(P(214, 300), P(268, 328), fill: rgb("#f4f0e8"), stroke: st(rgb("#c0b8a8"), 1.4pt))
  txt(248, 358, [(b)], size: 9pt)

  // ================= (c) 脓液革兰染色示意 + 放大插图 =================
  // 主图（含片背景淡黄白）
  draw.rect(P(352, 148), P(616, 322), fill: rgb("#fbf8e8"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  // 中性粒细胞（粉红/红色多叶核细胞，密布）
  for i in range(26) {
    let cx = 362 + calc.rem(i * 53, 246)
    let cy = 158 + calc.rem(i * 41, 156)
    circle(cx, cy, 15, fill: rgb("#e89088"), stroke: st(rgb("#c06a60"), 1.2pt))
    for (dx, dy) in ((-4, -3), (4, -4), (5, 4), (-3, 5), (0, 0)) {
      circle(cx + dx, cy + dy, 4.6, fill: rgb("#b84a88"), stroke: st(rgb("#8a2a60"), 0.8pt))
    }
  }
  // 胞外革兰阳性球菌簇（深紫小圆，成团散在）
  for (gx, gy) in ((400, 262), (466, 228), (530, 282), (582, 232), (430, 300), (562, 300), (378, 220)) {
    for i in range(11) {
      let a = i * 32.7deg
      let rr = 5 + calc.rem(i, 3) * 4.4
      circle(gx + rr * calc.cos(a), gy + rr * calc.sin(a), 2.4, fill: rgb("#5a2a8a"), stroke: none)
    }
  }
  // 红圈标出待放大区域 + 弯曲箭头指向放大插图
  circle(490, 198, 22, fill: none, stroke: st(rgb("#c03020"), 2pt))
  curve(((502, 178), (520, 140), (548, 76), (560, 52)), stroke: st(rgb("#d0d0d0"), 6pt))
  curve(((502, 178), (520, 140), (548, 76), (560, 52)), stroke: st(rgb("#8a8a8a"), 1.6pt))

  // 放大插图（右上）：粉底背景上成簇紫色球菌
  draw.rect(P(506, 6), P(602, 62), fill: rgb("#f4d8c8"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  for (gx, gy) in ((538, 26), (560, 20), (578, 34), (546, 44), (566, 44), (584, 22), (522, 40)) {
    for i in range(9) {
      let a = i * 40deg
      let rr = 3 + calc.rem(i, 3) * 3
      circle(gx + rr * calc.cos(a), gy + rr * calc.sin(a), 2.2, fill: rgb("#6a2a9a"), stroke: none)
    }
  }
  // 比例尺 10 µm
  draw.line(P(572, 300), P(600, 300), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(572, 294), P(572, 306), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(600, 294), P(600, 306), stroke: st(rgb("#2a2a2a"), 1.8pt))
  txt(586, 314, [10 µm], size: 8pt)
  txt(484, 358, [(c)], size: 9pt)
})
