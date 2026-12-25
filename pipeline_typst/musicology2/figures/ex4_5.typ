// ex4_5：椭圆形黑白人物照片（CeTZ 示意重绘）
// 原图 496×777 px。椭圆相框、灰底、人物头面、纱丽波点与左肩白纹衣料按原图像素位置布置；
// 照片为连续调，重绘以灰阶色块 + 细节线作矢量示意近似。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 14.1012cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 496
#let H = 777
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)

// 椭圆路径采样：上下采用不同半径以贴合原图上窄下宽的蛋形相框
#let oval-pts(n) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * 3.14159265 * i / n
    let rx = if calc.sin(a) < 0 { 238 } else { 226 }
    let ry = 372.0
    pts.push(P(249 + rx * calc.cos(a), 384 + ry * calc.sin(a)))
  }
  pts
}

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 相框灰底
  draw.line(..oval-pts(96), fill: rgb(196, 196, 194), stroke: 0.9pt + luma(70), close: true)

  // 背景斑驳颗粒（灰色小点示意原图颗粒感）
  for i in range(150) {
    let a = i * 2.39996
    let rr = 30 + calc.rem(i * 37.7, 205)
    let x = 249 + rr * calc.cos(a) * 0.95
    let y = 330 + rr * calc.sin(a) * 1.35
    if y > 80 and y < 740 {
      let g = 150 + calc.rem(i * 29, 60)
      draw.circle(P(x, y), radius: (1.5 + calc.rem(i * 13, 3)) * u, fill: rgb(g, g, g), stroke: none)
    }
  }

  // 后脑与头发（深色大块）
  draw.circle(P(250, 232), radius: (108 * u, 132 * u), fill: rgb(38, 38, 40), stroke: none)
  draw.circle(P(196, 300), radius: (54 * u, 80 * u), fill: rgb(36, 36, 38), stroke: none)
  draw.circle(P(304, 300), radius: (46 * u, 76 * u), fill: rgb(36, 36, 38), stroke: none)

  // 颈部
  draw.rect(P(212, 360), P(292, 455), fill: rgb(78, 78, 80), stroke: none)

  // 面部（暗灰，局部高光）
  draw.circle(P(252, 288), radius: (76 * u, 102 * u), fill: rgb(96, 96, 98), stroke: none)
  // 额头高光
  draw.circle(P(252, 232), radius: (52 * u, 46 * u), fill: rgb(128, 128, 128), stroke: none)
  // 鼻梁与脸颊高光
  draw.line(P(250, 268), P(250, 340), stroke: 3pt + rgb(160, 160, 160))
  draw.circle(P(250, 350), radius: (12 * u, 9 * u), fill: rgb(140, 140, 140), stroke: none)
  draw.circle(P(206, 330), radius: (22 * u, 18 * u), fill: rgb(120, 120, 122), stroke: none)
  draw.circle(P(298, 330), radius: (20 * u, 18 * u), fill: rgb(112, 112, 114), stroke: none)
  // 下颌两侧阴影
  draw.circle(P(180, 350), radius: (20 * u, 42 * u), fill: rgb(64, 64, 66), stroke: none)
  draw.circle(P(322, 350), radius: (18 * u, 42 * u), fill: rgb(64, 64, 66), stroke: none)

  // 发际与中分线
  draw.line(P(252, 196), P(250, 232), stroke: 1.2pt + rgb(30, 30, 32))
  // 额饰（白色圆点）
  draw.circle(P(252, 214), radius: 5.5 * u, fill: white, stroke: none)

  // 眉毛（粗黑弧）
  draw.line(P(192, 262), P(210, 252), P(236, 256), stroke: 2.6pt + luma(18))
  draw.line(P(266, 256), P(292, 252), P(312, 262), stroke: 2.6pt + luma(18))

  // 眼睛：眼眶暗影 + 眼白 + 黑瞳
  draw.circle(P(216, 274), radius: (26 * u, 18 * u), fill: rgb(48, 48, 50), stroke: none)
  draw.circle(P(288, 274), radius: (26 * u, 18 * u), fill: rgb(48, 48, 50), stroke: none)
  draw.circle(P(218, 272), radius: (17 * u, 10 * u), fill: rgb(228, 228, 228), stroke: none)
  draw.circle(P(286, 272), radius: (17 * u, 10 * u), fill: rgb(228, 228, 228), stroke: none)
  draw.circle(P(218, 273), radius: (8.5 * u, 8.5 * u), fill: luma(20), stroke: none)
  draw.circle(P(286, 273), radius: (8.5 * u, 8.5 * u), fill: luma(20), stroke: none)
  draw.circle(P(214, 269), radius: 2 * u, fill: white, stroke: none)
  draw.circle(P(282, 269), radius: 2 * u, fill: white, stroke: none)

  // 鼻翼与鼻孔
  draw.circle(P(238, 350), radius: (5 * u, 4 * u), fill: luma(35), stroke: none)
  draw.circle(P(262, 350), radius: (5 * u, 4 * u), fill: luma(35), stroke: none)
  draw.line(P(224, 338), P(240, 356), P(250, 360), P(260, 356), P(276, 338), stroke: 1.4pt + luma(40))

  // 嘴唇与牙齿
  draw.circle(P(250, 382), radius: (30 * u, 10 * u), fill: rgb(62, 62, 64), stroke: none)
  draw.rect(P(230, 380), P(270, 388), fill: rgb(238, 238, 238), stroke: none)
  draw.line(P(226, 392), P(250, 398), P(274, 392), stroke: 1.3pt + rgb(58, 58, 60))

  // 鼻环与小圆点
  draw.circle(P(226, 358), radius: 2.2 * u, fill: white, stroke: none)

  // ── 左肩条纹衣料（斜向白纹）──
  draw.line(P(24, 470), P(160, 448), P(182, 560), P(28, 590), fill: rgb(42, 42, 46), stroke: none, close: true)
  for i in range(8) {
    let t = i / 7
    draw.line(P(30 + 6 * t, 486 + 26 * t), P(160 - 6 * t, 466 + 24 * t), stroke: 1.4pt + rgb(225, 225, 225))
    draw.line(P(32 + 4 * t, 500 + 24 * t), P(168 - 4 * t, 482 + 22 * t), stroke: 1.4pt + rgb(225, 225, 225))
  }

  // ── 纱丽主体（深色大块，覆盖下半身）──
  draw.line(P(28, 592), P(186, 520), P(330, 520), P(474, 496), P(478, 660), P(470, 748), P(250, 760), P(34, 720), fill: rgb(34, 34, 38), stroke: none, close: true)

  // 纱丽斜向白色纹带（自左下到右上）
  draw.line(P(40, 640), P(300, 452), P(338, 478), P(70, 690), fill: rgb(224, 224, 220), stroke: none, close: true)
  for i in range(10) {
    let t = i / 9
    draw.line(P(58 + 250 * t, 646 - 176 * t), P(66 + 250 * t, 660 - 176 * t), stroke: 1.6pt + luma(70))
  }

  // 项链（颈部下方白点弧线）
  for i in range(9) {
    let a = -0.5 + i * 0.125
    draw.circle(P(252 + 62 * calc.sin(a), 428 + 12 * calc.cos(a)), radius: 2.4 * u, fill: rgb(235, 235, 235), stroke: none)
  }
  for i in range(9) {
    let a = -0.45 + i * 0.112
    draw.circle(P(252 + 66 * calc.sin(a), 442 + 10 * calc.cos(a)), radius: 2.2 * u, fill: rgb(225, 225, 225), stroke: none)
  }

  // 纱丽波点（白色椭圆，按原图分布）
  let dots = (
    (390, 500, 16, 10), (432, 520, 15, 10), (368, 548, 15, 10), (412, 572, 16, 10), (455, 560, 13, 9),
    (336, 590, 14, 9), (382, 612, 15, 10), (428, 630, 16, 10), (466, 608, 12, 8), (300, 636, 14, 9),
    (346, 660, 16, 10), (394, 678, 15, 10), (440, 690, 14, 9), (470, 660, 11, 7), (262, 684, 13, 9),
    (310, 706, 15, 10), (358, 724, 15, 10), (406, 740, 13, 9), (448, 736, 11, 7), (228, 730, 12, 8),
    (276, 748, 12, 8), (372, 510, 14, 8), (412, 540, 14, 9), (446, 502, 12, 7),
  )
  for (x, y, rx, ry) in dots {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: rgb(238, 238, 236), stroke: none)
  }

  // 相框边缘细描线（椭圆）
  draw.line(..oval-pts(96), stroke: 1.0pt + luma(90), close: true)
})
