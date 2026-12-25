// ============================================================
//  图：脊髓白质与灰质（FoN_OER_20-5_Spinal-Cord-White-and-Gray-Matter，1281x501）
//  脊髓横断面：外周白色为白质（轴突），中央蝴蝶形灰色为灰质
//  （细胞体与终末）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 501 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 501), fill: white, stroke: none)

  spinal-base(u, dy: -195, body: white, gray: rgb("#9a9a9a"), nerve: white)

  T(P(450, 35), [白质], size: 11pt)
  T(P(450, 72), [(轴突)], size: 11pt)
  ARR(P(450, 90), P(380, 140), stroke: 1pt + black, scale: 0.45)
  ARR(P(470, 90), P(520, 140), stroke: 1pt + black, scale: 0.45)
  T(P(830, 35), [灰质], size: 11pt)
  T(P(830, 65), [(细胞胞体 与], size: 11pt)
  T(P(830, 92), [末梢)], size: 11pt)
  ARR(P(790, 110), P(560, 195), stroke: 1pt + black, scale: 0.45)
  ARR(P(870, 110), P(620, 195), stroke: 1pt + black, scale: 0.45)
})
