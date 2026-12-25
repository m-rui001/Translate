// ============================================================
//  图：中央后回的分区（FoN_OER_26-7_Postcentral-Gyrus，1281x~500）
//  冠状切面皮质带：3a、3b、1、2 区位于中央后回，
//  5、7 区位于后顶叶皮层；左侧为中央沟。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  let oc = 2.2pt + black
  // ---------- 中央沟（左侧下降的脑沟） ----------
  draw.bezier(P(300, 90), P(310, 130), P(305, 105), P(308, 118), stroke: oc)
  draw.bezier(P(310, 130), P(330, 240), P(320, 180), P(325, 215), stroke: oc)
  draw.bezier(P(330, 240), P(330, 360), P(332, 300), P(332, 330), stroke: oc)
  // ---------- 中央后回（隆起，含 3a/3b/1/2 区） ----------
  // 外轮廓：自中央沟底部向上隆起再向下，最后接到后顶叶
  draw.bezier(P(330, 360), P(390, 430), P(350, 410), P(375, 425), stroke: oc)
  draw.bezier(P(390, 430), P(420, 420), P(405, 428), P(415, 425), stroke: oc)
  // 3a 区（底部深紫红小条）
  draw.line(..(P(340, 350), P(400, 350), P(405, 420), P(350, 420)), close: true, fill: rgb("#8a3a5a"), stroke: 1.6pt + black)
  // 3b 区（外侧竖条）
  draw.line(..(P(340, 200), P(410, 180), P(415, 350), P(345, 350)), close: true, fill: rgb("#9a4a6a"), stroke: 1.6pt + black)
  // 1 区（顶部拱形）
  draw.bezier(P(410, 180), P(480, 120), P(440, 135), P(465, 118), stroke: oc)
  draw.line(..(P(410, 180), P(480, 120), P(600, 120), P(640, 190), P(415, 200)), close: true, fill: rgb("#8a3a5a"), stroke: 1.6pt + black)
  // 2 区（内侧下降部）
  draw.line(..(P(600, 120), P(640, 190), P(630, 350), P(570, 345), P(580, 200), P(565, 150)), close: true, fill: rgb("#7a2a4a"), stroke: 1.6pt + black)
  // 2 区延伸到沟底（内侧壁）
  draw.line(..(P(570, 345), P(630, 350), P(630, 400), P(580, 410)), close: true, fill: rgb("#7a2a4a"), stroke: 1.6pt + black)
  // 后顶叶（5 区紫蓝、7 区淡紫）
  draw.bezier(P(630, 350), P(680, 420), P(650, 395), P(665, 410), stroke: oc)
  draw.line(..(P(630, 190), P(650, 130), P(710, 150), P(730, 290), P(700, 330), P(640, 300)), close: true, fill: rgb("#8a8ad0"), stroke: 1.6pt + black)
  draw.line(..(P(650, 130), P(700, 90), P(790, 90), P(830, 150), P(820, 250), P(730, 290), P(710, 150)), close: true, fill: rgb("#b09ad8"), stroke: 1.6pt + black)
  // 后顶叶底部外轮廓
  draw.bezier(P(700, 330), P(790, 380), P(740, 360), P(770, 375), stroke: oc)
  draw.bezier(P(790, 380), P(830, 360), P(810, 375), P(820, 365), stroke: oc)
  // 底部外轮廓（中央沟后壁向下）
  draw.bezier(P(390, 430), P(470, 420), P(430, 428), P(455, 425), stroke: oc)
  draw.bezier(P(470, 420), P(530, 400), P(500, 412), P(520, 405), stroke: oc)
  draw.bezier(P(530, 400), P(600, 410), P(565, 405), P(585, 410), stroke: oc)
  draw.bezier(P(600, 410), P(650, 420), P(630, 415), P(640, 420), stroke: oc)
  draw.bezier(P(650, 420), P(690, 400), P(670, 412), P(682, 408), stroke: oc)

  // 分区编号
  T(P(378, 250), [3b], size: 11pt, fill: white)
  T(P(378, 385), [3a], size: 11pt, fill: white)
  T(P(505, 160), [1], size: 11pt, fill: white)
  T(P(600, 270), [2], size: 11pt, fill: white)
  T(P(675, 245), [5], size: 11pt, fill: white)
  T(P(755, 195), [7], size: 11pt, fill: white)

  // 标签
  T(P(230, 40), [中央沟], size: 11pt)
  ARR(P(280, 60), P(305, 120), stroke: 0.9pt + black, scale: 0.45)
  T(P(520, 40), [中央后回], size: 11pt)
  ARR(P(520, 60), P(505, 115), stroke: 0.9pt + black, scale: 0.45)
  T(P(820, 45), [后顶叶], size: 11pt)
  T(P(820, 75), [皮层], size: 11pt)
  ARR(P(820, 88), P(760, 135), stroke: 0.9pt + black, scale: 0.45)
})
