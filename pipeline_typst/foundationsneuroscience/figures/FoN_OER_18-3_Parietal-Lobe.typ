// ============================================================
//  图：顶叶（FoN_OER_18-3_Parietal-Lobe，1281x711）
//  大脑外侧面：粉色为顶叶（Parietal lobe），深红色条带为
//  中央后回（Postcentral gyrus，初级躯体感觉皮层），其前为中央沟。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 711 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 711), fill: white, stroke: none)

  brain-lat(u, hl: "parietal")
  // 中央后回（深红色条带）
  draw.line(..(P(500, 140), P(545, 155), P(570, 260), P(578, 370), P(540, 430), P(505, 420), P(530, 330), P(525, 235)), close: true, fill: rgb("#8a2a4f"), stroke: 1.2pt + black)
  // 中央沟（黑色线）
  draw.bezier(P(490, 140), P(505, 280), P(512, 210), P(520, 300), stroke: 2.4pt + black)
  draw.bezier(P(520, 300), P(525, 380), P(528, 340), P(522, 410), stroke: 2.4pt + black)

  T(P(330, 40), [中央沟], size: 10.5pt)
  ARR(P(385, 55), P(500, 140), stroke: 1pt + black, scale: 0.5)
  T(P(560, 55), [中央后回], size: 10.5pt)
  T(P(600, 85), [初级躯体感觉], size: 10.5pt)
  T(P(640, 115), [皮层], size: 10.5pt)
  ARR(P(580, 105), P(545, 220), stroke: 1pt + black, scale: 0.5)
  T(P(820, 230), [顶叶], size: 10.5pt)
  T(P(820, 260), [叶], size: 10.5pt)
  ARR(P(810, 265), P(660, 340), stroke: 1pt + black, scale: 0.5)
})
