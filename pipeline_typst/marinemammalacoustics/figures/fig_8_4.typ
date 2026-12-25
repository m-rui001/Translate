// 图 8.4：齿鲸类头部发声与听觉解剖结构（矢状剖面示意，手绘 CeTZ）
// 坐标按原图 1136×788 像素量取，平滑曲线为人工设定的解剖轮廓控制点；无位图嵌入。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 788
#let u = 11.6 / W
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 头部与吻部外轮廓（左侧为吻端）
  curve(P, ((18, 470), (45, 425), (130, 395), (250, 350), (320, 275), (360, 175), (430, 105), (560, 82), (700, 95), (830, 150), (925, 245), (970, 360), (980, 470), (950, 555), (870, 610), (760, 640), (620, 650), (450, 640), (300, 650), (160, 620), (60, 570), (18, 520)), n: 10, paint: luma(105), thick: 1.2pt)
  // 下颌轮廓
  curve(P, ((100, 555), (220, 605), (360, 625), (520, 610), (680, 585), (800, 545), (880, 500)), n: 8, paint: luma(85), thick: 0.9pt)
  // 额隆（melon，黄色大椭圆）
  ell(P, 430, 250, 220, 108, fill: rgb("#f2d058").transparentize(15%), stroke: rgb("#d4a72c"), sw: 0.8pt)
  // 颅骨（米色）：脑颅 + 细长吻骨
  poly(P, ((470, 300), (560, 285), (680, 300), (790, 330), (885, 380), (920, 440), (900, 500), (830, 525), (740, 505), (640, 475), (540, 445), (470, 420)), fill: rgb("#d9cfae"), stroke: luma(115), sw: 0.8pt)
  curve(P, ((300, 430), (400, 455), (500, 475), (640, 500)), n: 8, paint: luma(165), thick: 8pt)
  // 脑（浅粉色、位于脑颅后部）
  ell(P, 755, 330, 72, 46, fill: rgb("#e7a9a4"), stroke: rgb("#b76e66"), sw: 0.8pt)
  // 气囊（多个粉红色囊，位于额隆后上方）
  ell(P, 600, 155, 68, 38, fill: rgb("#e7a9a4"), stroke: rgb("#b25a52"), sw: 0.8pt)
  ell(P, 665, 215, 62, 34, fill: rgb("#e7a9a4"), stroke: rgb("#b25a52"), sw: 0.8pt)
  ell(P, 735, 255, 48, 28, fill: rgb("#e7a9a4"), stroke: rgb("#b25a52"), sw: 0.8pt)
  ell(P, 645, 265, 26, 40, fill: rgb("#f2c05a"), stroke: rgb("#c9922e"), sw: 0.7pt)
  // 眼（深色，位于头侧后方）
  circ(P, 805, 415, 18, fill: rgb("#2b2b2b"), stroke: ink, sw: 0.8pt)
  circ(P, 801, 411, 5, fill: white, stroke: none)
  // 下颌骨内脂肪通道（黄色，斜向听泡）
  curve(P, ((520, 505), (610, 490), (700, 478), (790, 468), (840, 470)), n: 8, paint: rgb("#f0c84a"), thick: 28pt)
  // 听泡（红色）与耳（蓝色小结构）
  ell(P, 845, 492, 22, 14, fill: rgb("#d6402f"), stroke: rgb("#8b2020"), sw: 0.7pt)
  poly(P, ((790, 490), (810, 480), (815, 500), (798, 512)), fill: rgb("#4a86c8"), stroke: rgb("#27558a"), sw: 0.7pt)
  // 引线与文字标注
  tx(P, 600, 32, "air sacs associated with sound production", size: 10pt)
  ln(P, ((600, 48), (600, 120)), paint: ink, thick: 0.7pt)
  ln(P, ((612, 48), (670, 190)), paint: ink, thick: 0.7pt)
  ln(P, ((588, 48), (610, 140)), paint: ink, thick: 0.7pt)
  tx(P, 180, 170, "melon", size: 10pt)
  ln(P, ((245, 180), (330, 235)), paint: ink, thick: 0.7pt)
  tx(P, 990, 460, "auditory", size: 9pt, anchor: "west")
  tx(P, 990, 492, "bulla", size: 9pt, anchor: "west")
  ln(P, ((970, 470), (868, 486)), paint: ink, thick: 0.7pt)
  tx(P, 650, 735, "intramandibular acoustic fat", size: 10pt)
  ln(P, ((700, 710), (700, 520)), paint: ink, thick: 0.7pt)
})
