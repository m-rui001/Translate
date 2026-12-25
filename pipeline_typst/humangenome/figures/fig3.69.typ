// 图 3.69 —— 非洲地图上的迁徙路径与年代（>15 kya、~6-5 kya、~3-1 kya、~5-3 kya、~2 kya、~1.8 kya）
// 原图 835×886
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 835
#let H = 886
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let land = rgb("#f3ecd8")
  let bl = rgb("#2a6ab8")
  let gy = rgb("#b0a8a0")
  // 网格
  for x in range(1, 8) { ln((x * 110, 0), (x * 110, H), stroke: st(rgb("#e0e0e0"), 0.5pt)) }
  for y in range(1, 8) { ln((0, y * 110), (W, y * 110), stroke: st(rgb("#e0e0e0"), 0.5pt)) }
  // 非洲轮廓（近似）
  pl(((10, 0), (830, 0), (830, 120), (790, 160), (780, 250), (740, 360), (760, 420), (700, 520), (620, 530), (570, 470), (540, 560), (520, 640), (560, 700), (470, 780), (420, 850), (360, 860), (270, 800), (200, 720), (140, 600), (120, 500), (120, 390), (100, 330), (140, 310), (250, 330), (330, 360), (380, 420), (400, 390), (330, 330), (250, 300), (100, 250), (20, 160), (10, 100)), fill: land, stroke: none, close: true)
  // 马达加斯加
  pl(((700, 600), (730, 570), (750, 640), (740, 720), (715, 700)), fill: land, stroke: none, close: true)
  // 蓝色虚线（>15 kya）
  let dashArrow(pts, col, w, dash) = {
    curve(pts, stroke: st(col, w, dash: dash), mark: (end: "triangle", scale: 1.4, fill: col))
  }
  dashArrow(((360, 140), (500, 160), (610, 150), (560, 100), (480, 115), (420, 140)), bl, 8pt, "dotted")
  // 实际：虚线自东向西
  pl(((600, 90), (540, 100), (480, 120), (420, 140), (330, 140), (250, 130)), stroke: st(bl, 8pt, dash: "dotted"))
  // 蓝色箭头 1（~1 kya）
  pl(((600, 120), (540, 160), (480, 175), (420, 180), (360, 180), (300, 170), (270, 165)), stroke: st(bl, 10pt))
  pl(((275, 145), (240, 165), (275, 185)), fill: bl, stroke: none, close: true)
  // 蓝色分支向下（~6-5 kya）
  pl(((560, 130), (540, 180), (520, 230), (505, 265)), stroke: st(bl, 10pt))
  pl(((490, 255), (505, 295), (520, 255)), fill: bl, stroke: none, close: true)
  // 右侧蓝箭头（~6-5 kya 来自阿拉伯）
  pl(((700, 260), (670, 290), (645, 315)), stroke: st(bl, 10pt))
  pl(((640, 290), (625, 330), (665, 320)), fill: bl, stroke: none, close: true)
  // 灰/米色水平双向箭头 ~3-1 kya
  pl(((210, 340), (540, 340)), stroke: st(rgb("#c8b090"), 16pt))
  pl(((200, 315), (170, 345), (215, 370)), fill: rgb("#b8a878"), stroke: none, close: true)
  pl(((550, 315), (580, 345), (535, 370)), fill: rgb("#d8c090"), stroke: none, close: true)
  // 灰色路径 ~5-3 kya：从东非斜向西南并分出两路
  pl(((370, 400), (360, 460), (360, 520)), stroke: st(gy, 10pt))
  pl(((360, 440), (420, 460), (480, 480), (530, 495), (575, 500)), stroke: st(gy, 8pt))
  pl(((555, 480), (600, 510), (570, 540), (540, 520)), fill: gy, stroke: none, close: true)
  // 继续向南
  pl(((595, 560), (620, 600), (610, 640), (590, 680)), stroke: st(gy, 8pt))
  pl(((575, 670), (590, 710), (610, 670)), fill: gy, stroke: none, close: true)
  pl(((360, 560), (370, 620), (395, 680)), stroke: st(gy, 10pt))
  pl(((380, 670), (405, 710), (415, 665)), fill: gy, stroke: none, close: true)
  // 米色箭头 ~2 kya: 自东非弯向南
  pl(((620, 420), (610, 470), (590, 510), (540, 540), (490, 570), (460, 620), (455, 670), (460, 720)), stroke: st(rgb("#c8a080"), 14pt))
  pl(((440, 715), (460, 760), (485, 715)), fill: rgb("#c8a080"), stroke: none, close: true)
  // 年代标签
  txt(300, 108, "> 15 kya", size: 10pt)
  txt(390, 218, "~1 kya", size: 10pt)
  txt(590, 250, "~6-5 kya", size: 10pt)
  txt(395, 380, "~3-1 kya", size: 10pt)
  txt(395, 455, "~5-3 kya", size: 10pt)
  txt(510, 705, "~1.8 kya", size: 10pt)
  txt(405, 810, "~2 kya", size: 10pt)
})
