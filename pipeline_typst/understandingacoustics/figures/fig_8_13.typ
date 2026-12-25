// =====================================================================
// 图 8.13 —— 双联陶制共振器实物照片（左）与剖面结构图（右，A/B/C 三腔）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_13.png（1119×546 px）
// 左图照片用灰阶矢量示意近似；右图为实际剖面轮廓。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1119
#let Hp = 546
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)

// 画折线（像素坐标）
#let poly(pts, stroke: 1.0pt + ink, fill: none, close: false) = {
  let p = ()
  for (x, y) in pts { p.push(P(x, y)) }
  draw.line(..p, close: close, stroke: stroke, fill: fill)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左：陶制双联共振器照片（灰阶示意） =================
  // 照片底
  draw.rect(P(6, 6), P(492, 540), fill: luma(190), stroke: none)
  for i in range(0, 40) {
    let y = 6 + i * 13.5
    let g = int(180 + 10 * calc.sin(i * 0.7))
    draw.line(P(6, y), P(492, y), stroke: 0.4pt + luma(g))
  }
  // 右侧壶（球形 + 环形把手 + 竖直颈）
  draw.circle(P(322, 300), radius: 112 * u, stroke: 1.0pt + luma(60), fill: luma(150))
  for i in range(0, 18) {
    let x = 230 + i * 11
    draw.line(P(x, 200), P(x, 405), stroke: 0.4pt + luma(115))
  }
  // 壶的高颈
  poly(((305, 186), (330, 66), (380, 66), (370, 186)), fill: luma(170), stroke: 0.9pt + luma(60))
  // 环形把手（从左壶顶部弯到右壶肩）
  draw.line(P(168, 168), P(205, 96), P(290, 84), P(340, 140), stroke: 11pt + luma(160))
  draw.line(P(168, 168), P(205, 96), P(290, 84), P(340, 140), stroke: 1.0pt + luma(70))
  // 壶肩白色星芒纹
  for a in (-70deg, -45deg, -20deg, 10deg, 40deg) {
    draw.line(
      P(330 + 70 * calc.cos(a), 235 + 70 * calc.sin(a)),
      P(330 + 42 * calc.cos(a), 235 + 42 * calc.sin(a)),
      stroke: 4pt + luma(235),
    )
  }
  // 左侧鸟形器（球形腹 + 鸟头）
  draw.circle(P(172, 336), radius: 118 * u, stroke: 1.0pt + luma(55), fill: luma(135))
  for i in range(0, 22) {
    let x = 70 + i * 10
    draw.line(P(x, 230), P(x, 450), stroke: 0.4pt + luma(105))
  }
  // 腹部分隔白带
  draw.line(P(62, 300), P(285, 320), stroke: 7pt + luma(225))
  draw.line(P(110, 404), P(285, 396), stroke: 6pt + luma(225))
  // 肩部白带
  draw.line(P(110, 214), P(268, 228), stroke: 6pt + luma(230))
  // 鸟头轮廓
  poly(((102, 208), (110, 130), (160, 100), (230, 118), (268, 170), (262, 214), (150, 226)), fill: luma(175), stroke: 1.0pt + luma(55), close: true)
  // 鸟喙（向下弯的白色大喙）
  poly(((96, 144), (62, 160), (76, 206), (118, 190), (140, 160)), fill: luma(215), stroke: 0.9pt + luma(55), close: true)
  // 眼睛
  draw.circle(P(204, 166), radius: 10 * u, fill: luma(60), stroke: 1pt + luma(40))
  // 头顶与颈部白斑
  draw.line(P(118, 130), P(196, 140), stroke: 5pt + luma(230))

  // ================= 右：剖面结构图 =================
  // 外轮廓与内腔成对折线，填充成灰带（壁厚）
  // 左腔 + 左颈
  poly(((625, 92), (632, 136), (644, 178), (636, 214), (598, 254), (566, 312), (560, 386), (590, 444), (642, 480), (710, 492), (760, 488)), stroke: 2.6pt + luma(150))
  poly(((682, 88), (682, 136), (690, 176), (700, 204), (756, 206), (824, 214), (872, 230)), stroke: 2.6pt + luma(150))
  // B 腔 + 中央漏斗 + 中央下伸管
  poly(((814, 106), (818, 148), (836, 172), (876, 172)), stroke: 2.6pt + luma(150))
  poly(((868, 150), (858, 184), (848, 216), (836, 262), (812, 306), (792, 360), (796, 382), (818, 382), (820, 360), (836, 318), (866, 270), (886, 224), (892, 190), (902, 166), (922, 152)), stroke: 2.6pt + luma(150))
  // 中央上方小弯管（A 处卷曲）
  poly(((880, 146), (894, 128), (914, 122), (932, 132), (936, 150), (924, 162), (910, 158)), stroke: 2.2pt + luma(150))
  // 右侧喷口/头部尖端（A 腔）
  poly(((904, 154), (938, 124), (962, 104), (980, 96), (972, 118), (984, 122), (978, 142), (994, 150), (1012, 136), (1028, 116), (1036, 130), (1018, 160), (1002, 184), (1028, 192), (1044, 186)), stroke: 2.2pt + luma(150))
  // 右腔外轮廓
  poly(((1044, 186), (1058, 232), (1068, 290), (1066, 360), (1046, 420), (1010, 462), (956, 486), (900, 492), (860, 482), (850, 460), (840, 470), (760, 476)), stroke: 2.6pt + luma(150))
  // 右腔内轮廓
  poly(((1030, 210), (1042, 260), (1048, 320), (1044, 376), (1020, 430), (980, 460), (920, 472), (880, 466), (856, 446), (832, 462), (790, 466), (760, 470)), stroke: 2.2pt + luma(150))
  // 底部贯通缺口（两腔之间的底部小通道）
  poly(((760, 466), (775, 450), (800, 446), (824, 450), (836, 466)), stroke: 2.2pt + luma(150))

  // 壁面点状纹理（在灰带上撒小点，示意原图 stipple 填充）
  let pts = (
    (610, 230), (585, 280), (575, 340), (585, 400), (612, 450), (660, 480),
    (660, 160), (676, 120), (700, 190), (740, 204), (790, 210), (840, 222),
    (830, 160), (860, 160), (880, 170), (880, 240), (850, 290), (810, 350),
    (820, 372), (800, 372), (900, 190), (940, 180), (990, 220),
    (1040, 300), (1030, 380), (995, 440), (940, 475), (880, 460), (830, 470),
    (760, 474), (660, 486), (620, 460), (590, 420), (570, 350), (580, 290),
  )
  for (px, py) in pts {
    draw.circle(P(px, py), radius: 2.0 * u, fill: luma(90), stroke: none)
  }

  // 标注 A/B/C
  draw.content(P(934, 132), text(size: 11pt)[A], anchor: "center")
  draw.content(P(798, 196), text(size: 11pt)[B], anchor: "center")
  draw.content(P(950, 348), text(size: 11pt)[C], anchor: "center")

  // 比例尺 0–5 cm
  draw.line(P(700, 90), P(838, 90), stroke: 1.0pt + ink)
  draw.line(P(700, 84), P(700, 96), stroke: 1.0pt + ink)
  draw.line(P(838, 84), P(838, 96), stroke: 1.0pt + ink)
  draw.content(P(700, 66), text(size: 9pt)[0], anchor: "center")
  draw.content(P(838, 66), text(size: 9pt)[5], anchor: "center")
  draw.content(P(770, 112), text(size: 9pt)[cm], anchor: "center")
})
