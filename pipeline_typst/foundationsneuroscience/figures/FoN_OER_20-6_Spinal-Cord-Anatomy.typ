// ============================================================
//  图：脊髓横断面解剖（FoN_OER_20-6_Spinal-Cord-Anatomy，1281x617）
//  标注背侧柱（Dorsal column）、背角（Dorsal horn）、外侧柱/外侧角、
//  腹侧柱、腹角、背根、背根神经节、腹根与脊神经。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 617 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 617), fill: white, stroke: none)

  spinal-base(u, dy: 0, body: white, gray: rgb("#b0b0b0"), nerve: white)
  // 外侧角（灰质侧方小尖）
  draw.line(..(P(540, 395), P(495, 405), P(535, 420)), close: true, fill: rgb("#b0b0b0"), stroke: 1.6pt + black)

  // 标签
  T(P(415, 45), [背索], size: 11pt)
  ARR(P(450, 65), P(565, 145), stroke: 1pt + black, scale: 0.45)
  T(P(600, 40), [背角], size: 11pt)
  ARR(P(690, 60), P(590, 190), stroke: 1pt + black, scale: 0.45)
  T(P(90, 255), [侧索], size: 11pt, anchor: "start")
  ARR(P(280, 280), P(420, 325), stroke: 1pt + black, scale: 0.45)
  T(P(125, 355), [侧角], size: 11pt, anchor: "start")
  ARR(P(270, 360), P(470, 390), stroke: 1pt + black, scale: 0.45)
  T(P(300, 540), [腹索], size: 11pt)
  ARR(P(470, 520), P(580, 470), stroke: 1pt + black, scale: 0.45)
  T(P(500, 590), [腹角], size: 11pt)
  ARR(P(580, 570), P(600, 440), stroke: 1pt + black, scale: 0.45)
  T(P(930, 120), [背根], size: 11pt, anchor: "start")
  ARR(P(925, 135), P(830, 165), stroke: 1pt + black, scale: 0.45)
  T(P(1000, 210), [背根神经节], size: 11pt, anchor: "start")
  ARR(P(995, 225), P(985, 255), stroke: 1pt + black, scale: 0.45)
  T(P(990, 310), [腹根], size: 11pt, anchor: "start")
  ARR(P(985, 325), P(860, 460), stroke: 1pt + black, scale: 0.45)
  T(P(1090, 375), [脊神经], size: 11pt, anchor: "start")
  ARR(P(1085, 380), P(1058, 388), stroke: 1pt + black, scale: 0.45)
})
