// ============================================================
//  图：直接通路的激活（FoN_OER_36-5_Direct-Pathway-Activation）
//  与 36-4 相同环路，但标出各级活动状态：纹状体兴奋→GPi 抑制→
//  丘脑脱抑制→皮层兴奋性输出增加。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 870 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en", region: "us")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let E(x, y) = {
  draw.circle(P(x, y), radius: 0.135, fill: rgb("#3a9a5a"), stroke: 1pt + black)
  T(P(x, y), [E], size: 5.5pt, fill: white)
}
#let I(x, y) = {
  draw.circle(P(x, y), radius: 0.135, fill: rgb("#d03a3a"), stroke: 1pt + black)
  T(P(x, y), [I], size: 5.5pt, fill: white)
}
#let D(x, y) = {
  draw.circle(P(x, y), radius: 0.135, fill: rgb("#3a8ad0"), stroke: 1pt + black)
  T(P(x, y), [⊕], size: 5.5pt, fill: white)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 870), fill: white, stroke: none)

  let oc = 2pt + black
  let grn = rgb("#3a9a5a")
  let red = rgb("#d03a3a")
  let blu = rgb("#3a8ad0")
  draw.rect(P(200, 80), P(660, 440), fill: white, stroke: 2pt + black)
  // 核团
  draw.circle(P(400, 120), radius: (26 * u, 28 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(400, 120), [C], size: 8pt)
  draw.bezier(P(280, 200), P(330, 180), P(300, 185), P(318, 182), stroke: oc)
  draw.bezier(P(330, 180), P(345, 270), P(345, 210), P(347, 240), stroke: oc)
  draw.bezier(P(345, 270), P(310, 330), P(335, 300), P(322, 320), stroke: oc)
  draw.bezier(P(310, 330), P(265, 290), P(290, 320), P(275, 305), stroke: oc)
  draw.bezier(P(265, 290), P(280, 200), P(260, 245), P(270, 220), stroke: oc)
  T(P(310, 250), [P], size: 8pt)
  draw.bezier(P(355, 200), P(385, 200), P(365, 205), P(378, 202), stroke: oc)
  draw.bezier(P(385, 200), P(395, 280), P(397, 235), P(397, 260), stroke: oc)
  draw.bezier(P(395, 280), P(365, 310), P(385, 300), P(377, 310), stroke: oc)
  draw.bezier(P(365, 310), P(355, 270), P(352, 292), P(354, 280), stroke: oc)
  draw.bezier(P(355, 270), P(355, 200), P(350, 235), P(352, 218), stroke: oc)
  T(P(375, 250), [GPe], size: 8.5pt)
  draw.bezier(P(355, 330), P(395, 330), P(370, 335), P(385, 332), stroke: oc)
  draw.bezier(P(395, 330), P(395, 390), P(400, 355), P(398, 378), stroke: oc)
  draw.bezier(P(395, 390), P(355, 405), P(385, 400), P(370, 405), stroke: oc)
  draw.bezier(P(355, 405), P(340, 360), P(342, 392), P(340, 375), stroke: oc)
  draw.bezier(P(340, 360), P(355, 330), P(340, 345), P(346, 335), stroke: oc)
  T(P(370, 370), [GPi], size: 8.5pt)
  draw.circle(P(550, 370), radius: (34 * u, 22 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 370), [STN], size: 7.5pt)
  draw.circle(P(590, 420), radius: (26 * u, 16 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(590, 420), [SN], size: 7pt)
  draw.circle(P(550, 200), radius: (85 * u, 80 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 200), [T], size: 11pt)

  // 皮层输入（绿，活动增强）到 C 和 P
  T(P(520, 38), [输入来自], size: 8.5pt, anchor: "start")
  T(P(520, 62), [皮层], size: 8.5pt, anchor: "start")
  draw.line(P(500, 74), P(470, 102), stroke: 3.4pt + grn)
  E(455, 112)
  draw.bezier(P(445, 118), P(400, 130), P(430, 122), P(415, 128), stroke: 3.4pt + grn)
  draw.bezier(P(455, 122), P(360, 210), P(410, 165), P(380, 195), stroke: 3.4pt + grn)
  // C/P（D1 兴奋）-> GPi（红虚线，活动增强）
  I(330, 155)
  I(340, 255)
  for i in range(5) {
    draw.line(P(350 + i * 8, 165 + i * 8), P(352 + i * 8, 155 + i * 8), stroke: 3.2pt + red)
  }
  draw.bezier(P(360, 215), P(420, 260), P(390, 230), P(415, 250), stroke: 3.2pt + red)
  I(440, 300)
  for i in range(9) {
    let t = i / 8
    draw.line(P(440 + t * 70, 300 - t * 50), P(446 + t * 70, 288 - t * 50), stroke: 3.2pt + red)
  }
  // 丘脑 -> 皮层（绿，活动增强）
  E(500, 130)
  draw.bezier(P(500, 120), P(450, 100), P(480, 115), P(465, 105), stroke: 3.4pt + grn)
  draw.bezier(P(450, 100), P(430, 70), P(440, 85), P(435, 75), stroke: 3.4pt + grn)
  // 输出到皮层（上方绿，活动增强）
  T(P(300, 38), [输出至], size: 8.5pt)
  T(P(300, 62), [皮层], size: 8.5pt)
  draw.line(P(300, 74), P(300, 98), stroke: 3.4pt + grn)
  E(300, 110)
  draw.bezier(P(300, 120), P(360, 150), P(320, 130), P(345, 145), stroke: 3.4pt + grn)
  // 黑质多巴胺（蓝，活动增强）-> 纹状体
  D(630, 410)
  draw.bezier(P(630, 400), P(500, 370), P(570, 390), P(530, 375), stroke: 3.4pt + blu)
  draw.bezier(P(500, 370), P(360, 270), P(430, 320), P(390, 290), stroke: 3.4pt + blu)
  draw.line(P(360, 270), P(345, 260), stroke: 3.4pt + blu)

  // 图例
  T(P(810, 52), [投射], size: 9pt, anchor: "start")
  E(810, 82)
  draw.line(P(832, 82), P(862, 82), stroke: 2.4pt + grn)
  T(P(880, 85), [兴奋性谷氨酸], size: 8pt, anchor: "start")
  D(810, 114)
  draw.line(P(832, 114), P(862, 114), stroke: 2.4pt + blu)
  T(P(880, 117), [兴奋性多巴胺], size: 8pt, anchor: "start")
  I(810, 146)
  for i in range(4) {
    draw.line(P(832 + i * 8, 146), P(836 + i * 8, 146), stroke: 2.4pt + red)
  }
  T(P(880, 149), [抑制性 GABA], size: 8pt, anchor: "start")
  T(P(810, 205), [区域], size: 9pt, anchor: "start")
  let rows = (([C], [尾状核]), ([P], [壳核]), ([GPe], [苍白球外侧部]), ([GPi], [苍白球内侧部]), ([STN], [底丘脑核]), ([SN], [黑质]), ([T], [丘脑]))
  for (i, (a, b)) in rows.enumerate() {
    T(P(810, 235 + i * 25), a, size: 8pt, anchor: "start")
    T(P(862, 235 + i * 25), b, size: 8pt, anchor: "start")
  }

  // 底部流程（粗箭头=活动增强，细箭头=活动减弱）
  draw.line(P(80, 500), P(1200, 500), stroke: 1.4pt + black)
  T(P(260, 590), [皮层], size: 8.5pt)
  T(P(220, 665), [黑质], size: 8.5pt)
  T(P(330, 728), [多巴胺], size: 7.5pt)
  for i in range(3) {
    draw.line(P(330, 682 + i * 11), P(330, 688 + i * 11), stroke: 1.2pt + black)
  }
  draw.line(P(300, 600), P(410, 632), stroke: 3.2pt + black)
  draw.line(P(300, 665), P(410, 632), stroke: 3.2pt + black)
  T(P(352, 578), [谷氨酸], size: 7.5pt)
  ARR(P(410, 632), P(468, 632), stroke: 3.2pt + black, scale: 0.55)
  T(P(540, 610), [纹状体], size: 8.5pt)
  T(P(540, 637), [D1 受体], size: 7.5pt)
  T(P(540, 662), [兴奋性], size: 7.5pt)
  T(P(612, 568), [GABA], size: 7.5pt)
  for i in range(4) {
    draw.line(P(612, 580 + i * 12), P(612, 588 + i * 12), stroke: 1.2pt + black)
  }
  ARR(P(590, 632), P(655, 632), stroke: 3.2pt + black, scale: 0.55)
  T(P(772, 610), [苍白球], size: 8.5pt)
  T(P(772, 637), [内侧部], size: 7.5pt)
  T(P(882, 568), [GABA], size: 7.5pt)
  for i in range(4) {
    draw.line(P(882, 580 + i * 12), P(882, 588 + i * 12), stroke: 1.2pt + black)
  }
  ARR(P(868, 632), P(922, 632), stroke: 1.4pt + rgb("#555555"), scale: 0.45)
  T(P(980, 632), [丘脑], size: 8.5pt)
  T(P(1052, 568), [谷氨酸], size: 7.5pt)
  for i in range(4) {
    draw.line(P(1052, 580 + i * 12), P(1052, 588 + i * 12), stroke: 1.2pt + black)
  }
  ARR(P(1036, 632), P(1090, 632), stroke: 3.2pt + black, scale: 0.55)
  T(P(1150, 632), [皮层], size: 8.5pt)

  // 各级活动状态
  let gcol = rgb("#2a8a4a")
  let rcol = rgb("#c0302a")
  T(P(540, 715), [激活], size: 8.5pt, fill: gcol)
  T(P(540, 742), [增加], size: 7.5pt)
  T(P(540, 767), [兴奋性输出], size: 7.5pt)
  T(P(772, 715), [激活], size: 8.5pt, fill: gcol)
  T(P(772, 742), [增加], size: 7.5pt)
  T(P(772, 767), [抑制性输出], size: 7.5pt)
  T(P(972, 715), [抑制], size: 8.5pt, fill: rcol)
  T(P(972, 742), [降低], size: 7.5pt)
  T(P(972, 767), [抑制性输出], size: 7.5pt)
  T(P(1130, 715), [去抑制], size: 8.5pt, fill: gcol)
  T(P(1130, 742), [增加], size: 7.5pt)
  T(P(1130, 767), [兴奋性输出], size: 7.5pt)
})
