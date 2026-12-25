// ============================================================
//  图：咸味转导（FoN_OER_32-6_Salt-Taste-Transduction，1281x~520）
//  上皮钠通道直接让 Na+ 内流致去极化，继而电压门控钠/钙通道
//  开放，Ca2+ 内流使血清素囊泡释放递质到传入轴突。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  // 细胞轮廓（顶部两峰微绒毛）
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

  // ---------- 顶部：上皮钠通道（蓝色） ----------
  for x in (270, 330) {
    draw.rect(P(x - 16, 115), P(x + 16, 132), fill: rgb("#4a8ad0"), stroke: 1.4pt + black, radius: 0.04)
  }
  // Na+（蓝色小点）进入
  for (x, y) in ((240, 75), (300, 70), (360, 75), (260, 165), (340, 165), (290, 180), (320, 195)) {
    draw.circle(P(x, y), radius: 0.05, fill: rgb("#4a8ad0"), stroke: 1pt + black)
  }
  T(P(220, 70), [Na#super[+]], size: 12pt, anchor: "end")
  T(P(380, 70), [Na#super[+]], size: 12pt, anchor: "start")
  T(P(250, 45), [上皮], size: 12pt)
  T(P(250, 73), [钠通道], size: 12pt)
  ARR(P(300, 140), P(300, 160), stroke: 1.2pt + black, scale: 0.3)
  // 去极化
  T(P(300, 230), [去极化], size: 12pt)
  ARR(P(300, 245), P(300, 300), stroke: 1.6pt + black, scale: 0.4)

  // ---------- 电压门控通道（两侧） ----------
  for (x, col) in ((240, rgb("#4a8ad0")), (360, rgb("#4a8ad0"))) {
    draw.rect(P(x - 18, 300), P(x + 18, 316), fill: col, stroke: 1.4pt + black, radius: 0.04)
  }
  for (x, col) in ((240, rgb("#e8a0c0")), (360, rgb("#e8a0c0"))) {
    draw.rect(P(x - 18, 335), P(x + 18, 351), fill: col, stroke: 1.4pt + black, radius: 0.04)
  }
  // Na+ 内流与 Ca2+ 内流
  ARR(P(200, 308), P(228, 308), stroke: 1.4pt + black, scale: 0.3)
  ARR(P(400, 308), P(372, 308), stroke: 1.4pt + black, scale: 0.3)
  for (x, y) in ((270, 310), (290, 320), (310, 312)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#4a8ad0"), stroke: 1pt + black)
  }
  T(P(180, 295), [Na#super[+]], size: 12pt, anchor: "end")
  for (x, y) in ((270, 365), (290, 375), (310, 368)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#7a4a8a"), stroke: 1pt + black)
  }
  T(P(180, 360), [Ca#super[2+]], size: 12pt, anchor: "end")
  T(P(410, 295), [电压门控], size: 12pt, anchor: "start")
  T(P(410, 323), [钠通道], size: 12pt, anchor: "start")
  T(P(410, 360), [电压门控], size: 12pt, anchor: "start")
  T(P(410, 388), [钙通道], size: 12pt, anchor: "start")

  // ---------- 血清素囊泡 ----------
  for (x, y) in ((280, 360), (300, 385), (285, 400)) {
    draw.circle(P(x, y), radius: 0.11, fill: rgb("#f0d070"), stroke: 1.4pt + black)
    for k in range(3) {
      draw.circle(P(x - 3 + k * 3, y + 1), radius: 0.025, fill: rgb("#7a4a8a"), stroke: none)
    }
  }
  T(P(220, 420), [5-羟色胺], size: 11pt, anchor: "end")
  T(P(220, 448), [囊泡], size: 11pt, anchor: "end")
  // 释放到轴突
})
