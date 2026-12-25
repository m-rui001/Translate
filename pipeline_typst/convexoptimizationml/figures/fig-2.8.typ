// 图 2.8 存在穿过 (0, p*) 的超平面（直线）
#set page(width: 13cm, height: 6.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 807
#let Hpx = 386
#let u = 13cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cFill = rgb("#6ec4da")

  // 青色区域（曲线上方）
  let bcurve = ((55, 22), (110, 48), (160, 95), (190, 130), (200, 150), (260, 178), (340, 205), (430, 225), (520, 240), (600, 250), (650, 262))
  let pts = ((55, 22), (650, 22), (650, 262))
  for p in bcurve { pts.push(p) }
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, close: true, fill: cFill, stroke: none)

  // 坐标轴
  arr(200, 310, 200, 8, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(184, 20, [$t$], size: 15pt)
  arr(0, 280, 700, 280, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(708, 280, [$u$], size: 15pt)

  // 超平面直线
  arr(8, 45, 445, 318, color: ink, thick: 1.3pt, scale: 0.25)
  // p*
  circ(200, 150, 5, fill: purple, stroke-color: purple, thick: 1pt)
  lbl(160, 168, [$p^*$], size: 15pt)
  // 法向量
  arr(200, 150, 250, 78, color: ink, thick: 1.1pt, scale: 0.3)
  poly(((200, 150), (226, 160), (215, 180)), fill: none, stroke-color: ink, thick: 1.0pt, close: false)
  lbl(285, 82, [$mat(delim: "[", lambda; mu)$], size: 16pt)

  // 方程
  lbl(448, 305, [$mat(delim: "[", lambda; mu)^T (mat(delim: "[", u; t) - mat(delim: "[", 0; p^*)) = 0$], size: 14pt, anchor: "west")
})
