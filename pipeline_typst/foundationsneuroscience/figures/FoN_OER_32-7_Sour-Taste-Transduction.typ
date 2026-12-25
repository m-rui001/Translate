// ============================================================
//  图：酸味转导（FoN_OER_32-7_Sour-Taste-Transduction，1281x~550）
//  H+ 经质子选择性离子通道进入细胞，并阻断钾通道；
//  去极化后电压门控钠/钙通道开放，血清素囊泡释放递质。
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

  // 细胞轮廓
  draw.bezier(P(240, 230), P(250, 150), P(242, 190), P(246, 165), stroke: 2.2pt + black)
  draw.bezier(P(250, 150), P(270, 100), P(255, 125), P(262, 110), stroke: 2.2pt + black)
  draw.bezier(P(270, 100), P(290, 140), P(280, 115), P(286, 128), stroke: 2.2pt + black)
  draw.bezier(P(290, 140), P(300, 100), P(295, 120), P(298, 108), stroke: 2.2pt + black)
  draw.bezier(P(300, 100), P(310, 140), P(305, 115), P(308, 128), stroke: 2.2pt + black)
  draw.bezier(P(310, 140), P(330, 100), P(318, 115), P(324, 108), stroke: 2.2pt + black)
  draw.bezier(P(330, 100), P(350, 150), P(340, 120), P(346, 135), stroke: 2.2pt + black)
  draw.bezier(P(350, 150), P(360, 230), P(352, 180), P(356, 205), stroke: 2.2pt + black)
  draw.bezier(P(360, 230), P(370, 390), P(365, 310), P(368, 350), stroke: 2.2pt + black)
  draw.bezier(P(370, 390), P(300, 430), P(350, 410), P(330, 425), stroke: 2.2pt + black)
  draw.bezier(P(300, 430), P(230, 390), P(265, 420), P(245, 408), stroke: 2.2pt + black)
  draw.bezier(P(230, 390), P(240, 230), P(225, 320), P(232, 270), stroke: 2.2pt + black)

  // 质子选择性离子通道（棕色，顶部两处）
  for x in (270, 330) {
    draw.rect(P(x - 16, 115), P(x + 16, 132), fill: rgb("#c09060"), stroke: 1.4pt + black, radius: 0.04)
  }
  // H+（棕红小点）
  for (x, y) in ((245, 70), (300, 55), (355, 70), (270, 150), (340, 150), (290, 170)) {
    draw.circle(P(x, y), radius: 0.05, fill: rgb("#c06040"), stroke: 1pt + black)
  }
  T(P(225, 70), [H#super[+]], size: 12pt, anchor: "end")
  T(P(380, 70), [H#super[+]], size: 12pt, anchor: "start")
  T(P(300, 30), [质子选择性], size: 12pt)
  T(P(300, 58), [离子通道], size: 12pt)

  // 钾通道（绿色，两侧）
  for x in (240, 360) {
    draw.rect(P(x - 18, 185), P(x + 18, 202), fill: rgb("#4aa85a"), stroke: 1.4pt + black, radius: 0.04)
  }
  // K+ 外流箭头（黑色小点 + 箭头）
  for (x, y) in ((270, 200), (285, 215)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#4aa85a"), stroke: 1pt + black)
  }
  T(P(265, 245), [K#super[+]], size: 11pt)
  T(P(410, 185), [钾], size: 12pt, anchor: "start")
  T(P(410, 213), [通道], size: 12pt, anchor: "start")

  // 去极化
  T(P(300, 270), [去极化], size: 12pt)
  ARR(P(300, 285), P(300, 315), stroke: 1.6pt + black, scale: 0.4)

  // 电压门控通道
  for (x, col) in ((240, rgb("#4a8ad0")), (360, rgb("#4a8ad0"))) {
    draw.rect(P(x - 18, 320), P(x + 18, 336), fill: col, stroke: 1.4pt + black, radius: 0.04)
  }
  for (x, col) in ((240, rgb("#e8a0c0")), (360, rgb("#e8a0c0"))) {
    draw.rect(P(x - 18, 370), P(x + 18, 386), fill: col, stroke: 1.4pt + black, radius: 0.04)
  }
  ARR(P(200, 328), P(228, 328), stroke: 1.4pt + black, scale: 0.3)
  ARR(P(400, 328), P(372, 328), stroke: 1.4pt + black, scale: 0.3)
  for (x, y) in ((270, 330), (290, 340), (310, 332)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#4a8ad0"), stroke: 1pt + black)
  }
  T(P(180, 315), [Na#super[+]], size: 12pt, anchor: "end")
  for (x, y) in ((270, 390), (290, 400), (310, 392)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#7a4a8a"), stroke: 1pt + black)
  }
  T(P(180, 385), [Ca#super[2+]], size: 12pt, anchor: "end")
  T(P(410, 315), [电压门控], size: 12pt, anchor: "start")
  T(P(410, 343), [钠通道], size: 12pt, anchor: "start")
  T(P(410, 385), [电压门控], size: 12pt, anchor: "start")
  T(P(410, 413), [钙通道], size: 12pt, anchor: "start")

  // 血清素囊泡
  for (x, y) in ((280, 400), (300, 420), (285, 435)) {
    draw.circle(P(x, y), radius: 0.11, fill: rgb("#f0d070"), stroke: 1.4pt + black)
    for k in range(3) {
      draw.circle(P(x - 3 + k * 3, y + 1), radius: 0.025, fill: rgb("#7a4a8a"), stroke: none)
    }
  }
  T(P(220, 430), [5-羟色胺], size: 11pt, anchor: "end")
  T(P(220, 458), [囊泡], size: 11pt, anchor: "end")

  // 传入轴突（底部）
  draw.bezier(P(260, 470), P(300, 475), P(275, 467), P(290, 471), stroke: 2pt + black)
  draw.bezier(P(300, 475), P(340, 470), P(315, 481), P(330, 475), stroke: 2pt + black)
  draw.bezier(P(340, 470), P(335, 520), P(342, 495), P(338, 510), stroke: 2pt + black)
  draw.bezier(P(335, 520), P(265, 520), P(305, 530), P(280, 525), stroke: 2pt + black)
  draw.bezier(P(265, 520), P(260, 470), P(258, 495), P(257, 485), stroke: 2pt + black)
  for (x, y) in ((290, 460), (310, 465)) {
    draw.circle(P(x, y), radius: 0.035, fill: rgb("#f0c040"), stroke: 1pt + black)
  }
  T(P(250, 505), [传入], size: 12pt, anchor: "end")
  T(P(250, 533), [轴突], size: 12pt, anchor: "end")
})
