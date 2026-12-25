// ============================================================
//  图：基底核间接通路（FoN_OER_36-6_Basal-Ganglia-Indirect-Pathway，1281x~620）
//  皮层兴奋纹状体 D2 细胞 → 抑制 GPe → 解除对 STN 的抑制 →
//  STN 兴奋 GPi → GPi 抑制丘脑 → 皮层输出减少；黑质多巴胺抑制 D2 细胞。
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
  let blu = rgb("#3a8ad0")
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

  // 皮层输入（绿）
  T(P(560, 20), [输入来自], size: 13pt, anchor: "start")
  T(P(560, 48), [皮层], size: 13pt, anchor: "start")
  draw.line(P(500, 60), P(470, 100), stroke: 2.6pt + grn)
  badge(455, 110, [E], grn)
  draw.bezier(P(445, 115), P(400, 130), P(430, 120), P(415, 128), stroke: 2.6pt + grn)
  draw.bezier(P(455, 120), P(360, 210), P(410, 165), P(380, 195), stroke: 2.6pt + grn)
  // 纹状体（D2 抑制）-> GPe
  badge(330, 150, [I], red)
  badge(340, 250, [I], red)
  for i in range(4) {
    draw.line(P(350 + i * 8, 230 + i * 8), P(352 + i * 8, 220 + i * 8), stroke: 2.4pt + red)
  }
  draw.bezier(P(360, 215), P(390, 250), P(375, 230), P(385, 245), stroke: 2.4pt + red)
  // GPe -> STN（红虚线）
  for i in range(8) {
    let t = i / 7
    draw.line(P(390 + t * 130, 250 + t * 100), P(396 + t * 130, 240 + t * 100), stroke: 2.4pt + red)
  }
  // STN -> GPi（绿），STN -> T?? 原图为 STN -> GPi
  draw.bezier(P(520, 360), P(420, 340), P(480, 355), P(440, 340), stroke: 2.6pt + grn)
  // 也要 STN -> GPe? 原图中有 STN -> GPe 分支（绿）
  draw.bezier(P(520, 360), P(400, 280), P(480, 330), P(430, 300), stroke: 2.6pt + grn)
  // GPi -> T（红虚线，抑制）
  badge(440, 300, [I], red)
  for i in range(9) {
    let t = i / 8
    draw.line(P(440 + t * 70, 300 - t * 50), P(446 + t * 70, 288 - t * 50), stroke: 2.4pt + red)
  }
  // 丘脑 -> 皮层（绿）
  badge(500, 130, [E], grn)
  draw.bezier(P(500, 120), P(450, 100), P(480, 115), P(465, 105), stroke: 2.6pt + grn)
  draw.bezier(P(450, 100), P(430, 60), P(440, 80), P(435, 70), stroke: 2.6pt + grn)
  // 输出到皮层
  T(P(300, 30), [输出至], size: 13pt)
  T(P(300, 56), [皮层], size: 13pt)
  draw.line(P(300, 70), P(300, 95), stroke: 2.6pt + grn)
  badge(300, 105, [E], grn)
  draw.bezier(P(300, 115), P(360, 150), P(320, 130), P(345, 145), stroke: 2.6pt + grn)
  // 黑质多巴胺（蓝，抑制 D2）
  badge(630, 410, [⊖], blu)
  draw.bezier(P(630, 400), P(500, 360), P(570, 385), P(530, 370), stroke: 2.6pt + blu)
  draw.bezier(P(500, 360), P(360, 270), P(430, 315), P(390, 290), stroke: 2.6pt + blu)
  draw.line(P(360, 270), P(345, 260), stroke: 2.6pt + blu)

  // 图例
  T(P(770, 40), [投射], size: 14pt, anchor: "start")
  badge(770, 75, [E], grn)
  draw.line(P(790, 75), P(820, 75), stroke: 2.6pt + grn)
  T(P(840, 85), [兴奋性谷氨酸], size: 12pt, anchor: "start")
  badge(770, 115, [⊖], blu)
  draw.line(P(790, 115), P(820, 115), stroke: 2.6pt + blu)
  T(P(840, 125), [抑制性多巴胺], size: 12pt, anchor: "start")
  badge(770, 155, [I], red)
  for i in range(4) {
    draw.line(P(790 + i * 8, 155), P(794 + i * 8, 155), stroke: 2.4pt + red)
  }
  T(P(840, 165), [抑制性 GABA], size: 12pt, anchor: "start")
  T(P(770, 225), [区域], size: 14pt, anchor: "start")
  let rows = (([C], [尾状核]), ([P], [壳核]), ([GPe], [苍白球外侧部]), ([GPi], [苍白球内侧部]), ([STN], [底丘脑核]), ([SN], [黑质]), ([T], [丘脑]))
  for (i, (a, b)) in rows.enumerate() {
    T(P(770, 255 + i * 24), a, size: 12pt, anchor: "start")
    T(P(820, 255 + i * 24), b, size: 12pt, anchor: "start")
  }
  // 底部流程
  draw.line(P(80, 500), P(900, 500), stroke: 1.6pt + black)
  T(P(200, 545), [皮层], size: 13pt)
  T(P(200, 620), [黑质], size: 13pt)
  T(P(200, 588), [多巴胺], size: 11pt)
  draw.line(P(280, 545), P(370, 560), stroke: 2.4pt + black)
  draw.line(P(280, 620), P(370, 560), stroke: 2.4pt + black)
  T(P(325, 530), [谷氨酸], size: 11pt)
  ARR(P(370, 560), P(440, 560), stroke: 2.4pt + black, scale: 0.45)
  T(P(490, 540), [纹状体], size: 13pt)
  T(P(490, 568), [D2 受体], size: 12pt)
  T(P(490, 596), [抑制性], size: 12pt)
  ARR(P(560, 560), P(640, 560), stroke: 2.4pt + black, scale: 0.45)
  T(P(700, 545), [苍白球], size: 13pt)
  T(P(700, 573), [外侧部], size: 12pt)
  ARR(P(820, 560), P(880, 560), stroke: 2.4pt + black, scale: 0.45)
  T(P(700, 530), [GABA], size: 12pt)
  T(P(940, 560), [底丘脑核], size: 13pt)
  T(P(900, 530), [谷氨酸], size: 11pt)
  // 折回 GPi -> T -> Cortex
  draw.line(P(940, 585), P(940, 640), P(300, 640), P(300, 680), stroke: 2.4pt + black)
  ARR(P(300, 680), P(400, 680), stroke: 2.4pt + black, scale: 0.45)
  T(P(480, 660), [苍白球], size: 13pt)
  T(P(480, 688), [内侧部], size: 12pt)
  ARR(P(560, 680), P(660, 680), stroke: 2.4pt + black, scale: 0.45)
  T(P(560, 650), [GABA], size: 12pt)
  T(P(720, 680), [丘脑], size: 13pt)
  ARR(P(790, 680), P(880, 680), stroke: 2.4pt + black, scale: 0.45)
  T(P(790, 650), [谷氨酸], size: 11pt)
  T(P(960, 680), [皮层], size: 13pt)
})
