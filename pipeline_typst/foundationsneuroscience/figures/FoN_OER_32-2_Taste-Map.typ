// ============================================================
//  图：舌的味觉图（FoN_OER_32-2_Taste-Map，1281x~550）
//  张口的舌：后部绿色（苦味）、两侧蓝色（酸味）、前部橙黄
//  （甜、咸、鲜味）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  let oc = 2.4pt + black
  // 张开的口腔（粉色椭圆）
  draw.circle(P(300, 220), radius: (220 * u, 230 * u), fill: rgb("#f0c0c0"), stroke: oc)
  // 上唇（牙齿上方）
  draw.bezier(P(90, 100), P(300, 30), P(190, 45), P(250, 30), stroke: oc)
  draw.bezier(P(300, 30), P(510, 100), P(350, 30), P(440, 45), stroke: oc)
  // 牙齿（一排白色）
  for i in range(10) {
    draw.rect(P(165 + i * 27, 45), P(186 + i * 27, 105), radius: 0.04, fill: white, stroke: 1.8pt + black)
  }
  // 舌主体（粉色，大）
  draw.bezier(P(120, 200), P(140, 130), P(125, 160), P(130, 145), stroke: oc)
  draw.bezier(P(140, 130), P(300, 105), P(200, 115), P(260, 108), stroke: oc)
  draw.bezier(P(300, 105), P(460, 130), P(340, 108), P(410, 118), stroke: oc)
  draw.bezier(P(460, 130), P(480, 200), P(475, 160), P(480, 180), stroke: oc)
  draw.bezier(P(480, 200), P(470, 380), P(485, 280), P(480, 340), stroke: oc)
  draw.bezier(P(470, 380), P(420, 440), P(460, 420), P(445, 440), stroke: oc)
  draw.bezier(P(420, 440), P(300, 460), P(370, 458), P(335, 462), stroke: oc)
  draw.bezier(P(300, 460), P(180, 440), P(265, 462), P(220, 455), stroke: oc)
  draw.bezier(P(180, 440), P(130, 380), P(150, 425), P(135, 410), stroke: oc)
  draw.bezier(P(130, 380), P(120, 200), P(125, 320), P(118, 260), stroke: oc)
  // 舌中沟
  draw.line(P(300, 125), P(300, 330), stroke: 1.8pt + black)
  // 苦味区（后部绿色）
  draw.bezier(P(215, 135), P(250, 118), P(225, 125), P(238, 120), stroke: 1.8pt + black)
  draw.bezier(P(250, 118), P(350, 118), P(290, 115), P(325, 116), stroke: 1.8pt + black)
  draw.bezier(P(350, 118), P(395, 140), P(375, 125), P(388, 132), stroke: 1.8pt + black)
  draw.bezier(P(395, 140), P(360, 165), P(385, 150), P(375, 160), stroke: 1.8pt + black)
  draw.bezier(P(360, 165), P(250, 168), P(310, 170), P(280, 170), stroke: 1.8pt + black)
  draw.bezier(P(250, 168), P(215, 135), P(235, 158), P(222, 150), stroke: 1.8pt + black)
  // 酸味区（两侧蓝色）
  draw.bezier(P(150, 230), P(195, 215), P(165, 220), P(180, 216), stroke: 1.8pt + black)
  draw.bezier(P(195, 215), P(205, 350), P(200, 280), P(204, 320), stroke: 1.8pt + black)
  draw.bezier(P(205, 350), P(175, 380), P(195, 368), P(185, 378), stroke: 1.8pt + black)
  draw.bezier(P(175, 380), P(150, 330), P(165, 360), P(155, 345), stroke: 1.8pt + black)
  draw.bezier(P(150, 330), P(150, 230), P(145, 280), P(146, 255), stroke: 1.8pt + black)
  draw.bezier(P(405, 215), P(450, 230), P(425, 220), P(440, 224), stroke: 1.8pt + black)
  draw.bezier(P(450, 230), P(450, 330), P(452, 280), P(452, 305), stroke: 1.8pt + black)
  draw.bezier(P(450, 330), P(425, 380), P(440, 355), P(432, 372), stroke: 1.8pt + black)
  draw.bezier(P(425, 380), P(395, 350), P(412, 370), P(402, 360), stroke: 1.8pt + black)
  draw.bezier(P(395, 350), P(405, 215), P(400, 280), P(402, 245), stroke: 1.8pt + black)
  // 甜/咸/鲜味区（前部橙色）
  draw.bezier(P(190, 385), P(300, 365), P(240, 370), P(270, 366), stroke: 1.8pt + black)
  draw.bezier(P(300, 365), P(410, 385), P(330, 366), P(380, 372), stroke: 1.8pt + black)
  draw.bezier(P(410, 385), P(300, 450), P(370, 425), P(335, 445), stroke: 1.8pt + black)
  draw.bezier(P(300, 450), P(190, 385), P(250, 430), P(215, 405), stroke: 1.8pt + black)

  // ---------- 标签 ----------
  T(P(590, 85), [苦], size: 14pt, anchor: "start")
  draw.line(P(585, 85), P(370, 135), stroke: 1.8pt + black)
  T(P(590, 230), [酸], size: 14pt, anchor: "start")
  draw.line(P(585, 230), P(445, 285), stroke: 1.8pt + black)
  T(P(590, 400), [甜], size: 14pt, anchor: "start")
  draw.line(P(585, 400), P(400, 405), stroke: 1.8pt + black)
  T(P(590, 430), [咸], size: 14pt, anchor: "start")
  T(P(590, 460), [鲜], size: 14pt, anchor: "start")
})
