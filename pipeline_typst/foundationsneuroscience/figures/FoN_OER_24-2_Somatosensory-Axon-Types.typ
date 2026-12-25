// ============================================================
//  图：躯体感觉传入轴突类型（FoN_OER_24-2_Somatosensory-Axon-Types，1281x~500）
//  四种轴突横断面（Group I、Aβ、Aδ、C），由粗到细，髓鞘层数递减；
//  下标注 Axon type 与 Sensation（本体感觉/触觉/痛温/痛温痒）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 有髓轴突横断面：绿色轴突核 + 若干髓鞘同心环
#let axon-section(cx, cy, r, rings) = {
  for i in range(rings) {
    draw.circle(P(cx, cy), radius: (r + 10 * i + 8) * u, fill: none, stroke: 1.2pt + black)
  }
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#1f9b4f"), stroke: 1.6pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  T(P(150, 40), [最快], size: 11pt)
  T(P(1100, 40), [最慢], size: 11pt)

  // 四个横断面（由粗到细）
  axon-section(250, 160, 55, 5)
  axon-section(520, 160, 38, 4)
  axon-section(790, 160, 16, 2)
  axon-section(1060, 160, 9, 0)

  // Axon / Myelin 标签
  T(P(30, 105), [轴突], size: 10pt, anchor: "start")
  ARR(P(75, 112), P(205, 135), stroke: 0.9pt + black, scale: 0.42)
  T(P(20, 178), [髓鞘], size: 10pt, anchor: "start")
  ARR(P(75, 180), P(175, 180), stroke: 0.9pt + black, scale: 0.42)

  // 下方两行标签
  T(P(30, 295), [轴突类型], size: 11pt, anchor: "start")
  T(P(30, 390), [感觉], size: 11pt, anchor: "start")

  T(P(250, 295), [I 类], size: 10pt)
  T(P(520, 295), [Aβ], size: 10pt)
  T(P(790, 295), [Aδ], size: 10pt)
  T(P(1060, 295), [C], size: 10pt)

  T(P(250, 395), [本体感觉], size: 10pt)
  T(P(520, 395), [触觉], size: 10pt)
  T(P(790, 380), [痛觉], size: 10pt)
  T(P(790, 412), [温度], size: 10pt)
  T(P(1060, 380), [痛觉], size: 10pt)
  T(P(1060, 412), [温度], size: 10pt)
  T(P(1060, 444), [痒], size: 10pt)
})
