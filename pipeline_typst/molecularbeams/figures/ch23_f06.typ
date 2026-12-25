// 图 23.6：He 原子在 LiF 表面衍射实验（(a) 装置示意图，(b) 原图德文衍射扫描曲线）
// 原图 1457×1026 px；(a) 以黑白剖面线重绘并保留 φ、S₂、a、4F、M₂、K₂、Ab、Q₁、R₁、R₂、M、D₂、GL、K 等标注；
// (b) 保留德文图题、坐标与三峰曲线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1457
#let H = 1026
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let orange = rgb("#e07a2e")
#let blue = rgb("#4a6ec4")

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 装置剖面示意图 =================
  // 顶部 φ 旋转方向（蓝色椭圆箭头）
  ell(P(300, 42), 115 * u, 26 * u, stroke: 1.8pt + blue, fill: none)
  draw.line(P(196, 36), P(190, 48), stroke: 1.8pt + blue)
  draw.line(P(196, 36), P(208, 38), stroke: 1.8pt + blue)
  draw.content(P(288, 34), text(size: 17pt, font: "Times New Roman")[φ])

  // 竖直进样管/狭缝 S2 与 a
  // 中央管道（S2 下方）
  let vx = 468
  draw.line(P(vx - 30, 120), P(vx - 30, 420), stroke: 3pt + black)
  draw.line(P(vx + 30, 120), P(vx + 30, 420), stroke: 3pt + black)
  draw.line(P(vx - 30, 120), P(vx + 30, 120), stroke: 3pt + black)
  draw.content(P(vx - 96, 148), text(size: 15pt, font: "Times New Roman", style: "italic")[S#sub[2]])
  // 左侧外壳块（粗黑）
  draw.line(P(366, 110), P(408, 110), P(408, 430), P(366, 430), close: true, stroke: 2.4pt + black)
  draw.line(P(408, 150), P(432, 150), P(432, 400), P(408, 400), stroke: 2pt + black)
  // 右侧细管 a
  draw.line(P(744, 16), P(744, 250), stroke: 3pt + black)
  draw.line(P(762, 16), P(762, 250), stroke: 3pt + black)
  draw.line(P(744, 16), P(762, 16), stroke: 3pt + black)
  draw.content(P(772, 40), text(size: 15pt, font: "Times New Roman", style: "italic")[a])
  // 右侧大腔体
  draw.line(P(762, 120), P(900, 120), P(900, 320), P(762, 320), stroke: 2.4pt + black)
  // 外部轮廓（M 大腔）
  draw.line(P(560, 176), P(560, 438), stroke: 3pt + black)
  draw.line(P(560, 320), P(660, 320), P(660, 380), P(820, 380), P(820, 260), P(860, 260), P(860, 480), P(820, 480), P(820, 520), P(560, 520), stroke: 3pt + black)
  draw.content(P(766, 466), text(size: 15pt, font: "Times New Roman", style: "italic")[M])
  // 右侧倾斜进气管 D2
  draw.line(P(646, 520), P(646, 610), P(766, 610), P(766, 520), stroke: 3pt + black)
  draw.line(P(646, 520), P(646, 552), P(766, 552), stroke: 2.4pt + black)
  draw.content(P(706, 574), text(size: 15pt, font: "Times New Roman", style: "italic")[D#sub[2]])
  // 底部向下出口（zur Pumpe）
  draw.line(P(500, 610), P(500, 680), P(560, 680), P(560, 610), stroke: 2.4pt + black)
  draw.line(P(560, 680), P(560, 760), stroke: 2.4pt + black)
  draw.line(P(560, 760), P(520, 760), stroke: 2.4pt + black)
  draw.content(P(566, 800), text(size: 15pt, font: "Times New Roman", style: "italic")[接泵])

  // 中央小池/探测器区域线条
  draw.line(P(300, 320), P(560, 320), stroke: 3pt + black)
  draw.line(P(300, 320), P(300, 460), P(380, 460), stroke: 3pt + black)
  draw.line(P(300, 420), P(430, 420), stroke: 3pt + black)
  // 倾斜的束流通道（从 He 源到探测器）
  draw.line(P(470, 380), P(330, 350), stroke: 3pt + black)
  draw.line(P(470, 380), P(330, 350), stroke: 3pt + black)
  draw.line(P(480, 410), P(340, 380), stroke: 3pt + black)
  draw.line(P(470, 380), P(480, 410), stroke: 3pt + black)
  // 中心小探测器 M2、K2、4F 标记
  draw.line(P(430, 396), P(500, 404), stroke: 1.4pt + black)
  draw.line(P(500, 404), P(540, 460), stroke: 3pt + black)
  draw.line(P(540, 460), P(540, 610), stroke: 3pt + black)
  draw.line(P(540, 460), P(552, 460), stroke: 3pt + black)
  draw.content(P(412, 360), text(size: 14pt, font: "Times New Roman", style: "italic")[4F])
  draw.content(P(490, 366), text(size: 14pt, font: "Times New Roman", style: "italic")[M#sub[2]])
  draw.content(P(522, 430), text(size: 14pt, font: "Times New Roman", style: "italic")[K#sub[2]])
  draw.content(P(400, 430), text(size: 15pt, font: "Times New Roman", style: "italic")[R#sub[1]])
  draw.content(P(560, 380), text(size: 15pt, font: "Times New Roman", style: "italic")[R#sub[2]])
  draw.content(P(600, 340), text(size: 14pt, font: "Times New Roman", style: "italic")[Ab])
  draw.content(P(682, 338), text(size: 14pt, font: "Times New Roman", style: "italic")[Q#sub[1]])
  // 源 O 与虚线
  draw.line(P(760, 340), P(640, 390), stroke: 3pt + black)
  draw.line(P(640, 390), P(660, 410), stroke: 3pt + black)
  draw.content(P(678, 412), text(size: 16pt, font: "Times New Roman")[0])
  // 左侧 GL、K
  draw.line(P(160, 420), P(160, 640), P(200, 640), P(200, 420), stroke: 3pt + black)
  draw.line(P(200, 560), P(300, 560), stroke: 3pt + black)
  draw.content(P(160, 594), text(size: 15pt, font: "Times New Roman", style: "italic")[GL])
  draw.content(P(250, 584), text(size: 14pt, font: "Times New Roman", style: "italic")[K])
  // 底部两根细管（Meßmanometer / Kompensationsmanometer）
  draw.line(P(386, 610), P(386, 760), P(400, 760), P(400, 610), stroke: 2.4pt + black)
  draw.line(P(470, 610), P(470, 800), P(484, 800), P(484, 610), stroke: 2.4pt + black)
  draw.content(P(300, 720), text(size: 14pt, font: "Times New Roman", style: "italic")[接测量])
  draw.content(P(280, 748), text(size: 14pt, font: "Times New Roman", style: "italic")[压力计])
  draw.content(P(258, 830), text(size: 14pt, font: "Times New Roman", style: "italic")[接补偿])
  draw.content(P(280, 858), text(size: 14pt, font: "Times New Roman", style: "italic")[压力计])

  // 橙色标注与箭头：Detector / He Source
  draw.content(P(8, 280), text(size: 17pt, font: "Arial", fill: orange, weight: "bold")[探测器])
  draw.line(P(90, 318), P(150, 338), stroke: 3pt + orange)
  draw.line(P(136, 326), P(150, 338), stroke: 3pt + orange)
  draw.line(P(140, 346), P(150, 338), stroke: 3pt + orange)
  draw.content(P(640, 250), text(size: 17pt, font: "Arial", fill: orange, weight: "bold")[He 源])
  draw.line(P(736, 288), P(700, 402), stroke: 3pt + orange)
  draw.line(P(700, 380), P(700, 402), stroke: 3pt + orange)
  draw.line(P(714, 392), P(700, 402), stroke: 3pt + orange)
  // 蓝色双箭头
  draw.line(P(390, 360), P(330, 352), stroke: 5pt + blue)
  draw.line(P(344, 338), P(330, 352), stroke: 5pt + blue)
  draw.line(P(346, 362), P(330, 352), stroke: 5pt + blue)
  draw.line(P(742, 360), P(650, 382), stroke: 5pt + blue)
  draw.line(P(670, 364), P(650, 382), stroke: 5pt + blue)
  draw.line(P(672, 392), P(650, 382), stroke: 5pt + blue)
  draw.content(P(600, 990), text(size: 18pt, font: "Times New Roman")[(a)])

  // ================= (b) 德文扫描曲线 =================
  let bx0 = 872
  let bx1 = 1408
  let by0 = 70
  let by1 = 780
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 2.2pt + black)
  // 左上角标记 IX 与题注
  draw.content(P(bx0 + 62, by0 + 42), text(size: 15pt, font: "Times New Roman", style: "italic")[IX])
  draw.content(P(bx0 + 62, by0 + 106), text(size: 13pt, font: "Times New Roman", style: "italic")[直射束 380 cm])
  // 右侧纵轴：Ausschlag 5,10,...,30 与 GT15
  draw.line(P(bx1, by0), P(bx1 + 8, by0), stroke: 1.6pt + black)
  for v in (5, 10, 15, 20, 25, 30) {
    let yy = by1 - (v - 4) / 28 * (by1 - by0)
    draw.line(P(bx1, yy), P(bx1 + 14, yy), stroke: 1.2pt + black)
    draw.line(P(bx1 - 10, yy), P(bx1, yy), stroke: 1.2pt + black)
    draw.content(P(bx1 + 30, yy - 10), text(size: 13pt, font: "Times New Roman")[#v])
  }
  draw.content(P(bx1 + 26, by0 + 34), text(size: 12pt, font: "Times New Roman")[GT15])
  draw.content(P(bx1 + 58, 430), text(size: 15pt, font: "Times New Roman", rotate(90deg, reflow: true)[偏转]))
  // 底部横轴：-20°…20°
  for v in (-20, -10, -5, 0, 5, 10, 20) {
    let xx = bx0 + 22 + (v + 20) / 40 * (bx1 - bx0 - 50)
    draw.line(P(xx, by1), P(xx, by1 - 14), stroke: 1.3pt + black)
    draw.content(P(xx, by1 + 34), text(size: 13pt, font: "Times New Roman")[#if v == 0 [0] else if v == -20 [−20] else if v == 20 [20] else if v == -10 [−10] else if v == -5 [−5] else if v == 5 [5] else [10]])
  }
  // 曲线：谷底 ~5，三峰（-13°: 15, 0°: 30, +11°: 15.5）
  let curve = ()
  for k in range(0, 360) {
    let ang = -20 + k * 40 / 359
    let v = 5.2
    v += 9.8 * calc.exp(-calc.pow((ang + 13) / 3.6, 2))
    v += 25.0 * calc.exp(-calc.pow((ang - 0.0) / 1.55, 2))
    v += 10.4 * calc.exp(-calc.pow((ang - 11) / 3.6, 2))
    v += 0.25 * calc.sin(ang * 1.3)
    let xx = bx0 + 22 + (ang + 20) / 40 * (bx1 - bx0 - 50)
    let yy = by1 - (v - 4) / 28 * (by1 - by0)
    curve.push(P(xx, yy))
  }
  draw.line(..curve, stroke: 1.5pt + black)
  // 两处小箭头标记
  for (ang, vv) in ((-15, 5.6), (8, 5.0)) {
    let xx = bx0 + 22 + (ang + 20) / 40 * (bx1 - bx0 - 50)
    let yy = by1 - (vv - 4) / 28 * (by1 - by0)
    draw.line(P(xx, yy - 46), P(xx, yy), stroke: 1.4pt + black)
    draw.line(P(xx - 4, yy - 10), P(xx, yy), stroke: 1.4pt + black)
    draw.line(P(xx + 4, yy - 10), P(xx, yy), stroke: 1.4pt + black)
  }
  // 图题
  draw.content(P(bx0 + 270, by1 + 84), text(size: 13pt, font: "Times New Roman")[图 17. He 在 LiF 上的衍射，290 K])
  draw.content(P(bx0 + 270, by1 + 108), text(size: 13pt, font: "Times New Roman")[入射角 18½°])
  draw.content(P(bx1 + 10, by1 + 108), text(size: 18pt, font: "Times New Roman")[(b)])
})
