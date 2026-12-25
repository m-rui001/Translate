// ============================================================
//  图：间接通路的激活（FoN_OER_36-7_Indirect-Pathway-Activation，1281x~620）
//  皮层兴奋纹状体 D2 细胞 → GPe 被抑制 → STN 脱抑制 → GPi 兴奋 →
//  丘脑被抑制 → 皮层兴奋性输出减少。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let badge(x, y, txt, col) = {
  draw.circle(P(x, y), radius: 0.09, fill: col, stroke: 1.2pt + black)
  T(P(x, y), txt, size: 8pt, fill: white)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  let oc = 2pt + black
  let grn = rgb("#3a9a5a")
  let red = rgb("#d03a3a")
  draw.rect(P(200, 60), P(660, 440), fill: white, stroke: 2pt + black)
  // 核团
  draw.circle(P(400, 120), radius: (26 * u, 28 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(400, 120), [C], size: 12pt)
  draw.bezier(P(280, 200), P(330, 180), P(300, 185), P(318, 182), stroke: oc)
  draw.bezier(P(330, 180), P(345, 270), P(345, 210), P(347, 240), stroke: oc)
  draw.bezier(P(345, 270), P(310, 330), P(335, 300), P(322, 320), stroke: oc)
  draw.bezier(P(310, 330), P(265, 290), P(290, 320), P(275, 305), stroke: oc)
  draw.bezier(P(265, 290), P(280, 200), P(260, 245), P(270, 220), stroke: oc)
  T(P(310, 250), [P], size: 12pt)
  draw.bezier(P(355, 200), P(385, 200), P(365, 205), P(378, 202), stroke: oc)
  draw.bezier(P(385, 200), P(395, 280), P(397, 235), P(397, 260), stroke: oc)
  draw.bezier(P(395, 280), P(365, 310), P(385, 300), P(377, 310), stroke: oc)
  draw.bezier(P(365, 310), P(355, 270), P(352, 292), P(354, 280), stroke: oc)
  draw.bezier(P(355, 270), P(355, 200), P(350, 235), P(352, 218), stroke: oc)
  T(P(375, 250), [GPe], size: 11pt)
  draw.bezier(P(355, 330), P(395, 330), P(370, 335), P(385, 332), stroke: oc)
  draw.bezier(P(395, 330), P(395, 390), P(400, 355), P(398, 378), stroke: oc)
  draw.bezier(P(395, 390), P(355, 405), P(385, 400), P(370, 405), stroke: oc)
  draw.bezier(P(355, 405), P(340, 360), P(342, 392), P(340, 375), stroke: oc)
  draw.bezier(P(340, 360), P(355, 330), P(340, 345), P(346, 335), stroke: oc)
  T(P(370, 370), [GPi], size: 11pt)
  draw.circle(P(550, 370), radius: (34 * u, 22 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 370), [STN], size: 11pt)
  draw.circle(P(590, 420), radius: (26 * u, 16 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(590, 420), [SN], size: 12pt)
  draw.circle(P(550, 200), radius: (85 * u, 80 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 200), [T], size: 14pt)

  // 通路
  badge(455, 110, [E], grn)
  draw.bezier(P(445, 115), P(400, 130), P(430, 120), P(415, 128), stroke: 2.6pt + grn)
  draw.bezier(P(455, 120), P(360, 210), P(410, 165), P(380, 195), stroke: 2.6pt + grn)
  badge(335, 160, [I], red)
  badge(345, 255, [I], red)
  draw.bezier(P(360, 220), P(390, 250), P(375, 232), P(385, 246), stroke: 2.4pt + red)
  // GPe -> STN
  for i in range(8) {
    let t = i / 7
    draw.line(P(390 + t * 130, 250 + t * 100), P(396 + t * 130, 240 + t * 100), stroke: 2.4pt + red)
  }
  // STN -> GPi、STN -> GPe（绿）
  draw.bezier(P(520, 360), P(420, 340), P(480, 355), P(440, 340), stroke: 2.6pt + grn)
  draw.bezier(P(520, 360), P(400, 280), P(480, 330), P(430, 300), stroke: 2.6pt + grn)
  // GPi -> T
  badge(445, 300, [I], red)
  for i in range(9) {
    let t = i / 8
    draw.line(P(445 + t * 65, 300 - t * 50), P(451 + t * 65, 288 - t * 50), stroke: 2.4pt + red)
  }
  badge(500, 130, [E], grn)
  draw.bezier(P(500, 120), P(450, 100), P(480, 115), P(465, 105), stroke: 2.6pt + grn)
  draw.bezier(P(450, 100), P(430, 60), P(440, 80), P(435, 70), stroke: 2.6pt + grn)
  T(P(300, 30), [输出至], size: 13pt)
  T(P(300, 56), [皮层], size: 13pt)
  draw.line(P(300, 70), P(300, 95), stroke: 2.6pt + grn)
  badge(300, 105, [E], grn)
  draw.bezier(P(300, 115), P(360, 150), P(320, 130), P(345, 145), stroke: 2.6pt + grn)
  // 图例
  T(P(770, 40), [投射], size: 14pt, anchor: "start")
  badge(770, 75, [E], grn)
  draw.line(P(790, 75), P(820, 75), stroke: 2.6pt + grn)
  T(P(840, 85), [兴奋性谷氨酸], size: 12pt, anchor: "start")
  badge(770, 115, [I], red)
  for i in range(4) {
    draw.line(P(790 + i * 8, 115), P(794 + i * 8, 115), stroke: 2.4pt + red)
  }
  T(P(840, 125), [抑制性 GABA], size: 12pt, anchor: "start")
  T(P(770, 190), [区域], size: 14pt, anchor: "start")
  let rows = (([C], [尾状核]), ([P], [壳核]), ([GPe], [苍白球外侧部]), ([GPi], [苍白球内侧部]), ([STN], [底丘脑核]), ([SN], [黑质]), ([T], [丘脑]))
  for (i, (a, b)) in rows.enumerate() {
    T(P(770, 220 + i * 24), a, size: 12pt, anchor: "start")
    T(P(820, 220 + i * 24), b, size: 12pt, anchor: "start")
  }
  // 底部流程
  draw.line(P(80, 480), P(900, 480), stroke: 1.6pt + black)
  T(P(200, 520), [皮层], size: 13pt)
  ARR(P(270, 520), P(360, 520), stroke: 2.4pt + black, scale: 0.45)
  T(P(320, 495), [谷氨酸], size: 11pt)
  T(P(450, 520), [纹状体], size: 13pt)
  ARR(P(530, 520), P(610, 520), stroke: 2.4pt + black, scale: 0.45)
  T(P(565, 495), [GABA], size: 11pt)
  T(P(760, 505), [苍白球], size: 13pt)
  T(P(760, 533), [外侧部], size: 12pt)
  ARR(P(890, 520), P(950, 520), stroke: 2.4pt + black, scale: 0.45)
  T(P(890, 495), [GABA], size: 11pt)
  T(P(1040, 520), [底丘脑核], size: 13pt)
  T(P(1040, 495), [谷氨酸], size: 11pt)
  draw.line(P(1040, 535), P(1040, 580), P(260, 580), P(260, 620), stroke: 2.4pt + black)
  ARR(P(260, 620), P(360, 620), stroke: 2.4pt + black, scale: 0.45)
  T(P(470, 605), [苍白球], size: 13pt)
  T(P(470, 633), [内侧部], size: 12pt)
  ARR(P(590, 620), P(680, 620), stroke: 2.4pt + black, scale: 0.45)
  T(P(590, 595), [GABA], size: 11pt)
  T(P(740, 620), [丘脑], size: 13pt)
  ARR(P(820, 620), P(900, 620), stroke: 2.4pt + black, scale: 0.45)
  T(P(820, 595), [谷氨酸], size: 11pt)
  T(P(970, 620), [皮层], size: 13pt)
  // 活动状态
  let states = (
    (200, [激活], [增加], [兴奋性], [输出]),
    (450, [激活], [增加], [抑制性], [输出]),
    (760, [抑制], [降低], [抑制性], [输出]),
    (1040, [去抑制], [增加], [兴奋性], [输出]),
  )
  for (x, a, b, c, d) in states {
    T(P(x, 680), a, size: 12pt, fill: rgb("#2a8a4a"))
    T(P(x, 706), b, size: 11pt)
    T(P(x, 732), c, size: 11pt)
    T(P(x, 758), d, size: 11pt)
  }
  T(P(470, 730), [激活], size: 11pt, fill: rgb("#2a8a4a"))
  T(P(470, 756), [增加], size: 10pt)
  T(P(470, 782), [抑制性], size: 10pt)
  T(P(470, 808), [输出], size: 10pt)
  T(P(740, 730), [抑制], size: 11pt, fill: rgb("#c0302a"))
  T(P(740, 756), [降低], size: 10pt)
  T(P(740, 782), [兴奋性], size: 10pt)
  T(P(740, 808), [输出], size: 10pt)
})
