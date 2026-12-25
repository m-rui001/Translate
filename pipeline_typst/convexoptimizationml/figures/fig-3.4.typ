// 图 3.4 Frank Rosenblatt（1928–1971）肖像照片的灰阶矢量示意近似。
// 原图为半身黑白照片，此处用分层灰阶色块表现人物、衣着、背景与下方姓名标注；
// 造型为示意近似，位置与比例按原图像素坐标对齐。
#set page(width: 13cm, height: 13.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 443
#let Hpx = 448
#let u = 13cm / Wpx

// 灰阶调色板
#let c-bg = rgb("#9fa09d")
#let c-bg-lt = rgb("#b3b4b0")
#let c-bg-dk = rgb("#8a8b87")
#let c-hair = rgb("#464644")
#let c-hair-lt = rgb("#6a6a66")
#let c-skin = rgb("#c6c4be")
#let c-skin-sh = rgb("#aaa8a2")
#let c-skin-dk = rgb("#8f8d88")
#let c-suit = rgb("#55554f")
#let c-lapel = rgb("#6c6b65")
#let c-shirt = rgb("#dad8d2")
#let c-tie = rgb("#3d3d3a")
#let c-line = rgb("#3c3c39")

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 照片画幅底板（x 69..358，y 6..381）
  box-rect(69, 6, 289, 375, fill: c-bg, stroke-color: none)

  // 背景明暗层次（左上偏暗、右下偏亮）
  poly(((69, 6), (200, 6), (140, 170), (69, 220)), fill: c-bg-dk, stroke-color: none)
  poly(((250, 180), (358, 60), (358, 381), (300, 381), (280, 240)), fill: c-bg-lt, stroke-color: none)

  // 西装外套肩部与躯干
  poly(((69, 381), (78, 345), (108, 315), (155, 300), (200, 292), (286, 290),
        (322, 300), (346, 330), (358, 350), (358, 381)), fill: c-suit, stroke-color: none)
  // 左翻领
  poly(((155, 300), (200, 292), (230, 330), (238, 381), (196, 381), (150, 336)),
       fill: c-lapel, stroke-color: none)
  // 右翻领
  poly(((286, 290), (322, 300), (346, 330), (358, 350), (358, 381), (258, 381),
        (268, 335)), fill: c-lapel, stroke-color: none)
  // 衬衫前襟
  poly(((198, 292), (250, 286), (268, 322), (250, 352), (236, 381), (218, 381),
        (212, 342), (196, 315)), fill: c-shirt, stroke-color: none)
  // 领带（带浅色斜纹小点）
  poly(((222, 330), (244, 326), (256, 362), (250, 381), (234, 381), (226, 352)),
       fill: c-tie, stroke-color: none)
  for (tx, ty) in ((230, 340), (240, 348), (236, 360), (246, 366), (242, 374)) {
    circ(tx, ty, 2.2, fill: rgb("#b9b7b0"), stroke-color: none)
  }
  // 衬衫领口
  poly(((196, 292), (222, 318), (236, 342), (224, 318), (206, 302)),
       fill: c-shirt, stroke-color: none)
  poly(((250, 286), (242, 318), (232, 342), (246, 316), (262, 300)),
       fill: rgb("#c9c7c1"), stroke-color: none)

  // 颈部
  poly(((190, 268), (192, 305), (210, 322), (240, 322), (262, 300), (272, 265),
        (254, 290), (216, 296)), fill: c-skin-sh, stroke-color: none)

  // 右耳
  oval(302, 185, 15, 26, fill: c-skin-sh, stroke-color: none)
  oval(305, 187, 7, 14, fill: c-skin-dk, stroke-color: none)

  // 脸部轮廓
  poly(((132, 105), (128, 155), (133, 205), (143, 245), (162, 280), (188, 306),
        (210, 316), (236, 308), (262, 288), (282, 255), (296, 215), (302, 170),
        (298, 120), (288, 92), (220, 78), (152, 82)), fill: c-skin, stroke-color: none)
  // 左脸颊阴影
  poly(((132, 120), (133, 205), (143, 245), (162, 280), (184, 302), (168, 258),
        (154, 210), (146, 155)), fill: c-skin-sh, stroke-color: none)
  // 右侧下颌与颈部阴影
  poly(((262, 288), (282, 255), (296, 215), (300, 240), (280, 286), (250, 306),
        (236, 308)), fill: c-skin-sh, stroke-color: none)

  // 头发（顶部与两侧的深色波浪）
  poly(((118, 150), (112, 105), (120, 70), (140, 44), (170, 26), (205, 16),
        (240, 16), (270, 26), (292, 48), (302, 80), (306, 120), (298, 150),
        (292, 120), (274, 104), (250, 98), (210, 102), (170, 108), (144, 126),
        (134, 152)), fill: c-hair, stroke-color: none)
  // 左侧鬓角
  poly(((118, 148), (124, 110), (136, 92), (140, 120), (134, 155), (132, 170)),
       fill: c-hair, stroke-color: none)
  // 右侧鬓角
  poly(((296, 150), (302, 110), (296, 92), (286, 104), (288, 140), (292, 165)),
       fill: c-hair, stroke-color: none)
  // 发丝高光
  poly(((150, 66), (176, 42), (212, 32), (248, 34), (222, 42), (186, 54),
        (162, 78)), fill: c-hair-lt, stroke-color: none)
  poly(((182, 92), (226, 74), (264, 76), (236, 84), (204, 96)), fill: c-hair-lt, stroke-color: none)

  // 眉毛
  poly(((152, 182), (166, 172), (190, 174), (198, 180), (168, 180)), fill: c-line, stroke-color: none)
  poly(((230, 178), (244, 172), (264, 174), (272, 180), (248, 178)), fill: c-line, stroke-color: none)
  // 眼睛
  oval(170, 194, 12, 5, fill: c-line, stroke-color: none)
  oval(171, 193, 7, 3.2, fill: rgb("#2a2a28"), stroke-color: none)
  oval(244, 190, 12, 5, fill: c-line, stroke-color: none)
  oval(243, 189, 7, 3.2, fill: rgb("#2a2a28"), stroke-color: none)
  // 上眼睑
  seg(157, 190, 184, 189, color: c-line, thick: 1.2pt)
  seg(231, 186, 258, 185, color: c-line, thick: 1.2pt)
  // 鼻梁与鼻翼阴影
  poly(((206, 188), (202, 228), (206, 244), (214, 248), (220, 242), (212, 236),
        (212, 220), (214, 190)), fill: c-skin-sh, stroke-color: none)
  oval(222, 246, 9, 5, fill: c-skin-dk, stroke-color: none)
  // 鼻孔
  oval(217, 247, 3.5, 2.2, fill: c-line, stroke-color: none)
  // 嘴唇
  poly(((186, 268), (204, 264), (224, 266), (244, 268), (226, 272), (204, 272)),
       fill: rgb("#8b8882"), stroke-color: none)
  poly(((196, 274), (214, 276), (232, 272), (222, 282), (206, 280)),
       fill: c-skin-sh, stroke-color: none)
  seg(196, 270, 236, 270, color: c-line, thick: 0.9pt)

  // 照片底边
  seg(69, 381, 358, 381, color: rgb("#7c7d79"), thick: 0.5pt)

  // 原图下方姓名标注
  draw.content(P(222, 425), text(font: ("Arial", "Noto Sans SC"), size: 34pt, fill: rgb("#111111"))[
    Frank Rosenblatt '57
  ], anchor: "center")
})
