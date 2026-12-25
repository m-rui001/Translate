// ============================================================
//  图：后脑（FoN_OER_18-6_Hindbrain，1281x651）
//  大脑外侧面：小脑（Cerebellum，紫色条纹）、脑干（Brainstem，棕色）
//  与脊髓（Spinal cord，黄色）。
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

  brain-lat(u, hl: none)
  T(P(1130, 420), [小脑], size: 10.5pt, anchor: "start")
  ARR(P(1125, 425), P(1020, 450), stroke: 1pt + black, scale: 0.5)
  T(P(380, 600), [脑干], size: 10.5pt)
  ARR(P(465, 590), P(670, 590), stroke: 1pt + black, scale: 0.5)
  T(P(1120, 600), [脊髓], size: 10.5pt, anchor: "start")
  ARR(P(1115, 605), P(860, 690), stroke: 1pt + black, scale: 0.5)
})
