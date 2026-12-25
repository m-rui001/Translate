// ============================================================
//  图：颞叶（FoN_OER_18-4_Temporal-Lobe，1281x651）
//  大脑外侧面：绿色为颞叶（Temporal lobe），其上方裂隙为外侧裂。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 651 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 651), fill: white, stroke: none)

  brain-lat(u, hl: "temporal")
  // 外侧裂（加粗黑线）
  draw.bezier(P(430, 445), P(560, 430), P(490, 440), P(600, 435), stroke: 2.4pt + black)
  draw.bezier(P(600, 435), P(760, 440), P(680, 435), P(790, 455), stroke: 2.4pt + black)

  T(P(210, 545), [外侧裂], size: 10.5pt)
  ARR(P(330, 530), P(430, 455), stroke: 1pt + black, scale: 0.5)
  T(P(280, 595), [颞], size: 10.5pt)
  T(P(280, 625), [叶], size: 10.5pt)
  ARR(P(360, 600), P(470, 525), stroke: 1pt + black, scale: 0.5)
})
