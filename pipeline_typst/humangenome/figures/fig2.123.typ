// 图 2.123 —— 白板手绘：背景选择效应与中性位点的多样性
// 原图 1568×856，稀疏草图
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 856
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#3a3ad0")
  let rd = rgb("#f0604a")
  let gy = rgb("#a8a8a8")
  let w = 8pt
  // 顶部残留长条
  ln((15, 18), (685, 18), stroke: st(o, 10pt))
  for (x, lab) in ((70, "A"), (170, "B"), (270, "C"), (400, "D"), (520, "E"), (650, "F")) {
    rect(x, 6, x + 45, 20, fill: gy, stroke: st(gy, 0.1pt))
  }
  // 标题
  txt(745, 260, "BACKGROUND", size: 11.8pt)
  txt(755, 310, "选择", size: 11.8pt)
  txt(765, 360, "EFFECTS", size: 11.8pt)
  // 主长条
  ln((555, 520), (1315, 520), stroke: st(o, 12pt))
  // 灰块
  for x in (580, 1145, 1240) {
    rect(x, 500, x + 70, 515, fill: gy, stroke: st(gy, 0.1pt))
  }
  // 红点（有害）与蓝点（中性）
  circle(1130, 505, 16, fill: rd, stroke: none)
  circle(870, 510, 18, fill: bl, stroke: none)
  // 蓝弧（中性位点两侧）
  curve(((795, 490), (780, 510), (790, 540), (810, 555)), stroke: st(bl, 3pt))
  curve(((950, 480), (965, 505), (950, 530), (930, 545)), stroke: st(bl, 3pt))
  // 黑色弧箭头
  curve(((615, 445), (700, 400), (810, 420), (880, 450)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  curve(((1105, 445), (1060, 400), (1000, 410), (950, 440)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  curve(((1240, 515), (1220, 570), (1120, 590), (1040, 560)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  // 蓝色 "A" 与箭头
  curve(((870, 600), (890, 640), (900, 680)), stroke: st(bl, 5pt), mark: (end: "stealth", scale: 0.7, fill: bl))
  txt(880, 640, "A", size: 9.7pt, fill: bl)
  // 文字
  txt(760, 680, "DIVERSITY AT", size: 11.8pt, fill: bl, anchor: "west")
  txt(770, 740, "NEUTRAL SITES", size: 11.8pt, fill: bl, anchor: "west")
})
