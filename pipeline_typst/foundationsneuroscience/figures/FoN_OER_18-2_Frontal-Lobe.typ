// ============================================================
//  图：额叶（FoN_OER_18-2_Frontal-Lobe，1281x701）
//  大脑外侧面：蓝色为额叶（Frontal lobe），其后的深蓝色条带为
//  中央前回（Precentral gyrus，初级运动皮层）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 701 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 701), fill: white, stroke: none)

  brain-lat(u, hl: "frontal")
  // 中央前回（深蓝色条带，沿中央沟前缘）
  draw.line(..(P(500, 140), P(560, 150), P(590, 250), P(600, 360), P(560, 430), P(500, 430), P(520, 330), P(520, 240)), close: true, fill: rgb("#1f6fa8"), stroke: 1.2pt + black)
  // 脑沟
  draw.bezier(P(520, 160), P(540, 300), P(548, 200), P(560, 260), stroke: 1.2pt + black)

  T(P(900, 45), [中央前回], size: 10.5pt)
  T(P(860, 75), [初级运动], size: 10.5pt)
  T(P(860, 105), [皮层], size: 10.5pt)
  ARR(P(860, 100), P(545, 200), stroke: 1pt + black, scale: 0.5)
  T(P(120, 250), [额], size: 10.5pt)
  T(P(120, 280), [叶], size: 10.5pt)
  ARR(P(200, 285), P(380, 320), stroke: 1pt + black, scale: 0.5)
})
