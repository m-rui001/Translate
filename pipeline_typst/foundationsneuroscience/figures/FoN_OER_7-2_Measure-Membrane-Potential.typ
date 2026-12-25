// ============================================================
//  图：测量轴突膜电位（FoN_OER_7-2_Measure-Membrane-Potential，1281x~500）
//  离体轴突圆柱：参考电极置于胞外、记录电极插入轴突内，
//  充液电极经导线引出以测量膜电位。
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

  // 顶部文字与连接线
  T(P(560, 60), [测量膜], size: 18pt)
  T(P(560, 90), [电位], size: 18pt)
  draw.line(P(560, 115), P(560, 150), stroke: 1.6pt + black)
  draw.line(P(560, 150), P(380, 260), stroke: 1.4pt + black)
  draw.line(P(560, 150), P(720, 260), stroke: 1.4pt + black)

  // 膜（波浪线）
  let wave = (P(20, 300),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 275))
    wave.push(P(x + 100, 300))
  }
  draw.line(..wave, stroke: 1.8pt + black)

  // 轴突圆柱
  draw.rect(P(420, 345), P(980, 420), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(420, 382), radius: (14 * u, 38 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(420, 382), radius: (7 * u, 22 * u), fill: white, stroke: 1.4pt + black)

  // 参考电极（黑色锥形，在胞外）
  draw.line(..(P(360, 250), P(390, 250), P(330, 380), P(320, 380)), close: true, fill: black, stroke: 1.4pt + black)
  // 记录电极（黑色锥形，插入轴突内）
  draw.line(..(P(710, 250), P(740, 250), P(690, 400), P(680, 400)), close: true, fill: black, stroke: 1.4pt + black)

  // 标签
  T(P(350, 240), [参考], size: 15pt, anchor: "end")
  T(P(350, 268), [电极], size: 15pt, anchor: "end")
  T(P(760, 240), [记录], size: 15pt, anchor: "start")
  T(P(760, 268), [电极], size: 15pt, anchor: "start")
})
