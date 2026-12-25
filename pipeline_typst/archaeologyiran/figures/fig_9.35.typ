// =====================================================================
// 图 9.35 —— 巴姆普尔（Bampur）彩陶罐与陶片（TA 2209 等）
// 原图：figures/fig_9.35.jpg（1097×781）
// 中央为完整彩陶罐 TA 2209；四周为 Bampur V/VI 陶片线图，均附
// 原图出处（de Cardi 1970: fig. …）与分期（Bampur V/1、V/2、V/3、VI）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1097
#let H = 781
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.8pt)

// 彩陶纹线段（粗黑带 + 白梳齿）
#let bband(x1, x2, y, h, n: 8, white: true) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: ink, thickness: h * u * 1cm))
  if white {
    for i in range(n) {
      let xx = x1 + (x2 - x1) * (i + 0.5) / n
      draw.line(P(xx, y - h / 2 + 1), P(xx, y + h / 2 - 1), stroke: (paint: white, thickness: 1.4pt))
    }
  }
}
// 三角/锯齿纹带
#let zigband(x1, x2, y, h, n: 5, flip: false) = {
  for i in range(n) {
    let xa = x1 + (x2 - x1) * i / n
    let xb = x1 + (x2 - x1) * (i + 1) / n
    let xm = (xa + xb) / 2
    if flip { draw.line(P(xa, y), P(xm, y + h), P(xb, y), stroke: lw) }
    else { draw.line(P(xa, y + h), P(xm, y), P(xb, y + h), stroke: lw) }
    // 内部梳齿
    for k in range(3) {
      let xx = xa + (xb - xa) * (k + 1) / 4
      let yy = if flip { y + h * (1 - calc.abs(xx - xm) / ((xb - xa) / 2)) } else { y + h * (calc.abs(xx - xm) / ((xb - xa) / 2)) }
      draw.line(P(xx, yy), P(xx, if flip { y } else { y + h }), stroke: (paint: ink, thickness: 0.8pt))
    }
  }
}
// 陶片多边形
#let sherd(pts, inner: ()) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: rgb("#f6f6f6"), stroke: lw, close: true)
  for seg in inner { draw.line(..seg.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: 1.2pt)) }
}
// 标注
#let cap(x, y, line1, line2) = {
  draw.content(P(x, y), text(size: 7.2pt)[#line1], anchor: "center")
  draw.content(P(x, y + 12), text(size: 6.6pt)[#line2], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中央完整陶罐 TA 2209 =================
  // 轮廓：大口、折肩、鼓腹、平底
  let cx = 545
  let top = 60
  let bot = 560
  let pts = (
    (cx - 80, top), (cx - 56, top + 4), (cx - 60, top + 40), (cx - 34, top + 70),
    (cx - 190, top + 90), (cx - 232, top + 170), (cx - 220, top + 320), (cx - 170, top + 430),
    (cx - 150, bot), (cx + 150, bot), (cx + 170, top + 430), (cx + 220, top + 320),
    (cx + 232, top + 170), (cx + 190, top + 90), (cx + 34, top + 70), (cx + 60, top + 40),
    (cx + 56, top + 4), (cx + 80, top),
  )
  // 左半外轮廓 + 右半外轮廓
  draw.line(..pts.slice(0, 9).map(((x, y)) => P(x, y)), stroke: lw)
  let rpts = ((cx - 80, top),) + pts.slice(9).map(p => p) + ((cx + 80, top),) + pts.slice(0, 9).rev().map(p => p)
  // 改为分别画两侧
  draw.line(P(cx + 80, top), P(cx + 56, top + 4), P(cx + 60, top + 40), P(cx + 34, top + 70), P(cx + 190, top + 90), P(cx + 232, top + 170), P(cx + 220, top + 320), P(cx + 170, top + 430), P(cx + 150, bot), stroke: lw)
  // 口沿
  draw.line(P(cx - 80, top), P(cx + 80, top), stroke: lw)
  draw.line(P(cx - 56, top + 4), P(cx + 56, top + 4), stroke: thin)
  // 颈带
  for i in range(9) { draw.line(P(cx - 52 + i * 13, top + 30), P(cx - 46 + i * 13, top + 42), stroke: lw) }
  draw.line(P(cx - 60, top + 48), P(cx + 58, top + 48), stroke: lw)

  // 肩部斜带与三角纹
  draw.line(P(cx - 190, top + 90), P(cx + 190, top + 90), stroke: (paint: ink, thickness: 5pt))
  for i in range(7) {
    let x = cx - 180 + i * 50
    draw.line(P(x, top + 130), P(x + 22, top + 96), P(x + 44, top + 130), stroke: lw)
    draw.line(P(x + 14, top + 126), P(x + 22, top + 104), P(x + 30, top + 126), stroke: thin)
  }
  draw.line(P(cx - 210, top + 142), P(cx + 210, top + 142), stroke: (paint: ink, thickness: 4pt))

  // 腹部：两大带（梳齿矩形 + 大 V 形）
  // 左带
  for j in range(2) {
    let y = top + 170 + j * 90
    draw.rect(P(cx - 210 + j * 10, y), P(cx - 120 - j * 6, y + 60), stroke: lw)
    for i in range(4) { draw.line(P(cx - 196 + j * 10 + i * 18, y + 4), P(cx - 188 + j * 10 + i * 18, y + 56), stroke: (paint: ink, thickness: 1.6pt)) }
    // 右带
    draw.rect(P(cx + 130 + j * 5, y), P(cx + 212 - j * 4, y + 60), stroke: lw)
    for i in range(4) { draw.line(P(cx + 142 + j * 5 + i * 17, y + 4), P(cx + 150 + j * 5 + i * 17, y + 56), stroke: (paint: ink, thickness: 1.6pt)) }
  }
  // 中央大 V 形
  draw.line(P(cx - 90, top + 160), P(cx, top + 260), P(cx + 90, top + 160), stroke: lw)
  draw.line(P(cx - 70, top + 160), P(cx, top + 236), P(cx + 70, top + 160), stroke: lw)
  for i in range(6) { draw.line(P(cx - 70 + i * 28, top + 162), P(cx - 50 + i * 20, top + 220), stroke: thin) }
  // 中横带
  draw.line(P(cx - 220, top + 300), P(cx + 220, top + 300), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(cx - 218, top + 314), P(cx + 218, top + 314), stroke: thin)
  // 下带：斜三角梳齿
  for i in range(6) {
    let x = cx - 200 + i * 68
    draw.line(P(x, top + 370), P(x + 30, top + 325), P(x + 62, top + 370), stroke: lw)
    for k in range(3) { draw.line(P(x + 12 + k * 14, top + 364), P(x + 22 + k * 10, top + 338), stroke: thin) }
  }
  draw.line(P(cx - 190, top + 380), P(cx + 190, top + 380), stroke: lw)
  // 底部
  draw.line(P(cx - 155, bot - 40), P(cx + 155, bot - 40), stroke: lw)
  draw.line(P(cx - 150, bot), P(cx + 150, bot), stroke: lw)
  draw.content(P(cx, bot + 28), text(size: 8.4pt)[TA 2209], anchor: "center")

  // ================= 四周陶片 =================
  // 上左 1: Bampur VI (fig. 43.383)
  sherd(((80, 24), (140, 10), (168, 32), (150, 62), (100, 66), (74, 50)))
  draw.line(P(98, 28), P(150, 50), stroke: lw); draw.line(P(106, 44), P(150, 62), stroke: lw)
  cap(130, 80, "班普尔 VI", "(德·卡尔迪 1970: 图 43.383)")

  // 左上 2: Bampur V/2 (fig. 38.379)
  sherd(((70, 150), (120, 136), (190, 146), (210, 176), (180, 206), (110, 210), (66, 188)))
  for i in range(3) { draw.line(P(80 + i * 36, 176), P(96 + i * 36, 152), P(112 + i * 36, 176), stroke: lw) }
  draw.line(P(70, 192), P(200, 188), stroke: lw)
  cap(130, 224, "班普尔 V/2", "(德·卡尔迪 1970: 图 38.379)")

  // 左中 3: Bampur V/2 (fig. 37.108)
  sherd(((56, 312), (112, 290), (170, 306), (158, 344), (96, 352), (52, 336)))
  draw.line(P(70, 316), P(110, 332), P(140, 304), P(160, 328), stroke: lw)
  for i in range(3) { draw.line(P(86 + i * 22, 306), P(94 + i * 22, 342), stroke: thin) }
  cap(120, 362, "班普尔 V/2", "(德·卡尔迪 1970: 图 37.108)")

  // 左下 4: Bampur V/1 (fig. 34.326)
  sherd(((78, 444), (140, 432), (180, 450), (170, 494), (130, 506), (86, 490)))
  for i in range(4) { draw.line(P(92 + i * 22, 482), P(102 + i * 22, 454), P(112 + i * 22, 482), stroke: lw) }
  draw.line(P(86, 486), P(174, 480), stroke: thin)
  cap(128, 520, "班普尔 V/1", "(德·卡尔迪 1970: 图 34.326)")

  // 左底 5: Bampur V/1 (fig. 17.12)
  sherd(((60, 600), (110, 576), (160, 592), (170, 632), (120, 652), (64, 634)))
  draw.line(P(80, 600), P(110, 620), P(140, 594), P(160, 622), stroke: lw)
  for i in range(4) { draw.line(P(84 + i * 18, 590), P(92 + i * 18, 636), stroke: thin) }
  cap(112, 664, "班普尔 V/1", "(德·卡尔迪 1970: 图 17.12)")

  // 下中 6: Bampur V/1 (fig. 23.187)
  sherd(((290, 580), (350, 548), (430, 556), (480, 596), (470, 650), (380, 674), (300, 650)))
  draw.line(P(310, 582), P(380, 564), P(450, 590), stroke: lw)
  for i in range(5) { draw.line(P(320 + i * 26, 590), P(330 + i * 26, 650), stroke: thin) }
  draw.line(P(306, 620), P(466, 630), stroke: lw)
  cap(385, 690, "班普尔 V/1", "(德·卡尔迪 1970: 图 23.187)")

  // 下右 7: Bampur V/1 (fig. 25.258)
  sherd(((710, 580), (760, 550), (820, 560), (840, 600), (820, 650), (750, 660), (706, 630)))
  draw.line(P(720, 578), P(760, 564), P(820, 576), stroke: lw)
  draw.line(P(716, 604), P(838, 610), stroke: lw)
  for i in range(5) { draw.line(P(740 + i * 16, 578), P(744 + i * 16, 600), stroke: thin); draw.line(P(742 + i * 16, 614), P(746 + i * 16, 646), stroke: thin) }
  cap(780, 676, "班普尔 V/1", "(德·卡尔迪 1970: 图 25.258)")

  // 右底 8: Bampur V/3 (fig. 29.290)
  sherd(((950, 600), (1000, 570), (1050, 584), (1060, 626), (1010, 656), (954, 636)))
  draw.line(P(970, 604), P(1004, 616), P(1040, 590), stroke: lw)
  for i in range(3) { draw.line(P(976 + i * 18, 590), P(984 + i * 18, 634), stroke: thin) }
  cap(1006, 670, "班普尔 V/3", "(德·卡尔迪 1970: 图 29.290)")

  // 右上 9: Bampur V/2 (fig. 38.382)
  sherd(((900, 20), (980, 10), (1010, 38), (1000, 80), (940, 92), (896, 66)))
  draw.line(P(914, 30), P(990, 28), stroke: lw); draw.line(P(908, 54), P(996, 52), stroke: lw); draw.line(P(906, 76), P(990, 72), stroke: lw)
  for i in range(4) { draw.line(P(920 + i * 20, 32), P(930 + i * 20, 76), stroke: thin) }
  cap(952, 110, "班普尔 V/2", "(德·卡尔迪 1970: 图 38.382)")

  // 右中 10: Bampur V/2 (fig. 37.110)
  sherd(((870, 180), (940, 160), (1000, 174), (1020, 214), (980, 244), (910, 246), (868, 222)))
  draw.line(P(880, 196), P(948, 188), P(1008, 200), stroke: lw); draw.line(P(884, 224), P(950, 214), P(1010, 228), stroke: lw)
  for i in range(5) { draw.line(P(900 + i * 22, 182), P(908 + i * 22, 232), stroke: thin) }
  cap(946, 262, "班普尔 V/2", "(德·卡尔迪 1970: 图 37.110)")

  // 右下 11: Bampur V/2 (fig. 38.375)
  sherd(((900, 320), (970, 296), (1030, 310), (1050, 360), (1020, 410), (950, 416), (904, 382)))
  draw.line(P(912, 340), P(976, 318), P(1038, 334), stroke: lw)
  for i in range(4) { draw.line(P(922 + i * 26, 338), P(940 + i * 26, 390), stroke: lw); draw.line(P(934 + i * 26, 336), P(952 + i * 26, 388), stroke: thin) }
  cap(974, 434, "班普尔 V/2", "(德·卡尔迪 1970: 图 38.375)")

  // 右中下 12: Bampur V/1 (fig. 36.98)
  sherd(((830, 470), (900, 452), (960, 468), (970, 510), (910, 534), (842, 520)))
  draw.line(P(842, 484), P(900, 470), P(958, 486), stroke: lw); draw.line(P(846, 510), P(912, 498), P(966, 512), stroke: lw)
  draw.line(P(836, 468), P(850, 500), stroke: lw)
  cap(904, 548, "班普尔 V/1", "(德·卡尔迪 1970: 图 36.98)")
})