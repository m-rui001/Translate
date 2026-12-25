// 图 3.10 —— 两个群体（Pop 1 / Pop 2）的基因型列与估计等位基因频率 P̂_1l、P̂_2l
// 原图 1568×594 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 594
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let yel = rgb("#f5f7c8")
  txt(20, 60, "群体 1", size: 12.7pt, anchor: "west")
  txt(1010, 60, "群体 2", size: 12.7pt, anchor: "west")
  rect(90, 120, 760, 500, stroke: st(o, 5pt))
  rect(1100, 120, 1740, 500, stroke: st(o, 5pt))
  // 黄色高亮列
  rect(290, 120, 330, 500, fill: yel, stroke: none)
  rect(1300, 120, 1340, 500, fill: yel, stroke: none)
  let col1 = ("0", "1", "2", "2", "1", "•", "•", "•")
  let col2 = ("0", "1", "0", "1", "0", "•", "•", "•")
  for (i, v) in col1.enumerate() { txt(310, 160 + i * 36, v, size: 7.1pt) }
  for (i, v) in col2.enumerate() { txt(1320, 160 + i * 36, v, size: 7.1pt) }
  // 括号与箭头
  curve(((310, 515), (310, 560), (340, 560), (370, 555)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.8, fill: o))
  curve(((1320, 515), (1320, 560), (1350, 560), (1380, 555)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.8, fill: o))
  // 估计频率标签
  txt(420, 550, "P", size: 8.3pt)
  txt(440, 540, "^", size: 6pt)
  txt(455, 552, "1,l", size: 6pt)
  txt(1440, 550, "P", size: 8.3pt); txt(1460, 540, "^", size: 6pt); txt(1475, 552, "2,l", size: 6pt)
  // 正文截断
  txt(380, 560, "sample k, we can estimate", size: 1pt)
})
