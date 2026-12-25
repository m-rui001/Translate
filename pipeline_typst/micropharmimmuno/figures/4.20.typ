// =====================================================================
// 图 4.20 —— 黄疸(jaundice)：肝脏炎症与胆红素升高导致的皮肤/巩膜黄染
// 原图：4.20.jpg（936×372）
// (a) 人体躯干解剖示意：健康肝脏 → 发炎肝脏（附图）
// (b) 黄疸体征照片（矢量示意近似）：面部黄染、巩膜黄染
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 372
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let skinb = rgb("#8a5a48")
#let skinb-d = rgb("#6e4436")
#let skinb-l = rgb("#a06a56")
#let hairc = rgb("#7a2a2a")
#let hair-d = rgb("#5a1e1e")
#let tie = rgb("#9a9ab0")
#let liver-c = rgb("#c04848")
#let liver-d = rgb("#8a2a2a")
#let gut = rgb("#c88a78")
#let gut-d = rgb("#9a5a4a")
#let inflam = rgb("#e07850")
#let inflam-d = rgb("#a04a28")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 躯干与肝脏 =================
  // ---- 头部（侧面，面朝左）----
  curve(((188, 28), (168, 34), (160, 54), (150, 70), (142, 82), (150, 90), (164, 90),
         (162, 106), (172, 120), (186, 126), (206, 126), (222, 112), (232, 88), (232, 56), (216, 34)),
        fill: skinb, stroke: st(skinb-d, 1.6pt), close: true)
  // 发髻与马尾（深红棕色）
  curve(((184, 30), (204, 16), (232, 16), (252, 30), (258, 56), (250, 86), (234, 96), (232, 64), (216, 40)),
        fill: hairc, stroke: st(hair-d, 1.6pt), close: true)
  curve(((238, 40), (272, 32), (296, 44), (304, 78), (290, 108), (272, 98), (256, 72), (240, 60)),
        fill: hairc, stroke: st(hair-d, 1.6pt), close: true)
  // 发圈（灰蓝）
  draw.rect(P(238, 44), P(250, 72), fill: tie, stroke: st(rgb("#6a6a80"), 1.2pt))
  // 耳
  circle(210, 78, 7, fill: skinb-l, stroke: st(skinb-d, 1.2pt))

  // ---- 颈部与躯干 ----
  curve(((178, 120), (192, 132), (222, 136), (238, 120), (246, 160), (290, 176), (304, 220),
         (300, 280), (292, 330), (280, 372), (130, 372), (120, 322), (116, 260), (120, 208),
         (140, 178), (178, 162)),
        fill: skinb, stroke: st(skinb-d, 1.6pt), close: true)
  // 躯干明暗（背部高光带）
  curve(((150, 190), (168, 200), (166, 280), (158, 356)), stroke: st(skinb-l, 10pt))
  // 手臂（右臂，垂下）
  curve(((294, 190), (315, 215), (320, 280), (312, 345), (292, 360), (286, 340), (294, 280), (288, 225)),
        fill: skinb, stroke: st(skinb-d, 1.6pt), close: true)
  // 左臂（被躯干遮挡一部分）
  curve(((124, 206), (108, 240), (104, 300), (112, 350), (132, 360), (136, 320), (128, 260), (136, 225)),
        fill: skinb, stroke: st(skinb-d, 1.6pt), close: true)
  // 白色遮羞/内裤（底部白色）
  if false {}

  // ---- 腹内器官（透视）----
  // 食管向下
  draw.line(P(206, 128), P(206, 190), stroke: st(rgb("#f0d8c0"), 4pt))
  // 健康肝脏（红褐色，位于右上腹 = 图像左上）
  let lv = ((124, 196), (140, 184), (172, 182), (196, 188), (210, 202), (206, 222), (188, 234),
            (160, 238), (134, 228), (122, 212))
  curve(lv, fill: liver-c, stroke: st(liver-d, 1.8pt), close: true)
  // 肝内血管/分叶线
  curve(((138, 196), (162, 204), (186, 214)), stroke: st(rgb("#e88878"), 2pt))
  curve(((150, 228), (170, 220), (192, 210)), stroke: st(liver-d, 1.6pt))
  // 胆囊（绿色小囊，肝下）
  circle(164, 240, 7, fill: rgb("#6a8a5a"), stroke: st(rgb("#3a5a2a"), 1.2pt))
  // 胃（浅米色，肝右侧）
  let stom = ((204, 194), (230, 192), (246, 208), (240, 232), (222, 240), (204, 230), (198, 210))
  curve(stom, fill: rgb("#e8d8c0"), stroke: st(rgb("#a89070"), 1.4pt), close: true)
  // 肠（盘曲的粉褐色管）
  for i in range(5) {
    let yy = 252 + i * 20
    curve(((138, yy), (170, yy + 8), (200, yy - 2), (232, yy + 6), (268, yy - 2), (282, yy + 6)),
          stroke: st(gut-d, 10pt))
    curve(((138, yy), (170, yy + 8), (200, yy - 2), (232, yy + 6), (268, yy - 2), (282, yy + 6)),
          stroke: st(gut, 6.4pt))
  }
  // 肠内阴影线
  for i in range(5) {
    let yy = 252 + i * 20
    for j in range(4) {
      draw.line(P(150 + j * 34, yy + 2), P(154 + j * 34, yy + 8), stroke: st(gut-d, 1.2pt))
    }
  }

  // 标注：healthy liver
  txt(0, 148, [健康肝脏], size: 8.8pt, anchor: "west")
  draw.line(P(84, 152), P(146, 194), stroke: st(ink, 1.4pt))

  // ---- 弧形白色箭头（健康肝 → 发炎肝附图）----
  // 粗弧带：外弧 + 内弧构成
  curve(((186, 176), (228, 152), (282, 150), (316, 166), (342, 190), (348, 208), (328, 202), (302, 188),
         (282, 182), (232, 186), (190, 200)),
        fill: rgb("#f0f0f0"), stroke: st(rgb("#8a8a8a"), 1.8pt), close: true)
  // 箭头尖端
  pl(((324, 186), (362, 214), (322, 222)), fill: rgb("#f0f0f0"), stroke: st(rgb("#8a8a8a"), 1.8pt), close: true)

  // ---- 发炎肝脏附图（白底黑框）----
  draw.rect(P(300, 214), P(432, 344), fill: white, stroke: st(ink, 1.8pt))
  // 发炎肝（橙红，带白色斑点/脂肪变）
  let ilv = ((312, 254), (334, 240), (372, 238), (406, 248), (422, 264), (416, 284), (392, 300),
             (356, 306), (322, 292), (310, 272))
  curve(ilv, fill: inflam, stroke: st(inflam-d, 1.8pt), close: true)
  // 肝内白色斑点（炎性/脂肪沉积）
  for (dx, dy) in ((330, 258), (348, 250), (366, 248), (384, 256), (398, 264), (344, 272), (364, 268),
                   (382, 278), (330, 278), (354, 288), (376, 290), (396, 282)) {
    circle(dx, dy, 3.2, fill: rgb("#fbe8d8"), stroke: none)
  }
  // 肝内血管线
  curve(((320, 266), (350, 262), (380, 264), (406, 274)), stroke: st(inflam-d, 2pt))
  curve(((342, 280), (362, 272), (386, 270)), stroke: st(inflam-d, 1.6pt))
  // 胆囊
  curve(((350, 300), (364, 306), (368, 318), (356, 320), (346, 312)),
        fill: rgb("#8a6a3a"), stroke: st(rgb("#5a3e1e"), 1.2pt), close: true)
  txt(366, 350, [发炎的肝脏], size: 8.8pt)

  txt(214, 362, [(a)], size: 8.8pt)

  // ================= (b) 黄疸照片（示意近似）=================
  // ---- 照片 1：老年患者面部黄染（浅蓝背景）----
  draw.rect(P(478, 112), P(662, 360), fill: rgb("#dce4ec"), stroke: st(rgb("#b8c0c8"), 1.2pt))
  // 白/灰头发
  curve(((492, 190), (500, 140), (530, 120), (580, 114), (630, 120), (652, 144), (660, 192),
         (640, 170), (600, 154), (556, 156), (516, 172)),
        fill: rgb("#e8e4dc"), stroke: st(rgb("#c0b8a8"), 1.2pt), close: true)
  // 面部（黄染肤色）
  curve(((494, 200), (504, 160), (540, 142), (588, 140), (634, 152), (650, 184), (652, 246),
         (636, 292), (600, 322), (560, 328), (520, 312), (498, 266)),
        fill: rgb("#e8c878"), stroke: st(rgb("#c0a050"), 1.4pt), close: true)
  // 额头皱纹
  for i in range(2) {
    curve(((520, 152 + i * 7), (560, 148 + i * 7), (610, 150 + i * 7), (638, 158 + i * 7)),
          stroke: st(rgb("#c8a858"), 1.4pt))
  }
  // 脸颊红晕
  curve(((506, 232), (520, 222), (536, 232), (522, 246)), fill: rgb("#d89868"), stroke: none, close: true)
  // 眼部黑色遮盖条
  draw.rect(P(498, 210), P(648, 236), fill: rgb("#2a2622"), stroke: none)
  // 鼻
  curve(((566, 232), (562, 262), (552, 274), (560, 280), (578, 280), (586, 272)),
        stroke: st(rgb("#b89040"), 1.6pt))
  // 嘴（微张）
  curve(((540, 292), (560, 286), (582, 288), (592, 296), (576, 302), (550, 300)),
        fill: rgb("#b88068"), stroke: st(rgb("#8a5a48"), 1.4pt), close: true)
  // 下巴/颈部阴影
  curve(((520, 312), (560, 336), (600, 326), (618, 310)), stroke: st(rgb("#c0a050"), 1.6pt))
  // 衣领（白色）
  curve(((482, 328), (520, 344), (580, 356), (640, 350), (660, 336), (660, 360), (480, 360)),
        fill: rgb("#e8e8e8"), stroke: none, close: true)

  // ---- 照片 2：儿童巩膜黄染（特写）----
  draw.rect(P(678, 214), P(932, 354), fill: rgb("#8a5a3a"), stroke: none)
  // 皮肤（深棕）
  draw.rect(P(690, 214), P(932, 354), fill: rgb("#7a4e30"), stroke: none)
  // 两眉（深黑棕）
  curve(((700, 250), (740, 238), (784, 242), (804, 252), (784, 254), (740, 250), (704, 258)),
        fill: rgb("#2a1e16"), stroke: none, close: true)
  curve(((838, 240), (876, 234), (916, 244), (928, 252), (912, 250), (876, 244), (840, 250)),
        fill: rgb("#2a1e16"), stroke: none, close: true)
  // 左眼（白色巩膜泛黄）
  curve(((712, 286), (744, 272), (780, 276), (800, 292), (780, 304), (744, 304)),
        fill: rgb("#e8d878"), stroke: st(rgb("#3a2a1e"), 2.2pt), close: true)
  // 虹膜（棕绿）+ 瞳孔
  circle(756, 290, 18, fill: rgb("#5a6a3a"), stroke: st(rgb("#2a3a1a"), 1.6pt))
  circle(756, 290, 9, fill: rgb("#0e0e0a"), stroke: none)
  circle(750, 284, 3.4, fill: rgb("#f8f8e8"), stroke: none)
  // 右眼
  curve(((836, 288), (864, 274), (898, 276), (922, 290), (898, 302), (864, 302)),
        fill: rgb("#e8d878"), stroke: st(rgb("#3a2a1e"), 2.2pt), close: true)
  circle(878, 288, 18, fill: rgb("#5a6a3a"), stroke: st(rgb("#2a3a1a"), 1.6pt))
  circle(878, 288, 9, fill: rgb("#0e0e0a"), stroke: none)
  circle(872, 282, 3.4, fill: rgb("#f8f8e8"), stroke: none)
  // 鼻梁高光
  curve(((804, 272), (808, 304), (806, 336)), stroke: st(rgb("#a87048"), 5pt))
  // 眼下阴影
  curve(((720, 310), (752, 316), (786, 310)), stroke: st(rgb("#5a3820"), 1.8pt))
  curve(((842, 310), (874, 316), (904, 310)), stroke: st(rgb("#5a3820"), 1.8pt))

  // ---- 标注：signs of jaundice ----
  txt(744, 140, [黄疸体征], size: 9pt, anchor: "west")
  draw.line(P(738, 156), P(660, 156), stroke: st(ink, 1.4pt))
  draw.line(P(738, 156), P(760, 270), stroke: st(ink, 1.4pt))
  txt(716, 362, [(b)], size: 8.8pt)
})
