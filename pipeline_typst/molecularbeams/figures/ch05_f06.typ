// 图 5.6：Stern–Gerlach 实验装置（下：历史照片示意；上：束流与狭缝、磁极、探测板示意图）
// 原图 1363×1139 px；照片为灰阶矢量示意近似，示意图含 0、0'、S₁、S₂、P、A 等标注。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1363
#let H = 1139
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 灰阶照片示意用的几种灰度
#let g1 = rgb("#d9d9d9")
#let g2 = rgb("#b0b0b0")
#let g3 = rgb("#7a7a7a")
#let g4 = rgb("#4a4a4a")
#let g5 = rgb("#252525")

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

  // ================= 上半：示意图 =================
  // 白色示意底板
  draw.rect(P(190, 5), P(1265, 255), fill: white, stroke: none)
  // 虚线束流：自炉口 O' 起水平向右
  let beamY = 140
  draw.line(P(370, beamY), P(1255, beamY), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  // 炉体：矩形外框 + 内腔 + 炉口
  draw.rect(P(205, 60), P(330, 205), stroke: 1.4pt + black)
  draw.rect(P(225, 80), P(305, 185), stroke: 1.0pt + black)
  draw.line(P(305, 128), P(330, 128), stroke: 1.4pt + black)
  draw.line(P(305, 152), P(330, 152), stroke: 1.4pt + black)
  draw.circle(P(330, 140), radius: 4 * u, fill: black, stroke: none)
  // 炉内蒸气的点
  for i in range(0, 6) {
    for j in range(0, 5) {
      draw.circle(P(238 + i * 11 + calc.rem(i * j, 5), 92 + j * 18 + calc.rem(i + j, 7)), radius: 1.6 * u, fill: black, stroke: none)
    }
  }
  // 逸出束的散射线（炉口右侧扇形短线）
  for k in range(0, 9) {
    let ang = (-0.28 + k * 0.07)
    draw.line(P(340, 140), P(340 + 55 * calc.cos(ang), 140 + 55 * calc.sin(ang)), stroke: 0.7pt + black)
  }
  // 标注 0 与 0'
  draw.content(P(180, 128), text(size: 11pt, style: "italic")[O])
  draw.content(P(348, 80), text(size: 11pt, style: "italic")[O'])

  // 狭缝 S1：两条竖线
  draw.line(P(548, 10), P(548, 110), stroke: 1.6pt + black)
  draw.line(P(548, 145), P(548, 245), stroke: 1.6pt + black)
  draw.content(P(533, 15), text(size: 11pt, style: "italic")[S#sub[1]])
  // 狭缝 S2
  draw.line(P(775, 10), P(775, 108), stroke: 1.6pt + black)
  draw.line(P(775, 146), P(775, 245), stroke: 1.6pt + black)
  draw.content(P(760, 15), text(size: 11pt, style: "italic")[S#sub[2]])

  // 磁极 P：上下极靴（下极为阴影线）
  draw.line(P(838, 125), P(1150, 125), stroke: 1.2pt + black)
  draw.line(P(838, 158), P(1150, 158), stroke: 1.2pt + black)
  draw.line(P(838, 125), P(838, 158), stroke: 0.8pt + black)
  draw.line(P(1150, 125), P(1150, 158), stroke: 0.8pt + black)
  // 下极靴斜阴影
  for k in range(0, 34) {
    let xx = 845 + k * 9
    draw.line(P(xx, 158), P(xx + 12, 125), stroke: 0.45pt + black)
  }
  // 磁极标注箭头与 P
  draw.line(P(1048, 60), P(1048, 112), stroke: 0.9pt + black)
  draw.line(P(1042, 74), P(1048, 60), stroke: 0.9pt + black)
  draw.line(P(1054, 74), P(1048, 60), stroke: 0.9pt + black)
  draw.content(P(1036, 34), text(size: 11pt, style: "italic")[P])
  draw.content(P(1036, 183), text(size: 11pt, style: "italic")[P])

  // 探测板 A
  draw.line(P(1210, 25), P(1210, 222), stroke: 1.8pt + black)
  draw.content(P(1222, 38), text(size: 11pt, style: "italic")[A])

  // ================= 下半：历史照片（灰阶示意） =================
  // 背景（浅灰照片底）
  draw.rect(P(0, 255), P(W, H), fill: g1, stroke: none)

  // 左侧支架与水平管
  draw.line(P(70, 495), P(420, 495), stroke: 14pt + g2)
  draw.line(P(70, 495), P(420, 495), stroke: 5pt + g4)
  draw.rect(P(20, 480), P(85, 512), fill: g4, stroke: none)
  // 竖直支柱
  draw.rect(P(190, 480), P(232, 1090), fill: g3, stroke: none)
  draw.rect(P(176, 940), P(255, 1088), fill: g4, stroke: none)
  draw.circle(P(150, 960), radius: 18 * u, fill: g5, stroke: none)
  draw.line(P(196, 300), P(196, 470), stroke: 4pt + g5)
  // 左上方砝码/悬挂小件
  draw.circle(P(215, 330), radius: 16 * u, fill: g3, stroke: none)
  draw.line(P(215, 340), P(215, 480), stroke: 2pt + g4)

  // 中央球形（炉室）主体：大椭圆近似
  ell(P(640, 600), 170 * u, 130 * u, fill: g3, stroke: none)
  ell(P(650, 610), 140 * u, 105 * u, fill: g2, stroke: none)
  // 中段颈管与水平管
  draw.rect(P(420, 540), P(540, 620), fill: g3, stroke: none)
  draw.line(P(430, 580), P(600, 580), stroke: 12pt + g4)
  // 竖直接口
  draw.rect(P(560, 270), P(600, 480), fill: g2, stroke: none)
  draw.rect(P(575, 270), P(588, 400), fill: g4, stroke: none)
  // 左下垂管
  ell(P(475, 760), 28 * u, 130 * u, fill: g4, stroke: none)

  // 右侧大圆盘（磁铁/磁极壳体）
  draw.circle(P(900, 545), radius: 230 * u, fill: g3, stroke: none)
  draw.circle(P(915, 560), radius: 180 * u, fill: g2, stroke: none)
  draw.circle(P(900, 560), radius: 120 * u, fill: g4, stroke: none)
  // 磁极靴（白色块）
  draw.rect(P(855, 515), P(935, 615), fill: rgb("#e6e6e6"), stroke: none)
  draw.rect(P(865, 525), P(925, 570), fill: white, stroke: none)
  draw.rect(P(865, 580), P(925, 605), fill: white, stroke: none)
  draw.line(P(895, 615), P(895, 900), stroke: 5pt + g5)
  // 最右侧竖直圆柱（探测板连接管/冷阱）
  draw.rect(P(1000, 370), P(1085, 640), fill: g4, stroke: none)
  draw.rect(P(1010, 380), P(1045, 630), fill: g2, stroke: none)
  draw.line(P(1040, 320), P(1040, 370), stroke: 6pt + g3)
  // 右上弯管
  draw.line(P(1050, 300), P(1210, 300), stroke: 10pt + g4)
  draw.line(P(1050, 300), P(1210, 300), stroke: 4pt + g2)
  draw.line(P(1210, 280), P(1210, 380), stroke: 8pt + g4)
  // 右下圆柱形部件
  draw.rect(P(1170, 680), P(1295, 1000), fill: g4, stroke: none)
  draw.rect(P(1185, 690), P(1250, 990), fill: g2, stroke: none)
  ell(P(1232, 690), 62 * u, 16 * u, fill: g3, stroke: none)
  // 底座与暗色机械块
  draw.rect(P(780, 760), P(1100, 1090), fill: g4, stroke: none)
  draw.rect(P(860, 900), P(1020, 1090), fill: g5, stroke: none)
  draw.rect(P(430, 1030), P(700, 1110), fill: g3, stroke: none)

  // ---- 照片上的英文标注 ----
  draw.content(P(812, 420), text(size: 13pt, font: "Times New Roman", fill: white)[Magnet])
  draw.content(P(650, 540), text(size: 13pt, font: "Times New Roman", fill: white)[Oven])
  draw.content(P(740, 640), text(size: 13pt, font: "Times New Roman", fill: white)[Pole])
  draw.content(P(740, 682), text(size: 13pt, font: "Times New Roman", fill: white)[Pieces])
  draw.content(P(1110, 565), text(size: 13pt, font: "Times New Roman", fill: white)[Detector])
  draw.content(P(1110, 608), text(size: 13pt, font: "Times New Roman", fill: white)[Plate])
})
