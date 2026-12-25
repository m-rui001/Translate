// 图 5.3　戴眼镜男子半身肖像（原图 455×670，黑白照片矢量示意近似）
// 语义：浅灰底黑白肖像，男子留中分长发、胡须、圆框眼镜，穿深色西装与领结。
#import "_kit_pp.typ": *

#fig(455, 670, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 455, 670, fill: rgb("#d9d9d7"))
  // 背景颗粒感（浅灰块）
  for (x, y, rx, ry) in ((60, 120, 70, 60), (360, 140, 80, 70), (380, 360, 60, 80), (70, 360, 70, 80)) {
    ellipse(x, y, rx, ry, fill: rgb("#cfcfcd"), stroke: none)
  }

  let skin = rgb("#b9b8b4")
  let skin-d = rgb("#8d8c88")
  let hair = rgb("#4a4947")
  let suit = rgb("#3f3e3c")
  let suit-d = rgb("#2b2a29")
  let white = rgb("#e8e8e6")

  // 西装肩部
  let jacket = ((0, 520), (60, 450), (140, 380), (230, 350), (320, 354), (420, 400), (455, 470), (455, 670), (0, 670))
  curve(jacket, fill: suit, stroke: st(suit-d, 1pt), close: true)
  // 衬衫领与领结
  pl(((206, 382), (246, 372), (262, 440), (240, 520), (214, 476)), fill: white, stroke: st(skin-d, 0.8pt), close: true)
  pl(((266, 372), (304, 388), (300, 470), (270, 530), (256, 446)), fill: white, stroke: st(skin-d, 0.8pt), close: true)
  // 翻领
  pl(((140, 390), (214, 480), (176, 560), (96, 460)), fill: rgb("#4b4a47"), stroke: st(suit-d, 1pt), close: true)
  pl(((330, 398), (262, 486), (300, 566), (392, 470)), fill: rgb("#4b4a47"), stroke: st(suit-d, 1pt), close: true)
  // 胸口领带/领结
  pl(((228, 500), (262, 492), (274, 536), (242, 548)), fill: rgb("#2e2d2c"), stroke: none, close: true)

  // 颈
  pl(((206, 320), (300, 322), (306, 400), (264, 420), (206, 398)), fill: skin-d, stroke: st(rgb("#6f6e6a"), 0.8pt), close: true)

  // 头发（外轮廓）
  let hairline = (
    (86, 230), (66, 200), (74, 140), (122, 84), (190, 52), (266, 46), (330, 66),
    (374, 116), (386, 182), (372, 244), (352, 204), (332, 150), (280, 112),
    (206, 104), (146, 128), (112, 176), (102, 236),
  )
  curve(hairline, fill: hair, stroke: st(rgb("#282726"), 1pt), close: true)
  // 鬓发
  curve(((88, 210), (76, 270), (104, 318), (124, 300), (106, 244)), fill: hair, stroke: none, close: true)
  curve(((372, 196), (392, 252), (372, 318), (350, 296), (364, 240)), fill: hair, stroke: none, close: true)

  // 脸
  let face = (
    (128, 178), (166, 126), (232, 108), (300, 122), (336, 170), (342, 250),
    (334, 316), (304, 370), (258, 404), (218, 408), (172, 384), (136, 336), (122, 266),
  )
  curve(face, fill: skin, stroke: st(skin-d, 0.8pt), close: true)
  // 额头高光
  ellipse(220, 160, 62, 30, fill: rgb("#cfcfcb"), stroke: none)

  // 眉
  curve(((150, 208), (178, 198), (206, 204)), stroke: st(rgb("#4a4946"), 3pt))
  curve(((242, 202), (270, 196), (298, 206)), stroke: st(rgb("#4a4946"), 3pt))
  // 眼
  ellipse(180, 226, 16, 8, fill: rgb("#33322f"), stroke: none)
  ellipse(268, 224, 16, 8, fill: rgb("#33322f"), stroke: none)
  // 圆框眼镜
  circle(180, 226, 30, fill: none, stroke: st(rgb("#2e2d2b"), 2.2pt))
  circle(268, 224, 30, fill: none, stroke: st(rgb("#2e2d2b"), 2.2pt))
  ln((210, 224), (238, 222), stroke: st(rgb("#2e2d2b"), 2pt))
  ln((150, 224), (112, 210), stroke: st(rgb("#2e2d2b"), 1.8pt))
  ln((298, 220), (340, 204), stroke: st(rgb("#2e2d2b"), 1.8pt))
  // 鼻
  curve(((224, 226), (218, 268), (206, 286), (232, 292)), stroke: st(skin-d, 1.8pt))
  // 胡须
  let beard = (
    (146, 292), (168, 330), (208, 348), (214, 318), (226, 348), (260, 350),
    (300, 328), (322, 288), (336, 330), (310, 374), (264, 400), (216, 404), (170, 380), (140, 340),
  )
  curve(beard, fill: rgb("#77756f"), stroke: st(rgb("#55534e"), 0.8pt), close: true)
  // 髭
  curve(((184, 306), (220, 298), (254, 304), (280, 316)), stroke: st(rgb("#5a5853"), 3.5pt))
  // 嘴
  curve(((204, 326), (224, 332), (246, 326)), stroke: st(rgb("#4a4844"), 2pt))
})
