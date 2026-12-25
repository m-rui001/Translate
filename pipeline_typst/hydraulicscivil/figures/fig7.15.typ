// =====================================================================
// 图 7.15 —— 曲面堰上竖直压力分布图：红色（向下）与绿色（向上）压力体
// 原图：figures/fig7.15.png（1101×1018），共 4 幅图（左上/右上/左下/右下）。
// 每幅均含水面、曲面堰体、地面剖面线，以及带箭头的红/绿填充压力区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1101
#let H = 1018
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#e01010")
#let green = rgb("#0c9a3c")

#let wtri(x, y) = {
  draw.line(P(x - 12, y - 10), P(x + 12, y - 10), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 1.0pt))
  draw.line(P(x - 9, y + 7), P(x + 9, y + 7), stroke: st(blue, 1.4pt))
  draw.line(P(x - 6, y + 12), P(x + 6, y + 12), stroke: st(blue, 1.4pt))
}

// 地面（对角线剖面）
#let ground(y, x0, x1) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(ink, 2.4pt))
  let x = x0 + 4
  while x < x1 - 22 {
    draw.line(P(x, y + 2), P(x + 22, y + 22), stroke: st(ink, 1.8pt))
    draw.line(P(x + 22, y + 2), P(x, y + 22), stroke: st(ink, 1.8pt))
    x += 28
  }
}

// 堰体轮廓（右壁 + 底部曲线段），x0 为竖直壁位置，y0 为顶部，y1 为地面
#let weirRight(x0, y0, y1, bulge: 1) = {
  draw.line(P(x0, y0), P(x0, y0 + 55), stroke: st(ink, 2.4pt))
  curve(((x0, y0 + 55), (x0 + 50, y0 + 62), (x0 + 90, y0 + 90), (x0 + 90, y0 + 140),
    (x0 + 40, y0 + 165), (x0, y0 + 175), (x0, y1)), stroke: st(ink, 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左上 ====================
  ground(270, 15, 470)
  draw.line(P(110, 105), P(430, 105), stroke: st(blue, 2.4pt))
  wtri(150, 105)
  // 蓝色三角形（水平压力）
  draw.line(P(120, 258), P(230, 105), P(230, 258), close: true, stroke: st(blue, 2.2pt))
  for yy in (135, 170, 205, 240) {
    let xa = 120 + (230 - 120) * (258 - yy) / 153
    draw.line(P(xa, yy), P(226, yy), stroke: st(blue, 2.0pt),
      mark: (end: "triangle", scale: 0.9, fill: blue))
  }
  // 堰体（左图，向右凸）
  draw.line(P(230, 105), P(230, 150), stroke: st(ink, 2.2pt))
  curve(((230, 150), (292, 155), (325, 185), (300, 220), (230, 235), (210, 270)),
    stroke: st(ink, 2.2pt))
  // 右侧竖直压力三角形（蓝）
  draw.line(P(360, 15), P(360, 270), stroke: st(blue, 2.2pt))
  draw.line(P(438, 265), P(360, 35), stroke: st(blue, 2.2pt))
  for yy in (65, 100, 135, 170, 205, 240) {
    let xa = 360 + (438 - 360) * (yy - 35) / 230
    draw.line(P(xa, yy), P(364, yy), stroke: st(blue, 2.0pt),
      mark: (end: "triangle", scale: 0.9, fill: blue))
  }

  // ==================== 右上 ====================
  ground(290, 645, 1090)
  draw.line(P(665, 105), P(965, 105), stroke: st(blue, 2.4pt))
  wtri(720, 105)
  // 堰体（向右下倾斜）
  curve(((750, 15), (790, 60), (830, 100), (930, 125), (955, 160), (920, 200),
    (830, 220), (790, 270), (790, 290)), stroke: st(ink, 2.2pt))
  draw.line(P(750, 15), P(790, 0), stroke: st(ink, 2.2pt))
  // 红色压力体（上部，向下箭头）
  draw.line(P(855, 115), P(965, 115), P(965, 150), P(860, 150), close: true,
    fill: red, stroke: st(red, 1.4pt))
  draw.line(P(855, 150), P(880, 160), P(880, 180), P(845, 220), P(840, 190),
    P(855, 150), close: true, fill: red, stroke: st(red, 1.4pt))
  draw.line(P(920, 120), P(920, 145), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))

  // ==================== 左中 ====================
  ground(560, 15, 470)
  draw.line(P(150, 300), P(430, 300), stroke: st(blue, 2.4pt))
  wtri(430, 300)
  // 堰体
  curve(((225, 300), (260, 330), (300, 360), (300, 450), (255, 490), (225, 505),
    (225, 560)), stroke: st(ink, 2.2pt))
  // 红色压力体（三角形，向下）
  draw.line(P(235, 330), P(350, 330), P(350, 400), P(235, 330), close: true,
    fill: red, stroke: st(red, 1.4pt))
  draw.line(P(290, 345), P(290, 390), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))

  // ==================== 右中 ====================
  ground(570, 645, 1090)
  draw.line(P(760, 315), P(1070, 315), stroke: st(blue, 2.4pt))
  wtri(1020, 315)
  // 堰体
  curve(((720, 305), (800, 330), (830, 375), (835, 480), (790, 520), (735, 540),
    (735, 570)), stroke: st(ink, 2.2pt))
  // 绿色压力体（矩形，向上）
  draw.line(P(835, 330), P(960, 330), P(960, 530), P(850, 530), P(835, 500),
    P(835, 330), close: true, fill: green, stroke: st(red, 0.8pt))
  draw.line(P(900, 500), P(900, 350), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))

  // ==================== 左下 ====================
  ground(850, 15, 470)
  draw.line(P(150, 600), P(430, 600), stroke: st(blue, 2.4pt))
  wtri(430, 600)
  // 堰体
  curve(((225, 620), (270, 660), (305, 700), (310, 760), (265, 800), (225, 815),
    (225, 850)), stroke: st(ink, 2.2pt))
  // 红色小三角（上部）
  draw.line(P(235, 640), P(290, 640), P(240, 690), close: true,
    fill: red, stroke: st(red, 1.2pt))
  draw.line(P(255, 650), P(255, 680), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  // 绿色压力体（下部）
  draw.line(P(240, 690), P(360, 690), P(360, 780), P(295, 830), P(265, 850),
    P(230, 720), P(240, 690), close: true, fill: green, stroke: st(red, 0.8pt))
  draw.line(P(300, 820), P(300, 710), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))

  // ==================== 右下 ====================
  ground(930, 645, 1090)
  draw.line(P(760, 655), P(1070, 655), stroke: st(blue, 2.4pt))
  wtri(1020, 655)
  draw.line(P(665, 785), P(830, 785), stroke: st(blue, 2.4pt))
  wtri(740, 785)
  // 堰体
  curve(((735, 635), (790, 680), (800, 760), (810, 800), (785, 835), (735, 855),
    (720, 870), (720, 930)), stroke: st(ink, 2.2pt))
  // 红色小三角
  draw.line(P(735, 660), P(790, 660), P(740, 700), close: true,
    fill: red, stroke: st(red, 1.2pt))
  // 绿色三角（向右下）
  draw.line(P(740, 700), P(810, 700), P(830, 800), P(740, 700), close: true,
    fill: green, stroke: st(red, 0.8pt))
  draw.line(P(780, 790), P(780, 725), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  // 竖向虚线（base point）
  draw.line(P(810, 700), P(810, 930), stroke: st(ink, 1.6pt, dash: (4pt, 3pt)))
  draw.circle(P(810, 922), radius: 13 * u, stroke: st(ink, 2.0pt))
  txt(796, 900, [基点], size: 19pt)
})
