// ============================================================
//  图：中耳（FoN_OER_29-2_Middle-Ear，1281x~700）
//  左：耳廓与外耳道（灰色）；右放大框：鼓膜（蓝色）与鼓室（粉色），
//  听小骨（锤骨/砧骨/镫骨，黄色）、鼓膜张肌与镫骨肌（红色）、卵圆窗（蓝色）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 左：耳廓与外耳道（灰色） ----------
  draw.bezier(P(260, 620), P(180, 650), P(220, 655), P(195, 650), stroke: 2pt + black)
  draw.bezier(P(180, 650), P(140, 480), P(150, 570), P(140, 520), stroke: 2pt + black)
  draw.bezier(P(140, 480), P(190, 300), P(150, 390), P(165, 340), stroke: 2pt + black)
  draw.bezier(P(190, 300), P(270, 180), P(215, 240), P(240, 205), stroke: 2pt + black)
  draw.bezier(P(270, 180), P(360, 100), P(310, 130), P(340, 110), stroke: 2pt + black)
  draw.bezier(P(360, 100), P(430, 120), P(395, 105), P(415, 110), stroke: 2pt + black)
  draw.bezier(P(430, 120), P(450, 220), P(445, 160), P(452, 190), stroke: 2pt + black)
  draw.bezier(P(450, 220), P(410, 320), P(435, 270), P(422, 300), stroke: 2pt + black)
  draw.bezier(P(410, 320), P(370, 390), P(392, 350), P(380, 375), stroke: 2pt + black)
  draw.bezier(P(370, 390), P(390, 480), P(378, 430), P(388, 460), stroke: 2pt + black)
  draw.bezier(P(390, 480), P(430, 560), P(405, 520), P(420, 545), stroke: 2pt + black)
  draw.bezier(P(430, 560), P(370, 620), P(405, 595), P(388, 612), stroke: 2pt + black)
  draw.bezier(P(370, 620), P(260, 620), P(310, 625), P(285, 622), stroke: 2pt + black)
  draw.bezier(P(280, 540), P(220, 530), P(250, 560), P(230, 550), stroke: 5pt + rgb("#8a8a8a"))
  draw.bezier(P(250, 520), P(260, 350), P(240, 440), P(250, 390), stroke: 5pt + rgb("#8a8a8a"))
  // 外耳道灰色管道 + 声波渐变
  draw.line(..(P(360, 250), P(540, 280), P(620, 290), P(620, 390), P(540, 380), P(360, 410)), close: true, fill: rgb("#c9c9c9"), stroke: 2pt + black)
  for i in range(5) {
    draw.line(P(430 + i * 30, 280 + i * 5), P(430 + i * 30, 400 - i * 4), stroke: (paint: rgb("#e0e0e0"), thickness: 2pt))
  }
  // 左图小内耳
  draw.circle(P(590, 350), radius: (50 * u, 55 * u), fill: rgb("#b0b0b0"), stroke: 1.8pt + black)
  for (cx, cy, r) in ((560, 290, 26), (610, 285, 24), (640, 320, 22)) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 5pt + rgb("#9a9a9a"))
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 1pt + black)
  }
  draw.circle(P(610, 370), radius: 28 * u, fill: rgb("#9a9a9a"), stroke: 1.4pt + black)
  // 放大引线
  draw.line(P(640, 290), P(760, 110), stroke: 1.6pt + black)
  draw.line(P(650, 410), P(760, 640), stroke: 1.6pt + black)

  // ---------- 右：放大框 ----------
  draw.rect(P(760, 100), P(1240, 640), fill: white, stroke: 2.2pt + black)
  // 鼓室（粉色不规则腔）
  draw.bezier(P(880, 180), P(980, 150), P(930, 160), P(960, 155), stroke: 2pt + black)
  draw.bezier(P(980, 150), P(1120, 200), P(1050, 170), P(1090, 185), stroke: 2pt + black)
  draw.bezier(P(1120, 200), P(1180, 350), P(1160, 260), P(1175, 310), stroke: 2pt + black)
  draw.bezier(P(1180, 350), P(1170, 520), P(1178, 430), P(1174, 480), stroke: 2pt + black)
  draw.bezier(P(1170, 520), P(1080, 620), P(1130, 580), P(1105, 605), stroke: 2pt + black)
  draw.bezier(P(1080, 620), P(920, 600), P(1000, 625), P(960, 615), stroke: 2pt + black)
  draw.bezier(P(920, 600), P(850, 480), P(880, 550), P(860, 515), stroke: 2pt + black)
  draw.bezier(P(850, 480), P(860, 300), P(850, 390), P(852, 345), stroke: 2pt + black)
  draw.bezier(P(860, 300), P(880, 180), P(868, 240), P(872, 210), stroke: 2pt + black)
  // 鼓膜（蓝色大卵圆，位于左下）
  draw.circle(P(860, 470), radius: (62 * u, 108 * u), fill: rgb("#5a9fd0"), stroke: 2pt + black)
  draw.circle(P(850, 470), radius: (40 * u, 86 * u), fill: rgb("#7fb8e0"), stroke: 1.2pt + DBLUE)
  // 听小骨（黄色）：锤骨（锤形）、砧骨（砧形）、镫骨（马镫）
  // 锤骨
  draw.line(..(P(900, 200), P(960, 210), P(970, 260), P(950, 330), P(930, 300), P(940, 250), P(890, 230)), close: true, fill: rgb("#f0d080"), stroke: 1.8pt + black)
  // 锤骨柄连到鼓膜
  draw.line(P(945, 300), P(900, 400), stroke: 6pt + rgb("#f0d080"))
  draw.line(P(945, 300), P(900, 400), stroke: 1.4pt + black)
  // 砧骨
  draw.line(..(P(980, 220), P(1040, 230), P(1050, 270), P(1020, 330), P(1000, 300), P(1005, 270), P(975, 260)), close: true, fill: rgb("#f0d080"), stroke: 1.8pt + black)
  // 镫骨（小马镫）
  draw.line(P(1030, 320), P(1080, 340), stroke: 4pt + rgb("#f0d080"))
  draw.line(P(1080, 340), P(1100, 300), stroke: 4pt + rgb("#f0d080"))
  draw.line(P(1080, 340), P(1120, 370), stroke: 4pt + rgb("#f0d080"))
  draw.line(P(1100, 300), P(1120, 290), stroke: 4pt + rgb("#f0d080"))
  draw.line(P(1120, 370), P(1150, 360), stroke: 4pt + rgb("#f0d080"))
  draw.line(..(P(1135, 280), P(1160, 300), P(1165, 345), P(1140, 370), P(1120, 350), P(1115, 310)), close: true, fill: rgb("#f0d080"), stroke: 1.6pt + black)
  // 卵圆窗（蓝色小块，镫骨底板处）
  draw.circle(P(1150, 300), radius: (26 * u, 38 * u), fill: rgb("#5a9fd0"), stroke: 1.8pt + black)
  // 鼓膜张肌（红色细肌，顶部向右下）
  draw.line(P(1010, 160), P(1080, 260), stroke: 10pt + rgb("#c84a5a"))
  draw.line(P(1010, 160), P(1080, 260), stroke: 1pt + black)
  // 镫骨肌（红色细肌，下方斜向）
  draw.line(P(1000, 520), P(1080, 380), stroke: 10pt + rgb("#c84a5a"))
  draw.line(P(1000, 520), P(1080, 380), stroke: 1pt + black)

  // ---------- 标签 ----------
  T(P(945, 135), [锤骨], size: 11pt, anchor: "end")
  ARR(P(950, 150), P(925, 230), stroke: 0.9pt + black, scale: 0.42)
  T(P(1035, 150), [砧骨], size: 11pt, anchor: "start")
  ARR(P(1030, 160), P(1000, 230), stroke: 0.9pt + black, scale: 0.42)
  T(P(1140, 140), [鼓膜张肌], size: 11pt, anchor: "start")
  T(P(1140, 168), [肌肉], size: 11pt, anchor: "start")
  ARR(P(1135, 155), P(1060, 225), stroke: 0.9pt + black, scale: 0.42)
  T(P(1230, 300), [卵圆], size: 11pt, anchor: "end")
  T(P(1230, 328), [窗], size: 11pt, anchor: "end")
  ARR(P(1230, 310), P(1170, 305), stroke: 0.9pt + black, scale: 0.42)
  T(P(1200, 440), [镫骨], size: 11pt, anchor: "end")
  ARR(P(1200, 430), P(1160, 370), stroke: 0.9pt + black, scale: 0.42)
  T(P(920, 680), [鼓], size: 11pt, anchor: "end")
  T(P(920, 708), [膜], size: 11pt, anchor: "end")
  ARR(P(925, 670), P(870, 570), stroke: 0.9pt + black, scale: 0.42)
  T(P(1080, 670), [镫骨肌], size: 11pt, anchor: "start")
  T(P(1080, 698), [肌肉], size: 11pt, anchor: "start")
  ARR(P(1075, 655), P(1035, 500), stroke: 0.9pt + black, scale: 0.42)
})
