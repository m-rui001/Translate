// ============================================================
//  图：基底核的输出（FoN_OER_36-3_Basal-Ganglia-Output，1281x~620）
//  苍白球内侧部（GPi，GABA 能）抑制丘脑；丘脑以谷氨酸能投射回皮层，
//  构成皮层—基底核—丘脑—皮层环路。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let E(x, y) = {
  draw.circle(P(x, y), radius: 0.09, fill: rgb("#3a9a5a"), stroke: 1.2pt + black)
  T(P(x, y), [E], size: 8pt, fill: white)
}
#let I(x, y) = {
  draw.circle(P(x, y), radius: 0.09, fill: rgb("#d03a3a"), stroke: 1.2pt + black)
  T(P(x, y), [I], size: 8pt, fill: white)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  let oc = 2pt + black
  let grn = rgb("#3a9a5a")
  let red = rgb("#d03a3a")
  // ---------- 放大框 ----------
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
  T(P(590, 420), [SN], size: 11pt)
  draw.circle(P(550, 200), radius: (85 * u, 80 * u), fill: rgb("#e8d8c8"), stroke: oc)
  T(P(550, 200), [T], size: 14pt)

  // 投射：皮层 -> 纹状体（绿）
  T(P(380, 30), [输出至], size: 13pt)
  T(P(380, 56), [皮层], size: 13pt)
  draw.line(P(380, 70), P(380, 90), stroke: 2.6pt + grn)
  E(380, 100)
  draw.bezier(P(380, 110), P(300, 150), P(350, 125), P(320, 140), stroke: 2.6pt + grn)
  draw.bezier(P(380, 110), P(400, 150), P(390, 125), P(398, 140), stroke: 2.6pt + grn)
  // GPi -> 丘脑（红虚线，抑制）
  I(440, 280)
  for i in range(9) {
    let t = i / 8
    let x = 440 + t * 70
    let y = 280 - t * 40
    draw.line(P(x, y), P(x + 6, y - 12), stroke: 2.4pt + red)
  }
  // 丘脑 -> 皮层（绿）
  E(500, 130)
  draw.bezier(P(500, 120), P(450, 100), P(480, 115), P(465, 105), stroke: 2.6pt + grn)
  draw.bezier(P(450, 100), P(430, 60), P(440, 80), P(435, 70), stroke: 2.6pt + grn)
  draw.bezier(P(500, 140), P(500, 140), P(500, 140), P(500, 140), stroke: none)

  // 图例
  T(P(810, 50), [投射], size: 14pt, anchor: "start")
  E(810, 90)
  draw.line(P(830, 90), P(860, 90), stroke: 2.6pt + grn)
  T(P(880, 100), [兴奋性谷氨酸], size: 12pt, anchor: "start")
  I(810, 135)
  for i in range(4) {
    draw.line(P(830 + i * 8, 135), P(834 + i * 8, 135), stroke: 2.4pt + red)
  }
  T(P(880, 145), [抑制性 GABA], size: 12pt, anchor: "start")
  // Regions
  T(P(810, 210), [区域], size: 14pt, anchor: "start")
  let rows = (([C], [尾状核]), ([P], [壳核]), ([GPe], [苍白球外侧部]), ([GPi], [苍白球内侧部]), ([STN], [底丘脑核]), ([SN], [黑质]), ([T], [丘脑]))
  for (i, (a, b)) in rows.enumerate() {
    T(P(810, 240 + i * 24), a, size: 12pt, anchor: "start")
    T(P(860, 240 + i * 24), b, size: 12pt, anchor: "start")
  }
  // 分隔线 + 底部
  draw.line(P(80, 500), P(900, 500), stroke: 1.6pt + black)
  T(P(300, 560), [苍白球], size: 13pt, anchor: "end")
  T(P(300, 588), [内侧部], size: 13pt, anchor: "end")
  ARR(P(310, 570), P(480, 570), stroke: 2.4pt + black, scale: 0.45)
  T(P(400, 550), [GABA], size: 12pt)
  T(P(540, 570), [丘脑], size: 13pt)
  ARR(P(560, 570), P(650, 570), stroke: 2.4pt + black, scale: 0.45)
  T(P(600, 550), [谷氨酸], size: 12pt)
  T(P(700, 570), [皮层], size: 13pt)
})
