// 图 3.43 —— 太平洋三大区域地图：Micronesia / Melanesia / Polynesia 及主要岛屿
// 原图 1352×953
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1352
#let H = 953
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#c8ecf8"), stroke: none)
  let grn = rgb("#2eb82e")
  let pink = rgb("#e8a0a0")
  let lblue = rgb("#a8bfd8")
  let lpur = rgb("#d0c8f0")
  // 陆地块：亚洲东南、澳大利亚、新几内亚、新西兰、北美
  let land(pts) = pl(pts, fill: grn, stroke: none, close: true)
  land(((0, 0), (160, 0), (140, 30), (110, 45), (120, 90), (80, 100), (60, 70), (30, 80), (20, 120), (60, 150), (40, 190), (70, 220), (50, 270), (20, 300), (0, 290)))
  land(((60, 300), (120, 310), (140, 380), (160, 420), (130, 470), (80, 450), (40, 430), (20, 380), (60, 340)))
  // 新几内亚
  land(((110, 350), (160, 330), (210, 345), (250, 360), (290, 380), (270, 410), (220, 405), (180, 390), (140, 385)))
  // 澳大利亚
  land(((10, 500), (90, 470), (160, 490), (190, 560), (180, 620), (150, 660), (100, 640), (60, 600), (10, 570)))
  // 新西兰
  land(((430, 720), (460, 700), (480, 740), (490, 790), (460, 800), (440, 760)))
  // 岛屿点（green small）
  let isl(x, y, r) = circle(x, y, r, fill: grn, stroke: none)
  for (x, y, r) in ((30, 150, 5), (55, 190, 5), (85, 240, 6), (70, 280, 5), (95, 265, 4), (130, 300, 5), (150, 315, 4), (140, 340, 7), (165, 355, 5), (190, 365, 6), (215, 380, 5), (250, 385, 4), (270, 400, 4), (300, 410, 3), (330, 420, 3), (360, 430, 3), (390, 440, 3), (430, 460, 3), (64, 306, 5), (60, 160, 4), (100, 100, 5), (50, 230, 4), (90, 120, 3)) { isl(x, y, r) }
  // 岛点向上延伸到太平洋
  for (x, y, r) in ((700, 120, 4), (760, 110, 3), (720, 140, 4), (680, 210, 3), (790, 240, 3), (820, 280, 4), (850, 300, 3), (900, 340, 4), (950, 380, 3), (1000, 420, 3), (1080, 570, 5), (1130, 560, 4), (1160, 545, 4), (850, 200, 3), (820, 170, 3), (780, 330, 4), (720, 420, 4), (660, 430, 4), (640, 400, 4), (610, 420, 3), (930, 250, 3), (980, 270, 4), (1040, 300, 3), (530, 650, 4), (540, 700, 3)) { isl(x, y, r) }
  // 三个彩色区域（云状多边形）
  let blob(pts, col) = pl(pts, fill: col.transparentize(30%), stroke: none, close: true)
  // Micronesia 粉红
  blob(((90, 130), (200, 90), (300, 100), (480, 130), (560, 180), (590, 260), (570, 330), (480, 370), (380, 360), (250, 320), (150, 300), (100, 230), (80, 170)), pink)
  // Melanesia 浅蓝
  blob(((70, 330), (160, 315), (280, 345), (420, 390), (490, 440), (530, 500), (500, 560), (430, 600), (370, 590), (280, 560), (200, 520), (120, 470), (80, 400)), lblue)
  // Polynesia 浅紫
  blob(((660, 110), (730, 60), (830, 80), (930, 140), (1020, 220), (1120, 360), (1220, 500), (1300, 620), (1350, 730), (1330, 800), (1220, 830), (1080, 840), (900, 850), (700, 830), (580, 800), (480, 720), (430, 680), (450, 600), (520, 520), (560, 400), (600, 250)), lpur)
  // 区域标签
  let big(x, y, s) = txt(x, y, s, size: 12.7pt, weight: "bold")
  big(300, 180, "MICRONESIA")
  big(330, 460, "MELANESIA")
  big(740, 310, "POLYNESIA")
  // 地名标签
  let lab(x, y, s, anchor: "west", size: 6pt) = txt(x, y, s, size: size, anchor: anchor)
  lab(5, 150, "Taiwan", anchor: "west", size: 6.3pt); lab(5, 225, "Philippines", anchor: "west", size: 6.3pt); lab(65, 270, "Palau", anchor: "west", size: 6.3pt)
  lab(140, 175, "Mariana Is.", anchor: "west"); lab(260, 240, "Caroline Is.", anchor: "west"); lab(430, 235, "Marshall Is.", anchor: "west"); lab(500, 330, "Kiribati", anchor: "west")
  lab(195, 375, "Bismarck Arch.", anchor: "west"); lab(100, 405, "New Guinea", anchor: "west"); lab(320, 430, "Solomon Is.", anchor: "west")
  lab(400, 488, "Santa Cruz", anchor: "west"); lab(470, 545, "Vanuatu", anchor: "west"); lab(510, 595, "Fiji", anchor: "west"); lab(380, 610, "New Caledonia", anchor: "west")
  lab(680, 150, "Hawaii", anchor: "west"); lab(655, 420, "Tuvalu", anchor: "west"); lab(750, 420, "Tokelau", anchor: "west"); lab(700, 490, "Samoa", anchor: "west")
  lab(840, 545, "Cook Is.", anchor: "west"); lab(900, 580, "Society Is.", anchor: "west"); lab(1050, 470, "Marquesas Is.", anchor: "west"); lab(1050, 530, "Tuamotu Arch.", anchor: "west")
  lab(1060, 580, "Mangareva", anchor: "west"); lab(980, 620, "Austral Is.", anchor: "west"); lab(650, 660, "Tonga", anchor: "west"); lab(620, 720, "Kermadec Is.", anchor: "west")
  lab(400, 730, "Norfolk Is.", anchor: "west"); lab(520, 835, "New Zealand", anchor: "west"); lab(1130, 740, "Easter Island", anchor: "west")
  lab(75, 640, "Australia", anchor: "west", size: 6.3pt)
})
