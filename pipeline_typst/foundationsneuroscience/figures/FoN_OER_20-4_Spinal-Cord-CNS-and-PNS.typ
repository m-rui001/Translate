// ============================================================
//  图：脊髓的中枢与周围部分（FoN_OER_20-4_Spinal-Cord-CNS-and-PNS，1281x503）
//  脊髓横断面：浅橙色为中枢神经系统（脊髓本身），
//  蓝色为周围神经系统（背根、背根神经节、腹根与脊神经）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 503 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 503), fill: white, stroke: none)

  spinal-base(u, dy: -175, body: rgb("#f0c0a8"), gray: rgb("#b09a8a"), nerve: rgb("#2f9fe0"))

  // 图例
  draw.rect(P(590, 428), P(618, 456), fill: rgb("#f0c0a8"), stroke: 1.2pt + black)
  T(P(632, 442), [中枢神经系统], size: 11pt, anchor: "start")
  draw.rect(P(590, 466), P(618, 494), fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  T(P(632, 480), [周围神经系统], size: 11pt, anchor: "start")
})
