// ============================================================
//  图：内毛细胞的复极化（FoN_OER_29-7_Inner-Hair-Cell-Repolarization，1281x~700）
//  内淋巴高 K+ 低 Na+、外淋巴低 K+ 高 Na+；静纤毛偏转使 K+ 内流去极化，
//  Ca2+ 内流促递质释放；随后 K+ 外流复极化。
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

  // 毛细胞主体（杯状，顶部有静纤毛平台）
  draw.line(..(P(380, 300), P(380, 200), P(440, 200), P(440, 140), P(470, 140), P(470, 200), P(520, 200), P(520, 110), P(550, 110), P(550, 200), P(600, 200), P(600, 90), P(630, 90), P(630, 200), P(700, 200), P(700, 340), P(720, 440), P(700, 520), P(640, 560), P(520, 560), P(450, 520), P(420, 440), P(420, 300)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 顶部横向膜（分隔内/外淋巴的网状膜）
  draw.line(P(150, 200), P(380, 200), stroke: 3pt + black)
  draw.line(P(700, 200), P(1000, 200), stroke: 3pt + black)
  // 静纤毛上尖端连接与门控通道（绿色小柱）
  for i in range(3) {
    let x = 555 + i * 45
    let h = 90 + i * 30
    draw.line(P(x, 200), P(x + 12, 200 - h), stroke: 7pt + rgb("#e8e8e8"))
    draw.line(P(x, 200), P(x + 12, 200 - h), stroke: 1.2pt + black)
    draw.rect(P(x + 7, 200 - h - 6), P(x + 17, 200 - h + 10), fill: rgb("#3fa55a"), stroke: 0.9pt + black, radius: 0.02)
  }
  for i in range(2) {
    let x = 555 + i * 45
    let h1 = 90 + i * 30
    let h2 = 90 + (i + 1) * 30
    draw.line(P(x + 12, 200 - h1), P(x + 45 + 12, 200 - h2 + 12), stroke: 1.4pt + black)
  }
  // K+ 内流（绿色小点，上方进入）
  for (x, y) in ((520, 60), (580, 40), (640, 55), (560, 100), (620, 110), (680, 80), (540, 150), (600, 160)) {
    draw.circle(P(x, y), radius: 0.07, fill: rgb("#3fa55a"), stroke: 0.8pt + black)
  }
  T(P(540, 20), [K#super[+]], size: 11pt)
  // 去极化箭头（向下）
  ARR(P(480, 260), P(480, 300), stroke: 1.6pt + black, scale: 0.45)
  T(P(530, 250), [去极化], size: 11pt, anchor: "start")

  // 左侧 Ca2+ 通道（紫色）
  draw.rect(P(370, 360), P(400, 390), fill: rgb("#e8c8a0"), stroke: 1.4pt + black, radius: 0.04)
  draw.line(P(385, 365), P(385, 385), stroke: 1pt + black)
  T(P(300, 350), [Ca#super[2+]], size: 11pt, anchor: "end")
  for (x, y) in ((330, 340), (350, 360), (320, 380), (355, 390), (335, 405), (440, 380), (455, 395), (465, 370), (490, 380), (440, 410)) {
    draw.circle(P(x, y), radius: 0.055, fill: rgb("#8a5aa8"), stroke: 0.7pt + black)
  }
  // 复极化：右侧 K+ 通道（绿色小柱）与向外箭头
  draw.rect(P(700, 370), P(740, 390), fill: rgb("#8ac8a0"), stroke: 1.4pt + black, radius: 0.04)
  ARR(P(700, 380), P(770, 380), stroke: 1.6pt + black, scale: 0.45)
  for (x, y) in ((780, 360), (800, 385), (785, 405), (820, 375), (815, 400)) {
    draw.circle(P(x, y), radius: 0.07, fill: rgb("#3fa55a"), stroke: 0.8pt + black)
  }
  T(P(770, 430), [K#super[+]], size: 11pt)
  T(P(870, 310), [复极化], size: 11pt, anchor: "start")
  ARR(P(740, 330), P(700, 360), stroke: 1.6pt + black, scale: 0.4)
  // 胞内 K+
  for (x, y) in ((520, 420), (560, 400), (590, 430), (620, 415), (560, 450)) {
    draw.circle(P(x, y), radius: 0.07, fill: rgb("#3fa55a"), stroke: 0.8pt + black)
  }
  T(P(540, 475), [K#super[+]], size: 11pt)

  // 传入轴突（底部杯状突触）
  draw.bezier(P(500, 590), P(570, 600), P(525, 590), P(550, 596), stroke: 2pt + black)
  draw.bezier(P(570, 600), P(630, 590), P(595, 606), P(615, 600), stroke: 2pt + black)
  draw.bezier(P(630, 590), P(620, 630), P(630, 615), P(625, 628), stroke: 2pt + black)
  draw.bezier(P(620, 630), P(510, 630), P(570, 640), P(540, 635), stroke: 2pt + black)
  draw.bezier(P(510, 630), P(500, 590), P(498, 610), P(498, 600), stroke: 2pt + black)
  T(P(460, 610), [传入], size: 11pt, anchor: "end")
  T(P(460, 638), [轴突], size: 11pt, anchor: "end")

  // 右侧文字说明
  T(P(950, 120), [内淋巴], size: 12pt, weight: "bold", anchor: "start")
  T(P(960, 160), [High K#super[+] concentration], size: 11pt, anchor: "start")
  T(P(960, 190), [Low Na#super[+] concentration], size: 11pt, anchor: "start")
  T(P(980, 480), [外淋巴], size: 12pt, weight: "bold", anchor: "start")
  T(P(980, 515), [Low K#super[+] concentration], size: 11pt, anchor: "start")
  T(P(980, 545), [High Na#super[+] concentration], size: 11pt, anchor: "start")
})
