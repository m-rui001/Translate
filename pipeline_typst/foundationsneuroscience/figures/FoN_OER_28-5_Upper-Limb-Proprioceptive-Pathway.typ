// ============================================================
//  图：上肢本体感觉通路（FoN_OER_28-5_Upper-Limb-Proprioceptive-Pathway，1281x~600）
//  颈髓背角 → 楔外核（External cuneate nucleus）→ 楔小脑束 → 小脑；
//  另一支交叉上行经内侧丘系到丘脑 VPL。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  draw.line(P(920, 60), P(920, 560), stroke: (paint: gray, thickness: 1.4pt, dash: (4pt, 4pt)))

  // 左侧层级标签
  T(P(120, 185), [脑桥], size: 11.5pt)
  T(P(120, 285), [延髓], size: 11.5pt)
  T(P(110, 455), [颈段], size: 11.5pt)
  T(P(110, 485), [脊髓], size: 11.5pt)

  // 小脑与 VPL
  T(P(800, 50), [小脑], size: 11.5pt)
  ARR(P(800, 65), P(800, 100), stroke: 2pt + black, scale: 0.45)
  T(P(1050, 80), [VPL], size: 11.5pt)
  T(P(1050, 108), [丘脑], size: 11.5pt)
  ARR(P(1050, 125), P(1050, 165), stroke: 2pt + black, scale: 0.45)
  // 内侧丘系
  draw.line(P(1030, 300), P(1200, 180), stroke: 2.4pt + black)
  T(P(1110, 250), [内侧], size: 11pt, anchor: "start")
  T(P(1110, 278), [丘系], size: 11pt, anchor: "start")

  // 底部背根神经节与背角
  draw.line(P(560, 540), P(760, 540), stroke: 2.4pt + rgb("#e08a2e"))
  draw.circle(P(610, 540), radius: 0.07, fill: rgb("#e08a2e"), stroke: none)
  T(P(680, 500), [背根], size: 11pt)
  T(P(680, 528), [神经节], size: 11pt)
  T(P(880, 560), [背侧], size: 11pt)
  T(P(880, 588), [角], size: 11pt)
  // 背角 → 楔外核
  draw.line(P(760, 540), P(760, 400), stroke: 2.4pt + rgb("#e08a2e"))
  T(P(700, 290), [外侧], size: 11pt)
  T(P(700, 318), [楔束核], size: 11pt)
  // 楔外核 → 楔小脑束 → 小脑
  draw.line(P(760, 400), P(760, 370), P(620, 340), stroke: 2.4pt + black)
  draw.line(P(620, 340), P(610, 110), P(610, 250), P(610, 150), stroke: 2.4pt + black)
  ARR(P(610, 110), P(610, 80), stroke: 2.4pt + black, scale: 0.45)
  draw.line(P(610, 110), P(790, 110), stroke: 2.4pt + rgb("#e08a2e"))
  // 楔外核 → 交叉 → VPL（橙色）
  draw.line(P(760, 430), P(920, 430), stroke: 2.4pt + rgb("#e08a2e"))
  draw.line(P(920, 430), P(1050, 430), stroke: 2.4pt + rgb("#e08a2e"))
  draw.line(P(1050, 430), P(1050, 180), stroke: 2.4pt + rgb("#e08a2e"))
  ARR(P(1050, 180), P(1050, 160), stroke: 2.4pt + rgb("#e08a2e"), scale: 0.45)

  // 标签
  T(P(300, 330), [楔小脑], size: 11pt, anchor: "end")
  T(P(300, 358), [束], size: 11pt, anchor: "end")
  ARR(P(305, 340), P(595, 365), stroke: 0.9pt + black, scale: 0.42)
  T(P(1130, 390), [吻侧], size: 11pt, anchor: "start")
  T(P(1130, 418), [脊髓小脑], size: 11pt, anchor: "start")
  T(P(1130, 446), [束], size: 11pt, anchor: "start")
  ARR(P(1125, 400), P(1070, 425), stroke: 0.9pt + black, scale: 0.42)
  T(P(950, 575), [中线], size: 11pt, anchor: "start")
})
