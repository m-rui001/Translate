// =====================================================================
// 图 7.10 —— 植物色素作用光谱与吸收光谱对照
// 原图：figures/fig_7.10.png（1350×666）
// 绿色：作用光谱；橄榄绿：Ch. a / Ch. b 吸收；红色：类胡萝卜素吸收。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1350
#let H = 666
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, curve, txt, u) = (k.P, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.16pt, lang: "zh", region: "cn")

#let greenc = rgb("#18a53a")
#let olive = rgb("#6a7a1a")
#let redc = rgb("#e03030")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(680, 45), anchor: "center", text(size: 9.16pt, weight: "bold")[
    Plant Pigment #text(style: "italic")[作用光谱与吸收光谱] Spectra
  ])

  // 纵轴
  txt(118, 300, [吸光度], size: 9.7pt, weight: "bold", angle: -90deg)
  ln((180, 85), (180, 515), stroke: st(ink, 2.2pt))
  ln((180, 515), (1080, 515), stroke: st(ink, 2.2pt))
  for (x, lab) in ((265, [300]), (462, [400]), (658, [500]), (850, [600]), (1040, [700])) {
    txt(x, 545, lab, size: 7.28pt, weight: "bold")
  }
  txt(630, 625, [λ(nm)], size: 11.32pt, weight: "bold")

  // 作用光谱（绿）
  curve(((180, 202), (220, 140), (280, 106), (350, 100), (420, 120), (480, 150),
         (550, 185), (590, 185), (650, 160), (700, 130), (740, 135), (800, 150),
         (850, 115), (900, 90), (950, 85), (1000, 100), (1050, 135), (1095, 165)),
         stroke: st(greenc, 3.2pt))
  txt(1175, 175, [作用\光谱], size: 7.55pt, weight: "bold", style: "italic", fill: greenc)

  // Ch. a（橄榄绿）
  curve(((180, 385), (230, 395), (270, 400), (310, 390), (350, 310), (380, 240),
         (400, 235), (430, 290), (470, 360), (520, 410), (600, 445), (700, 470),
         (800, 485), (900, 495), (1000, 490), (1075, 472)),
         stroke: st(olive, 2.6pt))
  txt(270, 245, [叶绿素a], size: 7.81pt, weight: "bold", style: "italic", fill: olive)
  ln((268, 265), (268, 360), stroke: st(ink, 2pt))

  // Ch. b（橄榄绿）
  curve(((180, 485), (250, 488), (300, 490), (340, 470), (380, 380), (420, 310),
         (450, 310), (480, 350), (520, 410), (560, 455), (620, 480), (700, 492),
         (800, 490), (850, 470), (880, 460), (920, 465), (960, 490), (1000, 500),
         (1060, 500), (1078, 496)), stroke: st(olive, 2.6pt))
  txt(570, 225, [叶绿素b], size: 7.81pt, weight: "bold", style: "italic", fill: olive)
  ln((570, 248), (570, 392), stroke: st(ink, 2pt))

  // 类胡萝卜素（红）
  curve(((180, 495), (250, 490), (300, 480), (340, 440), (360, 395), (390, 375),
         (420, 380), (450, 420), (480, 470), (520, 495), (560, 495), (600, 460),
         (640, 400), (680, 365), (720, 370), (760, 400), (800, 450), (840, 490),
         (900, 505), (1000, 515), (1075, 520)), stroke: st(redc, 2.8pt))
  txt(810, 240, [类胡萝卜素], size: 8.08pt, weight: "bold", style: "italic", fill: redc)
  ln((810, 262), (810, 385), stroke: st(ink, 2pt))

  // 右侧说明
  txt(1190, 445, [吸光度\光谱], size: 7.81pt, weight: "bold", style: "italic")
})
