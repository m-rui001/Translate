// 图 5.4　椭圆框男子肖像（原图 454×583，黑白照片矢量示意近似）
// 语义：白底椭圆框内一位高额、短须、着深色西装与白衬衫领结的男子半身像。
#import "_kit_pp.typ": *

#fig(454, 583, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 454, 583, fill: white)
  // 椭圆背景
  ellipse(228, 290, 196, 268, fill: rgb("#6f6f6c"), stroke: none)
  ellipse(228, 290, 178, 250, fill: rgb("#585856"), stroke: none)

  let skin = rgb("#b4b3ae")
  let skin-d = rgb("#84837e")
  let hair = rgb("#8f8d87")
  let suit = rgb("#3a3937")
  let suit-d = rgb("#262524")
  let white = rgb("#e9e9e7")

  // 西装肩部
  let jacket = ((58, 470), (110, 392), (176, 344), (230, 332), (296, 348), (366, 400), (408, 466), (420, 560), (40, 560))
  curve(jacket, fill: suit, stroke: st(suit-d, 1pt), close: true)
  // 衬衫领与领结
  pl(((200, 356), (232, 344), (252, 420), (236, 492), (210, 440)), fill: white, stroke: st(skin-d, 0.8pt), close: true)
  pl(((254, 344), (292, 358), (290, 440), (260, 502), (248, 420)), fill: white, stroke: st(skin-d, 0.8pt), close: true)
  pl(((228, 430), (262, 426), (268, 456), (236, 462)), fill: rgb("#2e2d2c"), stroke: none, close: true)
  // 翻领
  pl(((120, 384), (216, 466), (190, 530), (86, 440)), fill: rgb("#454442"), stroke: st(suit-d, 1pt), close: true)
  pl(((320, 394), (254, 470), (280, 532), (376, 448)), fill: rgb("#454442"), stroke: st(suit-d, 1pt), close: true)

  // 颈
  pl(((202, 306), (280, 302), (288, 364), (248, 384), (204, 362)), fill: skin-d, stroke: st(rgb("#66655f"), 0.8pt), close: true)

  // 头发（上翘、蓬松）
  let hp = (
    (126, 190), (108, 150), (128, 104), (170, 72), (222, 54), (274, 64), (310, 96),
    (326, 138), (320, 180), (302, 150), (274, 122), (224, 118), (176, 132), (150, 162),
  )
  curve(hp, fill: hair, stroke: st(rgb("#5a5955"), 1pt), close: true)
  for (x, y, x2, y2) in ((150, 112, 176, 78), (196, 76, 230, 62), (260, 76, 294, 100)) {
    ln((x, y), (x2, y2), stroke: st(rgb("#b9b7b0"), 1.6pt))
  }
  // 鬓
  curve(((126, 170), (118, 216), (136, 246), (150, 220), (144, 182)), fill: hair, stroke: none, close: true)

  // 脸
  let face = (
    (138, 168), (176, 126), (228, 112), (282, 124), (312, 166), (318, 232),
    (308, 288), (280, 332), (238, 356), (204, 356), (168, 332), (140, 284), (130, 220),
  )
  curve(face, fill: skin, stroke: st(skin-d, 0.8pt), close: true)
  ellipse(226, 148, 56, 26, fill: rgb("#cbcac4"), stroke: none)

  // 眉、眼（右眼较明显，左眼略眯）
  curve(((156, 194), (180, 184), (204, 190)), stroke: st(rgb("#5a5854"), 3pt))
  curve(((238, 188), (262, 182), (286, 190)), stroke: st(rgb("#5a5854"), 3pt))
  ellipse(180, 210, 13, 6, fill: rgb("#33322f"), stroke: none)
  ellipse(262, 208, 14, 7, fill: rgb("#33322f"), stroke: none)
  // 鼻
  curve(((220, 210), (214, 252), (206, 270), (228, 276)), stroke: st(skin-d, 1.8pt))
  // 胡须（大八字须 + 尖短须）
  let moustache = ((160, 286), (188, 270), (220, 262), (252, 270), (282, 284), (296, 306),
                   (262, 300), (224, 290), (186, 302), (166, 310))
  curve(moustache, fill: rgb("#8b8881"), stroke: st(rgb("#63615c"), 0.8pt), close: true)
  pl(((190, 300), (214, 296), (222, 338), (236, 300), (262, 304), (246, 350), (214, 370), (184, 344)),
     fill: rgb("#8b8881"), stroke: st(rgb("#63615c"), 0.8pt), close: true)
})
