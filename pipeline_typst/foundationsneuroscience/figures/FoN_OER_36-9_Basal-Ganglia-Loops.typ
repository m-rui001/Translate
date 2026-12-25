// ============================================================
//  图：基底核环路（FoN_OER_36-9_Basal-Ganglia-Loops，1281x~200）
//  皮层 → 纹状体 → 内部处理 → 苍白球 → 丘脑 → 皮层。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 200 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 200), fill: white, stroke: none)

  T(P(180, 100), [皮层], size: 15pt)
  ARR(P(250, 95), P(320, 95), stroke: 2pt + black, scale: 0.45)
  T(P(430, 100), [纹状体], size: 15pt)
  ARR(P(520, 95), P(590, 95), stroke: 2pt + black, scale: 0.45)
  T(P(720, 80), [内侧], size: 15pt)
  T(P(720, 108), [处理], size: 15pt)
  ARR(P(830, 95), P(900, 95), stroke: 2pt + black, scale: 0.45)
  T(P(1010, 100), [苍白球], size: 15pt)
  ARR(P(1090, 95), P(1150, 95), stroke: 2pt + black, scale: 0.45)
  T(P(1230, 100), [丘脑], size: 15pt)
  ARR(P(1230, 120), P(1230, 150), stroke: 2pt + black, scale: 0.45)
  draw.line(P(1230, 150), P(180, 150), stroke: 2pt + black)
  draw.line(P(180, 150), P(180, 125), stroke: 2pt + black)
  ARR(P(180, 125), P(180, 115), stroke: 2pt + black, scale: 0.45)
})
