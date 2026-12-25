// ============================================================
//  图：下丘的传入与传出通路（FoN_OER_30-5_Inferior-Colliculus-Pathway-1，1281x~500）
//  脑干三核团（耳蜗核、上橄榄、外侧丘系核）汇聚到下丘；
//  下丘输出至内侧膝状体（丘脑）与上丘（中脑）。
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

  // 左列脑干核团
  T(P(300, 40), [耳蜗核], size: 13pt)
  T(P(300, 135), [上橄榄核], size: 13pt)
  T(P(260, 215), [核], size: 13pt)
  T(P(260, 243), [外侧丘系], size: 13pt)
  // 汇聚箭头
  ARR(P(390, 70), P(450, 115), stroke: 1.8pt + black, scale: 0.45)
  ARR(P(390, 150), P(450, 145), stroke: 1.8pt + black, scale: 0.45)
  ARR(P(390, 225), P(450, 175), stroke: 1.8pt + black, scale: 0.45)

  // 下丘
  T(P(580, 145), [下丘], size: 13pt)

  // 输出
  ARR(P(650, 105), P(880, 75), stroke: 1.8pt + black, scale: 0.45)
  T(P(1020, 75), [内侧膝状体], size: 13pt)
  T(P(1020, 103), [核团], size: 13pt)
  ARR(P(620, 165), P(670, 205), stroke: 1.8pt + black, scale: 0.45)
  T(P(800, 215), [上丘], size: 13pt)

  // 底部分区标签
  T(P(240, 360), [脑干], size: 14pt)
  T(P(540, 360), [中脑], size: 14pt)
  T(P(700, 360), [中脑], size: 14pt)
  T(P(920, 360), [丘脑], size: 14pt)
})
