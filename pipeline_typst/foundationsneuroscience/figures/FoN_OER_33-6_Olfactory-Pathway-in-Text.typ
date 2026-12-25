// ============================================================
//  图：嗅觉皮层通路（FoN_OER_33-4_Olfactory-Cortex，1281x~450）
//  气味分子 -> 嗅受体神经元 -> 嗅球 -> 梨状皮层 -> 内嗅皮层/海马、
//  下丘脑、丘脑 -> 眶额皮层等；右侧为投射类型图例。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  T(P(170, 100), [气味], size: 13pt)
  ARR(P(170, 115), P(170, 160), stroke: 1.8pt + black, scale: 0.42)
  T(P(170, 190), [嗅], size: 13pt)
  T(P(170, 218), [感受器神经元], size: 13pt)
  ARR(P(170, 232), P(170, 272), stroke: 1.8pt + black, scale: 0.42)
  T(P(170, 302), [嗅球], size: 13pt)
  ARR(P(170, 318), P(170, 360), stroke: 1.8pt + black, scale: 0.42)
  T(P(170, 392), [梨状皮层], size: 13pt)
  T(P(170, 420), [(初级嗅)], size: 12pt)
  T(P(170, 448), [皮层)], size: 12pt)

  // 分支
  draw.line(P(300, 400), P(380, 300), stroke: 1.6pt + black)
  ARR(P(380, 300), P(560, 180), stroke: 1.8pt + black, scale: 0.42)
  T(P(610, 165), [1], size: 13pt)
  T(P(650, 165), [内嗅], size: 13pt, anchor: "start")
  T(P(650, 193), [皮层], size: 13pt, anchor: "start")
  ARR(P(660, 205), P(700, 240), stroke: 1.8pt + black, scale: 0.42)
  T(P(740, 270), [海马], size: 13pt)
  draw.line(P(720, 260), P(680, 180), stroke: 1.6pt + black)

  ARR(P(580, 180), P(560, 300), stroke: 1.8pt + black, scale: 0.42)
  T(P(610, 305), [2], size: 13pt)
  T(P(650, 305), [下丘脑], size: 13pt, anchor: "start")

  ARR(P(580, 150), P(740, 150), stroke: 1.8pt + black, scale: 0.42)
  T(P(790, 145), [3], size: 13pt)
  T(P(830, 145), [丘脑], size: 13pt, anchor: "start")

  ARR(P(760, 180), P(820, 250), stroke: 1.8pt + black, scale: 0.42)
  T(P(610, 250), [4], size: 13pt)
  T(P(650, 250), [眶额], size: 13pt, anchor: "start")
  T(P(650, 278), [皮层], size: 13pt, anchor: "start")
  draw.line(P(870, 160), P(880, 230), stroke: 1.6pt + black)

  // ---------- 图例 ----------
  T(P(1000, 90), [兴奋性], size: 12pt, anchor: "start")
  draw.line(P(950, 95), P(985, 95), stroke: 1.8pt + black)
  ARR(P(985, 95), P(998, 95), stroke: 1.8pt + black, scale: 0.4)
  T(P(1000, 150), [抑制性投射], size: 12pt, anchor: "start")
  for i in range(3) {
    draw.line(P(955 + i * 8, 145), P(961 + i * 8, 145), stroke: 2pt + black)
  }
  T(P(1000, 210), [调节通路], size: 12pt, anchor: "start")
  draw.line(P(950, 215), P(985, 215), stroke: 3pt + rgb("#888888"))
  ARR(P(985, 215), P(998, 215), stroke: 3pt + rgb("#888888"), scale: 0.4)
})
